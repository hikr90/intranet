<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:choose>
	<c:when test="${empty projList}">
		<div class="project_empty">등록된 프로젝트가 없습니다.</div>
	</c:when>
	<c:otherwise>
		<div class="statistics_list_meta">
			<span id="statisticsUnit" class="statistics_unit">(단위 : M/M)</span>
		</div>
		<fmt:setLocale value="ko_KR" />
		<div class="post_table_wrap scroll_wrap employee_statistics project_statistics">
			<table class="post_table data_table" aria-describedby="statisticsUnit" style="min-width: ${fn:length(ymList) * 92 + 395}px;">
				<caption>프로젝트 공수 현황 목록</caption>
				<colgroup>
					<col class="statistics_department">
					<c:forEach var="ym" items="${ymList}">
						<col>
					</c:forEach>
					<col class="statistics_total">
				</colgroup>
				<thead>
					<tr>
						<th class="table_header" scope="col">참여자</th>
						<c:forEach var="ym" items="${ymList}">
							<th class="table_header" scope="col">
								${Encode.forHtml(ym)}
							</th>
						</c:forEach>
						<th class="table_header" scope="col">합계</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="emp" items="${empList}">
						<tr>
							<td class="table_cell">
								${Encode.forHtml(emp.orgNm)} ${Encode.forHtml(emp.empNm)} ${Encode.forHtml(emp.rankNm)}
							</td>
							<c:forEach var="ym" items="${ymList}">
								<c:set var="key" value="${emp.empIdx}_${ym}" />
								<td class="table_cell">
									<fmt:formatNumber value="${empty statList[key] ? 0 : statList[key]}" pattern="0.00" />
								</td>
							</c:forEach>
							<td class="bold table_cell">
								<fmt:formatNumber value="${emp.effort}" pattern="0.00" />
							</td>
						</tr>
					</c:forEach>
				</tbody>
				<c:if test="${not empty empList}">
					<tfoot>
						<tr>
							<th class="table_total_label table_cell" scope="row">월 합계</th>
							<c:forEach var="ym" items="${ymList}">
								<c:set var="key" value="전체_${ym}" />
								<td class="bold table_cell">
									<fmt:formatNumber value="${empty statList[key] ? 0 : statList[key]}" pattern="0.00" />
								</td>
							</c:forEach>
							<td class="bold table_cell">
								<fmt:formatNumber value="${statList['전체_합계']}" pattern="0.00" />
							</td>
						</tr>
					</tfoot>
				</c:if>
			</table>
			<c:if test="${empty empList}">
				<div class="project_empty">등록된 업무보고가 없습니다.</div>
			</c:if>
		</div>
	</c:otherwise>
</c:choose>
