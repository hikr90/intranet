<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<div class="role_detail_panel insa_detail">
	<h3 class="role_list_heading">부서 상세</h3>
	<div class="mg0 form_panel">
		<dl class="form_row">
			<dt class="form_label">부서명</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.orgNm)}
			</dd>
		</dl>
		<dl class="form_row">
			<dt class="form_label">부서 설명</dt>
			<dd class="form_value">
				${Encode.forHtml(defaultInfo.orgDesc)}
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
