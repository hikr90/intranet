<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 팝업 (아이디 찾기) -->
<script>
	$(document).ready(function(){
		$("#findEmail").val("");
		initFind(true);
	});
</script>

<dt class="form_label">
	<label for="findNm">이름</label>
</dt>
<dd class="form_value">
	<input class="form_input" type="text" title="이름" id="findNm" name="findNm">
</dd>
