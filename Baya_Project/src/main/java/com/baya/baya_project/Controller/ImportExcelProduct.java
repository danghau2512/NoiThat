package com.baya.baya_project.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import com.baya.baya_project.Model.ProductExcel;
import com.baya.baya_project.service.ProductAdminService;
import org.apache.poi.ss.usermodel.*;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/ImportExcelProduct")
@MultipartConfig
public class ImportExcelProduct extends HttpServlet {

    private ProductAdminService productAdminService = new ProductAdminService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Part filePart = request.getPart("excelFile");

        if (filePart == null || filePart.getSize() == 0) {
            request.setAttribute("message", "Không có file nào được chọn.");
            request.getRequestDispatcher("productExcel.jsp").forward(request, response);
            return;
        }

        InputStream inputStream = filePart.getInputStream();
        List<ProductExcel> productList = new ArrayList<>();

        // Đường dẫn thư mục để lưu ảnh tải về
        String saveFolderPath = getServletContext().getRealPath("/assets/images/product/");

        try (Workbook workbook = WorkbookFactory.create(inputStream)) {
            Sheet sheet = workbook.getSheetAt(0);

            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;

                String productCode = getStringCell(row, 3);
                if (productAdminService.isProductCodeExists(productCode)) {
                    continue;
                }

                ProductExcel product = new ProductExcel();
                product.setName(getStringCell(row, 0));
                product.setMainCategory(getStringCell(row, 1));
                product.setSubCategory(getStringCell(row, 2));
                product.setCode(productCode);
                product.setDescription(getStringCell(row, 4));
                product.setStandard(getStringCell(row, 5));
                product.setMaterial(getStringCell(row, 6));
                product.setSize(getStringCell(row, 7));
                product.setOrigin(getStringCell(row, 8));
                product.setStock((int) getNumericCell(row, 9));
                product.setPrice(getNumericCell(row, 10));

                // Xử lý ảnh chính
                String mainImageUrl = getStringCell(row, 11);
                String mainImagePath = downloadAndSaveImage(mainImageUrl, saveFolderPath);
                product.setImage(mainImagePath);

                // Xử lý ảnh liên quan
                String relatedImages = getStringCell(row, 12);
                if (relatedImages != null && !relatedImages.isEmpty()) {
                    List<String> relatedImageList = Arrays.stream(relatedImages.split(","))
                            .map(String::trim)
                            .map(url -> downloadAndSaveImage(url, saveFolderPath))
                            .collect(Collectors.toList());
                    product.setRelatedImages(relatedImageList);
                } else {
                    product.setRelatedImages(new ArrayList<>());
                }

                productList.add(product);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Lỗi khi đọc file Excel: " + e.getMessage());
            request.getRequestDispatcher("productExcel.jsp").forward(request, response);
            return;
        }

        request.setAttribute("importedProducts", productList);
        request.getRequestDispatcher("productExcel.jsp").forward(request, response);
    }

    private String getStringCell(Row row, int cellIndex) {
        Cell cell = row.getCell(cellIndex);
        if (cell == null) return "";
        cell.setCellType(CellType.STRING);
        return cell.getStringCellValue().trim();
    }

    private double getNumericCell(Row row, int cellIndex) {
        Cell cell = row.getCell(cellIndex);
        if (cell == null) return 0;
        try {
            return cell.getNumericCellValue();
        } catch (Exception e) {
            try {
                return Double.parseDouble(cell.getStringCellValue().trim());
            } catch (Exception ex) {
                return 0;
            }
        }
    }

    // Hàm tải ảnh từ link và lưu vào thư mục chỉ định
    private String downloadAndSaveImage(String imageUrl, String saveFolderPath) {
        try {
            // Tạo tên ảnh từ SHA-256 hash của URL
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(imageUrl.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) sb.append(String.format("%02x", b));
            String fileName = sb.toString() + ".jpg";

            // Mở stream từ URL ảnh
            URL url = new URL(imageUrl);
            InputStream inputStream = url.openStream();

            // Tạo thư mục nếu chưa có
            File folder = new File(saveFolderPath);
            if (!folder.exists()) folder.mkdirs();

            // Lưu ảnh vào file
            File file = new File(folder, fileName);
            try (FileOutputStream outputStream = new FileOutputStream(file)) {
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = inputStream.read(buffer)) != -1) {
                    outputStream.write(buffer, 0, bytesRead);
                }
            }

            inputStream.close();
            return "assets/images/product/" + fileName;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
