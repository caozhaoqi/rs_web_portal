/*
* 与用户相关的请求
* */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'user-service/users' //服务名称
export default {
  /*
  * 用户id 获取
  * */

  getid(id) {
    return request({
      url: `/${api_group}/${api_name}/getuserid?username=` + id,
      method: 'get',
    })
  },
  get_user_address_api(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getuseraddress?userid=' + id,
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
      url: '/' + api_group + '/' + api_name + '/getfixuserbyid?id=' + id.id,
      method: 'get',
      // query:id
    });
  },
//  更新维修人员信息
  update_fix_user_api(id, data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/updatefixuser/' + id.id + '?fix_goods_id=' + data,
      method: 'put',
      // query: data
    })
  },
//  comment/addcomment'
  add_comment(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/comment/addcomment',
      method: 'post',
      params: id
    })
  },
//  http://zdyouxian.com:42000/users/getuseraddress/list/1/10?userId=1
//   根据用户id查询地址信息
  find_user_address(page, size, userId) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getuseraddress/list/' + page + '/' + size + '?userId=' + userId,
      method: 'get'
    });
  },
//  添加地址信息GET /users/getuseraddress
  add_address(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/adduseraddress',
      method: 'post',
      params: data
    })
  },
//  修改地址信息
  edit_address(id, data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/updateuseraddress/' + id,
      method: 'put',
      data: data
    })
  },
//  删除地址信息
  del_useraddress(id) {
    return request({
      url: `/${api_group}/${api_name}/deluseraddress?id=` + id,
      method: 'delete',
    })
  },
//  查询详细地址
  get_address_details(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getuseraddressbyid?id=' + id,
      method: 'get'
    });
  },
}
