
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_client
-- ----------------------------
DROP TABLE IF EXISTS `sys_client`;
CREATE TABLE `sys_client`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户端ID',
  `private_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '私钥',
  `public_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公钥',
  `preshared_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '预共享密钥',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端名称',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '客户端邮箱',
  `allocated_ips` json NOT NULL COMMENT '分配的IP地址列表',
  `allowed_ips` json NOT NULL COMMENT '允许的IP地址列表',
  `extra_allowed_ips` json NULL COMMENT '额外的允许IP地址列表',
  `endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '端点地址',
  `use_server_dns` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否使用服务器DNS',
  `enabled` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用',
  `dns_servers` json NULL COMMENT '自定义DNS服务器',
  `mtu` int NULL DEFAULT NULL COMMENT 'MTU值',
  `persistent_keepalive` int NULL DEFAULT NULL COMMENT '持久化保活时间',
  `additional_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '备注',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_public_key`(`public_key` ASC) USING BTREE,
  INDEX `idx_name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '客户端表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_client
-- ----------------------------

-- ----------------------------
-- Table structure for sys_client_defaults
-- ----------------------------
DROP TABLE IF EXISTS `sys_client_defaults`;
CREATE TABLE `sys_client_defaults`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '默认值ID',
  `allowed_ips` json NULL COMMENT '默认Allowed IPs',
  `extra_allowed_ips` json NULL COMMENT '默认Extra Allowed IPs',
  `use_server_dns` tinyint(1) NOT NULL DEFAULT 1 COMMENT '默认使用服务器DNS',
  `enable_after_creation` tinyint(1) NOT NULL DEFAULT 1 COMMENT '创建后是否启用',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '客户端默认值表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_client_defaults
-- ----------------------------
INSERT INTO `sys_client_defaults` VALUES (1, '[\"0.0.0.0/0\"]', NULL, 1, 1, '2026-02-03 14:06:56', '2026-02-03 14:06:56');

-- ----------------------------
-- Table structure for sys_config_hash
-- ----------------------------
DROP TABLE IF EXISTS `sys_config_hash`;
CREATE TABLE `sys_config_hash`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '哈希ID',
  `client_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '客户端配置哈希',
  `server_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '服务器配置哈希',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '配置哈希表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config_hash
-- ----------------------------
INSERT INTO `sys_config_hash` VALUES (1, '', '', '2026-02-03 14:06:56');

-- ----------------------------
-- Table structure for sys_global_settings
-- ----------------------------
DROP TABLE IF EXISTS `sys_global_settings`;
CREATE TABLE `sys_global_settings`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '设置ID',
  `dns_servers` json NOT NULL COMMENT 'DNS服务器列表',
  `mtu` int NOT NULL DEFAULT 1450 COMMENT '默认MTU',
  `persistent_keepalive` int NOT NULL DEFAULT 15 COMMENT '默认持久化保活时间',
  `firewall_mark` int NULL DEFAULT NULL COMMENT '防火墙标记',
  `route_table` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'auto' COMMENT '路由表',
  `config_file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '/etc/wireguard/wg0.conf' COMMENT '配置文件路径',
  `endpoint_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '端点地址',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '全局设置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_global_settings
-- ----------------------------
INSERT INTO `sys_global_settings` VALUES (1, '[\"8.8.8.8\", \"114.114.114.114\"]', 1420, 15, 51820, 'auto', '/etc/wireguard/wg0.conf', '', '2026-02-03 14:06:56', '2026-02-07 11:41:08');

-- ----------------------------
-- Table structure for sys_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_operation_log`;
CREATE TABLE `sys_operation_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作用户',
  `operation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作类型',
  `module` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作模块',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作描述',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作IP',
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'User Agent',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE,
  INDEX `idx_created_at`(`created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '操作日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_operation_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_server_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_server_config`;
CREATE TABLE `sys_server_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `interface_addresses` json NOT NULL COMMENT '接口地址列表',
  `listen_port` int NOT NULL DEFAULT 51820 COMMENT '监听端口',
  `private_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '私钥',
  `public_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公钥',
  `post_up_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT 'Post Up 脚本',
  `pre_down_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT 'Pre Down 脚本',
  `post_down_script` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT 'Post Down 脚本',
  `firewall_mark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '防火墙标记',
  `route_table` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'auto' COMMENT '路由表',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '服务器配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_server_config
-- ----------------------------
INSERT INTO `sys_server_config` VALUES (1, '[\"10.10.0.1/24\"]', 51820, '', '', '', '', '', '0xca6c', 'auto', '2026-02-03 14:06:56', '2026-02-07 11:41:49');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码哈希',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `admin` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否管理员',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '$2a$10$YB8hjgls2BiC8K.IgGrdVenyXp1QWTnAVJgh1gwqpG2cqM0vuVHGq', NULL, 1, '2026-02-03 14:06:56', '2026-02-03 14:06:56');

-- ----------------------------
-- Table structure for sys_wol_host
-- ----------------------------
DROP TABLE IF EXISTS `sys_wol_host`;
CREATE TABLE `sys_wol_host`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主机ID',
  `mac_address` varchar(17) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'MAC地址',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '主机名称',
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_mac_address`(`mac_address` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'WOL主机表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_wol_host
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
