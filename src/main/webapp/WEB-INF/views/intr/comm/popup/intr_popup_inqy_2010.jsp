<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 비밀번호 변경 관리 (마이페이지) -->
<script type="text/javascript">
	// 비밀번호 변경
	function popUpdate(){
		try {
			// 유효성 검증
			var newPwd = $("#newPwd").val();
			var newPwdConf = $("#newPwdConf").val();
			//		
			if(newPwd == ''){
				alert("<spring:message code="NEW.PWD.NONE"/>");
				return;
			}
			if(newPwdConf == ''){
				alert("<spring:message code="NEW.PWD.CONF.NONE"/>");
				return;
			}
			if(newPwd != newPwdConf){
				alert("<spring:message code="PWD.NOT.SAME"/>");
				return;
			}
			//
			if(confirm("비밀번호를 변경하시겠습니까?")){
				// 전송 파라미터
				$("#chngPwdId").val($("[name=empId]").val());
				var param = $("#popForm").serialize();
				
				$.ajax({
			    	type : 'post',
			    	url : "intrEmpProc1050.do",
					data : param,
					dataType : 'text',
					success : function(data){
						//
						var json = eval(data);
						if(json[0].res=='YES'){
							alert("<spring:message code="PROC.SUCCESS"/>");
							popClose('pwd');
	  						
						}else{
							alert("<spring:message code="PROC.FAIL"/>");
							return;	   							
						}
					},
					error : function(xhr, status, error){
						alert("<spring:message code="PROC.ERROR"/>");
				    }
				});
			}
			
		} catch (error) {
	        console.error("[Error] 비밀번호 변경 : ", error.message);
		}
	}
	
	// 비밀번호 체크
	$(document).on("input", "#pwdArea #newPwd, #pwdArea #newPwdConf", function checkPwd() {
		try {
			//
			var newPwd = $("#newPwd").val();						// 신규 비밀번호
			var newPwdConf = $("#newPwdConf").val();		// 확인 비밀번호
			//
			if (newPwd == newPwdConf) {
				$("#checkPwd").text("");
				
			} else {
				$("#checkPwd").text("비밀번호가 불일치합니다.");
			}
		} catch (error) {
	        console.error("[Error] 비밀번호 체크 : ", error.message);
		}
	});
</script>

<form id="popForm">
	<div class="pop_area">
		<header class="popup_header">
			<h3 class="popup_heading">비밀번호 변경</h3>
		</header>
		<div class="popup_body find_info_wrap">
			<input type="hidden" id="chngPwdId" name="chngPwdId" value="">

			<!-- 패스워드 변경 -->
			<div id="pwdCon" class="post_con"></div>
		</div>
	
		<footer class="popup_footer">
			<input type="button" id="updateBtn" class="btn_blue_thin btn_action action_compact" value="변경" onclick="popUpdate();">
			<input type="button" class="btn_gray_thin btn_action action_compact" value="닫기" onclick="popClose('pwd');">
		</footer>
	</div>
</form>
