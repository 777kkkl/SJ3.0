package com.entity.view;

import com.entity.ShipinjiankongEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 视频监控
 */
@TableName("shipinjiankong")
public class ShipinjiankongView  extends ShipinjiankongEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ShipinjiankongView(){
	}
 
 	public ShipinjiankongView(ShipinjiankongEntity shipinjiankongEntity){
 	try {
			BeanUtils.copyProperties(this, shipinjiankongEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}


}
