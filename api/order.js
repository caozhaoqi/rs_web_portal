/*
* 与用户相关的请求
* */
import request from '@/utils/request'
const api_group = 'api' //网关前缀
const api_name = 'order' //服务名称
export default{
  /*
  *购物车信息查询
  * */
  findshopcartlist(page,size,userid) {
    return request({
      url: `/${api_group}/${api_name}/getshopCart/list/${page}/${size}`,
      method: 'get',
      query:userid
      })
  },
  delshopcart(id) {
    return request({
      url: `/${api_group}/${api_name}/delshopCart`,
      method: 'post',
      params:id
    })
  },
//  加入购物车
  addShopCart(id) {
    return request({
      url: `/${api_group}/${api_name}/addshopCart`,
      method:'post',
      data:id
    })
  },
//  添加物流信息
  addExpress(id) {
    return request({
      url: `/${api_group}/${api_name}/adddexpress`,
      method:'post',
      params:id
    })
  },
  //  添加物流信息
  addOrder(id) {
    return request({
      url: `/${api_group}/${api_name}/addorder`,
      method:'post',
      params:id
    })
  },
//  gengxin顶单信息
  update_order_api(id,data) {
    return request({
      url: `/${api_group}/${api_name}/updateorder/`+id,
      method:'put',
      params:data
    })
  },
//  查询订单信息
  findorderlist(page,size,userid) {
    return request({
      url: `/${api_group}/${api_name}/getorderandgoods/list/${page}/${size}`,
      method: 'get',
      query:userid
    })
  },
}
