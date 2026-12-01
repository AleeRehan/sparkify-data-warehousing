-- One row per user activity event, typed columns from the raw JSON.

with source as (

    select * from {{ source('raw', 'raw_events') }}

),

renamed as (

    select
        -- event
        to_timestamp_ntz(data:ts::number, 3)          as event_at,
        data:page::string                              as page,
        data:method::string                            as http_method,
        data:status::int                               as http_status,
        data:auth::string                              as auth_status,

        -- user
        nullif(data:userId::string, '')                as user_id,
        data:firstName::string                         as first_name,
        data:lastName::string                          as last_name,
        data:gender::string                            as gender,
        data:level::string                             as subscription_level,
        data:location::string                          as location,
        data:userAgent::string                         as user_agent,
        to_timestamp_ntz(data:registration::number, 3) as registered_at,

        -- session
        data:sessionId::int                            as session_id,
        data:itemInSession::int                        as item_in_session,

        -- song played (only on page = 'NextSong')
        data:song::string                              as song_title,
        data:artist::string                            as artist_name,
        data:length::float                             as song_length_seconds,

        file_name,
        loaded_at

    from source

)

select * from renamed