<template>

    <div  style="margin-left: 230px;margin-top: 50px">
  <el-breadcrumb>
    <el-breadcrumb-item to="{ path: '/' }">首页</el-breadcrumb-item>
    <el-breadcrumb-item>物品购买</el-breadcrumb-item>
  </el-breadcrumb>
    <el-row :gutter="20" style="margin-top: 20px">
    <el-col :span="6"><div class="grid-content bg-purple">
      <el-image
        style="width: 240px; height: 240px"
        src="https://fuss10.elemecdn.com/e/5d/4a731a90594a4af544c0c25941171jpeg.jpeg"
        fit="fit"
      >

      </el-image>
    </div></el-col>
    <el-col :span="6"><div class="grid-content bg-purple">
      <el-card class="box-card">
        <el-tooltip class="item" effect="dark" content=" 商品名称 " placement="top">
          <el-button>商品名称：xxxxxxx</el-button>
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content=" 商品名称 " placement="top">
          <el-button>商品价格：xxxxxxx</el-button>
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content=" 商品名称 " placement="top">
          <el-button>商品店家：xxxxxxx</el-button>
        </el-tooltip>
        <el-tooltip class="item" effect="dark" content=" 商品名称 " placement="top">
          <el-button>商品数量：xxxxxxx</el-button>
        </el-tooltip>
      </el-card>
    </div></el-col>

    </el-row>

<!--  </div>-->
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

</style>
