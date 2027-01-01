<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>

<c:if test="${not empty defaultList}">
	<ul class="ul_1">
		<c:forEach var="list" items="${defaultList}" varStatus="status">
			<c:if test="${status.first or defaultList[status.index-1].grpKey ne list.grpKey}">
				<li class="role_card_item code_group_item">
					<button type="button" class="role_employee_department code_group" aria-expanded="true">
						${Encode.forHtml(list.grpNm)}
					</button>
				</li>
			</c:if>
			<li class="role_card_item">
				<a class="a_btn role_card" href="#" codeCd="${Encode.forHtmlAttribute(list.codeCd)}" onclick="detCall($(this).attr('codeCd')); return false;">
					<span class="role_card_summary">
						<span class="role_card_name">
							${Encode.forHtml(list.codeNm)}
						</span>
					</span>
					<span class="role_card_status ${list.useYn eq 'Y' ? 'status_enabled' : ''}">
						${list.useYn eq 'Y' ? '사용' : '미사용'}
					</span>
				</a>
			</li>
		</c:forEach>
	</ul>
</c:if>
<c:if test="${empty defaultList}">
	<ul class="ul_1">
		<li class="tree_item li_1">등록된 코드가 없습니다.</li>
	</ul>
</c:if>
