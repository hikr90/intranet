<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
	<script type="text/javascript">
		// 목록으로
		function listCall() {
			try {
				//
				formSubmit('intrBanrInqy1010.do');

			} catch (error) {
		        console.error("[Error] 목록으로 : ", error.message);
			}
		}

		// 수정 화면
		function modCall() {
			try {
				//
				formSubmit('intrBanrInqy1040.do');

			} catch (error) {
		        console.error("[Error] 수정 화면 : ", error.message);
			}
		}
	</script>
</head>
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
								<input type="hidden" id="banrId" name="banrId" value="${Encode.forHtmlAttribute(defaultInfo.banrId)}">
								<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
								<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
								<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
								<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">

								<div class="post_wrap">
                                    <h2 class="content_heading document_heading">배너 상세
                                        <button type="button" class="btn_outline btn_action action_compact" onclick="listCall();">목록으로</button>
                                    </h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row">
                                            <dt class="form_label">첨부 파일</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.fileNm)}
                                            </dd>
                                            <dt class="form_label">등록자</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.empNm)}
                                            </dd>
										</dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">배너명</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.banrNm)}
                                            </dd>
                                            <dt class="form_label">게시일자</dt>
                                            <dd class="form_value">
												<span class="date">
													<fmt:parseDate value="${defaultInfo.banrSdt}" var="parseSdt" pattern="yyyyMMdd"/>
													<fmt:formatDate value="${parseSdt}" var="formatSdt" pattern="yyyy-MM-dd"/>
													<fmt:parseDate value="${defaultInfo.banrEdt}" var="parseEdt" pattern="yyyyMMdd"/>
													<fmt:formatDate value="${parseEdt}" var="formatEdt" pattern="yyyy-MM-dd"/>
													${Encode.forHtml(formatSdt)} ~ ${Encode.forHtml(formatEdt)}
												</span>
											</dd>
										</dl>
                                        <dl class="post_info form_row">
                                            <dt class="form_label">링크 URL</dt>
                                            <dd class="form_value">
                                                ${Encode.forHtml(defaultInfo.banrUrl)}
                                            </dd>
                                            <dt class="form_label">사용여부</dt>
                                            <dd class="form_value">
                                                ${defaultInfo.useYn eq 'Y' ? '사용' : (defaultInfo.useYn eq 'N' ? '미사용' : '')}
                                            </dd>
										</dl>
                                        <dl class="form_row">
                                            <dt class="form_label">미리보기</dt>
                                            <dd class="post_text form_value form_content">
												<c:if test="${not empty defaultInfo.fileNm}">
													<c:url var="banrImageUrl" value="/intrBanrInqy1099.do">
														<c:param name="fileId" value="${defaultInfo.fileId}"/>
													</c:url>
													<img id="banrImg" class="banr_preview_image banr_detail_preview" src="${Encode.forHtmlAttribute(banrImageUrl)}" alt="배너 이미지">
												</c:if>
											</dd>
										</dl>
									</div><!-- End post_view -->

                                    <div class="btn_right btn_wrap">
										<div class="float_right">
                                            <button type="button" class="btn_navy_thin btn_action action_compact" onclick="modCall();">수정</button>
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
