-- ============================================================
-- CSCATS 演示数据
-- 使用方式（按顺序执行，且仅在初始化时执行一次）：
--   1) mysql -uroot -p < sql/init.sql
--   2) mysql -uroot -p < sql/seed_competition.sql
--   3) mysql -uroot -p < sql/demo-data.sql
-- 内容：竞赛信息补全、102 名学生与技能画像、44 支招募队伍、通知/收藏/公告/申请/日志
-- 所有演示学生密码均为 123456
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

START TRANSACTION;

-- ---------------- 竞赛信息补全（主办方、时间、简介等） ----------------
UPDATE `competition` SET `short_name`='互联网+', `organizer`='教育部等十二部门', `official_url`='https://cy.ncss.cn/', `official_verified`=1, `signup_start`='2026-08-10 00:00:00', `signup_end`='2026-09-25 12:00:00', `contest_start`='2026-10-09 00:00:00', `contest_end`='2026-10-12 00:00:00', `description`='大赛设高教主赛道、“青年红色筑梦之旅”赛道、职教赛道、产业赛道，采用校级初赛、省级复赛、总决赛三级赛制。', `remark`=NULL WHERE `id`=1;
UPDATE `competition` SET `short_name`='挑战杯·学术', `organizer`='共青团中央、中国科协、教育部、中国社会科学院、全国学联', `official_url`='https://www.tiaozhanbei.net/', `official_verified`=1, `signup_start`='2027-02-27 00:00:00', `signup_end`='2027-04-13 00:00:00', `contest_start`='2027-05-04 00:00:00', `contest_end`='2027-05-07 00:00:00', `description`='挑战杯是“挑战杯”全国大学生系列科技学术竞赛的简称，由共青团中央、中国科协、教育部、中国社会科学院、全国学联共同主办的全国性大学生课外学术实践竞赛。', `remark`=NULL WHERE `id`=2;
UPDATE `competition` SET `short_name`='挑战杯·创业', `organizer`='共青团中央、中国科协、教育部、中国社会科学院、全国学联', `official_url`='https://www.tiaozhanbei.net/', `official_verified`=1, `signup_start`='2026-09-16 00:00:00', `signup_end`='2026-10-16 00:00:00', `contest_start`='2026-10-30 00:00:00', `contest_end`='2026-11-02 00:00:00', `description`='创业计划竞赛起源于美国，又称商业计划竞赛，要求参赛者组成优势互补的竞赛小组，提出一项具有市场前景的技术、产品或服务并完成完整、深入的创业计划。', `remark`=NULL WHERE `id`=3;
UPDATE `competition` SET `short_name`='ACM-ICPC', `organizer`='ICPC 基金会', `official_url`='https://icpc.global/', `official_verified`=1, `signup_start`='2027-02-19 00:00:00', `signup_end`='2027-03-21 00:00:00', `contest_start`='2027-04-04 00:00:00', `contest_end`='2027-04-09 00:00:00', `description`='国际大学生程序设计竞赛是面向大学生的算法程序设计竞赛，三人一队代表所在高校解决最贴近现实的问题，是历史最悠久、规模最大、最具声望的程序设计竞赛。', `remark`=NULL WHERE `id`=4;
UPDATE `competition` SET `short_name`='数模国赛', `organizer`='中国工业与应用数学学会', `official_url`='https://www.mcm.edu.cn/', `official_verified`=1, `signup_start`='2026-08-08 00:00:00', `signup_end`='2026-09-07 00:00:00', `contest_start`='2026-09-10 00:00:00', `contest_end`='2026-09-13 00:00:00', `description`='全国大学生数学建模竞赛创办于1992年，每年一届，是世界上规模最大的数学建模竞赛，2026年有1963所院校、89543队、26万多人报名参赛。', `remark`=NULL WHERE `id`=5;
UPDATE `competition` SET `short_name`='电子设计竞赛', `organizer`='教育部、工业和信息化部', `official_url`='https://www.nuedc-training.com.cn/', `official_verified`=1, `signup_start`='2027-04-20 00:00:00', `signup_end`='2027-06-04 00:00:00', `contest_start`='2027-06-25 00:00:00', `contest_end`='2027-06-28 00:00:00', `description`='全国大学生电子设计竞赛是教育部和工业和信息化部共同发起的大学生学科竞赛，自1994年创办以来，已成为中国规模最大、参赛范围最广、极具影响力的电子设计竞赛。', `remark`=NULL WHERE `id`=6;
UPDATE `competition` SET `short_name`='医学技能大赛', `organizer`='教育部', `official_url`='http://www.moe.gov.cn/srcsite/A08/moe_740/s3864/202101/t20210104_508666.html', `official_verified`=1, `signup_start`='2027-05-03 00:00:00', `signup_end`='2027-06-17 00:00:00', `contest_start`='2027-07-08 00:00:00', `contest_end`='2027-07-11 00:00:00', `description`='大赛服务大健康大卫生，坚持医德医术并重、中医西医并举、医疗护理协同、临床公卫融通，打造独具中国特色的高端医学教育赛事。', `remark`=NULL WHERE `id`=7;
UPDATE `competition` SET `short_name`='机械创新设计', `organizer`='全国大学生机械创新设计大赛组委会', `official_url`='https://umic.moocollege.com/', `official_verified`=1, `signup_start`='2026-06-03 00:00:00', `signup_end`='2026-07-03 00:00:00', `contest_start`='2026-07-17 00:00:00', `contest_end`='2026-07-20 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=8;
UPDATE `competition` SET `short_name`='结构设计竞赛', `organizer`='中国高等教育学会工程教育专业委员会、中国土木工程学会教育工作委员会', `official_url`='http://www.structurecontest.com/', `official_verified`=1, `signup_start`='2026-08-31 00:00:00', `signup_end`='2026-09-30 00:00:00', `contest_start`='2026-10-14 00:00:00', `contest_end`='2026-10-18 00:00:00', `description`='全国大学生结构设计竞赛分各省（市、自治区）分区赛和全国竞赛两个阶段进行，全国竞赛由高校轮流承办，每年10月中下旬举行。', `remark`=NULL WHERE `id`=9;
UPDATE `competition` SET `short_name`='大广赛', `organizer`='中国广告协会、中国传媒大学', `official_url`='https://www.sun-ada.net/', `official_verified`=1, `signup_start`='2026-05-10 00:00:00', `signup_end`='2026-06-12 00:00:00', `contest_start`='2026-06-26 00:00:00', `contest_end`='2026-06-29 00:00:00', `description`='全国大学生广告艺术大赛自2005年第1届至今，遵循“促进教改、启迪智慧、强化能力、提高素质、立德树人”的宗旨，已成功举办17届共18次赛事。', `remark`=NULL WHERE `id`=10;
UPDATE `competition` SET `short_name`='智能汽车竞赛', `organizer`='中国自动化学会', `official_url`='http://www.smartcarrace.com/', `official_verified`=1, `signup_start`='2026-05-21 00:00:00', `signup_end`='2026-06-20 00:00:00', `contest_start`='2026-08-21 00:00:00', `contest_end`='2026-08-23 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=11;
UPDATE `competition` SET `short_name`='电商三创赛', `organizer`='全国电子商务产教融合创新联盟、西安交通大学', `official_url`='http://www.3chuang.net/', `official_verified`=1, `signup_start`='2026-11-01 00:00:00', `signup_end`='2027-01-20 00:00:00', `contest_start`='2027-07-10 00:00:00', `contest_end`='2027-08-10 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=12;
UPDATE `competition` SET `short_name`='工程实践与创新', `organizer`='教育部工程训练教学指导委员会', `official_url`='http://www.gcxl.edu.cn/', `official_verified`=1, `signup_start`='2027-03-22 00:00:00', `signup_end`='2027-05-06 00:00:00', `contest_start`='2027-05-27 00:00:00', `contest_end`='2027-05-30 00:00:00', `description`='大赛以交叉融合工程创新育新质、立德树人强国建设勇担当为主题，面向“十五五”时期国家高质量发展需求，打造具有鲜明中国特色的工程实践与创新赛事。', `remark`=NULL WHERE `id`=13;
UPDATE `competition` SET `short_name`='物流设计大赛', `organizer`='中国物流与采购联合会', `official_url`='https://wlsjds.clpp.org.cn/', `official_verified`=1, `signup_start`='2027-04-04 00:00:00', `signup_end`='2027-05-19 00:00:00', `contest_start`='2027-06-09 00:00:00', `contest_end`='2027-06-12 00:00:00', `description`='全国大学生物流设计大赛由中国物流与采购联合会主办，是面向全国大学生的大型物流教学实践竞赛活动，自2006年启动以来已成功举办八届。', `remark`=NULL WHERE `id`=14;
UPDATE `competition` SET `short_name`='外研社·国才杯', `organizer`='外语教学与研究出版社、教育部高等学校大学外语教学指导委员会', `official_url`='https://uchallenge.unipus.cn/', `official_verified`=1, `signup_start`='2026-06-02 00:00:00', `signup_end`='2026-10-04 00:00:00', `contest_start`='2026-11-20 00:00:00', `contest_end`='2026-11-23 00:00:00', `description`='“外研社·国才杯”大学生英语挑战赛由外语教学与研究出版社和中国外语与教育研究中心联合主办，包括全国英语演讲、写作、阅读三大赛事。', `remark`=NULL WHERE `id`=15;
UPDATE `competition` SET `short_name`='华灿奖', `organizer`='中国高等教育学会、中华中山文化交流协会', `official_url`='http://www.huacanjiang.com/', `official_verified`=1, `signup_start`='2026-10-28 00:00:00', `signup_end`='2026-11-27 00:00:00', `contest_start`='2026-12-11 00:00:00', `contest_end`='2026-12-14 00:00:00', `description`='华灿奖由中国高等教育学会、中华中山文化交流协会主办，以“融·合”为主题，面向海峡两岸、香港、澳门及海外青年设计人才公开征集作品。', `remark`=NULL WHERE `id`=16;
UPDATE `competition` SET `short_name`='大创年会', `organizer`='教育部、国家级大学生创新创业训练计划专家组', `official_url`='http://gjcxcy.bjtu.edu.cn/', `official_verified`=1, `signup_start`='2027-05-13 00:00:00', `signup_end`='2027-06-27 00:00:00', `contest_start`='2027-07-18 00:00:00', `contest_end`='2027-07-21 00:00:00', `description`='全国大学生创新年会遴选“国创计划”中创新训练项目学生的学术论文进行学术交流，并遴选创新训练、创业训练和创业实践项目进行成果展示交流。', `remark`=NULL WHERE `id`=17;
UPDATE `competition` SET `short_name`='化工设计竞赛', `organizer`='中国化工学会、中国化工教育协会', `official_url`='http://iche.zju.edu.cn/', `official_verified`=1, `signup_start`='2026-03-01 00:00:00', `signup_end`='2026-04-13 00:00:00', `contest_start`='2026-08-15 00:00:00', `contest_end`='2026-08-17 00:00:00', `description`='全国大学生化工设计竞赛由中国化工学会、中国化工教育协会联合主办，创办于2007年，每年举办一届，旨在培养大学生的创新思维、工程技能与团队协作精神。', `remark`=NULL WHERE `id`=18;
UPDATE `competition` SET `short_name`='RoboMaster', `organizer`='大疆创新（DJI）', `official_url`='https://www.robomaster.com/zh-CN', `official_verified`=1, `signup_start`='2026-10-20 00:00:00', `signup_end`='2026-10-27 00:00:00', `contest_start`='2026-11-10 00:00:00', `contest_end`='2026-11-13 00:00:00', `description`='RoboMaster 机甲大师高校系列赛由 DJI 大疆发起，是全国大学生机器人大赛旗下赛事之一，是专为全球科技爱好者打造的机器人竞技与学术交流平台。', `remark`=NULL WHERE `id`=19;
UPDATE `competition` SET `short_name`='市场调查与分析', `organizer`='中国商业统计学会', `official_url`='http://www.china-cssc.org/', `official_verified`=1, `signup_start`='2026-09-20 00:00:00', `signup_end`='2026-10-31 00:00:00', `contest_start`='2026-11-01 00:00:00', `contest_end`='2027-05-30 00:00:00', `description`='市调大赛由中国商业统计学会创办于2010年，已连续举办14届，累计1000多所高校、140多万名学生参赛，连续7年跻身全国普通高校学科竞赛榜单前列。', `remark`=NULL WHERE `id`=20;
UPDATE `competition` SET `short_name`='先进成图大赛', `organizer`='中国图学学会制图技术专业委员会', `official_url`='http://www.chengtudasai.com/', `official_verified`=1, `signup_start`='2026-06-06 00:00:00', `signup_end`='2026-07-06 00:00:00', `contest_start`='2026-07-20 00:00:00', `contest_end`='2026-07-23 00:00:00', `description`='大赛由原教育部高等学校工程图学课程教学指导委员会、中国图学学会制图技术专业委员会等联合主办，是图学类课程最高级别的国家级赛事。', `remark`=NULL WHERE `id`=21;
UPDATE `competition` SET `short_name`='3D 大赛', `organizer`='全国三维数字化创新设计大赛组委会', `official_url`='https://3dds.3ddl.net/', `official_verified`=1, `signup_start`='2026-04-03 00:00:00', `signup_end`='2026-06-30 00:00:00', `contest_start`='2026-12-05 00:00:00', `contest_end`='2026-12-20 00:00:00', `description`='全国三维数字化创新设计大赛是在国家大力实施创新驱动发展战略、推动实体经济和数字经济融合发展背景下开展的大型公益赛事，秉承“以赛促教、以赛促学、以赛促用、以赛促新”的宗旨。', `remark`=NULL WHERE `id`=22;
UPDATE `competition` SET `short_name`='西门子杯', `organizer`='中国仿真学会、西门子（中国）有限公司', `official_url`='http://www.siemenscup-cimc.org.cn/', `official_verified`=1, `signup_start`='2026-03-01 00:00:00', `signup_end`='2026-05-31 00:00:00', `contest_start`='2026-07-20 00:00:00', `contest_end`='2026-08-18 00:00:00', `description`='“西门子杯”中国智能制造挑战赛由中国仿真学会和西门子（中国）有限公司联合主办，方向涉及智能制造领域的科技创新、产品研发、工程设计和智能应用等，是针对智能制造技术及创新人才进行培养选拔的工程类竞赛。', `remark`=NULL WHERE `id`=23;
UPDATE `competition` SET `short_name`='服务外包创新创业', `organizer`='教育部、商务部、无锡市人民政府', `official_url`='http://www.fwwb.org.cn/', `official_verified`=1, `signup_start`='2026-07-07 00:00:00', `signup_end`='2026-08-06 00:00:00', `contest_start`='2026-08-20 00:00:00', `contest_end`='2026-08-22 00:00:00', `description`='中国大学生服务外包创新创业大赛是响应国家鼓励服务外包产业发展、加强服务外包人才培养战略举措举办的每年一届全国性竞赛，旨在搭建产学结合的大学生服务外包创新创业能力展示平台。', `remark`=NULL WHERE `id`=24;
UPDATE `competition` SET `short_name`='计算机设计大赛', `organizer`='中国大学生计算机设计大赛组织委员会', `official_url`='https://jsjds.blcu.edu.cn/', `official_verified`=1, `signup_start`='2026-06-03 00:00:00', `signup_end`='2026-07-03 00:00:00', `contest_start`='2026-07-17 00:00:00', `contest_end`='2026-08-20 00:00:00', `description`='中国大学生计算机设计大赛始筹于2007年、首届于2008年举办，由教育部计算机相关教指委创办，旨在以赛促学、以赛促教、以赛促产、以赛促创、以赛育人。', `remark`=NULL WHERE `id`=25;
UPDATE `competition` SET `short_name`='中国高校计算机大赛', `organizer`='全国高等学校计算机教育研究会', `official_url`='http://www.c4best.cn/', `official_verified`=1, `signup_start`='2026-02-20 00:00:00', `signup_end`='2026-03-22 00:00:00', `contest_start`='2026-04-18 00:00:00', `contest_end`='2026-04-18 00:00:00', `description`='中国高校计算机大赛由全国高等学校计算机教育研究会主办，涵盖移动应用创新赛、网络技术挑战赛、人工智能创意赛、团体程序设计天梯赛、大数据挑战赛等系列赛事。', `remark`=NULL WHERE `id`=26;
UPDATE `competition` SET `short_name`='蓝桥杯', `organizer`='工业和信息化部人才交流中心', `official_url`='https://dasai.lanqiao.cn/', `official_verified`=1, `signup_start`='2026-10-08 00:00:00', `signup_end`='2026-12-18 00:00:00', `contest_start`='2027-04-10 00:00:00', `contest_end`='2027-06-12 00:00:00', `description`='蓝桥杯全国大学生软件和信息技术大赛以“立足行业，突出实践，广泛参与，促进就业”为办赛宗旨，自2010年创办以来已连续举办十七届，是全国性大学生学科竞赛。', `remark`=NULL WHERE `id`=27;
UPDATE `competition` SET `short_name`='米兰设计周', `organizer`='中国教育国际交流协会、中国高等教育学会', `official_url`='https://www.milan-aap.org.cn/', `official_verified`=1, `signup_start`='2026-03-11 00:00:00', `signup_end`='2026-04-10 00:00:00', `contest_start`='2026-04-24 00:00:00', `contest_end`='2026-04-27 00:00:00', `description`='米兰设计周—中国高校设计学科师生优秀作品展由中国教育国际交流协会、中国高等教育学会于2016至2019年联合发起，旨在为全国艺术学科师生搭建展示专业才华和创作水平的国际化交流平台。', `remark`=NULL WHERE `id`=28;
UPDATE `competition` SET `short_name`='地质技能竞赛', `organizer`='中国地质学会、中国地质学会地质教育研究分会', `official_url`='https://yuanxi.cugb.edu.cn/competition/', `official_verified`=1, `signup_start`='2026-05-11 00:00:00', `signup_end`='2026-06-10 00:00:00', `contest_start`='2026-08-26 00:00:00', `contest_end`='2026-08-28 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=29;
UPDATE `competition` SET `short_name`='光电设计竞赛', `organizer`='中国光学学会', `official_url`='https://gd.moocollege.com/', `official_verified`=1, `signup_start`='2026-05-07 00:00:00', `signup_end`='2026-06-06 00:00:00', `contest_start`='2026-06-20 00:00:00', `contest_end`='2026-06-21 00:00:00', `description`='全国大学生光电设计竞赛由中国光学学会主办，是全国高校光电类专业重要的学科竞赛，已成为目前全国光电专业领域兼具示范性、影响力和规模度的一项赛事。', `remark`=NULL WHERE `id`=30;
UPDATE `competition` SET `short_name`='集成电路创新创业', `organizer`='工业和信息化部人才交流中心', `official_url`='http://univ.ciciec.com/', `official_verified`=1, `signup_start`='2026-03-01 00:00:00', `signup_end`='2026-03-31 00:00:00', `contest_start`='2026-08-18 00:00:00', `contest_end`='2026-08-25 00:00:00', `description`='全国大学生集成电路创新创业大赛是国内集成电路领域规模最大的高校赛事，也是中国高等教育学会全国高校竞赛榜单唯一入榜的集成电路专业赛事，设芯片设计与产业链、芯片应用与芯创成果、职业技能三大赛项。', `remark`=NULL WHERE `id`=31;
UPDATE `competition` SET `short_name`='金相技能大赛', `organizer`='教育部高等学校材料类专业教学指导委员会', `official_url`='https://www.jxds.tech/', `official_verified`=1, `signup_start`='2027-02-24 00:00:00', `signup_end`='2027-03-26 00:00:00', `contest_start`='2027-07-25 00:00:00', `contest_end`='2027-07-30 00:00:00', `description`='全国大学生金相技能大赛由清华大学、北京科技大学等高校联合发起，2012年举办首届，每年一届；2015年起由教育部高等学校材料类专业教学指导委员会作为主办单位进行指导。', `remark`=NULL WHERE `id`=32;
UPDATE `competition` SET `short_name`='信息安全竞赛', `organizer`='中国信息安全测评中心、教育部高等学校网络空间安全专业教学指导委员会', `official_url`='http://www.ciscn.cn/', `official_verified`=1, `signup_start`='2026-07-16 00:00:00', `signup_end`='2026-08-15 00:00:00', `contest_start`='2026-08-29 00:00:00', `contest_end`='2026-08-30 00:00:00', `description`='全国大学生信息安全竞赛包括创新实践能力赛和作品赛，旨在选拔、推荐优秀网络空间安全专业人才，培养学生的创新意识与团队合作精神，提高网络安全技术水平与综合设计能力。', `remark`=NULL WHERE `id`=33;
UPDATE `competition` SET `short_name`='未来设计师', `organizer`='工业和信息化部人才交流中心', `official_url`='https://www.ncda.org.cn/', `official_verified`=1, `signup_start`='2027-05-21 00:00:00', `signup_end`='2027-06-20 00:00:00', `contest_start`='2027-07-04 00:00:00', `contest_end`='2027-07-07 00:00:00', `description`='未来设计师·全国高校数字艺术设计大赛（NCDA）创办于2012年，每年举办一届，以立德树人为根本、以培养未来设计师为宗旨，采用校赛—省赛—国赛三级赛制。', `remark`=NULL WHERE `id`=34;
UPDATE `competition` SET `short_name`='周培源力学竞赛', `organizer`='教育部高等学校力学教学指导委员会、中国力学学会、周培源基金会', `official_url`='http://zpy.cstam.org.cn/', `official_verified`=1, `signup_start`='2027-05-07 00:00:00', `signup_end`='2027-06-21 00:00:00', `contest_start`='2027-07-12 00:00:00', `contest_end`='2027-07-15 00:00:00', `description`='全国周培源大学生力学竞赛为教育部委托主办的大学生科技活动，旨在促进高等学校力学基础课程改革、提高学生学习基础力学的兴趣，培养动手能力、创新能力和团队协作精神。', `remark`=NULL WHERE `id`=35;
UPDATE `competition` SET `short_name`='机械工程创新', `organizer`='中国机械工程学会', `official_url`='http://cmes-imic.org.cn/', `official_verified`=1, `signup_start`='2026-04-30 00:00:00', `signup_end`='2026-05-30 00:00:00', `contest_start`='2026-06-13 00:00:00', `contest_end`='2026-06-16 00:00:00', `description`='中国大学生机械工程创新创意大赛由中国机械工程学会主办，是面向全国高校机械工程领域及工学、理学、医学、管理学等相关专业大学生开展的公益性竞赛活动。', `remark`=NULL WHERE `id`=36;
UPDATE `competition` SET `short_name`='RoboCup 中国赛', `organizer`='中国自动化学会、RoboCup 中国委员会', `official_url`='http://rcccaa.drct-caa.org.cn', `official_verified`=1, `signup_start`='2026-09-02 00:00:00', `signup_end`='2026-10-02 00:00:00', `contest_start`='2026-10-16 00:00:00', `contest_end`='2026-10-18 00:00:00', `description`='RoboCup机器人世界杯中国赛是RoboCup机器人世界杯的正式地区性赛事，自1999年开始每年举办一次，至今已成功举办24届。', `remark`=NULL WHERE `id`=37;
UPDATE `competition` SET `short_name`='中国软件杯', `organizer`='工业和信息化部、教育部、江苏省人民政府', `official_url`='https://www.cnsoftbei.com/', `official_verified`=1, `signup_start`='2026-03-24 00:00:00', `signup_end`='2026-07-20 00:00:00', `contest_start`='2026-08-22 00:00:00', `contest_end`='2026-08-23 00:00:00', `description`='“中国软件杯”大学生软件设计大赛自2011年创办，是面向全国高等学校在校生的公益性赛事，致力于引导学生积极参加软件科研活动，增强创新能力和实际动手能力。', `remark`=NULL WHERE `id`=38;
UPDATE `competition` SET `short_name`='中美青年创客', `organizer`='中华人民共和国教育部', `official_url`='https://chinaus-maker.cscse.edu.cn/', `official_verified`=1, `signup_start`='2026-06-14 00:00:00', `signup_end`='2026-07-14 00:00:00', `contest_start`='2026-07-28 00:00:00', `contest_end`='2026-07-31 00:00:00', `description`='中美青年创客大赛自2014年起由教育部主办，是中美两国青年交流的最高级别创客赛事，以“共创未来”为主题，鼓励青年创客运用前沿科技和开源工具开发创新作品。', `remark`=NULL WHERE `id`=39;
UPDATE `competition` SET `short_name`='睿抗机器人', `organizer`='工业和信息化部人才交流中心、RoboCom 国际公开赛组委会', `official_url`='https://www.raicom.com.cn/', `official_verified`=1, `signup_start`='2026-03-20 00:00:00', `signup_end`='2026-05-04 00:00:00', `contest_start`='2026-05-18 00:00:00', `contest_end`='2026-05-21 00:00:00', `description`='睿抗机器人开发者大赛以“机器照护人”为主题，以推动智能机器人技术应用、提升学生专业技能、协同高校学科建设、推动行业创新发展为目标，面向中职、高职高专、本科生及研究生。', `remark`=NULL WHERE `id`=40;
UPDATE `competition` SET `short_name`='大唐杯', `organizer`='工业和信息化部人才交流中心、中国通信企业协会、中信科移动', `official_url`='https://dtcup.dtxiaotangren.com/', `official_verified`=0, `signup_start`='2026-03-05 00:00:00', `signup_end`='2026-04-04 00:00:00', `contest_start`='2026-07-14 00:00:00', `contest_end`='2026-07-18 00:00:00', `description`='大学生新一代信息通信科技大赛（原“大唐杯”）主要面向全国高等院校在校本科生、专科生及研究生，不限制报名专业，允许跨专业组队，通常每年举办一届。', `remark`=NULL WHERE `id`=41;
UPDATE `competition` SET `short_name`='华为 ICT', `organizer`='华为技术有限公司', `official_url`='https://www.huawei.com/minisite/ict-competition-2025-2026-global/cn/index.html', `official_verified`=1, `signup_start`='2026-10-01 00:00:00', `signup_end`='2026-10-31 00:00:00', `contest_start`='2026-11-14 00:00:00', `contest_end`='2026-11-17 00:00:00', `description`='华为ICT大赛是华为公司打造的面向全球高校的年度ICT赛事，为高校师生提供国际化竞技和交流平台，提升学生ICT知识水平与实践动手能力，培养运用新技术、新平台的创新能力。', `remark`=NULL WHERE `id`=42;
UPDATE `competition` SET `short_name`='嵌入式芯片与系统', `organizer`='中国电子教育学会', `official_url`='https://www.socchina.net/', `official_verified`=1, `signup_start`='2026-03-21 00:00:00', `signup_end`='2026-04-20 00:00:00', `contest_start`='2026-05-04 00:00:00', `contest_end`='2026-05-07 00:00:00', `description`='全国大学生嵌入式芯片与系统设计竞赛旨在提高学生在嵌入式芯片及系统设计领域的自主创新设计与工程实践能力，培养具有创新思维、能解决复杂工程问题且善于团队合作的优秀人才。', `remark`=NULL WHERE `id`=43;
UPDATE `competition` SET `short_name`='生命科学竞赛', `organizer`='全国大学生生命科学竞赛委员会', `official_url`='https://www.culsc.cn/', `official_verified`=1, `signup_start`='2026-08-01 00:00:00', `signup_end`='2027-01-15 00:00:00', `contest_start`='2027-01-29 00:00:00', `contest_end`='2027-02-01 00:00:00', `description`='全国大学生生命科学竞赛由全国大学生生命科学竞赛委员会设立，分为科学探究类和创新创业类两个赛道，每年举办一届，旨在培养大学生的创新意识、实践能力和团队精神。', `remark`=NULL WHERE `id`=44;
UPDATE `competition` SET `short_name`='物理实验竞赛', `organizer`='全国高等学校实验物理教学研究会、全国大学生物理实验竞赛组织委员会', `official_url`='http://www.cupet.com.cn/', `official_verified`=1, `signup_start`='2026-09-05 00:00:00', `signup_end`='2026-09-24 00:00:00', `contest_start`='2026-10-08 00:00:00', `contest_end`='2026-10-11 00:00:00', `description`='全国大学生物理实验竞赛是2010年教育部高教司批准的大学生竞赛项目，旨在激发大学生对大学物理和物理实验课程的学习兴趣和学习潜能，在实践中培养创新精神和实践能力。', `remark`=NULL WHERE `id`=45;
UPDATE `competition` SET `short_name`='BIM 毕业设计', `organizer`='中国土木工程学会建筑市场与招标投标研究分会、广联达科技股份有限公司', `official_url`='https://gxbsxs.glodonedu.com/', `official_verified`=1, `signup_start`='2026-09-14 00:00:00', `signup_end`='2027-01-29 00:00:00', `contest_start`='2027-02-12 00:00:00', `contest_end`='2027-02-15 00:00:00', `description`='第十三届“广联达杯”BIM毕业设计创新大赛以赛事为载体，全面培养大学生的创新思维和科研能力，提高全国高校大学生对数字建筑的认知，搭建相互交流、学习、展示的平台。', `remark`=NULL WHERE `id`=46;
UPDATE `competition` SET `short_name`='商业精英挑战赛', `organizer`='中国贸促会商业行业委员会、中国国际商会商业行业商会、中国商业经济学会', `official_url`='https://cubec.org.cn/', `official_verified`=1, `signup_start`='2026-01-28 00:00:00', `signup_end`='2026-02-27 00:00:00', `contest_start`='2026-03-13 00:00:00', `contest_end`='2026-03-16 00:00:00', `description`='全国高校商业精英挑战赛品牌策划竞赛创立于2013年，基于产学合作模式，采取团体赛形式，设置品牌策划、数字营销、在华留学生3个赛道。', `remark`=NULL WHERE `id`=47;
UPDATE `competition` SET `short_name`='学创杯', `organizer`='高等学校国家级实验教学示范中心联席会经济与管理学科组', `official_url`='http://www.xcbds.com/', `official_verified`=1, `signup_start`='2026-09-23 00:00:00', `signup_end`='2026-10-23 00:00:00', `contest_start`='2026-11-06 00:00:00', `contest_end`='2026-11-08 00:00:00', `description`='“学创杯”全国大学生创业综合模拟演训活动由高等学校国家级实验教学示范中心联席会经管学科组、中国陶行知研究会主办，旨在激励大学生培养创业意识、提高创业能力。', `remark`=NULL WHERE `id`=48;
UPDATE `competition` SET `short_name`='智能机器人创意', `organizer`='中国高校智能机器人创意大赛组委会', `official_url`='https://www.robotcontest.cn/', `official_verified`=1, `signup_start`='2026-03-01 00:00:00', `signup_end`='2026-05-08 00:00:00', `contest_start`='2026-07-12 00:00:00', `contest_end`='2026-07-13 00:00:00', `description`='中国高校智能机器人创意大赛创办于2017年，以“更好、更快、更强”为主题，以培养学生提出问题能力为起点，形成问题提出、解决方案、技术创新和后期孵化一体化的人才培育链条。', `remark`=NULL WHERE `id`=49;
UPDATE `competition` SET `short_name`='中国好创意', `organizer`='中国电子视像行业协会、中国好创意大赛组委会', `official_url`='https://www.cdec.org.cn/', `official_verified`=1, `signup_start`='2026-10-20 00:00:00', `signup_end`='2027-05-31 00:00:00', `contest_start`='2027-06-14 00:00:00', `contest_end`='2027-06-17 00:00:00', `description`='中国好创意暨全国数字艺术设计大赛（3C大赛）是入选中国高等教育学会《全国普通高校大学生竞赛分析报告》的赛项，是以数字艺术、数字设计、数字创意、数字媒体及数字技术创新为特色的跨学科综合赛事。', `remark`=NULL WHERE `id`=50;
UPDATE `competition` SET `short_name`='机器人及人工智能', `organizer`='中国机电一体化技术应用协会、中国机器人及人工智能大赛组委会', `official_url`='https://www.caairobot.com/', `official_verified`=1, `signup_start`='2026-03-01 00:00:00', `signup_end`='2026-04-15 00:00:00', `contest_start`='2026-04-29 00:00:00', `contest_end`='2026-05-02 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=51;
UPDATE `competition` SET `short_name`='节能减排', `organizer`='全国大学生节能减排社会实践与科技竞赛委员会', `official_url`='http://old.jienengjianpai.org/', `official_verified`=1, `signup_start`='2026-03-13 00:00:00', `signup_end`='2026-04-12 00:00:00', `contest_start`='2026-07-31 00:00:00', `contest_end`='2026-08-02 00:00:00', `description`='全国大学生节能减排社会实践与科技竞赛由教育部高等学校能源动力类专业教学指导委员会指导、竞赛委员会主办，是大学生课外科技作品和社会实践调查竞赛，紧密围绕“双碳”战略目标。', `remark`=NULL WHERE `id`=52;
UPDATE `competition` SET `short_name`='21 世纪杯', `organizer`='21 世纪报社', `official_url`='https://contest.i21st.cn/', `official_verified`=1, `signup_start`='2026-10-11 00:00:00', `signup_end`='2026-11-10 00:00:00', `contest_start`='2026-11-24 00:00:00', `contest_end`='2026-11-28 00:00:00', `description`='“21世纪杯”全国英语演讲比赛由中国日报社创办于1996年，旨在提高中国青年讲好中国故事的能力水平，为加强国际传播能力建设、促进文明交流互鉴凝聚青春力量。', `remark`=NULL WHERE `id`=53;
UPDATE `competition` SET `short_name`='iCAN', `organizer`='中国创造学会', `official_url`='https://www.g-ican.com/', `official_verified`=1, `signup_start`='2026-04-01 00:00:00', `signup_end`='2026-08-31 00:00:00', `contest_start`='2026-09-14 00:00:00', `contest_end`='2026-09-17 00:00:00', `description`='iCAN大学生创新创业大赛（原中国MEMS传感器应用大赛）是鼓励原创精神、培养创新思维、提升实践能力的大学生综合性创新赛事，自2007年发起以来始终秉承“自信、坚持、梦想”的精神。', `remark`=NULL WHERE `id`=54;
UPDATE `competition` SET `short_name`='工行杯金融科技', `organizer`='中国工商银行股份有限公司', `official_url`='https://www.gonghangbei.com/', `official_verified`=1, `signup_start`='2026-09-08 00:00:00', `signup_end`='2026-10-08 00:00:00', `contest_start`='2026-10-22 00:00:00', `contest_end`='2026-10-25 00:00:00', `description`='第十七届“工行杯”全国大学生金融科技创新大赛由中国工商银行主办，以“数智银行、创见未来”为主题，为大学生搭建兼具社会意义与实践价值的金融科技创新平台。', `remark`=NULL WHERE `id`=55;
UPDATE `competition` SET `short_name`='中华经典诵写讲', `organizer`='教育部、国家语委', `official_url`='https://jdsxj.eduyun.cn', `official_verified`=1, `signup_start`='2026-07-06 00:00:00', `signup_end`='2026-08-05 00:00:00', `contest_start`='2026-08-19 00:00:00', `contest_end`='2026-08-22 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=56;
UPDATE `competition` SET `short_name`='跨文化能力', `organizer`='上海外国语大学', `official_url`='https://ict.sflep.com/', `official_verified`=1, `signup_start`='2026-10-20 00:00:00', `signup_end`='2026-11-19 00:00:00', `contest_start`='2026-12-03 00:00:00', `contest_end`='2026-12-06 00:00:00', `description`='“外教社杯”全国高校学生跨文化能力大赛坚持立德树人根本任务，以服务国家战略、促进人才培养为导向，致力于培养知中国、爱中国、讲中国的时代新人，提升青年跨文化能力。', `remark`=NULL WHERE `id`=57;
UPDATE `competition` SET `short_name`='百度之星', `organizer`='百度在线网络技术（北京）有限公司', `official_url`='https://star.baidu.com/', `official_verified`=1, `signup_start`='2026-07-10 00:00:00', `signup_end`='2026-08-09 00:00:00', `contest_start`='2026-08-23 00:00:00', `contest_end`='2026-10-17 00:00:00', `description`='百度之星程序设计大赛自2005年开赛，是国内唯一连续举办了20年的企业级编程赛事，入选《全国普通高校大学生竞赛分析报告》竞赛目录，是最具知名度和影响力的程序设计大赛之一。', `remark`=NULL WHERE `id`=58;
UPDATE `competition` SET `short_name`='工业设计大赛', `organizer`='全国工业设计一流专业建设协同创新平台', `official_url`='https://www.cuidc.net/', `official_verified`=1, `signup_start`='2026-07-01 00:00:00', `signup_end`='2026-07-31 00:00:00', `contest_start`='2026-08-14 00:00:00', `contest_end`='2026-08-17 00:00:00', `description`='全国大学生工业设计大赛是由教育部高等教育司、广东省教育厅指导，全国工业设计一流专业建设协同创新平台等主办的两年一届的全国大学生学科竞技类赛事。', `remark`=NULL WHERE `id`=59;
UPDATE `competition` SET `short_name`='水利创新设计', `organizer`='中国水利教育协会', `official_url`='http://www.cahee.org.cn/20944/', `official_verified`=1, `signup_start`='2027-04-02 00:00:00', `signup_end`='2027-05-17 00:00:00', `contest_start`='2027-06-07 00:00:00', `contest_end`='2027-06-10 00:00:00', `description`='全国大学生水利创新设计大赛由中国水利教育协会、教育部高等学校水利类专业教学指导委员会主办，旨在激励水利类专业本科生参加创新实践训练，培养协作精神、创新意识和实践能力。', `remark`=NULL WHERE `id`=60;
UPDATE `competition` SET `short_name`='化工实验大赛', `organizer`='中国化工教育协会', `official_url`='http://edu.cteic.com/match/app/main', `official_verified`=1, `signup_start`='2026-06-25 00:00:00', `signup_end`='2026-07-25 00:00:00', `contest_start`='2026-08-08 00:00:00', `contest_end`='2026-08-11 00:00:00', `description`='全国大学生化工实验大赛由中国化工教育协会主办，以“启航—化学工程师”为主题，旨在推动高等学校化工与制药类专业“新工科”建设，提高专业核心课程教学质量。', `remark`=NULL WHERE `id`=61;
UPDATE `competition` SET `short_name`='化学实验创新', `organizer`='教育部高等学校化学教育研究中心、江苏省化学化工学会', `official_url`='http://cid.nju.edu.cn/', `official_verified`=1, `signup_start`='2027-04-28 00:00:00', `signup_end`='2027-06-12 00:00:00', `contest_start`='2027-07-03 00:00:00', `contest_end`='2027-07-06 00:00:00', `description`='全国大学生化学实验创新设计大赛由教育部高等学校化学教育研究中心、国家级实验教学示范中心联席会和江苏省化学化工学会主办，是面向化学类和近化学类专业大学生的多学科综合性竞赛。', `remark`=NULL WHERE `id`=62;
UPDATE `competition` SET `short_name`='计算机系统能力', `organizer`='全国高等学校计算机教育研究会', `official_url`='https://www.nscscc.com/', `official_verified`=1, `signup_start`='2026-03-25 00:00:00', `signup_end`='2026-06-20 00:00:00', `contest_start`='2026-08-20 00:00:00', `contest_end`='2026-08-22 00:00:00', `description`='全国大学生计算机系统能力大赛是由系统能力培养研究专家组和系统能力培养示范高校共同发起的面向全国大学生的学科竞赛，旨在以学科竞赛推动专业建设和计算机领域创新人才培养体系改革。', `remark`=NULL WHERE `id`=63;
UPDATE `competition` SET `short_name`='花园设计建造', `organizer`='北京林业大学', `official_url`='https://sola.bjfu.edu.cn/cn/information/mien/index1.html', `official_verified`=1, `signup_start`='2026-08-06 00:00:00', `signup_end`='2026-09-20 00:00:00', `contest_start`='2026-09-26 00:00:00', `contest_end`='2026-09-29 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=64;
UPDATE `competition` SET `short_name`='物联网设计', `organizer`='全国高等学校计算机教育研究会、上海交通大学', `official_url`='http://iot.sjtu.edu.cn/Default.aspx', `official_verified`=0, `signup_start`='2026-04-01 00:00:00', `signup_end`='2026-06-15 00:00:00', `contest_start`='2026-08-22 00:00:00', `contest_end`='2026-08-24 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=65;
UPDATE `competition` SET `short_name`='信息安全与对抗', `organizer`='中国兵工学会、北京理工大学', `official_url`='http://www.isclab.org.cn/', `official_verified`=1, `signup_start`='2026-10-14 00:00:00', `signup_end`='2026-11-13 00:00:00', `contest_start`='2026-11-29 00:00:00', `contest_end`='2026-12-02 00:00:00', `description`='信息安全与对抗技术竞赛（ISCC）于2004年创建，已连续举办23届，面向大学生、研究生和中小学生，累计参赛人数15.7万人次以上。', `remark`=NULL WHERE `id`=66;
UPDATE `competition` SET `short_name`='测绘创新创业', `organizer`='中国测绘学会教育工作委员会', `official_url`='https://smt.whu.edu.cn/sshd/dxscxcyznds.htm', `official_verified`=1, `signup_start`='2026-05-16 00:00:00', `signup_end`='2026-05-31 00:00:00', `contest_start`='2026-07-31 00:00:00', `contest_end`='2026-08-01 00:00:00', `description`='全国大学生测绘学科创新创业智能大赛由中国测绘学会教育工作委员会主办，采用选手线上参赛、评委线下评审，设测绘技能、开发设计、科技论文三大赛项。', `remark`=NULL WHERE `id`=67;
UPDATE `competition` SET `short_name`='统计建模', `organizer`='中国统计教育学会', `official_url`='http://tjjmds.ai-learning.net/', `official_verified`=1, `signup_start`='2027-03-17 00:00:00', `signup_end`='2027-05-01 00:00:00', `contest_start`='2027-05-22 00:00:00', `contest_end`='2027-05-25 00:00:00', `description`='全国大学生统计建模大赛由中国统计教育学会主办，设本科生组和研究生组，参赛队围绕大赛主题自拟题目撰写论文。', `remark`=NULL WHERE `id`=68;
UPDATE `competition` SET `short_name`='能源经济创意', `organizer`='中国优选法统筹法与经济数学研究会', `official_url`='https://energy.qibebt.ac.cn/eneco/contribution/index.html#/index', `official_verified`=1, `signup_start`='2026-11-17 00:00:00', `signup_end`='2026-12-16 00:00:00', `contest_start`='2026-12-30 00:00:00', `contest_end`='2027-01-02 00:00:00', `description`='全国大学生能源经济学术创意大赛（CNCEE）由中国优选法统筹法与经济数学研究会主办，截至2026年已连续举办12届。', `remark`=NULL WHERE `id`=69;
UPDATE `competition` SET `short_name`='基础医学创新', `organizer`='高等学校大学生医学创新竞赛委员会', `official_url`='http://www.jcyxds.com/', `official_verified`=1, `signup_start`='2026-03-16 00:00:00', `signup_end`='2026-04-15 00:00:00', `contest_start`='2026-08-14 00:00:00', `contest_end`='2026-08-18 00:00:00', `description`='全国大学生医学创新大赛暨“一带一路”国际竞赛设本科院校组、高职高专组和“一带一路”国际赛，赛程含报名、校赛、复赛和总决赛。', `remark`=NULL WHERE `id`=70;
UPDATE `competition` SET `short_name`='数字媒体科技作品', `organizer`='中国人工智能学会、全国大学生数字媒体科技作品及创意竞赛组委会', `official_url`='https://www.cmit.cn/', `official_verified`=1, `signup_start`='2026-09-23 00:00:00', `signup_end`='2026-10-23 00:00:00', `contest_start`='2026-11-27 00:00:00', `contest_end`='2026-11-29 00:00:00', `description`='全国大学生数字媒体科技作品及创意竞赛面向高校学生，以“科技创领未来·创意变革时代”为宗旨，促进数字媒体与人工智能等领域人才培养。', `remark`=NULL WHERE `id`=71;
UPDATE `competition` SET `short_name`='税收风险管控', `organizer`='全国本科院校税收风险管控案例大赛组委会', `official_url`='http://ssfkds.moocollege.com/', `official_verified`=1, `signup_start`='2026-06-26 00:00:00', `signup_end`='2026-09-20 00:00:00', `contest_start`='2026-12-04 00:00:00', `contest_end`='2026-12-05 00:00:00', `description`='全国本科院校税收风险管控案例大赛2023年入选全国普通高校学科竞赛排行榜，已连续举办七届，累计吸引2300余所本科院校学生参赛。', `remark`=NULL WHERE `id`=72;
UPDATE `competition` SET `short_name`='企业竞争模拟', `organizer`='中国管理现代化研究会决策模拟专业委员会', `official_url`='http://www.ibizsim.com.cn/', `official_verified`=1, `signup_start`='2026-04-09 00:00:00', `signup_end`='2026-05-09 00:00:00', `contest_start`='2026-05-23 00:00:00', `contest_end`='2026-05-24 00:00:00', `description`='全国企业竞争模拟大赛利用iBizSim系统，让学生分组代表虚拟企业进行多期经营决策，训练团队合作与管理实践能力。', `remark`=NULL WHERE `id`=73;
UPDATE `competition` SET `short_name`='数智化经营沙盘', `organizer`='中国商业联合会、新道科技股份有限公司', `official_url`='https://www.seentao.com/competition/detail/34', `official_verified`=1, `signup_start`='2026-08-03 00:00:00', `signup_end`='2026-09-02 00:00:00', `contest_start`='2026-09-16 00:00:00', `contest_end`='2026-09-19 00:00:00', `description`='全国高等院校数智化企业经营沙盘大赛自2005年发起，已成功举办十九届，设本科组、高职组、中职组，推动经管实践教学与创新创业教育融合。', `remark`=NULL WHERE `id`=74;
UPDATE `competition` SET `short_name`='数字建筑创新', `organizer`='中国建设教育协会', `official_url`='http://bisai.ccen.com.cn/', `official_verified`=1, `signup_start`='2026-07-01 00:00:00', `signup_end`='2026-07-31 00:00:00', `contest_start`='2026-09-12 00:00:00', `contest_end`='2026-10-18 00:00:00', `description`='数字建筑创新应用大赛由中国建设教育协会主办、广联达协办，以赛事促进建筑行业信息化及工业化人才培养，贴合企业岗位技能要求。', `remark`=NULL WHERE `id`=75;
UPDATE `competition` SET `short_name`='人工智能算法精英', `organizer`='全球校园人工智能算法精英大赛组委会、江苏省人工智能学会', `official_url`='https://www.aicomp.cn/', `official_verified`=1, `signup_start`='2026-10-20 00:00:00', `signup_end`='2026-11-19 00:00:00', `contest_start`='2026-12-03 00:00:00', `contest_end`='2026-12-05 00:00:00', `description`='全球校园人工智能算法精英大赛由大赛组委会、江苏省人工智能学会主办，面向全球全日制高校在校学生，是入选学科竞赛排行榜的国家级赛事。', `remark`=NULL WHERE `id`=76;
UPDATE `competition` SET `short_name`='智能农业装备', `organizer`='国际农业和生物系统工程委员会、中国农业机械学会', `official_url`='https://uiaec.ujs.edu.cn/', `official_verified`=1, `signup_start`='2026-09-10 00:00:00', `signup_end`='2026-11-30 00:00:00', `contest_start`='2027-01-01 00:00:00', `contest_end`='2027-01-04 00:00:00', `description`='国际大学生智能农业装备创新大赛旨在培养学生创新精神与实践能力，推动农业装备工程领域人才培养和农业工程专业学生国际交流。', `remark`=NULL WHERE `id`=77;
UPDATE `competition` SET `short_name`='科云杯财会', `organizer`='中国商业会计学会', `official_url`='http://match.xmkeyun.com.cn/', `official_verified`=1, `signup_start`='2026-08-31 00:00:00', `signup_end`='2026-10-30 00:00:00', `contest_start`='2026-11-21 00:00:00', `contest_end`='2026-12-20 00:00:00', `description`='“科云杯”全国大学生财会职业能力大赛由中国商业会计学会主办，设本科组、高职组和研究生组，分校内选拔赛与全国总决赛。', `remark`=NULL WHERE `id`=78;
UPDATE `competition` SET `short_name`='职业院校技能大赛', `organizer`='教育部等 35 个部门', `official_url`='http://www.nvsc.com.cn/', `official_verified`=1, `signup_start`='2026-08-30 00:00:00', `signup_end`='2026-09-29 00:00:00', `contest_start`='2026-10-13 00:00:00', `contest_end`='2026-10-16 00:00:00', `description`=NULL, `remark`=NULL WHERE `id`=79;
UPDATE `competition` SET `short_name`='RoboTac', `organizer`='全国大学生机器人大赛组委会', `official_url`='https://www.robotac.cn/', `official_verified`=1, `signup_start`='2027-04-22 00:00:00', `signup_end`='2027-06-06 00:00:00', `contest_start`='2027-06-27 00:00:00', `contest_end`='2027-06-30 00:00:00', `description`='ROBOTAC是中国原创的国家级机器人竞技赛事，融合体育竞赛的趣味性与科技竞赛的技术性，参赛双方以多台机器人组成战队对抗竞技。', `remark`=NULL WHERE `id`=80;
UPDATE `competition` SET `short_name`='世界技能大赛', `organizer`='世界技能组织（WorldSkills International）', `official_url`='https://worldskills.org/', `official_verified`=1, `signup_start`='2026-08-09 00:00:00', `signup_end`='2026-09-08 00:00:00', `contest_start`='2026-09-22 00:00:00', `contest_end`='2026-09-27 00:00:00', `description`='世界技能组织通过竞赛与推广激励青年热爱技能、追求卓越，并以全球培训标准、行业合作与研究提升技能人才的社会认可度。', `remark`=NULL WHERE `id`=81;
UPDATE `competition` SET `short_name`='世赛中国选拔赛', `organizer`='人力资源社会保障部（世界技能大赛中国组委会）', `official_url`='http://worldskillschina.mohrss.gov.cn/', `official_verified`=1, `signup_start`='2027-05-18 00:00:00', `signup_end`='2027-07-02 00:00:00', `contest_start`='2027-07-23 00:00:00', `contest_end`='2027-07-26 00:00:00', `description`='世界技能大赛中国选拔赛按属地原则报名，凡中国大陆公民均可参赛，世赛选拔项目选手须符合相应竞赛项目规定的出生日期要求。', `remark`=NULL WHERE `id`=82;
UPDATE `competition` SET `short_name`='金砖技能大赛', `organizer`='金砖国家工商理事会中方理事会等', `official_url`='http://www.brskills.com/', `official_verified`=1, `signup_start`='2026-03-17 00:00:00', `signup_end`='2026-04-16 00:00:00', `contest_start`='2026-04-30 00:00:00', `contest_end`='2027-05-30 00:00:00', `description`='金砖国家技能发展与技术创新大赛是2017年经金砖国家工商理事会批准的国际大赛，已举办九届，中国赛区统称一带一路暨金砖国家技能大赛。', `remark`=NULL WHERE `id`=83;
UPDATE `competition` SET `short_name`='码蹄杯', `organizer`='全国高等学校计算机教育研究会', `official_url`='https://matiji.net/matibei', `official_verified`=1, `signup_start`='2027-01-21 00:00:00', `signup_end`='2027-02-20 00:00:00', `contest_start`='2027-03-06 00:00:00', `contest_end`='2027-05-15 00:00:00', `description`='码蹄杯全国职业院校程序设计大赛在码蹄集在线判题系统进行，采用类ACM赛制，设本科院校、职业院校和青少年挑战赛道。', `remark`=NULL WHERE `id`=84;

-- ---------------- 演示学生：student1、student2 与 100 名批量学生（密码均为 123456） ----------------
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (4,'student1','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','林同学','13900000001',NULL,NULL,'计算机科学与技术','2023 级',NULL,NULL,NULL,'STUDENT',1,'2026-12-01 20:09:53','2026-12-01 20:09:53',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (5,'student2','$2a$10$nYyiAWdaxIT9u7ANaHd2YOh5eA9yaGlVkePxQ9WE84cyytKdg8n86','陈思远','13900000002',NULL,NULL,'计算机科学与技术','2023级','熟悉 Python 与算法实现，能做数据清洗与建模，希望在团队中承担编程与数据分析工作。',NULL,NULL,'STUDENT',1,'2026-12-02 20:13:50','2026-12-02 20:20:56',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (6,'student3','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','赵闻笛','13910000001','stu001@cscats.edu.cn','20231001','微电子科学与工程','2023级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。希望找到算法与文案伙伴，把作品完整呈现出来。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (7,'student4','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','林雨轩','13910000002','stu002@cscats.edu.cn','20231002','国际经济与贸易','2023级','有主持与路演经验，擅长把复杂方案压缩成五分钟陈述。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (8,'student5','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','郑雨轩','13910000003','stu003@cscats.edu.cn','20231003','信息与计算科学','2023级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (9,'student6','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁晨曦','13910000004','stu004@cscats.edu.cn','20231004','信息与计算科学','2023级','参加过全国大学生数学建模竞赛校赛并获得二等奖，熟悉 MATLAB 与 Python 数据处理。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (10,'student7','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩欣然','13910000005','stu005@cscats.edu.cn','20241005','工商管理','2024级','做过商业计划书撰写，熟悉市场分析与商业模式画布。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (11,'student8','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','周语嫣','13910000006','stu006@cscats.edu.cn','20211006','通信工程','2021级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (12,'student9','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','高俊杰','13910000007','stu007@cscats.edu.cn','20231007','国际经济与贸易','2023级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (13,'student10','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩佳怡','13910000008','stu008@cscats.edu.cn','20221008','视觉传达设计','2022级','做过短视频剪辑与动效包装，作品在校园媒体平台发布。希望找技术伙伴把设计稿真正落地。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (14,'student11','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','徐思琪','13910000009','stu009@cscats.edu.cn','20211009','工商管理','2021级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (15,'student12','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋梦琪','13910000010','stu010@cscats.edu.cn','20231010','统计学','2023级','参加过全国大学生数学建模竞赛校赛并获得二等奖，熟悉 MATLAB 与 Python 数据处理。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (16,'student13','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','唐闻笛','13910000011','stu011@cscats.edu.cn','20221011','汉语言文学','2022级','运营过学院公众号，累计撰写推文四十余篇，擅长把技术内容讲清楚。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (17,'student14','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','罗知夏','13910000012','stu012@cscats.edu.cn','20221012','生物技术','2022级','参与过节能减排竞赛，负责实验验证与数据整理。想加入科研类竞赛队伍，承担实验与数据整理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (18,'student15','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','黄子涵','13910000013','stu013@cscats.edu.cn','20211013','工商管理','2021级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (19,'student16','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','罗允诺','13910000014','stu014@cscats.edu.cn','20211014','软件工程','2021级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (20,'student17','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋欣然','13910000015','stu015@cscats.edu.cn','20231015','视觉传达设计','2023级','参与过产品界面改版，负责视觉规范与交互细节打磨。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (21,'student18','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙慕白','13910000016','stu016@cscats.edu.cn','20241016','能源与动力工程','2024级','做过生化实验课设，能独立完成实验方案与结果分析。想加入科研类竞赛队伍，承担实验与数据整理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (22,'student19','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','罗婉清','13910000017','stu017@cscats.edu.cn','20241017','环境设计','2024级','参与过产品界面改版，负责视觉规范与交互细节打磨。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (23,'student20','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','胡明轩','13910000018','stu018@cscats.edu.cn','20221018','计算机科学与技术','2022级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (24,'student21','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁文博','13910000019','stu019@cscats.edu.cn','20221019','通信工程','2022级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (25,'student22','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','赵一诺','13910000020','stu020@cscats.edu.cn','20241020','英语','2024级','英语专业八级备考中，做过多次英文文献汇报与双语展示。希望加入技术型队伍，负责答辩与对外展示。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (26,'student23','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','赵洛熙','13910000021','stu021@cscats.edu.cn','20221021','工业设计','2022级','完成过三套品牌视觉设计，熟悉 Figma 与 Adobe 全家桶，能独立产出高保真原型。希望找技术伙伴把设计稿真正落地。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (27,'student24','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','许依诺','13910000022','stu022@cscats.edu.cn','20241022','数据科学与大数据技术','2024级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (28,'student25','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','朱闻笛','13910000023','stu023@cscats.edu.cn','20241023','环境设计','2024级','做过短视频剪辑与动效包装，作品在校园媒体平台发布。希望找技术伙伴把设计稿真正落地。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (29,'student26','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','杨思远','13910000024','stu024@cscats.edu.cn','20221024','市场营销','2022级','做过商业计划书撰写，熟悉市场分析与商业模式画布。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (30,'student27','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙宇航','13910000025','stu025@cscats.edu.cn','20231025','工业设计','2023级','做过短视频剪辑与动效包装，作品在校园媒体平台发布。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (31,'student28','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋睿哲','13910000026','stu026@cscats.edu.cn','20221026','信息与计算科学','2022级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (32,'student29','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','朱令仪','13910000027','stu027@cscats.edu.cn','20221027','播音与主持艺术','2022级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (33,'student30','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','陈晨曦','13910000028','stu028@cscats.edu.cn','20241028','统计学','2024级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (34,'student31','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩雨轩','13910000029','stu029@cscats.edu.cn','20231029','经济统计学','2023级','做过市场调研项目，负责问卷设计、数据清洗与结论输出。希望找到建模与文案队友，一起完成商业分析类竞赛。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (35,'student32','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩闻笛','13910000030','stu030@cscats.edu.cn','20241030','金融学','2024级','在券商完成过一段行业研究实习，熟练使用 Excel 与 Python 做数据分析。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (36,'student33','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','冯梓涵','13910000031','stu031@cscats.edu.cn','20221031','数据科学与大数据技术','2022级','有 ACM 校赛经历，常用 Python 做数据清洗与可视化，代码习惯良好。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (37,'student34','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','林依诺','13910000032','stu032@cscats.edu.cn','20211032','数学与应用数学','2021级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (38,'student35','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','邓令仪','13910000033','stu033@cscats.edu.cn','20211033','工商管理','2021级','做过商业计划书撰写，熟悉市场分析与商业模式画布。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (39,'student36','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','陈令仪','13910000034','stu034@cscats.edu.cn','20221034','通信工程','2022级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (40,'student37','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王知远','13910000035','stu035@cscats.edu.cn','20231035','经济学','2023级','在券商完成过一段行业研究实习，熟练使用 Excel 与 Python 做数据分析。希望找到建模与文案队友，一起完成商业分析类竞赛。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (41,'student38','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋天佑','13910000036','stu036@cscats.edu.cn','20221036','通信工程','2022级','在实验室参与过智能小车项目，能看懂原理图并排查硬件故障。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (42,'student39','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王静怡','13910000037','stu037@cscats.edu.cn','20211037','自动化','2021级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (43,'student40','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','李若曦','13910000038','stu038@cscats.edu.cn','20241038','国际经济与贸易','2024级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。希望加入技术型队伍，负责答辩与对外展示。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (44,'student41','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩归远','13910000039','stu039@cscats.edu.cn','20211039','应用化学','2021级','在实验室参与过材料性能测试，熟悉实验设计与数据记录规范。想加入科研类竞赛队伍，承担实验与数据整理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (45,'student42','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','冯知夏','13910000040','stu040@cscats.edu.cn','20211040','数字媒体艺术','2021级','参与过产品界面改版，负责视觉规范与交互细节打磨。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (46,'student43','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','曹依诺','13910000041','stu041@cscats.edu.cn','20221041','数字媒体艺术','2022级','做过短视频剪辑与动效包装，作品在校园媒体平台发布。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (47,'student44','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','赵初晴','13910000042','stu042@cscats.edu.cn','20241042','信息与计算科学','2024级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (48,'student45','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','张归远','13910000043','stu043@cscats.edu.cn','20221043','数据科学与大数据技术','2022级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (49,'student46','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','谢雅雯','13910000044','stu044@cscats.edu.cn','20241044','人工智能','2024级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (50,'student47','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王书豪','13910000045','stu045@cscats.edu.cn','20221045','工商管理','2022级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (51,'student48','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','罗泽宇','13910000046','stu046@cscats.edu.cn','20231046','软件工程','2023级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (52,'student49','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁泽宇','13910000047','stu047@cscats.edu.cn','20231047','播音与主持艺术','2023级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (53,'student50','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','何星宇','13910000048','stu048@cscats.edu.cn','20231048','经济统计学','2023级','做过市场调研项目，负责问卷设计、数据清洗与结论输出。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (54,'student51','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','刘书瑶','13910000049','stu049@cscats.edu.cn','20221049','统计学','2022级','参加过全国大学生数学建模竞赛校赛并获得二等奖，熟悉 MATLAB 与 Python 数据处理。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (55,'student52','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','吴闻笛','13910000050','stu050@cscats.edu.cn','20231050','统计学','2023级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (56,'student53','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','冯晨曦','13910000051','stu051@cscats.edu.cn','20211051','统计学','2021级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (57,'student54','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','刘诗涵','13910000052','stu052@cscats.edu.cn','20231052','自动化','2023级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。希望找到算法与文案伙伴，把作品完整呈现出来。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (58,'student55','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','李天佑','13910000053','stu053@cscats.edu.cn','20211053','人工智能','2021级','有 ACM 校赛经历，常用 Python 做数据清洗与可视化，代码习惯良好。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (59,'student56','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','吴亦凡','13910000054','stu054@cscats.edu.cn','20221054','人工智能','2022级','有 ACM 校赛经历，常用 Python 做数据清洗与可视化，代码习惯良好。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (60,'student57','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','林长歌','13910000055','stu055@cscats.edu.cn','20231055','数学与应用数学','2023级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (61,'student58','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙皓轩','13910000056','stu056@cscats.edu.cn','20211056','播音与主持艺术','2021级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (62,'student59','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','赵允诺','13910000057','stu057@cscats.edu.cn','20211057','新闻学','2021级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (63,'student60','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙志强','13910000058','stu058@cscats.edu.cn','20241058','数字媒体艺术','2024级','做过短视频剪辑与动效包装，作品在校园媒体平台发布。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (64,'student61','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','刘景行','13910000059','stu059@cscats.edu.cn','20241059','微电子科学与工程','2024级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。希望找到算法与文案伙伴，把作品完整呈现出来。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (65,'student62','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','徐天佑','13910000060','stu060@cscats.edu.cn','20221060','金融学','2022级','做过市场调研项目，负责问卷设计、数据清洗与结论输出。希望找到建模与文案队友，一起完成商业分析类竞赛。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (66,'student63','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','曹诗涵','13910000061','stu061@cscats.edu.cn','20221061','计算机科学与技术','2022级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (67,'student64','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王雅雯','13910000062','stu062@cscats.edu.cn','20241062','生物技术','2024级','做过生化实验课设，能独立完成实验方案与结果分析。想加入科研类竞赛队伍，承担实验与数据整理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (68,'student65','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','李明轩','13910000063','stu063@cscats.edu.cn','20231063','软件工程','2023级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (69,'student66','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','高志强','13910000064','stu064@cscats.edu.cn','20241064','微电子科学与工程','2024级','做过单片机与传感器综合课设，熟悉电路调试和嵌入式程序烧录。希望找到算法与文案伙伴，把作品完整呈现出来。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (70,'student67','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','李一鸣','13910000065','stu065@cscats.edu.cn','20211065','工商管理','2021级','运营过学院公众号，累计撰写推文四十余篇，擅长把技术内容讲清楚。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (71,'student68','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','马明轩','13910000066','stu066@cscats.edu.cn','20241066','汉语言文学','2024级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (72,'student69','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','唐佳怡','13910000067','stu067@cscats.edu.cn','20221067','工业设计','2022级','参与过产品界面改版，负责视觉规范与交互细节打磨。希望找技术伙伴把设计稿真正落地。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (73,'student70','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','朱慕白','13910000068','stu068@cscats.edu.cn','20231068','计算机科学与技术','2023级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (74,'student71','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','胡一鸣','13910000069','stu069@cscats.edu.cn','20211069','数学与应用数学','2021级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (75,'student72','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','许令仪','13910000070','stu070@cscats.edu.cn','20231070','微电子科学与工程','2023级','参加过电子设计竞赛校赛，负责硬件选型、焊接与联调。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (76,'student73','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','刘雨轩','13910000071','stu071@cscats.edu.cn','20211071','信息与计算科学','2021级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (77,'student74','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','唐泽宇','13910000072','stu072@cscats.edu.cn','20231072','金融学','2023级','做过市场调研项目，负责问卷设计、数据清洗与结论输出。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (78,'student75','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁初晴','13910000073','stu073@cscats.edu.cn','20211073','数学与应用数学','2021级','系统学习过运筹学与概率统计，完成过两个预测类课程项目，习惯用模型解释现实问题。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (79,'student76','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','吴思远','13910000074','stu074@cscats.edu.cn','20231074','统计学','2023级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (80,'student77','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','陈志强','13910000075','stu075@cscats.edu.cn','20231075','人工智能','2023级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (81,'student78','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁婉清','13910000076','stu076@cscats.edu.cn','20241076','材料科学与工程','2024级','在实验室参与过材料性能测试，熟悉实验设计与数据记录规范。希望找到建模与答辩伙伴，把实验结果转化成完整作品。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (82,'student79','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','谢归远','13910000077','stu077@cscats.edu.cn','20221077','汉语言文学','2022级','运营过学院公众号，累计撰写推文四十余篇，擅长把技术内容讲清楚。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (83,'student80','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','曹嘉欣','13910000078','stu078@cscats.edu.cn','20241078','数据科学与大数据技术','2024级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (84,'student81','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋博文','13910000079','stu079@cscats.edu.cn','20211079','汉语言文学','2021级','参加过创新创业大赛校赛，负责项目文案与申报材料整理。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (85,'student82','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙子涵','13910000080','stu080@cscats.edu.cn','20241080','人工智能','2024级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (86,'student83','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','高疏桐','13910000081','stu081@cscats.edu.cn','20231081','人工智能','2023级','有 ACM 校赛经历，常用 Python 做数据清洗与可视化，代码习惯良好。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (87,'student84','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','冯子涵','13910000082','stu082@cscats.edu.cn','20241082','信息管理与信息系统','2024级','擅长用数据讲故事，完成过多份商业分析报告。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (88,'student85','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王睿哲','13910000083','stu083@cscats.edu.cn','20241083','微电子科学与工程','2024级','在实验室参与过智能小车项目，能看懂原理图并排查硬件故障。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (89,'student86','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','郑星宇','13910000084','stu084@cscats.edu.cn','20231084','金融学','2023级','在券商完成过一段行业研究实习，熟练使用 Excel 与 Python 做数据分析。希望找到建模与文案队友，一起完成商业分析类竞赛。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (90,'student87','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','郭天佑','13910000085','stu085@cscats.edu.cn','20231085','国际经济与贸易','2023级','担任过校级比赛答辩主讲，表达清晰，能控场并应对评委追问。希望加入技术型队伍，负责答辩与对外展示。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (91,'student88','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩明轩','13910000086','stu086@cscats.edu.cn','20231086','统计学','2023级','做过校赛建模题的全流程训练，负责模型假设、求解与论文建模部分。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (92,'student89','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙语嫣','13910000087','stu087@cscats.edu.cn','20231087','汉语言文学','2023级','运营过学院公众号，累计撰写推文四十余篇，擅长把技术内容讲清楚。希望找技术与设计伙伴，把项目讲成一个好故事。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (93,'student90','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','宋依诺','13910000088','stu088@cscats.edu.cn','20221088','视觉传达设计','2022级','完成过三套品牌视觉设计，熟悉 Figma 与 Adobe 全家桶，能独立产出高保真原型。希望找技术伙伴把设计稿真正落地。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (94,'student91','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','刘书豪','13910000089','stu089@cscats.edu.cn','20231089','播音与主持艺术','2023级','有主持与路演经验，擅长把复杂方案压缩成五分钟陈述。希望加入技术型队伍，负责答辩与对外展示。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (95,'student92','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','梁令仪','13910000090','stu090@cscats.edu.cn','20211090','汉语言文学','2021级','运营过学院公众号，累计撰写推文四十余篇，擅长把技术内容讲清楚。想加入一支有技术底子的队伍，承担文案与策划工作。',27,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (96,'student93','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','郭清扬','13910000091','stu091@cscats.edu.cn','20241091','软件工程','2024级','参与过大学生创新创业训练计划，负责系统开发与部署，能快速上手新技术。希望和有建模、文案特长的同学组队打比赛。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (97,'student94','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','曹慕白','13910000092','stu092@cscats.edu.cn','20231092','信息与计算科学','2023级','参加过全国大学生数学建模竞赛校赛并获得二等奖，熟悉 MATLAB 与 Python 数据处理。希望找到编程与写作能力互补的队友一起冲击省赛。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (98,'student95','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','许梓涵','13910000093','stu093@cscats.edu.cn','20211093','经济学','2021级','做过市场调研项目，负责问卷设计、数据清洗与结论输出。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (99,'student96','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','孙思远','13910000094','stu094@cscats.edu.cn','20221094','自动化','2022级','做过单片机与传感器综合课设，熟悉电路调试和嵌入式程序烧录。想加入工程类竞赛队伍，承担硬件实现与调试工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (100,'student97','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','朱佳怡','13910000095','stu095@cscats.edu.cn','20231095','环境设计','2023级','完成过三套品牌视觉设计，熟悉 Figma 与 Adobe 全家桶，能独立产出高保真原型。想加入一支重视作品呈现的队伍，承担视觉与多媒体工作。',29,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (101,'student98','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','王锦程','13910000096','stu096@cscats.edu.cn','20241096','翻译','2024级','有主持与路演经验，擅长把复杂方案压缩成五分钟陈述。想找一支有成熟作品的队伍，一起打磨路演。',28,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (102,'student99','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','韩书豪','13910000097','stu097@cscats.edu.cn','20221097','信息与计算科学','2022级','参加过全国大学生数学建模竞赛校赛并获得二等奖，熟悉 MATLAB 与 Python 数据处理。想加入一支执行力强的队伍，承担建模与数据分析工作。',25,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (103,'student100','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','吴令仪','13910000098','stu098@cscats.edu.cn','20211098','材料科学与工程','2021级','在实验室参与过材料性能测试，熟悉实验设计与数据记录规范。希望找到建模与答辩伙伴，把实验结果转化成完整作品。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (104,'student101','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','唐一诺','13910000099','stu099@cscats.edu.cn','20211099','计算机科学与技术','2021级','熟悉 Java 与 Python，做过两个 Web 项目，能独立完成后端接口与数据库设计。想加入一支目标明确的队伍，承担开发与数据处理工作。',26,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);
INSERT INTO `user` (`id`, `username`, `password`, `real_name`, `phone`, `email`, `student_no`, `major`, `grade`, `bio`, `role_tag_id`, `avatar`, `role`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (105,'student102','$2a$10$xtv1Mes2X6XY9E36aw8uzO3A8T2uPeFXXPh9ECUaSwrpxfD.mCptC','罗望舒','13910000100','stu100@cscats.edu.cn','20211100','信息管理与信息系统','2021级','擅长用数据讲故事，完成过多份商业分析报告。想加入一支数据驱动的队伍，承担分析与报告撰写工作。',30,NULL,'STUDENT',1,'2026-12-03 18:53:06','2026-12-03 18:53:06',0);

-- ---------------- 学生技能与竞赛意向 ----------------
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (21,5,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-02 20:13:50');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (22,5,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-02 20:13:50');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (23,5,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-02 20:13:50');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (24,5,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-02 20:13:50');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (25,4,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-02 21:55:28');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (26,4,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-02 21:55:28');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (27,4,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-02 21:55:28');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (28,4,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-02 21:55:28');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (29,4,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-02 21:55:28');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (30,6,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (31,6,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (32,6,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (33,7,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (34,7,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (35,8,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (36,8,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (37,8,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (38,8,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (39,8,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (40,9,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (41,9,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (42,9,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (43,10,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (44,10,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (45,10,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (46,10,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (47,10,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (48,11,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (49,11,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (50,11,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (51,11,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (52,12,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (53,12,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (54,12,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (55,12,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (56,12,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (57,13,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (58,13,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (59,13,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (60,13,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (61,14,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (62,14,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (63,14,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (64,14,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (65,15,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (66,15,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (67,15,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (68,15,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (69,16,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (70,16,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (71,16,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (72,16,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (73,16,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (74,17,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (75,17,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (76,17,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (77,17,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (78,17,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='医学健康'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (79,18,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (80,18,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (81,18,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (82,18,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (83,19,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (84,19,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (85,19,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (86,20,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (87,20,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (88,20,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (89,20,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (90,21,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (91,21,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (92,21,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (93,21,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (94,22,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (95,22,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (96,22,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (97,22,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (98,23,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (99,23,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (100,23,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (101,23,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (102,24,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (103,24,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (104,24,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (105,24,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (106,24,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (107,25,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (108,25,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (109,25,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (110,26,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (111,26,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (112,26,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (113,26,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (114,27,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (115,27,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (116,27,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (117,28,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (118,28,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (119,28,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (120,28,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (121,28,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (122,28,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (123,29,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (124,29,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (125,29,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (126,29,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (127,30,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (128,30,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (129,30,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (130,30,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (131,31,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (132,31,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (133,31,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (134,31,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (135,32,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (136,32,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='外文语言'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (137,32,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (138,32,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (139,33,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (140,33,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (141,34,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (142,34,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (143,34,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (144,35,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (145,35,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (146,35,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (147,35,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (148,36,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (149,36,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (150,36,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (151,37,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (152,37,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (153,37,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (154,38,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (155,38,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (156,38,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (157,39,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (158,39,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (159,39,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (160,39,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (161,39,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (162,39,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (163,40,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (164,40,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (165,40,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (166,40,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (167,40,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (168,41,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (169,41,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (170,41,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (171,42,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (172,42,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (173,42,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (174,43,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (175,43,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (176,43,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (177,43,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (178,43,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (179,44,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (180,44,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (181,44,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (182,44,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='医学健康'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (183,44,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (184,45,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (185,45,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (186,45,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (187,45,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (188,45,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (189,45,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (190,46,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (191,46,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (192,46,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (193,46,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (194,46,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (195,47,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (196,47,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (197,47,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (198,47,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (199,48,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (200,48,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (201,48,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (202,48,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (203,49,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (204,49,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (205,49,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (206,49,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (207,49,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (208,50,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (209,50,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (210,50,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (211,50,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (212,50,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (213,50,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (214,51,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (215,51,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (216,51,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (217,51,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (218,52,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (219,52,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='外文语言'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (220,52,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (221,52,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (222,52,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (223,53,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (224,53,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (225,53,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (226,53,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (227,53,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (228,54,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (229,54,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (230,54,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (231,54,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (232,55,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (233,55,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (234,55,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (235,55,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (236,56,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (237,56,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (238,56,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (239,56,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (240,56,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (241,57,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (242,57,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (243,57,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (244,57,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (245,58,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (246,58,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (247,58,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (248,58,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (249,59,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (250,59,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (251,59,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (252,60,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (253,60,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (254,60,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (255,60,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (256,61,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (257,61,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (258,61,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (259,61,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (260,62,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (261,62,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (262,62,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (263,62,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (264,63,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (265,63,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (266,63,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (267,64,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (268,64,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (269,64,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (270,64,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (271,65,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (272,65,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (273,66,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (274,66,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (275,67,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (276,67,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (277,67,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (278,67,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='医学健康'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (279,68,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (280,68,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (281,68,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (282,68,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (283,69,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (284,69,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (285,69,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (286,70,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (287,70,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (288,70,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (289,70,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (290,71,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (291,71,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (292,71,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (293,71,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (294,71,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (295,71,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (296,72,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (297,72,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (298,72,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (299,72,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (300,73,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (301,73,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (302,73,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (303,73,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (304,74,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (305,74,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (306,74,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (307,74,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (308,74,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (309,75,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (310,75,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (311,75,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (312,75,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (313,75,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (314,76,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (315,76,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (316,76,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (317,76,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (318,76,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (319,77,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (320,77,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (321,77,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (322,77,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (323,78,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (324,78,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (325,78,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (326,79,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (327,79,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (328,79,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (329,79,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (330,79,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (331,80,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (332,80,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (333,80,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (334,80,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (335,80,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (336,81,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (337,81,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (338,81,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (339,82,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (340,82,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (341,82,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (342,82,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (343,82,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (344,82,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (345,83,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (346,83,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (347,83,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (348,83,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (349,84,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (350,84,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (351,84,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (352,84,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (353,84,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (354,85,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (355,85,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (356,85,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (357,85,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (358,85,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (359,86,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (360,86,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (361,86,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (362,86,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (363,86,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (364,87,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (365,87,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (366,87,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (367,87,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (368,87,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (369,88,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (370,88,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (371,88,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (372,88,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (373,88,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (374,89,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (375,89,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (376,89,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (377,90,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (378,90,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (379,90,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (380,91,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (381,91,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (382,91,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (383,91,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (384,92,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (385,92,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (386,92,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (387,92,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (388,93,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (389,93,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (390,93,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (391,93,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (392,94,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (393,94,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (394,94,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (395,95,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='文案撰写'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (396,95,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (397,95,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (398,95,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (399,96,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (400,96,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (401,96,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (402,96,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (403,97,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (404,97,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (405,97,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (406,98,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (407,98,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),40,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (408,98,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (409,98,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (410,99,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (411,99,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (412,99,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='电子电气'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (413,100,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='UI视觉设计'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (414,100,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='设计艺术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (415,100,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (416,101,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='演讲路演'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (417,101,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='外文语言'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (418,101,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='外语人文'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (419,101,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (420,102,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (421,102,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='视频多媒体'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (422,102,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (423,102,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (424,103,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='实验科研'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (425,103,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='工程硬件'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (426,103,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数理建模'),20,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (427,103,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='能源化工'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (428,103,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='医学健康'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (429,103,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='机械工程'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (430,104,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='编程开发'),95,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (431,104,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='信息技术'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (432,104,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (433,105,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='数据分析'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (434,105,(SELECT `id` FROM `tag` WHERE `type`='SKILL' AND `name`='经管商业'),70,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (435,105,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='经管商科'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (436,105,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='数理基础'),NULL,'2026-12-03 18:53:06');
INSERT INTO `user_tag` (`id`, `user_id`, `tag_id`, `proficiency`, `created_at`) VALUES (437,105,(SELECT `id` FROM `tag` WHERE `type`='CATEGORY' AND `name`='创新创业'),NULL,'2026-12-03 18:53:06');

-- ---------------- 招募队伍（含 student2 的「数据先锋小队」） ----------------
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (3,84,1,'逐光建模队','目标冲击国赛一等奖，已有一名建模手，招募编程与论文写作方向的队友。',4,2,'2026-12-20 18:00:00',1,'2026-12-01 20:05:25','2026-12-01 20:09:53',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (4,83,1,'星火创新小队','做可落地的创新创业项目，已有产品与运营，缺技术与视觉设计。',4,2,'2026-12-18 18:00:00',1,'2026-12-01 20:05:25','2026-12-01 20:10:20',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (5,82,1,'岩层结构研究组','建筑土木方向，已有两名成员，招募擅长结构分析与答辩展示的同学。',4,1,'2026-12-25 18:00:00',1,'2026-12-01 20:05:25','2026-12-01 20:05:25',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (8,84,5,'数据先锋小队','参加码蹄杯程序设计大赛，招募建模与文案伙伴。',4,1,'2026-12-20 18:00:00',1,'2026-12-02 22:13:24','2026-12-02 22:13:24',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (10,5,8,'矩阵之外','队内已有建模手，希望补充编程手、文案手，把项目做扎实。',5,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (11,5,54,'数模冲锋队','队内已有建模手，希望补充编程手，把项目做扎实。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (12,5,97,'星轨建模','备赛节奏稳定，每周固定讨论，期待靠谱的编程手、文案手加入。',5,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (13,35,15,'结构有理','队内已有建模手，希望补充编程手，把项目做扎实。',4,2,'2026-12-15 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (14,35,47,'力与美研习社','目标冲击国赛，队内分工明确，欢迎编程手方向的同学一起打磨作品。',4,2,'2026-12-16 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (15,68,40,'数据漫游者','队内已有数据分析，希望补充建模手、文案手，把项目做扎实。',5,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (16,68,65,'样本内外','队内已有数据分析，希望补充建模手、文案手，把项目做扎实。',4,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (17,4,86,'码力全开','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',5,3,'2026-12-19 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (18,4,49,'AC 制造机','队内已有编程手，希望补充建模手、答辩手，把项目做扎实。',5,3,'2026-12-20 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (19,4,58,'算法花园','队内已有编程手，希望补充建模手，把项目做扎实。',4,2,'2026-12-21 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (20,27,27,'蓝桥逐梦','队内已有编程手，希望补充建模手，把项目做扎实。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (21,27,51,'代码织梦','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',5,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (22,38,104,'软创工坊','队内已有编程手，希望补充建模手，把项目做扎实。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (23,38,19,'字节方舟','备赛节奏稳定，每周固定讨论，期待靠谱的建模手加入。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (24,84,68,'码蹄新势力','队内已有编程手，希望补充建模手、答辩手，把项目做扎实。',4,3,'2026-12-12 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (25,83,83,'金砖创客','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',4,2,'2026-12-13 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (26,1,96,'创想引力','队内已有编程手，希望补充建模手、答辩手，把项目做扎实。',4,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (27,1,31,'向新而行','备赛节奏稳定，每周固定讨论，期待靠谱的编程手、文案手加入。',4,3,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (28,3,95,'挑战者联盟','目标冲击国赛，队内分工明确，欢迎编程手方向的同学一起打磨作品。',4,2,'2026-12-16 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (29,3,23,'敢闯会创','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',4,2,'2026-12-17 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (30,6,75,'芯火相传','备赛节奏稳定，每周固定讨论，期待靠谱的编程手、答辩手加入。',4,3,'2026-12-18 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (31,6,69,'电路诗人','目标冲击国赛，队内分工明确，欢迎编程手方向的同学一起打磨作品。',5,3,'2026-12-19 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (32,43,6,'嵌入未来','备赛节奏稳定，每周固定讨论，期待靠谱的编程手、答辩手加入。',4,3,'2026-12-20 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (33,43,39,'芯片漫游','备赛节奏稳定，每周固定讨论，期待靠谱的编程手加入。',4,2,'2026-12-21 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (34,8,88,'机电先锋','队内已有编程手，希望补充编程手，把项目做扎实。',4,2,'2026-12-22 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (35,8,24,'机构研究所','队内已有编程手，希望补充编程手、答辩手，把项目做扎实。',5,3,'2026-12-23 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (36,10,20,'灵感事务所','备赛节奏稳定，每周固定讨论，期待靠谱的编程手加入。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (37,10,30,'像素工坊','备赛节奏稳定，每周固定讨论，期待靠谱的编程手加入。',4,2,'2026-12-05 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (38,34,100,'未来视觉','备赛节奏稳定，每周固定讨论，期待靠谱的编程手加入。',4,2,'2026-12-12 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (39,34,63,'色彩叙事','备赛节奏稳定，每周固定讨论，期待靠谱的编程手、文案手加入。',4,3,'2026-12-13 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (40,20,35,'数析社','备赛节奏稳定，每周固定讨论，期待靠谱的建模手加入。',4,2,'2026-12-14 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (41,20,53,'消费观察局','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',4,2,'2026-12-15 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (42,12,62,'电商新锐','队内已有文案手，希望补充编程手，把项目做扎实。',4,2,'2026-12-16 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (43,47,34,'商海拾贝','备赛节奏稳定，每周固定讨论，期待靠谱的建模手、文案手加入。',5,3,'2026-12-17 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (44,15,94,'语你同行','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',4,2,'2026-12-18 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (45,15,70,'CrossTalk','队内已有答辩手，希望补充建模手，把项目做扎实。',4,2,'2026-12-19 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (46,18,14,'化 young 未来','队内已有编程手，希望补充建模手，把项目做扎实。',4,2,'2026-12-20 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (47,52,71,'绿能小队','目标冲击国赛，队内分工明确，欢迎建模手方向的同学一起打磨作品。',4,3,'2026-12-21 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (48,7,46,'生命解码','备赛节奏稳定，每周固定讨论，期待靠谱的建模手、答辩手加入。',4,3,'2026-12-22 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);
INSERT INTO `team` (`id`, `competition_id`, `leader_id`, `name`, `intro`, `member_limit`, `member_count`, `recruit_deadline`, `status`, `created_at`, `updated_at`, `deleted`) VALUES (49,44,93,'细胞漫游','队内已有编程手，希望补充建模手、答辩手，把项目做扎实。',5,3,'2026-12-23 18:00:00',1,'2026-12-03 18:58:00','2026-12-03 18:58:00',0);

-- ---------------- 队伍成员 ----------------
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (3,3,1,'LEADER',NULL,1,'2026-12-01 20:05:25');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (4,4,1,'LEADER',NULL,1,'2026-12-01 20:05:25');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (5,5,1,'LEADER',NULL,1,'2026-12-01 20:05:25');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (6,3,4,'MEMBER',NULL,1,'2026-12-01 20:09:53');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (7,4,4,'MEMBER',NULL,1,'2026-12-01 20:10:20');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (10,8,5,'LEADER',NULL,1,'2026-12-02 22:13:24');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (12,10,8,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (13,10,80,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (14,10,18,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (15,11,54,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (16,11,36,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (17,12,97,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (18,12,85,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (19,12,92,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (20,13,15,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (21,13,48,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (22,14,47,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (23,14,59,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (24,15,40,'LEADER',30,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (25,15,79,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (26,15,10,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (27,16,65,'LEADER',30,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (28,16,76,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (29,16,84,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (30,17,86,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (31,17,55,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (32,17,90,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (33,18,49,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (34,18,91,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (35,18,61,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (36,19,58,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (37,19,33,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (38,20,27,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (39,20,74,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (40,21,51,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (41,21,37,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (42,21,43,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (43,22,104,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (44,22,102,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (45,23,19,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (46,23,60,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (47,24,68,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (48,24,9,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (49,24,7,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (50,25,83,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (51,25,78,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (52,26,96,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (53,26,56,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (54,26,12,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (55,27,31,'LEADER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (56,27,66,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (57,27,16,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (58,28,95,'LEADER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (59,28,73,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (60,29,23,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (61,29,89,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (62,30,75,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (63,30,57,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (64,30,32,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (65,31,69,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (66,31,42,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (67,31,25,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (68,32,6,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (69,32,99,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (70,32,52,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (71,33,39,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (72,33,11,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (73,34,88,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (74,34,64,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (75,35,24,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (76,35,41,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (77,35,101,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (78,36,20,'LEADER',29,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (79,36,81,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (80,37,30,'LEADER',29,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (81,37,17,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (82,38,100,'LEADER',29,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (83,38,44,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (84,39,63,'LEADER',29,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (85,39,103,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (86,39,29,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (87,40,35,'LEADER',30,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (88,40,98,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (89,41,53,'LEADER',30,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (90,41,105,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (91,42,62,'LEADER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (92,42,67,'MEMBER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (93,43,34,'LEADER',30,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (94,43,87,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (95,43,50,'MEMBER',27,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (96,44,94,'LEADER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (97,44,77,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (98,45,70,'LEADER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (99,45,21,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (100,46,14,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (101,46,38,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (102,47,71,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (103,47,82,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (104,47,45,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (105,48,46,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (106,48,72,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (107,48,13,'MEMBER',28,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (108,49,93,'LEADER',26,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (109,49,28,'MEMBER',25,1,'2026-12-03 18:58:00');
INSERT INTO `team_member` (`id`, `team_id`, `user_id`, `role`, `role_tag_id`, `status`, `joined_at`) VALUES (110,49,26,'MEMBER',28,1,'2026-12-03 18:58:00');

-- ---------------- 队伍招新角色 ----------------
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (5,3,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),2);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (6,3,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (7,4,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (8,4,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='设计手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (9,5,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (12,8,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (13,8,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (14,10,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (15,10,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (16,11,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (17,11,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (18,12,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (19,12,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (20,13,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (21,13,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (22,14,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (23,14,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (24,15,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (25,15,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (26,16,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (27,16,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (28,17,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (29,17,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (30,18,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (31,18,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (32,19,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (33,19,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (34,20,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (35,20,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (36,21,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (37,21,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (38,22,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (39,22,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (40,23,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (41,23,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (42,24,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (43,24,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (44,25,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (45,25,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (46,26,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (47,26,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (48,27,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (49,27,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (50,28,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (51,28,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='设计手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (52,29,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (53,29,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (54,30,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (55,30,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (56,31,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (57,31,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (58,32,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (59,32,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (60,33,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (61,33,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (62,34,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (63,34,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (64,35,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (65,35,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (66,36,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (67,36,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (68,37,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (69,37,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (70,38,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (71,38,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (72,39,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (73,39,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (74,40,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (75,40,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (76,41,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (77,41,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (78,42,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (79,42,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='设计手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (80,43,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (81,43,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (82,44,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (83,44,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (84,45,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (85,45,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (86,46,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (87,46,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (88,47,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (89,47,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (90,48,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (91,48,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (92,49,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1);
INSERT INTO `team_role_need` (`id`, `team_id`, `role_tag_id`, `need_count`) VALUES (93,49,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1);

-- ---------------- 收藏 ----------------
INSERT INTO `favorite` (`id`, `user_id`, `competition_id`, `created_at`) VALUES (3,4,84,'2026-12-02 20:10:29');

-- ---------------- 站内通知 ----------------
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (1,1,'APPLY','收到新的入队申请','林同学 申请加入「岩层结构研究组」，请及时处理。','/applications',3,1,'2026-12-02 20:01:55');
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (2,4,'AUDIT','入队申请未通过','你申请加入「岩层结构研究组」未通过。队长备注：?????','/applications',3,1,'2026-12-02 20:01:55');
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (3,1,'APPLY','收到新的入队申请','林同学 申请加入「岩层结构研究组」，请及时处理。','/applications',4,1,'2026-12-02 20:03:12');
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (4,4,'AUDIT','入队申请未通过','你申请加入「岩层结构研究组」未通过。队长备注：名额已满，欢迎下次加入','/applications',4,1,'2026-12-02 20:03:12');
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (5,5,'APPLY','收到新的入队申请','林同学 申请加入「解散验证小队」，请及时处理。','/applications',5,1,'2026-12-02 20:17:40');
INSERT INTO `notification` (`id`, `user_id`, `type`, `title`, `content`, `link`, `biz_id`, `is_read`, `created_at`) VALUES (6,5,'SYSTEM','队伍已被解散','你所在的队伍「解散验证小队」已被管理员解散，可重新组队或申请其他队伍。','/teams',7,0,'2026-12-02 20:17:40');

-- ---------------- 公告（排除已删除的测试公告） ----------------
INSERT INTO `announcement` (`id`, `title`, `content`, `category`, `is_top`, `status`, `created_by`, `created_at`, `updated_at`, `deleted`) VALUES (1,'竞遇平台试运行公告','欢迎使用竞遇（CSCATS）大学生学科竞赛聚合组队平台。\n\n试运行期间如遇问题，请通过消息中心联系管理员。','系统公告',1,1,1,'2026-12-02 20:28:24','2026-12-02 20:28:24',0);
INSERT INTO `announcement` (`id`, `title`, `content`, `category`, `is_top`, `status`, `created_by`, `created_at`, `updated_at`, `deleted`) VALUES (2,'竞赛报名截止提醒（更新）','报名材料提交截止时间调整为本周日 23:59。','竞赛通知',0,0,1,'2026-12-02 20:28:24','2026-12-02 20:28:24',0);

-- ---------------- 公告已读记录 ----------------
INSERT INTO `announcement_read` (`id`, `announcement_id`, `user_id`, `read_at`) VALUES (1,1,4,'2026-12-02 20:31:16');

-- ---------------- 组队申请记录 ----------------
INSERT INTO `team_request` (`id`, `team_id`, `type`, `from_user_id`, `to_user_id`, `reason`, `status`, `handle_remark`, `handled_at`, `created_at`, `updated_at`) VALUES (1,3,'APPLY',4,1,'熟悉 Python 与数据分析，可投入每周 10 小时。',1,'欢迎加入','2026-12-01 20:09:54','2026-12-01 20:09:53','2026-12-01 20:09:54');
INSERT INTO `team_request` (`id`, `team_id`, `type`, `from_user_id`, `to_user_id`, `reason`, `status`, `handle_remark`, `handled_at`, `created_at`, `updated_at`) VALUES (2,4,'APPLY',4,1,'做过创新项目，能承担技术与视觉设计衔接。',1,NULL,'2026-12-01 20:10:21','2026-12-01 20:10:01','2026-12-01 20:10:21');
INSERT INTO `team_request` (`id`, `team_id`, `type`, `from_user_id`, `to_user_id`, `reason`, `status`, `handle_remark`, `handled_at`, `created_at`, `updated_at`) VALUES (3,5,'APPLY',4,1,'??????',2,'?????','2026-12-02 20:01:55','2026-12-02 20:01:55','2026-12-02 20:01:55');
INSERT INTO `team_request` (`id`, `team_id`, `type`, `from_user_id`, `to_user_id`, `reason`, `status`, `handle_remark`, `handled_at`, `created_at`, `updated_at`) VALUES (4,5,'APPLY',4,1,'通知编码验证',2,'名额已满，欢迎下次加入','2026-12-02 20:03:13','2026-12-02 20:03:12','2026-12-02 20:03:13');

-- ---------------- 操作日志示例 ----------------
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (1,1,'admin','ADMIN','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,65,'2026-11-30 21:07:17');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (2,1,'admin','ADMIN','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,60,'2026-11-30 21:13:41');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (3,1,'admin','ADMIN','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,33,'2026-11-30 21:13:45');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (4,1,'admin','ADMIN','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,53,'2026-11-30 22:38:40');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (5,1,'admin','ADMIN','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,26,'2026-11-30 22:38:46');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (6,5,'student2','STUDENT','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,68,'2026-12-02 20:13:50');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (7,1,'admin','ADMIN','标签','新增','AdminTagController.create(..)','[{\"type\":\"LEVEL\",\"name\":\"操作日志验证标签\",\"sort\":99,\"status\":1}]','127.0.0.1',1,NULL,26,'2026-12-02 20:25:11');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (8,1,'admin','ADMIN','标签','删除','AdminTagController.delete(..)','[59]','127.0.0.1',1,NULL,18,'2026-12-02 20:25:12');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (9,1,'admin','ADMIN','公告','新增','AdminAnnouncementController.create(..)',NULL,'127.0.0.1',1,NULL,34,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (10,1,'admin','ADMIN','公告','新增','AdminAnnouncementController.create(..)',NULL,'127.0.0.1',1,NULL,9,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (11,1,'admin','ADMIN','公告','新增','AdminAnnouncementController.create(..)',NULL,'127.0.0.1',1,NULL,6,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (12,1,'admin','ADMIN','公告','修改','AdminAnnouncementController.update(..)','[2,{\"title\":\"竞赛报名截止提醒（更新）\",\"content\":\"报名材料提交截止时间调整为本周日 23:59。\",\"category\":\"竞赛通知\",\"isTop\":0,\"status\":0}]','127.0.0.1',1,NULL,14,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (13,1,'admin','ADMIN','公告','置顶','AdminAnnouncementController.updateTop(..)','[2,1]','127.0.0.1',1,NULL,8,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (14,1,'admin','ADMIN','公告','置顶','AdminAnnouncementController.updateTop(..)','[2,0]','127.0.0.1',1,NULL,9,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (15,1,'admin','ADMIN','公告','发布撤回','AdminAnnouncementController.updateStatus(..)','[2,1]','127.0.0.1',1,NULL,10,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (16,1,'admin','ADMIN','公告','发布撤回','AdminAnnouncementController.updateStatus(..)','[2,0]','127.0.0.1',1,NULL,8,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (17,1,'admin','ADMIN','公告','删除','AdminAnnouncementController.delete(..)','[3]','127.0.0.1',1,NULL,9,'2026-12-02 20:28:24');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (18,4,'student1','STUDENT','个人档案','修改','ProfileController.update(..)',NULL,'127.0.0.1',1,NULL,33,'2026-12-02 21:55:28');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (19,1,'admin','ADMIN','公告','新增','AdminAnnouncementController.create(..)',NULL,'127.0.0.1',1,NULL,13,'2026-12-02 22:20:19');
INSERT INTO `operation_log` (`id`, `user_id`, `username`, `role`, `module`, `action`, `method`, `params`, `ip`, `result`, `error_msg`, `cost_ms`, `created_at`) VALUES (20,1,'admin','ADMIN','公告','删除','AdminAnnouncementController.delete(..)','[4]','127.0.0.1',1,NULL,6,'2026-12-02 22:20:19');

COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
-- 参赛形式与角色模板
-- 竞赛参赛形式与角色模板（按类型模板 + 个别覆盖）
INSERT INTO `tag` (`type`, `name`, `sort`, `status`)
SELECT 'ROLE', '硬件手', 7, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `tag` WHERE `type` = 'ROLE' AND `name` = '硬件手');

INSERT INTO `tag` (`type`, `name`, `sort`, `status`)
SELECT 'ROLE', '论文写作', 8, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `tag` WHERE `type` = 'ROLE' AND `name` = '论文写作');

DELETE FROM `competition_format`;
INSERT INTO `competition_format` (`competition_id`, `mode`)
SELECT `id`,
       CASE
           WHEN `id` IN (27, 32, 42, 53, 56, 58, 81, 82, 84) THEN 'SOLO'
           WHEN `id` IN (10, 15, 16, 21, 25, 28, 34, 35, 50, 57, 59, 79) THEN 'MIXED'
           ELSE 'TEAM'
       END
FROM `competition`
WHERE `deleted` = 0;

DELETE FROM `competition_role`;
INSERT IGNORE INTO `competition_role` (`competition_id`, `role_tag_id`, `sort`)
SELECT ct.`competition_id`, tg.`id`, tpl.`sort`
FROM `competition_tag` ct
JOIN `tag` cat ON cat.`id` = ct.`tag_id` AND cat.`type` = 'CATEGORY'
JOIN (
    SELECT '创新创业' AS `category`, '文案手' AS `role_name`, 1 AS `sort`
    UNION ALL SELECT '创新创业', '答辩手', 2
    UNION ALL SELECT '创新创业', '数据分析', 3
    UNION ALL SELECT '创新创业', '设计手', 4
    UNION ALL SELECT '信息技术', '编程手', 1
    UNION ALL SELECT '信息技术', '数据分析', 2
    UNION ALL SELECT '电子电气', '硬件手', 1
    UNION ALL SELECT '电子电气', '编程手', 2
    UNION ALL SELECT '电子电气', '论文写作', 3
    UNION ALL SELECT '电子电气', '答辩手', 4
    UNION ALL SELECT '机械工程', '设计手', 1
    UNION ALL SELECT '机械工程', '建模手', 2
    UNION ALL SELECT '机械工程', '硬件手', 3
    UNION ALL SELECT '机械工程', '答辩手', 4
    UNION ALL SELECT '建筑土木', '设计手', 1
    UNION ALL SELECT '建筑土木', '建模手', 2
    UNION ALL SELECT '建筑土木', '论文写作', 3
    UNION ALL SELECT '建筑土木', '答辩手', 4
    UNION ALL SELECT '设计艺术', '设计手', 1
    UNION ALL SELECT '设计艺术', '文案手', 2
    UNION ALL SELECT '经管商科', '数据分析', 1
    UNION ALL SELECT '经管商科', '文案手', 2
    UNION ALL SELECT '经管商科', '答辩手', 3
    UNION ALL SELECT '外语人文', '文案手', 1
    UNION ALL SELECT '外语人文', '答辩手', 2
    UNION ALL SELECT '能源化工', '建模手', 1
    UNION ALL SELECT '能源化工', '编程手', 2
    UNION ALL SELECT '能源化工', '论文写作', 3
    UNION ALL SELECT '能源化工', '答辩手', 4
    UNION ALL SELECT '医学健康', '数据分析', 1
    UNION ALL SELECT '医学健康', '论文写作', 2
    UNION ALL SELECT '医学健康', '答辩手', 3
    UNION ALL SELECT '高职技能', '编程手', 1
    UNION ALL SELECT '高职技能', '设计手', 2
    UNION ALL SELECT '高职技能', '文案手', 3
    UNION ALL SELECT '高职技能', '答辩手', 4
    UNION ALL SELECT '数理基础', '建模手', 1
    UNION ALL SELECT '数理基础', '编程手', 2
    UNION ALL SELECT '数理基础', '论文写作', 3
    UNION ALL SELECT '数理基础', '答辩手', 4
) tpl ON tpl.`category` = cat.`name`
JOIN `tag` tg ON tg.`type` = 'ROLE' AND tg.`name` = tpl.`role_name`
JOIN `competition_format` f ON f.`competition_id` = ct.`competition_id` AND f.`mode` <> 'SOLO';

-- 个别覆盖：ACM-ICPC 只保留编程手
DELETE cr FROM `competition_role` cr
JOIN `tag` tg ON tg.`id` = cr.`role_tag_id`
WHERE cr.`competition_id` = 4 AND tg.`name` <> '编程手';

-- 个人赛下的存量队伍直接下架
DELETE tm FROM `team_member` tm
JOIN `team` t ON t.`id` = tm.`team_id`
JOIN `competition_format` f ON f.`competition_id` = t.`competition_id` AND f.`mode` = 'SOLO';

DELETE trn FROM `team_role_need` trn
JOIN `team` t ON t.`id` = trn.`team_id`
JOIN `competition_format` f ON f.`competition_id` = t.`competition_id` AND f.`mode` = 'SOLO';

DELETE tr FROM `team_request` tr
JOIN `team` t ON t.`id` = tr.`team_id`
JOIN `competition_format` f ON f.`competition_id` = t.`competition_id` AND f.`mode` = 'SOLO';

DELETE tmsg FROM `team_message` tmsg
JOIN `team` t ON t.`id` = tmsg.`team_id`
JOIN `competition_format` f ON f.`competition_id` = t.`competition_id` AND f.`mode` = 'SOLO';

DELETE t FROM `team` t
JOIN `competition_format` f ON f.`competition_id` = t.`competition_id` AND f.`mode` = 'SOLO';

-- 清理竞赛不允许的队内角色需求
DELETE trn FROM `team_role_need` trn
JOIN `team` t ON t.`id` = trn.`team_id`
WHERE NOT EXISTS (
    SELECT 1 FROM `competition_role` cr
    WHERE cr.`competition_id` = t.`competition_id`
      AND cr.`role_tag_id` = trn.`role_tag_id`
);

-- 赛制复核调整
-- 按复核结论调整：周培源改为个人赛，外研社补充赛道说明
UPDATE `competition_format` SET `mode` = 'SOLO' WHERE `competition_id` = 35;

DELETE FROM `competition_role` WHERE `competition_id` = 35;

DELETE tm FROM `team_member` tm
JOIN `team` t ON t.`id` = tm.`team_id`
WHERE t.`competition_id` = 35;

DELETE trn FROM `team_role_need` trn
JOIN `team` t ON t.`id` = trn.`team_id`
WHERE t.`competition_id` = 35;

DELETE tr FROM `team_request` tr
JOIN `team` t ON t.`id` = tr.`team_id`
WHERE t.`competition_id` = 35;

DELETE tmsg FROM `team_message` tmsg
JOIN `team` t ON t.`id` = tmsg.`team_id`
WHERE t.`competition_id` = 35;

DELETE FROM `team` WHERE `competition_id` = 35;

UPDATE `competition`
SET `remark` = '演讲、写作、阅读为个人赛；辩论赛道需组队，请按所在赛道要求参赛。'
WHERE `id` = 15;

UPDATE `competition`
SET `remark` = '个人赛；团体赛由学校从个人赛学生中选拔组队，平台仅展示个人参赛信息。'
WHERE `id` = 35;

-- 赛制角色复核、队伍清理、学生简介重写

-- 最终覆盖：赛制、角色模板、队伍需求与简介、学生简介
DELETE FROM `competition_format`;
INSERT INTO `competition_format` (`competition_id`, `mode`) VALUES (1,'TEAM'),(2,'TEAM'),(3,'TEAM'),(4,'TEAM'),(5,'TEAM'),(6,'TEAM'),(7,'TEAM'),(8,'TEAM'),(9,'TEAM'),(10,'MIXED'),(11,'TEAM'),(12,'TEAM'),(13,'TEAM'),(14,'TEAM'),(15,'SOLO'),(16,'MIXED'),(17,'TEAM'),(18,'TEAM'),(19,'TEAM'),(20,'TEAM'),(21,'MIXED'),(22,'TEAM'),(23,'TEAM'),(24,'TEAM'),(25,'MIXED'),(26,'TEAM'),(27,'SOLO'),(28,'MIXED'),(29,'TEAM'),(30,'TEAM'),(31,'TEAM'),(32,'SOLO'),(33,'TEAM'),(34,'MIXED'),(35,'SOLO'),(36,'TEAM'),(37,'TEAM'),(38,'TEAM'),(39,'TEAM'),(40,'TEAM'),(41,'TEAM'),(42,'TEAM'),(43,'TEAM'),(44,'TEAM'),(45,'TEAM'),(46,'TEAM'),(47,'TEAM'),(48,'TEAM'),(49,'TEAM'),(50,'MIXED'),(51,'TEAM'),(52,'TEAM'),(53,'SOLO'),(54,'TEAM'),(55,'TEAM'),(56,'SOLO'),(57,'MIXED'),(58,'SOLO'),(59,'MIXED'),(60,'TEAM'),(61,'TEAM'),(62,'TEAM'),(63,'TEAM'),(64,'TEAM'),(65,'TEAM'),(66,'TEAM'),(67,'TEAM'),(68,'TEAM'),(69,'TEAM'),(70,'TEAM'),(71,'TEAM'),(72,'TEAM'),(73,'TEAM'),(74,'TEAM'),(75,'TEAM'),(76,'TEAM'),(77,'TEAM'),(78,'TEAM'),(79,'MIXED'),(80,'TEAM'),(81,'SOLO'),(82,'SOLO'),(83,'TEAM'),(84,'SOLO');
DELETE FROM `competition_role`;
INSERT INTO `competition_role` (`competition_id`, `role_tag_id`, `sort`) VALUES (1,27,1),(1,28,2),(1,30,3),(1,29,4),(2,27,1),(2,28,2),(2,30,3),(2,29,4),(3,27,1),(3,28,2),(3,30,3),(3,29,4),(4,26,1),(5,25,1),(5,26,2),(5,61,3),(5,28,4),(6,60,1),(6,26,2),(6,61,3),(6,28,4),(7,30,1),(7,61,2),(7,28,3),(8,29,1),(8,25,2),(8,60,3),(8,26,4),(8,28,5),(9,29,1),(9,25,2),(9,61,3),(9,28,4),(10,29,1),(10,27,2),(11,60,1),(11,26,2),(11,61,3),(11,28,4),(12,30,1),(12,27,2),(12,28,3),(13,29,1),(13,25,2),(13,60,3),(13,26,4),(13,28,5),(14,30,1),(14,27,2),(14,28,3),(16,29,1),(16,27,2),(17,27,1),(17,28,2),(17,30,3),(17,29,4),(18,25,1),(18,26,2),(18,61,3),(18,28,4),(19,29,1),(19,25,2),(19,60,3),(19,26,4),(19,28,5),(20,30,1),(20,27,2),(20,28,3),(21,25,1),(21,29,2),(21,61,3),(22,29,1),(22,25,2),(22,27,3),(23,29,1),(23,25,2),(23,60,3),(23,26,4),(23,28,5),(24,26,1),(24,30,2),(25,26,1),(25,30,2),(25,29,3),(25,27,4),(26,26,1),(26,30,2),(28,29,1),(28,27,2),(29,30,1),(29,61,2),(29,28,3),(30,60,1),(30,26,2),(30,61,3),(30,28,4),(31,60,1),(31,26,2),(31,61,3),(31,28,4),(33,26,1),(33,30,2),(34,29,1),(34,27,2),(36,29,1),(36,25,2),(36,60,3),(36,26,4),(36,28,5),(37,29,1),(37,25,2),(37,60,3),(37,26,4),(37,28,5),(38,26,1),(38,30,2),(39,27,1),(39,28,2),(39,30,3),(39,29,4),(40,29,1),(40,25,2),(40,60,3),(40,26,4),(40,28,5),(41,60,1),(41,26,2),(41,61,3),(41,28,4),(42,26,1),(42,30,2),(42,60,3),(43,60,1),(43,26,2),(43,61,3),(43,28,4),(44,30,1),(44,61,2),(44,28,3),(45,25,1),(45,26,2),(45,61,3),(45,28,4),(46,29,1),(46,25,2),(46,61,3),(46,28,4),(47,30,1),(47,27,2),(47,28,3),(48,30,1),(48,27,2),(48,28,3),(49,29,1),(49,25,2),(49,60,3),(49,26,4),(49,28,5),(50,29,1),(50,27,2),(51,26,1),(51,30,2),(51,60,3),(51,29,4),(52,25,1),(52,26,2),(52,61,3),(52,28,4),(54,27,1),(54,28,2),(54,30,3),(54,29,4),(55,30,1),(55,27,2),(55,28,3),(57,27,1),(57,28,2),(59,29,1),(59,27,2),(60,29,1),(60,25,2),(60,61,3),(60,28,4),(61,25,1),(61,26,2),(61,61,3),(61,28,4),(62,25,1),(62,26,2),(62,61,3),(62,28,4),(63,26,1),(63,30,2),(64,29,1),(64,25,2),(64,61,3),(64,28,4),(65,26,1),(65,30,2),(66,26,1),(66,30,2),(67,30,1),(67,25,2),(67,61,3),(67,28,4),(68,25,1),(68,26,2),(68,61,3),(68,28,4),(69,25,1),(69,26,2),(69,61,3),(69,28,4),(70,30,1),(70,61,2),(70,28,3),(71,29,1),(71,27,2),(72,30,1),(72,27,2),(72,28,3),(73,30,1),(73,27,2),(73,28,3),(74,30,1),(74,27,2),(74,28,3),(75,29,1),(75,25,2),(75,61,3),(75,28,4),(76,26,1),(76,30,2),(77,29,1),(77,25,2),(77,60,3),(77,26,4),(77,28,5),(78,30,1),(78,27,2),(78,28,3),(79,26,1),(79,29,2),(79,27,3),(79,28,4),(80,26,1),(80,60,2),(80,29,3),(80,28,4),(83,26,1),(83,30,2),(83,29,2),(83,27,3),(83,28,4);
DELETE FROM `team_member` WHERE `team_id`=3;
DELETE FROM `team_role_need` WHERE `team_id`=3;
DELETE FROM `team_request` WHERE `team_id`=3;
DELETE FROM `team_message` WHERE `team_id`=3;
DELETE FROM `team` WHERE `id`=3;
DELETE FROM `team_member` WHERE `team_id`=5;
DELETE FROM `team_role_need` WHERE `team_id`=5;
DELETE FROM `team_request` WHERE `team_id`=5;
DELETE FROM `team_message` WHERE `team_id`=5;
DELETE FROM `team` WHERE `id`=5;
DELETE FROM `team_member` WHERE `team_id`=8;
DELETE FROM `team_role_need` WHERE `team_id`=8;
DELETE FROM `team_request` WHERE `team_id`=8;
DELETE FROM `team_message` WHERE `team_id`=8;
DELETE FROM `team` WHERE `id`=8;
DELETE FROM `team_member` WHERE `team_id`=13;
DELETE FROM `team_role_need` WHERE `team_id`=13;
DELETE FROM `team_request` WHERE `team_id`=13;
DELETE FROM `team_message` WHERE `team_id`=13;
DELETE FROM `team` WHERE `id`=13;
DELETE FROM `team_member` WHERE `team_id`=14;
DELETE FROM `team_role_need` WHERE `team_id`=14;
DELETE FROM `team_request` WHERE `team_id`=14;
DELETE FROM `team_message` WHERE `team_id`=14;
DELETE FROM `team` WHERE `id`=14;
DELETE FROM `team_member` WHERE `team_id`=20;
DELETE FROM `team_role_need` WHERE `team_id`=20;
DELETE FROM `team_request` WHERE `team_id`=20;
DELETE FROM `team_message` WHERE `team_id`=20;
DELETE FROM `team` WHERE `id`=20;
DELETE FROM `team_member` WHERE `team_id`=21;
DELETE FROM `team_role_need` WHERE `team_id`=21;
DELETE FROM `team_request` WHERE `team_id`=21;
DELETE FROM `team_message` WHERE `team_id`=21;
DELETE FROM `team` WHERE `id`=21;
DELETE FROM `team_member` WHERE `team_id`=24;
DELETE FROM `team_role_need` WHERE `team_id`=24;
DELETE FROM `team_request` WHERE `team_id`=24;
DELETE FROM `team_message` WHERE `team_id`=24;
DELETE FROM `team` WHERE `id`=24;
DELETE FROM `team_member` WHERE `team_id`=44;
DELETE FROM `team_role_need` WHERE `team_id`=44;
DELETE FROM `team_request` WHERE `team_id`=44;
DELETE FROM `team_message` WHERE `team_id`=44;
DELETE FROM `team` WHERE `id`=44;
DELETE FROM `team_member` WHERE `team_id`=45;
DELETE FROM `team_role_need` WHERE `team_id`=45;
DELETE FROM `team_request` WHERE `team_id`=45;
DELETE FROM `team_message` WHERE `team_id`=45;
DELETE FROM `team` WHERE `id`=45;
DELETE FROM `team_role_need`;
INSERT INTO `team_role_need` (`team_id`, `role_tag_id`, `need_count`) VALUES (4,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='设计手'),1),(10,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(11,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(12,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(15,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1),(16,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1),(25,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(26,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(27,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(28,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='设计手'),1),(29,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(30,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(30,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(31,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(31,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(32,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(32,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(33,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(33,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(34,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(37,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(38,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(39,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(40,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(41,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(43,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1),(46,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1),(46,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(47,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='建模手'),1),(47,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(48,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(49,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(22,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(23,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(42,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='数据分析'),1),(17,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(18,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(19,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='编程手'),1),(35,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='答辩手'),1),(36,(SELECT `id` FROM `tag` WHERE `type`='ROLE' AND `name`='文案手'),1);
UPDATE `team` SET `intro`='准备参加《金砖技能大赛》，目前需要设计手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=4;
UPDATE `team` SET `intro`='我们正在备战《数模国赛》，队伍分工已经明确，目前还需要编程手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=10;
UPDATE `team` SET `intro`='《数模国赛》备赛中，队内节奏稳定、每周固定讨论，想补充编程手，把作品从想法打磨到可以提交的状态。' WHERE `id`=11;
UPDATE `team` SET `intro`='目标是认真完成一轮《数模国赛》，现招募编程手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=12;
UPDATE `team` SET `intro`='我们正在备战《统计建模》，队伍分工已经明确，目前还需要建模手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=15;
UPDATE `team` SET `intro`='《统计建模》备赛中，队内节奏稳定、每周固定讨论，想补充建模手，把作品从想法打磨到可以提交的状态。' WHERE `id`=16;
UPDATE `team` SET `intro`='目标是认真完成一轮《ACM-ICPC》，现招募编程手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=17;
UPDATE `team` SET `intro`='我们是一支以《ACM-ICPC》为目标的队伍，当前缺编程手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=18;
UPDATE `team` SET `intro`='准备参加《ACM-ICPC》，目前需要编程手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=19;
UPDATE `team` SET `intro`='目标是认真完成一轮《中国软件杯》，现招募编程手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=22;
UPDATE `team` SET `intro`='我们是一支以《中国软件杯》为目标的队伍，当前缺编程手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=23;
UPDATE `team` SET `intro`='我们正在备战《金砖技能大赛》，队伍分工已经明确，目前还需要答辩手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=25;
UPDATE `team` SET `intro`='《互联网+》备赛中，队内节奏稳定、每周固定讨论，想补充答辩手，把作品从想法打磨到可以提交的状态。' WHERE `id`=26;
UPDATE `team` SET `intro`='目标是认真完成一轮《互联网+》，现招募文案手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=27;
UPDATE `team` SET `intro`='我们是一支以《挑战杯·创业》为目标的队伍，当前缺设计手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=28;
UPDATE `team` SET `intro`='准备参加《挑战杯·创业》，目前需要答辩手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=29;
UPDATE `team` SET `intro`='我们正在备战《电子设计竞赛》，队伍分工已经明确，目前还需要编程手、答辩手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=30;
UPDATE `team` SET `intro`='《电子设计竞赛》备赛中，队内节奏稳定、每周固定讨论，想补充编程手、答辩手，把作品从想法打磨到可以提交的状态。' WHERE `id`=31;
UPDATE `team` SET `intro`='目标是认真完成一轮《嵌入式芯片与系统》，现招募编程手、答辩手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=32;
UPDATE `team` SET `intro`='我们是一支以《嵌入式芯片与系统》为目标的队伍，当前缺编程手、答辩手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=33;
UPDATE `team` SET `intro`='准备参加《机械创新设计》，目前需要答辩手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=34;
UPDATE `team` SET `intro`='我们正在备战《机械创新设计》，队伍分工已经明确，目前还需要答辩手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=35;
UPDATE `team` SET `intro`='《大广赛》备赛中，队内节奏稳定、每周固定讨论，想补充文案手，把作品从想法打磨到可以提交的状态。' WHERE `id`=36;
UPDATE `team` SET `intro`='目标是认真完成一轮《大广赛》，现招募文案手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=37;
UPDATE `team` SET `intro`='我们是一支以《未来设计师》为目标的队伍，当前缺文案手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=38;
UPDATE `team` SET `intro`='准备参加《未来设计师》，目前需要文案手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=39;
UPDATE `team` SET `intro`='我们正在备战《市场调查与分析》，队伍分工已经明确，目前还需要文案手，希望找到能稳定投入、愿意沟通的同学一起推进。' WHERE `id`=40;
UPDATE `team` SET `intro`='《市场调查与分析》备赛中，队内节奏稳定、每周固定讨论，想补充文案手，把作品从想法打磨到可以提交的状态。' WHERE `id`=41;
UPDATE `team` SET `intro`='目标是认真完成一轮《电商三创赛》，现招募数据分析；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=42;
UPDATE `team` SET `intro`='我们是一支以《商业精英挑战赛》为目标的队伍，当前缺文案手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=43;
UPDATE `team` SET `intro`='《化工设计竞赛》备赛中，队内节奏稳定、每周固定讨论，想补充建模手、答辩手，把作品从想法打磨到可以提交的状态。' WHERE `id`=46;
UPDATE `team` SET `intro`='目标是认真完成一轮《节能减排》，现招募建模手、答辩手；希望你靠谱、有相关基础，能按节点一起推进。' WHERE `id`=47;
UPDATE `team` SET `intro`='我们是一支以《医学技能大赛》为目标的队伍，当前缺答辩手，欢迎愿意长期合作、一起冲省赛的同学加入。' WHERE `id`=48;
UPDATE `team` SET `intro`='准备参加《生命科学竞赛》，目前需要答辩手；如果你愿意从选题一路做到提交，欢迎来聊聊。' WHERE `id`=49;
UPDATE `user` SET `bio`='计算机科学与技术专业2023 级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=4;
UPDATE `user` SET `bio`='目前就读于计算机科学与技术专业2023级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=5;
UPDATE `user` SET `bio`='2023级微电子科学与工程方向，做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；熟悉单片机和电子电路，能完成基础调试。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=6;
UPDATE `user` SET `bio`='我是国际经济与贸易专业2023级的学生，有路演、主持和答辩经验，能把复杂内容讲清楚；英语读写能力较好，能查阅外文资料并做文献整理。平时喜欢做手账，在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。' WHERE `id`=7;
UPDATE `user` SET `bio`='来自信息与计算科学专业，2023级，参加过校内建模训练，完整走过选题、建模和论文写作流程。接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；擅长方案、申报书和推文撰写，文字表达比较扎实。希望承担模型构建与求解。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=8;
UPDATE `user` SET `bio`='信息与计算科学专业2023级，接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；数学基础比较扎实，擅长推导、计算与证明。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=9;
UPDATE `user` SET `bio`='目前就读于工商管理专业2024级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；参与过创新创业项目，熟悉从想法到原型的推进。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=10;
UPDATE `user` SET `bio`='2021级通信工程方向，做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；会 Premiere、剪映剪辑，能做简单动效和字幕。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=11;
UPDATE `user` SET `bio`='我是国际经济与贸易专业2023级的学生，有路演、主持和答辩经验，能把复杂内容讲清楚；擅长方案、申报书和推文撰写，文字表达比较扎实；做过市场调研和商业案例分析，能写完整方案。平时喜欢看纪录片，在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。' WHERE `id`=12;
UPDATE `user` SET `bio`='来自视觉传达设计专业，2022级，做过课程 App 的界面改版和交互原型。会 Figma 原型与界面设计，比较关注交互细节；擅长方案、申报书和推文撰写，文字表达比较扎实；参与过创新创业项目，熟悉从想法到原型的推进。希望承担视觉设计、界面和作品呈现。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=13;
UPDATE `user` SET `bio`='工商管理专业2021级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉商业分析、案例研究和计划书撰写。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=14;
UPDATE `user` SET `bio`='目前就读于统计学专业2023级，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=15;
UPDATE `user` SET `bio`='2022级汉语言文学方向，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；做过市场调研和商业案例分析，能写完整方案。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=16;
UPDATE `user` SET `bio`='我是生物技术专业2022级的学生，有实验室经历，熟悉实验设计、记录和数据处理；做过电路搭建、焊接和硬件联调，能看懂原理图；有路演、主持和答辩经验，能把复杂内容讲清楚。平时喜欢做手账，跟着课题组做过样品制备、测试记录和结果整理。希望承担论文、报告撰写和文献整理。' WHERE `id`=17;
UPDATE `user` SET `bio`='来自工商管理专业，2021级，写过项目申报书和社团推文，习惯先列提纲再打磨细节。擅长方案、申报书和推文撰写，文字表达比较扎实；做过市场调研和商业案例分析，能写完整方案；熟悉商业分析、案例研究和计划书撰写。希望承担文案撰写和材料整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=18;
UPDATE `user` SET `bio`='软件工程专业2021级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉计算机基础和常用开发、办公工具。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=19;
UPDATE `user` SET `bio`='目前就读于视觉传达设计专业2023级，会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；参与过创新创业项目，熟悉从想法到原型的推进。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=20;
UPDATE `user` SET `bio`='2024级能源与动力工程方向，有实验室经历，熟悉实验设计、记录和数据处理；做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练。跟着课题组做过样品制备、测试记录和结果整理。希望承担论文、报告撰写和文献整理。' WHERE `id`=21;
UPDATE `user` SET `bio`='我是环境设计专业2024级的学生，会 Figma 原型与界面设计，比较关注交互细节；擅长方案、申报书和推文撰写，文字表达比较扎实；参与过创新创业项目，熟悉从想法到原型的推进。平时喜欢看纪录片，做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。' WHERE `id`=22;
UPDATE `user` SET `bio`='来自计算机科学与技术专业，2022级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；有实验室经历，熟悉实验设计、记录和数据处理。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=23;
UPDATE `user` SET `bio`='通信工程专业2022级，做过电路搭建、焊接和硬件联调，能看懂原理图；擅长方案、申报书和推文撰写，文字表达比较扎实；熟悉 SolidWorks 建模和机械结构设计。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=24;
UPDATE `user` SET `bio`='目前就读于英语专业2024级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；英语读写能力较好，能查阅外文资料并做文献整理。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=25;
UPDATE `user` SET `bio`='2022级工业设计方向，会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；参与过创新创业项目，熟悉从想法到原型的推进。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。' WHERE `id`=26;
UPDATE `user` SET `bio`='我是数据科学与大数据技术专业2024级的学生，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；参与过创新创业项目，熟悉从想法到原型的推进；熟悉计算机基础和常用开发、办公工具。平时喜欢做手账，做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=27;
UPDATE `user` SET `bio`='来自环境设计专业，2024级，做过课程 App 的界面改版和交互原型。会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；做过市场调研和商业案例分析，能写完整方案。希望承担视觉设计、界面和作品呈现。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=28;
UPDATE `user` SET `bio`='市场营销专业2022级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉商业分析、案例研究和计划书撰写。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=29;
UPDATE `user` SET `bio`='目前就读于工业设计专业2023级，会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；参与过创新创业项目，熟悉从想法到原型的推进。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=30;
UPDATE `user` SET `bio`='2022级信息与计算科学方向，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=31;
UPDATE `user` SET `bio`='我是播音与主持艺术专业2022级的学生，有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉商业分析、案例研究和计划书撰写。平时喜欢看纪录片，在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。平时做事比较有条理，习惯先列计划再推进，也愿意在讨论中调整方案。' WHERE `id`=32;
UPDATE `user` SET `bio`='来自统计学专业，2024级，参加过校内建模训练，完整走过选题、建模和论文写作流程。接受过数学建模训练，熟悉模型假设、求解与结果检验；数学基础比较扎实，擅长推导、计算与证明。希望承担模型构建与求解。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=33;
UPDATE `user` SET `bio`='经济统计学专业2023级，能独立完成数据清洗、可视化与基础统计建模；熟悉商业分析、案例研究和计划书撰写；数学基础比较扎实，擅长推导、计算与证明。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。' WHERE `id`=34;
UPDATE `user` SET `bio`='目前就读于金融学专业2024级，能独立完成数据清洗、可视化与基础统计建模；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉商业分析、案例研究和计划书撰写。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=35;
UPDATE `user` SET `bio`='2022级数据科学与大数据技术方向，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；参与过创新创业项目，熟悉从想法到原型的推进；熟悉计算机基础和常用开发、办公工具。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=36;
UPDATE `user` SET `bio`='我是数学与应用数学专业2021级的学生，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉计算机基础和常用开发、办公工具；数学基础比较扎实，擅长推导、计算与证明。平时喜欢做手账，参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=37;
UPDATE `user` SET `bio`='来自工商管理专业，2021级，写过项目申报书和社团推文，习惯先列提纲再打磨细节。擅长方案、申报书和推文撰写，文字表达比较扎实；熟悉商业分析、案例研究和计划书撰写；英语读写能力较好，能查阅外文资料并做文献整理。希望承担文案撰写和材料整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=38;
UPDATE `user` SET `bio`='通信工程专业2022级，做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=39;
UPDATE `user` SET `bio`='目前就读于经济学专业2023级，能独立完成数据清洗、可视化与基础统计建模；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；有实验室经历，熟悉实验设计、记录和数据处理。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=40;
UPDATE `user` SET `bio`='2022级通信工程方向，做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉单片机和电子电路，能完成基础调试。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=41;
UPDATE `user` SET `bio`='我是自动化专业2021级的学生，做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉单片机和电子电路，能完成基础调试。平时喜欢看纪录片，在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=42;
UPDATE `user` SET `bio`='来自国际经济与贸易专业，2024级，写过项目申报书和社团推文，习惯先列提纲再打磨细节。擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；会 Figma 原型与界面设计，比较关注交互细节。希望承担文案撰写和材料整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=43;
UPDATE `user` SET `bio`='应用化学专业2021级，有实验室经历，熟悉实验设计、记录和数据处理；能独立完成数据清洗、可视化与基础统计建模；熟悉 SolidWorks 建模和机械结构设计。跟着课题组做过样品制备、测试记录和结果整理。希望承担论文、报告撰写和文献整理。' WHERE `id`=44;
UPDATE `user` SET `bio`='目前就读于数字媒体艺术专业2021级，会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；擅长方案、申报书和推文撰写，文字表达比较扎实。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=45;
UPDATE `user` SET `bio`='2022级数字媒体艺术方向，会 Figma 原型与界面设计，比较关注交互细节；擅长方案、申报书和推文撰写，文字表达比较扎实；参与过创新创业项目，熟悉从想法到原型的推进。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。' WHERE `id`=46;
UPDATE `user` SET `bio`='我是信息与计算科学专业2024级的学生，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。平时喜欢做手账，参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=47;
UPDATE `user` SET `bio`='来自数据科学与大数据技术专业，2022级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；参与过创新创业项目，熟悉从想法到原型的推进。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=48;
UPDATE `user` SET `bio`='人工智能专业2024级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=49;
UPDATE `user` SET `bio`='目前就读于工商管理专业2022级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；会 Figma 原型与界面设计，比较关注交互细节。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=50;
UPDATE `user` SET `bio`='2023级软件工程方向，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；参与过创新创业项目，熟悉从想法到原型的推进。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=51;
UPDATE `user` SET `bio`='我是播音与主持艺术专业2023级的学生，有路演、主持和答辩经验，能把复杂内容讲清楚；会 Figma 原型与界面设计，比较关注交互细节。平时喜欢看纪录片，在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。' WHERE `id`=52;
UPDATE `user` SET `bio`='来自经济统计学专业，2023级，处理过课程问卷和公开数据集，输出过可视化分析报告。能独立完成数据清洗、可视化与基础统计建模；做过市场调研和商业案例分析，能写完整方案；参与过创新创业项目，熟悉从想法到原型的推进。希望承担数据分析、可视化和结果解释。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=53;
UPDATE `user` SET `bio`='统计学专业2022级，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=54;
UPDATE `user` SET `bio`='目前就读于统计学专业2023级，接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=55;
UPDATE `user` SET `bio`='2021级统计学方向，接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=56;
UPDATE `user` SET `bio`='我是自动化专业2023级的学生，做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉 SolidWorks 建模和机械结构设计。平时喜欢做手账，在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=57;
UPDATE `user` SET `bio`='来自人工智能专业，2021级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；参与过创新创业项目，熟悉从想法到原型的推进。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=58;
UPDATE `user` SET `bio`='人工智能专业2022级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；参与过创新创业项目，熟悉从想法到原型的推进；熟悉计算机基础和常用开发、办公工具。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=59;
UPDATE `user` SET `bio`='目前就读于数学与应用数学专业2023级，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=60;
UPDATE `user` SET `bio`='2021级播音与主持艺术方向，有路演、主持和答辩经验，能把复杂内容讲清楚；擅长方案、申报书和推文撰写，文字表达比较扎实；熟悉商业分析、案例研究和计划书撰写。在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。' WHERE `id`=61;
UPDATE `user` SET `bio`='我是新闻学专业2021级的学生，擅长方案、申报书和推文撰写，文字表达比较扎实；参与过创新创业项目，熟悉从想法到原型的推进；熟悉商业分析、案例研究和计划书撰写。平时喜欢看纪录片，写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=62;
UPDATE `user` SET `bio`='来自数字媒体艺术专业，2024级，做过课程 App 的界面改版和交互原型。会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；熟悉 PS、AI 等设计工具，做过海报、品牌和视觉排版。希望承担视觉设计、界面和作品呈现。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=63;
UPDATE `user` SET `bio`='微电子科学与工程专业2024级，做过电路搭建、焊接和硬件联调，能看懂原理图；有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉 SolidWorks 建模和机械结构设计。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=64;
UPDATE `user` SET `bio`='目前就读于金融学专业2022级，能独立完成数据清洗、可视化与基础统计建模；熟悉商业分析、案例研究和计划书撰写。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=65;
UPDATE `user` SET `bio`='2022级计算机科学与技术方向，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉计算机基础和常用开发、办公工具。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=66;
UPDATE `user` SET `bio`='我是生物技术专业2024级的学生，有实验室经历，熟悉实验设计、记录和数据处理；做过电路搭建、焊接和硬件联调，能看懂原理图；有能源化工类实验基础，熟悉基本流程和安全规范。平时喜欢做手账，跟着课题组做过样品制备、测试记录和结果整理。希望承担论文、报告撰写和文献整理。' WHERE `id`=67;
UPDATE `user` SET `bio`='来自软件工程专业，2023级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；会 Figma 原型与界面设计，比较关注交互细节。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=68;
UPDATE `user` SET `bio`='微电子科学与工程专业2024级，做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；熟悉单片机和电子电路，能完成基础调试。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。' WHERE `id`=69;
UPDATE `user` SET `bio`='目前就读于工商管理专业2021级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉商业分析、案例研究和计划书撰写。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=70;
UPDATE `user` SET `bio`='2024级汉语言文学方向，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；做过市场调研和商业案例分析，能写完整方案。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=71;
UPDATE `user` SET `bio`='我是工业设计专业2022级的学生，会 Figma 原型与界面设计，比较关注交互细节；擅长方案、申报书和推文撰写，文字表达比较扎实；能独立完成数据清洗、可视化与基础统计建模。平时喜欢看纪录片，做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。' WHERE `id`=72;
UPDATE `user` SET `bio`='来自计算机科学与技术专业，2023级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=73;
UPDATE `user` SET `bio`='数学与应用数学专业2021级，接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=74;
UPDATE `user` SET `bio`='目前就读于微电子科学与工程专业2023级，做过电路搭建、焊接和硬件联调，能看懂原理图；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；会 Figma 原型与界面设计，比较关注交互细节。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=75;
UPDATE `user` SET `bio`='2021级信息与计算科学方向，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；参与过创新创业项目，熟悉从想法到原型的推进。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=76;
UPDATE `user` SET `bio`='我是金融学专业2023级的学生，能独立完成数据清洗、可视化与基础统计建模；做过市场调研和商业案例分析，能写完整方案；熟悉商业分析、案例研究和计划书撰写。平时喜欢做手账，处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。' WHERE `id`=77;
UPDATE `user` SET `bio`='来自数学与应用数学专业，2021级，参加过校内建模训练，完整走过选题、建模和论文写作流程。接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；数学基础比较扎实，擅长推导、计算与证明。希望承担模型构建与求解。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=78;
UPDATE `user` SET `bio`='统计学专业2023级，接受过数学建模训练，熟悉模型假设、求解与结果检验；有路演、主持和答辩经验，能把复杂内容讲清楚；参与过创新创业项目，熟悉从想法到原型的推进。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=79;
UPDATE `user` SET `bio`='目前就读于人工智能专业2023级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=80;
UPDATE `user` SET `bio`='2024级材料科学与工程方向，有实验室经历，熟悉实验设计、记录和数据处理；能独立完成数据清洗、可视化与基础统计建模；有能源化工类实验基础，熟悉基本流程和安全规范。跟着课题组做过样品制备、测试记录和结果整理。希望承担论文、报告撰写和文献整理。' WHERE `id`=81;
UPDATE `user` SET `bio`='我是汉语言文学专业2022级的学生，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；有实验室经历，熟悉实验设计、记录和数据处理。平时喜欢看纪录片，写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=82;
UPDATE `user` SET `bio`='来自数据科学与大数据技术专业，2024级，做过课程设计和小型工具，也在算法题平台上持续练习。熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；参与过创新创业项目，熟悉从想法到原型的推进。希望承担编程实现、调试和代码整理。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=83;
UPDATE `user` SET `bio`='汉语言文学专业2021级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；参与过创新创业项目，熟悉从想法到原型的推进。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=84;
UPDATE `user` SET `bio`='目前就读于人工智能专业2024级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；擅长方案、申报书和推文撰写，文字表达比较扎实。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=85;
UPDATE `user` SET `bio`='2023级人工智能方向，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；接受过数学建模训练，熟悉模型假设、求解与结果检验；参与过创新创业项目，熟悉从想法到原型的推进。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=86;
UPDATE `user` SET `bio`='我是信息管理与信息系统专业2024级的学生，能独立完成数据清洗、可视化与基础统计建模；做过市场调研和商业案例分析，能写完整方案；参与过创新创业项目，熟悉从想法到原型的推进。平时喜欢做手账，处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。' WHERE `id`=87;
UPDATE `user` SET `bio`='来自微电子科学与工程专业，2024级，在实验室做过单片机课程项目和电路调试。做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；熟悉 SolidWorks 建模和机械结构设计。希望承担硬件搭建与联调。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=88;
UPDATE `user` SET `bio`='金融学专业2023级，能独立完成数据清洗、可视化与基础统计建模；熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；熟悉商业分析、案例研究和计划书撰写。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。' WHERE `id`=89;
UPDATE `user` SET `bio`='目前就读于国际经济与贸易专业2023级，擅长方案、申报书和推文撰写，文字表达比较扎实；有路演、主持和答辩经验，能把复杂内容讲清楚；英语读写能力较好，能查阅外文资料并做文献整理。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=90;
UPDATE `user` SET `bio`='2023级统计学方向，接受过数学建模训练，熟悉模型假设、求解与结果检验；能独立完成数据清洗、可视化与基础统计建模；熟悉计算机基础和常用开发、办公工具。参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=91;
UPDATE `user` SET `bio`='我是汉语言文学专业2023级的学生，擅长方案、申报书和推文撰写，文字表达比较扎实；参与过创新创业项目，熟悉从想法到原型的推进；熟悉商业分析、案例研究和计划书撰写。平时喜欢看纪录片，写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。' WHERE `id`=92;
UPDATE `user` SET `bio`='来自视觉传达设计专业，2022级，做过课程 App 的界面改版和交互原型。会 Figma 原型与界面设计，比较关注交互细节；会 Premiere、剪映剪辑，能做简单动效和字幕；参与过创新创业项目，熟悉从想法到原型的推进。希望承担视觉设计、界面和作品呈现。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=93;
UPDATE `user` SET `bio`='播音与主持艺术专业2023级，有路演、主持和答辩经验，能把复杂内容讲清楚；擅长方案、申报书和推文撰写，文字表达比较扎实；英语读写能力较好，能查阅外文资料并做文献整理。在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。' WHERE `id`=94;
UPDATE `user` SET `bio`='目前就读于汉语言文学专业2021级，擅长方案、申报书和推文撰写，文字表达比较扎实；做过市场调研和商业案例分析，能写完整方案；熟悉商业分析、案例研究和计划书撰写。写过项目申报书和社团推文，习惯先列提纲再打磨细节。希望承担文案撰写和材料整理。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=95;
UPDATE `user` SET `bio`='2024级软件工程方向，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；能独立完成数据清洗、可视化与基础统计建模；参与过创新创业项目，熟悉从想法到原型的推进。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=96;
UPDATE `user` SET `bio`='我是信息与计算科学专业2023级的学生，接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉计算机基础和常用开发、办公工具；数学基础比较扎实，擅长推导、计算与证明。平时喜欢做手账，参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=97;
UPDATE `user` SET `bio`='来自经济学专业，2021级，处理过课程问卷和公开数据集，输出过可视化分析报告。能独立完成数据清洗、可视化与基础统计建模；接受过数学建模训练，熟悉模型假设、求解与结果检验；熟悉商业分析、案例研究和计划书撰写。希望承担数据分析、可视化和结果解释。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=98;
UPDATE `user` SET `bio`='自动化专业2022级，做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；熟悉单片机和电子电路，能完成基础调试。在实验室做过单片机课程项目和电路调试。希望承担硬件搭建与联调。对待任务比较认真，愿意在截止节点前留出检查和修改的时间。' WHERE `id`=99;
UPDATE `user` SET `bio`='目前就读于环境设计专业2023级，会 Figma 原型与界面设计，比较关注交互细节；参与过创新创业项目，熟悉从想法到原型的推进；熟悉 PS、AI 等设计工具，做过海报、品牌和视觉排版。做过课程 App 的界面改版和交互原型。希望承担视觉设计、界面和作品呈现。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=100;
UPDATE `user` SET `bio`='2024级翻译方向，有路演、主持和答辩经验，能把复杂内容讲清楚；熟悉商业分析、案例研究和计划书撰写。在班级和社团做过多次分享，也参加过校内的路演活动。希望承担答辩、路演和现场表达。在团队里比较主动，遇到问题会先查资料再和大家对齐思路。' WHERE `id`=101;
UPDATE `user` SET `bio`='我是信息与计算科学专业2022级的学生，接受过数学建模训练，熟悉模型假设、求解与结果检验；会 Premiere、剪映剪辑，能做简单动效和字幕；熟悉计算机基础和常用开发、办公工具。平时喜欢看纪录片，参加过校内建模训练，完整走过选题、建模和论文写作流程。希望承担模型构建与求解。' WHERE `id`=102;
UPDATE `user` SET `bio`='来自材料科学与工程专业，2021级，在实验室做过单片机课程项目和电路调试。做过电路搭建、焊接和硬件联调，能看懂原理图；有实验室经历，熟悉实验设计、记录和数据处理；接受过数学建模训练，熟悉模型假设、求解与结果检验。希望承担硬件搭建与联调。正在寻找长期稳定的队友，把作品打磨到可以参赛的程度。' WHERE `id`=103;
UPDATE `user` SET `bio`='计算机科学与技术专业2021级，熟悉 Python、C++ 等语言的常用语法与库，做过课程设计和算法题训练；参与过创新创业项目，熟悉从想法到原型的推进；熟悉计算机基础和常用开发、办公工具。做过课程设计和小型工具，也在算法题平台上持续练习。希望承担编程实现、调试和代码整理。' WHERE `id`=104;
UPDATE `user` SET `bio`='目前就读于信息管理与信息系统专业2021级，能独立完成数据清洗、可视化与基础统计建模；做过市场调研和商业案例分析，能写完整方案；参与过创新创业项目，熟悉从想法到原型的推进。处理过课程问卷和公开数据集，输出过可视化分析报告。希望承担数据分析、可视化和结果解释。期待找到节奏合拍的队伍，一起把作品做完整。' WHERE `id`=105;

-- 演示环境：过期招募统一顺延 14 天
UPDATE `team` SET `recruit_deadline`=DATE_ADD(NOW(), INTERVAL 14 DAY) WHERE `deleted`=0 AND `recruit_deadline`<NOW();

-- 竞赛等级按五维评分全量重排（难度30/认可25/稀缺15/规模15/主办15）
DELETE FROM `competition_tag` WHERE `tag_id` IN (SELECT id FROM `tag` WHERE `type`='LEVEL');
DELETE FROM `tag` WHERE `type`='LEVEL';
INSERT INTO `tag` (`name`,`type`,`sort`) VALUES ('S级','LEVEL',1),('A级','LEVEL',2),('B级','LEVEL',3),('C级','LEVEL',4),('D级','LEVEL',5);
INSERT INTO `competition_tag` (`competition_id`,`tag_id`) SELECT id,(SELECT id FROM `tag` WHERE `name`='S级' AND `type`='LEVEL') FROM `competition` WHERE id IN (1,2,3,4,5,81);
INSERT INTO `competition_tag` (`competition_id`,`tag_id`) SELECT id,(SELECT id FROM `tag` WHERE `name`='A级' AND `type`='LEVEL') FROM `competition` WHERE id IN (6,7,8,9,10,11,13,15,18,19,25,26,27,31,33,35,37,38,43,63,68,79,82);
INSERT INTO `competition_tag` (`competition_id`,`tag_id`) SELECT id,(SELECT id FROM `tag` WHERE `name`='B级' AND `type`='LEVEL') FROM `competition` WHERE id IN (12,20,21,23,24,29,30,32,34,36,42,44,45,47,48,49,51,52,53,55,58,60,65,66,67,80);
INSERT INTO `competition_tag` (`competition_id`,`tag_id`) SELECT id,(SELECT id FROM `tag` WHERE `name`='C级' AND `type`='LEVEL') FROM `competition` WHERE id IN (14,16,17,22,28,39,40,41,46,50,54,56,57,59,61,62,69,70,71,73,75,76,77,83,84);
INSERT INTO `competition_tag` (`competition_id`,`tag_id`) SELECT id,(SELECT id FROM `tag` WHERE `name`='D级' AND `type`='LEVEL') FROM `competition` WHERE id IN (64,72,74,78);

-- 好友演示数据：student1 与 student2/student3 互为好友
INSERT IGNORE INTO `friendship` (`user_id`,`friend_id`,`created_at`,`updated_at`)
SELECT me.id, other.id, NOW(), NOW()
FROM `user` me JOIN `user` other
  ON other.username IN ('student2','student3')
WHERE me.username='student1';

INSERT IGNORE INTO `friendship` (`user_id`,`friend_id`,`created_at`,`updated_at`)
SELECT other.id, me.id, NOW(), NOW()
FROM `user` me JOIN `user` other
  ON other.username IN ('student2','student3')
WHERE me.username='student1';

-- student4 发给 student1 的待处理好友申请
INSERT INTO `friend_request` (`from_user_id`,`to_user_id`,`message`,`status`,`created_at`,`updated_at`)
SELECT s4.id, s1.id, '在智能匹配里看到你的编程画像，想交流一下。', 0, NOW(), NOW()
FROM `user` s4 JOIN `user` s1
  ON s4.username='student4' AND s1.username='student1'
WHERE NOT EXISTS (
  SELECT 1 FROM `friend_request` fr
  WHERE fr.from_user_id=s4.id AND fr.to_user_id=s1.id AND fr.status=0
);

-- student1 与 student2 的聊天记录
INSERT INTO `chat_message` (`from_user_id`,`to_user_id`,`content`,`is_read`,`created_at`)
SELECT a.id, b.id, '你好，看到你在准备数学建模，想聊聊组队。', 1, NOW() - INTERVAL 10 MINUTE
FROM `user` a JOIN `user` b
  ON a.username='student1' AND b.username='student2'
WHERE NOT EXISTS (
  SELECT 1 FROM `chat_message` m
  WHERE m.from_user_id=a.id AND m.to_user_id=b.id
    AND m.content='你好，看到你在准备数学建模，想聊聊组队。'
);

INSERT INTO `chat_message` (`from_user_id`,`to_user_id`,`content`,`is_read`,`created_at`)
SELECT a.id, b.id, '方便的话今晚聊聊？', 0, NOW() - INTERVAL 2 MINUTE
FROM `user` a JOIN `user` b
  ON a.username='student2' AND b.username='student1'
WHERE NOT EXISTS (
  SELECT 1 FROM `chat_message` m
  WHERE m.from_user_id=a.id AND m.to_user_id=b.id
    AND m.content='方便的话今晚聊聊？'
);

-- 好友申请通知（指向待处理申请）
INSERT INTO `notification` (`user_id`,`type`,`title`,`content`,`link`,`biz_id`,`is_read`)
SELECT s1.id, 'FRIEND', '收到好友申请',
       CONCAT(COALESCE(s4.real_name, s4.username), ' 想加你为好友：在智能匹配里看到你的编程画像，想交流一下。'),
       '/friends?tab=requests', fr.id, 0
FROM `user` s1
JOIN `friend_request` fr ON fr.to_user_id=s1.id AND fr.status=0
JOIN `user` s4 ON s4.id=fr.from_user_id AND s4.username='student4'
WHERE s1.username='student1'
  AND NOT EXISTS (
    SELECT 1 FROM `notification` n
    WHERE n.user_id=s1.id AND n.type='FRIEND' AND n.biz_id=fr.id
  );
