<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 	uri="jakarta.tags.core"%>
<%@ taglib prefix="fn"  uri="jakarta.tags.functions" %>

<div class="template_picker">
	<span id="templatePickerLabel">양식 구분</span>
	<div class="select_wrap">
		<button type="button" id="templateChoice" class="select_box choice_value" aria-expanded="false" aria-labelledby="templatePickerLabel templateChoice" aria-controls="templateOptions" ${empty defaultList ? 'disabled' : ''}>
			${Encode.forHtml(defaultList[0].tempNm eq null ? '등록된 양식 없음' : defaultList[0].tempNm)}
		</button>
		<input type="hidden" id="tempCd" name="tempCd">
		<ul id="templateOptions" class="select_ul scroll_wrap choice_options">
			<c:forEach var="list" items="${defaultList}">
				<li>
					<button type="button" class="choice_item template_option" value="${Encode.forHtmlAttribute(list.tempCd)}">
						${Encode.forHtml(list.tempNm)}
					</button>
				</li>
			</c:forEach>
		</ul>
	</div>
</div>
