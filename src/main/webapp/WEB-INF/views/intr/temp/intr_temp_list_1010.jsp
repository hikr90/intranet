<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	var detailRequest;

	$(document).ready(function() {
		var picker = $("#templateList");
		
		// 셀렉트박스 선택
		picker.on("click", "#templateChoice", function() {
			$(this).attr("aria-expanded", String($(this).attr("aria-expanded") !== "true"));
		});
		// 셀렉트박스 항목 선택
		picker.on("click", ".template_option", function() {
			detCall($(this).val());
			$("#templateChoice").trigger("focus");
		});
		// 셀렉트박스 외부 선택
		$(document).on("click", function(event) {
			if (!$(event.target).closest("#templateList .select_wrap").length) {
				$("#templateChoice").attr("aria-expanded", "false");
			}
		});
		// 첫 번째 양식 조회
		detCall();
	});

	// 에디터 초기화
	function clearEditor(message) {
		if (detailRequest) {
			detailRequest.abort();
			detailRequest = null;
		}
		if (CKEDITOR.instances.editor) {
			CKEDITOR.instances.editor.destroy(true);
		}
		$("#templateEditor").text(message);
	}

	// 기안문 양식 조회
	function listCall(f) {
		try {
			//
			var param = $(f).serialize();
			
			$.ajax({
	    		type : 'post',
	        	url : 'intrTempInqy1011.do',
	            data : param,
	            dataType : 'html',
	            success : function(data){
	            	//
					var selectedCode = $("#tempCd").val();
					$("#templateList").html(data);
					detCall(selectedCode);
	            },
	            error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 기안문 양식 조회 : ", error.message);
		}
	}

	// 기안문 양식 상세보기
	function detCall(tempCd){
		try {
			//
			var options = $("#templateOptions .template_option");
			var selected = options.filter(function() {
				return $(this).val() === tempCd;
			}).first();
			//
			if (!selected.length) selected = options.first();
			if (!selected.length) {
				clearEditor("표시할 양식이 없습니다.");
				return;
			}

			// 선택 양식 세팅
			$("#tempCd").val(selected.val());
			options.removeAttr("aria-current");
			selected.attr("aria-current", "true");
			$("#templateChoice").text(selected.text().trim()).attr("aria-expanded", "false");
			clearEditor("양식을 불러오는 중입니다.");
			//
			var param = $("#form").serialize();
			//
			detailRequest = $.ajax({
	    		type : 'post',
	        	url : 'intrTempInqy1020.do',
	            data : param,
	            dataType : 'html',
	            success : function(data){
					$("#templateEditor").html(data);
	            },
	            error : function(xhr, status){
					if (status !== "abort") {
						$("#templateEditor").text("양식을 불러오지 못했습니다.");
						alert("<spring:message code="PROC.ERROR"/>");
					}
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 기안문 양식 상세보기 : ", error.message);
		}
	}
	
	// 기안문 양식 수정 처리
	function modProc(f){
		try {
			CKEDITOR.instances.editor.updateElement();
			// 유효성 검증
			if(!requiredProc()){return;};
			//
			if(confirm("수정하시겠습니까?")){
				//
				var param = $("#form").serialize();
				$.ajax({
		    		type : 'post',
		        	url : 'intrTempProc1010.do',
		            data : param,
		            dataType : 'html',
		            success : function(data){
		    				alert("<spring:message code="PROC.SUCCESS"/>");
		    				
		    				// 재 조회
							listCall($("#form"));
		            },
		            error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
		            }
		      	});
			}
			
		} catch (error) {
	        console.error("[Error] 기안문 양식 수정 처리 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" name="form" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>
		
		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">					
							<div class="form_area">
								<div class="post_wrap">
									<div class="template_editor_heading">
										<h2 class="content_heading">양식 관리</h2>
										<button type="button" class="btn_navy_thin btn_action action_compact" onclick="modProc(this.form);">수정</button>
									</div>
									<div class="template_workspace">
										<div id="templateList">
											<jsp:include page="/WEB-INF/views/intr/temp/intr_temp_list_1011.jsp" />
										</div>
										<section id="templateEditor"></section>
									</div>
								</div><!-- End post_wrap -->
							</div><!-- End content_area form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>
</html>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>

