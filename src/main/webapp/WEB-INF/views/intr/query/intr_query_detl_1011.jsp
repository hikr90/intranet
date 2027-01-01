<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<c:choose>
	<c:when test="${not empty resMsg}">
		<span>
			${Encode.forHtml(resMsg)}
		</span>
	</c:when>
	<c:otherwise>
		<table class="post_table data_table">
			<caption>쿼리 결과 조회</caption>
			<thead>
				<tr>
					<c:forEach var="col" items="${colList}">
                        <th scope="col" class="w15per table_header">
                            ${Encode.forHtml(col)}
                        </th>
					</c:forEach>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="data" items="${dataList}">
					<tr>
						<c:forEach var="col" items="${colList}">
                            <td class="table_cell">
                                ${Encode.forHtml(data[col])}
                            </td>
						</c:forEach>
					</tr>
				</c:forEach>
			</tbody>
		</table>		
	</c:otherwise>
</c:choose>

