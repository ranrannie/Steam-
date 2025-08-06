package com.wei.steam_copy.utils;

import org.apache.commons.fileupload.FileItemIterator;
import org.apache.commons.fileupload.FileItemStream;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.http.HttpServletRequest;
import java.io.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;

public class FileUploadUtils {

    //类中方法 混合上传
    //name属性  key    输入数据 value 获取到
    // key-value 键值对
    public static HashMap<String,String> getValues(HttpServletRequest request) {

        //存的 提交的数据  文件名 + 普通信息
        HashMap<String, String> map = new HashMap<>();

        try {
            request.setCharacterEncoding("utf-8");
            //磁盘文件项工厂：提交的数据  存储
            DiskFileItemFactory factory = new DiskFileItemFactory();
            //服务文件应用上传
            ServletFileUpload upload = new ServletFileUpload(factory);
            //得到迭代器 访问每一个数据
            FileItemIterator itemIterator = upload.getItemIterator(request);

            //现在多个数据 不确定多少个 while循环
            while (itemIterator.hasNext()) {
                //迭代器 获取 每一个数据 取出的每一个文件 都是一个 文件项流   stream 得到上传数据 信息
                FileItemStream stream = itemIterator.next();
                InputStream inputStream = stream.openStream();

                //获取提交的数据 输入的数据
                String value = stream.getName();
                String key = stream.getFieldName();

                if (stream.isFormField()) {
                    //普通信息  接收  底层 字节 字符不显示

                    //字节流 转为 字符流 正确的显示
                    InputStreamReader reader = new InputStreamReader(inputStream, "utf-8");
                    //直接取出数据  但是  缓冲流 提高 IO流 读取速度  读取的次数少了  性能 效率自然提高了
                    BufferedReader bufferedReader = new BufferedReader(reader);
                    String data = bufferedReader.readLine();
                    //传递的普通数据

                    //存储用户提交的普通信息
                    map.put(key, data);
                } else {

                    //表单中 文件输入框
                    if (!value.equals("")) {
                        //上传了呗
                        //文件  上传
                        //正常上传 时间戳
                        String time = DateTimeFormatter.ofPattern("yyyyMMddHHmmss").format(LocalDateTime.now());
                        String fileName = time + value;
                        //文件名称
                        map.put(key, fileName);

                        //存储地址
                        String path = request.getSession().getServletContext().getRealPath("img");

                        //存储
                        map.put("path", path);

                        //创建 文件 FIle 路径 + 名称
                        File file = new File(path + "\\" + fileName);

                        //IO对写  输入流
                        FileOutputStream outputStream = new FileOutputStream(file);

                        //创建 字节数组 临时缓存数据
                        byte[] bytes = new byte[1024]; //1kb
                        int size;

                        while ((size = inputStream.read(bytes)) != -1) {
                            outputStream.write(bytes, 0, size);
                        }
                        outputStream.close();
                    } else {

                        //不上传 也要存
                        map.put(key,"没有上传文件.jpg");
                    }
                }
                inputStream.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        //返回数据
        return map;
    }
}
