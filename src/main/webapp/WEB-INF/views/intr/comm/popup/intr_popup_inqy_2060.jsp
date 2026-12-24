<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>

<script type="text/javascript">
	// 그룹코드 선택 팝업
	function grpPopCall() {
		$("#grpSrchNm").val("");
		grpPopListCall();
	}

	// 그룹코드명 조회
	function grpPopListCall() {
		var obj = new Object();
		//
		obj["menuUrl"] = "intrPopupInqy2061.do";
		obj["areaType"] = "grp";
		obj["width"] = "480";
		obj["height"] = "450";
		obj["srchNm"] = $("#grpSrchNm").val();
		obj["srchUseYn"] = "Y";
		//
		ajaxPopup(obj);
	}
</script>

<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">그룹코드 선택</h3>
	</header>
	<div class="popup_body">
		<div class="organization_search mb10">
			<input type="text" id="grpSrchNm" class="srch_cdt_text w30per" placeholder="그룹코드명" onkeydown="if (event.key == 'Enter') { grpPopListCall(); }">
			<input type="button" class="btn_blue btn_action" value="조회" onclick="grpPopListCall();">
		</div>
		<div class="pop_con">
			<h4 class="role_list_heading">그룹코드 목록</h4>
			<div id="grpCon" class="lookup_results post_con"></div>
		</div>
	</div>
	<footer class="popup_footer">
		<button type="button" class="btn_navy_thin btn_action action_compact" onclick="popConfirm('grp');">확인</button>
		<button type="button" class="btn_outline btn_action action_compact" onclick="popClose('grp');">취소</button>
	</footer>
</div>
