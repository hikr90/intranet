<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<c:if test="${not empty defaultList}">
	<ul class="ul_1">
		<c:forEach var="list" items="${defaultList}">
			<li class="role_card_item">
				<a class="a_btn role_card" id="${Encode.forHtmlAttribute(list.aprvlineId)}" href="#" onclick="detCall(this.id); return false;">
					<strong class="role_card_name">
						${Encode.forHtml(list.aprvlineNm)}
					</strong>
				</a>
			</li>
		</c:forEach>
	</ul>
</c:if>
<c:if test="${empty defaultList}">
	<ul class="ul_1">
        <li class="tree_item li_1">
			등록된 결재선이 없습니다.
		</li>
	</ul>
</c:if>
