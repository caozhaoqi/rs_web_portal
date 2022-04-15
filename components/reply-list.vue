<template>
  <div class="reply-item">
    <div v-for="item in list" :key="item.id" v-if="list.length">
      <div class="cont-wrap">
        <el-avatar size="medium" v-show="!item.url" :src="user.userpic"></el-avatar>
        <el-avatar size="medium" v-if="item.url" :src="item.avatar"></el-avatar>

        <div class="right-cont">
          <span class="user-name">{{item.userName}}</span>
          <span class="cont">{{item.content}}</span>
          <div class="bottom-wrap">
            <span class="time">{{item.time}}</span>
            <div>
              <el-button type="text" icon="el-icon-chat-dot-round" style="color:#222;" @click="replyHandle(item)">
                {{item.showReply&&curIndex==item.id?'取消回复':'回复'}}
              </el-button>
              <el-button type="text" icon="el-icon-thumb" style="color:#222;width:60px;">{{item.support}}</el-button>
            </div>
          </div>
          <div v-show="item.showReply&&curIndex==item.id">
            <reply-input :id="item.id" v-model="item.reply" @input="input"></reply-input>
          </div>
        </div>
      </div>
      <div class="item-children" v-if="item.list">
        <reply-list :curIndex="curIndex" :list="item.list" @change="change"></reply-list>
      </div>
    </div>
  </div>
</template>

<script>
  import replyInput from './reply-input.vue'
  import utils from "../utils/utils";
  import sysConfig from '../utils/sysConfig'

  export default {
    name: 'ReplyList',
    data() {
      return {
        user: {}
      }
    },
    props: {
      curIndex: {
        type: Number,
        required: true
      },
      list: {
        type: Array,
        required: true
      }
    },
    components: {replyInput},
    mounted() {
      // console.log(this.list)
      this.user = utils.getActiveUser();
      this.user.userpic = sysConfig.imgApi + this.user.userpic;
    },
    methods: {
      replyHandle(obj) {
        this.$emit('change', obj)
        //  回复 评价
      },
      change(obj) {
        this.$emit('change', obj)
      },
      input(obj) {
        this.$emit('input', obj)
      }
    }
  }
</script>

<style scoped>
  .reply-item {

  .cont-wrap {
    display: flex;

  > span {
    margin-right: 10px;
  }

  .right-cont {
    flex: 1;
    display: flex;
    flex-direction: column;

  .bottom-wrap {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  }
  .user-name {
    font-size: 15px;
    color: #222;
  }

  .cont {
    font-size: 13px;
    line-height: 22px;
    color: #222;
  }

  .time {
    font-size: 13px;
    color: #9195a3;
  }

  }
  .item-children {
    padding: 0 0 0 46px;
  }

  }
  .btn-wrap {
    text-align: right;
    margin-top: 12px;
  }
</style>
