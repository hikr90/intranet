// 기안문 에디터 생성
function editorCall() {
	try {
		//
		CKEDITOR.replace('editor', {
			height: 480,
			startupShowBorders: false,
			on: {
				instanceReady: editorInit,
				configLoaded: function() {
					this.config.extraAllowedContent += ';td p[id]';
				}
			}
		});
	} catch (error) {
		console.error("[Error] 기안문 에디터 생성 : ", error.message);
	}
}

// 기안문 항목 반영
function editorField(id, value) {
	try {
		//
		var obj = $("#cke_editor iframe.cke_wysiwyg_frame").contents().find("#" + id);
		var target = obj.find("span").first();

		// 기존 서식 유지
		if(target.length == 0){
			target = obj.find("p").first();
		}
		if(target.length == 0){
			target = obj;
		}
		target.text(value || "\u00a0");

	} catch (error) {
		console.error("[Error] 기안문 항목 반영 : ", error.message);
	}
}

// 기안문 일자 표시
function editorDate(value) {
	return value ? value.replace(/(\d{4})-(\d{2})-(\d{2})/, "$1년 $2월 $3일") : "";
}

// 기안문 신청자 정보 및 작성일 초기 설정
function editorInit() {
	try {
		//
		var obj = $("#editor");
		var empNm = obj.attr("empNm");
		var form = $(".aprv");

		// 사유, 금액, 카드 정보
		form.find("#leavRsn, #prepayRsn, #prepayAmt, #cardNm, #cardNo, .srch_cdt_date").on("input change apply.daterangepicker", function(){
			editorInput(this);
		}).each(function(){
			if(!$("#aprvId").val()) editorInput(this);
		});

		// 휴가 유형, 지급 방법, 반출입 구분
		form.find(".select_wrap").on("click", ".choice_item", function(){
			var input = $(this).closest(".select_wrap").find("input[name$='Nm']");
			editorField(input.attr("id"), input.val());
		});
		// 신규 기안 기본값
		if(!$("#aprvId").val()){
			editorField("orgNm", obj.attr("orgNm"));
			editorField("empNm", empNm);
			editorField("rankNm", obj.attr("rankNm"));
			editorField("aprvDt", editorDate(getDateStamp(new Date())));
			editorField("signNm", "성명 : " + empNm + "　(인)");

			form.find(".select_wrap input[name$='Nm']").each(function(){
				editorField($(this).attr("id"), $(this).val());
			});
		}

		// 대직자 선택
		$("#empArea").on("click", ".popup_footer button[onclick^=popConfirm]", function(){
			editorField("substNm", $("#empPnm").val());
		});

		// 물품 및 정산내역 등록
		$("#itemArea, #corpArea").on("linesChanged", function(e, list){
			editorLines($(this).attr("id"), list);
		});
	} catch (error) {
		console.error("[Error] 기안문 초기 설정 : ", error.message);
	}
}

// 기안 화면 입력값 반영
function editorInput(input) {
	try {
		//
		var obj = $(input);
		var id = obj.attr("id");
		var value = obj.val();
		//
		switch (id) {
			case "leavSdt":
			case "leavEdt":
				id = "leavPeriod";
				value = [editorDate($("#leavSdt").val()), editorDate($("#leavEdt").val())].filter(Boolean).join(" ~ ");
				break;

			case "prepayDt":
			case "reqDt":
				value = editorDate(value);
				break;

			case "prepayAmt":
				value = value ? Number(value.replace(/[^0-9]/g, "")).toLocaleString("ko-KR") + "원" : "";
				break;

			case "cardNm":
			case "cardNo":
				var name = $("#cardNm").val().trim();
				var number = $("#cardNo").val().replace(/-/g, "");
				id = "cardInfo";
				value = name && !name.endsWith("카드") ? name + "카드" : name;
				if(number.length == 16){
					value += "　****-****-****-" + number.slice(-4);
				}
				break;
		}
		//
		editorField(id, value);

	} catch (error) {
		console.error("[Error] 기안 화면 입력값 반영 : ", error.message);
	}
}

// 물품 및 정산내역 행 반영
function editorLines(area, list) {
	try {
		//
		var item = area == "itemArea";
		var fields = item ? ["mgtNo", "itemNm", "itemCnt", "reqRsn"] : ["useDt", "useLoc", "useAmt", "useRsn"];
		var row = $("#cke_editor iframe.cke_wysiwyg_frame").contents().find("#" + fields[0]).closest("tr");
		var last = row;
		var total = 0;

		if(row.length == 0) return;

		// 기존 추가 행 제거
		row.siblings("tr[id^='detailRow_']").remove();

		// 등록 내역 반영
		$.each(list, function(idx, data){
			var tr = row;
			if(idx > 0){
				tr = row.clone().attr("id", "detailRow_" + idx);
				tr.children("td").removeAttr("id");
				last.after(tr);
				last = tr;
			}

			// 항목별 값 지정
			var cells = tr.children("td");
			$.each(fields, function(col, field){
				var value = data[field];
				if(field == "itemCnt" || field == "useAmt"){
					var amount = Number(String(value).replace(/[^0-9]/g, ""));
					total += amount;
					value = amount.toLocaleString("ko-KR") + (item ? "" : "원");
				}
				cells.eq(col).text(value);
			});
		});

		// 총 수량 및 정산금액
		editorField(item ? "itemTotal" : "total", total.toLocaleString("ko-KR") + (item ? "개" : "원"));
		CKEDITOR.instances.editor.fire("change");

	} catch (error) {
		console.error("[Error] 물품 및 정산내역 반영 : ", error.message);
	}
}
