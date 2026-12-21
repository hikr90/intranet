<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- API 관리 -->
<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">API 조회</h3>
	</header>
	<div class="popup_body">
		<!-- API 상세 -->
		<div id="qryCon" class="post_con"></div>
	</div>
	<footer class="popup_footer">
		<button type="button" class="btn_blue_thin btn_action action_compact" onclick="copyUrl('#jObj');">복사</button>
		<button type="button" class="btn_gray_thin btn_action action_compact" onclick="popClose('qry');">닫기</button>
	</footer>
</div>

