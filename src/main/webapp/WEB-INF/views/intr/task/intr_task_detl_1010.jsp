<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 일일 업무보고 목록 조회
	function listCall() {
		try {
			//
			formSubmit("intrTaskInqy1010.do");
			
		} catch (error) {
			console.error("[Error] 목록 조회 : ", error.message);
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
									<input type="hidden" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
									<input type="hidden" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
									<input type="hidden" name="srchProjId" value="${Encode.forHtmlAttribute(param.srchProjId)}">
									<input type="hidden" name="srchProjNm" value="${Encode.forHtmlAttribute(param.srchProjNm)}">
									<input type="hidden" name="srchOrgCd" value="${Encode.forHtmlAttribute(param.srchOrgCd)}">
									<input type="hidden" name="srchOrgNm" value="${Encode.forHtmlAttribute(param.srchOrgNm)}">
									<input type="hidden" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
									<input type="hidden" name="srchCont" value="${Encode.forHtmlAttribute(param.srchCont)}">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<h2 class="content_heading document_heading">일일 업무보고 상세
										<button type="button" class="btn_outline btn_action action_compact" onclick="listCall();">목록으로</button>
									</h2>
									<c:set var="defaultInfo" value="${defaultList[0]}" />
									<div class="post_view form_panel form_document">
										<dl class="form_row">
											<dt class="form_label">부서</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.orgNm)}
											</dd>
											<dt class="form_label">작성자</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.empNm)} ${Encode.forHtml(defaultInfo.rankNm)}
											</dd>
										</dl>
										<dl class="form_row">
											<dt class="form_label">업무일자</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.tdyDt)}
											</dd>
											<dt class="form_label">총 업무시간</dt>
											<dd class="form_value">
												<fmt:formatNumber value="${(defaultInfo.totalMm - defaultInfo.totalMm mod 60) div 60}" pattern="0"/>시간 <fmt:formatNumber value="${defaultInfo.totalMm mod 60}" pattern="00"/>분
											</dd>
										</dl>
										<c:forEach var="list" items="${defaultList}">
											<dl class="form_row">
												<dt class="form_label">프로젝트명</dt>
												<dd class="form_value">
													${Encode.forHtml(list.projTitle)}
												</dd>
												<dt class="form_label">업무시간</dt>
												<dd class="form_value">
													${list.tdyHh}시간 <fmt:formatNumber value="${list.tdyMm}" pattern="00"/>분
												</dd>
											</dl>
											<dl class="form_row">
												<dt class="form_label">업무내용</dt>
												<dd class="form_value form_content">
													<div class="report_work">${Encode.forHtml(list.tdyWork)}</div>
												</dd>
											</dl>
										</c:forEach>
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
