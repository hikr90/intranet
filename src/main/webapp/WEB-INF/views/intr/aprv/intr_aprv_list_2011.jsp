<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="aprvCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>결재내역 목록 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="w15per">
		<col class="w10per">
		<col class="auto">
		<col class="w15per">
		<col class="w10per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">번호</th>
            <th class="table_header" scope="col">기안문 양식</th>
            <th class="table_header" scope="col">결재단계</th>
            <th class="table_header" scope="col">제목</th>
            <th class="table_header" scope="col">기안자</th>
            <th class="table_header" scope="col">기안일자</th>
		</tr>
	</thead>
	<tbody>
    	<c:forEach var="list" items="${defaultList}">
			<tr>
                <td class="table_cell">
                    ${list.listCnt - list.num + 1}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.tempNm)}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.aprvstepNm)}
                </td>
                <td class="_title table_cell">
					<c:if test="${list.fileYn eq 'Y'}">
						<img alt="첨부파일 있음" src='resources/images/icon/icon_attach.png' width="15" height="15" />
					</c:if>
					<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.aprvId)}');">
						<c:if test="${list.isNew eq 'Y'}">
							<span class="new_badge">[신규]</span>
						</c:if>
						${Encode.forHtml(list.aprvTitle)}
					</a>
				</td>
                <td class="table_cell">
                    ${Encode.forHtml(list.orgNm)} ${Encode.forHtml(list.empNm)} ${Encode.forHtml(list.rankNm)}
                </td>
                <td class="table_cell">
					<span class="date">
						<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
						<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>

						${Encode.forHtml(formatDt)}
					</span>
				</td>
            </tr>
        </c:forEach>

        <!-- 글이 없는 경우 -->
        <c:if test="${empty defaultList}">
            <tr>
                <td class="table_cell" align="center" colspan="6">
              	      등록된 글이 없습니다.
                </td>
            </tr>
        </c:if>
	</tbody>
</table>

<c:if test="${aprvCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
