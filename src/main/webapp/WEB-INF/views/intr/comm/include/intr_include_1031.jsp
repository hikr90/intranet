<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- 좌측 메뉴 -->
<div class="side_wrap">
    <c:if test="${not empty sidebarRoot}">
        <nav id="sideArea" aria-labelledby="sidebarHeading">
            <!-- 선택한 상단 메뉴명 -->
            <h2 id="sidebarHeading" class="sidebar_heading">
                ${Encode.forHtml(sidebarRoot.menuNm)}
            </h2>
            
            <!-- 좌측 1차 메뉴 -->
            <c:if test="${not empty sidebarChildren[sidebarRoot.menuCd]}">
                <ul class="sidebar_items">
                    <c:forEach var="menu1" items="${sidebarChildren[sidebarRoot.menuCd]}">
                        <li>
                            <c:choose>
                                <c:when test="${not empty sidebarChildren[menu1.menuCd]}">
                                    <details ${sidebarOpen.contains(menu1.menuCd) ? 'open' : ''}>
                                        <summary class="sidebar_entry ${setMenu eq menu1.menuCd ? 'sidebar_current' : ''}">
                                            ${Encode.forHtml(menu1.menuNm)}
                                        </summary>
                                        <!-- 상위 메뉴에 연결된 화면 열기 -->
                                        <c:if test="${not empty menu1.menuUrl}">
                                            <button type="button" class="sidebar_entry sidebar_parent_link"
                                                    aria-current="${setMenu eq menu1.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                    menuUrl="${Encode.forHtmlAttribute(menu1.menuUrl)}" menuCd="${Encode.forHtmlAttribute(menu1.menuCd)}"
                                                    leadMenuCd="${Encode.forHtmlAttribute(menu1.leadMenuCd)}" menuPos="left"
                                                    empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(menu1.menuNm)} 열기</button>
                                        </c:if>
                                        
                                        <!-- 좌측 2차 메뉴 -->
                                        <ul class="sidebar_items">
                                            <c:forEach var="menu2" items="${sidebarChildren[menu1.menuCd]}">
                                                <li>
                                                    <c:choose>
                                                        <c:when test="${not empty sidebarChildren[menu2.menuCd]}">
                                                            <details ${sidebarOpen.contains(menu2.menuCd) ? 'open' : ''}>
                                                                <summary class="sidebar_entry ${setMenu eq menu2.menuCd ? 'sidebar_current' : ''}">
                                                                    ${Encode.forHtml(menu2.menuNm)}
                                                                </summary>
                                                                <c:if test="${not empty menu2.menuUrl}">
                                                                    <button type="button" class="sidebar_entry sidebar_parent_link"
                                                                            aria-current="${setMenu eq menu2.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                            menuUrl="${Encode.forHtmlAttribute(menu2.menuUrl)}" menuCd="${Encode.forHtmlAttribute(menu2.menuCd)}"
                                                                            leadMenuCd="${Encode.forHtmlAttribute(menu2.leadMenuCd)}" menuPos="left"
                                                                            empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(menu2.menuNm)} 열기</button>
                                                                </c:if>
                                                                
                                                                <!-- 좌측 3차 메뉴 -->
                                                                <ul class="sidebar_items">
                                                                    <c:forEach var="menu3" items="${sidebarChildren[menu2.menuCd]}">
                                                                        <li>
                                                                            <c:choose>
                                                                                <c:when test="${not empty menu3.menuUrl}">
                                                                                    <button type="button" class="sidebar_entry ${setMenu eq menu3.menuCd ? 'sidebar_current' : ''}"
                                                                                            aria-current="${setMenu eq menu3.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                                            menuUrl="${Encode.forHtmlAttribute(menu3.menuUrl)}" menuCd="${Encode.forHtmlAttribute(menu3.menuCd)}"
                                                                                            leadMenuCd="${Encode.forHtmlAttribute(menu3.leadMenuCd)}" menuPos="left"
                                                                                            empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(menu3.menuNm)}</button>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <span class="sidebar_entry">
                                                                                        ${Encode.forHtml(menu3.menuNm)}
                                                                                    </span>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </li>
                                                                    </c:forEach>
                                                                </ul>
                                                            </details>
                                                        </c:when>
                                                        <c:when test="${not empty menu2.menuUrl}">
                                                            <!-- 하위 메뉴가 없는 2차 메뉴 이동 -->
                                                            <button type="button" class="sidebar_entry ${setMenu eq menu2.menuCd ? 'sidebar_current' : ''}"
                                                                    aria-current="${setMenu eq menu2.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                    menuUrl="${Encode.forHtmlAttribute(menu2.menuUrl)}" menuCd="${Encode.forHtmlAttribute(menu2.menuCd)}"
                                                                    leadMenuCd="${Encode.forHtmlAttribute(menu2.leadMenuCd)}" menuPos="left"
                                                                    empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(menu2.menuNm)}</button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="sidebar_entry">
                                                                ${Encode.forHtml(menu2.menuNm)}
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </details>
                                </c:when>
                                <c:when test="${not empty menu1.menuUrl}">
                                    <!-- 하위 메뉴가 없는 1차 메뉴 이동 -->
                                    <button type="button" class="sidebar_entry ${setMenu eq menu1.menuCd ? 'sidebar_current' : ''}"
                                            aria-current="${setMenu eq menu1.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                            menuUrl="${Encode.forHtmlAttribute(menu1.menuUrl)}" menuCd="${Encode.forHtmlAttribute(menu1.menuCd)}"
                                            leadMenuCd="${Encode.forHtmlAttribute(menu1.leadMenuCd)}" menuPos="left"
                                            empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">${Encode.forHtml(menu1.menuNm)}</button>
                                </c:when>
                                <c:otherwise>
                                    <span class="sidebar_entry">
                                        ${Encode.forHtml(menu1.menuNm)}
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
        </nav>
    </c:if>
</div>
