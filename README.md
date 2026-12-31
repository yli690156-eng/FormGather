# FormGather 表格采集助手

把同一模板的多份 Word 登记表汇总到一张 Excel 表。每份文档占一行，保留来源文件名和警告，便于回查漏填的字段。

**[下载 Windows x64 免费测试版](https://github.com/yli690156-eng/FormGather/releases/download/v0.1.0/FormGather-0.1.0-Windows-x64-Beta.zip)** · [使用教程](TUTORIAL.md) · [常见问题](FAQ.md) · [English](README_EN.md)

创作者主页 · [下饭工具实验室 · 爱发电主页](https://afdian.com/a/XiafanTools)

## 用三份示例试一遍

1. 将 ZIP 完整解压到可写文件夹。首次双击 `Setup.cmd`，从 PyPI 下载约 83 MB 的界面运行库并校验。看到 Ready 后运行 `FormGather.exe`。之后可以离线启动。
2. 打开「提取规则」→「从 JSON 加载」，选择 `configs/登记表示例.json`。
3. 回到「新建任务」，选择「示例」文件夹，点击「开始提取」。
4. 检查第三份登记表的警告，点击「导出 Excel」。第三份故意漏填岗位，预期为两份成功、一份异常。

![使用随包虚构样本得到的预览](images/preview.png)

## 适用范围

支持按标签右侧、标签下方、固定表格坐标或正文关键词取值。推荐每次处理一种版式。文件内容在本地处理，导出结果需要人工核对。

只支持可读取的 `.docx`。不支持旧版 `.doc`、PDF、扫描图片、加密文件、嵌套表格、页眉页脚或文本框。

本仓库提供免费测试版、安装脚本及文档。应用源码未公开。程序未签名，运行前请核对 [发布页](https://github.com/yli690156-eng/FormGather/releases/tag/v0.1.0) 的 SHA-256 和 [安装脚本](Setup.cmd)。

[反馈问题或建议](https://github.com/yli690156-eng/FormGather/issues/new) 时请用虚构示例，勿上传真实表格、姓名、证件号码或本机路径。
