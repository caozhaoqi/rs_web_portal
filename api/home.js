/**
 * 具体发起请求的方法案例demo
 * 请求样例：4种请求方式
 */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'manage-service/manage'  //具体服务名称
export default {


  /**
   * get 请求方式，通常用作查询https://www.zdyouxian.com/api/manage/getbanner/list/1/10?
   * banner 查询
   */
  get_banner() {
    return request({
      url: '/' + api_group + '/' + api_name + '/getbanner/list/1/10',
      method: 'get'
    });
  },
  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoodscategory/list/{page}/{size}
   * banner 查询
   */
  get_recycle_goods_category() {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoodscategory/list/1/10',
      method: 'get'
    });
  },
  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoods/list/{page}/{size}
   * banner 查询
   */
  get_recycle_goods() {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoodsbyapp/list/1/12',
      method: 'get'
    });
  },
  //e/GET /manage/getrecyclegoods/list/{page}/{size}
  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoods/list/{page}/{size}
   * banner 查询
   */
  get_donate(page, size, user_id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/donate/getdonate/list/' + page + '/' + size + '?user_id=' + user_id,
      method: 'get'
    });
  },
  //http://www.zdyouxian.com/api/manage/donate/getdonate/list/1/10?
  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoods/list/{page}/{size}
   * banner 查询
   */
  get_activity() {
    return request({
      url: '/' + api_group + '/' + api_name + '/activity/getactivitybyapp/list/1/10',
      method: 'get'
    });
  },
  // GET /manage/activity/getactivitybyapp/list/{page}/{size}
  post_method2(page, size, searchMap) {
    return request({
      url: `/${api_group}/${api_name}/search/${page}/${size}`,//ES6写法
      method: 'post',
      data: searchMap
    });
  },

  /**
   * put 请求方式，通常用作修改
   */
  put_method(id, pojo) {
    if (id == null || id == '') {
      return this.save(pojo)
    }
    return request({
      url: `/${api_group}/${api_name}/${id}`,
      method: 'put',
      data: pojo
    })
  },

  /**
   * delete 请求方式，通常用作删除
   */
  delete_method(id) {
    return request({
      url: `/${api_group}/${api_name}/${id}`,
      method: 'delete'
    })
  }
}
