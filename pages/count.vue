<template>

  <div class="layui-fulid" id="house-login" style="height: 1024px">
    <div class="layui-form" style="width: 1000px">
      <p>积分兑换页面 </p>
      <el-link type="info">您当前积分为：{{count}}</el-link>
      <br>
      <el-link type="info" style="margin-top: 20px;margin-bottom: 20px">可选择兑换物品：</el-link>

      <el-table
        :data="tableData"
        border
        style="width: 100%">
        <el-table-column
          fixed
          prop="grade_goods_name"
          label="物品名"
          width="250">
        </el-table-column>
        <el-table-column
          prop="recycleGoodsCategory.name"
          label="分类名"
          width="220">
        </el-table-column>
        <el-table-column
          prop="goods_count"
          label="数目"
          width="220">
        </el-table-column>
        <el-table-column
          prop="grade_count"
          label="所需积分数"
          width="120">
        </el-table-column>
        <el-table-column
          fixed="right"
          label="操作"
          width="100">
          <template slot-scope="scope">
            <el-button @click="handleClick(scope.row)" type="text" size="small">兑换</el-button>
          </template>
        </el-table-column>

      </el-table>
      <div class="pagination">
        <el-pagination
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="pageParam.page"
          :page-sizes="[10, 20, 30, 40]"
          :page-size="10"
          layout="total, sizes, prev, pager, next, jumper"
          :total="pageParam.total">
        </el-pagination>
      </div>
    </div>

  </div>

</template>

<script>
  import userApi from '@/api/user'
  import {setUser} from '@/utils/auth'
  import points from "../api/points";

  export default {
    data() {
      return {
        pageParam: {
          page: 1,
          size: 10,
          total: 0,
        },
        count: 0,
        tableData: []
      }
    },
    created(){
      //TODO 查询用户积分信息

      this.init_data()
    },
    methods: {
      init_data(){
        //  获取用户id
        points.find_grade_goods_list(this.pageParam.page,this.pageParam.size).then(res => {
          if (res.success){
            this.tableData = res.queryResult.list;
            this.pageParam.total = res.queryResult.total;
          } else {
            this.$message.error("网络错误！")
          }
        })
      },
      handleSizeChange(val) {
        // console.log(`每页 ${val} 条`);
        this.pageParam.size = val;
        this.init_data();
      },
      handleCurrentChange(val) {
        this.pageParam.page = val;
        this.init_data();
      },
      handleClick(row) {
        //TODO 判断用户积分是否足够兑换物物品
        //TODO 调用兑换物品接口
        console.log(row);
      }

    }
  }
</script>
<style>
  .pagination {
    margin: 20px 0;
    text-align: left;
    width: 20px;
  }

</style>
