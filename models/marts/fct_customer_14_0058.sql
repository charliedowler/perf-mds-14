{{ config(materialized='table', tags=['migrated','scale_fixture']) }}

with base as (
    select * from {{ ref('dim_subscription_14_024') }}
),
joined_1 as (
    select * from {{ ref('dim_payment_14_025') }}
),
joined_2 as (
    select * from {{ ref('dim_product_14_026') }}
),
final as (
    select
        cast('id_' || coalesce(base.seed_row, 0) as varchar(128)) as id,
        current_timestamp - interval '2 day' as created_at,
        current_timestamp - interval '3 day' as updated_at,
        (current_date - 4) as shipment_date_03,
        cast('region_status_04_' || coalesce(base.seed_row, 0) as varchar(128)) as region_status_04,
        round(coalesce(base.seed_row, 0) * 68 / 100.0, 4) as session_quantity_05,
        cast('product_key_06_' || coalesce(base.seed_row, 0) as varchar(128)) as product_key_06,
        coalesce(base.seed_row, 0) % 7 = 0 as is_account_07,
        (current_date - 9) as subscription_date_08,
        cast('contract_status_09_' || coalesce(base.seed_row, 0) as varchar(128)) as contract_status_09,
        round(coalesce(base.seed_row, 0) * 36 / 100.0, 4) as ticket_margin_10,
        cast('device_key_11_' || coalesce(base.seed_row, 0) as varchar(128)) as device_key_11,
        coalesce(base.seed_row, 0) % 9 = 0 as is_invoice_12,
        (current_date - 14) as channel_date_13,
        cast('customer_status_14_' || coalesce(base.seed_row, 0) as varchar(128)) as customer_status_14,
        round(coalesce(base.seed_row, 0) * 4 / 100.0, 4) as payment_score_15,
        cast('order_key_16_' || coalesce(base.seed_row, 0) as varchar(128)) as order_key_16,
        coalesce(base.seed_row, 0) % 11 = 0 as is_campaign_17,
        (current_date - 19) as agent_date_18,
        cast('shipment_status_19_' || coalesce(base.seed_row, 0) as varchar(128)) as shipment_status_19,
        round(coalesce(base.seed_row, 0) * 69 / 100.0, 4) as region_duration_seconds_20,
        cast('session_key_21_' || coalesce(base.seed_row, 0) as varchar(128)) as session_key_21,
        coalesce(base.seed_row, 0) % 2 = 0 as is_product_22,
        (current_date - 24) as account_date_23,
        cast('subscription_status_24_' || coalesce(base.seed_row, 0) as varchar(128)) as subscription_status_24,
        round(coalesce(base.seed_row, 0) * 37 / 100.0, 4) as contract_ratio_25,
        cast('ticket_key_26_' || coalesce(base.seed_row, 0) as varchar(128)) as ticket_key_26,
        coalesce(base.seed_row, 0) % 4 = 0 as is_device_27,
        (current_date - 29) as invoice_date_28,
        cast('channel_status_29_' || coalesce(base.seed_row, 0) as varchar(128)) as channel_status_29,
        round(coalesce(base.seed_row, 0) * 5 / 100.0, 4) as customer_rate_30,
        cast('payment_key_31_' || coalesce(base.seed_row, 0) as varchar(128)) as payment_key_31,
        coalesce(base.seed_row, 0) % 6 = 0 as is_order_32,
        (current_date - 34) as campaign_date_33,
        cast('agent_status_34_' || coalesce(base.seed_row, 0) as varchar(128)) as agent_status_34,
        round(coalesce(base.seed_row, 0) * 70 / 100.0, 4) as shipment_count_35,
        cast('region_key_36_' || coalesce(base.seed_row, 0) as varchar(128)) as region_key_36,
        coalesce(base.seed_row, 0) % 8 = 0 as is_session_37,
        (current_date - 39) as product_date_38,
        cast('account_status_39_' || coalesce(base.seed_row, 0) as varchar(128)) as account_status_39
    from base
    left join joined_1 on true
    left join joined_2 on true
)
select * from final
