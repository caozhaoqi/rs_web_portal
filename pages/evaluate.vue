<template>
  <div class="layui-fulid"
       id="house-login"
       style="height: 500px; margin-top: -60px">
    <div class="layui-form" style="width: 600px; height: 420px">

    <div class="reply-wrap">
      <h3>相关评论</h3>
      <h6 style="margin_bottom: 20px; margin-top: 20px">发表评论</h6>
      <reply-input :id="''" v-model="textarea"></reply-input>
      <h6>评论列表（{{count}}条）</h6>
      <reply-list :curIndex="curIndex" :list="list" @change="change"></reply-list>
    </div>
    </div>
  </div>
</template>
<script>
  import ReplyList from '../components/reply-list'
  import ReplyInput from '../components/reply-input'
  import manage from '../api/manage'

  export default {
    data() {
      return {
        curIndex: 0,
        textarea: '',
        replyList: [],
        count: 0,
        goods_id: '',
        user_id: '',
        page: 1,
        size: 10,
        list: [],
        detailObj: {}
      }
    },
    components: {
      ReplyList,
      ReplyInput
    },
    created() {
      // this.replyList = this.deepSetList(this.list)
      //根据商品id查询当前评论信息
      this.goods_id = this.$route.params.goods_id;
      manage.get_goods_comment(this.page, this.size, this.goods_id).then(res => {
        if (res.success) {
          if (res.queryResult.list !== [] || this.goods_id !== undefined) {
            this.list = res.queryResult.list;
            for (let i = 0; i < this.list.length; i++) {
              this.list[i].time = this.transformTimestamp(res.queryResult.list[i].date);
              this.list[i].userName = res.queryResult.list[i].name
              this.list[i].support = res.queryResult.list[i].like_num
              this.list[i].list = [];
            }
            this.count = res.queryResult.total;
          }else {
            this.list = [];
            this.$message.info("暂无评论!")
          }
          console.log(this.list)
        } else {
          this.$message.error("网络错误，请返回首页刷新重试！")
        }
      })
      // this.replyList = this.list
      // console.log(this.replyList)

    },
    methods: {
      transformTimestamp(timestamp) {

        let a = new Date(timestamp).getTime();

        const date = new Date(a);

        const Y = date.getFullYear() + '-';

        const M = (date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) : date.getMonth() + 1) + '-';

        const D = (date.getDate() < 10 ? '0' + date.getDate() : date.getDate()) + '  ';

        const h = (date.getHours() < 10 ? '0' + date.getHours() : date.getHours()) + ':';

        const m = (date.getMinutes() < 10 ? '0' + date.getMinutes() : date.getMinutes()) + ':';

        const s = (date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds());

        // const s = date.getSeconds(); // 秒

        const dateString = Y + M + D + h + m + s;

        // console.log('dateString', dateString); // > dateString 2021-07-06 14:23

        return dateString;
      },
      change(obj) {
        this.curIndex = obj.id
        this.changeValById(this.replyList, obj.id)
      },
      // 重置
      changeValById(arr, id) {
        if (!Array.isArray(arr)) {
          return
        }
        arr.forEach(item => {
          this.$set(item, 'reply', '')
          if (item.id == id) {
            this.$set(item, 'showReply', !item.showReply)
          } else {
            this.$set(item, 'showReply', false)
            this.changeValById(item.list, id)
          }
        })
      },
      // 遍历添加唯一标识
      deepSetList(arr, level = 1, parentLevel = '') {
        if (!Array.isArray(arr)) {
          return
        }
        return arr.map((item, i) => {
          let levelKey = level == 1 ? (i + 1) : parentLevel + '-' + (i + 1)
          return {
            ...item,
            showReply: false,
            reply: '',
            level: levelKey,
            list: this.deepSetList(item.list, level + 1, levelKey)
          }
        })
      }
    }
  }
</script>
<style>
  .reply-wrap {
    position: relative;
    padding-top: 40px;
    margin-top: 40px;

  &
  ::before {
    content: '';
    width: 100%;
    border-top: 1px solid #eee;
    position: absolute;
    left: 0;
    top: 0;
  }

  h6 {
    font-family: 'PingFangSC-Semibold';
    font-size: 18px;
    margin: 0px 0 20px;
  }

  }

</style>
