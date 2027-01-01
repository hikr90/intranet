<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 주간 업무보고 목록 조회
	function backCall() {
		try {
			//
			formSubmit("intrTaskInqy2010.do");
			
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
									<input type="hidden" name="srchYear" value="${Encode.forHtmlAttribute(param.srchYear)}">
									<input type="hidden" name="srchMonth" value="${Encode.forHtmlAttribute(param.srchMonth)}">
									<input type="hidden" name="srchOrgCd" value="${Encode.forHtmlAttribute(param.srchOrgCd)}">
									<input type="hidden" name="srchOrgNm" value="${Encode.forHtmlAttribute(param.srchOrgNm)}">
									<input type="hidden" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
									<input type="hidden" name="srchCont" value="${Encode.forHtmlAttribute(param.srchCont)}">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<h2 class="content_heading document_heading">주간 업무보고 상세
										<button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">목록으로</button>
									</h2>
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
											<dt class="form_label">보고 기간</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.twekSdt)} ~ ${Encode.forHtml(defaultInfo.twekEdt)}
											</dd>
											<dt class="form_label">등록일자</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.regDt)}
											</dd>
										</dl>
										<div class="report_week">
											<dl class="form_row">
												<dt class="form_label">금주 업무내용</dt>
												<dd class="form_value form_content">
													<div class="report_work">${Encode.forHtml(defaultInfo.twekWork)}</div>
												</dd>
											</dl>
											<dl class="form_row">
												<dt class="form_label">차주 업무계획</dt>
												<dd class="form_value form_content">
													<div class="report_work">${Encode.forHtml(defaultInfo.twekPlan)}</div>
												</dd>
											</dl>
										</div>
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
