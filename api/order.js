/*
* 与用户相关的请求
* */
import request from '@/utils/request'
const api_group = 'api' //网关前缀
const api_name = 'shopCart' //服务名称
export default{
  /*
  *购物车信息查询
  * */
  findshopcartlist(page,size,userid) {
    return request({
      url: `/${api_group}/${api_name}/getshopCart/list/${page}/${size}`,
      method: 'post',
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
}
