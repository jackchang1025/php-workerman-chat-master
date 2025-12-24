<?php
/**
 * Created by PhpStorm.
 * User: 1609123282
 * Email: 123456789@qq.com
 * Date: 2020/5/17
 * Time: 8:39 PM
 */

$env = function(string $key, $default = null) {
    $val = getenv($key);
    if ($val === false || $val === '') {
        return $default;
    }
    return $val;
};

$envBool = function(string $key, bool $default = false) use ($env): bool {
    $val = $env($key, null);
    if ($val === null) {
        return $default;
    }
    return in_array(strtolower((string)$val), ['1', 'true', 'yes', 'on'], true);
};

$wsPort = (int)$env('WS_PORT', 2020);
$apiPort = (int)$env('API_PORT', 2945);
$isOpenSsl = $envBool('WS_SSL', true);

$sslContext = [
    'ssl' => [
        // 请使用绝对路径
        'local_cert'  => $env('WS_SSL_CERT', '/www/server/panel/vhost/ssl/kefu.kefu666.fun/fullchain.pem'), // 也可以是crt文件
        'local_pk'  => $env('WS_SSL_KEY', '/www/server/panel/vhost/ssl/kefu.kefu666.fun/privkey.pem'),
        'verify_peer'   => false,
        'allow_self_signed' => true,// 是否允许自签名证书
    ]
];

return [

    // websocket 对外服务端口
    'ws_port' => $wsPort,

    // http api 服务对外端口
    'api_port' => $apiPort,

    // gateway worker number
    'gateway_worker' => 2,

    // business worker number
    'business_worker' => 2,

    // 是否开启客服只允许单点登录 0 不开启 1 开启,
    // 切换需要重启
    'single_login' => 1,

    // 是否开启 ssl
    'is_open_ssl' => $isOpenSsl,

    'context' => $isOpenSsl ? $sslContext : [],

    'database' => [
        'host'        => $env('DB_HOST', '127.0.0.1'),
        'user'        => $env('DB_USER', 'kefu'),
        'password'    => $env('DB_PASS', 'zzfWsaHAAk88RNCm'),
        'database'    => $env('DB_NAME', 'kefu'),
        'port'        => (string)$env('DB_PORT', '3306'),
        'charset'     => $env('DB_CHARSET', 'utf8'),
    ]
];