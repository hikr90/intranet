<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>

<div class="role_detail_panel">
	<h3 class="role_list_heading">그룹코드 수정</h3>
	<div class="mg0 form_panel">
		<dl class="form_row grp_code_pair">
			<dt class="form_label">그룹키</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.grpKey)}
			</dd>
			<dt class="form_label">
				<label for="grpNm">그룹코드명 <span class="required_mark">*</span></label>				
			</dt>
			<dd class="form_value">
				<input type="text" id="grpNm" name="grpNm" class="form_input" title="그룹코드명" maxlength="20" isRequired="Y" value="${Encode.forHtmlAttribute(defaultInfo.grpNm)}">
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label"><label for="grpDesc">설명 <span class="required_mark">*</span></label></dt>
			<dd class="form_value">
				<input type="text" id="grpDesc" name="grpDesc" class="form_input" title="설명" isRequired="Y" maxlength="100" value="${Encode.forHtmlAttribute(defaultInfo.grpDesc)}">
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">사용여부</dt>
			<dd class="form_value">
				<div class="radio_box enter-check_box">
					<span class="radio-area">
	                    <input class="radio_input" type="radio" id="chk-yes" name="useYn" value="Y" <c:if test="${defaultInfo.useYn eq 'Y'}">checked</c:if>>
	                    <label class="radio_label_lead radio_label" for="chk-yes">사용<span class="radio_mark"></span></label>

	                    <input class="radio_input" type="radio" id="chk-no" name="useYn" value="N" <c:if test="${defaultInfo.useYn ne 'Y'}">checked</c:if>>
	                    <label for="chk-no" class="radio_label ml10">미사용<span class="radio_mark"></span></label>
					</span>
				</div>
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">비고</dt>
			<dd class="form_value">
				<textarea class="form_textarea" rows="5" cols="30" title="비고" id="remark" name="remark">${Encode.forHtml(defaultInfo.remark)}</textarea>
			</dd>
		</dl>
	</div>
</div>
<div class="role_detail_actions">
	<button type="button" class="btn_navy_thin btn_action action_compact" onclick="modProc(this.form);">수정완료</button>
	<button type="button" class="btn_outline btn_action action_compact" onclick="detCall($('#grpCd').val());">취소</button>
</div>
