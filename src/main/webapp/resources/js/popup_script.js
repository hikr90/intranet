// 팝업 부서 트리 펼침·접기
$(document).on("click", ".popup_employee_tree button.role_employee_department", function() {
	var department = $(this);
	department.attr("aria-expanded", department.attr("aria-expanded") === "true" ? "false" : "true");

	var collapsedLevel = Infinity;
	department.closest(".popup_employee_tree").children(".role_employee_item").each(function() {
		var item = $(this);
		var level = Number(item.attr("level"));
		var hidden = level > collapsedLevel;
		item.prop("hidden", hidden);
		if (!hidden) {
			collapsedLevel = item.find('[aria-expanded="false"]').length ? level : Infinity;
		}
	});
});

// Ajax 팝업
function ajaxPopup(obj){
	try {
		//
		var area = obj["areaType"] + "Area"; 		// projArea
		var con =  obj["areaType"] + "Con";		// projCon
		//	
		var postArea = $("#" + area);
		postArea.css({
			 //
			 position:	'fixed'	,									// 포지션
	         zIndex: 9992,										// z-index (백그라운드 레이어보다 위)
	         top:	'47%',
	         left: 	'50%',
	         width:	  obj["width"] + "px",
	         height:  obj["height"] + "px",
	         transform:	'translate(-50%, -50%)'
		});
		if (obj["areaType"] === "find" || obj["areaType"] === "pwd") {
			postArea.css({
				top: "calc(47% - " + (Number(obj["height"]) / 2) + "px)",
				left: "calc(50% - " + (Number(obj["width"]) / 2) + "px)",
				transform: "none"
			});
		}
		
		// 동작 제어
		$.ajax({
			type:	"POST" , 
			url:	obj["menuUrl"],
			data:	obj,
			dataType:	"text" ,
			success : function(data){
				//
				$("#"+con).html(data);
				$("#"+area).removeClass("hide");
				//
				$("#overlay").show();
			  	$("#"+area).show();
	  			$('body').css('overflow', 'hidden');
			},
			error : function(res, status, error){
				alert("관리자에게 문의해주세요.");
			}
		});
		
	} catch (error) {
        console.error("[Error] Ajax 팝업 : ", error.message);
	}
}

// 정보 찾기 팝업
function chgPopup(menuUrl){
	try {
		// 화면 전환
		$.ajax({
			type:	"POST" , 
			url:	menuUrl,
			dataType:	"text" ,
			success : function(data){
				$("#findCon").html(data);
			},
			error : function(res, status, error){
				alert("팝업 조회에 실패하였습니다.");
			}
		});
		
	} catch (error) {
        console.error("[Error] 정보 찾기 팝업 : ", error.message);
	}
}

// 팝업 내 선택
function popConfirm(type){
	try {
		//
		var pcd = type + "Pcd";
		var pnm = type + "Pnm";
		var input = $("input[name='" + pcd + "']:checked");
	
		// 선택 여부 검증
		if(input.length==0){
			alert("목록을 선택해주세요.");
			return;
		}
		// 팝업 선택 후 종료
		$("#" + pcd).val(input.attr(pcd));
		$("#" + pnm).val(input.attr(pnm));
		//
		popClose(type);	
		
	} catch (error) {
        console.error("[Error] 팝업 내 선택 : ", error.message);
	}
}

// 팝업 종료
function popClose(type){
	try {
		//
		var area = type + "Area";
		$("#"+area).addClass('hide');
		$("#"+area).hide();
		$('#overlay').hide();
	  	$('body').css('overflow', '');

	} catch (error) {
        console.error("[Error] 팝업 종료 : ", error.message);
	}
}

// 프로젝트 팝업
function projCall(){
	try {
		//
		var obj = new Object();
		obj["menuUrl"] = "intrPopupInqy1030.do";
		obj["areaType"] = "proj";
		obj["width"] = "600"
		obj["height"] = "370";
		//		
		ajaxPopup(obj);		
		
	} catch (error) {
        console.error("[Error] 프로젝트 팝업 : ", error.message);
	}
}
	
// 담당자 팝업
function empCall(){
	try {
		//
		var obj = new Object();
		obj["menuUrl"] = "intrPopupInqy1011.do";
		obj["areaType"] = "emp";
		obj["width"] = "550"
		obj["height"] = "420";
		//		
		ajaxPopup(obj);

	} catch (error) {
	    console.error("[Error] 담당자 팝업 : ", error.message);
	}
}