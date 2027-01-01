<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 일일 업무보고 목록 재조회
	function listCall() {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrTaskInqy1011.do',
				data : $("#form").serialize(),
				dataType : 'html',
				success : function(data) {
					$("#reportList").html(data);
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
			
		} catch (error) {
			console.error("[Error] 일일 업무보고 목록 재조회 : ", error.message);
		}
	}

	// 일일 업무보고 상세 조회
	function detCall(tdyId) {
		try {
			//
			$("#tdyId").val(tdyId);
			formSubmit("intrTaskInqy1020.do");
			
		} catch (error) {
			console.error("[Error] 상세 조회 : ", error.message);
		}
	}
</script>

<body id="main">
<form id="form" name="form" method="POST" onsubmit="return false;">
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
								<div class="post_wrap report_admin">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" id="tdyId" name="tdyId">
									<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<h2 class="content_heading">업무보고 조회</h2>
									<div class="tab_container">
										<div class="tab_wrapper">
											<ul class="tab_list">
												<li class="tab_item active"><a class="tab_link" href="${pageContext.request.contextPath}/intrTaskInqy1010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}" aria-current="page">일일 업무보고</a></li>
												<li class="tab_item"><a class="tab_link" href="${pageContext.request.contextPath}/intrTaskInqy2010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}">주간 업무보고</a></li>
											</ul>
										</div>
									</div>

									<div class="srch_wrap mt5">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label">업무일자</label>
												<input type="text" class="srch_cdt_date srchSdt" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(srchSdt)}" placeholder="연도-월-일" readonly>
												~
												<input type="text" class="srch_cdt_date srchEdt" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(srchEdt)}" placeholder="연도-월-일" readonly>
											</div>
											<div class="srch_area">
												<label class="srch_label">프로젝트</label>
												<div class="select_wrap">
													<div id="projList" class="sList select_box choice_value">
														${empty param.srchProjNm ? '전체' : Encode.forHtml(param.srchProjNm)}
													</div>
													<input type="hidden" id="srchProjId" name="srchProjId" value="${Encode.forHtmlAttribute(param.srchProjId)}">
													<input type="hidden" id="srchProjNm" name="srchProjNm" value="${Encode.forHtmlAttribute(param.srchProjNm)}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<li class="choice_item" setNm="전체" setCd="">전체</li>
														<c:forEach var="list" items="${projList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.projTitle)}" setCd="${Encode.forHtmlAttribute(list.projId)}">
																${Encode.forHtml(list.projTitle)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											<div class="srch_area">
												<label class="srch_label">부서</label>
												<div class="select_wrap">
													<div id="orgList" class="sList select_box choice_value">
														${empty param.srchOrgNm ? '전체' : Encode.forHtml(param.srchOrgNm)}
													</div>
													<input type="hidden" id="srchOrgCd" name="srchOrgCd" value="${Encode.forHtmlAttribute(param.srchOrgCd)}">
													<input type="hidden" id="srchOrgNm" name="srchOrgNm" value="${Encode.forHtmlAttribute(param.srchOrgNm)}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<li class="choice_item" setNm="전체" setCd="">전체</li>
														<c:forEach var="list" items="${orgList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.orgNm)}" setCd="${Encode.forHtmlAttribute(list.orgCd)}">
																${Encode.forHtml(list.orgNm)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											<div class="srch_area">
												<label class="srch_label" for="srchNm">작성자</label>
												<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall(this.form);">
											</div>
											<div class="srch_area">
												<label class="srch_label" for="srchCont">업무내용</label>
												<input type="text" id="srchCont" name="srchCont" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchCont)}" onkeydown="enterListCall(this.form);">
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall();">
												<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
											</div>
										</div>
									</div>

									<div id="reportList" class="post_table_wrap">
										<jsp:include page="intr_task_list_1011.jsp" />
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
