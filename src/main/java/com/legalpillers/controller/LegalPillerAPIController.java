package com.legalpillers.controller;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.Multipart;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.FileSystemResource;
import org.springframework.http.ResponseEntity;
import org.springframework.mail.MailException;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.mail.javamail.MimeMessagePreparator;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import com.legalpillers.model.ServiceRequestData;
import com.legalpillers.services.ServiceRequestsService;

@RestController
public class LegalPillerAPIController {
	
	final Logger logger = LoggerFactory.getLogger(LegalPillerAPIController.class);
	
	@Autowired
	private ServiceRequestsService serviceRequestsService;

	@Value("${service.token}")
	private String serviceToken;

	@GetMapping(value = "/api/getAllServicesRequest/{token}")
	public ResponseEntity<List<ServiceRequestData>> getAllServiceRequest(@PathVariable(value = "token") String token,HttpServletRequest req){
		try {
			if(token !=null && token.equals(serviceToken))
			{
				logger.info("Request for all the service request records from IP: "+req.getRemoteAddr()+" with TOKEN["+token+"]");
				List<ServiceRequestData> records = serviceRequestsService.getAllServiceRequest();
				logger.info("record sharing records with size:"+records.size());
				return ResponseEntity.ok(records);
			}else {
				logger.info("TOKEN NOT FOUND OR INVALID TOKEN FOUND IN REQUETS TOKEN["+token+"]");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ResponseEntity.ok(null);
		
	}

	@Value("${spring.datasource.username}")
	String userName;
	
	@Value("${spring.datasource.password}")
	String password;
	
	@Value("${database.name}")
	String dbname;
	
//	@Value("${mysqldump.path}")
//	String mysqldumpPath;
	
	@Value("${backup.folder}")
	String backupFolder;
	
	@Value("${backup.filename}")
	String backupFileName;
	
	@GetMapping("/api/db-backup")
    public ResponseEntity<String> dbDackup(){
		logger.info("db-backup started");
		String emailStatus = "unable to share back-up file with shared email";
        Date backupDate = new Date();
		SimpleDateFormat format = new SimpleDateFormat("dd-MM-yyyy-HH-mm");
		String backupDateStr = format.format(backupDate);
		File f1 = new File(backupFolder);
		f1.mkdir();
		String saveFileName = backupFileName + "-" + backupDateStr + ".sql";
		String backupPath = backupFolder + File.separator + saveFileName;
		logger.info("backupPath: "+backupPath); 
		//String executeCmd = mysqldumpPath+"mysqldump -u "+userName+" -p"+password+"  --databases "+dbname+" -r " + backupPath; 
		String executeCmd = "mysqldump -u "+userName+" -p"+password+"  --databases "+dbname+" -r " + backupPath; 
		logger.info("executeCmd: "+executeCmd);
		Process runtimeProcess = null;
		int processComplete = 0;
		
		try {
			runtimeProcess = Runtime.getRuntime().exec(executeCmd);
			processComplete = runtimeProcess.waitFor();
		} catch (Exception e) {
			e.printStackTrace();
		}
		logger.info("processComplete "+processComplete);
		if (processComplete == 0) {
			logger.info("db-backup completed at " + new Date());
			emailStatus = sendMailWithAttachment(backupDateStr,backupPath);
			return ResponseEntity.ok("Success,"+emailStatus );
		} else {
			logger.info("db-backup failed at " + new Date());
			return ResponseEntity.ok("Failed,Try again.");
		}
    }

	@Autowired
	private JavaMailSender mailSender;
	
	@Value("${spring.mail.username}")
	private String from;
	
	@Value("${spring.mail.to}")
	private String to;

	public String sendMailWithAttachment(String backupDateStr,String backupPath){
		MimeMessage mimeMessage = mailSender.createMimeMessage();
		FileSystemResource file = new FileSystemResource(backupPath);
		try {
			mimeMessage.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
		    MimeMessageHelper helper = new MimeMessageHelper(mimeMessage, true);
		    helper.setTo(new InternetAddress(to));
		    helper.addTo(new InternetAddress(to));
		    helper.setFrom(from);
		    helper.setSubject("Legalpillers database backup taken on "+backupDateStr);
		    helper.setText("Please find db backup taken on "+backupDateStr);
		    helper.addAttachment(file.getFilename(), file);
		    
		    mailSender.send(mimeMessage);
		    logger.info("backup-file shared with given email on "+backupDateStr);
			return "backup-file shared with given email on "+backupDateStr;
			
		} catch (Exception e) {
		    e.printStackTrace();
		    logger.info("unable to share back-up file with shared email on "+backupDateStr);
		    return "unable to share back-up file with shared email on "+backupDateStr;
		}
	}
}
