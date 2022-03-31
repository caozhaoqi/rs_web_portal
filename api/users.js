/*
* 与用户相关的请求
* */
import request from '@/utils/request'
const api_group = 'api' //网关前缀
const api_name = 'users' //服务名称
export default{
  /*
  * 用户id 获取
  * */

  getid(id){
    return request({
      url: `/${api_group}/${api_name}/getuserid?username=`+id,
      method: 'get',
    })
  },

}
