<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 개인 일정 관리 -->
<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">개인 일정 관리</h3>
	</header>

	<div class="popup_body calendar_popup">
		<!-- 개인 일정 등록 및 상세 -->
		<div id="tcalCon" class="post_con popup_content inline_flex"></div>
	</div>

	<footer class="popup_footer">
		<button type="button" class="btn_blue_thin detBtn btn_action action_compact hide" onclick="modCall();">수정</button>
		<button type="button" class="btn_navy_thin modBtn float_left btn_action action_compact hide" onclick="delProc();">삭제</button>
		<button type="button" class="btn_blue_thin regBtn btn_action action_compact hide" onclick="regProc();">등록</button>
		<button type="button" class="btn_blue_thin modBtn btn_action action_compact hide" onclick="modProc();">수정 완료</button>
		<button type="button" class="btn_gray_thin cancelBtn btn_action action_compact hide" onclick="detCall($('#tcalId').val());">취소</button>
		<button type="button" class="btn_gray_thin closeBtn btn_action action_compact hide" onclick="popClose('tcal');">닫기</button>
	</footer>
</div>
