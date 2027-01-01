<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 담당자 트리 -->
<div class="scroll_wrap owner_list">
	<div class="pop_tree">
		<ul class="role_employee_tree popup_employee_tree">
			<c:forEach var="list" items="${empList}" varStatus="status">
				<li class="role_employee_item" level="${list.lv}" style="--employee-level: ${list.lv}">
					<c:choose>
						<c:when test="${list.isleaf eq 'Y'}">
							<label class="role_employee_row">
								<img src="resources/images/icon/icon_arrow.png" width="13" height="13" alt="">
								<img src="resources/images/icon/icon_file.png" width="16" height="16" alt="">
								<input type="radio" id="empPcd${status.index}" class="tree_radio tree_input empIdx" name="empPcd" value="${Encode.forHtmlAttribute(list.empIdx)}" empPnm="${Encode.forHtmlAttribute(list.empNm)}" empPcd="${Encode.forHtmlAttribute(list.empIdx)}">
								${Encode.forHtml(list.empNm)}
							</label>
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
	</div>
</div>
