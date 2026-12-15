<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 결재의견 관리 -->
<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">결재 의견 입력</h3>
	</header>
	<div class="popup_body">
		<!-- 결재 의견 입력 -->
		<div id="opinCon" class="post_con inline_flex"></div>
	</div>
	<footer class="popup_footer">
		<input type="button" class="btn_blue_thin btn_action action_compact" value="확인" onclick="aprvOpinProc('opin');">
		<input type="button" class="btn_outline btn_action action_compact" value="취소" onclick="popClose('opin');">
	</footer>
</div>
