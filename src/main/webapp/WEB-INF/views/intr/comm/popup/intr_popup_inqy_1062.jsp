<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 물품 조회 -->
<div class="entry_editor entry_view">
	<div class="post_table_wrap scroll_wrap">
		<table class="post_table data_table entry_table">
			<caption>물품 내역 조회</caption>
			<colgroup>
				<col class="w15per">
				<col class="w25per">
				<col class="w10per">
				<col>
			</colgroup>
			<thead>
				<tr>
					<th class="table_header" scope="col">관리번호</th>
					<th class="table_header" scope="col">제품명</th>
					<th class="table_header" scope="col">수량</th>
					<th class="table_header" scope="col">사유</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="list" items="${itemList}">
					<tr>
						<td class="table_cell">
							${Encode.forHtml(list.mgtNo)}
						</td>
						<td class="table_cell">
							${Encode.forHtml(list.itemNm)}
						</td>
						<td class="table_cell">
							${Encode.forHtml(list.itemCnt)}
						</td>
						<td class="table_cell align_left">
							${Encode.forHtml(list.reqRsn)}
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
</div>
