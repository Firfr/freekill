# 新月杀

- 原项目地址
  - 官网 https://fkbook-all-in-one.readthedocs.io/zh-cn/
  - 服务端仓库 https://github.com/Qsgs-Fans/freekill-asio
  - 客户端仓库 https://github.com/Qsgs-Fans/FreeKill
  - 官方拓展包 https://gitee.com/organizations/qsgs-fans/projects
- 我构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/freekill
  - Gitee仓库 https://gitee.com/firfe/freekill

## 汉化&修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：0.1.0 2025年10月30日

首先感谢原作者的开源。  
原项目没有docker镜像，我制作了docker镜像。包含两个版本，一个基础版本，没有拓展包，一个带常用拓展包的版本。

常用拓展包的版本包含的扩展包
- 模式扩展
  - 游戏模式
  - 国战模式
  - 棋类游戏
- 扩展包
  - 神话再临
  - 一将成名
  - SP扩展 三国杀怎么能没有SP呢
  - 界限突破标准包
  - 三国杀十周年新服专属武将&新服界限突破
  - 三国杀OL专属武将&OL界限突破

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。

如有其他问题，请提`issues`，或发送B站私信。

## 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`9527`。

- 国内仓库
  - 基础版本
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/freekill:0.1.0
    ```
  - 带常用拓展包的版本
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/freekill:0.1.0-kz
    ```
- DockerHub仓库
  - 基础版本
    ```bash
    firfe/freekill:0.1.0
    ```
  - 带常用拓展包的版本
    ```bash
    firfe/freekill:0.1.0-kz
    ```

> 数据目录可以不映射，不过重启后，用户数据，后面自己安装的拓展包，都会丢失。  
> 容器中 /app/packages 为扩展包存放目录。  
> 容器中 /app/server 为服务器其他数据目录。  
> 容器中 /app/freekill.server.config.json 文件 为服务器配置文件。具体参数看仓库 [本地调试命令记录.md](本地调试命令记录.md) 文件中的 ## 准备 > ### 配置文件 部分

## docker run 命令部署

```bash
docker run -dit \
--name freekill \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 9527:9527 \
-v ./server:/app/server \
-v ./packages:/app/packages \
swr.cn-north-4.myhuaweicloud.com/firfe/freekill:0.1.0-kz
```

## compose 文件部署 👍推荐

```yaml
#version: '3'
name: freekill
services:
  freekill:
    container_name: freekill
    image: swr.cn-north-4.myhuaweicloud.com/firfe/freekill:0.1.0-kz
    network_mode: bridge
    restart: always
    tty: true
    stdin_open: true
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 9527:9527
    volumes:
      - ./packages:/app/packages
      - ./server:/app/server

```

## 效果截图

![武将](图片/武将.png)
