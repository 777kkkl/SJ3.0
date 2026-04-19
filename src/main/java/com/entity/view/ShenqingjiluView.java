package com.entity.view;

import com.entity.ShenqingjiluEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 申请记录
 */
@TableName("shenqingjilu")
public class ShenqingjiluView  extends ShenqingjiluEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ShenqingjiluView(){
	}
 
 	public ShenqingjiluView(ShenqingjiluEntity shenqingjiluEntity){
 	try {
			BeanUtils.copyProperties(this, shenqingjiluEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}


}
