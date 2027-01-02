<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 양식 선택
	function detCall(aprvId){
		try {
				//	
				$("#aprvId").val(aprvId);
				formSubmit("intrAprvInqy2020.do");
				
		} catch (error) {
	        console.error("[Error] 양식 선택 : ", error.message);
		}
	}
	
	// 검색 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrAprvInqy2011.do',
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
			console.error("[Error] 결재 목록 재조회 : ", error.message);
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
									<input type="hidden" id="aprvId" name="aprvId" value="">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									
                                    <h2 class="content_heading">결재 조회</h2>
									<div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 기안일자 -->
											<div class="srch_area">
												<label class="srch_label">기안일자</label>
												<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}" placeholder="연도-월-일" readonly="readonly" />
												~
												<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}" placeholder="연도-월-일" readonly="readonly"/>
											</div>
											
											<!-- 결재 단계 -->
											<div class="srch_area">
												<label class="srch_label">결재단계</label>
												<div class="select_wrap">
													<div id="workList" class="sList select_box choice_value">
														${Encode.forHtml(empty param.srchStepNm ? '전체' : param.srchStepNm)}
													</div>
													<input type="hidden" name="srchStepCd" value="${Encode.forHtmlAttribute(param.srchStepCd)}">
													<input type="hidden" name="srchStepNm" value="${Encode.forHtmlAttribute(param.srchStepNm)}">
												
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${stepList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																${Encode.forHtml(list.codeNm)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											
											<!-- 기안문 양식 -->
											<div class="srch_area">
												<label class="srch_label">기안문 양식</label>
												<div class="select_wrap">
													<div id="tempList" class="sList select_box choice_value">
														${Encode.forHtml(empty param.srchTempNm ? '전체' : param.srchTempNm)}
													</div>
													<input type="hidden" name="srchTempCd" value="${Encode.forHtmlAttribute(param.srchTempCd)}">
													<input type="hidden" name="srchTempNm" value="${Encode.forHtmlAttribute(param.srchTempNm)}">
												
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${tempList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																${Encode.forHtml(list.codeNm)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											
											<!-- 제목 -->
											<div class="float_right">
												<div class="srch_area">
													<label class="srch_label">제목</label>
													<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
												
                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
												</div>
		                                	</div>
		                                </div>
									</div>
									
									<div id="aprvList" class="post_table_wrap">
										<jsp:include page="intr_aprv_list_2011.jsp" />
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
