<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(document).ready(function(){
		// 탭 오버플로우 체크
		isTabOverlow();
		$(window).resize(function(){
			isTabOverlow();
		});
	});

	// 담당자 선택
	function popCall(){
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
	        console.error("[Error] 담당자 선택 : ", error.message);
		}
	}
	
	// 담당업무 저장 처리
	function saveProc(){
		//
		if (!$("#dutyTitle").val().trim()) {
		    alert("<spring:message code="DUTY.TITLE.NONE"/>");
		    return;
		}
		if (!$("#dutyCont").val().trim()) {
		    alert("업무 내용을 입력해주세요.");
		    return;
		}
		//
		try {
			//
			if(confirm("저장하시겠습니까?")){
				$.ajax({
			    	type : 'post',
			    	url : "intrDutyProc1010.do",
					data : {
						'dutyId':$("#dutyId").val(),
						'dutyTitle':$("#dutyTitle").val(),
						'dutyCont':$("#dutyCont").val(),
						'empIdx':'${Encode.forJavaScript(loginInfo.empIdx)}',
						'tpicIdx':$("#empPcd").val()
					},
					dataType : 'text',
					success : function(data){
			    		//
   						var json = eval(data);
   						if(json[0].res=="YES"){
   							alert("<spring:message code="PROC.SUCCESS"/>");
   							window.location.reload();
							
   						} else {
   							alert("<spring:message code="PROC.FAIL"/>");
	   					}
					},
					error : function(xhr, status, error){
						alert("<spring:message code="PROC.ERROR"/>");				
				    }
				});
			}
			
		} catch (error) {
	        console.error("[Error] 담당업무 저장 처리 : ", error.message);
		}
	}
	
	// 담당업무 삭제
	function deleteProc(){
		//
		try {
			//
			if($("#dutyId").val() == ''){
				alert("<spring:message code="DUTY.ID.NONE"/>");
				return;
			}
			if($("#dutyTitle").val() == ''){
				alert("<spring:message code="DUTY.TITLE.NONE"/>");
				return;
			}
			//
			if(confirm("삭제하시겠습니까?")){
				$.ajax({
			    	type : 'post',
			    	url : "intrDutyProc1020.do",
					data : {
						'dutyId':$("#dutyId").val(),
						'empIdx':'${Encode.forJavaScript(loginInfo.empIdx)}'
					},
					dataType : 'text',
					success : function(data){
			    		//
   						var json = eval(data);
   						if(json[0].res=="YES"){
   							alert("<spring:message code="PROC.SUCCESS"/>");
   							// 초기화
   							$("#dutyId").val('');
   							$("#dutyTitle").val('');
   							$("#dutyCont").val('');
   							$("#empPcd").val('');
   							$("#empPnm").val('');
							
   						} else {
   							alert("<spring:message code="PROC.FAIL"/>");
	   					}
					},
					error : function(xhr, status, error){
						alert("<spring:message code="PROC.ERROR"/>");				
				    }
				});
			}
			
		} catch (error) {
	        console.error("[Error] 담당업무 삭제 처리 : ", error.message);
		}
	}
	
	// 대직자 초기화
	function initTpicCall(){
		$("#empPcd").val("");
		$("#empPnm").val("");
	}
</script>

<body id="main">
<form id="form" method="POST">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div class="sub_content">
							<div class="form_area">
								<input type="hidden" id="dutyId" value="${Encode.forHtmlAttribute(defaultInfo.dutyId)}">
								<input type="hidden" id="empPcd" value="${Encode.forHtmlAttribute(defaultInfo.tpicIdx)}">
							
								<div class="post_wrap">
									<h2 class="content_heading">담당업무 등록</h2>

									<!-- 탭 목록 -->
								    <div class="tab_container">
									    <div class="tab_wrapper">
										    <ul class="tab_list">
												<li class="tab_item"><a class="tab_link" href="${pageContext.request.contextPath}/intrDutyInqy1010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}">담당업무 조회</a></li>
												<li class="tab_item active"><a class="tab_link" href="${pageContext.request.contextPath}/intrDutyInqy1020.do?empIdx=${Encode.forHtmlAttribute(Encode.forUriComponent(loginInfo.empIdx))}&menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}" aria-current="page">담당업무 등록</a></li>
										    </ul>
									    </div>
								    </div>

									<!-- 담당자 팝업 -->
									<div id="empArea" class="popupArea hide">
										<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1010.jsp"></c:import>
									</div>

									    <div class="post_view form_panel form_document">
									        <dl class="form_row">
									            <dt class="form_label"><label for="dutyTitle">업무 제목 <span class="required_mark">*</span></label></dt>
									            <dd class="form_value">
									                <input class="form_input" type="text" id="dutyTitle" title="업무 제목" name="dutyTitle" value="${Encode.forHtmlAttribute(defaultInfo.dutyTitle)}">
												</dd>
									        </dl>
									        <dl class="form_row">
									            <dt class="form_label"><label for="empPnm">대직자</label></dt>
									            <dd class="form_value duty_deputy">
									                <input type="text" id="empPnm" class="form_input" title="대직자" value="${Encode.forHtmlAttribute(defaultInfo.tpicNm)}" disabled="disabled">
									                <input type="button" class="btn_blue btn_action" value="선택" onclick="popCall();">
									                <input type="button" class="btn_outline btn_action" value="초기화" onclick="initTpicCall();">
												</dd>
											</dl>
									        <dl class="form_row">
									            <dt class="form_label"><label for="dutyCont">업무 내용 <span class="required_mark">*</span></label></dt>
									            <dd class="post_text form_value form_content">
									                <textarea class="post_text form_textarea" id="dutyCont" title="업무 내용">${Encode.forHtml(defaultInfo.dutyCont)}</textarea>
												</dd>
											</dl>
										</div><!-- End post_view -->

									    <div class="btn_right btn_wrap">
											<div class="float_right">
									            <button type="button" class="btn_blue_thin btn_action action_compact" onclick="saveProc();">저장</button>
									            <button type="button" class="btn_gray_thin btn_action action_compact" onclick="deleteProc();">삭제</button>
											</div>
										</div>
								</div><!-- End post_wrap -->
							</div><!-- End form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
