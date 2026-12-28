<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<div id="taskEdit">
	<div class="role_detail_panel">
		<h3 class="role_list_heading">업무 등록</h3>
		
		<div class="form_panel mg0">
			<dl class="form_row">
				<dt class="form_label">
					<label for="tdyDt">
						업무일자 <span class="required_mark">*</span>
					</label>
				</dt>
				<dd class="form_value">
					<input type="text" class="srch_cdt_date form_input" id="tdyDt" name="tdyDt" value="${Encode.forHtmlAttribute(param.tdyDt)}" title="업무일자" readonly="readonly" isRequired="Y">
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					프로젝트 <span class="required_mark">*</span>
				</dt>
				<dd class="form_value">
					<input type="hidden" id="projPcd" name="projId">
					<input type="text" id="projPnm" class="form_input" title="프로젝트명" readonly="readonly" isRequired="Y">
					<input type="button" class="btn_blue btn_action" id="projBtn" value="선택">
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					업무시간 <span class="required_mark">*</span>
				</dt>
				<dd class="form_value">
					<input type="text" class="w20per form_input" id="tdyHh" name="tdyHh" title="업무(시간)" inputmode="numeric" maxlength="2" oninput="numProc(this);" isRequired="Y">시간
					<input type="text" class="w20per form_input" id="tdyMm" name="tdyMm" title="업무(분)" inputmode="numeric" maxlength="2" oninput="numProc(this);" isRequired="Y">분
				</dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">
					<label for="tdyWork">
						업무내용 <span class="required_mark">*</span>
					</label>
				</dt>
				<dd class="form_value">
					<textarea class="form_textarea" id="tdyWork" name="tdyWork" title="업무내용" placeholder="◎ 업무 내용 1&#10;◎ 업무 내용 2&#10;◎ 업무 내용 3" isRequired="Y"></textarea>
				</dd>
			</dl>
		</div>
	</div>
	
	<div class="role_detail_actions">
		<input type="button" id="saveBtn" class="btn_navy_thin btn_action action_compact" value="등록" onclick="regProc();">
		<input type="button" class="btn_outline btn_action action_compact" id="cancelBtn" value="취소">
	</div>
</div>
