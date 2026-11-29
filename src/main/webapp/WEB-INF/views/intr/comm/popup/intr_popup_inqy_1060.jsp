<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 물품 관리 -->
<script>
	// 물품 등록
	let itemlineList = [];
</script>

<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">물품 관리</h3>
	</header>
	<div class="popup_body selection_popup">
		<!-- 물품 등록 목록 -->
		<div id="itemCon" class="post_con popup_content inline_flex pt20"></div>
	</div>
	<footer class="popup_footer">
		<span class="float_left">
			<button type="button" class="btn_navy_thin procBtn btn_action action_compact" onclick="setItem('add');">추가</button>
			<button type="button" class="btn_gray_thin procBtn btn_action action_compact" onclick="initItem(this.form);">초기화</button>
		</span>

		<button type="button" class="btn_blue_thin procBtn btn_action action_compact" onclick="itemProc('item');">저장</button>
		<button type="button" class="btn_gray_thin viewBtn btn_action action_compact" onclick="popClose('item');">닫기</button>
	</footer>
</div>

