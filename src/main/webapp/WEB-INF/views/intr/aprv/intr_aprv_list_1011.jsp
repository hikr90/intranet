<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>  

<table class="post_table data_table aprv_table">
	<caption>기안 양식 목록 조회</caption>
	<colgroup>
		<col class="w8per">
		<col class="auto">
		<col class="w12per">
	</colgroup>
	<thead>
		<tr>
			<th class="table_header" scope="col">순번</th>
			<th class="table_header" scope="col">양식명</th>
			<th class="table_header" scope="col">기안 작성</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="list" items="${defaultList}">
			<tr>
				<td class="table_cell">
					${list.num}
				</td>
				<td class="_title table_cell">
					${Encode.forHtml(list.tempNm)}
				</td>
				<td class="table_cell">
					<input type="button" class="btn_outline btn_action" value="작성" onclick="detCall('${Encode.forJavaScript(list.tempCd)}');">
				</td>
			</tr>
		</c:forEach>

		<!-- 양식이 없는 경우 -->
		<c:if test="${empty defaultList}">
			<tr>
				<td class="table_cell" colspan="3">
					등록된 양식이 없습니다.
				</td>
			</tr>
		</c:if>
	</tbody>
</table>
