<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 배너 등록
	function regCall(){
		try {
			//
			formSubmit("intrBanrInqy1020.do");

		} catch (error) {
	        console.error("[Error] 배너 등록 : ", error.message);
		}
	}

	// 배너 상세
	function detCall(banrId) {
		try {
			//
			$("#banrId").val(banrId);
			formSubmit("intrBanrInqy1030.do");

		} catch (error) {
	        console.error("[Error] 배너 상세 : ", error.message);
		}
	}

	// 검색 조회
	function listCall(f){
		try {
			//
			formSubmit("intrBanrInqy1010.do");

		} catch (error) {
	        console.error("[Error] 검색 조회 : ", error.message);
		}
	}

	// 배너 삭제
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
	   				url:	"intrBanrProc1020.do",
	   				data:	{
	   					"deleteList":deleteList
	   				},
	   				success : function(data){
	   					//
	   					var json = eval(data);
	   					if(json[0].res=="YES"){
	   	   					//
	   						alert("<spring:message code="PROC.SUCCESS"/>");
	   	   					formSubmit("intrBanrInqy1010.do");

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
	        console.error("[Error] 배너 삭제 : ", error.message);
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
										<input type="hidden" id="banrId" name="banrId" value="">
										<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
										<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">

                                        <h2 class="content_heading">배너 관리
											<span class="float_right">
                                                <input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
                                                <input type="button" class="btn_gray_thin btn_action action_compact" value="삭제" onclick="delProc(this.form);">
											</span>
										</h2>

										<div class="srch_wrap">
											<div class="right_srch_area">
												<!-- 게시일자 -->
												<div class="srch_area">
													<label class="srch_label" for="srchSdt">게시일자</label>
													<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}" title="게시 시작일" placeholder="연도-월-일" readonly="readonly" />
													~
													<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}" title="게시 종료일" placeholder="연도-월-일" readonly="readonly" />
												</div>

												<!-- 배너명 -->
												<div class="float_right">
													<div class="srch_area">
														<label class="srch_label" for="srchNm">배너명</label>
														<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall(this.form);">

                                                        <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                        <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
													</div>
												</div>
											</div>
										</div>

										<div class="post_table_wrap">
											<c:set var="banrCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
											<table class="post_table data_table">
												<caption>배너 목록 조회</caption>
												<colgroup>
													<col class="w5per">
													<col class="w5per">
													<col class="auto">
													<col class="w15per">
													<col class="w15per">
													<col class="w10per">
													<col class="w15per">
												</colgroup>
												<thead>
													<tr>
                                                        <th class="table_header" scope="col">
															<span class="check_box">
                                                                <input type="checkbox" id="banrSelectAll" class="checkbox_input check_box everyChk" aria-label="전체 선택">
                                                                <label class="checkbox_label" for="banrSelectAll"><span class="checkbox_mark"></span></label>
															</span>
														</th>
                                                        <th class="table_header" scope="col">번호</th>
                                                        <th class="table_header" scope="col">배너명</th>
                                                        <th class="table_header" scope="col">게시 시작일</th>
                                                        <th class="table_header" scope="col">게시 종료일</th>
                                                        <th class="table_header" scope="col">사용여부</th>
                                                        <th class="table_header" scope="col">등록자</th>
													</tr>
												</thead>
												<tbody>
													<c:forEach var="list" items="${defaultList}" varStatus="status">
														<tr>
                                                            <td class="table_cell">
																<span class="check_box">
                                                                    <input type="checkbox" name="checkBox" class="checkbox_input check_box deleteIdx" id="deleteIdx${status.index}" value="${Encode.forHtmlAttribute(list.banrId)}" aria-label="${Encode.forHtmlAttribute(list.banrNm)} 선택">
                                                                    <label class="checkbox_label" for="deleteIdx${status.index}"><span class="checkbox_mark"></span></label>
																</span>
															</td>
                                                            <td class="table_cell">
                                                                ${list.listCnt - list.num + 1}
                                                            </td>
                                                            <td class="_title table_cell">
																<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.banrId)}');">
																	${Encode.forHtml(list.banrNm)}
																</a>
															</td>
                                                            <td class="table_cell"><span class="date">${Encode.forHtml(list.banrSdt)}</span></td>
                                                            <td class="table_cell"><span class="date">${Encode.forHtml(list.banrEdt)}</span></td>
                                                            <td class="table_cell">
                                                                ${list.useYn eq 'Y' ? '사용' : (list.useYn eq 'N' ? '미사용' : '')}
                                                            </td>
                                                            <td class="table_cell">
                                                                ${Encode.forHtml(list.empNm)}
                                                            </td>
														</tr>
													</c:forEach>

													<!-- 배너가 없는 경우 -->
													<c:if test="${empty defaultList}">
														<tr>
                                                            <td class="table_cell" align="center" colspan="7">조회된 배너가 없습니다.</td>
														</tr>
													</c:if>
												</tbody>
											</table>

											<c:if test="${banrCount gt Const.BLOCKLIST}">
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
