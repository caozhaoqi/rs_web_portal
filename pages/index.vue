<template xmlns:v-swiper="http://www.w3.org/1999/xhtml">
  <div>
    <!--图片轮播组件-->
    <div class="layui-fulid swiper swiperBox" v-swiper:swiper="swiperOption" ref="swiperBox" @mouseenter="stopSwiper"
         @mouseleave="startSwiper">
      <div class="swiper-wrapper layui-carousel house-carousel">
        <div class="swiper-slide" v-for="(banner,i) in banners" :key="i">
          <img :src="banner.image">
        </div>
      </div>
      <div class="swiper-pagination" slot="pagination"></div>
      <div class="swiper-button-prev" slot="button-prev"></div>
      <div class="swiper-button-next" slot="button-next"></div>
    </div>

    <div class="layui-container">
      <div class="hot-cate">

        <p class="house-title">回收分类</p>

        <div class="layui-row">
          <div v-for="(banner,i) in category" :key="i">
            <div class="layui-col-xs4 cateFir cate" style="margin-bottom: 30px">

              <a href="javascript:void(0);">
                <img src="~/assets/static/img/164811221250732.png" style="margin-left: 15px">

                <el-link type="danger" style="font-size: 24px; margin-left: 15px">{{banner.name}}</el-link>
                <el-link type="success" style="margin-left: 15px">{{banner.points}}积分</el-link>


              </a>
            </div>
          </div>
        </div>

      </div>
      <div class="hot-sell">
        <p class="house-title">二手物品<a href="">更多物品&gt;</a></p>
        <div class="layui-row">
          <div class="layui-col-xs4 cateFir cate" style="margin-bottom: 30px;text-align: center"
               v-for="(banner,i) in recycle_goods" :key="i">
            <a href="javascript:void(0);">
              <div><img :src="banner.goodsPic.src" width="300px" height="300px" @click="recycle_goods_click(banner.id)">
              </div>
              <el-tag type="success">{{banner.is_postage}}</el-tag>
              <el-tag type="success">{{banner.recycleGoodsCategory.name}}</el-tag>
              <el-tag type="info" style="margin-top: 25px;margin-right: 110px; margin-left: 20px; font-size: 18px">
                {{banner.goods_name}}
              </el-tag>
              <br>
              <el-link class="price" style="margin-top: 20px; color: red;margin-right: 10px;font-size: 22px">
                ￥{{banner.single_price}}
              </el-link>
              <el-link class="old-price" style="margin-top: 20px;margin-right: 190px">{{banner.old_price}}</el-link>
            </a>
          </div>
        </div>

      </div>
      <div class="hot-sell">
        <p class="house-title">爱心捐赠<a @click="donate_click()">我的捐赠 &gt;</a></p>
        <div id="main" style="width: 1224px;height:400px;"></div>
      </div>
      <div class="hot-sell">
        <p class="house-title">物品寄修<a @click="fix_click()">点击寄修 &gt;</a></p>
        <el-steps :active="0" align-center style="margin-top: 30px; margin-bottom: 30px">
          <el-step title="步骤一：注册并登录" description="注册并登录网站"></el-step>
          <el-step title="步骤二：填写需维修物品信息" description="输入需要维修的物品信息并确认"></el-step>
          <el-step title="步骤三：选择维修方式" description="选择维修方式"></el-step>
          <el-step title="步骤四：维修结束、互评" description="确认维修结果，双方互评"></el-step>
        </el-steps>
      </div>
    </div>


    <div class="layui-container" style="margin-bottom: 60px">
      <div class="hot-sell">
        <p class="house-title">优惠活动<a href="">更多活动 &gt;</a></p>
        <div class="layui-row layui-col-space25">
          <a href="javascript:void(0);" class="layui-col-xs3 text" v-for="(banner,i) in activity" :key="i">
            <div><img :src="banner.goodsPic.src" @click="activity_click(banner.id)"></div>
            <p>{{banner.activity_name}}</p>
            <!--            <p  style="word-wrap:break-word;">{{banner.time}}</p>-->
          </a>
        </div>
      </div>
    </div>
  </div>

</template>

<script>
  import homeApi from '@/api/home'
  import sysConfig from '@/utils/sysConfig'
  import utilApi from '@/utils/utils'
  import usersApi from "../api/users";
  import utils from "../utils/utils";
  import * as echarts from "echarts";

  export default {
    data() {
      return {
        login_show: false,
        banners: ['banner.jpg', 'banner_small.jpg'],
        category: [],
        recycle_goods: [],
        activity: [],
        user: {},
        donate: [],
        // 所有配置均为可选（同Swiper配置）
        swiperOption: {
          loop: true,
          speed: 500,
          //notNextTick是一个组件自有属性，如果notNextTick设置为true，组件则不会通过NextTick来实例化swiper，
          //也就意味着你可以在第一时间获取到swiper对象，假如你需要刚加载遍使用获取swiper对象来做什么事，
          //那么这个属性一定要是true
          notNextTick: true,
          slidesPerView: 'auto',
          centeredSlides: true,
          pagination: {
            el: '.swiper-pagination',
            clickable: true
          },
          navigation: {
            nextEl: '.swiper-button-next',
            prevEl: '.swiper-button-prev',
          },
          on: {
            slideChange() {
              // console.log('onSlideChangeEnd', this);
            },
            tap() {
              // console.log('onTap', this);
            }
          },
          autoplay: {
            delay: 3500,
            disableOnInteraction: false,
          },
          autoplayDisableOnInteraction: false,
          // effect:'cube',
          //mousewheel: true, 鼠标滚轮切换图片
          preloadImages: false,
          lazy: true
        },
        username: '',
        myChart: ''
      }

    },
    swiper() {
      //如果你需要得到当前的swiper对象来做一些事情，
      //你可以像下面这样定义一个方法属性来获取当前的swiper对象，
      //同时notNextTick必须为true
      return this.$refs.swiperBox.swiper
    },
    mounted() {
      this.refresh_user()
      //初始化 图报数据
      this.init_danate_goods()
    },
    methods: {
      fix_click() {
        if (this.login_show) {
          this.$router.push({
            name: 'fix',

          })
        } else {
          alert("您未登录。请登录后操作！")
          this.$router.push('/user/login')
        }
      },
      activity_click(id) {

        this.$router.push({
          name: 'activity_detail',
          query: {
            id: id
          }
        })

      },
      donate_click() {

        if (this.login_show) {
          this.$router.push({
            name: 'donate_order',

          })
        } else {
          alert("您未登录。请登录后操作！")
          this.$router.push('/user/login')
        }
      },
      recycle_goods_click(id) {
        // console.log(id)
        if (this.login_show) {
          this.$router.push({
            name: 'recycle_detail',
            query: {
              id: id
            }
          })
        } else {
          alert("您未登录。请登录后操作！")
          this.$router.push("/user/login");
        }
      }
      ,
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          this.login_show = true;

          this.user = activeUser;
          this.username = this.user.username;
          this.get_user_id();
          // this.$router.push('/');
        } else {
          // this.$router.push('/user/login');
          // this.login = false;
          console.log("您尚未登录！")
        }


      },
      get_user_id() {
        usersApi.getid(this.username).then(res => {
          if (res.success) {
            utilApi.setCookie("id", res.rsUser.id);
          }
        })
      },
      stopSwiper() {
        this.swiper.autoplay.stop()
      },
      startSwiper() {
        this.swiper.autoplay.start()
      },
      init_banner() {
        homeApi.get_banner().then(res => {

          if (res.success) {
            this.banners = res.queryResult.list;
          } else {
            alert("internet error!")
          }
          // console.log(res)
        })
      },
      init_category() {
        homeApi.get_recycle_goods_category().then(res => {

          if (res.success) {
            this.category = res.queryResult.list;
          } else {
            alert("internet error!")
          }
        })
      },
      init_recycle_goods() {
        homeApi.get_recycle_goods().then(res => {

          if (res.success) {

            this.recycle_goods = res.queryResult.list;
            for (let i = 0; i < this.recycle_goods.length; i++) {
              this.recycle_goods[i].goodsPic.src = sysConfig.imgApi + this.recycle_goods[i].goodsPic.src
            }
          } else {
            alert("internet error!")
          }
        })
      },
      init_danate_goods() {
        homeApi.get_donate(1, 1000, '').then(res => {

          if (res.success) {
            this.donate = res.queryResult.list;
            var myChart = echarts.init(document.getElementById('main'));
            var option = {
              title: {
                text: '捐赠物品概览'
              },
              tooltip: {},
              legend: {
                data: ['销量']
              },
              xAxis: {
                data: []
              },
              yAxis: {},
              series: [{
                name: '数目',
                type: 'bar',
                data: []
              }]
            }
            for (let i = 0; i < this.donate.length; i++) {
              option.xAxis.data[i] = this.donate[i].name;
              option.series[0].data[i] = this.donate[i].count;
            }
            myChart.setOption(option);
          } else {
            alert("internet error!")
          }
        })
      },
      init_activity() {
        homeApi.get_activity().then(res => {

          if (res.success) {
            this.activity = res.queryResult.list;
            for (let i = 0; i < this.activity.length; i++) {
              this.activity[i].goodsPic.src = sysConfig.imgApi + this.activity[i].goodsPic.src
            }
          } else {
            alert("internet error!")
          }
        })
      },


    },
    created() {
      //查询轮播图
      this.init_banner();
      //  c查询分类信息
      this.init_category();
      //  查询回收物品信息
      this.init_recycle_goods();
      //  捐赠物品
      // this.init_danate_goods();
      //  查询优惠活动信息
      this.init_activity();

    }
  }

</script>
<style>
  .old-price {
    text-decoration: line-through
  }
</style>
