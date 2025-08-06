package com.wei.steam_copy.controller;



import com.wei.steam_copy.service.GoodsService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "shanchuC", value = "/shanchuC")
public class ShanChuController extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        //接值
        String id = request.getParameter("id");
        GoodsService service = new GoodsService();
        int rows = service.deleteGoods(Integer.parseInt(id));
        if (rows > 0) {
            response.sendRedirect("showC");
        }
    }
    public void destroy() {
    }
}
