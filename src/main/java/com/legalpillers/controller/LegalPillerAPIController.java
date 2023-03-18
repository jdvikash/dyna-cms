package com.legalpillers.controller;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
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


}
