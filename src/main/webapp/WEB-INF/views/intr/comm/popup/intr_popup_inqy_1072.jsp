<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" 		uri="jakarta.tags.core" %>
<%@ taglib prefix="fn"      uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" 	uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" 	uri="http://www.springframework.org/tags" %>

<!-- 정산내역 조회 -->
<div class="entry_editor entry_view">
	<div class="post_table_wrap scroll_wrap">
		<table class="post_table data_table entry_table">
			<caption>정산 내역 조회</caption>
			<colgroup>
				<col class="entry_date_col">
				<col class="w25per">
				<col class="w20per">
				<col>
			</colgroup>
			<thead>
				<tr>
					<th class="table_header" scope="col">사용 일자</th>
					<th class="table_header" scope="col">사용처</th>
					<th class="table_header" scope="col">사용 금액</th>
					<th class="table_header" scope="col">용도</th>
				</tr>
			</thead>
			<tbody>
				<c:set var="total" value="${0}"/>
				<c:forEach var="list" items="${corpList}">
					<c:set var="total" value="${total + list.useAmt}"/>
					<tr>
						<td class="table_cell">
							${Encode.forHtml(list.useDt)}
						</td>
						<td class="table_cell">
							${Encode.forHtml(list.useLoc)}
						</td>
						<td class="table_cell align_right">
							₩<fmt:formatNumber value="${list.useAmt}" pattern="#,##0"/>
						</td>
						<td class="table_cell align_left">
							${Encode.forHtml(list.useRsn)}
						</td>
					</tr>
				</c:forEach>
			</tbody>
			<tfoot>
				<tr>
					<th class="table_total_label table_cell" scope="row" colspan="2">합계</th>
					<td class="table_total_label table_cell align_right">
						₩<fmt:formatNumber value="${total}" pattern="#,##0"/>
					</td>
					<td class="table_total_label table_cell"></td>
				</tr>
			</tfoot>
		</table>
	</div>
</div>
