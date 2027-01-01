<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(document).ready(function() {
		// 조회 연도와 월을 현재 연월로 초기화
		$("#weekReset").on("click", function() {
			var today = new Date();
			//
			$("#weekYearList").siblings("ul").find("[setCd='" + today.getFullYear() + "']").trigger("click");
			$("#weekMonthList").siblings("ul").find("[setCd='" + (today.getMonth() + 1) + "']").trigger("click");
		});
	});

	// 주간 업무보고 목록 재조회
	function listCall() {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrTaskInqy2011.do',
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
			console.error("[Error] 주간 업무보고 목록 재조회 : ", error.message);
		}
	}

	// 주간 업무보고 상세 조회
	function detCall(twekId) {
		try {
			//
			$("#twekId").val(twekId);
			formSubmit("intrTaskInqy2020.do");
			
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
									<input type="hidden" id="twekId" name="twekId">
									<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<h2 class="content_heading">업무보고 조회</h2>
									<div class="tab_container">
										<div class="tab_wrapper">
											<ul class="tab_list">
												<li class="tab_item"><a class="tab_link" href="${pageContext.request.contextPath}/intrTaskInqy1010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}">일일 업무보고</a></li>
												<li class="tab_item active"><a class="tab_link" href="${pageContext.request.contextPath}/intrTaskInqy2010.do?menuUrl=${Encode.forHtmlAttribute(Encode.forUriComponent(param.menuUrl))}" aria-current="page">주간 업무보고</a></li>
											</ul>
										</div>
									</div>

									<div class="srch_wrap mt5">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label">연도</label>
												<div class="select_wrap">
													<div id="weekYearList" class="sList select_box choice_value">
														${srchYear}년
													</div>
													<input type="hidden" id="srchYear" name="srchYear" value="${srchYear}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="num" begin="${thisYear - 10}" end="${thisYear + 1}">
															<li class="choice_item" setNm="${num}년" setCd="${num}">
																${num}년
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											<div class="srch_area">
												<label class="srch_label">월</label>
												<div class="select_wrap">
													<div id="weekMonthList" class="sList select_box choice_value">
														${srchMonth}월
													</div>
													<input type="hidden" id="srchMonth" name="srchMonth" value="${srchMonth}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="num" begin="1" end="12">
															<li class="choice_item" setNm="${num}월" setCd="${num}">
																${num}월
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
												<input type="button" class="btn_outline btn_action" value="초기화" id="weekReset" onclick="initCall();">
											</div>
										</div>
									</div>

									<div id="reportList" class="post_table_wrap">
										<jsp:include page="intr_task_list_2011.jsp" />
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
