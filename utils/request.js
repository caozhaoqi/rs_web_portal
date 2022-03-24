import axios from 'axios'
// 创建axios实例
const service = axios.create({
  // baseURL: 'http://localhost:3000/', // api的 base_url

  // timeout: 30000 // 请求超时时间
})
export default service
