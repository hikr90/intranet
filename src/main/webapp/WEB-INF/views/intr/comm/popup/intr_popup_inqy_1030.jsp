<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 프로젝트 관리 -->
<div id="popArea" class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">프로젝트 조회</h3>
	</header>
	<div class="popup_body">
		<!-- 프로젝트 목록 -->
		<div class="pop_con">
			<h4 class="role_list_heading">프로젝트 목록</h4>
			<div id="projCon" class="lookup_results post_con"></div>
		</div>
	</div>
	<footer class="popup_footer">
		<button type="button" class="btn_navy_thin btn_action action_compact" onclick="popConfirm('proj');">확인</button>
		<button type="button" class="btn_gray_thin btn_action action_compact" onclick="popClose('proj');">취소</button>
	</footer>
</div>
</html>
