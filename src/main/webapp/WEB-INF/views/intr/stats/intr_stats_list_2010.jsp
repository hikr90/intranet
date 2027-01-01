<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 프로젝트 공수 현황 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrStatsInqy2011.do',
				data : $(f).serialize(),
				dataType : 'html',
				success : function(data) {
					$("#statsList").html(data);
					$("#excelArea").toggleClass("hide", !$("#statsList tbody tr").length);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 프로젝트 공수 현황 목록 재조회 : ", error.message);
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
											<span id="excelArea" class="float_right ${empty empList ? 'hide' : ''}">
													<input type="button" class="btn_green_thin btn_action action_compact" value="Excel" onclick="excelDown();">
												</span>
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
													<input type="button" class="btn_outline btn_action" value="초기화" onclick="$('#projList').siblings('ul').find('li').first().trigger('click');">
												</div>
											</div>
										</div>
										<div id="statsList">
											<jsp:include page="intr_stats_list_2011.jsp" />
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
