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
  size: 11pt,
  // 标题颜色
  theme-color: theme-color,
  // 控制纸张的边距
  margin: (
    top: 1.5cm,
    bottom: 2cm,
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
  *在职岗位*:~~广告算法工程师

  // #h(0.5em)  #fa-tensorflow TensorFlow 
  *主要职责*:~主要参与京东站外广告智能出价策略优化、广告投放Agent建设及智能优惠券建设，重点提升站外广告消耗规模、平台流量变现效率及广告主投放效果。熟练使用Python/SQL编程语言，熟练使用Spark/Hive大数据计算处理框架，熟悉TensorFlow/Pytorch深度学习框架。2025年度绩效A, 获优秀新人奖。
]

#let faSCU = origin_icon("icons/fa-scu.svg")
#let faECNU = origin_icon("icons/fa-ecnu.svg")
== #fa-graduation-cap 教育背景

#sidebar(with-line: true, side-width: 17%)[2022.09-2025.06][
  #faECNU *华东师范大学*#h(1em)数据科学与工程学院#h(1em)电子信息#h(1em)GPA: 3.69/4.0#h(1em)Rank: 12/95
]
//#h(1em)GPA: 3.69 / 4.0  #h(2em)Rank：12/95
#sidebar(with-line: true, side-width: 17%)[2018.09-2022.06][
  #faSCU *四川大学*#h(2em)计算机学院#h(2em)计算机科学与技术#h(1em)GPA: 3.63/4.0#h(1em)Rank: 6/22
]
//#h(3.8em)GPA: 3.63 / 4.0   #h(3em)Rank：6/22

== #fa-code 工作经历
#item(
  [#fa-jd *京东零售-站外广告部-站外广告研发部*],
  [ 算法工程师 ],
  date[ 2025 年 06 月 - 至今]
)
*tCPA广告智能出价算法优化*
#tech[
1. 出价算法，这个点主要把该场景出价业务讲清楚
2. 生成式出价能力升级，这个点主要突出生成式技术的应用
3. 在什么背景下，取得了什么收益，收益来源是什么
]


*广告投放Agent建设*
#tech[
1. 搭建站外中间页广告投放Agent，Planner-Optimizer-Inspector的多智能体架构
2. Agent广告基建能力搭建：
3. Agent智能化升级：RSI
4. 投放规模达到150w/d，占整体预算的30%
]

*站外智能优惠券（QCPX）能力建设*
#tech[
1. tCPA广告QCPX能力建设
2. 中间页广告一跳券能力建设
3. 整体收益
]
// 开屏广告具有独占式、强曝光的特点，能够有效保证电商广告曝光量，是品牌广告重要的投放形式。针对电商广告创意生命周期短、更新快、冷启动严重等问题，升级创意优选算法，提高开屏广告点击率，促进站内引流与转化效果。
// - #tech[站外开屏广告点击稀疏、流量不稳定，模型难以进行精准人货匹配；利用
// 用户站内跨域点击行为扩充正样本缓解点击稀疏问题，并过滤与外投场景不匹配商品，缩小训练与线上推理的数据分布差异，提升外投场景CTR预估准度]
// - #tech[站外广告媒体异质性明显，流量质量、流量意图等差异较大，导致模型跨媒体预估偏差较大；构建媒体与用户、商品交叉特征，在DIN基础上，新增媒体偏置校正分支，学习跨媒体预估偏差，GAUC+0.42%，AB实验点击+2.35%，点击率+1.52%]
// - #tech[单品模板对投放效果而言至关重要，借助LLM多模态理解能力将模版利益点、色彩、布局等内容信息转成离散语义特征，补充ID-based DLRM缺失的语义信息，提升模型预估校准度，GAUC+0.61%，AUC+0.50%]


// - #tech[针对站外不可识别设备，通过微调ResNet50构建视觉感知排序模型(VARM)，采用List-wise与Point-wise损失函数训练学习与点击率正相关的视觉特征；与随机轮播策略相比，基于VARM的创意优选策略sCTR+2.0%]
// - #tech[为避免确定性优选导致次优效果，构建VARM+Bandit两阶段E&E算法，利用视觉先验初始化汤普森采样的Beta分布参数，基于在线点击反馈实时更新后验，以实现探索与利用的平衡；该策略相较于plain-VARM优选策略sCTR+1.3%]
// - #tech[针对素材曝光稀疏导致的低效探索问题，设计分层混合探索策略，根据创意曝光量动态调节视觉先验与实时反馈权重比例]



// *落地页商品推荐优化*：一跳落地页承接站外移动端全集流量（含大量匿名/低意图用户），用户识别率不足、行为信号稀疏，传统协同过滤推荐效果差。针对"可识别/不可识别"用户进行双路策略改造，结合 CTR 预估模型升级，*落地页内整体首屏点击率+3.11%，成交GMV+1.26%*

// - #tech[升级双塔 CTR 预估模型 *CMCD*（Context-MLP Complex-DIN）：*流量塔*以浅层 MLP 提取开屏场景表征（时段/媒体/广告位），*人货塔*基于 DIN 建模人货高阶交互，Cross-Attention 融合两路表征；线上 gAUC +0.55%（0.785→0.790）]
// - #tech[*可识别用户*：基于站内历史浏览、加购行为序列强化重定向召回，动态提升重定向 SKU 排序权重；重定向 SKU 首屏推荐率从 7% 升至 15%，首屏点击率 +3.74%（3.28%→3.40%）]
// - #tech[*不可识别用户*：整合头媒回传的用户画像数据，基于标签相似度聚类映射至站内人群，构建站外人群标签体系，覆盖60%+无pin设备；针对剩余无pin设备采用广告位轮播等兜底策略，实现全量无pin用户覆盖]

== #fa-building-columns 实习经历
#item(
  [#fa-ant *蚂蚁集团-信贷事业群-风控模型组*],
  [ 算法实习生 ],
  date[ 2024 年 06 月 – 2024 年 09 月 ]
)
#tech[
  1. 为提升花呗贷前违约概率二分类模型性能，以花呗贷中数据作为源域样本进行预训练；微调阶段使用源域和目标域数据，最小化域间MMD，同时基于信息熵引入可迁移性门控网络，缓解负迁移现象。
  2. 相较于树模型，*AUC+0.56%，KS+0.92%。风险持平情况下，花呗大盘新客准入率提升0.5%*。
  ]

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

#tech[
  1. 为优化网页搜索结果排序效果，通过解析网页html生成DOM树，基于GNN构建结构感知的网页质量预估模型，产出网页质量分。*离线AUC+2.81%，PNR指标（衡量模型标注与人工标注一致性）+1.04%*。
  2. 为充分挖掘异构网络信息，提出双层级异构图注意力网络HetCAN, 增强Graph中节点级和特征级高阶信息交互。在节点分类、链路预测公开数据集上达到SOTA, 以*一作身份发表CCF B类会议论文一篇*。
]



== #faPaper 科研成果
*HetCAN: A Heterogeneous Graph Cascade Attention Network with Dual-Level Awareness*~~~~~~~~~ECML'24

#tech[*Zeyuan Zhao*, Qingqing Ge, Anfeng Cheng, Yiding Liu, Xiang Li, Shuaiqiang Wang, Dawei Yin]

#v(0.5em)
*PSP: Pre-Training and Structure Prompt Tuning for Graph Neural Networks* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ECML'24

#tech[ Qingqing Ge, *Zeyuan Zhao*, Yiding Liu, Xiang Li, Shuaiqiang Wang, Dawei Yin]

// #v(0.5em)
// *Probabilistic Graphical Model for Robust Graph Neural Networks against Noisy Labels* #h(3.2em) *AAAI-2025 Accepted* (CCF A)

// Qingqing Ge, Jianxiang Yu, *Zeyuan Zhao*, Xiang Li

== #fa-award 获奖情况
*奖学金*:#h(0.5em)研究生国家奖学金、华东师范大学学业奖学金、四川大学单项一等奖学金

// *学科竞赛*：全国大学生算法与编程挑战赛金奖(2021)、全国大学生数学建模大赛省三等奖(2019)

*荣誉称号*:#h(0.5em)华东师范大学优秀毕业生、华东师范大学优秀学生、四川大学优秀共青团员




