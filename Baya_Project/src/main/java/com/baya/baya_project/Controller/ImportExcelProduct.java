package com.baya.baya_project.Controller;

import com.mysql.cj.result.Row;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import com.baya.baya_project.Model.ProductExcel;
import org.apache.poi.ss.usermodel.*;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
@WebServlet("/ImportExcelProduct")
@MultipartConfig
public class ImportExcelProduct extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

//        Part filePart = request.getPart("excelFile");
//
//        if (filePart == null || filePart.getSize() == 0) {
//            request.setAttribute("message", "Không có file nào được chọn.");
//            request.getRequestDispatcher("productExcel.jsp").forward(request, response);
//            return;
//        }
//
//        InputStream inputStream = filePart.getInputStream();
//        List<ProductExcel> productList = new ArrayList<>();
//
//        try (Workbook workbook = WorkbookFactory.create(inputStream)) {
//            Sheet sheet = workbook.getSheetAt(0);
//
//            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
//                Row row = (Row) sheet.getRow(i);
//                if (row == null) continue;
//
//                ProductExcel product = new ProductExcel();
//
//                product.setName(getStringCell(row, 0));
//                product.setMainCategory(getStringCell(row, 1));
//                product.setSubCategory(getStringCell(row, 2));
//                product.setCode(getStringCell(row, 3));
//                product.setDescription(getStringCell(row, 4));
//                product.setStandard(getStringCell(row, 5));
//                product.setMaterial(getStringCell(row, 6));
//                product.setSize(getStringCell(row, 7));
//                product.setOrigin(getStringCell(row, 8));
//                product.setStock((int) getNumericCell(row, 9));
//                product.setPrice(getNumericCell(row, 10));
//                product.setImage(getStringCell(row, 11));
//
//                // Xử lý dữ liệu ảnh liên quan và tách thành danh sách
//                String relatedImages = getStringCell(row, 12);
//                if (relatedImages != null && !relatedImages.isEmpty()) {
//                    // Loại bỏ dấu ngoặc vuông và tách thành mảng
//                    List<String> relatedImageList = Arrays.stream(relatedImages.split(","))
//                            .map(String::trim) // Xử lý loại bỏ dấu trắng
//                            .map(s -> s.replace("[", "").replace("]", "")) // Loại bỏ dấu ngoặc vuông
//                            .collect(Collectors.toList());
//                    product.setRelatedImages(relatedImageList);
//                } else {
//                    product.setRelatedImages(new ArrayList<>());
//                }
//
//                productList.add(product);
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//            request.setAttribute("message", "Lỗi khi đọc file Excel: " + e.getMessage());
//            request.getRequestDispatcher("productExcel.jsp").forward(request, response);
//            return;
//        }
//
//        request.setAttribute("importedProducts", productList);
//        request.getRequestDispatcher("productExcel.jsp").forward(request, response);
//    }
//
//    private String getStringCell(Row row, int cellIndex) {
//        Cell cell = row.getCell(cellIndex);
//        if (cell == null) return "";
//        cell.setCellType(CellType.STRING);
//        return cell.getStringCellValue().trim();
//    }
//
//    private double getNumericCell(Row row, int cellIndex) {
//        Cell cell = row.getCell(cellIndex);
//        if (cell == null) return 0;
//        try {
//            return cell.getNumericCellValue();
//        } catch (Exception e) {
//            try {
//                return Double.parseDouble(cell.getStringCellValue().trim());
//            } catch (Exception ex) {
//                return 0;
//            }
//        }
    }
}
