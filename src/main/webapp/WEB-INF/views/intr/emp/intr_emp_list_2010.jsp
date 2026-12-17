<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 사원 목록 조회
	function listCall(f){
		try {
			//
			formSubmit("intrEmpInqy2010.do");
			
		} catch (error) {
	        console.error("[Error] 사원 목록 조회 : ", error.message);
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
									<input type="hidden" id="page" name="page" value="<c:out value='${param.page}' />">
									<input type="hidden" id="menuUrl" name="menuUrl" value="<c:out value='${param.menuUrl}' />">
									<input type="hidden" id="empIdx" name="empIdx" value="">
								
                                    <h2 class="content_heading">사원 조회</h2>
									<div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 입사일자 -->
											<div class="srch_area">
												<label class="srch_label">입사일자</label>
												<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="<c:out value='${param.srchSdt}' />" placeholder="연도-월-일" readonly="readonly" />
												~
												<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="<c:out value='${param.srchEdt}' />" placeholder="연도-월-일" readonly="readonly"/>
											</div>
											
											<!-- 사원명 -->
											<div class="float_right">
												<div class="srch_area">
													<label class="srch_label">사원명</label>
													<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="<c:out value='${param.srchNm}' />" onkeydown="enterListCall(this.form);">
												
                                                    <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                    <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
												</div>
		                                	</div>
		                                </div>
									</div>
									<div class="post_table_wrap">
										<c:set var="empCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
										<table class="post_table data_table">
											<caption>사원 목록페이지 입니다.</caption>
											<colgroup>
												<col class="w5per">
												<col class="auto">
												<col class="w20per">
												<col class="w10per">
												<col class="w12per">
												<col class="w14per">
											</colgroup>
											<thead>
												<tr>
                                                    <th class="table_header" scope="col">번호</th>
                                                    <th class="table_header" scope="col">사원명</th>
                                                    <th class="table_header" scope="col">부서</th>
                                                    <th class="table_header" scope="col">직급</th>
                                                    <th class="table_header" scope="col">입사일</th>
                                                    <th class="table_header" scope="col">연락처</th>
												</tr>
											</thead>
											<tbody>
											<c:forEach var="list" items="${defaultList}" varStatus="status">
													<tr>
                                                        <td class="table_cell">
                                                            <c:out value="${empCount - ((empty param.page or param.page lt 1 ? 1 : param.page) - 1) * Const.BLOCKLIST - status.index}" />
                                                        </td>
                                                        <td class="table_cell">
															<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.empIdx)}');">
																<c:out value="${list.empNm}" />
															</a>
														</td>
                                                        <td class="table_cell">
                                                            <c:out value="${list.orgNm}" />
                                                        </td>
                                                        <td class="table_cell">
                                                            <c:out value="${list.rankNm}" />
                                                        </td>
                                                        <td class="table_cell">
															<span class="date">
																<fmt:parseDate value="${list.hireDt}" var="parseDt" pattern="yyyyMMdd"/>
																<fmt:formatDate value="${parseDt}" var="fomatDt" pattern="yyyy-MM-dd"/>
																<c:out value="${fomatDt}" />
															</span>
														</td>
                                                        <td class="table_cell">
                                                            <c:out value="${list.mobNo}" />
                                                        </td>
			                                        </tr>
		                                        </c:forEach>
		                                        
		                                        <!-- 글이 없는 경우 -->
		                                        <c:if test="${empty defaultList}">
		                                            <tr>
                                                        <td class="table_cell" align="center" colspan="6">
		                                              	      등록된 사원이 없습니다.
		                                                </td>
		                                            </tr>
		                                        </c:if>
											</tbody>
										</table>
									</div>
								
								<c:if test="${not empty defaultList}">
									<div class="paging_area">
										<div class="list_cnt">총 건수 : <c:out value="${empCount}" />건</div>
										<c:if test="${empCount gt Const.BLOCKLIST}">
											<ul class="paging">
												<li class="">
												<c:out value="${pageMenu}" />
											</li>
											</ul>
										</c:if>
									</div><!-- End paging_wrap -->
								</c:if>	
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
