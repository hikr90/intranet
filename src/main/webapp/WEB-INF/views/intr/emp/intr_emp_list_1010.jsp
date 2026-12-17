<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 사원 등록
	function regCall(){
		try {
			//
			formSubmit("intrEmpInqy1020.do");
			
		} catch (error) {
	        console.error("[Error] 사원 등록 : ", error.message);
		}
	}
	
	// 검색 조회
	function listCall(f){
		try {
			//
			formSubmit("intrEmpInqy1010.do");
			
		} catch (error) {
	        console.error("[Error] 검색 조회 : ", error.message);
		}
	}
	
	// 사원 상세보기
	function detCall(empIdx){
		try {
			//
			$("#empIdx").val(empIdx);
			formSubmit("intrEmpInqy1030.do");
			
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
						<div id="sub_content">					
							<div class="form_area">
								<div class="post_wrap">
									<input type="hidden" id="page" name="page" value="<c:out value='${param.page}' />">
									<input type="hidden" id="menuUrl" name="menuUrl" value="<c:out value='${param.menuUrl}' />">
									<input type="hidden" id="empIdx" name="empIdx" value="">

									<h2 class="content_heading">사원 조회
										<span class="float_right">
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</span>
									</h2>
									
									<div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 재직여부 -->
											<div class="srch_area">
												<label class="srch_label">재직여부</label>
												<div class="select_wrap">
													<div id="hireList" class="sList select_box choice_value">
														<c:out value="${empty param.srchHireNm ? '전체' : param.srchHireNm}" />
													</div>
													<input type="hidden" name="srchHireCd" value="<c:out value='${param.srchHireCd}' />">
													<input type="hidden" name="srchHireNm" value="<c:out value='${param.srchHireNm}' />">
												
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${hireList}">
															<li class="choice_item" setNm="<c:out value='${list.codeNm}' />" setCd="<c:out value='${list.codeCd}' />">
																<c:out value="${list.codeNm}" />
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											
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
												<col class="w8per">
												<col class="w12per">
												<col class="w14per">
												<col class="w14per">
											</colgroup>
											<thead>
												<tr>
                                                    <th class="table_header" scope="col">번호</th>
                                                    <th class="table_header" scope="col">사원명</th>
                                                    <th class="table_header" scope="col">부서</th>
                                                    <th class="table_header" scope="col">직급</th>
                                                    <th class="table_header" scope="col">재직여부</th>
                                                    <th class="table_header" scope="col">입사일</th>
                                                    <th class="table_header" scope="col">연락처</th>
                                                    <th class="table_header" scope="col">이메일</th>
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
                                                            <c:out value="${list.leavYn eq 'Y' ? '재직' : (list.leavYn eq 'N' ? '퇴사' : '')}" />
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
                                                        <td class="table_cell" style="overflow-wrap: anywhere;">
                                                            <c:out value="${list.email}" />
                                                        </td>
			                                        </tr>
		                                        </c:forEach>
		                                        
		                                        <!-- 글이 없는 경우 -->
		                                        <c:if test="${empty defaultList}">
		                                            <tr>
                                                        <td class="table_cell" align="center" colspan="8">
		                                              	      등록된 사원이 없습니다.
		                                                </td>
		                                            </tr>
		                                        </c:if>
											</tbody>
										</table>

										<c:if test="${empCount gt Const.BLOCKLIST}">
											<div class="paging_area">
												<ul class="paging">
													<li class="">
														<c:out value="${pageMenu}" />
													</li>
												</ul>
											</div><!-- End paging_wrap -->
										</c:if>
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