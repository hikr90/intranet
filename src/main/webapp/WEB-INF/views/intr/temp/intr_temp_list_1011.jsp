<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 	uri="jakarta.tags.core"%>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>

<div class="template_picker">
	<span id="templatePickerLabel">편집할 양식</span>
	<div class="select_wrap">
		<button type="button" id="templateChoice" class="select_box choice_value" aria-expanded="false"
			aria-labelledby="templatePickerLabel templateChoice" aria-controls="templateOptions" ${empty defaultList ? 'disabled' : ''}>
			<c:out value="${defaultList[0].tempNm}" default="등록된 양식 없음" />
		</button>
		<input type="hidden" id="tempCd" name="tempCd">
		<ul id="templateOptions" class="select_ul scroll_wrap choice_options">
			<c:forEach var="list" items="${defaultList}">
				<li>
					<button type="button" class="choice_item template_option" value="<c:out value='${list.tempCd}' />">
						<c:out value="${list.tempNm}" />
						<c:if test="${not empty list.temptypeCd}">
							 · <c:out value="${list.temptypeCd}" />
						</c:if>

						<c:choose>
							<c:when test="${list.useYn eq 'N'}"> · 미사용</c:when>
							<c:when test="${list.useYn ne 'Y'}"> · 미설정</c:when>
						</c:choose>
					</button>
				</li>
			</c:forEach>
		</ul>
	</div>
	<span class="list_cnt list_cnt_above">총 <span class="bold">${fn:length(defaultList)}</span>건</span>
</div>
