<template>

  <div class="layui-fulid" id="house-login"
       style="height: 500px">
    <div class="layui-form" style="width: 600px; height: 600px">
      <p>输入您捐赠的物品详细信息！ </p>

      <el-form ref="form" :model="form" label-width="160px">
        <el-form-item label="捐献物品名称">
          <el-input v-model="form.name"></el-input>
        </el-form-item>
        <el-form-item label="选择物品种类">
          <el-select v-model="form.category_id" placeholder="请选择回收物品种类"  >
            <!--           <div v-for="(item,index) in category" :key="index">-->


            <el-option
              v-for="item in category"
              :key="item.value"
              :label="item.label"
              :value="item.value">
            </el-option>
            <!--            <el-option label="区域二" value="beijing"></el-option>-->
            <!--           </div>-->
          </el-select>
        </el-form-item>
        <el-form-item label="物品个数">
            <el-input-number v-model="form.count" @change="handleChange" :min="1" :max="10000000000" label="个数"></el-input-number>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="onSubmit">立即创建</el-button>
          <!--          <el-button>取消</el-button>-->
        </el-form-item>
      </el-form>

    </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import utilApi from "../utils/utils";

  export default {
    data() {
      return {
        picmax: 1,//最大上传文件的数量
        uploadval: {fileTag: "recycle_img", businessKey: "businesskey", metadata: "metadata"},
        fileList: [],
        imgSrc: '',
        form: {
          name: '',
          goods_category_id: '',
          count: null,
          user_id: ''
        },
        category:[],
        imageUrl: '',
        goods_id:'',
        pic: {
          goodsid: '',
          userid: '',
          src: '',
          status: '1',
          type: 'recycle_shop_type'
        }
      }
    },
    mounted() {
      this.refresh_user();
    },
    created() {
      //  初始化用户数据
      manageApi.get_recycle_goods_category().then(res => {
        if (res.success){
          // console.log(res)
          this.category = res.queryResult.list;
          // console.log(this.category.length)
          for (let i = 0; i < this.category.length ; i++){
            this.category[i].label = res.queryResult.list[i].name;
            this.category[i].value = res.queryResult.list[i].id;
          }
          // console.log(this.category)
        }
      })
    },
    methods: {
      handleChange(value) {
        console.log(value);
      },
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          this.user = activeUser;
          this.username = this.user.username;
          this.form.user_id = utils.getCookie("id");
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          this.$message.error("您未登录，请登录后再操作！")
          // this.login = false;
          console.log("您尚未登录！")
        }
      },
        applicantTypes(value){
        // this.applicantTypeList.forEach(item => {
        //   if(item.id===value){
        // console.log(item)
        this.form.is_postage =value // console.log(item)
        // console.log(this.form.is_postage)

        // }
        // })
      },
      onSubmit() {

        //  提交物品信息
        manageApi.add_manage_api(this.form).then(res => {
          if (res.success){
            this.$message.success("添加成功！")
            this.goods_id = res.recycleGoods.id;
            this.uploadImage();
            this.$router.push({
              name: 'donate_submit',
              params: {
                goods_name: this.form.name,
                product_count: this.form.count
              }
            })
          }else {
            alert(res.message)
          }
        })
      },
      rejectupload() {
        this.$message.error("最多上传" + this.picmax + "个图片");
      },
      //在上传前设置上传请求的数据
      setuploaddata() {

      },
      handleupload(index, row) {
        // this.fileList = [];
        // this.fileList.pull({name: 'pic', url: '', fileId: ''})


      },
      //删除图片
      handleRemove(file, fileList) {
        // console.log(file);
        //调用服务端去删除课程图片信息，如果返回false，前端停止删除
        //异步调用
        return new Promise((resolve, rejct) => {

        });
      },
      //上传成功的钩子方法
      handleSuccess(response, file, fileList) {
        // console.log(response);
//        alert('上传成功')
        //调用保存图片信息
        //从response得到新的图片文件的地址
        if (response.success) {
          let fileId = response.fileSystem.fileId;
          this.form.goods_src = fileId;
          // this.pic.userid = localStorage.getItem('user_id');
          // this.pic.goodsid = this.goods_id;
          alert("上传成功！")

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
        this.pic.src = this.form.goods_src;
        this.pic.goodsid = this.goods_id;
        this.pic.userid = utils.getCookie("id");

        manageApi.add_recycle_pic(this.pic).then(res => {
          if (res.success){
            alert("图片添加成功")
          }else {
            alert("图片添加失败")
          }
        })
        //https://www.zdyouxian.com/api/img/group1/M00/00/02/rB8AQ2JFWVmAYIqVAAEYLbJqd7s643.jpg
      },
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
