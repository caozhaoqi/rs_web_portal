<template>
  <div class="input-wrap">
    <div class="input">
      <el-avatar size="medium" :src="user.userpic"></el-avatar>
      <el-input :id="'textarea'+id" type="textarea" :rows="4" resize="none" placeholder="请输入内容" v-model.trim="textarea" maxlength="150" show-word-limit></el-input>
    </div>
    <div class="btn-wrap" v-if="textarea">
      <emoji-select :id="id" v-model="textarea" ></emoji-select>
      <el-button type="primary" size="small" round :disabled="!textarea.length" @click="isclick">&nbsp;&nbsp;发表&nbsp;&nbsp;</el-button>
    </div>
  </div>
</template>

<script>
  import emojiSelect from './emoji-select.vue'
  import utils from "../utils/utils";
  import sysConfig from "../utils/sysConfig";
    export default {
      data(){
        return{
        user:{

        },
          is_click: false
        }
      },
        props: ['id','value'],
        components: {emojiSelect},
        computed: {
          textarea: {
            get(){
              return this.value
            },
            set(newVal){
              this.$emit('input',newVal)
            }
          }
        },
      mounted() {
        this.user = utils.getActiveUser();
        this.user.userpic = sysConfig.imgApi + this.user.userpic;
      },
      methods:{
        isclick(){
          this.is_click = true;
          this.$emit('isclick',this.is_click)
        }
      }
      }

</script>

<style scoped>

</style>
