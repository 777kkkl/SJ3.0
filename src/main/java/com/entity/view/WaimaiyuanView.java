package com.entity.view;

import com.entity.WaimaiyuanEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 外卖员
 */
@TableName("waimaiyuan")
public class WaimaiyuanView  extends WaimaiyuanEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WaimaiyuanView(){
	}
 
 	public WaimaiyuanView(WaimaiyuanEntity waimaiyuanEntity){
 	try {
			BeanUtils.copyProperties(this, waimaiyuanEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}
 		
	}


}
