<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<div id="taskEdit">
	<input type="hidden" name="twekSdt" value="${Encode.forHtmlAttribute(defaultInfo.twekSdt)}">
	<div class="role_detail_panel">
		<h3 class="role_list_heading">
			주간 업무보고 수정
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
					<label for="twekWork">
						금주 업무내용 <span class="required_mark">*</span>
					</label>
				</dt>
				<dd class="form_value">
					<textarea class="form_textarea scroll_wrap" id="twekWork" name="twekWork" title="금주 업무내용" isRequired="Y">${Encode.forHtml(defaultInfo.twekWork)}</textarea>
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					<label for="twekPlan">
						차주 업무계획 <span class="required_mark">*</span>
					</label>
				</dt>
				<dd class="form_value">
					<textarea class="form_textarea scroll_wrap" id="twekPlan" name="twekPlan" title="차주 업무계획" isRequired="Y">${Encode.forHtml(defaultInfo.twekPlan)}</textarea>
				</dd>
			</dl>
		</div>
	</div>

	<div class="role_detail_actions">
		<input type="button" class="btn_blue_thin btn_action week_import" value="일일업무 가져오기" onclick="dayCall();">
		<input type="button" class="btn_blue_thin btn_action action_compact" value="저장" onclick="saveProc();">
		<input type="button" class="btn_outline btn_action action_compact" value="취소" id="cancelBtn">
	</div>
</div>
