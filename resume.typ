#import "template.typ": *

// 主题颜色
#let theme-color = rgb("#26267d")
#let icon = icon.with(fill: theme-color)
#let ant-icon = icon.with(fill: rgb("#1f62eb"))

// 设置图标, 来源: https://fontawesome.com/icons/
#let fa-award = icon("icons/fa-award.svg")
#let fa-building-columns = icon("icons/fa-building-columns.svg")
#let fa-code = icon("icons/fa-code.svg")
#let fa-envelope = icon("icons/fa-envelope.svg")
#let fa-github = icon("icons/fa-github.svg")
#let fa-graduation-cap = icon("icons/fa-graduation-cap.svg")
#let fa-birth = icon("icons/fa-birth.svg")
#let fa-linux = icon("icons/fa-linux.svg")
#let fa-phone = icon("icons/fa-phone.svg")
#let fa-windows = icon("icons/fa-windows.svg")
#let fa-wrench = icon("icons/fa-wrench.svg")
#let fa-work = icon("icons/fa-work.svg")
// #let fa-linkedin = icon("icons/fa-linkedin.svg")
// #let faMacOS = icon("icons/fa-macos.svg")
#let fa-ant = ant-icon("icons/fa-antgroup.svg")
#let fa-jd = jd_icon("icons/fa-jd.svg")
#let faBaidu = origin_icon("icons/fa-baidu.svg")
#let faGTJA = origin_icon("icons/fa-gtja.svg")
// #let faSCU = icon("icons/fa-scu.svg")
// #let faECNU = icon("icons/fa-ecnu.svg")
// #let faNUS = icon("icons/fa-nus-3.svg")
#let faPaper = origin_icon("icons/fa-paper.svg")
#let fa-pytorch = icon("icons/fa-pytorch.svg")
#let fa-tensorflow = icon("icons/fa-tensorflow.svg")
// #let faMXNet = icon("icons/fa-MxNet.svg")
// 设置简历选项与头部
#show: resume.with(
  // 字体和基准大小
  size: 10pt,
  // 标题颜色
  theme-color: theme-color,
  // 控制纸张的边距
  margin: (
    top: 1cm,
    bottom: 1cm,
    left: 1.5cm,
    right: 1.5cm,
  ),

  // 如果需要姓名及联系信息居中, 请删除下面关于头像的三行参数, 并取消header-center的注释
  //header-center: true,

  // 如果不需要头像, 则将下面三行的参数注释或删除
  photograph: "photo2.jpg",
  photograph-width: 6em,
  gutter-width: 6em,
)[
  = 赵泽源

  #info(
    color: theme-color,
    (
      icon: fa-birth,
      content: "2000-11-03",
    ),
    (
      icon: fa-phone,
      content: "(+86) 153-8833-1889",
    ),
    (
      icon: fa-envelope,
      content: "zeyuanzhao@foxmail.com",
      link: "mailto:zeyuanzhao@foxmail.com",
    ),
    // (
    //   icon: fa-github,
    //   content: "github.com/liming-dev",
    //   link: "https://github.com/liming-dev",
    // ),
  )
][
  
  // 研究方向: #h(0.5em)图数据挖掘#h(0.5em)·#h(0.5em)图神经网络

  // 编程语言: #h(0.5em)Python#h(0.5em)·#h(0.5em)SQL
// 开发平台: #faLinux *Linux*#h(0.5em)·#h(0.5em)#faMacOS *MacOS*
  // *在职岗位*:~~广告算法工程师

  // #h(0.5em)  #fa-tensorflow TensorFlow 
  *主要职责*:~#text(9.5pt)[参与京东站外广告投放Agent建设、广告智能出价算法优化及智能优惠券建设，提升站外广告消耗规模、平台流量变现效率及广告主投放效果。熟练使用Spark/Hive大数据计算处理框架，熟悉TensorFlow/Pytorch深度学习框架。2025年度绩效A, 获广告产研部优秀新人奖。]
]

#let faSCU = origin_icon("icons/fa-scu.svg")
#let faECNU = origin_icon("icons/fa-ecnu.svg")
== #fa-graduation-cap 教育经历
#sidebar(with-line: true, side-width: 17%)[2022.09-2025.06][
  #faECNU *华东师范大学*#h(1em)数据科学与工程学院#h(1em)电子信息#h(1em)GPA: 3.69/4.0#h(1em)Rank: 12/95
]
//#h(1em)GPA: 3.69 / 4.0  #h(2em)Rank：12/95
#sidebar(with-line: true, side-width: 17%)[2018.09-2022.06][
  #faSCU *四川大学*#h(2em)计算机学院#h(2em)计算机科学与技术#h(1em)GPA: 3.63/4.0#h(1em)Rank: 6/22
]
//#h(3.8em)GPA: 3.63 / 4.0   #h(3em)Rank：6/22

== #fa-code 工作内容
#item(
  [#fa-jd *京东集团-平台营销中心-广告产研部*],
  [ 算法工程师 ],
  date[ 2025 年 06 月 – 至今 ]
)
#text(9.5pt)[*广告投放Agent基建决策优化*]
#tech[
  #text(9pt)[
广告投放Agent由基建规划模块（Planner）对广告单元进行新建、复制、暂停等操作，实现广告基建新陈代谢。现有的Planner基于pKPI模型+LP规划机制，易受数据延迟、预估偏差等影响而产出错误动作，导致主力/潜力单元关停、消耗不置信单元被大量复制等问题，造成平台消耗规模和广告主ROI受损。
1. 引入LLM-based审核机制，通过Context Engineering补充业务经验和专家知识，对LP产出动作进行审核，提升基建动作的决策质量。构建离线rule-based评估机制提升Good保留率及Bad规避率，完善rule库提升Review机制的场景覆盖度。
2. 针对全量Context干扰审核任务及Token消耗激增问题，实现Action-aware机制动态加载上下文，提升上下文信息与不同动作侧重点的相关性，降低弱相关信息对任务执行的干扰，决策准确率+6.20pp、Good留存率+4.76%、Bad规避率+11.11%，单次任务执行Token消耗量-22%。
3. 线上A/B实验消耗+5.56%、收益率+3.20%、广告主ROI+0.68%，Action-aware机制已全量上线。站外投放Agent近一月收益率高于人工投手5%，目前已应用于字节、腾讯、快手三大头媒，日均消耗规模超200w，覆盖人工预算约1/3。
]
]

#text(9.5pt)[*生成式联合决策模型优化*]
#tech[
#text(9pt)[
站外tCPA广告投放旨在预算与成本约束下最大化广告价值（ADV），其中播控策略负责预算消耗节奏控制，出价策略负责竞价强度优化。现有播控与出价策略独立决策，缺乏统一的投放归因与动作协同，易出现限流与提价相互对冲、限流与压价重复调控等问题，导致短时爆量、成本达成率下降及高价值流量损失。
1. 针对相似投放表现下的问题归因困难及不同生命周期单元决策同质化问题，引入LLM-based投放诊断机制，融合市场竞价环境、单元历史表现及投放链路信息，结合单元生命周期进行差异化归因，识别投放瓶颈，生成播控与出价的调控方向及力度建议，为下游联合决策模型提供统一的状态理解与策略指导。
2. 将统一出价系数分解为基准出价系数与播控系数的乘积，基于双分支Decision Transformer（DT）联合预测两项系数。两分支均以未来投放价值为目标，播控分支额外考虑实际消耗与计划消耗的偏差。将LLM生成的单元摘要及各分支策略建议编码为语义Token，融合诊断信息与历史投放轨迹，并引入方向一致性损失，惩罚与建议方向相反的系数调整。
3. 线上A/B实验曝光+4.7%、点击+4.5%，拿量能力提升，消耗+6.1%，T+1成交GMV+6.8%、T+1广告主ROI+0.73%，兼顾平台财收与广告主效率提升，同时广告单元严格达成占比+0.82pp、超成本占比-0.87pp、短时爆量消耗占比-3.06pp。目前已在站外tCPA广告全量上线。
]
]

// #pagebreak(weak: true)
== #fa-building-columns 实习经历
#item(
  [#fa-ant *蚂蚁集团-信贷事业群-风控模型组*],
  [ 算法实习生 ],
  date[ 2024 年 06 月 – 2024 年 09 月 ]
)
// #tech[
//   1. 为提升花呗贷前违约概率二分类模型性能，以花呗贷中数据作为源域样本进行预训练；微调阶段使用源域和目标域数据，最小化域间MMD，同时基于信息熵引入可迁移性门控网络，缓解负迁移现象。
//   2. 相较于树模型，*AUC+0.56%，KS+0.92%。风险持平情况下，花呗大盘新客准入率提升0.5%*。
//   ]
// #item(
//   [#faGTJA *国泰君安证券-数据资产运营部*],
//   [ *算法实习生* ],
//   date[ 2024 年 05 月 – 2024 年 09 月 ]
// )

#item(
  [#faBaidu *百度-搜索策略部-基础搜索策略组*],
  [ 算法实习生 ],
  date[ 2023 年 06 月 – 2023 年 10 月 ]
)

// #tech[
//   1. 为优化网页搜索结果排序效果，通过解析网页html生成DOM树，基于GNN构建结构感知的网页质量预估模型，产出网页质量分。*离线AUC+2.81%，PNR指标（衡量模型标注与人工标注一致性）+1.04%*。
//   2. 为充分挖掘异构网络信息，提出双层级异构图注意力网络HetCAN, 增强Graph中节点级和特征级高阶信息交互。在节点分类、链路预测公开数据集上达到SOTA, 以*一作身份发表CCF B类会议论文一篇*。
// ]



== #faPaper 科研成果
#text(9pt)[AdCoEvo: A Co-Evolving Multi-Agent Advertising Delivery System]#h(1fr)#text(9pt)[WWW'27 在投]

#text(9pt)[HetCAN: A Heterogeneous Graph Cascade Attention Network with Dual-Level Awareness]#h(1fr)#text(9pt)[ECML'24 接收]

// #tech[*Zeyuan Zhao*, Qingqing Ge, Anfeng Cheng, Yiding Liu, Xiang Li, Shuaiqiang Wang, Dawei Yin]

// #v(0.5em)
#text(9pt)[PSP: Pre-Training and Structure Prompt Tuning for Graph Neural Networks]#h(1fr)#text(9pt)[ECML'24 接收]

// #tech[ Qingqing Ge, *Zeyuan Zhao*, Yiding Liu, Xiang Li, Shuaiqiang Wang, Dawei Yin]

// #v(0.5em)
// *Probabilistic Graphical Model for Robust Graph Neural Networks against Noisy Labels* #h(3.2em) *AAAI-2025 Accepted* (CCF A)

// Qingqing Ge, Jianxiang Yu, *Zeyuan Zhao*, Xiang Li

== #fa-award 获奖情况
*奖学金*:#h(0.5em)研究生国家奖学金、华东师范大学学业奖学金、四川大学单项一等奖学金

// *学科竞赛*：全国大学生算法与编程挑战赛金奖(2021)、全国大学生数学建模大赛省三等奖(2019)

*荣誉称号*:#h(0.5em)京东广告产研优秀新人奖、华东师范大学优秀毕业生、华东师范大学优秀学生、四川大学优秀共青团员




