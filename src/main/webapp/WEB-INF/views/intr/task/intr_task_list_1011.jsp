<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<sec:authentication property="principal" var="loginInfo"/>

<c:forEach var="list" items="${defaultList}" varStatus="status"> 
	<div class="taskArea">
		<div>
            <input type="button" class="btn_gray_thin btn_action action_compact" value="행 삭제" onclick="removeCall(this);">
		</div>
		
        <div class="post_view form_panel">
            <dl class="form_row">
                <dt class="form_label">업무 제목 <span class="required_mark">*</span></dt>
                <dd class="form_value">
                    <input type="text" class="taskTitle form_input" title="업무 제목" value="<c:out value='${list.taskTitle}' />" isRequired="Y">
				</dd>
                <dt class="form_label">등록 일자</dt>
                <dd class="form_value">
					<fmt:parseDate value="${list.taskDt}" var="parseDt" pattern="yyyyMMdd"/>
					<fmt:formatDate value="${parseDt}" var="fomatDt" pattern="yyyy-MM-dd"/>
					<c:out value="${fomatDt}" />
				</dd>
			</dl>
            <dl class="post_info form_row">
                <dt class="form_label">업무 시간 <span class="required_mark">*</span></dt>
                <dd class="form_value">
                    <input type="text" class="w20per taskHh form_input" title="업무(시간)" value="<c:out value='${list.taskHh}' />" placeholder="HH" oninput="numProc(this);" isRequired="Y">
                    <input type="text" class="w20per taskMm form_input" title="업무(분)" value="<c:out value='${list.taskMm}' />" placeholder="MM" oninput="numProc(this);" isRequired="Y">
				</dd>
                <dt class="form_label">등록자</dt>
                <dd class="form_value"><c:out value="${loginInfo.orgNm}" /> <c:out value="${loginInfo.empNm}" /></dd>
			</dl>
			<dl class="form_row">
				<dt class="form_label">프로젝트 <span class="required_mark">*</span></dt>
				<dd class="form_value form_picker">
					<input type="button" class="btn_blue btn_action" value="선택" onclick="taskProjCall(this);">
					<input type="hidden" class="projId" value="<c:out value='${list.projId}' />">
					<input type="text" class="projTitle form_input" title="프로젝트" value="<c:out value='${list.projTitle}' />" readonly="readonly" isRequired="Y">
				</dd>
			</dl>
            <dl class="form_row">
                <dt class="form_label">업무 내용 <span class="required_mark">*</span></dt>
                <dd class="post_text form_value form_content form_content_short">
                    <textarea class="taskCont form_textarea" title="업무 내용" isRequired="Y"><c:out value="${list.taskCont}" /></textarea>
				</dd>
			</dl>
		</div>
	</div>
</c:forEach>
