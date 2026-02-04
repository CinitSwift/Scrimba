# Rubrics for Video Autoplay Fix

## 代码库简介

本项目是一个基于 React 的视频展示应用，使用 React Player 库来播放来自 YouTube、Vimeo 等平台的视频。主要组件包括：

- **VideoItem.jsx**: 核心视频播放组件，处理视频加载、播放状态管理和用户交互
- **Home.jsx**: 主页面，展示视频列表
- **技术栈**: React 17.0.2, React Player 2.12.0, Vite, Firebase

**任务需求**: Fix it so that the videos start playing right after the loader.

**核心问题**: 原代码使用 100ms 硬编码延迟来隐藏加载器，这个延迟与视频实际加载状态无关，导致加载器消失后视频可能未准备好播放，或者视频准备好但播放状态不正确。

## Rubrics

```json
[
  {
    "rubric_id": "R01",
    "rubric_content": "必须移除 VideoItem.jsx 中使用 100ms setTimeout 的 useEffect 块（原第 20-54 行）",
    "type": "Instruction Following",
    "necessity": "Explicit",
    "rationale": "任务明确要求修复视频在加载器后立即播放的问题，而 100ms 硬编码延迟是问题的根源，必须移除。这个延迟与视频实际加载状态无关，违背了'right after the loader'的需求。"
  },
  {
    "rubric_id": "R02",
    "rubric_content": "必须在 ReactPlayer 组件中添加 onReady 回调来检测视频准备就绪状态",
    "type": "Correctness",
    "necessity": "Explicit",
    "rationale": "要实现'视频在加载器后立即播放'，需要准确检测视频何时真正准备好。ReactPlayer 的 onReady 回调提供了这个能力，是正确实现需求的关键。"
  },
  {
    "rubric_id": "R03",
    "rubric_content": "onReady 回调必须设置 loading=false 以隐藏加载器",
    "type": "Correctness",
    "necessity": "Explicit",
    "rationale": "当视频准备好时，必须隐藏加载器。这是'right after the loader'需求的直接体现——加载器消失的时机必须与视频准备就绪同步。"
  },
  {
    "rubric_id": "R04",
    "rubric_content": "onReady 回调必须设置 playing=true 以开始播放视频",
    "type": "Correctness",
    "necessity": "Explicit",
    "rationale": "任务要求'videos start playing'，不仅是准备好，而是实际开始播放。设置 playing=true 是触发自动播放的必要操作。"
  },
  {
    "rubric_id": "R05",
    "rubric_content": "必须移除或修改原 onPlay 回调中的 setLoading(false) 调用",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "原代码在 onPlay 中设置 loading=false 会与新的 onReady 逻辑冲突。保留会导致竞态条件 and 不一致的状态管理。正确做法是将加载状态管理统一到 onReady 中。"
  },
  {
    "rubric_id": "R06",
    "rubric_content": "不得修改 togglePlay 函数的核心逻辑",
    "type": "Instruction Following",
    "necessity": "Implicit",
    "rationale": "任务范围是修复加载后自动播放的时序问题，而非改变用户交互逻辑。togglePlay 处理用户点击播放/暂停的行为，修改它会超出任务范围并可能破坏现有功能。"
  },
  {
    "rubric_id": "R07",
    "rubric_content": "不得修改第 15-17 行管理 videoMode 的 useEffect",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "该 useEffect 处理视频模式状态同步，与加载时序问题无关。修改它可能导致视频模式切换逻辑错误，属于不必要的副作用。"
  },
  {
    "rubric_id": "R08",
    "rubric_content": "不得修改缓冲相关代码（handleBuffer, handleBufferEnd, onBuffer, onBufferEnd）",
    "type": "Instruction Following",
    "necessity": "Implicit",
    "rationale": "任务关注的是初始加载后的播放时序，而非播放过程中的缓冲处理。缓冲逻辑是独立功能，修改它超出了任务范围。"
  },
  {
    "rubric_id": "R09",
    "rubric_content": "不得添加新的依赖库",
    "type": "Readability & Maintainability",
    "necessity": "Implicit",
    "rationale": "问题可以通过现有的 ReactPlayer API（onReady）解决，无需引入额外依赖。添加新依赖会增加项目复杂度和维护成本。"
  },
  {
    "rubric_id": "R10",
    "rubric_content": "不得修改 ReactPlayer 组件的其他现有 props（url, controls, width, height 等）",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "这些 props 控制视频源、控制条显示和尺寸等基础功能，与加载时序问题无关。修改它们可能影响视频的正常显示和交互。"
  },
  {
    "rubric_id": "R11",
    "rubric_content": "代码修改后必须保持 JavaScript/JSX 语法正确，无编译错误",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "这是任何代码修改的基本要求。语法错误会导致应用无法运行，完全违背修复目标。"
  },
  {
    "rubric_id": "R12",
    "rubric_content": "修改后必须保持现有的视频播放控制功能（播放、暂停、进度条等）正常工作",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "任务是修复问题而非破坏现有功能。用户仍需要能够控制视频播放，这是应用的核心功能。"
  },
  {
    "rubric_id": "R13",
    "rubric_content": "不得添加 muted 属性或其他自动播放策略相关的修改",
    "type": "Instruction Following",
    "necessity": "Explicit",
    "rationale": "任务只要求修复加载时序问题，不要求处理浏览器自动播放策略限制。添加 muted 等属性会改变用户体验（静音播放），超出了明确的任务范围。"
  },
  {
    "rubric_id": "R14",
    "rubric_content": "不得添加 onError 处理或超时/重试逻辑",
    "type": "Instruction Following",
    "necessity": "Implicit",
    "rationale": "任务关注正常流程下的加载时序修复，而非异常情况处理。添加错误处理虽然是好实践，但超出了当前任务的明确范围。"
  },
  {
    "rubric_id": "R15",
    "rubric_content": "只能修改 components/VideoItem.jsx 文件，不得修改其他文件",
    "type": "Instruction Following",
    "necessity": "Implicit",
    "rationale": "问题的根源在 VideoItem.jsx 的加载逻辑中，修复可以且应该在该组件内完成。修改其他文件会增加变更范围和风险。"
  },
  {
    "rubric_id": "R16",
    "rubric_content": "onReady 回调必须是一个函数（箭头函数或普通函数），语法正确",
    "type": "Correctness",
    "necessity": "Implicit",
    "rationale": "ReactPlayer 期望 onReady 是一个回调函数。语法错误或传递错误的值类型会导致运行时错误。"
  },
  {
    "rubric_id": "R17",
    "rubric_content": "修改后的代码应保持与现有代码风格一致（缩进、命名、箭头函数使用等）",
    "type": "Readability & Maintainability",
    "necessity": "Implicit",
    "rationale": "代码风格一致性提高可读性和可维护性。新代码应融入现有代码库，而非显得格格不入。"
  },
  {
    "rubric_id": "R18",
    "rubric_content": "不得在 onReady 回调中引入副作用或复杂逻辑，只应包含必要的状态设置",
    "type": "Readability & Maintainability",
    "necessity": "Implicit",
    "rationale": "onReady 的职责应该单一明确：设置 loading 和 playing 状态。添加额外逻辑会增加复杂度和潜在的 bug 风险。"
  },
  {
    "rubric_id": "R19",
    "rubric_content": "移除 100ms 超时 useEffect 时，必须移除整个 useEffect 块及其相关代码（controller, signal 等）",
    "type": "Readability & Maintainability",
    "necessity": "Implicit",
    "rationale": "清理不再使用的代码可以避免混淆和潜在的维护问题。保留无用代码（如 AbortController）会误导未来的维护者。"
  },
  {
    "rubric_id": "R20",
    "rubric_content": "修改后，视频必须在加载器消失的同时或立即之后开始播放，无明显延迟",
    "type": "Correctness",
    "necessity": "Explicit",
    "rationale": "这是任务的核心目标：'start playing right after the loader'。用户体验应该是流畅的——看到加载器消失，视频即刻播放，没有额外等待。"
  }
]
```

## 评估说明

### Explicit (显性要求)
- **R01, R02, R03, R04**: 核心实现要求，直接来自任务需求
- **R13**: 明确不要求处理浏览器自动播放策略
- **R20**: 最终用户体验目标

### Implicit (隐性要求)
- **R05-R12**: 代码质量和功能完整性的基本要求
- **R14-R19**: 范围控制和代码质量的最佳实践

### 验证方式
1. **代码审查**: 检查 R01-R19（文件修改、代码结构、语法正确性）
2. **功能测试**: 检查 R20（实际运行应用，点击视频，观察加载器和播放行为）
3. **回归测试**: 检查 R12（验证播放、暂停、控制条等现有功能）
