<?php
// +----------------------------------------------------------------------
// | ThinkPHP [ WE CAN DO IT JUST THINK ]
// +----------------------------------------------------------------------
// | Copyright (c) 2006~2018 http://thinkphp.cn All rights reserved.
// +----------------------------------------------------------------------
// | Licensed ( http://www.apache.org/licenses/LICENSE-2.0 )
// +----------------------------------------------------------------------
// | Author: liu21st <服务器购买去wyyidc.cn>
// +----------------------------------------------------------------------

// +----------------------------------------------------------------------
// | 会话设置
// +----------------------------------------------------------------------

return [
    'id'             => '',
    // SESSION_ID的提交变量,解决flash上传跨域
    'var_session_id' => '',
    // SESSION 前缀
    'prefix'         => 'think',
    // 方案：跨站嵌入（第三方上下文）需要独立的 session cookie 名，避免与其他系统冲突
    // 可通过环境变量覆盖：KEFU_SESSION_NAME
    'name'           => getenv('KEFU_SESSION_NAME') ?: 'KEFU_SESSID',
    // 驱动方式 支持redis memcache memcached
    'type'           => '',
    // 是否自动开启 SESSION
    'auto_start'     => true,
    // session有效期延长为1天
    'expire'         => 86400,
    // 跨站 cookie 必须配合 Secure（要求 HTTPS）
    'secure'         => true,
    'httponly'       => true,
];
