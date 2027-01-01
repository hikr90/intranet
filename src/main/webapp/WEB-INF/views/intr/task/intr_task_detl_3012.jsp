<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<div id="taskEdit">
	<input type="hidden" id="tdyId" name="tdyId" value="${Encode.forHtmlAttribute(defaultInfo.tdyId)}">
	<input type="hidden" id="tdySno" name="tdySno" value="${Encode.forHtmlAttribute(defaultInfo.tdySno)}">
	<div class="role_detail_panel">
		<h3 class="role_list_heading">업무 수정</h3>
		
		<div class="form_panel mg0">
			<dl class="form_row">
				<dt class="form_label">업무일자</dt>
				<dd class="form_value">
					${Encode.forHtml(defaultInfo.tdyDt)}
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">프로젝트</dt>
				<dd class="form_value">
					${Encode.forHtml(defaultInfo.projTitle)}
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					업무시간 <span class="required_mark">*</span>
				</dt>
				<dd class="form_value">
					<input type="text" class="w20per form_input" id="tdyHh" name="tdyHh" value="${defaultInfo.tdyHh}" title="업무(시간)" inputmode="numeric" maxlength="2" oninput="numProc(this);" isRequired="Y">시간
					<input type="text" class="w20per form_input" id="tdyMm" name="tdyMm" value="${defaultInfo.tdyMm}" title="업무(분)" inputmode="numeric" maxlength="2" oninput="numProc(this);" isRequired="Y">분
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					<label for="tdyWork">
						업무내용 <span class="required_mark">*</span>
					</label>
				</dt>
				<dd class="form_value">
					<textarea class="form_textarea" id="tdyWork" name="tdyWork" title="업무내용" placeholder="◎ 업무 내용 1&#10;◎ 업무 내용 2&#10;◎ 업무 내용 3" isRequired="Y">${Encode.forHtml(defaultInfo.tdyWork)}</textarea>
				</dd>
			</dl>
		</div>
	</div>
	
	<div class="role_detail_actions">
		<input type="button" id="saveBtn" class="btn_navy_thin btn_action action_compact" value="수정" onclick="modProc();">
		<input type="button" class="btn_outline btn_action action_compact" id="cancelBtn" value="취소">
	</div>
</div>
