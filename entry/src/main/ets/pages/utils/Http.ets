//1.使用鸿蒙原生提供的http.create

//2.axios
import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios'

const  service=axios.create({
  baseURL:"https://api.ownthink.com",
  timeout:10000
})

// 添加请求拦截器
service.interceptors.request.use((config:InternalAxiosRequestConfig) => {
  // 对请求数据做点什么
  return config;
}, (error:AxiosError) => {
  // 对请求错误做些什么
  return Promise.reject(error);
});


// 添加响应拦截器
service.interceptors.response.use((response:AxiosResponse)=> {
  // 对响应数据做点什么
  return response.data.data;
}, (error:AxiosError)=> {
  // 对响应错误做点什么
  return Promise.reject(error);
});


export class Http{
  static get<T>(url:string,params?:object){
    return service.get<null,T>(url,{
      params
    })
  }
  static post<T>(url:string,data?:object){
    return service.post<null,T>(url,data)
  }
  static put<T>(url:string,data?:object){
    return service.put<null,T>(url,data)
  }
  static delete<T>(url:string,data?:object){
    return service.delete<null,T>(url,data)
  }


}

export default service