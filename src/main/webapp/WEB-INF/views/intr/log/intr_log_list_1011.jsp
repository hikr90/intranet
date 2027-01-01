<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="logCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>로그 목록 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="w35per">
		<col class="w15per">
		<col class="w10per">
		<col class="w10per">
		<col class="w10per">
		<col class="w15per">
	</colgroup>
	<thead>
		<tr>
			<th class="table_header" scope="col">번호</th>
			<th class="table_header" scope="col">메시지</th>
			<th class="table_header" scope="col">요청 URI</th>
			<th class="table_header" scope="col">IP 주소</th>
			<th class="table_header" scope="col">부서</th>
			<th class="table_header" scope="col">요청자</th>
			<th class="table_header" scope="col">요청일자</th>
		</tr>
	</thead>
	<tbody>
       <c:forEach var="list" items="${defaultList}" varStatus="status">
		<tr>
			<td class="table_cell">
				${list.listCnt - list.num + 1}
			</td>
			<td class="_title table_cell cell_ellipsis">
				<a class="show_view a_title" onclick="popCall('${Encode.forJavaScript(list.logId)}');">
					${Encode.forHtml(list.logMsg)}
				</a>
			</td>
			<td class="table_cell">
				${Encode.forHtml(list.requestUri)}
			</td>
			<td class="table_cell">
				${Encode.forHtml(list.ipAddress)}
			</td>
			<td class="table_cell">
				${Encode.forHtml(list.orgNm)}
			</td>
			<td class="table_cell">
				${Encode.forHtml(list.empNm)}
			</td>
			<td class="table_cell"><span class="date">${Encode.forHtml(list.regDt)}</span></td>
		</tr>
        </c:forEach>

        <!-- 글이 없는 경우 -->
        <c:if test="${empty defaultList}">
            <tr>
                <td class="table_cell" align="center" colspan="7">
              	      등록된 이력이 없습니다.
                </td>
            </tr>
        </c:if>
	</tbody>
</table>

<c:if test="${logCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
