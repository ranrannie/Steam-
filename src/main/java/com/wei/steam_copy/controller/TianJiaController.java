package com.wei.steam_copy.controller;
import com.wei.steam_copy.service.GoodsService;
import com.wei.steam_copy.utils.FileUploadUtils;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;

@WebServlet(name = "tianjiaC", value = "/tianjiaC")
public class TianJiaController extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HashMap<String, String> map = FileUploadUtils.getValues(request);
        GoodsService service = new GoodsService();

        String name = map.get("gname");
        double price = Double.parseDouble(map.get("gprice"));
        String type = map.get("gtype");
        String image = map.get("gpic");

        int rows = service.addGoods(name, type, price,image);
        if (rows == 1) {
            response.sendRedirect("showC");
        }
    }

    public void destroy() {
    }
}