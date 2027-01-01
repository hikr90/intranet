<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>  

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 검색 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrAprvInqy1011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#aprvList").html(data);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 기안 양식 목록 재조회 : ", error.message);
		}
	}

	// 양식 선택
	function detCall(tempCd){
		//
		try {
			//
			$("#tempCd").val(tempCd);
			formSubmit("intrAprvInqy1020.do");
			
		} catch (error) {
	        console.error("[Error] 양식 선택 : ", error.message);
		}
	}
</script>

<body id="main">
<form id="form" name="form" method="POST">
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
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" id="tempCd" name="tempCd" value="">
									
                                    <h2 class="content_heading">기안 작성</h2>
									<div class="srch_wrap">
										<!-- 양식명 -->
										<div class="srch_area">
											<label class="srch_label">양식명</label>
											<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
										
                                            <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                            <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
										</div>
									</div>
									
									<div id="aprvList" class="post_table_wrap scroll_wrap">
										<jsp:include page="intr_aprv_list_1011.jsp" />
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
