<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- 로그 메세지 조회 -->
<div class="post_view mg0 form_panel popup_log_form">
	<dl class="form_row">
		<dt class="form_label">요청자</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.orgNm)} ${Encode.forHtml(defaultInfo.empNm)}
		</dd>
		<dt class="form_label">요청일자</dt>
		<dd class="form_value"><span class="date">${Encode.forHtml(defaultInfo.regDt)}</span></dd>
	</dl>
	<dl class="post_info form_row">
		<dt class="form_label">요청 URI</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.requestUri)}
		</dd>
		<dt class="form_label">요청자 IP</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.ipAddress)}
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">메시지</dt>
		<dd class="form_value">
			<div class="popup_log_message">${Encode.forHtml(defaultInfo.logMsg)}</div>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">상세 내용</dt>
		<dd class="form_value form_content">
			<div class="popup_log_text">${Encode.forHtml(defaultInfo.logCont)}</div>
		</dd>
	</dl>
</div><!-- End post_view -->
