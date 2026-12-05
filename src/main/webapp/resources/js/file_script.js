var tempList = new Array();

$(function() {
	$(".attachment_size[data-file-size]").each(function() {
		$(this).text(formatFileSize($(this).attr("data-file-size")));
	});
	/* ================== file ================== */
	// 업로드
	$("#fileUpd[multiple]").on("change", function() {
		var list = $("#fileUl.attachment_list");
		var html = "";
		if (!list.length) return;
		
		// 파일 목록 생성
		Array.from(this.files).forEach(function(file) {
			var index = tempList.push(file) - 1;
			var fileName = file.name.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
			//				
			html += '<li class="attachment_row" data-file-index="' + index + '">';
			html += '<img class="attachment_icon" src="resources/images/icon/icon_attach.png" alt="">';
			html += '<span class="attachment_name" title="' + fileName + '">' + fileName + '</span>';
			html += '<span class="attachment_size">' + formatFileSize(file.size) + '</span>';
			html += '<button type="button" class="attachment_remove" title="첨부파일 삭제">&times;</button>';
			html += '</li>';
		});
		//
		list.append(html);
		this.value = "";
	});

	// 단일 파일 저장
	$("#fileUpd:not([multiple])").on("change", function() {
		tempList = Array.from(this.files);
	});

	// 파일 삭제 처리
	$("#fileUl.attachment_list").on("click", ".attachment_remove", function() {
		var row = $(this).closest(".attachment_row");
		var index = row.attr("data-file-index");
		if (index !== undefined) {
			tempList[Number(index)] = null;
		} else {
			var marker = row.children("input[data-delete-name]");
			marker.attr("name", marker.attr("data-delete-name")).insertAfter(row.parent());
		}
		row.remove();
	});

	/* ================== profile ================== */
	// 초기화
	$("#profBtn").on("click", function () {
		$(this).val("");
	});
	
	// 프로필 변경
	$("#profBtn").change(function(e) {
		//
		if(this){
			var thisFiles = this.files; 
			var isUploadImg = $(this).val();
			var isFileYn = /(\.png|\.jpg|\.jpeg)$/i;
			tempList = [];
			
			// 유효성 검증
			if(!isUploadImg.match(isFileYn)){
				alert("사진(png, jpg, jpeg) 파일만 업로드 가능합니다.");
				return;
			}
			
			// 프로필 업로드 처리
			var reader = new FileReader();
			reader.readAsDataURL(e.target.files[0]); // 바이너리 데이터 읽기 (이벤트 발생한 태그 자체)

			// 콜백 함수 동작
			reader.onload = function(f) {
				// 화면 상 처리
				$("#empImg").attr("src",f.target.result); // 이미지 미리보기
				$("#profText").text(e.target.files[0].name); // 이미지 명칭 입력
			}
			
			// 파일 목록 추가
			tempList.push(thisFiles[0]);
			$("#isUploadImg").val('Y');
		}
	});
	
	// 프로필 삭제
	$("#profDel").click(function() {
		// 화면 상 처리
		$("#empImg").attr("src","resources/images/icon/icon_profile.png");
		$("#profText").text("사진을 등록해주세요.");
		$("#isUploadImg").val('N');
		tempList = [];
	});
});
 

// 파일 용량 표시
function formatFileSize(size) {
	if (size === "" || size == null) return "";
	var bytes = Number(size);
	var units = ["B", "KB", "MB", "GB", "TB"];
	var unit = 0;
	while (bytes >= 1024 && unit < units.length - 1) {
		bytes /= 1024;
		unit++;
	}
	return Number(bytes.toFixed(1)) + " " + units[unit];
}

// 폼 데이터 생성
function setFormData(){
	//
	var fileList = null;
	//
	try {
		//
		fileList = new FormData(document.getElementById("form"));
		//
		var isAttachment = $("#fileUpd[multiple]").length > 0;
		tempList.filter(Boolean).forEach(function(file, index) {
			if (isAttachment) fileList.append("insert" + index, "");
			fileList.append("fileList", file);
		});
		
	} catch (error) {
        console.error("[Error] 폼 데이터 생성 : ", error.message);
	}
	//
	return fileList;
}


// 다운로드
function fileProc(fileId, fileSno){
	try {
		formSubmit('intrFileProc1010.do?fileId='+fileId+'&fileSno='+fileSno);
	
	} catch (error) {
        console.error("[Error] 다운로드 : ", error.message);
	}
}
	
// 압축 다운로드
function zipProc(){
	try {
		formSubmit('intrFileProc1030.do');
	} catch (error) {
        console.error("[Error] 압축 다운로드 : ", error.message);
	}
}

// 참고문서 다운로드
function docDown(docCd){
	try {
		formSubmit('intrFileProc1020.do?docCd='+docCd);
	
	} catch (error) {
        console.error("[Error] 참고문서 다운로드 : ", error.message);
	}
}
