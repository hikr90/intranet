<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 조직도 트리 조회 -->
<ul class="role_employee_tree popup_employee_tree">
	<c:forEach var="list" items="${empList}" varStatus="status">
		<li class="role_employee_item" level="${list.lv}" style="--employee-level: ${list.lv}">
			<c:choose>
				<c:when test="${list.isleaf eq 'Y'}">
					<a href="javascript:void(0);" class="pop_a_btn role_employee_row" empIdx="${Encode.forHtmlAttribute(list.empIdx)}">
						<img src="resources/images/icon/icon_file.png" width="16" height="16" alt="">
						${Encode.forHtml(list.empNm)}
					</a>
				</c:when>
				<c:when test="${empList[status.index + 1].lv gt list.lv}">
					<button type="button" class="role_employee_department" aria-expanded="true">
						<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
						${Encode.forHtml(list.orgNm)}
					</button>
				</c:when>
				<c:otherwise>
					<span class="role_employee_department">
						<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
						${Encode.forHtml(list.orgNm)}
					</span>
				</c:otherwise>
			</c:choose>
		</li>
	</c:forEach>
</ul>
