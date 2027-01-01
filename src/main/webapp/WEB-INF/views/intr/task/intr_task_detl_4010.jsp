<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<div id="taskDetail">
	<input type="hidden" name="twekId" value="${Encode.forHtmlAttribute(defaultInfo.twekId)}">
	<div class="role_detail_panel">
		<h3 class="role_list_heading">
			주간 업무보고 상세
		</h3>
		<div class="form_panel mg0">
			<dl class="form_row">
				<dt class="form_label">보고 기간</dt>
				<dd class="form_value">
					${Encode.forHtml(defaultInfo.twekSdt)} ~ ${Encode.forHtml(defaultInfo.twekEdt)}
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					금주 업무내용
				</dt>
				<dd class="form_value">
					<div class="week_text scroll_wrap">${Encode.forHtml(defaultInfo.twekWork)}</div>
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					차주 업무계획
				</dt>
				<dd class="form_value">
					<div class="week_text scroll_wrap">${Encode.forHtml(defaultInfo.twekPlan)}</div>
				</dd>
			</dl>
		</div>
	</div>

	<div class="role_detail_actions">
		<input type="button" class="btn_navy_thin btn_action action_compact" value="수정" onclick="modCall();">
		<input type="button" class="btn_gray_thin btn_action action_compact" value="삭제" onclick="delProc();">
	</div>
</div>
