<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<c:forEach var="list" items="${defaultList}" varStatus="status">
	<li class="role_card_item">
		<button type="button" class="role_card ${list.twekSdt eq (empty param.selectedDt ? thisWeek : param.selectedDt) ? 'list_bg' : ''}" twekSdt="${Encode.forHtmlAttribute(list.twekSdt)}" twekEdt="${Encode.forHtmlAttribute(list.twekEdt)}" twekId="${Encode.forHtmlAttribute(list.twekId)}">
			<span>
				<span class="role_card_name">
					${srchMonth}월 ${status.count}주차
				</span>
				<span class="role_card_description">
					${Encode.forHtml(list.twekSdt)} ~ ${Encode.forHtml(list.twekEdt)}
				</span>
			</span>
			<span class="role_card_status ${empty list.twekId ? '' : 'written'}">
				${empty list.twekId ? '미작성' : '작성완료'}
			</span>
		</button>
	</li>
</c:forEach>
