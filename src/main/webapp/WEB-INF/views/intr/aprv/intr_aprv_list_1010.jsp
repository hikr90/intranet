<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>  

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 검색 조회
	function listCall(f){
		formSubmit("intrAprvInqy1010.do");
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
									<input type="hidden" id="menuUrl" name="menuUrl" value="<c:out value='${param.menuUrl}' />">
									<input type="hidden" id="tempCd" name="tempCd" value="">
									
                                    <h2 class="content_heading">기안 작성</h2>
									<div class="srch_wrap">
										<!-- 양식명 -->
										<div class="srch_area">
											<label class="srch_label">양식명</label>
											<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="<c:out value='${param.srchNm}' />" onkeydown="enterListCall(this.form);">
										
                                            <input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                            <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
										</div>
									</div>
									
									<div class="post_table_wrap scroll_wrap">
										<table class="post_table data_table aprv_table">
											<caption>기안 양식 목록 조회</caption>
											<colgroup>
												<col class="w8per">
												<col class="auto">
												<col class="w12per">
											</colgroup>
											<thead>
												<tr>
													<th class="table_header" scope="col">순번</th>
													<th class="table_header" scope="col">양식명</th>
													<th class="table_header" scope="col">기안 작성</th>
												</tr>
											</thead>
											<tbody>
												<c:forEach var="list" items="${defaultList}">
													<tr>
														<td class="table_cell">
															<c:out value="${list.num}" />
														</td>
														<td class="_title table_cell">
															<c:out value="${list.tempNm}" />
														</td>
														<td class="table_cell">
															<input type="button" class="btn_outline btn_action" value="작성" onclick="detCall('${Encode.forJavaScript(list.tempCd)}');">
														</td>
													</tr>
												</c:forEach>

												<!-- 양식이 없는 경우 -->
												<c:if test="${empty defaultList}">
													<tr>
														<td class="table_cell" colspan="3">
															등록된 양식이 없습니다.
														</td>
													</tr>
												</c:if>
											</tbody>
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
