<template>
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

          <div class="layui-row" style="margin-bottom: 30px">
            <div v-for="(banner,i) in category" :key="i" style="margin-bottom: 30px">
            <div class="layui-col-xs4 cateFir cate" style="margin-bottom: 30px">

              <a href="javascript:void(0);">
                <img src="~/assets/static/img/164811221250732.png" style="margin-left: 25px">

                <el-link type="danger" style="font-size: 24px;margin-left: 15px">{{banner.name}}</el-link>
                <el-link type="success" style="margin-left: 15px">{{banner.points}}积分</el-link>


              </a>
            </div>
          </div>
        </div>

      </div>
      <div class="hot-sell">
        <p class="house-title">二手物品<a href="">更多物品 &gt;</a></p>
        <div class="layui-row " v-for="(banner,i) in recycle_goods" :key="i">
          <div class="layui-col-xs4 cateFir cate" style="margin-bottom: 30px">
          <a href="javascript:void(0);">
            <div><img :src="banner.goodsPic.src" width="300px" height="300px"></div>
            <p>{{banner.name}}</p>
            <p class="price">现价仅需：￥：{{banner.single_price}}</p>
            <p class="old-price">原价：￥：{{banner.old_price}}</p>
          </a>
          </div>
        </div>
      </div>
      <div class="hot-sell">
        <p class="house-title">捐赠推荐<a href="">更多捐赠 &gt;</a></p>
        <div class="layui-row layui-col-space20">
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img8.jpg"></div>
            <p>蒂芙尼蓝化妆刷</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img9.jpg"></div>
            <p>玻璃洗漱三件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img10.jpg"></div>
            <p>清洁力强劲浴球</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img11.jpg"></div>
            <p>瘦脸仪</p>
            <p class="price">￥200</p>
          </a>
        </div>
      </div>
    </div>

    <div class="layui-fulid" id="goodsAll"></div>

    <div class="layui-container">
      <div class="hot-sell">
        <p class="house-title">维修物品<a href="">更多物品 &gt;</a></p>
        <div class="layui-row layui-col-space20">
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img12.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img13.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img14.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img15.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img12.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img13.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img14.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img15.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img12.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img13.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img14.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img15.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img12.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img13.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img14.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
          <a href="javascript:void(0);" class="layui-col-xs3 text">
            <div><img src="~/assets/static/img/home_img15.jpg"></div>
            <p>森系小清新四件套</p>
            <p class="price">￥200</p>
          </a>
        </div>
      </div>
    </div>

    <div class="layui-fulid" id="champ">
      <div class="layui-row">
        <a href="javascript:void(0);" class="layui-col-xs3">
          <img src="~/assets/static/img/home_img16.jpg">
        </a>
        <a href="javascript:void(0);" class="layui-col-xs6">
          <img src="~/assets/static/img/home_img17.jpg">
        </a>
        <a href="javascript:void(0);" class="layui-col-xs3">
          <img src="~/assets/static/img/home_img20.jpg">
        </a>
        <a href="javascript:void(0);" class="layui-col-xs3">
          <img src="~/assets/static/img/home_img18.jpg">
        </a>
        <a href="javascript:void(0);" class="layui-col-xs3">
          <img src="~/assets/static/img/home_img19.jpg">
        </a>
        <a href="javascript:void(0);" class="layui-col-xs3">
          <img src="~/assets/static/img/home_img21.jpg">
        </a>
      </div>
    </div>
  </div>

</template>

<script>
  import homeApi from '@/api/home'
  import sysConfig  from '@/utils/sysConfig'
  export default {
    data() {
      return {
        banners: ['banner.jpg', 'banner_small.jpg'],
        category: [],
        recycle_goods:[],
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
        }
      }
    },
    swiper() {
      //如果你需要得到当前的swiper对象来做一些事情，
      //你可以像下面这样定义一个方法属性来获取当前的swiper对象，
      //同时notNextTick必须为true
      return this.$refs.swiperBox.swiper
    },
    methods: {
      stopSwiper() {
        this.swiper.autoplay.stop()
      },
      startSwiper() {
        this.swiper.autoplay.start()
      },
      init_banner() {
        homeApi.get_banner().then(res => {
          res = res.data;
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
          res = res.data;
          if (res.success) {
            this.category = res.queryResult.list;
          } else {
            alert("internet error!")
          }
        })
      },
      init_recycle_goods(){
        homeApi.get_recycle_goods().then(res => {
          res = res.data;
          if (res.success) {

            this.recycle_goods = res.queryResult.list;
            for(let i = 0; i < this.recycle_goods.length; i++){
              this.recycle_goods[i].goodsPic.src = sysConfig.imgApi + this.recycle_goods[i].goodsPic.src
            }
          } else {
            alert("internet error!")
          }
        })
      }
    },
    created() {
      //查询轮播图
      this.init_banner();
      //  c查询分类信息
      this.init_category();
    //  查询回收物品信息
      this.init_recycle_goods();
    }
  }

</script>
<style>
  .old-price{
    text-decoration:line-through
  }
</style>
