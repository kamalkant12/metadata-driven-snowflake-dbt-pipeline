{% set night_booked = 1 %}
{% set flag = 1 %}
--SELECT * FROM {{ ref('bronze_bookings') }}
--where nights_booked={{night_booked}}

SELECT * FROM {{ ref('bronze_bookings') }}
{% if flag==1 %}
    WHERE nights_booked>1
{%else%}
    WHERE nights_booked=1
{% endif %}