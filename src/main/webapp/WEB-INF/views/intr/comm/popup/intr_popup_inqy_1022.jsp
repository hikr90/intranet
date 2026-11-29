<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 팝업 (비밀번호 찾기) -->
<script>
	$(document).ready(function(){
		// 제목 제어
		$(".find_pwd").addClass('list_bg');
		$(".find_id").removeClass('list_bg');
		
		// 버튼 제어
		$("#findBtn").removeClass('hide');
		$("#updateBtn").addClass('hide');
	});
</script>

<div id="findPwd" class="findPwd">
    <div class="form_panel popup_recovery_form">
        <dl class="form_row">
            <dt class="form_label">
				<label for="findId">아이디</label>
			</dt>
            <dd class="form_value">
                <input class="form_input" type="text" title="아이디" id="findId" name="findId">
			</dd>
		</dl>
        <dl class="form_row">
            <dt class="form_label">
				<label for="findEmail">이메일</label>
			</dt>
            <dd class="form_value">
                <div class="recovery_auth_controls">
                    <input class="form_input" type="text" title="이메일" id="findEmail" name="findEmail">
                    <input type="button" class="btn_blue_thin btn_action action_compact recovery_auth_action" value="코드 전송" onclick="sendNum(this.form);">
                </div>
			</dd>
		</dl>
        <dl class="form_row">
            <dt class="form_label">
				<label for="inputCode">인증코드</label>
			</dt>
            <dd class="form_value">
                <div class="recovery_auth_controls">
                    <input class="form_input" type="text" title="인증번호 입력" id="inputCode">
                    <input type="button" class="btn_navy_thin btn_action action_compact recovery_auth_action" value="인증하기" onclick="chkNum(this.form);">
                </div>
			</dd>
		</dl>
	</div>
	<!-- End post_write -->
</div>
