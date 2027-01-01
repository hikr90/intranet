<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 공지사항 등록
	function regCall(){
		try {
			//
			formSubmit("intrBoardInqy1020.do");
			
		} catch (error) {
	        console.error("[Error] 공지사항 등록 : ", error.message);
		}
	}
	
	// 공지사항 상세
	function detCall(brdId) {
		try {
			//
			$("#brdId").val(brdId);
			formSubmit("intrBoardInqy1030.do");
			
		} catch (error) {
	        console.error("[Error] 공지사항 상세 : ", error.message);
		}
	}

	// 검색 조회
	function listCall(f){
		try {
			//
			formSubmit("intrBoardInqy1010.do");
			
		} catch (error) {
	        console.error("[Error] 검색 조회 : ", error.message);
		}
	}
	
	// 공지사항 삭제
	function delProc(f){
		try {
			// 삭제 목록 저장
			var deleteList = [];
			$(".deleteIdx").each(function(idx, tag){
				if($("#deleteIdx"+idx).is(':checked')){
					deleteList.push($("#deleteIdx"+idx).val());
				}
			});
			// 유효성 체크
			if(deleteList.length==0){
				alert("<spring:message code="CHECK.NONE"/>");
				return;
			}	
			// 삭제 처리				
			if(confirm('삭제하시겠습니까?')){
				//
	   			$.ajax({
	   				type:	"post" , 
	   				traditional: true,
	   				url:	"intrBoardProc1020.do",
	   				data:	{
	   					"deleteList":deleteList
	   				},
	   				success : function(data){
	   					//
	   					var json = eval(data);
	   					if(json[0].res=="YES"){
	   	   					//
	   						alert("<spring:message code="PROC.SUCCESS"/>");
							location.href="intrBoardInqy1010.do?menuUrl=intrBoardInqy1010.do";
	   	   					
	   					} else {
	   						//
	   						alert("<spring:message code="PROC.ERROR"/>");
	   						return;
	   					}
	   				},
	   				error : function(res, status, error){
	   					//
	   					alert("<spring:message code="PROC.ERROR"/>");
	   				}
	   			});
			}
			
		} catch (error) {
	        console.error("[Error] 공지사항 삭제 : ", error.message);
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
										<input type="hidden" id="brdId" name="brdId" value="">
										<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
										<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
			
                                        <h2 class="content_heading">공지사항 관리
											<span class="float_right">
                                                <input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
                                                <input type="button" class="btn_gray_thin btn_action action_compact" value="삭제" onclick="delProc(this.form);">
											</span>
										</h2>
										
										<div class="srch_wrap">
											<div class="right_srch_area">
												<!-- 작성일자 -->
												<div class="srch_area">
													<label class="srch_label">작성일자</label>
													<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}" placeholder="연도-월-일" readonly="readonly" />
													~
													<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}" placeholder="연도-월-일" readonly="readonly"/>
												</div>
												
												<!-- 제목 -->
												<div class="float_right">
													<div class="srch_area">
														<label class="srch_label">제목</label>
														<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall(this.form);">
													
                                                        <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                        <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
													</div>
			                                	</div>
											</div>
										</div>
										
										<div class="post_table_wrap">
											<c:set var="noticeCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
											<table class="post_table data_table">
												<caption>공지사항 목록 조회</caption>
												<colgroup>
													<col class="w5per">
													<col class="w5per">
													<col class="auto">
													<col class="w5per">
													<col class="w15per">
													<col class="w15per">
													<col class="w15per">
													<col class="w5per">
												</colgroup>
												<thead>
													<tr>
                                                        <th class="table_header" scope="col">
															<span class="check_box">
                                                                <input type="checkbox" class="checkbox_input check_box everyChk">
                                                                <label class="checkbox_label" for="check_label"><span class="checkbox_mark check_label"></span></label>
															</span>
														</th>
                                                        <th class="table_header" scope="col">번호</th>
                                                        <th class="table_header" scope="col">제목</th>
                                                        <th class="table_header" scope="col">사용여부</th>
                                                        <th class="table_header" scope="col">부서</th>
                                                        <th class="table_header" scope="col">작성자</th>
                                                        <th class="table_header" scope="col">작성일자</th>
                                                        <th class="table_header" scope="col">조회수</th>
													</tr>
												</thead>
												<tbody>
			                                       <c:forEach var="list" items="${defaultList}" varStatus="status"> 
													<tr>
                                                        <td class="table_cell">
					                                       <span class="check_box">
                                                                <input type="checkbox"  name="checkBox" class="checkbox_input check_box deleteIdx" id="deleteIdx${status.index}" value="${Encode.forHtmlAttribute(list.brdId)}">
                                                                <label class="checkbox_label" for="check_label"><span class="checkbox_mark"></span></label>
															</span>
														</td>
                                                        <td class="table_cell">
                                                            ${list.pinYn eq 'Y' ? '-' : list.listCnt - list.num + 1}
                                                        </td>
                                                        <td class="_title table_cell">
															<c:if test="${list.pinYn eq 'Y'}">
																<img alt="상단 고정" src='resources/images/icon/icon_pin.png' width="15" height="15" />
															</c:if>
															<c:if test="${list.fileYn eq 'Y'}">
																<img alt="첨부파일 있음" src='resources/images/icon/icon_attach.png' width="15" height="15" />
															</c:if>
															<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.brdId)}');">
																<c:if test="${list.isNew eq 'Y'}">
																	<span class="new_badge">[신규]</span>
																</c:if>
																<c:choose>
																	<c:when test="${list.pinYn eq 'Y'}">
																		<strong>
																			${Encode.forHtml(list.brdTitle)}
																		</strong>
																	</c:when>
																	<c:otherwise>
																		${Encode.forHtml(list.brdTitle)}
																	</c:otherwise>
																</c:choose>
															</a>
														</td>
                                                        <td class="table_cell">
                                                            ${list.useYn eq 'Y' ? '사용' : (list.useYn eq 'N' ? '미사용' : '')}
                                                        </td>
                                                        <td class="table_cell">
                                                            ${Encode.forHtml(list.orgNm)}
                                                        </td>
                                                        <td class="table_cell">
                                                            ${Encode.forHtml(list.empNm)} ${Encode.forHtml(list.rankNm)}
                                                        </td>
                                                        <td class="table_cell">
															<span class="date">
																<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
																<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
																${Encode.forHtml(formatDt)}
															</span>	
														</td>
                                                        <td class="table_cell">
                                                            ${list.readHit}
                                                        </td>
			                                        </tr>
			                                        </c:forEach>
			                                        
			                                        <!-- 글이 없는 경우 -->
			                                        <c:if test="${empty defaultList}">
			                                            <tr>
                                                            <td class="table_cell" align="center" colspan="8">
			                                              	      등록된 글이 없습니다.
			                                                </td>
			                                            </tr>
			                                        </c:if>
												</tbody>
											</table>
											
											<c:if test="${noticeCount gt Const.BLOCKLIST}">
												<div class="paging_area">
													<ul class="paging">
														<li class="">
															${pageMenu}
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
