<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="noticeCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>공지사항 목록 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="auto">
		<col class="w15per">
		<col class="w15per">
		<col class="w15per">
		<col class="w5per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">번호</th>
            <th class="table_header" scope="col">제목</th>
            <th class="table_header" scope="col">부서</th>
            <th class="table_header" scope="col">작성자</th>
            <th class="table_header" scope="col">작성일자</th>
            <th class="table_header" scope="col">조회수</th>
		</tr>
	</thead>
	<tbody>
       <c:forEach var="list" items="${defaultList}">
		<tr>
            <td class="table_cell">
                ${list.pinYn eq 'Y' ? '-' : list.listCnt - list.num + 1}
            </td>
            <td class="_title table_cell">
				<c:if test="${list.pinYn eq 'Y'}">
					<img alt="상단 고정" src='resources/images/icon/icon_pin.png' width="15" height="15" />
				</c:if>
				<c:if test="${list.fileYn eq 'Y'}">
					<img alt="첨부파일 있음" src='resources/images/icon/icon_attach.png' width="15" height="15" />
				</c:if>
				<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.brdId)}');">
					<c:if test="${list.isNew eq 'Y'}">
						<span class="new_badge">[신규]</span>
					</c:if>
					<c:choose>
						<c:when test="${list.pinYn eq 'Y'}">
							<strong>
								${Encode.forHtml(list.brdTitle)}
							</strong>
						</c:when>
						<c:otherwise>
							${Encode.forHtml(list.brdTitle)}
						</c:otherwise>
					</c:choose>
				</a>
			</td>
            <td class="table_cell">
                ${Encode.forHtml(list.orgNm)}
            </td>
            <td class="table_cell">
                ${Encode.forHtml(list.empNm)} ${Encode.forHtml(list.rankNm)}
            </td>
            <td class="table_cell">
				<span class="date">
					<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
					<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
					${Encode.forHtml(formatDt)}
				</span>
			</td>
            <td class="table_cell">
                ${list.readHit}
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

<c:if test="${noticeCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
