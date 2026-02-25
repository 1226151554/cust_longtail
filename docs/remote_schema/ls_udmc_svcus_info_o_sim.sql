-- =========================================================
-- 表名：ls_udmc_svcus_info_o_sim
-- 来源系统：浙江省分行远程Gauss数据库
-- 用途：客户基础信息表（通过 dblink 访问）
-- 说明：仅作字段参考，不在本地创建
-- =========================================================

CREATE TABLE ls_udmc_svcus_info_o_sim (
    cust_no        VARCHAR(20)     NOT NULL,   -- 客户号
    cust_name      VARCHAR(200),               -- 客户名称
    id_type        VARCHAR(10),                -- 证件类型
    id_number      VARCHAR(50),                -- 证件号码
    br_no          VARCHAR(20),                -- 客户所属机构
    create_dt      DATE,                       -- 客户创建日期/开户日期
    crrkr_code     VARCHAR(50),                -- 客户经理代码
    nation_cd      VARCHAR(20),                -- 国籍代码
    cus_sbtp       VARCHAR(50),                -- 客户子类型
    cstst          VARCHAR(20)                 -- 客户状态
);

COMMENT ON TABLE ls_udmc_svcus_info_o_sim IS '客户基础信息表（远程系统）';

COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.cust_no IS '客户号';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.cust_name IS '客户名称';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.id_type IS '证件类型';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.id_number IS '证件号码';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.br_no IS '客户所属机构';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.create_dt IS '客户创建日期/开户日期';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.crrkr_code IS '客户经理代码';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.nation_cd IS '国籍代码';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.cus_sbtp IS '客户子类型';
COMMENT ON COLUMN ls_udmc_svcus_info_o_sim.cstst IS '客户状态';
