package servlets;

import java.io.*;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

import beans.StudentInformation;
import dao.StudentDAO;
import dao.StudentDAOImpl;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

public class DownloadExcelServlet extends HttpServlet {

    // Handle POST requests
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        generateExcel(response);
    }

    // Handle GET requests by delegating to doPost()
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    // Method to generate and send Excel file
    private void generateExcel(HttpServletResponse response) throws IOException {
        StudentDAO dao = new StudentDAOImpl();
        List<StudentInformation> students = dao.getAllStudents();

        // Create Excel workbook and sheet
        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Students");

        // Header row
        Row header = sheet.createRow(0);
        String[] columns = {"Name", "Roll No", "Gender", "Branch", "Year/Sem", "Contact No"};
        for (int i = 0; i < columns.length; i++) {
            header.createCell(i).setCellValue(columns[i]);
        }

        // Data rows
        int rowNum = 1;
        for (StudentInformation s : students) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(s.getName());
            row.createCell(1).setCellValue(s.getRollNo());
            row.createCell(2).setCellValue(s.getGender());
            row.createCell(3).setCellValue(s.getBranch());
            row.createCell(4).setCellValue(s.getYearSem());
            row.createCell(5).setCellValue(s.getContactNo());
        }

        // Set response headers
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=students.xlsx");

        // Write workbook to output stream
        try (OutputStream out = response.getOutputStream()) {
            workbook.write(out);
        }

        workbook.close();
    }
}