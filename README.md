# Lucas Xing

**AI 产品经理 · Agent 全栈开发 ｜ Digital coworkers & personal agents**

我喜欢把“这件事能不能交给智能体”做成一个可以亲手验证的产品。最近在做两个 Agent。一个从项目记录里整理客户跟进事项，另一个在会议之间帮人留出专注时间。

[和我的数字分身聊聊](https://lucas-xing.lucasxing.chatgpt.site/)　·　[体验 Agent Desk](https://lucasxing1.github.io/agent-desk/)　·　[阅读源码](https://github.com/lucasxing1/agent-desk)

## 先试一个常见的意外

[刚排好的学习时间，突然被临时会议占了。](https://lucasxing1.github.io/agent-desk/resume.html) 点「暂存这次任务」，刷新后选择临时会议，再恢复任务。你能看到助理重新检查空档，把 10:00 的建议调整到 15:00，并等你再次确认。在另一个标签页恢复同一任务，旧版建议就失效了。[我是怎么处理任务恢复和重复确认的](https://github.com/lucasxing1/agent-desk/blob/main/RESUME.md)

## 还有三个可以动手改的地方

| 你可以动手改什么 | 看它如何处理 | 看实现 |
| --- | --- | --- |
| [数字员工](https://lucasxing1.github.io/agent-desk/#work) · 删掉一位负责人 | 定位到缺信息的记录，暂停起草跟进邮件 | [来源校验](https://github.com/lucasxing1/agent-desk/blob/main/docs/tasks.mjs) |
| [Personal Agent](https://lucasxing1.github.io/agent-desk/#personal) · 给会议前后各留十分钟 | 重新找出 45 分钟的空档，由你决定是否记住偏好 | [工具调用与确认](https://github.com/lucasxing1/agent-desk/blob/main/docs/runtime.mjs) |
| [模型回放](https://lucasxing1.github.io/agent-desk/#replay) · 打开第六个案例 | 小模型把水果沙拉交给日程助理，程序在读取日程前拦截 | [运行记录](https://github.com/lucasxing1/agent-desk/blob/main/docs/replay.json) |

网页默认运行本地规则。回放记录来自 Qwen3-0.6B 在六个虚构任务上的实际选择。你可以在自己的电脑上[接入模型](https://github.com/lucasxing1/agent-desk#run-it)，修改任务、查看每步结果。

## 最近一次调试

[同一个请求，换一下工具顺序会怎样？](https://lucasxing1.github.io/agent-desk/study.html#A02) 我在 24 条模拟任务上测试了全部 6 种排列。原版工具说明下，18 条任务的模型选择会随位置变化。你可以切换说明，看到哪些误选减少了，又有哪些正常任务被多问了一次。

另一组测试里，我发现助理有时会先读日程再判断任务是否能做。把检查放到调用前，8 个已知反例里，提前读取模拟日程从 4 次降到 0 次。[看两轮模型记录与修复前后的测试](https://github.com/lucasxing1/agent-desk/blob/main/EVALUATION.md)。

## 我怎么做 Agent 产品

- [AI Agent Product Handbook](https://github.com/lucasxing1/AI-Agent-Product-Handbook)　拆解用户任务、工具边界和人工介入时机。
- [AI PM Delivery Kit](https://github.com/lucasxing1/ai-pm-delivery-kit)　把需求评审、实现、评测和发布检查写成 5 个技能及 4 个 Python 工具。
- [AI DRI Playbook](https://github.com/lucasxing1/AI-DRI-Playbook)　从验证需求到跟踪实际使用，记录负责人如何做取舍。

---

### English

I’m Lucas, an AI product manager and full-stack agent developer. I build digital coworkers and personal agents, with a focus on tool use, memory, human review and failure analysis.

Try [resuming an interrupted task](https://lucasxing1.github.io/agent-desk/resume.html?lang=en) after a new meeting takes the original time slot. You can also change a source record or a calendar preference in [Agent Desk](https://lucasxing1.github.io/agent-desk/). The [design notes](https://github.com/lucasxing1/agent-desk/blob/main/DESIGN.md) explain a real routing error on a synthetic task and how a separate check caught it. The [interactive study](https://lucasxing1.github.io/agent-desk/study.html) shows how changing option order affected the model on 24 synthetic tasks. For a guided introduction, [meet my digital twin](https://lucas-xing.lucasxing.chatgpt.site/?lang=en).
