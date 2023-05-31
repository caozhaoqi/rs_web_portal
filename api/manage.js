/**
 * 具体发起请求的方法案例demo
 * 请求样例：4种请求方式
 */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'manage-service/manage'  //具体服务名称
export default {

  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoodscategory/list/{page}/{size}
   * banner 查询
   */
  get_recycle_goods_details(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoods?id=' + id,
      method: 'get'
    });
  },
  get_activity_details(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/activity/getactivitybyid?id=' + id,
      method: 'get'
    });
  },
//  getrecyclegoodscategory
  get_recycle_goods_category(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoodscategory/list/1/10',
      method: 'get'
    });
  },
//  addrecyclegoods

  add_recycle_goods(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/addrecyclegoods',
      method: 'post',
      params: data
    });
  },
//manage/goodspic/add
  add_recycle_pic(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/goodspic/add',
      method: 'post',
      params: data
    });
  },
//  addfixgoods
  add_fix_goods(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/addfixgoods',
      method: 'post',
      params: data
    });
  },
//  donate/adddonate
  add_manage_api(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/donate/adddonate',
      method: 'post',
      params: data
    });
  },
//  manage/dict/getdictbycode 数据字典查询接口
  get_dict_code(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/dict/getdictbycode/' + id,
      method: 'get'
    });
  },

  //获取验证码

  get_verify_code() {
    return request({
      url: '/' + api_group + '/' + api_name + '/captcha',
      method: 'get'
    });
  },
  //验证验证码是否正确

  validata_code(verCode, verKey) {
    return request({
      url: '/' + api_group + '/' + api_name + '/verification?verCode=' + verCode + '&verKey=' + verKey,
      method: 'post'
    });
  },

//  获取物品评论信息GET /manage/getgoodscomment/list/{page}/{size}
  get_goods_comment(page, size, goods_id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getgoodscomment/list/' + page + '/' + size + '?goods_id=' + goods_id,
      method: 'get'
    });
  },
//  p评论

  add_goods_comment(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/addgoodscomment',
      method: 'post',
      params: data
    });
  }
}
