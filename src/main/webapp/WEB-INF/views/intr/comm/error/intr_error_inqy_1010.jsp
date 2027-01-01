<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:set var="errorCode" value="${requestScope['jakarta.servlet.error.status_code']}" />
<fmt:setBundle basename="message.message" var="messages" />

<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>INTR EMP SYSTEM</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath }/resources/font/font.css" media="all">
	<link rel="stylesheet" href="${pageContext.request.contextPath }/resources/css/common.css" media="all">
	<link rel="stylesheet" href="${pageContext.request.contextPath }/resources/css/layout.css" media="all">
</head>
<body>
	<main class="error_wrap">
		<div class="error_code">
			${Encode.forHtml(errorCode)}
		</div>
		<h1><fmt:message key="ERROR.${errorCode}.TITLE" bundle="${messages}" /></h1>
		<p><fmt:message key="ERROR.${errorCode}.MESSAGE" bundle="${messages}" /></p>
		
		<div>
			<button type="button" class="btn_action btn_outline" onclick="history.back()">이전 페이지</button>
			<button type="button" class="btn_action btn_blue" onclick="location.href='${pageContext.request.contextPath}/${sessionScope.menuType eq '1' ? 'intrMainInqy1030.do' : 'intrMainInqy1020.do'}'">메인으로</button>
		</div>
	</main>
</body>
</html>
