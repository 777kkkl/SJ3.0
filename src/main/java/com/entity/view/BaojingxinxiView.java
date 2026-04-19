package com.entity.view;

import com.entity.BaojingxinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 报警信息
 */
@TableName("baojingxinxi")
public class BaojingxinxiView  extends BaojingxinxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public BaojingxinxiView(){
	}
 
 	public BaojingxinxiView(BaojingxinxiEntity baojingxinxiEntity){
 	try {
			BeanUtils.copyProperties(this, baojingxinxiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}


}
