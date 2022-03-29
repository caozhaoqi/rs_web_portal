<template>

  <div class="layui-fulid" id="house-login">
    <div v-if="singleProduct">
    <div class="tags-bar">
      <a href="/home.html" target="_blank" class="tag">首页</a>
      <x-icon name="next" class="icon"></x-icon>
      <a href="/home.html#/category?tab=all" target="_blank" class="tag">全部</a>
      <x-icon name="next" class="icon"></x-icon>
      <a href="/home.html#/category?tab=male" target="_blank" class="tag" v-if="singleProduct.category==='male'">男士</a>
      <a href="/home.html#/category?tab=female" target="_blank" class="tag" v-if="singleProduct.category==='female'">女士</a>
      <x-icon name="next" class="icon"></x-icon>
      <a href="javascript:0;" class="tag">{{singleProduct.name}}</a>
    </div>
    <div class="content">
      <div class="imgs">
        <div class="show-img" ref="showImg">
          <img :src="singleProduct.main_image" v-if="currentImg==='main'">
          <img :src="singleProduct.sub_image" v-if="currentImg==='sub'">
        </div>
        <div class="focus-img">
          <div class="cover" @mouseenter="currentImg='main'" :class="{active:currentImg==='main'}">
            <img :src="singleProduct.main_image">
          </div>
          <div class="feature" @mouseenter="currentImg='sub'" :class="{active:currentImg==='sub'}">
            <img :src="singleProduct.sub_image">
          </div>
        </div>
      </div>
      <div class="goods-wrapper">
        <div class="goods-info">
          <div class="title">
            <h2 class="main-title">{{singleProduct.title}}</h2>
            <h4 class="sub-title">品牌授权 正品保障 急速物流</h4>
          </div>
          <div class="goods-price">
            <div v-if="singleProduct.discount<singleProduct.price">
              <div class="origin-price">
                <span class="label w3">参考价</span><span>￥{{singleProduct.price}}.00</span>
              </div>
              <div class="price">
                <span class="label w3">优惠价</span><span>￥</span><span class="number">{{singleProduct.discount}}</span><span>.00</span>
              </div>
            </div>
            <div v-else>
              <div class="price">
                <span class="label w2">价格</span><span>￥</span><span class="number">{{singleProduct.price}}</span><span>.00</span>
              </div>
            </div>
            <div class="ems">
              <span class="label w2">快递</span><span>EMS</span><span class="number"> 0.00 </span><span style="margin-left:2px;font-weight:400;">免运费</span>
            </div>
          </div>
          <div class="count">
            <div class="label w2">数量</div>
            <span class="minus" @click="onChangeCount(-1)" :class="{disabled:count===1}">-</span>
            <input type="text" v-model.number="count" @blur="countBlur">
            <span class="plus" @click="onChangeCount(1)">+</span>
            <span class="remain">库存充足</span>
          </div>
          <div class="service">
            <div class="label w2">服务</div>
            <x-icon name="return" class="icon"></x-icon>
            <span>七天无理由退货</span>
          </div>
        </div>
        <div class="actions">
          <div class="pay" role="button" @click="onBuy">
            立即购买
          </div>
          <div class="add-to-cart" role="button" @click="onAddToCart">
            <x-icon name="cart" class="icon"></x-icon>
            加入购物车
          </div>
        </div>
      </div>
    </div>
    <div class="detail-container">
      <ul class="navbar" :class="{active:currentTab==='detail'}">
        <li :class="{active:currentTab==='detail'}" @click="currentTab='detail'">
          商品详情
        </li>
        <li :class="{active:currentTab==='evaluation'}" @click="currentTab='evaluation'">
          累计评价
          <span class="number" v-if="evaluation&&evaluation.length">{{evaluation.length}}</span>
        </li>
      </ul>
      <div class="content-area">
        <div class="detail" v-show="currentTab==='detail'">
          <p class="detail-item" v-for="(item,index) in singleProduct.detail" :key="index">
            {{item}}
          </p>
        </div>
        <div class="evaluation" v-show="currentTab==='evaluation'">
          <div class="add-evaluation" v-if="order&&order.status==='toEvaluate'">
            <h2>其他买家，需要你的建议哦！</h2>
            <div class="textarea-wrapper">
              <textarea v-model.trim="content"></textarea>
              <span class="tips">
                                        <span :class="{warning:content.length>=300}">{{content.length}}</span> / 300
                                    </span>
            </div>
            <div class="action">
              <div class="btn" role="button" @click="onSubmit">提交评价</div>
            </div>
          </div>
          <ul class="content">
            <div v-if="evaluation.length">
              <div v-for="(item,index) in evaluation" :key="index" class="comment">
                <div class="user">
                  <div class="avatar">
                    <x-icon name="avatar" class="icon"></x-icon>
                  </div>
                  <span class="username">{{item.nickyname||item.username}}</span>
                  <span class="time">{{formatDate(item.createdAt)}}</span>
                </div>
                <p class="evaluation-content">
                  {{item.content}}
                </p>
              </div>
            </div>
            <div>
              <li style="text-align:center;">
                <span style="font-size:12px;cursor:default;color:rgba(0,0,0,.45);">该商品还没有评论</span>
              </li>
            </div>
          </ul>
        </div>
      </div>
    </div>
  </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import { setUser } from '@/utils/auth'
  export default {
    data(){
      return {
        pojo: {
          "loginType":"PC",
          "deviceInfor":"LENOVO-PC"
        },
        evaluation:{

        },
        singleProduct:{

        }
      }
    },
    methods: {
      login(){
        userApi.login( this.pojo ).then(res => {
          if(res.data.flag){
            this.$message({
              message: '登录成功',
              type: 'success'
            })
            //保存用户信息
            setUser(res.data.data.token, res.data.data.name, res.data.data.avatar)
            this.pojo={}
          }else{
            this.$message({
              message: res.data.msg,
              type: 'error'
            })
          }
        })
      }
    }
  }
</script>
<style>

<!--  {
"utype": "1",
"username": "111",
"userpic": "group1/M00/00/02/rB8AQ2IwD6OAWsCVAAB9o0rcgz8828.jpg",
"userid": "",
"authorities": [
"recycle_category_goods",
"data_manage",
"donate_goods",
"deliver_user",
"user_address",
"fix_user",
"user_grade",
"activity_manage",
"1",
"user_points",
"banner_manage",
"system",
"recycle_goods",
"order_manage",
"points_manage",
"user_manage",
"user_comment"
],
"menus": "",
"uid": "e3fa945e-af6e-411b-8041-5e0ec8fa5de7",
"jwt": "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VycGljIjoiZ3JvdXAxL00wMC8wMC8wMi9yQjhBUTJJd0Q2T0FXc0NWQUFCOW8wcmNnejg4MjguanBnIiwidXNlcl9uYW1lIjoiMTExIiwic2NvcGUiOlsiYXBwIl0sIm5hbWUiOiLotoXnrqEiLCJ1dHlwZSI6IjEiLCJpZCI6IjEiLCJleHAiOjE2NDg1OTAwMTgsImF1dGhvcml0aWVzIjpbInJlY3ljbGVfY2F0ZWdvcnlfZ29vZHMiLCJkYXRhX21hbmFnZSIsImRvbmF0ZV9nb29kcyIsImRlbGl2ZXJfdXNlciIsInVzZXJfYWRkcmVzcyIsImZpeF91c2VyIiwidXNlcl9ncmFkZSIsImFjdGl2aXR5X21hbmFnZSIsIjEiLCJ1c2VyX3BvaW50cyIsImJhbm5lcl9tYW5hZ2UiLCJzeXN0ZW0iLCJyZWN5Y2xlX2dvb2RzIiwib3JkZXJfbWFuYWdlIiwicG9pbnRzX21hbmFnZSIsInVzZXJfbWFuYWdlIiwidXNlcl9jb21tZW50Il0sImp0aSI6ImUzZmE5NDVlLWFmNmUtNDExYi04MDQxLTVlMGVjOGZhNWRlNyIsImNsaWVudF9pZCI6IlJzV2ViQXBwIn0.EhNGrCzBtH0vNO0EkyuPFBN1dbtvYRNK3--lYt_g_LJX0VBvhmnhYVMoPf-s-6_ishPsQEdTJjnCEjrMStXGULF6rxMF42g6c5dnUglzK-8NsRr3iQ0lI21kFPElCirxOCaSFGnf72FFHlsFo_B50vOYjJ5sdduOGtrMPvvrBlDX2x6KDKbGjV9sY39o0oLRkMv6GCxaBekGjA3o2TMOs2LhN5ePLPlDqohxHIqjvMpFhOp7GFo5mTNO0bfjmEbiMNDhC_qaHLbA2gBt8N2ZPhwjABwhylbkJXRgNUQ5q_QsPUs30QEZAOvtzSQ31JXzbgY8sFkODMSeK3pTk58-sw"
}-->
</style>
