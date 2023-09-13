package com.legalpillers.controller;

import java.io.IOException;
import java.util.Collections;
import java.util.List;

import javax.servlet.http.HttpServletResponse;

import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import com.legalpillers.model.ServiceRequests;

public class ExcelGeneratorUtility {

    public static void serviceRequestReport(HttpServletResponse response, List<ServiceRequests> serviceRequestRecords) {
    	try(Workbook workbook = new XSSFWorkbook()){
            Sheet sheet = workbook.createSheet("Service Requests Records");

            CellStyle cellStyle = workbook.createCellStyle();


            //set border to table
            cellStyle.setBorderTop(BorderStyle.MEDIUM);
            cellStyle.setBorderRight(BorderStyle.MEDIUM);
            cellStyle.setBorderBottom(BorderStyle.MEDIUM);
            cellStyle.setBorderLeft(BorderStyle.MEDIUM);
            cellStyle.setAlignment(HorizontalAlignment.LEFT);


            // Header
            Row row = sheet.createRow(0);
            Cell cell = row.createCell(0);
            cell.setCellValue("Id");
            cell.setCellStyle(cellStyle);


            Cell cell1 = row.createCell(1);
            cell1.setCellValue("Name");
            cell1.setCellStyle(cellStyle);


            Cell cell2 = row.createCell(2);
            cell2.setCellValue("Email");
            cell2.setCellStyle(cellStyle);
            
            Cell cell3 = row.createCell(3);
            cell3.setCellValue("Phone Number");
            cell3.setCellStyle(cellStyle);
            
            Cell cell4 = row.createCell(4);
            cell4.setCellValue("Service Name");
            cell4.setCellStyle(cellStyle);
            
            Cell cell5 = row.createCell(5);
            cell5.setCellValue("Date");
            cell5.setCellStyle(cellStyle);

            //Set data
            int rowNum = 1;
            //for (ServiceRequests serviceRequest : serviceRequestRecords) {
            for(int i=serviceRequestRecords.size()-1;i>=0;i--) {
            	ServiceRequests serviceRequest = serviceRequestRecords.get(i);
            	System.out.println("serviceRequest "+serviceRequest);
                Row empDataRow = sheet.createRow(rowNum++);
                Cell empIdCell = empDataRow.createCell(0);
                empIdCell.setCellStyle(cellStyle);
                empIdCell.setCellValue(serviceRequest.getId());

                Cell empNameCell = empDataRow.createCell(1);
                empNameCell.setCellStyle(cellStyle);
                empNameCell.setCellValue(serviceRequest.getName());

                Cell email = empDataRow.createCell(2);
                email.setCellStyle(cellStyle);
                email.setCellValue(serviceRequest.getEmail());
                
                Cell phone = empDataRow.createCell(3);
                phone.setCellStyle(cellStyle);
                phone.setCellValue(serviceRequest.getMobile());
                
                Cell service = empDataRow.createCell(4);
                service.setCellStyle(cellStyle);
                if(serviceRequest.getService()!=null)
                	service.setCellValue(serviceRequest.getService().getName());
                else
                	service.setCellValue("N/A");
                
                Cell date = empDataRow.createCell(5);
                date.setCellStyle(cellStyle);
                date.setCellValue(serviceRequest.getUpdationDate().toString());
            }

            //write output to response
            workbook.write(response.getOutputStream());

        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
