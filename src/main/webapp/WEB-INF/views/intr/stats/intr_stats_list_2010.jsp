<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 프로젝트 공수 현황 조회
	function listCall(f){
		try {
			//
			formSubmit("intrStatsInqy2010.do");

		} catch (error) {
	        console.error("[Error] 프로젝트 공수 현황 조회 : ", error.message);
		}
	}

	// 엑셀 다운로드
	function excelDown(){
		try {
			//
			excelDownload("intrStatsInqy2020.do");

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
	
			<div class="content_wrap project_content">
				<div class="content_area">
					<article class="sub_article">
						<div class="content">
							<div class="sub_content">
								<div class="form_area">
									<div class="post_wrap">
										<h2 class="content_heading">프로젝트 공수 현황
											<c:if test="${not empty empList}">
												<span class="float_right">
													<input type="button" class="btn_green_thin btn_action action_compact" value="Excel" onclick="excelDown();">
												</span>
											</c:if>
										</h2>
										<div class="srch_wrap project_search">
											<div class="right_srch_area">
												<!-- 프로젝트 -->
												<div class="srch_area">
													<label class="srch_label">프로젝트명</label>
													<div class="select_wrap">
														<div id="projList" class="sList select_box choice_value">
															${Encode.forHtml(defaultInfo.projTitle)}
														</div>
														<input type="hidden" name="srchProjId" value="${Encode.forHtmlAttribute(defaultInfo.projId)}">
	
														<ul class="sUl select_ul scroll_wrap choice_options">
															<c:forEach var="list" items="${projList}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.projTitle)}" setCd="${Encode.forHtmlAttribute(list.projId)}">
																	${Encode.forHtml(list.projTitle)}
																</li>
															</c:forEach>
														</ul>
													</div>
													<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
													<input type="button" class="btn_outline btn_action" value="초기화" onclick="$('input[name=srchProjId]').val(''); listCall(this.form);">
												</div>
											</div>
										</div>
										<c:choose>
											<c:when test="${empty projList}">
												<div class="project_empty">등록된 프로젝트가 없습니다.</div>
											</c:when>
											<c:otherwise>
												<div class="statistics_list_meta">
													<span id="statisticsUnit" class="statistics_unit">(단위 : M/M)</span>
												</div>
												<fmt:setLocale value="ko_KR" />
												<div class="post_table_wrap scroll_wrap employee_statistics project_statistics">
													<table class="post_table data_table" aria-describedby="statisticsUnit" style="min-width: ${fn:length(ymList) * 92 + 395}px;">
														<caption>프로젝트 공수 현황 목록</caption>
														<colgroup>
															<col class="statistics_department">
															<c:forEach var="ym" items="${ymList}">
																<col>
															</c:forEach>
															<col class="statistics_total">
														</colgroup>
														<thead>
															<tr>
																<th class="table_header" scope="col">참여자</th>
																<c:forEach var="ym" items="${ymList}">
																	<th class="table_header" scope="col">
																		${Encode.forHtml(ym)}
																	</th>
																</c:forEach>
																<th class="table_header" scope="col">합계</th>
															</tr>
														</thead>
														<tbody>
															<c:forEach var="emp" items="${empList}">
																<tr>
																	<td class="table_cell">
																		${Encode.forHtml(emp.orgNm)} ${Encode.forHtml(emp.empNm)} ${Encode.forHtml(emp.rankNm)}
																	</td>
																	<c:forEach var="ym" items="${ymList}">
																		<c:set var="key" value="${emp.empIdx}_${ym}" />
																		<td class="table_cell">
																			<fmt:formatNumber value="${empty statList[key] ? 0 : statList[key]}" pattern="0.00" />
																		</td>
																	</c:forEach>
																	<td class="bold table_cell">
																		<fmt:formatNumber value="${emp.effort}" pattern="0.00" />
																	</td>
																</tr>
															</c:forEach>
														</tbody>
														<c:if test="${not empty empList}">
															<tfoot>
																<tr>
																	<th class="table_total_label table_cell" scope="row">월 합계</th>
																	<c:forEach var="ym" items="${ymList}">
																		<c:set var="key" value="전체_${ym}" />
																		<td class="bold table_cell">
																			<fmt:formatNumber value="${empty statList[key] ? 0 : statList[key]}" pattern="0.00" />
																		</td>
																	</c:forEach>
																	<td class="bold table_cell">
																		<fmt:formatNumber value="${statList['전체_합계']}" pattern="0.00" />
																	</td>
																</tr>
															</tfoot>
														</c:if>
													</table>
													<c:if test="${empty empList}">
														<div class="project_empty">등록된 업무보고가 없습니다.</div>
													</c:if>
												</div>
											</c:otherwise>
										</c:choose>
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
