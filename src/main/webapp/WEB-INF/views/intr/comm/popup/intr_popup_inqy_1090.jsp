<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 회의 관리 -->
<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">회의 관리</h3>
	</header>

	<div class="popup_body">
		<div id="mtgCon" class="post_con"></div>
	</div>
	
	<footer class="popup_footer">
		<button type="button" class="btn_gray_thin detBtn float_left btn_action action_compact hide" onclick="delProc();">삭제</button>
		<button type="button" class="btn_blue_thin detBtn btn_action action_compact hide" onclick="modCall();">수정</button>
		<button type="button" class="btn_blue_thin regBtn btn_action action_compact hide" onclick="regProc();">등록</button>
		<button type="button" class="btn_blue_thin modBtn btn_action action_compact hide" onclick="modProc();">저장</button>
		<button type="button" class="btn_gray_thin closeBtn btn_action action_compact" onclick="popClose('mtg');">닫기</button>
	</footer>
</div>
