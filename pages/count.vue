<template>

  <div class="layui-main"
       style=" height: 624px">
    <div class="layui-form" style="height: 624px">
      <h2 style="margin-top: 20px;margin-left:500px; margin-bottom: 20px">积分兑换页面 </h2>
      <el-link type="info">您当前积分为：{{points_count}}</el-link>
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
          width="250">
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
  import utils from "../utils/utils";

  export default {
    data() {
      return {
        pageParam: {
          page: 1,
          size: 10,
          total: 0,
        },
        points_count: '',
        tableData: []
      }
    },
    created() {

      this.init_data()
      this.get_grade_count();
    },
    mounted() {
      this.refresh_user();
    },
    methods: {
      refresh_user: function () {

        let activeUser = utils.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          // this.user = activeUser;
          // this.username = this.user.username;
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          // this.login = false;
          console.log("您尚未登录！")
          this.$message.error("您未登录，请登录后再操作！")
        }
      },
      get_grade_count() {
        points.get_points_id(utils.getCookie("id")).then(res => {
          if (res.success) {
            this.points_count = res.points.count;
          }
        })
      },
      init_data() {
        //  获取用户id
        points.find_grade_goods_list(this.pageParam.page, this.pageParam.size).then(res => {
          if (res.success) {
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
        // console.log(row)
        let goods_count = row.grade_count;
        if (goods_count > this.points_count || row.goods_count < 0) {
          this.$message.error("你的积分不足或物品已兑换完！")
        } else {
          this.$message.success("开始兑换")
          this.$router.push({
            name: 'count_count',
            query: {
              goods_id: row.id,
              goods_count: row.goods_count,
              goods_name: row.grade_goods_name,
            }
          })
        }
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
