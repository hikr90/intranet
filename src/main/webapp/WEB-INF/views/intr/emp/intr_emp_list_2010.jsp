<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 사원 목록 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrEmpInqy2011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#empList").html(data);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 사원 목록 재조회 : ", error.message);
		}
	}
	
	// 사원 상세보기
	function detCall(empIdx){
		try {
			//
			$("#empIdx").val(empIdx);
			formSubmit("intrEmpInqy2030.do");
			
		} catch (error) {
	        console.error("[Error] 사원 상세보기 : ", error.message);
		}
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
								<div class="post_wrap">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" id="empIdx" name="empIdx" value="">
								
                                    <h2 class="content_heading">사원 조회</h2>
									<div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 입사일자 -->
											<div class="srch_area">
												<label class="srch_label">입사일자</label>
												<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}" placeholder="연도-월-일" readonly="readonly" />
												~
												<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}" placeholder="연도-월-일" readonly="readonly"/>
											</div>
											
											<!-- 사원명 -->
											<div class="float_right">
												<div class="srch_area">
													<label class="srch_label">사원명</label>
													<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
												
                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
												</div>
		                                	</div>
		                                </div>
									</div>
									<div id="empList" class="post_table_wrap">
										<jsp:include page="intr_emp_list_2011.jsp" />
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
