<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<sec:authentication property="principal" var="loginInfo"/>

<script>
	$(document).ready(function() {
		// 버튼 제어
		$("#mtgArea .popup_heading").text("회의 상세");
		$("#mtgArea .closeBtn").text("닫기");
		$("#mtgArea .regBtn, #mtgArea .modBtn").addClass("hide");
		$("#mtgArea .detBtn").toggleClass("hide", !${loginInfo.empIdx eq defaultInfo.regIdx});
	});
</script>

<!-- 회의 상세 -->
<input type="hidden" id="mtgId" name="mtgId" value="${Encode.forHtmlAttribute(defaultInfo.mtgId)}">
<div class="post_view mg0 form_panel">
	<dl class="form_row">
		<dt class="form_label">등록부서</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.orgNm)}
		</dd>
		<dt class="form_label">성명</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.empNm)}
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">회의명</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.mtgTitle)}
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">회의일자</dt>
		<dd class="form_value">
			${Encode.forHtml(fn:substring(defaultInfo.mtgSdt,0,10))}
		</dd>
		<dt class="form_label">회의장소</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.mtgLocNm)}
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">회의시간</dt>
		<dd class="form_value">
			${Encode.forHtml(fn:substring(defaultInfo.mtgSdt,11,16))} ~ ${Encode.forHtml(fn:substring(defaultInfo.mtgEdt,11,16))}
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">회의 개요</dt>
		<dd class="form_value form_content">
			<pre>${Encode.forHtml(defaultInfo.mtgCont)}</pre>
		</dd>
	</dl>
</div>
