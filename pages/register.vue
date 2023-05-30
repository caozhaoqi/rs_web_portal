<template>

  <div class="layui-fulid" id="house-login" style="height: 820px">
    <div class="layui-form" style="height: 720px;width:400px; text-align: center">
      <p>用户注册 </p>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-house-mobile"></i>
        <input type="phone" required lay-verify="required" v-model="user.phone" placeholder="请输入手机号码"
               class="layui-input">
      </div>
      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-menu-fill"></i>
        <input type="text" required lay-verify="required" v-model="user.email" placeholder="请输入邮件号码"
               class="layui-input">
      </div>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-username"></i>
        <input type="text" required lay-verify="required" v-model="user.username" placeholder="请输入用户名"
               class="layui-input">
      </div>

      <div class="layui-input-block login">

        <div class="layui-input-inline"
             style="width:400px; height: 60px; margin-right:90px;display: flex; flex-direction: row;margin-bottom: 20px;justify-content: left; align-content: start">
          <i class="layui-icon layui-icon-home"></i>
          <el-radio-group v-model="user.sex" class="layui-input" label-width="20px">

            <el-radio label="男" style="margin-top: 20px;"></el-radio>
            <el-radio label="女"></el-radio>
          </el-radio-group>
        </div>
      </div>
      <el-upload
        :before-remove="handleRemove"
        :before-upload="setuploaddata"
        :data="uploadval"
        :file-list="fileList"
        :limit="picmax"
        :on-exceed="rejectupload"
        :on-success="handleSuccess"
        action="/api/filesystem/upload"
        list-type="picture-card"
        style="margin-bottom: 20px"
        name="multipartFile">
        <i class="el-icon-plus"></i>
      </el-upload>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-vercode"></i>
        <input type="password" required lay-verify="required" v-model="user.password" placeholder="请输入密码"
               class="layui-input">
      </div>
      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-vercode"></i>
        <input type="password" required lay-verify="required" v-model="user.twice" placeholder="请再次输入密码"
               class="layui-input">
      </div>
      <button class="layui-btn" @click="register" lay-submit lay-filter="user-login">注册</button>
    </div>
  </div>

</template>

<script>
  import registerApi from '@/api/register'
  import {setUser} from '@/utils/auth'

  export default {
    data() {
      return {
        fileList: [],
        uploadval: {fileTag: "avatar", businessKey: "businesskey", metadata: "metadata"},
        picmax: 1,//最大上传文件的数量
        imageUrl: '',
        options: [{
          value: '0',
          label: '男'
        }, {
          value: '1',
          label: '女'
        }
        ],
        user: {
          username: '',
          password: '',
          twice: '',
          sex: '',
          userpic: '',
          phone: '',
          email: '',
          type: '2',
          status: 1
        },
      }
    },
    methods: {
      //超出文件上传个数提示信息
      rejectupload() {
        this.$message.error("最多上传" + this.picmax + "个图片");
      },
      //在上传前设置上传请求的数据
      setuploaddata() {

      },
      handleupload(index, row) {
      },
      handleRemove(file, fileList) {

      },
      handleSuccess(response, file, fileList) {
        // console.log(response);
//        alert('上传成功')
        //调用保存图片信息
        //从response得到新的图片文件的地址
        if (response.success) {
          this.user.userpic = response.fileSystem.fileId;
        }
      },
      //上传失败执行的钩子方法
      handleError(err, file, fileList) {
        this.$message.error('上传失败');
        //清空文件队列
        this.fileList = []
      },
      imageuploaded(res) {
        // console.log(res)
        this.fileList = [];
      },
      uploadImage() {

        this.uploadVisible = false;
        this.fileList = [];
      },
      register() {
        console.log(this.user)
        if (this.user.password ===this.user.twice && this.user.userpic !== '' && this.user.sex !== '' && this.user.username !== ''
          && this.user.phone !== '' && this.user.email !== '') {
          console.log(this.user)
          registerApi.register_user(this.user).then(res => {
            if (res.success) {
              alert("成功，即将跳转登录页面！")
              window.location = '/user/login'
            } else {
              alert("错误！")
            }
          })
        } else {
          alert("请确保输入信息符合规范！")
        }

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

  td .layui-form-select {
    margin-top: -10px;
    margin-left: -15px;
    margin-right: -15px;
  }

</style>
