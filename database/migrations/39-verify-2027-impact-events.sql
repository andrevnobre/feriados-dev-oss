-- Refresh 2027 impact events with dates confirmed by their organizers.
-- Sources:
-- The Town: https://thetown.com.br/pt/informacoes/
-- FIFA Women's World Cup: https://www.fifa.com/pt/tournaments/womens/womensworldcup/brazil-2027
-- Formula 1 São Paulo GP: https://www.formula1.com/en/racing/2027/brazil
-- This migration updates operational impact events; none are legal holidays.

UPDATE impact_events
SET status = 'scheduled',
    description = 'Fim de semana do Grande Prêmio de São Paulo de Fórmula 1, confirmado para 5 a 7 de novembro de 2027 no Autódromo de Interlagos.',
    source_name = 'Formula 1',
    source_url = 'https://www.formula1.com/en/racing/2027/brazil',
    metadata = '{"city":"São Paulo","state":"SP","competition":"Formula 1","eventDates":["2027-11-05","2027-11-06","2027-11-07"]}'::jsonb,
    updated_at = CURRENT_TIMESTAMP
WHERE slug = 'gp-sao-paulo-f1-2027' AND country_code = 'BR';

-- Starts_at already represents June 25 in Manaus local time. Align local_date,
-- which is the event's civil date and was incorrectly set to June 24.
UPDATE impact_events
SET local_date = DATE '2027-06-25',
    updated_at = CURRENT_TIMESTAMP
WHERE slug = 'festival-parintins-2027' AND country_code = 'BR';

-- The event starts at midnight on the Círio Sunday in Belém; the prior seed
-- stored the previous day's date despite starts_at being October 10 local time.
UPDATE impact_events
SET local_date = DATE '2027-10-10',
    updated_at = CURRENT_TIMESTAMP
WHERE slug = 'cirio-de-nazare-belem-2027-impacto' AND country_code = 'BR';

INSERT INTO impact_events (
  slug, name, starts_at, ends_at, local_date, year,
  category, impact_level, impact_scope, impact_type,
  country_code, location_code, timezone,
  description, business_impact_hint,
  is_holiday, status, source_name, source_url, metadata
) VALUES
(
  'the-town-2027', 'The Town 2027',
  '2027-09-04 12:00:00-03', '2027-09-12 23:59:59-03', DATE '2027-09-04', 2027,
  'cultural', 'high', 'municipality', 'traffic_disruption',
  'BR', 'SP-SAO-PAULO', 'America/Sao_Paulo',
  'The Town 2027 no Autódromo de Interlagos, com programação nos dias 4, 5, 6, 11 e 12 de setembro.',
  'Pode afetar mobilidade, hotelaria, alimentação, atendimento local e demanda de transporte em São Paulo.',
  false, 'scheduled', 'The Town', 'https://thetown.com.br/pt/informacoes/',
  '{"city":"São Paulo","state":"SP","venue":"Autódromo de Interlagos","eventDates":["2027-09-04","2027-09-05","2027-09-06","2027-09-11","2027-09-12"]}'::jsonb
),
(
  'copa-do-mundo-feminina-fifa-2027-brasil', 'Copa do Mundo Feminina da FIFA 2027 - impacto operacional',
  '2027-06-24 00:00:00-03', '2027-07-25 23:59:59-03', DATE '2027-06-24', 2027,
  'sports', 'critical', 'national', 'tourism_and_service_demand_spike',
  'BR', NULL, 'America/Sao_Paulo',
  'Copa do Mundo Feminina da FIFA no Brasil, de 24 de junho a 25 de julho de 2027, com jogos em oito cidades-sede.',
  'Pode elevar mobilidade, turismo, hotelaria, alimentação, segurança, atendimento e demanda de serviços nas cidades-sede e em âmbito nacional.',
  false, 'scheduled', 'FIFA', 'https://www.fifa.com/pt/tournaments/womens/womensworldcup/brazil-2027',
  '{"competition":"FIFA Women’s World Cup 2027","hostCountry":"BR","hostCities":["Belo Horizonte","Brasília","Fortaleza","Porto Alegre","Recife","Rio de Janeiro","Salvador","São Paulo"],"eventDates":{"start":"2027-06-24","end":"2027-07-25"}}'::jsonb
)
ON CONFLICT (slug, country_code) DO UPDATE SET
  name = EXCLUDED.name,
  starts_at = EXCLUDED.starts_at,
  ends_at = EXCLUDED.ends_at,
  local_date = EXCLUDED.local_date,
  year = EXCLUDED.year,
  category = EXCLUDED.category,
  impact_level = EXCLUDED.impact_level,
  impact_scope = EXCLUDED.impact_scope,
  impact_type = EXCLUDED.impact_type,
  location_code = EXCLUDED.location_code,
  timezone = EXCLUDED.timezone,
  description = EXCLUDED.description,
  business_impact_hint = EXCLUDED.business_impact_hint,
  is_holiday = EXCLUDED.is_holiday,
  status = EXCLUDED.status,
  source_name = EXCLUDED.source_name,
  source_url = EXCLUDED.source_url,
  metadata = EXCLUDED.metadata,
  updated_at = CURRENT_TIMESTAMP;

-- Verification: expect five records, all correctly sourced and none classified
-- as holidays; Parintins and Círio local dates should be June 25 and October 10.
SELECT slug, local_date, status, is_holiday, source_url
FROM impact_events
WHERE slug IN (
  'gp-sao-paulo-f1-2027',
  'festival-parintins-2027',
  'cirio-de-nazare-belem-2027-impacto',
  'the-town-2027',
  'copa-do-mundo-feminina-fifa-2027-brasil'
)
ORDER BY local_date;
