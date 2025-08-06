package com.wei.steam_copy.controller;



import com.wei.steam_copy.service.GoodsService;
import com.wei.steam_copy.utils.FileUploadUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "xiugaiC", value = "/xiugaiC")
public class XiuGaiController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("1111");
        // 获取要修改的商品ID
        String id = request.getParameter("id");
        // 查询商品信息
        GoodsService service = new GoodsService();
        ArrayList<HashMap<String, Object>> gamesList = service.getAllGoods();
        HashMap<String, Object> games = null;

        for(HashMap<String, Object> item : gamesList) {
            if(item.get("id").toString().equals(id)) {
                games = item;
                break;
            }
        }
        if(games != null) {
            request.setAttribute("games", games);
            request.getRequestDispatcher("XiuGai.jsp").forward(request, response);
        } else {
            response.sendRedirect("showC");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取表单数据
        HashMap<String, String> map = FileUploadUtils.getValues(request);

        // 从map中获取各字段值
        int id = Integer.parseInt(map.get("id"));
        String name = map.get("gname");
        String type = map.get("gtype");
        double price = Double.parseDouble(map.get("gprice"));
        String image = map.get("gpic");

        // 如果用户没有上传新图片，保留原图片
        if(image == null || image.isEmpty() || image.equals("没有上传文件.jpg")) {
            // 查询原图片路径
            GoodsService service = new GoodsService();
            ArrayList<HashMap<String, Object>> goodsList = service.getAllGoods();
            for(HashMap<String, Object> item : goodsList) {
                if(item.get("id").toString().equals(String.valueOf(id))) {
                    image = item.get("gpic").toString();
                    break;
                }
            }
        }

        // 调用Service更新商品
        GoodsService service = new GoodsService();
        int rows = service.updateGoods(id, name, type, price, image);

        if (rows == 1) {
            response.sendRedirect("showC");
        } else {
            request.setAttribute("error", "修改商品失败");
            request.getRequestDispatcher("XiuGai.jsp").forward(request, response);
        }
    }
}