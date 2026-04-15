package com.controller;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.io.FileUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.util.ResourceUtils;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.ConfigEntity;
import com.entity.EIException;
import com.service.ConfigService;
import com.utils.R;

/**
 * 上传文件映射表
 */
@RestController
@RequestMapping("file")
@SuppressWarnings({"unchecked","rawtypes"})
public class FileController{
	@Autowired
    private ConfigService configService;
	/**
	 * 上传文件
	 */
	@RequestMapping("/upload")
	public R upload(@RequestParam("file") MultipartFile file, String type, HttpServletRequest request) throws Exception {
		try {
			System.out.println("=== 文件上传开始 ===");
			System.out.println("文件名: " + file.getOriginalFilename());
			System.out.println("文件大小: " + file.getSize() + " bytes");
			
			if (file.isEmpty()) {
				throw new EIException("上传文件不能为空");
			}
			String fileExt = file.getOriginalFilename().substring(file.getOriginalFilename().lastIndexOf(".")+1);
			System.out.println("文件扩展名: " + fileExt);

			// 获取项目根目录 - 使用更可靠的方式
			String rootPath = new File("").getAbsolutePath();
			System.out.println("当前工作目录: " + rootPath);
			
			if (rootPath.contains("SpringBoot-Project")) {
				rootPath = new File(rootPath).getParent();
				System.out.println("调整后的目录: " + rootPath);
			}
			File uploadDir = new File(rootPath, "upload");
			System.out.println("上传目录: " + uploadDir.getAbsolutePath());
			
			if(!uploadDir.exists()) {
				boolean created = uploadDir.mkdirs();
				System.out.println("创建目录: " + created);
			}

			String fileName = new Date().getTime()+"."+fileExt;
			File dest = new File(uploadDir, fileName);
			System.out.println("目标文件: " + dest.getAbsolutePath());
			
			file.transferTo(dest);
			System.out.println("文件保存成功: " + dest.exists());

			if(StringUtils.isNotBlank(type) && type.equals("1")) {
				ConfigEntity configEntity = configService.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "faceFile"));
				if(configEntity==null) {
					configEntity = new ConfigEntity();
					configEntity.setName("faceFile");
					configEntity.setValue(fileName);
				} else {
					configEntity.setValue(fileName);
				}
				configService.insertOrUpdate(configEntity);
			}
			System.out.println("=== 文件上传成功 ===");
			return R.ok().put("file", fileName);
		} catch (Exception e) {
			System.out.println("=== 文件上传失败 ===");
			e.printStackTrace();
			throw e;
		}
	}
	
	/**
	 * 下载文件
	 */
	@IgnoreAuth
	@RequestMapping("/download")
	public ResponseEntity<byte[]> download(@RequestParam String fileName) {
		try {
			String rootPath = new File("").getAbsolutePath();
			if (rootPath.contains("SpringBoot-Project")) {
				rootPath = new File(rootPath).getParent();
			}
			File uploadDir = new File(rootPath, "upload");
			if(!uploadDir.exists()) {
				uploadDir.mkdirs();
			}
			File file = new File(uploadDir, fileName);
			if(file.exists()){
				HttpHeaders headers = new HttpHeaders();
			    headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
			    headers.setContentDispositionFormData("attachment", fileName);
			    return new ResponseEntity<byte[]>(FileUtils.readFileToByteArray(file),headers, HttpStatus.CREATED);
			}
		} catch (IOException e) {
			e.printStackTrace();
		}
		return new ResponseEntity<byte[]>(HttpStatus.INTERNAL_SERVER_ERROR);
	}

}
