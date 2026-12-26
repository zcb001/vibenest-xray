# VibeNest Xray 节点

- VibeNest Free：$0、不绑卡、无到期，256MB / 0.5 vCPU / 4GB，自动 HTTPS 子域名；邮箱或 Google 注册。
- 部署：GitHub 仓库链接导入，选 Dockerfile 构建；环境变量 `UUID` 必填（节点密钥，不要提交到仓库），`WSPATH` 默认 /ws，`PORT` 默认 3000（平台注入 PORT 时以平台为准，entrypoint 已支持）。
- Dockerfile：多阶段把官方 Xray 二进制拷进 Alpine，entrypoint 生成 VLESS+WS 配置经 stdin 运行，无需可写文件。
- 客户端：`vless://<UUID>@<子域名>:443?encryption=none&security=tls&sni=<子域名>&type=ws&host=<子域名>&path=%2Fws#VibeNest`
- 只自己用，不要分享节点。
