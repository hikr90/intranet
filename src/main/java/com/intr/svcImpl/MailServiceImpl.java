package com.intr.svcImpl;

import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.security.SecureRandom;
import java.util.Map;
import java.util.UUID;

import org.json.simple.JSONObject;
import jakarta.servlet.http.HttpSession;

import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSenderImpl;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.EmpDao;
import com.intr.svc.MailService;

@Service
@Transactional(rollbackFor = Exception.class)
public class MailServiceImpl implements MailService {
	//
	@Autowired
	HttpServletRequest request;
	
	@Autowired
	EmpDao empDao;

	@Autowired
	JavaMailSenderImpl javaMailSender;

	private final SecureRandom random = new SecureRandom();

	// 메일 전송
	public String sendMail(Model model, HashMap<String, Object> paramMap) throws Exception {
		//
		HttpSession session = request.getSession();
		boolean findId = paramMap.containsKey("findNm");
		String key = "";
		long expiresAt;
		//
		HashMap<String, Object> defaultInfo = empDao.empInqyDao1020(paramMap);
		if (defaultInfo != null) {
			// 인증번호 생성
			String joinCode = String.valueOf(random.nextInt(900000) + 100000);
	
			//--------------------------------------------------------------------------------------------
			// 제목 및 내용
			//--------------------------------------------------------------------------------------------
			String subject = "[인트라넷] 계정 찾기 인증번호 안내";
			String path = "/resources/html/verification_code.html";
			String html = "";
			
			try (InputStream is = request.getServletContext().getResourceAsStream(path)) {
				html = new String(is.readAllBytes(), StandardCharsets.UTF_8);
				html = html.replace("{joinCode}", joinCode);
			}
	
			//--------------------------------------------------------------------------------------------
			// 발신자, 수신자
			//--------------------------------------------------------------------------------------------
			String sender = javaMailSender.getUsername();
			String receiver = (String)defaultInfo.get("email");
	
			//--------------------------------------------------------------------------------------------
			// 메일 구성
			//--------------------------------------------------------------------------------------------
			MimeMessage message = javaMailSender.createMimeMessage();
			MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
			helper.setSubject(subject);
			helper.setText(html, true);
			helper.setFrom(sender);
			helper.setTo(receiver);
	
			//--------------------------------------------------------------------------------------------
			// 메일 전송
			//--------------------------------------------------------------------------------------------
			javaMailSender.send(message);
	
			// 발송 성공 시 기존 인증정보 교체
			key = UUID.randomUUID().toString();
			expiresAt = System.currentTimeMillis() + 300000L;
			//
			HashMap<String, Object> authMap = new HashMap<String, Object>();
			authMap.put("key", key);
			authMap.put("empId", defaultInfo.get("empId"));
			authMap.put("findId", findId);
			authMap.put("code", joinCode);
			authMap.put("expiresAt", expiresAt);
			//
			synchronized (session) {
				session.setAttribute("recovery", authMap);
			}
			
		} else {
			return "{}";
		}
		return JSONObject.toJSONString(Map.of("key", key, "expiresAt", expiresAt, "serverTime", System.currentTimeMillis()));
	}
}
