<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<ul class="scroll_wrap meeting_agenda">
	<c:forEach var="list" items="${calInfo}">
		<li class="meeting_agenda_item meeting_agenda_card">
			<a href="javascript:mtgCall('<c:out value='${list.mtgId}' />');" class="bold">
				<fmt:parseDate value="${list.mtgStm}" var="parseStm" pattern="HHmm"/>
				<fmt:formatDate value="${parseStm}" var="formatStm" pattern="HH:mm"/>
				
				<fmt:parseDate value="${list.mtgEtm}" var="parseEtm" pattern="HHmm"/>
				<fmt:formatDate value="${parseEtm}" var="formatEtm" pattern="HH:mm"/>
				[<c:out value="${formatStm}" /> ~ <c:out value="${formatEtm}" />] <c:out value="${list.mtgTitle}" />
			</a><br>
			<span class="ellipsis"><c:out value="${list.mtgCont}" /></span>
			<span class="dashboard_date">
				<c:out value="${list.orgNm}" /> <c:out value="${list.empNm}" />
			</span>
			
		</li>
	</c:forEach>
	
	<c:if test="${empty calInfo}">
		<li class="meeting_empty">
			등록된 회의가 없습니다.
		</li>												
	</c:if>
</ul>
