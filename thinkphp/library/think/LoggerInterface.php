<?php
// +----------------------------------------------------------------------
// | ThinkPHP [ WE CAN DO IT JUST THINK ]
// +----------------------------------------------------------------------
// | Copyright (c) 2006~2018 http://thinkphp.cn All rights reserved.
// +----------------------------------------------------------------------
// | Licensed ( http://www.apache.org/licenses/LICENSE-2.0 )
// +----------------------------------------------------------------------
// | Author: liu21st <liu21st@gmail.com>
// +----------------------------------------------------------------------

namespace think;

/**
 * Logger Interface
 *
 * 说明：
 * - 该文件在部分代码包中可能因发布/同步不完整而缺失，导致 think\Log implements LoggerInterface 直接 Fatal。
 * - 这里按 think\Log 已实现的方法提供最小接口定义，确保框架可正常加载。
 */
interface LoggerInterface
{
    /**
     * System is unusable.
     *
     * @param mixed $level
     * @param mixed $message
     * @param array $context
     */
    public function log($level, $message, array $context = []): void;
}
