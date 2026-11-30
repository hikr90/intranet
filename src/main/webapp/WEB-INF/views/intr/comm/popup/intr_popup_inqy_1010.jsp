<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 담당자 관리 -->
<script type="text/javascript">
	// 담당자 이름 조회
	function empPopListCall(event){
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

		$.ajax({
			type : 'post',
			url : 'intrPopupInqy1011.do',
			data : {
				'srchPnm':$("#empSrchNm").val().trim()
			},
			dataType : 'html',
			success : function(data){
				$("#empCon").html(data);
			},
			error : function(data){
				alert("<spring:message code="PROC.ERROR"/>");
			}
		});
	}
</script>

<div id="popArea" class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">담당자 조회</h3>
	</header>
	<div class="popup_body">
		<div class="organization_search mb10">
			<input type="text" id="empSrchNm" class="srch_cdt_text w30per" placeholder="담당자 이름" onkeydown="empPopListCall(event);">
			<input type="button" class="btn_blue btn_action" value="조회" onclick="empPopListCall();">
		</div>
		<!-- 담당자 목록 -->
		<div class="pop_con">
			<h4 class="role_list_heading">사용자 목록</h4>
			<div id="empCon" class="lookup_results post_con"></div>
		</div>
	</div>
	<footer class="popup_footer">
		<button type="button" class="btn_navy_thin btn_action action_compact" onclick="popConfirm('emp');">확인</button>
		<button type="button" class="btn_gray_thin btn_action action_compact" onclick="popClose('emp');">취소</button>
	</footer>
</div>
</html>
