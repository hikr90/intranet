<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 프로젝트 관리 -->
<script type="text/javascript">
	// 프로젝트명 조회
	function projPopListCall(event){
		let isEnterKey = false;
		// 엔터키 입력
		if (event) {
			if (event.key === 'Enter') {
				isEnterKey = true;
				event.preventDefault();
			} else {
				return;
			}
		}
		// 프로젝트 검색
		$.ajax({
			type : 'post',
			url : 'intrPopupInqy1030.do',
			data : {
				'srchNm':$("#projSrchNm").val()
			},
			dataType : 'html',
			success : function(data){
				$("#projCon").html('');			// 초기화
				$("#projCon").html(data);		// 트리 생성
			},
			error : function(data){
				alert("<spring:message code="PROC.ERROR"/>");
			}
		});
	}
</script>

<div id="popArea" class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">프로젝트 조회</h3>
	</header>
	<div class="popup_body">
		<div class="organization_search mb10">
			<input type="text" id="projSrchNm" class="srch_cdt_text w30per" placeholder="프로젝트명" onkeydown="projPopListCall(event);">
			<input type="button" class="btn_blue btn_action" value="조회" onclick="projPopListCall();">
		</div>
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
