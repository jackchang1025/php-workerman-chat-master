<?php

/**
 * Created by PhpStorm.
 * User: 1609123282
 * Email: 123456789@qq.com
 * Date: 2019/2/16
 * Time: 11:35 PM
 */

$env = function (string $key, $default = null) {
    $val = getenv($key);
    if ($val === false || $val === '') {
        return $default;
    }
    return $val;
};

return [

    // 加密盐
    'salt' => '~NickBai!@#123',

    // 通信协议
    'protocol' => $env('SERVICE_PROTOCOL', 'wss://'),

    // socket server
    'socket' => $env('SERVICE_SOCKET', 'kefu.kefu666.fun:2020'),

    // 初始化问候语
    'hello_word' => '您好，客服为您服务',

    // 当前系统域名
    'domain' => $env('SERVICE_DOMAIN', 'kefu.kefu666.fun'),

    // 聊天信息一次展示多少条
    'log_page' => 10,

    // 是否开启商户注册
    'reg_flag' => true,

    // api接口
    'api_url' => $env('SERVICE_API_URL', '')
];
