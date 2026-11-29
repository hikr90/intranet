<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 비밀번호 변경 (마이페이지) -->
<div id="chagePwd" class="chagePwd">
    <div class="form_panel popup_recovery_form popup_password_form">
        <dl class="form_row">
            <dt class="form_label">
				<label for="newPwd">변경 비밀번호</label>
			</dt>
            <dd class="form_value">
				<input class="form_input" type="password" title="변경 비밀번호" id="newPwd" name="newPwd">
			</dd>
		</dl>
        <dl class="form_row">
            <dt class="form_label">
				<label for="newPwdConf">비밀번호 확인</label>
			</dt>
            <dd class="form_value">
                <input class="form_input" type="password" title="비밀번호 확인" id="newPwdConf" name="newPwdConf" oninput="checkPwd(this);">
				<span id="checkPwd" class="popup_password_message c_ff0000"></span>
			</dd>
		</dl>
	</div>
</div>
