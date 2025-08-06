package com.wei.steam_copy.controller;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;

@WebServlet("/video-stream")
public class VedioController extends HttpServlet {
    private final int BUFFER_SIZE = 1024 * 16;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String path = "F:/idea_things/Steam_copy/src/main/webapp/assets/intro.mp4";
        File file = new File(path);

        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        long fileLength = file.length();
        long start = 0, end = fileLength - 1;

        // 支持 Range 请求（关键音频完整性）
        String rangeHeader = request.getHeader("Range");
        if (rangeHeader != null && rangeHeader.startsWith("bytes=")) {
            String range = rangeHeader.substring(6);
            String[] ranges = range.split("-");
            start = Long.parseLong(ranges[0]);
            if (ranges.length > 1) {
                end = Long.parseLong(ranges[1]);
            }

            response.setStatus(HttpServletResponse.SC_PARTIAL_CONTENT);
            response.setHeader("Content-Range", "bytes " + start + "-" + end + "/" + fileLength);
        }

        // 设置响应头（确保支持音频）
        response.setContentType("video/mp4");
        response.setHeader("Content-Type", "video/mp4");
        response.setHeader("Accept-Ranges", "bytes");
        response.setHeader("Content-Length", String.valueOf(end - start + 1));
        response.setHeader("Content-Disposition", "inline");

        // 流式传输文件
        try (RandomAccessFile raf = new RandomAccessFile(file, "r");
             OutputStream out = response.getOutputStream()) {

            raf.seek(start);
            long remaining = end - start + 1;
            byte[] buffer = new byte[BUFFER_SIZE];

            while (remaining > 0) {
                int bytesRead = raf.read(buffer, 0, (int) Math.min(BUFFER_SIZE, remaining));
                if (bytesRead < 0) break;

                out.write(buffer, 0, bytesRead);
                remaining -= bytesRead;
            }
        } catch (EOFException e) {
            // 客户端断开连接是正常的
        }
    }
}
