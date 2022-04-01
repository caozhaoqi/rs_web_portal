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
  get_user_address_api(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getuseraddress?userid='+id,
      method: 'get'
    });
  },
  get_deliver_user_api() {
    return request({
      url: '/' + api_group + '/' + api_name + '/getdeliveruser/list/1/10',
      method: 'get'
    });
  },
//let getfixuser = '/api/users/getfixuser/list/1/10'
  get_fix_user_api() {
    return request({
      url: '/' + api_group + '/' + api_name + '/getfixuser/list/1/10',
      method: 'get'
    });
  },
//  getFixUserById
  get_fix_user_by_id_api(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getfixuserbyid?id='+id.id,
      method: 'get',
      // query:id
    });
  },
//  更新维修人员信息
  update_fix_user_api(id,data){
    return request({
      url: '/' + api_group + '/' + api_name + '/updatefixuser/'+id.id+'?fix_goods_id='+data,
      method: 'put',
      // query: data
    })
  },
//  comment/addcomment'
  add_comment(id){
    return request({
      url: '/' + api_group + '/' + api_name + '/comment/addcomment',
      method: 'post',
      params: id
    })
  }
}
