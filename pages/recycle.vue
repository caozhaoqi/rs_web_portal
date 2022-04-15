<template>

  <div class="layui-main" style="height: 920px">
    <div class="layui-form" style="width: 800px;height: 920px">
      <h1 style="margin-top: 50px;margin-bottom: 51px;margin-left: 500px">回收你的物品 </h1>

      <el-form ref="form" :model="form" label-width="400px">
        <el-form-item label="物品名称">
          <el-input v-model="form.name"></el-input>
        </el-form-item>
        <el-form-item label="物品简介">
          <el-input type="textarea" v-model="form.description"></el-input>
        </el-form-item>
        <el-form-item label="选择种类">
          <el-select v-model="form.category_id" placeholder="请选择回收物品种类">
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
        <el-form-item label="物品重量">
          <el-input v-model="form.weight"></el-input>
        </el-form-item>
        <el-form-item label="物品原价格">
          <el-input v-model="form.old_price"></el-input>
        </el-form-item>
        <el-form-item label="期望价格">
          <el-input v-model="form.single_price"></el-input>
        </el-form-item>
        <el-form-item label="物品个数">
          <el-input v-model="form.count"></el-input>
        </el-form-item>
        <el-form-item label="邮费">
          <el-input v-model="form.postage_price"></el-input>
        </el-form-item>
        <el-form-item label="商品介绍图">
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
            name="multipartFile">
            <i class="el-icon-plus"></i>
          </el-upload>
        </el-form-item>

        <el-form-item label="是否包邮">
          <el-select v-model="form.is_postage" @change="applicantTypes">
            <el-option label="包邮" value="包邮"></el-option>
            <el-option label="不包邮" value="不包邮"></el-option>
            <el-option label="到付" value="到付"></el-option>
            <!--            <el-checkbox label="单纯品牌曝光" name="type"></el-checkbox>-->
          </el-select>
        </el-form-item>

        <el-form-item>
          <el-button style="margin-left: 120px" type="primary" @click="onSubmit">立即创建</el-button>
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
          category_id: '',
          weight: '',
          description: '',
          single_price: null,
          count: null,
          old_price: null,
          postage_price: null,
          submit_id: '',
          goods_src: '',
          is_postage: null,
        },
        category: [],
        imageUrl: '',
        goods_id: '',
        pic: {
          goodsid: '',
          userid: '',
          src: '',
          status: '1',
          type: 'recycle_shop_type'
        }
      }
    },
    created() {
      //  初始化用户数据
      manageApi.get_recycle_goods_category().then(res => {
        if (res.success) {
          // console.log(res)
          this.category = res.queryResult.list;
          // console.log(this.category.length)
          for (let i = 0; i < this.category.length; i++) {
            this.category[i].label = res.queryResult.list[i].name;
            this.category[i].value = res.queryResult.list[i].id;
          }
          // console.log(this.category)
        }
      })
    },
    mounted() {
      this.refresh_user();
    },
    methods: {
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          this.user = activeUser;
          this.username = this.user.username;
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          // this.login = false;
          console.log("您尚未登录！")
          this.$message.error("您未登录，请登录后再操作！")
        }
      },
      applicantTypes(value) {
        // this.applicantTypeList.forEach(item => {
        //   if(item.id===value){
        // console.log(item)
        this.form.is_postage = value // console.log(item)
        // console.log(this.form.is_postage)

        // }
        // })
      },
      onSubmit() {

        // console.log('submit!'+this.form);
        this.form.submit_id = utils.getCookie("id");
        //  提交物品信息
        manageApi.add_recycle_goods(this.form).then(res => {
          if (res.success) {
            this.$message.success("添加成功！")
            this.goods_id = res.recycleGoods.id;
            this.uploadImage();
            this.$router.push({
              name: 'recycle_goods',
              query: {
                goods_id: this.goods_id,
                goods_name: this.form.name,
                goods_count_price: this.form.single_price * this.form.count,
                product_count: this.form.count
              }
            })
          } else {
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
          if (res.success) {
            alert("图片添加成功")
          } else {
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
