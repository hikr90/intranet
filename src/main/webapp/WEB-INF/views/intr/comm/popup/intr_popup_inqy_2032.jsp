<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<sec:authentication property="principal" var="loginInfo"/>

<c:set var="editYn" value="${not empty defaultInfo.regIdx and defaultInfo.regIdx eq loginInfo.empIdx}"/>

<script>
	$(document).ready(function() {
		// 버튼 제어
		$("#tcalArea .regBtn, #tcalArea .modBtn, #tcalArea .cancelBtn").addClass("hide");
		$("#tcalArea .detBtn").toggleClass("hide", !${editYn});
		$("#tcalArea .closeBtn").removeClass("hide");
	});
</script>

<!-- 개인 일정 상세 -->
<div class="post_view mg0 form_panel calendar_entry_form">
	<input type="hidden" id="tcalId" name="tcalId" value="${Encode.forHtmlAttribute(defaultInfo.tcalId)}">
	<dl class="form_row">
		<dt class="form_label">일정 제목</dt>
		<dd class="form_value">
			${Encode.forHtml(defaultInfo.tcalTitle)}
		</dd>
	</dl>
	<dl class="post_info form_row">
		<dt class="form_label">일정 기간</dt>
		<dd class="form_value">
			<fmt:parseDate value="${defaultInfo.tcalSdt}" var="parseSdt" pattern="yyyyMMdd"/>
			<fmt:formatDate value="${parseSdt}" var="formatSdt" pattern="yyyy-MM-dd"/>
			<fmt:parseDate value="${defaultInfo.tcalEdt}" var="parseEdt" pattern="yyyyMMdd"/>
			<fmt:formatDate value="${parseEdt}" var="formatEdt" pattern="yyyy-MM-dd"/>
			<span class="date">
				${Encode.forHtml(formatSdt)} ~ ${Encode.forHtml(formatEdt)}
			</span>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">공개 범위</dt>
		<dd class="form_value">
			<c:forEach var="list" items="${scopList}">
				<c:if test="${not empty list.codeCd and list.codeCd eq defaultInfo.scopeCd}">
					${Encode.forHtml(list.codeNm)}
				</c:if>
			</c:forEach>
		</dd>
	</dl>
	<dl class="form_row">
		<dt class="form_label">내용</dt>
		<dd class="post_text form_value form_content">
			<pre>${Encode.forHtml(defaultInfo.tcalCont)}</pre>
		</dd>
	</dl>
</div><!-- End post_view -->
