-- A pass-through model, so the mart can use ref('stg_trips') as printed in Section 13.3.
SELECT * FROM {{ source('lumen', 'stg_trips') }}
