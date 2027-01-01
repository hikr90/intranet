<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 인사 통계 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrStatsInqy1011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#statsList").html(data);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 입·퇴사 현황 목록 재조회 : ", error.message);
		}
	}

	// 엑셀 다운로드
	function excelDown(){
		try {
			//
			excelDownload("intrStatsInqy1020.do");

		} catch (error) {
			console.error("[Error] 엑셀 다운로드 : ", error.message);
		}
	}
</script>

<body id="main">
	<div id="loadingBar" class="loading_bar">
	    <div class="loader"></div>
	</div>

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
										<h2 class="content_heading">입·퇴사 현황
											<c:if test="${not empty orgList}">
												<span class="float_right">
													<input type="button" class="btn_green_thin btn_action action_compact" value="Excel" onclick="excelDown();">
												</span>
											</c:if>
										</h2>
										<div class="srch_wrap">
											<div class="right_srch_area">
												<!-- 연도 -->
												<div class="srch_area">
													<label class="srch_label">연도</label>
													<div class="select_wrap">
														<div id="yearList" class="sList select_box choice_value">
															${Encode.forHtml(empty param.srchYearNm ? yearList[0].codeNm : param.srchYearNm)}
														</div>
														<input type="hidden" name="srchYearCd" value="${Encode.forHtmlAttribute(param.srchYearCd)}">
														<input type="hidden" name="srchYearNm" value="${Encode.forHtmlAttribute(param.srchYearNm)}">
													
														<ul class="sUl select_ul scroll_wrap choice_options">
															<c:forEach var="list" items="${yearList}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																	${Encode.forHtml(list.codeNm)}
																</li>
															</c:forEach>
														</ul>
													</div>
												</div>
												
												<!-- 재직여부 -->
												<div class="srch_area">
													<label class="srch_label">재직여부</label>
													<div class="select_wrap">
														<div id="hireList" class="sList select_box choice_value">
															${Encode.forHtml(empty param.srchHireNm ? '전체' : param.srchHireNm)}
														</div>
														<input type="hidden" name="srchHireCd" value="${Encode.forHtmlAttribute(param.srchHireCd)}">
														<input type="hidden" name="srchHireNm" value="${Encode.forHtmlAttribute(param.srchHireNm)}">
													
														<ul class="sUl select_ul scroll_wrap choice_options">
															<c:forEach var="list" items="${hireList}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.codeNm)}" setCd="${Encode.forHtmlAttribute(list.codeCd)}">
																	${Encode.forHtml(list.codeNm)}
																</li>
															</c:forEach>
														</ul>
													</div>
												</div>
												
												<div class="float_right">
													<div class="srch_area">
														<label class="srch_label">부서명</label>
														<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterCall(this.form);">
													
	                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
	                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
													</div>
												</div>
			                                </div>
										</div>
										<div id="statsList">
											<jsp:include page="intr_stats_list_1011.jsp" />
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
