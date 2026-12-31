# FormGather for Windows x64

[Download the free beta](https://github.com/yli690156-eng/FormGather/releases/download/v0.1.0/FormGather-0.1.0-Windows-x64-Beta.zip) · [中文](README.md)

Extract fields from similarly structured Word files into one Excel sheet with a row per file, source names and warnings. The interface is in Chinese.

Extract the full archive to a writable folder. Run Setup.cmd once to fetch and verify the Qt for Python runtime from PyPI (about 83 MB), then launch FormGather.exe. No Python installation is required. Document processing runs locally and works offline after setup. The executable is unsigned.

Load configs/登记表示例.json under 提取规则 → 从 JSON 加载. In 新建任务 select the 示例 folder and press 开始提取. Two examples should pass. The third has an intentionally empty job title. Review the warning before using 导出 Excel.

Only readable .docx files are supported. Check ambiguous fields manually. [Report issues](https://github.com/yli690156-eng/FormGather/issues/new) using synthetic data only. Application source is not included.
