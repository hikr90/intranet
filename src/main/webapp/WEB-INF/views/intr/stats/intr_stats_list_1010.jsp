<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 인사 통계 조회
	function listCall(f){
		try {
			//
			formSubmit("intrStatsInqy1010.do");
			
		} catch (error) {
	        console.error("[Error] 입·퇴사 현황 조회 : ", error.message);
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
														<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall(this.form);">
													
	                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
	                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
													</div>
												</div>
			                                </div>
										</div>
										<div class="statistics_list_meta">
											<span id="statisticsUnit" class="statistics_unit">
												<c:choose>
													<c:when test="${param.srchHireNm eq 'Y'}">(입사 · 명)</c:when>
													<c:when test="${param.srchHireNm eq 'N'}">(퇴사 · 명)</c:when>
													<c:otherwise>(입사 / 퇴사 · 명)</c:otherwise>
												</c:choose>
											</span>
										</div>
										<div class="post_table_wrap scroll_wrap employee_statistics">
											<table class="post_table data_table" aria-describedby="statisticsUnit">
											    <caption>입·퇴사 현황 목록</caption>
											    <colgroup>
											        <col class="statistics_department">
											        <c:forEach var="ym" items="${ymList}">
											            <col>
											        </c:forEach>
											        <col class="statistics_total">
											    </colgroup>
											    <thead>
											        <!-- 연도 + 합계 (부서) -->
											        <tr>
	                                                    <th class="table_header" scope="col">부서</th>
											            <c:forEach var="ym" items="${ymList}">
	                                                        <th class="table_header" scope="col">
	                                                            ${Encode.forHtml(ym.yearNm)}
	                                                        </th>
											            </c:forEach>
	                                                    <th class="table_header" scope="col">부서 합계</th>
											        </tr>
											    </thead>
											    <tbody>
											        <c:if test="${empty orgList}">
											            <tr><td class="table_cell" colspan="${fn:length(ymList) + 2}">검색 결과가 없습니다.</td></tr>
											        </c:if>
											        <c:forEach var="org" items="${orgList}">
											            <tr>
	                                                        <td class="table_cell">
	                                                            ${Encode.forHtml(org.orgNm)}
	                                                        </td>
											                
											                <c:forEach var="ym" items="${ymList}">
											                    <%-- 통계(01 ~ 12) --%>
											                    <c:set var="key" value="${org.orgNm}_${ym.yearMm}" />
											                    <c:set var="data" value="${statList[key]}" />
											                    
	                                                            <td class="table_cell">
											                    	<c:choose>
											                            <c:when test="${param.srchHireNm eq 'Y'}">${not empty data ? data.hireTotal : 0}</c:when>
											                            <c:when test="${param.srchHireNm eq 'N'}">${not empty data ? data.leavTotal : 0}</c:when>
											                            <c:otherwise>${not empty data ? data.hireTotal : 0} / ${not empty data ? data.leavTotal : 0}</c:otherwise>
											                    	</c:choose>
											                    </td>
											                </c:forEach>
											                
											                <%-- 합계(부서) --%>
											                <c:set var="rowKey" value="${org.orgNm}_연간 소계" />
											                <c:set var="rowData" value="${statList[rowKey]}" />
	
	                                                        <td class="bold table_cell">
											              		<c:choose>
											                        <c:when test="${param.srchHireNm eq 'Y'}">${not empty rowData ? rowData.hireTotal : 0}</c:when>
											                        <c:when test="${param.srchHireNm eq 'N'}">${not empty rowData ? rowData.leavTotal : 0}</c:when>
											                        <c:otherwise>${not empty rowData ? rowData.hireTotal : 0} / ${not empty rowData ? rowData.leavTotal : 0}</c:otherwise>
											                    </c:choose>
											                </td>
											            </tr>
											        </c:forEach>
											    </tbody>
											    
											    <tfoot>
											        <tr>
	                                                    <th class="table_total_label table_cell" scope="row">월 합계</th>
											            <c:forEach var="ym" items="${ymList}">
											                <%-- 합계(월) --%>
											                <c:set var="colKey" value="전체 합계_${ym.yearMm}" />
											                <c:set var="colData" value="${statList[colKey]}" />
											                
	                                                        <td class="bold table_cell">
											                	<c:choose>
											                        <c:when test="${param.srchHireNm eq 'Y'}">${not empty colData ? colData.hireTotal : 0}</c:when>
											                        <c:when test="${param.srchHireNm eq 'N'}">${not empty colData ? colData.leavTotal : 0}</c:when>
											                        <c:otherwise>${not empty colData ? colData.hireTotal : 0} / ${not empty colData ? colData.leavTotal : 0}</c:otherwise>
											                    </c:choose>
											                </td>
											            </c:forEach>
											            
											            <%-- 전체 총합 : 합계(월) + 합계(부서) --%>
											            <c:set var="grandKey" value="전체 합계_연간 소계" />
											            <c:set var="grandData" value="${statList[grandKey]}" />
											            
	                                                    <td class="bold table_cell">
											            	<c:choose>
										                        <c:when test="${param.srchHireNm eq 'Y'}">${not empty grandData ? grandData.hireTotal : 0}</c:when>
										                        <c:when test="${param.srchHireNm eq 'N'}">${not empty grandData ? grandData.leavTotal : 0}</c:when>
										                        <c:otherwise>${not empty grandData ? grandData.hireTotal : 0} / ${not empty grandData ? grandData.leavTotal : 0}</c:otherwise>
										                    </c:choose>
											            </td>
											        </tr>
											    </tfoot>
											</table>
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
