package com.legalpillers.controller;

import java.net.URI;
import java.util.regex.Pattern;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.client.RestTemplate;

@Component
public class CaptchaService{
	final Logger logger = LoggerFactory.getLogger(CaptchaService.class);
	
	private String googleCaptchaURL = "https://www.google.com/recaptcha/api/siteverify";
	private String secretKey = "6LeGMnokAAAAAB5vNerJLrr1PQBhNWtV59_nwJhG";
    
	@Autowired
    private RestTemplate restTemplate;

    private static Pattern RESPONSE_PATTERN = Pattern.compile("[A-Za-z0-9_-]+");

    public boolean validate(String response,String IPAdress) {
        if(!responseSanityCheck(response)) {
        	logger.info("Response contains invalid characters");
            return false;
        }

        URI verifyUri = URI.create(String.format(googleCaptchaURL+"?secret=%s&response=%s&remoteip=%s",
        		secretKey, response, IPAdress));

        GoogleResponse googleResponse = restTemplate.getForObject(verifyUri, GoogleResponse.class);

        if(!googleResponse.isSuccess()) {
        	logger.info("reCaptcha was not successfully validated");
        	return false;
        }else {
        	logger.info("Captcha is valid");
        	return true;
        }
    }

    private boolean responseSanityCheck(String response) {
        return StringUtils.hasLength(response) && RESPONSE_PATTERN.matcher(response).matches();
    }
}