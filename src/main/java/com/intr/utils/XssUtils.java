package com.intr.utils;

import java.util.regex.Pattern;

import org.owasp.html.HtmlPolicyBuilder;
import org.owasp.html.PolicyFactory;
import org.owasp.html.Sanitizers;

public class XssUtils {

	// 기안 양식 자동 입력 항목
	private static final Pattern EDITOR_FIELD = Pattern.compile(
			"aprvDt|empNm|orgNm|rankNm|signNm|leavPeriod|leavRsn|leavtypeNm|substNm"
			+ "|methodNm|prepayAmt|prepayDt|prepayRsn|itemCnt|itemNm|itemTotal|mgtNo|reqDt|reqRsn|reqtypeNm"
			+ "|cardInfo|total|useAmt|useDt|useLoc|useRsn");

	// CKEditor 표 서식 및 결재 양식
	private static final PolicyFactory EDITOR_POLICY = Sanitizers.FORMATTING
			.and(Sanitizers.BLOCKS)
			.and(Sanitizers.STYLES)
			.and(Sanitizers.LINKS)
			.and(Sanitizers.IMAGES)
			.and(Sanitizers.TABLES)
			.and(new HtmlPolicyBuilder()
					.allowElements("table", "td", "th", "tr", "p", "colgroup", "col", "a")
					.allowAttributes("target").matching(true, "_blank", "_self").onElements("a")
					.requireRelsOnLinks("noopener")
					.allowAttributes("id").matching(EDITOR_FIELD).onElements("td", "p")
					.allowAttributes("id").matching(Pattern.compile("detailRow_[0-9]+")).onElements("tr")
					.allowAttributes("cellspacing", "cellpadding", "border").matching(Pattern.compile("[0-9]+")).onElements("table")
					.allowAttributes("width", "height").matching(Pattern.compile("[0-9]+%?")).onElements("table", "td", "th", "col", "tr")
					.allowAttributes("span").matching(Pattern.compile("[0-9]+")).onElements("col", "colgroup")
					.allowAttributes("summary").onElements("table")
					.toFactory());

	// 에디터 콘텐츠 XSS 방어
	public static String sanitize(String content) {
		return EDITOR_POLICY.sanitize(content);
	}
}
