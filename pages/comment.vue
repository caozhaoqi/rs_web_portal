<template>

  <div class="layui-fulid" id="house-login"
       style="height: 500px">
    <div class="layui-form" style="width: 600px; height: 1200px">
      <p>感谢使用，请您对服务做出评价！ </p>

      <el-form ref="form" :model="form" label-width="160px">
        <el-form-item label="请评价：">
          <el-rate
            v-model="form.rating"
            show-text>
          </el-rate>
<!--          </el-select>-->
        </el-form-item>
<!--        <el-form-item label="您是否满意？">-->
<!--          <el-rate-->
<!--            v-model="value2"-->
<!--            :icon-classes="iconClasses"-->
<!--            void-icon-class="icon-rate-face-off"-->
<!--            :colors="['#99A9BF', '#F7BA2A', '#FF9900']">-->
<!--          </el-rate>-->
<!--        </el-form-item>-->
        <el-form-item label="输入您的建议：">
          <el-input type="textarea" v-model="form.content"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="onSubmit">提交</el-button>
          <!--          <el-button>取消</el-button>-->
        </el-form-item>
      </el-form>
      <!--      </el-form>-->
    </div>
  </div>
</template>

<!--</template>-->

<script>
  import userApi from '@/api/users'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import orderApi from "../api/order";

  export default {
    data() {
      return {
        // value: 3.7,
        form: {
          fix_user_id: {
            id:''
          },
          rating: '',
          content: '',
          user_id: '',
          fix_goods_id:''
          // goods_id:''
        },
        value2: null,
        iconClasses: ['icon-rate-face-1', 'icon-rate-face-2', 'icon-rate-face-3']
        // 等同于 { 2: 'icon-rate-face-1', 4: { value: 'icon-rate-face-2', excluded: true }, 5: 'icon-rate-face-3' }
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();

    },
    methods: {
      init_data() {
        this.form.fix_user_id.id = this.$route.params.fix_user_id;
        this.form.user_id = utils.getCookie("id");
        // this.form.express_name = ""
        console.log(this.form.fix_user_id.id)
      },
      update_fix_user() {
        //更新维修人员信息
        this.form.fix_goods_id = '';
        // console.log(this.form2)
        userApi.update_fix_user_api(this.form.fix_user_id, this.form.fix_goods_id).then(res => {
          if (res.success) {
            this.$message.success('更新成功')
          } else {
            this.$message.error('更新失败')
          }
        })
      },
      onSubmit() {
        //更新维修人员信息 释放维修状态
        this.update_fix_user();

        //添加评论信息
        userApi.add_comment(this.form).then(res => {
          if (res.success){
            this.$message.success("评价成功，即将返回首页")
            this.$router.push({
              name:'index'
            })
          }else {
            this.$message.error("错误")
          }
        })

      }
    }


  }
</script>
<style>
  .avatar-uploader .el-upload {
    border: 1px dashed #d9d9d9;
    border-radius: 6px;
    cursor: pointer;
    position: relative;
    overflow: hidden;
  }

  .avatar-uploader .el-upload:hover {
    border-color: #409EFF;
  }

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 178px;
    height: 178px;
    line-height: 178px;
    text-align: center;
  }

  .avatar {
    width: 178px;
    height: 178px;
    display: block;
  }
</style>
