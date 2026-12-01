-- One row per song, typed columns from the raw JSON.

with source as (

    select * from {{ source('raw', 'raw_songs') }}

),

renamed as (

    select
        data:song_id::string                         as song_id,
        data:title::string                           as title,
        data:artist_id::string                       as artist_id,
        data:artist_name::string                     as artist_name,
        nullif(data:artist_location::string, '')     as artist_location,
        data:artist_latitude::float                  as artist_latitude,
        data:artist_longitude::float                 as artist_longitude,
        nullif(data:year::int, 0)                    as release_year,
        data:duration::float                         as duration_seconds,

        file_name,
        loaded_at

    from source

)

select * from renamed