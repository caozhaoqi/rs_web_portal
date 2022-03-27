import jwt_decode from 'jwt-decode';
import {Message} from 'element-ui';
import base64 from 'Base64';
import Cookies  from 'js-cookie'


let SIGN_REGEXP = /([yMdhsm])(\1*)/g;
let DEFAULT_PATTERN = 'yyyy-MM-dd';

function padding(s, len) {
    var len = len - (s + '').length;
    for (var i = 0; i < len; i++) {
        s = '0' + s;
    }
    return s;
}

export default {
    getActiveUser() {
        let uid = this.getCookie("uid");
        if (uid) {
            let activeUserStr = this.getUserSession("activeUser");
            if (activeUserStr) {
                return JSON.parse(activeUserStr);
            }

        } else {
            this.delUserSession("activeUser")
        }
    },
//获取jwt令牌
    getJwt: function () {
        let activeUser = this.getActiveUser();
        if (activeUser) {
            return activeUser.jwt
        }
    },
    // 解析jwt令牌，获取用户信息
    getUserInfoFromJwt: function (jwt) {
        if (!jwt) {
            return;
        }
        let jwt_decodeVal = this.getActiveUser();
        // console.log(jwt_decodeVal)
        if (!jwt_decodeVal) {
            return;
        }
        let activeUser = {};
        activeUser.utype = jwt_decodeVal.utype || '';
        activeUser.username = jwt_decodeVal.name || '';
        activeUser.userpic = jwt_decodeVal.userpic || '';
        activeUser.userid = jwt_decodeVal.userid || '';
        activeUser.authorities = jwt_decodeVal.authorities || '';
        activeUser.uid = jwt_decodeVal.jti || '';
        activeUser.jwt = jwt;
        return activeUser;
    },
    jwtparse: function (jwt) {
        var jwt_decodeVal = jwt_decode(jwt);
        // console.log(jwt)
        //console.log(jwt_decodeVal);
//    var user = sessionStorage.getItem('user');
        if (jwt_decodeVal) {

//      user = JSON.parse(user);
            let activeUser = {};
            //console.log(jwt_decodeVal)
            activeUser.utype = jwt_decodeVal.utype || '';
            activeUser.username = jwt_decodeVal.user_name || '';
            activeUser.userpic = jwt_decodeVal.userpic || '';
            activeUser.userid = jwt_decodeVal.userid || '';
            activeUser.authorities = jwt_decodeVal.authorities || '';
            activeUser.menus = jwt_decodeVal.menus || '';
            activeUser.uid = jwt_decodeVal.jti || '';
            activeUser.jwt = jwt;
            this.setSession("activeUser", JSON.stringify(activeUser));
            return this.getSession("activeUser")
        }
    },
    checkActiveUser: function () {
        // var jwt = 'eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE1MjEyNjMzNjUsInVzZXJfbmFtZSI6IjEyMyIsImF1dGhvcml0aWVzIjpbIlJPTEVfQURNSU4iLCJnZXRSZXNvdXJjZSJdLCJqdGkiOiI3NmIxOTgzMi01MDk3LTQyMDMtYjhjMS1kOGI1N2ZmMmZhOTAiLCJjbGllbnRfaWQiOiJtYW5hZ2VyIiwic2NvcGUiOlsibWFuYWdlciJdfQ.MzycLCC9cR-905ilrd1bWH52nqto4MDYbbMSXgcRdVkUGlv2A2JrlIvbvxNc2BVug1L59AV_7hUa_SHZQgrOdHnyoMdcu5KoHHXsJi1O5wUXkuahc-K3KoBhwkyWY9O-DvwZhrmzsYN2gb_3qmU2xbHu6U1pwwscXGHjbKJDoWGdrmMkRc1cpxuqvH-0eusR1GLQ4gTBSyVNW4XVO7jMt9ATBubos7GhtbAMXnCQVO9pui2zvPvKVxlvwMjJowjdCc_5hvXjyUvWgbU1qUrdtXeskeT-HoVUtsol6OnFHnq7o9bIin1493ZwjDck_0R1R8mkGRGKylQtZdzESeQpYA';
        var jwt_base64 = this.getCookie("uid");
        if (jwt_base64) {
            // console.log(jwt_base64)
            let jwt = base64.decode(jwt_base64);

            var jwt_decodeVal = jwt_decode(jwt);
            // console.log(jwt)
            //console.log(jwt_decodeVal);
//    var user = sessionStorage.getItem('user');
            if (jwt_decodeVal) {

//      user = JSON.parse(user);
                let activeUser = {};
                //console.log(jwt_decodeVal)
                activeUser.utype = jwt_decodeVal.utype || '';
                activeUser.username = jwt_decodeVal.user_name || '';
                activeUser.userpic = jwt_decodeVal.userpic || '';
                activeUser.userid = jwt_decodeVal.userid || '';
                activeUser.authorities = jwt_decodeVal.authorities || '';
                activeUser.menus = jwt_decodeVal.menus || '';

                this.setSession("activeUser", JSON.stringify(activeUser));
                return this.getSession("activeUser")
            }

        }
        return null;
    },
    getSession: function (key) {
        return sessionStorage.getItem(key);
    },
      setSession: function (key, value) {
        return sessionStorage.setItem(key, value);
    },
    checkAuthorities: function (router, permission) {
        if (permission !== 'Login' && permission !== 'Logout') {//校验权限
            let activeUser = this.getActiveUser();
            let authorities = activeUser.authorities;
            if (!authorities) {
                Message.error('对不起您没有操作权限！');
                //登陆
                //登陆
                router.push({
                    path: '/user/login'
                })
            }
            //console.log(authorities)
            var ret1 = authorities.find((value, index, arr) => {
                return value === permission;
            });
            if (!ret1) {
                Message.error('对不起您没有操作权限！');
                //登陆
                //登陆
                router.push({
                    path: '/user/login'
                })
            }
        }
    },
    checkmenu(routeValue, authorities) {
        if (routeValue.meta && routeValue.meta.permission) {
            let permission = routeValue.meta.permission;
            // console.log(routeValue);
            var ret1 = authorities.find((value, index, arr) => {
                return value === permission;
            });
            if (!ret1) {
                //将菜单 隐藏
                routeValue.hidden = true
            }
        }
    },
    getCookie: function (cookName) {
      // var cookieStr;
        // cookieStr = cookie.split(";");
        return Cookies.get(cookName)

        // for (var i = 0; i < cookieStr.length; i++) {

            // var val = cookieStr[i].split("=");

        //     if (escape(cookName) === val[0])
        //         return unescape(val[1]);
        // }
        // return null;
    },


    setCookie: function (cookName, cookValue, expireHours) {

        Cookies.set(cookName,cookValue);

    },
    delCookie: function (name) {
        Cookies.remove(name);
    },
    getUserSession: function (key) {

        return sessionStorage.getItem(key)

    },

    setUserSession: function (key, value) {

        return sessionStorage.setItem(key,value)

    },
    delUserSession: function (key) {

        return sessionStorage.removeItem(key)

    },
    getQueryStringByName: function (name) {
        var reg = new RegExp("(^|&)" + name + "=([^&]*)(&|$)", "i");
        var r = window.location.search.substr(1).match(reg);
        var context = "";
        if (r != null)
            context = r[2];
        reg = null;
        r = null;
        return context == null || context === "" || context === "undefined" ? "" : context;
    },
    formatDate: function (date, pattern) {
        pattern = pattern || DEFAULT_PATTERN;
        return pattern.replace(SIGN_REGEXP, function ($0) {
            switch ($0.charAt(0)) {
                case 'y':
                    return padding(date.getFullYear(), $0.length);
                case 'M':
                    return padding(date.getMonth() + 1, $0.length);
                case 'd':
                    return padding(date.getDate(), $0.length);
                case 'w':
                    return date.getDay() + 1;
                case 'h':
                    return padding(date.getHours(), $0.length);
                case 'm':
                    return padding(date.getMinutes(), $0.length);
                case 's':
                    return padding(date.getSeconds(), $0.length);
            }
        });
    },
    parseDate: function (dateString, pattern) {
        var matchs1 = pattern.match(SIGN_REGEXP);
        var matchs2 = dateString.match(/(\d)+/g);
        if (matchs1.length === matchs2.length) {
            var _date = new Date(1970, 0, 1);
            for (var i = 0; i < matchs1.length; i++) {
                var _int = parseInt(matchs2[i]);
                var sign = matchs1[i];
                switch (sign.charAt(0)) {
                    case 'y':
                        _date.setFullYear(_int);
                        break;
                    case 'M':
                        _date.setMonth(_int - 1);
                        break;
                    case 'd':
                        _date.setDate(_int);
                        break;
                    case 'h':
                        _date.setHours(_int);
                        break;
                    case 'm':
                        _date.setMinutes(_int);
                        break;
                    case 's':
                        _date.setSeconds(_int);
                        break;
                }
            }
            return _date;
        }
        return null;
    }

}
