package com.intr.svcImpl;

import java.util.HashMap;
import java.util.Random;

import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSenderImpl;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;

import com.intr.dao.CoreDao;
import com.intr.dao.EmpDao;
import com.intr.dao.QueryDao;
import com.intr.dao.UtilDao;
import com.intr.svc.MailService;

@Service
@Transactional(rollbackFor = Exception.class)
public class MailServiceImpl implements MailService {
	//
	@Autowired
	HttpServletRequest request;
	
	@Autowired
	UtilDao utilDao;

	@Autowired
	CoreDao coreDao;
	
	@Autowired
	EmpDao empDao;
	
	@Autowired
	QueryDao queryDao;
	
    @Autowired
    JavaMailSenderImpl javaMailSender;
    
	// 메일 전송
    public String sendMail(Model model, HashMap<String, Object> paramMap) throws Exception {
    	//
    	String joinCode = "";
    	HashMap<String, Object> defaultInfo = empDao.empInqyDao1020(paramMap);

    	if (defaultInfo != null) {
    		//--------------------------------------------------------------------------------------------
			// 인증코드 생성
			//--------------------------------------------------------------------------------------------
    		joinCode = String.valueOf(new Random().nextInt(10000) + 100000);

    		//--------------------------------------------------------------------------------------------
			// 제목 및 내용
			//--------------------------------------------------------------------------------------------
    		String subject = "[인트라넷] 정보 찾기 인증코드 발급 안내";
    		StringBuilder sb = new StringBuilder();
    		sb.append("[INTR] 정보 찾기 인증코드 발급 안내\n");
    		sb.append("인증 코드는 ").append(joinCode).append("입니다.\n");
    		sb.append("\n");
    		sb.append("인증 코드를 입력해주세요.");

    		//--------------------------------------------------------------------------------------------
			// 발신자, 수신자
			//--------------------------------------------------------------------------------------------
    		defaultInfo = empDao.empInqyDao1030();
    		String sender = String.valueOf(defaultInfo.get("email"));
    		String receiver = String.valueOf(paramMap.get("findEmail"));

    		//--------------------------------------------------------------------------------------------
			// 메일 구성
			//--------------------------------------------------------------------------------------------
    		MimeMessage message = javaMailSender.createMimeMessage();
    		MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
    		helper.setSubject(subject);
			helper.setText(sb.toString(), buildHtmlBody(joinCode));
    		helper.setFrom(sender);
    		helper.setTo(receiver);

    		//--------------------------------------------------------------------------------------------
			// 메일 전송
			//--------------------------------------------------------------------------------------------
    		javaMailSender.send(message);
    	}

    	return String.format("[{'joinCode':'%s'}]", joinCode);
    }

    // 인증 메일 HTML 본문 생성
	private String buildHtmlBody(String joinCode) {
		return """
			<table role="presentation" width="100%" cellspacing="0" cellpadding="0"
			       style="background:#f2f5f9; padding:24px 12px; color:#253247;
			              font-family:'Malgun Gothic',Arial,sans-serif">
			  <tr>
			    <td align="center">
			      <table role="presentation" width="100%" cellspacing="0" cellpadding="0"
			             style="max-width:520px; background:#fff; border:1px solid #d6d6d6;
			                    border-top:3px solid #214b97; text-align:left">
			        <tr>
			          <td style="padding:20px 24px; border-bottom:1px solid #d6d6d6;
			                     color:#214b97; font-size:15px; font-weight:bold">
			            INTR EMP SYSTEM
			          </td>
			        </tr>
			        <tr>
			          <td style="padding:24px">
			            <h1 style="margin:0 0 10px; font-size:22px; line-height:1.4">
			              정보 찾기 인증코드
			            </h1>
			            <p style="margin:0 0 18px; font-size:14px; line-height:1.6">
			              정보 찾기 화면에 아래 인증코드를 입력해주세요.
			            </p>
			            <div style="padding:16px 12px; background:#edf2fb; border:1px solid #d6d6d6;
			                        text-align:center; color:#214b97; font-size:30px; line-height:1.3;
			                        font-weight:bold; letter-spacing:4px">
			              {joinCode}
			            </div>
			          </td>
			        </tr>
			      </table>
			    </td>
			  </tr>
			</table>
			""".replace("{joinCode}", joinCode);
	}
}
