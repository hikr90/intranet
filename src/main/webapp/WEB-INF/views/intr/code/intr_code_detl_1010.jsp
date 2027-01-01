<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>

<div class="role_detail_panel">
	<h3 class="role_list_heading">그룹코드 상세</h3>
	<div class="mg0 form_panel">
		<dl class="form_row grp_code_pair">
			<dt class="form_label">그룹키</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.grpKey)}
			</dd>
			<dt class="form_label">그룹코드명</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.grpNm)}
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">설명</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.grpDesc)}
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">사용여부</dt>
			<dd class="form_value">
				${defaultInfo.useYn eq 'Y' ? '사용' : '미사용'}
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">비고</dt>
			<dd class="form_value">
				<div class="role_remark_display">
					${Encode.forHtml(defaultInfo.remark)}
				</div>
			</dd>
		</dl>
	</div>
</div>
<div class="role_detail_actions">
	<button type="button" class="btn_navy_thin btn_action action_compact" onclick="modCall(this.form);">수정</button>
	<button type="button" class="btn_gray_thin btn_action action_compact" onclick="delProc(this.form);">삭제</button>
</div>
