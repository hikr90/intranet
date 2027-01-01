<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 	uri="jakarta.tags.core" %>

<ul class="ul_1">
	<c:forEach var="list" items="${defaultList}">
		<li class="role_card_item">
			<a class="a_btn role_card" id="${Encode.forHtmlAttribute(list.rankCd)}" href="#" onclick="detCall(this.id); return false;">
				<span class="role_card_summary">
					<strong class="role_card_name">
						${Encode.forHtml(list.rankNm)}
					</strong>
					<c:if test="${not empty list.rankDesc}">
						<span class="role_card_description">
							${Encode.forHtml(list.rankDesc)}
						</span>
					</c:if>
				</span>
				<span class="role_card_status ${list.useYn eq 'Y' ? 'status_enabled' : ''}">
					${list.useYn eq 'Y' ? '사용' : '미사용'}
				</span>
			</a>
		</li>
	</c:forEach>
	<c:if test="${empty defaultList}">
		<li class="tree_item li_1">조회 결과가 없습니다.</li>
	</c:if>
</ul>
