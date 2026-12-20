<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 계정 찾기 -->
<script type="text/javascript">
	var authTimer;				// 타이머 (카운트다운)
	var findRequest;			// 요청 (Ajax)
	var authKey;					// 인증번호 검증 키
	var resetKey;				// 인증 완료 후 비밀번호 변경 키

	// 팝업 닫기
	function closeFind(){
		// 타이머 종료
		clearInterval(authTimer);
		
		// 진행중인 요청 (Ajax) 종료
		if(findRequest){
			findRequest.abort();
		}
		
		// 팝업 종료
		$("#newPwd, #newPwdConf, #inputCode").val("");
		popClose('find');
	}

	// 계정 찾기 초기화 (true : 아이디 / false : 비밀번호)
	function initFind(isId){
		// 타이머 종료
		clearInterval(authTimer);
		
		//인증키, 비밀번호 변경 키 초기화
		authKey = "";
		resetKey = "";
		
		// 탭 전환
		$(".find_id").toggleClass("list_bg", isId);
		$(".find_pwd").toggleClass("list_bg", !isId);
		$("#findArea .popup_heading").text("계정 찾기");
		$("#findArea .popup_recovery_tabs, #findInfo, #sendBtn, #findBtn, #authMsg").removeClass("hide");
		$("#findResult, #changePwd, #updateBtn, #editBtn").addClass("hide");
		$("#findInfo input[name]").prop("readonly", false);
		$("#inputCode, #findBtn, #resendBtn").prop("disabled", true);
		$("#inputCode").attr("placeholder", "인증 요청 후 입력해주세요.");
		$("#authTime").removeClass("urgent").text("");
		$("#inputCode, #newPwd, #newPwdConf").val("");
		$("#authMsg, #checkPwd, #findResultId").text("");
	}

	// 인증번호 전송
	function sendNum(){
		var isId = $("#findNm").length > 0;
		if(isId && $.trim($("#findNm").val()) == ""){
			alert("<spring:message code="FIND.NM.NONE"/>");
			return;
		}
		if(!isId && $.trim($("#findId").val()) == ""){
			alert("<spring:message code="FIND.ID.NONE"/>");
			return;
		}
		if($("#findEmail").val() == ""){
			alert("<spring:message code="FIND.EMAIL.NONE"/>");
			return;
		}
		if(!$("#findEmail")[0].checkValidity()){
			alert("<spring:message code="FIND.EMAIL.FORMAT"/>");
			return;
		}

		// 발송 중 입력 및 중복 요청 제한
		$("#findInfo input[name]").prop("readonly", true);
		$("#sendBtn, #resendBtn, #findBtn, #editBtn").prop("disabled", true);
		$("#sendBtn").val("발송 중");
		$(".popup_recovery_tabs").addClass("busy");
		
		// 요청 동작
		findRequest = $.ajax({
			type : "post",
			url : "intrMailProc1010.do",
			data : $("#findInfo input[name]").serialize(),
			dataType : "json",
			success : function(data){
				if(!data.key){
					alert("<spring:message code="FIND.INFO.NONE"/>");
					return;
				}
				// 인증 키
				authKey = data.key;
				$("#inputCode").val("").prop("disabled", false).attr("placeholder", "숫자 6자리 입력");
				$("#authMsg").removeClass("urgent").text("인증번호를 보냈습니다.");
				$("#sendBtn").addClass("hide");
				$("#editBtn").removeClass("hide");
				startTimer(data.expiresAt - data.serverTime);
			},
			error : function(res, status){
				if(status == "abort") return;
				alert("<spring:message code="PROC.ERROR"/>");
			},
			complete : function(){
				// 발송 성공
				$(".popup_recovery_tabs").removeClass("busy");
				$("#sendBtn").val("인증 요청");
				$("#findInfo input[name]").prop("readonly", $("#sendBtn").hasClass("hide"));
				$("#resendBtn").prop("disabled", !$("#sendBtn").hasClass("hide"));
				$("#sendBtn, #editBtn").prop("disabled", false);
				$("#findBtn").prop("disabled", !authKey);
			}
		});
	}

	// 인증시간 표시
	function startTimer(duration){
		// 타이머 종료
		clearInterval(authTimer);
		
		// 만료시간 계산
		var endTime = Date.now() + duration;
		function tick(){
			// 남은시간 계산 및 표시
			var left = Math.max(0, Math.ceil((endTime - Date.now()) / 1000));
			$("#authTime").toggleClass("urgent", left <= 60).text("0" + Math.floor(left / 60) + ":" + ("0" + left % 60).slice(-2));
			//
			if(left == 0){
				clearInterval(authTimer);
				authKey = "";
				//
				$("#findBtn, #inputCode").prop("disabled", true);
				$("#authMsg").addClass("urgent").text("<spring:message code="FIND.CODE.EXPIRED"/>");
			}
		}
		// 타이머 실행
		authTimer = setInterval(tick, 1000);
		tick();
	}

	// 인증번호 확인
	function chkNum(){
		if($("#inputCode").val() == ""){
			alert("<spring:message code="INPUT.CODE.NONE"/>");
			return;
		}
		$("#findBtn, #resendBtn, #editBtn").prop("disabled", true);
		$(".popup_recovery_tabs").addClass("busy");
		findRequest = $.ajax({
			type : "post",
			url : "intrPopupInqy1023.do",
			data : {key : authKey, inputCode : $("#inputCode").val()},
			dataType : 'text',
			success : function(data){
				var json = JSON.parse(data.replace(/'/g, '"'));
				if (json[0].res == "EXPIRED") {
					startTimer(0);
					return;
				}
				if (json[0].res == "NO") {
					$("#authMsg").addClass("urgent").text("<spring:message code="CODE.NO.CORRECT"/>");
					return;
				}
				clearInterval(authTimer);
				$("#findInfo, #authMsg, #findBtn, #findArea .popup_recovery_tabs").addClass("hide");
				
				// 아이디, 비밀번호 찾기 구분
				if (json[0].resetKey) {
					// 비밀번호 찾기
					resetKey = json[0].resetKey;
					$("#findArea .popup_heading").text("비밀번호 재설정");
					$("#changePwd, #updateBtn").removeClass("hide");
					
				} else {
					// 아이디 찾기
					$("#findResultId").text(json[0].findId);
					$("#findResult").removeClass("hide");
				}
			},
			error : function(res, status){
				if(status == "abort") return;
				alert("<spring:message code="PROC.ERROR"/>");
			},
			complete : function(){
				$(".popup_recovery_tabs").removeClass("busy");
				$("#resendBtn, #editBtn").prop("disabled", false);
				$("#findBtn").prop("disabled", !authKey);
			}
		});
	}

	// 비밀번호 변경 처리
	function popUpdate(){
		try {
			// 비밀번호 검증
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
			
			// 파라미터 세팅
			$("#updateBtn").prop("disabled", true);
			//			
			findRequest = $.ajax({
				type : "post",
				url : "intrEmpProc1050.do",
				dataType : 'text',
				data : {resetKey : resetKey, newPwd : newPwd},
				success : function(data){
					var json = JSON.parse(data.replace(/'/g, '"'));
					if(json[0].res == "YES"){
						alert("<spring:message code="PROC.SUCCESS"/>");
						closeFind();
						
					} else if(json[0].res == "EXPIRED") {
						alert("<spring:message code="FIND.RESET.EXPIRED"/>");
						closeFind();
						
					} else {
						alert("<spring:message code="PROC.FAIL"/>");
					}
				},
				error : function(res, status){
					if(status == "abort") return;
					alert("<spring:message code="PROC.ERROR"/>");
				},
				complete : function(){
					$("#updateBtn").prop("disabled", false);
				}
			});
		} catch (error) {
	        console.error("[Error] 비밀번호 변경 처리 : ", error.message);
		}
	}
	
	// 비밀번호 체크
	function checkPwd(newPwdConf){
		try {
			//
			var newPwd = $("#newPwd").val();						// 신규 비밀번호
			var newPwdConf = $("#newPwdConf").val();		// 확인 비밀번호
			//
			if (newPwd == newPwdConf) {
		        $("#checkPwd").text("");
				
		    } else if(newPwd != newPwdConf) {
		        $("#checkPwd").text("비밀번호가 불일치합니다.");
		    }
			
		} catch (error) {
	        console.error("[Error] 비밀번호 체크 : ", error.message);
		}
	}
</script>

<form id="popForm" onsubmit="return false;">
	<div class="pop_area" role="dialog" aria-labelledby="findTitle">
		<header class="popup_header">
			<h3 class="popup_heading" id="findTitle">계정 찾기</h3>
		</header>
		<div class="popup_body">
			<h3 class="popup_recovery_tabs">
				<a class="find_id list_bg" onclick="chgPopup('intrPopupInqy1021.do');">아이디 찾기</a>
				<a class="find_pwd" onclick="chgPopup('intrPopupInqy1022.do');">비밀번호 찾기</a>
			</h3>
			<div id="findInfo" class="form_panel popup_recovery_form">
				<dl id="findCon" class="form_row"></dl>
				<dl class="form_row">
					<dt class="form_label"><label for="findEmail">이메일</label></dt>
					<dd class="form_value">
						<div class="recovery_auth_controls">
							<input class="form_input" type="email" id="findEmail" name="findEmail" title="이메일">
							<input type="button" id="sendBtn" class="btn_outline btn_action action_compact recovery_auth_action" value="인증 요청" onclick="sendNum();">
							<input type="button" id="editBtn" class="btn_gray_thin btn_action action_compact recovery_auth_action hide" value="정보 수정" onclick="initFind($('#findNm').length > 0);">
						</div>
					</dd>
				</dl>
				<dl class="form_row">
					<dt class="form_label"><label for="inputCode">인증번호</label></dt>
					<dd class="form_value">
						<div class="recovery_auth_controls">
							<div class="recovery_code">
								<input class="form_input" type="text" id="inputCode" title="인증번호" inputmode="numeric" maxlength="6" autocomplete="one-time-code" placeholder="인증 요청 후 입력해주세요." disabled>
								<time id="authTime"></time>
							</div>
							<input type="button" id="resendBtn" class="btn_outline btn_action action_compact recovery_auth_action" value="재전송" onclick="sendNum();" disabled>
						</div>
					</dd>
				</dl>
			</div>
			<p id="authMsg" role="status"></p>
			
			<!-- 아이디 찾기 -->
			<div id="findResult" class="form_panel hide">
				등록된 아이디는 <strong id="findResultId"></strong>입니다.
			</div>
			
			<!-- 비밀번호 찾기 -->
			<div id="changePwd" class="form_panel popup_recovery_form hide">
				<dl class="form_row">
					<dt class="form_label"><label for="newPwd">새 비밀번호</label></dt>
					<dd class="form_value">
						<input class="form_input" type="password" id="newPwd" autocomplete="new-password" title="새 비밀번호">
					</dd>
				</dl>
				<dl class="form_row">
					<dt class="form_label"><label for="newPwdConf">비밀번호 확인</label></dt>
					<dd class="form_value">
						<input class="form_input" type="password" id="newPwdConf" autocomplete="new-password" title="비밀번호 확인" oninput="checkPwd(this);">
					</dd>
				</dl>
			</div>
			<p id="checkPwd" role="status"></p>
		</div>
		
		<footer class="popup_footer">
			<input type="button" id="findBtn" class="btn_blue_thin btn_action action_compact" value="인증하기" onclick="chkNum();" disabled>
			<input type="button" id="updateBtn" class="btn_blue_thin btn_action action_compact hide" value="변경" onclick="popUpdate();">
			<input type="button" class="btn_gray_thin btn_action action_compact" value="닫기" onclick="closeFind();">
		</footer>
	</div>
</form>
