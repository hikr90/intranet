<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="side_wrap">
    <c:if test="${not empty sidebarRoot}">
        <nav id="sideArea" aria-labelledby="sidebarHeading">
            <h2 id="sidebarHeading" class="sidebar_heading">${sidebarRoot.menuNm}</h2>
            <c:if test="${not empty sidebarChildren[sidebarRoot.menuCd]}">
                <ul class="sidebar_items">
                    <c:forEach var="menu1" items="${sidebarChildren[sidebarRoot.menuCd]}">
                        <li>
                            <c:choose>
                                <c:when test="${not empty sidebarChildren[menu1.menuCd]}">
                                    <details ${sidebarOpen.contains(menu1.menuCd) ? 'open' : ''}>
                                        <summary class="sidebar_entry ${setMenu eq menu1.menuCd ? 'sidebar_current' : ''}">${menu1.menuNm}</summary>
                                        <c:if test="${not empty menu1.menuUrl}">
                                            <button type="button" class="sidebar_entry sidebar_parent_link"
                                                    aria-current="${setMenu eq menu1.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                    data-menu-url="${menu1.menuUrl}" data-menu-cd="${menu1.menuCd}"
                                                    data-lead-menu-cd="${menu1.leadMenuCd}" data-menu-pos="left"
                                                    data-emp-idx="${empVO.empIdx}">${menu1.menuNm} 열기</button>
                                        </c:if>
                                        <ul class="sidebar_items">
                                            <c:forEach var="menu2" items="${sidebarChildren[menu1.menuCd]}">
                                                <li>
                                                    <c:choose>
                                                        <c:when test="${not empty sidebarChildren[menu2.menuCd]}">
                                                            <details ${sidebarOpen.contains(menu2.menuCd) ? 'open' : ''}>
                                                                <summary class="sidebar_entry ${setMenu eq menu2.menuCd ? 'sidebar_current' : ''}">${menu2.menuNm}</summary>
                                                                <c:if test="${not empty menu2.menuUrl}">
                                                                    <button type="button" class="sidebar_entry sidebar_parent_link"
                                                                            aria-current="${setMenu eq menu2.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                            data-menu-url="${menu2.menuUrl}" data-menu-cd="${menu2.menuCd}"
                                                                            data-lead-menu-cd="${menu2.leadMenuCd}" data-menu-pos="left"
                                                                            data-emp-idx="${empVO.empIdx}">${menu2.menuNm} 열기</button>
                                                                </c:if>
                                                                <ul class="sidebar_items">
                                                                    <c:forEach var="menu3" items="${sidebarChildren[menu2.menuCd]}">
                                                                        <li>
                                                                            <c:choose>
                                                                                <c:when test="${not empty menu3.menuUrl}">
                                                                                    <button type="button" class="sidebar_entry ${setMenu eq menu3.menuCd ? 'sidebar_current' : ''}"
                                                                                            aria-current="${setMenu eq menu3.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                                            data-menu-url="${menu3.menuUrl}" data-menu-cd="${menu3.menuCd}"
                                                                                            data-lead-menu-cd="${menu3.leadMenuCd}" data-menu-pos="left"
                                                                                            data-emp-idx="${empVO.empIdx}">${menu3.menuNm}</button>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <span class="sidebar_entry">${menu3.menuNm}</span>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </li>
                                                                    </c:forEach>
                                                                </ul>
                                                            </details>
                                                        </c:when>
                                                        <c:when test="${not empty menu2.menuUrl}">
                                                            <button type="button" class="sidebar_entry ${setMenu eq menu2.menuCd ? 'sidebar_current' : ''}"
                                                                    aria-current="${setMenu eq menu2.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                                                    data-menu-url="${menu2.menuUrl}" data-menu-cd="${menu2.menuCd}"
                                                                    data-lead-menu-cd="${menu2.leadMenuCd}" data-menu-pos="left"
                                                                    data-emp-idx="${empVO.empIdx}">${menu2.menuNm}</button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="sidebar_entry">${menu2.menuNm}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </details>
                                </c:when>
                                <c:when test="${not empty menu1.menuUrl}">
                                    <button type="button" class="sidebar_entry ${setMenu eq menu1.menuCd ? 'sidebar_current' : ''}"
                                            aria-current="${setMenu eq menu1.menuCd ? 'page' : 'false'}" onclick="goMenu(this);"
                                            data-menu-url="${menu1.menuUrl}" data-menu-cd="${menu1.menuCd}"
                                            data-lead-menu-cd="${menu1.leadMenuCd}" data-menu-pos="left"
                                            data-emp-idx="${empVO.empIdx}">${menu1.menuNm}</button>
                                </c:when>
                                <c:otherwise>
                                    <span class="sidebar_entry">${menu1.menuNm}</span>
                                </c:otherwise>
                            </c:choose>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
        </nav>
    </c:if>
</div>
