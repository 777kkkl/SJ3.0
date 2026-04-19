package com.entity.view;

import com.entity.ChurujiluEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 出入记录
 */
@TableName("churujilu")
public class ChurujiluView  extends ChurujiluEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ChurujiluView(){
	}
 
 	public ChurujiluView(ChurujiluEntity churujiluEntity){
 	try {
			BeanUtils.copyProperties(this, churujiluEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}


}
