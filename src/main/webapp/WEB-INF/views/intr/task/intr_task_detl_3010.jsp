<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="role_detail_panel" id="taskDetail">
	<h3 class="role_list_heading">업무 상세</h3>
	
	<div id="taskItems" class="scroll_wrap">
		<c:forEach var="list" items="${defaultList}">
			<section>
				<div class="form_panel mg0">
					<dl class="form_row">
						<dt class="form_label">프로젝트명</dt>
						<dd class="form_value task_name">
							${Encode.forHtml(list.projTitle)}
						</dd>
					</dl>
					<dl class="form_row">
						<dt class="form_label">업무시간</dt>
						<dd class="form_value task_time">
							${list.tdyHh}시간 ${list.tdyMm lt 10 ? '0' : ''}${list.tdyMm}분
						</dd>
					</dl>
					<dl class="form_row">
						<dt class="form_label">업무내용</dt>
						<dd class="form_value task_work">${Encode.forHtml(list.tdyWork)}</dd>
					</dl>
				</div>
				
				<div class="role_detail_actions">
					<button type="button" class="btn_navy_thin btn_action action_compact" tdyId="${Encode.forHtmlAttribute(list.tdyId)}" tdySno="${Encode.forHtmlAttribute(list.tdySno)}" onclick="modCall(this);">수정</button>
					<button type="button" class="btn_gray_thin btn_action action_compact" tdyId="${Encode.forHtmlAttribute(list.tdyId)}" tdySno="${Encode.forHtmlAttribute(list.tdySno)}" onclick="delProc(this);">삭제</button>
				</div>
			</section>
		</c:forEach>
	</div>
</div>
