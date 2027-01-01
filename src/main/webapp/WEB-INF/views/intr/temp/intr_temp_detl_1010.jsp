<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.intr.utils.XssUtils" %>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<script>
	$(document).ready(function() {
		CKEDITOR.replace('editor', {
			height: 500,
			startupShowBorders: false,
			on: {
				configLoaded: function() {
					this.config.extraAllowedContent += ';td p[id]';
				}
			}
		});
	});
</script>

<div class="mt0 form_panel template_fields">
	<div class="template_metadata">
		<dl class="form_row">
			<dt class="form_label">
				<label for="tempNm">양식명 <span class="required_mark">*</span></label>
			</dt>
			<dd class="form_value">
				<input class="form_input" type="text" id="tempNm" title="양식명" name="tempNm" value="${Encode.forHtmlAttribute(defaultInfo.tempNm)}" isRequired="Y">
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label" id="templateUseLabel">사용 여부</dt>
			<dd class="form_value">
				<div class="radio_box" role="group" aria-labelledby="templateUseLabel">
					<input class="radio_input" type="radio" id="templateUseYes" name="useYn" value="Y" <c:if test="${defaultInfo.useYn eq 'Y'}">checked</c:if>>
					<label class="radio_label_lead radio_label" for="templateUseYes">사용<span class="radio_mark"></span></label>
					<input class="radio_input" type="radio" id="templateUseNo" name="useYn" value="N" <c:if test="${defaultInfo.useYn eq 'N'}">checked</c:if>>
					<label class="radio_label ml10" for="templateUseNo">미사용<span class="radio_mark"></span></label>
				</div>
			</dd>
		</dl>
	</div>

	<!-- 양식 내용 -->
    <textarea class="form_textarea" id="editor" name="tempCont" title="양식 내용" isRequired="Y">${Encode.forHtml(XssUtils.sanitize(defaultInfo.tempCont))}</textarea>
</div>
