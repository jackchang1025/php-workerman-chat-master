<?php
// [ 应用入口文件 ]
namespace think;

// 跨站嵌入（iframe/object）下，浏览器会默认把未声明 SameSite 的 cookie 当成 Lax 并拦截。
// 这里必须在 ThinkPHP 启动（session_start）之前设置 SameSite=None; Secure; HttpOnly
// 注意：SameSite=None 需要配合 Secure，因此客服系统应部署在 HTTPS 上。
ini_set('session.cookie_samesite', 'None');
ini_set('session.cookie_secure', '1');
ini_set('session.cookie_httponly', '1');


header("Access-Control-Allow-Origin: *"); // 允许所有域名访问
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: X-Requested-With, Content-Type, Accept, Origin, Authorization");
header("Access-Control-Allow-Credentials: true");

// 加载基础文件
require __DIR__ . '/../thinkphp/base.php';

// 支持事先使用静态方法设置Request对象和Config对象

// 执行应用并响应
Container::get('app')->run()->send();
