


{% set old_relation = adapter.get_relation(
      database = target.database,
      schema = "dbt_dev",
      identifier = "customer_orders_legacy"
) -%}

{% set dbt_relation = ref('fct_customer_orders') %}

{% if execute %}
{{ audit_helper.compare_row_counts(
    a_relation = old_relation,
    b_relation = dbt_relation
) }}
{% endif %}
