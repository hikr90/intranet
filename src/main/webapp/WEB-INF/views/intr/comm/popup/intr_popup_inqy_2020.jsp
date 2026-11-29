<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 로그 상세 -->
<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">로그 상세</h3>
	</header>
	<div class="popup_body">
		<!-- 로그 상세 -->
		<div id="logCon" class="post_con"></div>
	</div>
	<footer class="popup_footer">
		<input type="button" class="btn_gray_thin btn_action action_compact" value="닫기" onclick="popClose('log');">
	</footer>
</div>
