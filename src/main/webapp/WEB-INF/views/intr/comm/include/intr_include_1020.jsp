<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>

<footer class="footer_wrap">
	<div class="footer_area">
		<div class="footer_info">
			<address class="footer_address">서울 마포구 서강로 136 아이비타워 2,3층</address>
			<p class="copy footer_copy">Copyrights (C) 2020 KOREA IT ACADEMY. ALL rights reserved.</p>
		</div>
	</div>
</footer>

<!-- 로그아웃 -->
<form id="logoutForm" method="post" action="${pageContext.request.contextPath}/intrMainProc1020.do" hidden>
	<input type="hidden" name="${Encode.forHtmlAttribute(_csrf.parameterName)}" value="${Encode.forHtmlAttribute(_csrf.token)}">
</form>
