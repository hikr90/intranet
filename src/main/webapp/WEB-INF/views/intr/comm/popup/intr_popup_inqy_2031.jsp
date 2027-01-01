<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<script>
	$(document).ready(function() {
		// 버튼 제어
		$("#tcalArea .regBtn, #tcalArea .closeBtn").removeClass("hide");
		$("#tcalArea .modBtn, #tcalArea .detBtn, #tcalArea .cancelBtn").addClass("hide");
		
		// 달력 초기화
		initDatepicker("#tcalCon .calendar_entry_form");
	});
</script>

<!-- 개인 일정 등록 -->
<div class="post_view mg0 form_panel calendar_entry_form">
	<dl class="form_row">
		<dt class="form_label">일정 제목</dt>
		<dd class="form_value">
			<input type="text" id="tcalTitle" name="tcalTitle" class="form_input" title="일정 제목" maxlength="100" isRequired="Y">
		</dd>
	</dl>
	<dl class="post_info form_row">
		<dt class="form_label">일정 기간</dt>
		<dd class="form_value">
			
			<input type="text" id="tcalSdt" name="tcalSdt" class="srch_cdt_date srchSdt form_input" title="시작일" value="${Encode.forHtmlAttribute(calDate)}" readonly isRequired="Y">
			~			
			<input type="text" id="tcalEdt" name="tcalEdt" class="srch_cdt_date srchEdt form_input" title="종료일" value="${Encode.forHtmlAttribute(calDate)}" readonly isRequired="Y">
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">공개 범위</dt>
		<dd class="form_value">
			<div class="radio_box enter-check_box">
				<c:forEach var="list" items="${scopList}" varStatus="status">
					<c:if test="${not empty list.codeCd}">
						<span class="radio-area">
							<input type="radio" id="tcalScope${status.index}" name="scopeCd" class="radio_input" value="${Encode.forHtmlAttribute(list.codeCd)}" ${list.codeCd eq defaultScopeCd ? 'checked' : ''}>
							<label class="${status.last ? '' : 'radio_label_lead '}radio_label" for="tcalScope${status.index}">
								${Encode.forHtml(list.codeNm)}
								<span class="radio_mark"></span>
							</label>
						</span>
					</c:if>
				</c:forEach>
			</div>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">내용</dt>
		<dd class="post_text form_value form_content">
			<textarea id="tcalCont" name="tcalCont" class="form_textarea" title="내용" maxlength="1000" isRequired="Y"></textarea>
		</dd>
	</dl>
</div><!-- End post_view -->
