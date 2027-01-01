<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<ul id="fileUl" class="attachment_list">
	<c:forEach var="list" items="${fileList}" varStatus="status">
		<li class="attachment_row">
			<img class="attachment_icon" src="resources/images/icon/icon_attach.png" alt="">
			<span class="attachment_name" title="${Encode.forHtmlAttribute(list.fileNm)}">
				${Encode.forHtml(list.fileNm)}
			</span>
			<span class="attachment_size" fileSize="${Encode.forHtmlAttribute(list.fileSize)}"></span>
			<c:if test="${param.attachmentEditable eq 'true'}">
				<input type="hidden" name="none${status.index}" value="${Encode.forHtmlAttribute(list.fileSno)}" deleteName="delete${status.index}">
				<button type="button" class="attachment_remove" title="첨부파일 삭제">×</button>
			</c:if>
			<c:if test="${param.attachmentDownload eq 'true'}">
				<button type="button" class="attachment_download" onclick="fileProc('${Encode.forJavaScript(list.fileId)}', '${Encode.forJavaScript(list.fileSno)}');">다운로드</button>
			</c:if>
		</li>
	</c:forEach>
</ul>
