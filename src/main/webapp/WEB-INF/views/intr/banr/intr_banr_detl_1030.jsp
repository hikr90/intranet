<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
	<script type="text/javascript">
		var banrPreviewUrl;

		// 배너 미리보기
		function previewBanner(f) {
			// 이미지 확장자 검증
			var file = $(f).prop("files")[0];
			if (file && !/\.(jpe?g|png)$/i.test(file.name)) {
				alert("<spring:message code="BANR.FILE.EXT"/>");
				$(f).val("");
				file = null;
			}

			// 이전 미리보기 주소 해제 및 새 주소 생성
			if (banrPreviewUrl) URL.revokeObjectURL(banrPreviewUrl);
			banrPreviewUrl = file ? URL.createObjectURL(file) : null;

			// 미리보기 이미지 갱신
			var image = $("#banrImg");
			var source = banrPreviewUrl || image.attr("savedSrc");
			if (source) {
				image.attr("src", source);
			} else {
				image.removeAttr("src");
			}
			image.prop("hidden", !source);

			// 파일명 표시
			var filename = $("#fileNm");
			filename.val(file ? file.name : filename.prop("defaultValue"));
			$("#isUploadImg").val(file ? "Y" : "");
		}

		// 외부 링크 확인
		function checkBanrUrl() {
			var link = $("#banrUrl").val().trim();
			if (!link) return true;
			if (/^www\./i.test(link)) link = "https://" + link;
			//
			try {
				//
				var url = new URL(link, window.location.href);
				return (url.protocol == "http:" || url.protocol == "https:") && url.origin != window.location.origin;
					
			} catch (error) {
				return false;
			}
		}

		// 배너 수정 처리
		function modProc(f) {
			try {
				// 유효성 검증
				if (!requiredProc()) return;

				// 링크 URL 확인
				if (!checkBanrUrl()) {
					alert("<spring:message code="BANR.URL.EXTERNAL"/>");
					return;
				}

				if ($("#srchSdt").val() > $("#srchEdt").val()) {
					alert("<spring:message code="BANR.DT.PAST"/>");
					return;
				}

				if (confirm("수정하시겠습니까?")) {
					var fileList = setFormData();
					//
					$.ajax({
						url: "intrBanrProc1030.do",
						processData: false,
						contentType: false,
						data: fileList,
						type: 'post',
						success: function (data) {
							//
							var json = eval(data);
							if (json[0].res == 'YES') {
								alert("<spring:message code="PROC.SUCCESS"/>");
								detCall();
							} else {
								alert("<spring:message code="PROC.FAIL"/>");
							}
						},
						error: function () {
							alert("<spring:message code="PROC.ERROR"/>");
						}
					});
				}

			} catch (error) {
				console.error("[Error] 배너 수정 처리 : ", error.message);
			}
		}

		// 목록으로
		function backCall() {
			try {
				//
				formSubmit('intrBanrInqy1010.do');

			} catch (error) {
				console.error("[Error] 목록으로 : ", error.message);
			}
		}

		// 상세 화면
		function detCall() {
			try {
				//
				formSubmit('intrBanrInqy1030.do');

			} catch (error) {
				console.error("[Error] 상세 화면 : ", error.message);
			}
		}
	</script>
</head>

<body id="main">
<form id="form" method="POST" enctype="multipart/form-data">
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
								<input type="hidden" name="page" value="${Encode.forHtmlAttribute(param.page)}">
								<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
								<input type="hidden" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
								<input type="hidden" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
								<input type="hidden" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
								<input type="hidden" name="banrId" value="${Encode.forHtmlAttribute(defaultInfo.banrId)}">
								<input type="hidden" name="filetypeCd" value="BANR">
								<input type="hidden" id="isUploadImg" name="isUploadImg" value="">
								
								<div class="post_wrap">
									<h2 class="content_heading">배너 수정
										<span class="float_right"><button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">목록으로</button></span>
									</h2>
									<div class="post_view form_panel">
										<dl class="form_row">
											<dt class="form_label">첨부 파일 <span class="required_mark">*</span></dt>
											<dd class="form_value">
												<div class="file_box form_upload banr_upload">
													<input type="text" id="fileNm" class="form_input" title="첨부 파일" placeholder="이미지 파일은 jpg, jpeg, png 확장자만 지원됩니다." readonly value="${Encode.forHtmlAttribute(defaultInfo.fileNm)}" isRequired="Y">
													<input class="upload_input" type="file" id="fileUpd" aria-label="첨부 파일 업로드" accept=".jpg,.jpeg,.png" onchange="previewBanner(this);">
													<label for="fileUpd" class="upload_label btn_action btn_outline">업로드</label>
												</div>
											</dd>
											<dt class="form_label">등록자</dt>
											<dd class="form_value">
												${Encode.forHtml(defaultInfo.empNm)}
											</dd>
										</dl>
										<dl class="post_info form_row">
											<dt class="form_label"><label for="banrNm">배너명</label> <span class="required_mark">*</span></dt>
											<dd class="form_value">
												<input type="text" id="banrNm" name="banrNm" class="form_input" title="배너명" value="${Encode.forHtmlAttribute(defaultInfo.banrNm)}" isRequired="Y">
											</dd>
											<dt class="form_label">게시일자 <span class="required_mark">*</span></dt>
											<dd class="form_value">
												<fmt:parseDate value="${defaultInfo.banrSdt}" var="banrStart" pattern="yyyyMMdd"/>
												<fmt:formatDate value="${banrStart}" var="banrStartText" pattern="yyyy-MM-dd"/>
												<input type="text" class="srch_cdt_date srchSdt form_input" id="srchSdt" name="banrSdt" value="${Encode.forHtmlAttribute(banrStartText)}" title="게시일자 (시작)" readonly isRequired="Y">
												~
												<fmt:parseDate value="${defaultInfo.banrEdt}" var="banrEnd" pattern="yyyyMMdd"/>
												<fmt:formatDate value="${banrEnd}" var="banrEndText" pattern="yyyy-MM-dd"/>
												<input type="text" class="srch_cdt_date srchEdt form_input" id="srchEdt" name="banrEdt" value="${Encode.forHtmlAttribute(banrEndText)}" title="게시일자 (종료)" readonly isRequired="Y">
											</dd>
										</dl>
										<dl class="post_info form_row">
											<dt class="form_label"><label for="banrUrl">링크 URL</label></dt>
											<dd class="form_value">
												<input type="text" id="banrUrl" name="banrUrl" class="form_input" value="${Encode.forHtmlAttribute(defaultInfo.banrUrl)}" placeholder="https://www.example.com">
											</dd>
											<dt class="form_label">사용여부</dt>
											<dd class="form_value form_pair">
												<div class="radio_box enter-check_box">
													<span class="radio-area">
														<input class="radio_input" type="radio" id="chk-yes" name="useYn" value="Y" <c:if test="${defaultInfo.useYn eq 'Y'}">checked</c:if>>
														<label class="radio_label_lead radio_label" for="chk-yes">Y<span class="radio_mark"></span></label>
													</span>
													<span class="radio-area">
														<input class="radio_input" type="radio" id="chk-no" name="useYn" value="N" <c:if test="${defaultInfo.useYn eq 'N'}">checked</c:if>>
														<label class="radio_label" for="chk-no">N<span class="radio_mark"></span></label>
													</span>
												</div>
											</dd>
										</dl>
										<dl class="form_row">
												<dt class="form_label">미리보기</dt>
												<dd class="post_text form_value form_content">
													<c:if test="${not empty defaultInfo.fileNm}">
														<c:url var="banrImageUrl" value="/intrBanrInqy1099.do">
															<c:param name="fileId" value="${defaultInfo.fileId}"/>
														</c:url>
													</c:if>
													<img id="banrImg" class="banr_preview_image" alt="배너 이미지" savedSrc="${Encode.forHtmlAttribute(banrImageUrl)}"
														<c:if test="${empty banrImageUrl}">hidden</c:if>
														<c:if test="${not empty banrImageUrl}">src="${Encode.forHtmlAttribute(banrImageUrl)}"</c:if>>
												</dd>
										</dl>
									</div>
									<div class="btn_right btn_wrap">
										<button type="button" class="btn_navy_thin btn_action action_compact" onclick="modProc(this.form);">수정완료</button>
										<button type="button" class="btn_outline btn_action action_compact" onclick="detCall();">취소</button>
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
