<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<!-- 결재선 상세 -->
<div class="list_panel approval_readonly">
	<div class="scroll_wrap list_body">
		<table class="post_table data_table aprvTbl approval_roster">
			<caption>결재선 목록</caption>
			<colgroup>
				<col class="approval_order_col">
				<col>
				<col class="approval_type_col">
			</colgroup>
			<thead>
				<tr>
                    <th class="table_header" scope="col">순서</th>
                    <th class="table_header approval_person" scope="col">이름 · 부서</th>
                    <th class="table_header" scope="col">결재 유형</th>
				</tr>
			</thead>
			<tbody>
				<!-- 결재선 추가 -->
				<c:forEach var="list" items="${aprvlineList}" varStatus="status">
					<tr class="setListTr">
                        <td class="table_cell approval_order">${status.count}</td>
                        <td class="table_cell approval_person">
							<strong>
								${Encode.forHtml(list.aprvNm)} ${Encode.forHtml(list.rankNm)}"
							</strong>
							<span>
								${Encode.forHtml(list.orgNm)}
							</span>
						</td>
                        <td class="pd0 table_cell">
							<input type="hidden" id="aprvtypeCd" name="aprvtypeCd" value="${Encode.forHtmlAttribute(list.aprvtypeCd)}">
							<input type="hidden" id="aprvIdx" name="aprvIdx" value="${Encode.forHtmlAttribute(list.aprvIdx)}">
							${Encode.forHtml(list.aprvtypeNm)}
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
</div><!-- End post_wrap -->
