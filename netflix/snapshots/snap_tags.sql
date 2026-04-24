{% snapshot snap_tags %}

{{
    config(
        target_schema='snapshots',
        unique_key=['USERID','MOVIEID','TAG'],
        strategy='timestamp',
        updated_at='TAG_TIMESTAMP'
    )
}}

SELECT
{{ dbt_utils.generate_surrogate_key(['USERID','MOVIEID','TAG']) }} AS row_key,
USERID,
MOVIEID,
TAG,
CAST(TAG_TIMESTAMP AS TIMESTAMP_NTZ) AS TAG_TIMESTAMP
FROM {{ ref('src_tags') }}
LIMIT 100


{% endsnapshot %}