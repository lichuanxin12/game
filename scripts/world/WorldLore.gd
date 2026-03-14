extends RefCounted
class_name WorldLore

const SLOT_PREFIX_POIS := [
	["HQ_", "Zone_Elite", "证券交易所大厦", "顶层办公室、暗池终端与最终清算都围绕这里。"],
	["Villa_", "Zone_Elite", "富人区球场/别墅", "维克多、温斯顿和上流名媛的秘密会谈区。"],
	["Club_", "Zone_Elite", "私人俱乐部", "上流社交、后巷交易和 VIP 密谈都在这里。"],
	["Police_", "Zone_Civic", "警察总部", "戈登与警队分裂的主现场。"],
	["TH_", "Zone_Civic", "市政厅/医院", "签协议、压政务、跑医疗配给都在这条线。"],
	["Comm_", "Zone_Commercial", "商业区", "报社、酒吧、电话亭和暗巷耳语集中在这里。"],
	["Clinic_", "Zone_Commercial", "克拉拉诊所", "地下诊所，Day 3 会演化为战地医院。"],
	["FC_", "Zone_Industrial", "海藻重工厂区", "工厂流水线、排污口、工头办公室和罢工前线。"],
	["FB_", "Zone_Docks", "码头兄弟会据点", "搬运、走私、武装和码头指挥中心。"],
	["Dock_", "Zone_Docks", "码头岸边", "撤离点、仓库装卸口与海边观察位。"],
	["Apt_", "Zone_Slum", "贫民公寓", "驱逐事件与安全屋冲突的起点。"],
	["Slum_", "Zone_Slum", "贫民区地下网络", "小巷、防空洞、地下室和错综巷道。"],
	["Bunker_", "Zone_Slum", "防空洞中枢", "平民路线的集会与战前指挥中心。"],
	["Sewer_", "Zone_Sewer", "下水道网络", "老皮特的生门与失败路线逃生口。"],
	["Utility_", "Zone_Utility", "基础设施控制点", "电网与城镇基础设施的物理杠杆。"],
	["Monument_", "Zone_Commercial", "中心广场", "张贴特刊、观察人群和煽动舆情的广场面。"],
	["Ruth_", "Zone_Commercial", "露丝酒吧", "黑白两道汇流的情报场。"],
	["Beach_", "Zone_Docks", "污染海滩", "老咸鱼收集排污证据的受害现场。"],
	["Family_", "Zone_Docks", "龟甲家族据点", "旧家族对抗资本吞并的残余核心。"],
	["Louise_", "Zone_Commercial", "露易丝住处", "调查记者整理证据和秘密碰头的地点。"],
	["Secret_", "Zone_Commercial", "地下广播点", "真相广播前的黑基站和隐藏电台。"],
]

const INTERACTABLE_POI_MAP := {
	"exchange_house": {
		"zone": "Zone_Elite",
		"label": "POI_HQ_Tower",
		"summary": "证券交易所大厦既是维克多的顶层办公室，也是 Day 3 的终局清算点。",
		"hooks": "维克多、塞拉斯、杰瑞、汤姆和莎拉的关键剧情都会回流到这里。",
	},
	"exchange_board": {
		"zone": "Zone_Elite",
		"label": "POI_HQ_Tower / 交易牌价前场",
		"summary": "交易牌价是玩家观察资本风向的街面锚点，汤姆和巴德的公开行为也围绕这片区域展开。",
		"hooks": "适合补充股价崩盘、广场围观和终局前人群聚集反馈。",
	},
	"news_center_1": {
		"zone": "Zone_Commercial",
		"label": "POI_News_Office",
		"summary": "报社负责印刷、公告栏和真相号外，是 JJ 与露易丝的主舞台。",
		"hooks": "可承接虚假利好、真相特刊和公告栏围观反应。",
	},
	"bar_8": {
		"zone": "Zone_Commercial",
		"label": "POI_Ruth_Bar",
		"summary": "露丝酒吧是全镇跨阶层情报节点，戈登、布鲁特斯和巴德都会在这里留下线索。",
		"hooks": "可承接秘密接头、酒吧驻唱和黑警赌博事件。",
	},
	"factory_2": {
		"zone": "Zone_Industrial",
		"label": "POI_SWC_Factory_Floor",
		"summary": "海藻重工车间是剥削、怠工与罢工的发生地，莎拉、伊格尼斯和格雷夫斯的冲突都从这里起势。",
		"hooks": "适合补充流水线低能量、罢工高台和排污口的动态状态。",
	},
	"factory_house": {
		"zone": "Zone_Industrial",
		"label": "POI_SWC_Admin_Office",
		"summary": "厂区宿舍一带与管理部路线相连，是工人休息、抱团与镇压后果回流的位置。",
		"hooks": "可补足工人收工、伤势回流和管理部安保切换。",
	},
	"foreman_desk": {
		"zone": "Zone_Industrial",
		"label": "POI_SWC_Admin_Office",
		"summary": "工头值台可映射为工头办公室/管理口，方便挂接格雷夫斯的压价与看监控逻辑。",
		"hooks": "适合绑定工头调度、安保抽调和工资克扣反馈。",
	},
	"capitalist_mansion_7": {
		"zone": "Zone_Elite",
		"label": "POI_Villa_Golf",
		"summary": "豪宅可以承接富人区高尔夫与别墅线，用来映射维克多、温斯顿和伊莎贝拉的私密会晤。",
		"hooks": "适合高尔夫会谈、别墅观景和股权协议线索。",
	},
	"slum_house": {
		"zone": "Zone_Slum",
		"label": "POI_Slum_Apt",
		"summary": "山坡租屋和贫民公寓线可映射为驱逐、收留和安全屋的起点。",
		"hooks": "适合挂镜子回血、驱逐余波、哈德森掩护和汤姆病情事件。",
	},
	"slum_9": {
		"zone": "Zone_Slum",
		"label": "POI_Slum_Apt",
		"summary": "贫民区房门可以共用廉价公寓路线，用于容纳驱逐事件与屋内庇护逻辑。",
		"hooks": "适合补驱逐、躲藏和邻里互助反馈。",
	},
	"slum_10": {
		"zone": "Zone_Slum",
		"label": "POI_Slum_Apt",
		"summary": "贫民公寓外侧同样属于 Day 1 冲突的主要场景。",
		"hooks": "适合承接哈德森、刀疤、伊丽丝和玩家的同步演出。",
	},
	"dock_labor": {
		"zone": "Zone_Docks",
		"label": "POI_Dock_Warehouse_7 / Harbor",
		"summary": "船坞工牌可以映射装卸平台、码头调度和兄弟会武装线。",
		"hooks": "适合接入搬运循环、封港和海关查封反馈。",
	},
	"harbor_broker": {
		"zone": "Zone_Docks",
		"label": "POI_Dock_Harbor",
		"summary": "运河耳报很适合承接港口情报、撤离点和走私耳语。",
		"hooks": "可补毒蛇观望、亚哈看海和码头逃离提示。",
	},
	"charity_board": {
		"zone": "Zone_Slum",
		"label": "POI_Slum_Alley / Soup_Kitchen",
		"summary": "山坡告示牌可以映射互助食堂、贫民互助和下水道支线入口。",
		"hooks": "适合接食物争抢、下水道钥匙与街坊任务链。",
	},
}

const NPC_DOCS := {
	"1": {"name": "维克多", "identity": "海藻资本 CEO", "day3": "起义爆发后锁在顶层，等待最终结算与清算。", "schedule": [
		[1, 2, "08:00", "12:00", "HQ_Victor_Desk", "LOOK_DOWN_WINDOW", "在证券交易所顶层办公室俯瞰小镇，关注 AMB 价格波动。"],
		[1, 2, "13:00", "17:00", "Villa_Golf_Hole_18", "GOLF_SWING_AND_TALK", "在富人区高尔夫球场与镇长温斯顿秘密会谈。"],
		[1, 2, "20:00", "24:00", "Club_VIP_Booth", "SOCIALIZE_ELEGANTLY", "出席高端派对，维持温文尔雅的慈善家假象。"],
		[3, 3, "00:00", "24:00", "HQ_Victor_Desk_Locked", "WAIT_FOR_END", "起义爆发，留在顶层等待最终的结算与清算。"],
	]},
	"2": {"name": "格雷夫斯", "identity": "海藻重工厂长", "day3": "工厂暴动时会躲进办公室安全屋，成为起义军的首要目标。", "schedule": [
		[1, 2, "08:00", "18:00", "FC_Manager_Balcony", "OVERSEE_WORKERS_WHIP", "站在工厂二楼环形阳台上监督流水线，偶尔辱骂工人。"],
		[1, 2, "18:00", "20:00", "FC_Office_Desk", "COUNT_MONEY", "在厂长办公室核算克扣的工人工资。"],
	]},
	"3": {"name": "伊丽丝", "identity": "房产经纪人", "day3": "当资本危机加深时会进一步加速全镇驱逐。", "schedule": [
		[1, 1, "08:00", "09:30", "Apt_Hudson_Door", "EVICT_TENANT", "带着刀疤在贫民窟公寓走廊暴力驱逐哈德森太太。"],
	]},
	"4": {"name": "塞拉斯", "identity": "首席操盘手", "day3": "正常线会在 Day 2 夜里车库逃亡前被刀疤清除。", "schedule": [
		[1, 1, "08:00", "08:05", "HQ_DarkPool_Terminal_A", "SEND_MESSAGE", "向精英玩家发送 PDA 短信，宣布账户被冻结。"],
		[1, 1, "08:05", "16:00", "HQ_DarkPool_Terminals", "TYPE_KEYBOARD_FRANTIC", "在交易终端进行高频操作。"],
		[2, 2, "22:00", "24:00", "HQ_Garage_Shadow", "LOOK_AROUND_PARANOID", "准备携带资金从车库逃亡。"],
	]},
	"5": {"name": "伊芙琳", "identity": "法律顾问", "day3": "暴动发生时会在安全屋疯狂销毁账本与卷宗。", "schedule": [
		[1, 2, "09:00", "11:00", "HQ_Legal_Desk", "ORGANIZE_DOCUMENTS_COLD", "起草霸王条款。"],
		[1, 2, "11:00", "14:00", "TH_Mayor_Office_Guest", "STAND_DICTATE", "向温斯顿施压，逼迫其签字。"],
		[1, 2, "15:00", "19:00", "Comm_Cafe_Window", "SIP_COFFEE_READ", "在公开场合展示精英的从容。"],
		[3, 3, "08:00", "24:00", "HQ_Lobby_Safe_Room", "SHRED_DOCUMENTS", "暴动发生时，在安全屋疯狂销毁账本。"],
	]},
	"6": {"name": "斯摩格", "identity": "煤烟处理主管", "day3": "罢工爆发后会害怕被清算，优先躲进安全屋。", "schedule": [
		[1, 3, "08:00", "14:00", "FC_Pollution_Outlet", "INSPECT_VALVES", "在工厂排污口假装检查，实则操控污染指数。"],
		[1, 3, "14:00", "19:00", "SN_Bob_Store_Door", "INTIMIDATE_AND_EXTORT", "在鲍勃便利店和酒吧门前徘徊，以环保检查为由敲诈。"],
		[1, 3, "19:00", "24:00", "Comm_Bar_VIP", "COUNT_DIRTY_MONEY", "在高档酒吧清点敲诈来的赃款。"],
	]},
	"7": {"name": "龟爷", "identity": "家族创始人/最后的家主", "day3": "在资本吞并压力下召集残党固守码头。", "schedule": [
		[1, 2, "08:00", "18:00", "FB_Dock_Command_Center", "STAND_AUTHORITATIVE", "在码头指挥中心不怒自威地站立。"],
		[1, 2, "18:00", "24:00", "Family_Mansion_Study", "STARE_AT_STOCK_TICKER", "在书房极其焦虑地盯着 TSL 股价。"],
	]},
	"8": {"name": "亚哈", "identity": "退伍老兵/走私者", "day3": "大暴动夜会在大厦外侧提供重火力支援。", "schedule": [
		[1, 2, "08:00", "17:00", "FB_Cargo_Start_01", "WORK_CARRY", "白天在码头搬运货物。"],
		[1, 2, "22:00", "03:00", "FB_Smuggle_Alley", "WAIT_FOR_TRADE", "夜间在黑市盲区等待走私交易。"],
		[3, 3, "20:00", "24:00", "HQ_Lobby_Gate_Outside_Flank", "FIRE_HEAVY_WEAPON", "暴乱时提供火力支援。"],
	]},
	"9": {"name": "布鲁特斯", "identity": "码头工头", "day3": "会带着码头兄弟会协助封锁物流线。", "schedule": [
		[1, 2, "08:00", "17:00", "FB_Dock_Command", "OVERSEE_WORKERS", "白天指挥码头搬运。"],
		[1, 2, "18:00", "22:00", "Comm_Bar_Counter", "DRINK_BEER", "在酒吧饮酒，接受玩家交互。"],
	]},
	"10": {"name": "老咸鱼", "identity": "渔民领袖 / 环境牺牲者", "day3": "若无人干预，会在镇政府门前进行绝望抗议，引爆平民怒火。", "schedule": [
		[1, 2, "05:00", "10:00", "Beach_Polluted_Edge", "GATHER_DEAD_FISH", "在污染海滩打捞死鱼，收集排污证据。"],
		[1, 2, "11:00", "16:00", "TH_Gate_Steps", "SIT_SILENTLY_PROTEST", "带着死鱼在镇政府门口静坐。"],
		[1, 2, "17:00", "20:00", "Clinic_Triage_Desk", "BEG_FOR_MEDICINE", "去克拉拉诊所求药或换情报。"],
	]},
	"11": {"name": "露丝夫人", "identity": "酒吧老板 / 信息情报枢纽", "day3": "一旦枪声失控，会锁死在酒吧金库里保命。", "schedule": [
		[1, 3, "14:00", "18:00", "Comm_Tavern_Backroom", "ORGANIZE_INTEL", "在酒吧后场整理白天收集的秘密。"],
		[1, 3, "18:00", "04:00", "Comm_Tavern_Bar", "TEND_BAR_AND_LISTEN", "在吧台擦拭酒杯，暗中窃听一切对话。"],
	]},
	"12": {"name": "刀疤", "identity": "黑帮打手 / 物理清算人", "day3": "会接管猎杀与防御任务，是最高威胁单体追杀 AI。", "schedule": [
		[1, 1, "08:00", "09:30", "Apt_Hudson_Door", "ASSIST_EVICTION", "随同伊丽丝进行物理威慑。"],
	]},
	"13": {"name": "毒蛇", "identity": "走私接头人 / 内奸", "day3": "局势失控后会先躲着变现，晚间再奔向码头撤离点。", "schedule": [
		[1, 2, "08:00", "12:00", "Comm_Phone_Booth_01", "WHISPER_IN_PHONE", "在商业中心电话亭不断拨打电话交换情报。"],
		[1, 2, "13:00", "18:00", "Dock_Entrance_Shadow", "LEAN_AND_WATCH", "在码头阴影处观察物流与查账进度。"],
		[1, 2, "19:00", "24:00", "Club_Back_Alley", "DEAL_SMUGGLE", "在俱乐部后巷处理非法物品或与内应碰头。"],
		[3, 3, "08:00", "18:00", "Comm_Center_Hideout", "CHECK_PDA_ANXIOUS", "躲在避难点疯狂操作暗池，试图最后变现。"],
		[3, 3, "19:00", "24:00", "Dock_Escape_Point", "READY_TO_RUN", "若资产变现成功，出现在码头撤离点。"],
	]},
	"14": {"name": "温斯顿", "identity": "镇长", "day3": "体制崩盘后会焦躁徘徊，最终成为资本与暴动的牺牲品。", "schedule": [
		[1, 3, "09:00", "13:00", "TH_Mayor_Office_Chair", "SIT_FATIGUED", "在市政厅办公桌前处理赤字账单。"],
		[1, 3, "13:00", "17:00", "Villa_Golf_Hole_18", "NOD_OBSEQUIOUSLY", "前往高尔夫球场与维克多会面，承受资本施压。"],
	]},
	"15": {"name": "戈登", "identity": "警察局长", "day3": "若工资与秩序双双崩盘，会让警队按兵不动。", "schedule": [
		[1, 2, "08:00", "17:00", "Police_HQ_Office", "SMOKE_STARE_MAP", "在办公室盯着小镇监控，显得极度疲惫。"],
		[1, 2, "18:00", "22:00", "Ruth_Bar_Corner", "DRINK_SOLITARY", "在露丝酒吧角落一个人喝酒，拒绝社交。"],
		[3, 3, "08:00", "19:00", "Police_Briefing_Room", "ARGUE_WITH_OFFICERS", "与里奥和巴恩斯争吵，试图压制警局内部的分裂。"],
		[3, 3, "20:00", "24:00", "Police_HQ_Window", "PASSIVE_STANDBY", "若条件触发，会指令警察部队在暴乱中按兵不动。"],
	]},
	"16": {"name": "里奥", "identity": "巡警", "day3": "政府破产或暴乱失控时会直接逃离小镇。", "schedule": [
		[1, 2, "08:00", "18:00", "TH_Gate", "PATROL_WALK", "执行跨区域治安巡逻。"],
	]},
	"17": {"name": "巴恩斯", "identity": "老油条警员 / 资本黑手", "day3": "会继续替资本清理现场，是黑警线的重要执行者。", "schedule": [
		[1, 2, "09:00", "14:00", "TH_Police_Desk_Hidden", "SLEEP_ON_JOB", "在警局角落摸鱼睡觉，无视平民报案。"],
		[1, 2, "14:00", "18:00", "Comm_Tavern_Gambling", "GAMBLE", "在露丝酒馆里赌博。"],
		[1, 2, "19:00", "02:00", "FC_Manager_Office", "SECRET_MEETING", "夜间出入工厂区找格雷夫斯领赏，或去伊芙琳住处交接脏活报告。"],
	]},
	"18": {"name": "万斯院长", "identity": "市立医院院长", "day3": "一旦暴动升级会抛下病人去停机坪等待撤离。", "schedule": [
		[1, 2, "09:00", "17:00", "TH_Hospital_Director_Room", "SIGN_PAPERS", "在豪华办公室签署医疗配给文件。"],
	]},
	"19": {"name": "克拉拉", "identity": "地下医生", "day3": "会把诊所撑到最后，除非精英路线强行封锁。", "schedule": [
		[1, 3, "00:00", "24:00", "Clinic_Triage_Desk", "MIX_MEDICINE", "绝不离开诊所。"],
	]},
	"20": {"name": "亚瑟", "identity": "龟甲家族长子", "day3": "被威胁与收割后会走向崩溃，是旧秩序瓦解的标志。", "schedule": [
		[1, 1, "09:00", "14:00", "TH_Mayor_Office_Corridor", "ARGUE_ANGRILY", "在市政厅走廊与镇长争吵，试图阻止资本收购。"],
		[1, 1, "15:00", "24:00", "Comm_Tavern_VIP", "DRINK_HEAVILY_DEPRESSED", "在老派酒馆喝闷酒。"],
		[2, 2, "10:00", "12:00", "Monument_Base", "STARE_AT_HQ", "绝望地盯着海藻大厦。"],
	]},
	"21": {"name": "菲奥娜", "identity": "政务秘书 / 隐藏引导者", "day3": "若没找到值得托付的人，会把罪证锁进地下室后悄然离开。", "schedule": [
		[1, 2, "08:00", "14:00", "TH_Mayor_Office_Desk", "TYPE_SILENTLY", "作为温斯顿的影子，沉默记录腐败会议。"],
		[1, 2, "14:00", "18:00", "TH_Archive_Room", "COPY_DOCUMENTS", "躲在档案室偷偷复印霸王条款。"],
		[1, 2, "19:00", "22:00", "Monument_Base_Shadow", "OBSERVE_CROWD", "站在广场阴影处寻找值得托付真相的人。"],
	]},
	"22": {"name": "杰杰", "identity": "报社主编", "day3": "会在清晨张贴揭露资本真相的最终版特刊。", "schedule": [
		[1, 2, "08:00", "16:00", "Comm_News_Office", "TYPE_TYPEWRITER", "在报社撰写新闻稿件。"],
		[1, 2, "16:00", "17:00", "Monument_Notice_Board", "PASTE_NEWSPAPER", "前往中心广场张贴《杰杰特刊》。"],
		[3, 3, "08:00", "12:00", "Monument_Notice_Board", "PASTE_RED_NEWSPAPER", "张贴揭露资本真相的最终版特刊。"],
	]},
	"23": {"name": "露易丝", "identity": "调查记者", "day3": "如果没有被捕，会在秘密广播点播出最终真相。", "schedule": [
		[1, 2, "08:00", "17:00", "Slum_Sewer_Outlet", "TAKE_PHOTO_SECRET", "在贫民窟排污口偷拍海藻重工违规证据。"],
		[1, 2, "18:00", "24:00", "Louise_Rent_Room", "WRITE_URGENT", "在简陋出租屋整理证据，或与菲奥娜秘密碰头。"],
		[3, 3, "08:00", "18:00", "Secret_Radio_Station", "PREPARE_BROADCAST", "在黑基站调试设备，准备最后播报。"],
		[3, 3, "19:00", "24:00", "Secret_Radio_Station", "TRUTH_BROADCAST", "若未被捕，向全镇播报海藻资本的真实罪行。"],
	]},
	"24": {"name": "马库斯", "identity": "商业区协管员", "day3": "如果被伊芙琳抛弃，会直接沦为弃子入狱。", "schedule": [
		[1, 2, "08:00", "12:00", "Comm_Street_Node1", "PATROL_WALK", "在商业区巡逻。"],
		[1, 2, "13:00", "18:00", "Comm_Dark_Alley_Bribe", "WAIT_FOR_BRIBE", "在暗巷停留，预留受贿交互槽位。"],
	]},
	"25": {"name": "鲍勃", "identity": "便利店老板", "day3": "暴动发生时会拉下卷帘门持枪躲在柜台下。", "schedule": [
		[1, 3, "00:00", "24:00", "SN_Bob_Register", "STORE_CLERK", "绝对静止在收银台后方。"],
	]},
	"26": {"name": "萨姆", "identity": "暗网黑客", "day3": "平时不移动，但会持续把金钱转换成武力与情报。", "schedule": [
		[1, 3, "00:00", "24:00", "Slum_Hidden_Server_Room", "HACKING_TERMINAL", "全天隐藏在机房操作暗池终端。"],
	]},
	"27": {"name": "伊格尼斯", "identity": "激进派煽动者", "day3": "会率先投掷燃烧瓶，引爆大暴动。", "schedule": [
		[1, 2, "08:00", "18:00", "FC_AssemblyLine_Slot_02", "WORK_ERRATIC", "在流水线暴躁工作，经常砸机器。"],
		[1, 2, "19:00", "24:00", "Slum_Alley_Shadow", "CRAFT_MOLOTOV", "在暗巷制作燃烧瓶。"],
	]},
	"28": {"name": "莎拉", "identity": "工厂女工/起义军领袖", "day3": "白天领罢工，夜里率领起义军冲击海藻大厦。", "schedule": [
		[1, 1, "08:00", "18:00", "FC_AssemblyLine_Slot_01", "WORK_HAMMER", "在压铸车间流水线工作。"],
		[1, 1, "21:00", "24:00", "Slum_Bunker_Podium", "SPEECH_UNDERGROUND", "在防空洞进行初步集会演讲。"],
		[2, 2, "08:00", "18:00", "FC_AssemblyLine_Slot_01", "WORK_SLOWDOWN", "带领工人怠工。"],
		[3, 3, "08:00", "15:00", "FC_Gate_Strike_Center", "LEAD_PROTEST", "在工厂门口领罢工堵门。"],
		[3, 3, "20:00", "24:00", "HQ_Lobby_Gate_Outside", "ASSAULT_BUILDING", "率领起义军冲击海藻大厦。"],
	]},
	"29": {"name": "汤姆", "identity": "绝望的失业工人/火种", "day3": "傍晚会在证券交易所门前自焚，成为不可逆暴动的标志。", "schedule": [
		[1, 2, "08:00", "12:00", "HQ_Lobby_Gate_Outside", "SIT_SILENTLY_PROTEST", "在证券交易所大楼门口静坐抗议。"],
		[1, 2, "13:00", "18:00", "TH_Hospital_Corridor", "BEG_FOR_MEDICINE", "在医院走廊苦苦哀求医生。"],
		[1, 2, "19:00", "06:00", "Slum_Apt_Hudson_Room", "COUGH_SEVERELY", "回到漏风隔间，由哈德森太太照顾，剧烈咳嗽。"],
	]},
	"30": {"name": "哈德森太太", "identity": "街坊互助网领袖 / 庇护者", "day3": "若社会张力失控会躲进防空洞祈祷，否则继续维系平民避风港。", "schedule": [
		[1, 1, "08:00", "09:30", "Apt_Hudson_Door", "CRY_EVICTED", "被伊丽丝驱逐，坐在地上哭泣。"],
		[1, 1, "10:00", "24:00", "Slum_Alley_Corner", "SIT_HOMELESS", "无家可归，流落街头。"],
		[2, 3, "09:00", "18:00", "Slum_Corridor_Slot", "SWEEP_ANIM", "如果被玩家救下，会恢复扫地日常。"],
		[2, 3, "18:00", "24:00", "Slum_Apt_302", "COOK_SOUP", "在屋内熬制救济汤。"],
	]},
	"31": {"name": "戴夫", "identity": "失业愤青/炸弹制造者", "day3": "张力爆表时会提前引爆炸弹，造成无差别伤亡。", "schedule": [
		[1, 3, "00:00", "24:00", "Slum_Deep_Basement", "CRAFT_EXPLOSIVES", "全天躲在地下室倒腾炸药。"],
	]},
	"32": {"name": "杰瑞", "identity": "企业财务/社畜", "day3": "会在连轴转后直接崩溃睡死在财务桌上。", "schedule": [
		[1, 2, "08:00", "24:00", "HQ_Finance_Desk", "WORK_EXHAUSTED", "在塞拉斯手下严重超负荷工作。"],
		[3, 3, "08:00", "20:00", "HQ_Finance_Desk", "SLEEP_ON_DESK", "由于连轴转，彻底崩溃在办公桌上睡着。"],
	]},
	"33": {"name": "妮娜", "identity": "社交名媛/模特", "day3": "可能在终局前泄露撤离密码或塞拉斯逃亡路线。", "schedule": [
		[1, 2, "10:00", "14:00", "Comm_Center", "SHOPPING_AND_MODELING", "出入商业中心，作为头版常客被拍照。"],
		[1, 2, "15:00", "19:00", "HQ_Guest_Room", "REST_BORED", "在海藻资本招待所休息，对资本挂件身份感到厌倦。"],
		[1, 2, "20:00", "24:00", "Club_VIP_Booth", "EAVESDROP_HIGH_LEVEL", "频繁出入高端派对，套取保命秘密。"],
	]},
	"34": {"name": "伊莎贝拉", "identity": "别墅区名媛/社交钥匙", "day3": "她掌握股权代持协议，是精英真结局的重要钥匙。", "schedule": [
		[1, 2, "12:00", "18:00", "Villa_Umbrella_Seat", "ENJOY_LUXURY", "在别墅区享受奢靡生活，从高处俯视贫民区。"],
		[1, 2, "19:00", "24:00", "Club_Hostess", "HOST_PARTY", "主持上流社会的派对。"],
	]},
	"35": {"name": "老皮特", "identity": "下水道清道夫 / 隐藏生门", "day3": "如果起义失败且玩家拿到钥匙，他会打开井盖救人。", "schedule": [
		[1, 3, "06:00", "18:00", "Slum_Sewer_Grate_01", "CLEAN_GRATE_ANIM", "在贫民窟各个下水道口缓慢移动清理。"],
		[1, 3, "18:00", "06:00", "Slum_Sewer_Deep", "SLEEP_ON_CARDBOARD", "睡在下水道深处。"],
	]},
	"36": {"name": "巴德", "identity": "流浪吉他手", "day3": "若露易丝被捕，会通过特定曲调向起义者传递撤离指令。", "schedule": [
		[1, 2, "09:00", "16:00", "HQ_Square_Center", "PLAY_GUITAR_METAPHOR", "在证券交易所广场弹奏带有隐喻的乐曲。"],
		[1, 2, "17:00", "24:00", "Ruth_Bar_Stage", "SING_STORY", "在酒吧弹唱关于小镇秘密的歌谣。"],
		[3, 3, "00:00", "24:00", "Slum_Alley_Entrance", "SIGNAL_RELAY", "通过特定曲调向起义者传递撤离指令。"],
	]},
}


static func npc_doc_for_ref(npc_ref: Variant, npc_name: String = "") -> Dictionary:
	var key := _normalize_npc_key(npc_ref)
	if not key.is_empty() and NPC_DOCS.has(key):
		return NPC_DOCS[key].duplicate(true)
	if not npc_name.is_empty():
		for value in NPC_DOCS.values():
			if str(value.get("name", "")) == npc_name:
				return value.duplicate(true)
	return {}


static func current_schedule_for_ref(npc_ref: Variant, day_value: int, clock_minutes: int, npc_name: String = "") -> Dictionary:
	var doc := npc_doc_for_ref(npc_ref, npc_name)
	if doc.is_empty():
		return {}
	for row in doc.get("schedule", []):
		if not _day_matches(day_value, int(row[0]), int(row[1])):
			continue
		var start_minutes := _parse_clock_to_minutes(str(row[2]))
		var end_minutes := _parse_clock_to_minutes(str(row[3]))
		if not _time_matches(clock_minutes, start_minutes, end_minutes):
			continue
		var slot_id := str(row[4])
		return {
			"time_range": "%s-%s" % [str(row[2]), str(row[3])],
			"slot_id": slot_id,
			"action": str(row[5]),
			"detail": str(row[6]),
			"poi": poi_doc_for_slot(slot_id),
		}
	return {}


static func route_outline_for_ref(npc_ref: Variant, npc_name: String = "") -> String:
	var doc := npc_doc_for_ref(npc_ref, npc_name)
	if doc.is_empty():
		return ""
	var labels: Array[String] = []
	for row in doc.get("schedule", []):
		var slot_id := str(row[4])
		var label := slot_label(slot_id)
		if not labels.has(label):
			labels.append(label)
		if labels.size() >= 3:
			break
	return " -> ".join(labels)


static func poi_doc_for_interactable(interactable_id: String, district_name: String = "", kind: String = "", title: String = "") -> Dictionary:
	if INTERACTABLE_POI_MAP.has(interactable_id):
		return INTERACTABLE_POI_MAP[interactable_id].duplicate(true)
	var zone := ""
	match district_name:
		"交易所":
			zone = "Zone_Elite"
		"工厂区":
			zone = "Zone_Industrial"
		"港口":
			zone = "Zone_Docks"
		"贫民街":
			zone = "Zone_Slum"
	if zone.is_empty():
		return {}
	var summary := "当前节点暂未做精确 POI 映射，但文档上它属于 %s 的一部分。" % zone
	if kind == "info":
		summary = "这里适合承接耳语、公告栏和舆情停留反应。"
	elif kind == "tasks":
		summary = "这里适合承接委托板、跑腿链和局部事件入口。"
	elif kind == "goods":
		summary = "这里适合承接物资争抢、涨价和排队反馈。"
	elif kind == "work":
		summary = "这里适合承接工牌、排班、罢工与产线反馈。"
	elif kind == "house":
		summary = "这里适合承接屋内安全、躲藏、会议与剧情同步锚点。"
	return {
		"zone": zone,
		"label": title if not title.is_empty() else interactable_id,
		"summary": summary,
		"hooks": "可以继续把具体 Slot、容量和 Day3 状态补到这里。",
	}


static func poi_doc_for_slot(slot_id: String) -> Dictionary:
	for row in SLOT_PREFIX_POIS:
		var prefix := str(row[0])
		if slot_id.begins_with(prefix):
			return {
				"zone": str(row[1]),
				"label": str(row[2]),
				"summary": str(row[3]),
			}
	return {}


static func slot_label(slot_id: String) -> String:
	var poi := poi_doc_for_slot(slot_id)
	if poi.is_empty():
		return slot_id
	return "%s (%s)" % [str(poi.get("label", slot_id)), slot_id]


static func _normalize_npc_key(npc_ref: Variant) -> String:
	var raw := str(npc_ref).strip_edges()
	if raw.is_empty():
		return ""
	if raw.begins_with("npc_"):
		raw = raw.trim_prefix("npc_")
	while raw.begins_with("0") and raw.length() > 1:
		raw = raw.substr(1)
	return raw


static func _day_matches(day_value: int, day_from: int, day_to: int) -> bool:
	return day_value >= day_from and day_value <= day_to


static func _time_matches(clock_minutes: int, start_minutes: int, end_minutes: int) -> bool:
	if start_minutes == end_minutes:
		return true
	if start_minutes < end_minutes:
		return clock_minutes >= start_minutes and clock_minutes < end_minutes
	return clock_minutes >= start_minutes or clock_minutes < end_minutes


static func _parse_clock_to_minutes(value: String) -> int:
	var parts := value.split(":")
	if parts.size() < 2:
		return 0
	return int(parts[0]) * 60 + int(parts[1])
