package com.wei.steam_copy.utils;

import java.io.InputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Properties;

//数据库的封装工具类  简化JDBC链接操作
public class DbUtils {

    //通用的内容 类中声明

    //连接对象
    public static Connection connection = null;

    //语句对象
    private static Statement statement = null;

    //结果集对象 缓存查询的数据
    private static ResultSet resultSet = null;

    //连接参数 都写在类中  存在硬编码的问题

    //连接路径
    private static String url;

    //用户名
    private static String username;

    //密码
    private static String password;

    //驱动类的地址 路径
    private static String driver;


    //链接方法  静态代码块 ， 类加载时执行  创建   读取配置文件 加载好 链接
    static {
        try {
            //1.通过类加载器 获取配置文件 中的内容   得到输入流 IO流  （没讲）
            //输入流：InputStream,读取文件中的数据
            InputStream stream = DbUtils.class.getClassLoader().getResourceAsStream("com/wei/steam_copy/utils/db.properties");

            //2.从stream取出   properties
            Properties properties = new Properties();

            //3.加载配置文件
            properties.load(stream);

            //获取对应配置信息
            driver = properties.getProperty("db.driver");
            url = properties.getProperty("db.url");
            username = properties.getProperty("db.username");
            password = properties.getProperty("db.password");

            //加载驱动
            Class.forName(driver);

            //获取连接
            connection = DriverManager.getConnection(url,username,password);

            System.out.println("连接成功");
        }catch (Exception e){
            e.printStackTrace();
        }
    }


    //数据库操作 JDBC 两种  更新方法  非更新方法


    //封装更新方法， insert update delete
    public int update(String sql){
       try {
           //获取语句对象
           statement = connection.createStatement();
           //更新操作
           int i = statement.executeUpdate(sql);
           return i;
       }catch (Exception e){
           e.printStackTrace();
       }
       return -1;
    }

    //非更新方法
    public ArrayList<HashMap<String,Object>> query(String sql){

        //集合 程序中的数据
        ArrayList<HashMap<String,Object>> list = new ArrayList<>();

        try {
            statement = connection.createStatement();
            resultSet = statement.executeQuery(sql);

            //resultSet对象中：结果 和 列   但是 对于封装操作 不够看 

            //ResultSetMetaData:包含了resultSet对象中更加全面
            ResultSetMetaData metaData = resultSet.getMetaData();

            //有的表里 可能一条数据  n条件
            while (resultSet.next()){
                //判断有没有下一行数据
                
                //创建一个HashMap
                HashMap<String, Object> map = new HashMap<>();

                //获取当前这一条数据有多少列
                //System.out.println(metaData.getColumnCount());
                for (int i = 1; i <= metaData.getColumnCount();i++){
                    //当前这一条数据有几列    我就循环几次   这一条循环的数据  给到 map中

                    //获取 key（列名）  - value （对应的数据）
                    String columnLabel  = metaData.getColumnLabel(i);

                    //对应的值
                    Object value = resultSet.getObject(columnLabel);

                    map.put(columnLabel,value);
                }
                //循环一次就是一条数据
                list.add(map);
            }

        }catch (Exception e){
            e.printStackTrace();
        }
        return list;
    }


    //关闭方法

    public void close(){
        if (resultSet != null){
            try {
                resultSet.close();
            }catch (Exception e){
                e.printStackTrace();
            }
        }


        if (statement != null){
            try {
                statement.close();
            }catch (Exception e){
                e.printStackTrace();
            }
        }


        if (connection != null){
            try {
                connection.close();
            }catch (Exception e){
                e.printStackTrace();
            }
        }
    }


}
