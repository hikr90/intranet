<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core"%>

<div class="scroll_wrap">
	<ul>
		<c:forEach var="list" items="${defaultList}" varStatus="status">
			<li class="role_card_item">
				<label class="code_choice" for="grpPcd${status.index}">
					<input type="radio" class="tree_radio tree_input" id="grpPcd${status.index}" name="grpPcd" value="${Encode.forHtmlAttribute(list.grpKey)}" grpPcd="${Encode.forHtmlAttribute(list.grpKey)}" grpPnm="${Encode.forHtmlAttribute(list.grpNm)}">
					<span class="role_card_summary">
						<strong class="role_card_name">
							${Encode.forHtml(list.grpNm)}
						</strong>
						<span class="role_card_description">
							${Encode.forHtml(list.grpDesc)}
						</span>
					</span>
				</label>
			</li>
		</c:forEach>
		<c:if test="${empty defaultList}">
			<li class="tree_item li_1">등록된 그룹코드가 없습니다.</li>
		</c:if>
	</ul>
</div>
