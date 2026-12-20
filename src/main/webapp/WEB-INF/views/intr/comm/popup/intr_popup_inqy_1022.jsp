<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 팝업 (비밀번호 찾기) -->
<script>
	$(document).ready(function(){
		$("#findEmail").val("");
		initFind(false);
	});
</script>

<dt class="form_label">
	<label for="findId">아이디</label>
</dt>
<dd class="form_value">
	<input class="form_input" type="text" title="아이디" id="findId" name="findId">
</dd>
