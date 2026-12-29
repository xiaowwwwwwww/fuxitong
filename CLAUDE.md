# 复习通维护指南

本仓库提供中文复习技能与独立聊天提示词。没有构建步骤、服务端口、数据库或应用环境变量。学生使用步骤见 [README](README.md)。

## 从仓库根目录检查

```sh
sh -n setup.sh
sh setup.sh
git diff --check
```

无参运行 [setup.sh](setup.sh) 检查 7 个技能文件、入口名称和五个规则链接。传入已有项目的根目录会安装文件，只在确有安装需求时使用。检查不覆盖模型实际回答。

## 文件分工

- [技能入口](.agents/skills/fuxitong/SKILL.md) 决定怎样开始、本轮取哪些资料与内部规则。
- [客户端配置](.agents/skills/fuxitong/agents/openai.yaml) 提供名称、短说明和默认提示。
- [材料与范围](.agents/skills/fuxitong/references/scope.md) 处理教师通知、材料缺口和范围更正。
- [学习安排与续学](.agents/skills/fuxitong/references/study-notes.md) 处理进度、停点与文件授权。
- [逐题练习](.agents/skills/fuxitong/references/point-study.md) 处理提示、反馈和复判。
- [整组练习](.agents/skills/fuxitong/references/question-generation.md) 处理一次出卷和答案分隔。
- [学习工具](.agents/skills/fuxitong/references/tools.md) 记录各工具的使用条件。
- [聊天版](复习通-聊天版.txt) 可单独复制。行为变化时也要检查这一份。

## 修改后验证

按[贡献指南](CONTRIBUTING.md)用模拟材料验证受影响的路径。问进度只读安排。提示后未答保留停点，跟练不升级为独立通过。保存文件需要学生授权。不要用真实学习档案替换公开示例。
