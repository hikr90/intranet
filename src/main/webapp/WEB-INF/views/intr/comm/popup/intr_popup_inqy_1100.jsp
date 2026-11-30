<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 조직도 관리 -->
<script type="text/javascript">
	// 사원 검색
	function popListCall(event){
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
		// 사원 정보 초기화
		$("#orgNm").text('');
        $("#rankNm").text('');
        $("#empNm").text('');
        $("#mobNo").text('');
        $("#email").text('');
		
        // 사원 검색
        $.ajax({
    		type : 'post',
        	url : 'intrPopupInqy1102.do',
            data : {
            	'srchPnm':$("#srchPnm").val()
            },
            dataType : 'html',
            success : function(data){
            	$("#empTree").html('');			// 초기화
            	$("#empTree").html(data);		// 트리 생성
            },
            error : function(data){
				alert("<spring:message code="PROC.ERROR"/>");
            }
      	});
	}
	
	// 선택 항목 음영 처리
	$(document).off('click.organization', '#empTree .pop_a_btn').on('click.organization', '#empTree .pop_a_btn', function() {
		var selected = $(this);
		selected.closest('#empTree').find('.organization_selected').removeClass('organization_selected');
		selected.addClass('organization_selected');
		
		// 사원 검색
        $.ajax({
    		type : 'post',
        	url : 'intrPopupInqy1103.do',
            data : {
            	'empIdx':$(this).attr('empIdx')
            },
            dataType : 'json',
            success : function(data){
                if (!selected.is('#empTree .organization_selected')) { return; }
                var json = data;
            	// 사원 정보 세팅
            	$("#orgNm").text(json.orgNm);
            	$("#rankNm").text(json.rankNm);
            	$("#empNm").text(json.empNm);
            	$("#mobNo").text(json.mobNo);
            	$("#email").text(json.email);
            },
            error : function(data){
				alert("<spring:message code="PROC.ERROR"/>");
            }
      	});
	});
</script>

<div class="pop_area">
	<header class="popup_header">
		<h3 class="popup_heading">조직도</h3>
	</header>
	<div class="popup_body organization_popup">
		<div class="organization_search">
			<input type="text" id="srchPnm" class="srch_cdt_text w30per" value="" onkeydown="popListCall(event);">
			<input type="button" class="btn_blue btn_action" value="조회" onclick="popListCall();">
		</div>

		<!-- 조직도 상세 -->
		<div id="orgCon" class="post_con organization_columns"></div>
	</div>
	<footer class="popup_footer">
		<button type="button" class="btn_gray_thin btn_action action_compact" onclick="popClose('org');">닫기</button>
	</footer>
</div>

