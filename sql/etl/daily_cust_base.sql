INSERT INTO gsadmin_lishui.dm_cust_daily_fact (
    accdate,
    cust_no,
    age,
    txn_cnt_day,
    txn_in_cnt_day,
    txn_out_cnt_day,
    txn_amt_in_day,
    txn_amt_out_day,
    txn_cnt_online_day,
    txn_cnt_offline_day,
    today_cap,
    dep_s_cny,
    dep_t_cny,
    fund_cny,
    rich_cny,
    loan_bal_cny,
    mbank_login_flag,
    has_loan_flag
)
SELECT
    t.accdate,
    t.cust_no,

    /* ---------- 年龄（仅18位合法身份证） ---------- */
    CASE
        WHEN s.id_type = '01'
         AND LENGTH(s.id_number) = 18
         AND REGEXP_LIKE(s.id_number,'^[0-9]{17}[0-9Xx]$')
        THEN FLOOR(
                MONTHS_BETWEEN(
                    t.accdate,
                    TO_DATE(SUBSTR(s.id_number,7,8),'YYYYMMDD')
                ) / 12
             )
        ELSE NULL
    END AS age,

    /* ---------- 交易 ---------- */
    t.txn_cnt_day,
    t.txn_in_cnt_day,
    t.txn_out_cnt_day,
    t.txn_amt_in_day,
    t.txn_amt_out_day,
    t.txn_cnt_online_day,
    t.txn_cnt_offline_day,

    /* ---------- 资产 ---------- */
    a.today_cap,
    a.dep_s_cny,
    a.dep_t_cny,
    (a.fund_cny + a.fund_curr_cny + a.fund_noncurr_cny) AS fund_cny,
    (a.rich_in_cny + a.rich_out_cny + a.rich_value_cny + a.rich_fix_cny + a.rich_cash_cny) AS rich_cny,
    a.loan_bal_cny,

    /* ---------- 标识 ---------- */
    CASE WHEN a.phone_flag > 0 THEN 1 ELSE 0 END AS mbank_login_flag,
    CASE WHEN a.loan_bal_cny > 0 THEN 1 ELSE 0 END AS has_loan_flag

FROM
(
    /* ===== 前一日交易汇总 ===== */
    SELECT
        TO_DATE(tran_date,'YYYYMMDD') AS accdate,
        cust_no,
        COUNT(*) AS txn_cnt_day,
        SUM(CASE WHEN cr_dr_ind = 'C' THEN 1 ELSE 0 END) AS txn_in_cnt_day,
        SUM(CASE WHEN cr_dr_ind = 'D' THEN 1 ELSE 0 END) AS txn_out_cnt_day,
        SUM(CASE WHEN cr_dr_ind = 'C' THEN tran_amount ELSE 0 END) AS txn_amt_in_day,
        SUM(CASE WHEN cr_dr_ind = 'D' THEN tran_amount ELSE 0 END) AS txn_amt_out_day,
        SUM(CASE WHEN tran_teller IS NULL THEN 1 ELSE 0 END) AS txn_cnt_online_day,
        SUM(CASE WHEN tran_teller IS NOT NULL THEN 1 ELSE 0 END) AS txn_cnt_offline_day
    FROM "gsadmin_lishui#data_user@p_ls_dblink".ls_mis_traninfo_sv_d
    WHERE tran_date = TO_CHAR(CURRENT_DATE - 1,'YYYYMMDD')
    GROUP BY tran_date, cust_no
) t

/* 资产表 */
LEFT JOIN "gsadmin_lishui#data_user@p_ls_dblink".ls_udmp_cfp_cusstat a
ON a.accdate = TO_CHAR(t.accdate, 'YYYYMMDD')
AND a.cust_no = t.cust_no

/* 客户基础信息表 */
LEFT JOIN "gsadmin_lishui#data_user@p_ls_dblink".ls_udmc_svcus_info_o_sim s
ON s.cust_no = t.cust_no;
