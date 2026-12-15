-- Impact events for 2028 with fixed, rule-based or explicitly tentative dates.
-- Rock in Rio has only announced September 2028; its broad month window stays tentative.
-- The Bienal do Livro, CCXP, Lollapalooza, F1 and other event schedules also
-- remain pending organizer confirmation.

INSERT INTO impact_events (
  slug, name, starts_at, ends_at, local_date, year,
  category, impact_level, impact_scope, impact_type,
  country_code, location_code, timezone,
  description, business_impact_hint,
  is_holiday, status, source_name, source_url, metadata
) VALUES
(
  'carnaval-2028-operacao-brasil', 'Carnaval 2028 - impacto operacional',
  '2028-02-25 18:00:00-03', '2028-03-01 14:00:00-03', DATE '2028-02-25', 2028,
  'cultural', 'high', 'national', 'work_schedule_disruption',
  'BR', NULL, 'America/Sao_Paulo',
  'Janela operacional projetada do Carnaval 2028, incluindo o fim de semana, segunda e terça-feira de Carnaval e a Quarta-feira de Cinzas até 14h.',
  'Pode reduzir expediente, alterar atendimento, afetar logística e deslocamentos em várias regiões. A portaria federal de pontos facultativos de 2028 ainda precisa confirmar os horários.',
  false, 'tentative', 'Projeção calculada a partir da Páscoa de 2028', NULL,
  '{"season":"carnival","holidayOverlap":true,"eventDates":{"carnivalMonday":"2028-02-28","carnivalTuesday":"2028-02-29","ashWednesday":"2028-03-01"}}'::jsonb
),
(
  'dia-das-maes-2028-impacto-operacional', 'Dia das Mães 2028 - impacto comercial',
  '2028-05-14 00:00:00-03', '2028-05-14 23:59:59-03', DATE '2028-05-14', 2028,
  'commerce', 'high', 'national', 'commerce_peak',
  'BR', NULL, 'America/Sao_Paulo',
  'Data comercial celebrada no segundo domingo de maio.',
  'Pode elevar vendas, campanhas, entregas, atendimento e tráfego de comércio eletrônico nos dias que antecedem a data.',
  false, 'scheduled', 'Sebrae', 'https://sebraeatende.com.br/system/files/datas_comemorativas_tematicas.pdf',
  '{"commerceEvent":"mothers_day","dateRule":"second_sunday_of_may"}'::jsonb
),
(
  'dia-dos-pais-2028-impacto-operacional', 'Dia dos Pais 2028 - impacto comercial',
  '2028-08-13 00:00:00-03', '2028-08-13 23:59:59-03', DATE '2028-08-13', 2028,
  'commerce', 'high', 'national', 'commerce_peak',
  'BR', NULL, 'America/Sao_Paulo',
  'Data comercial celebrada no segundo domingo de agosto.',
  'Pode elevar vendas, campanhas, entregas, atendimento e tráfego de comércio eletrônico nos dias que antecedem a data.',
  false, 'scheduled', 'Sebrae', 'https://sebraeatende.com.br/system/files/datas_comemorativas_tematicas.pdf',
  '{"commerceEvent":"fathers_day","dateRule":"second_sunday_of_august"}'::jsonb
),
(
  'rock-in-rio-2028', 'Rock in Rio 2028',
  '2028-09-01 00:00:00-03', '2028-09-30 23:59:59-03', DATE '2028-09-01', 2028,
  'cultural', 'high', 'municipality', 'tourism_and_service_demand_spike',
  'BR', 'RJ-RIO-DE-JANEIRO', 'America/Sao_Paulo',
  'O organizador confirmou a edição em setembro de 2028, mas ainda não publicou os dias. Esta janela mensal provisória será refinada quando o calendário oficial sair.',
  'Pode elevar turismo, hotelaria, mobilidade, alimentação, mídia e atendimento local no Rio de Janeiro.',
  false, 'tentative', 'Rock in Rio', 'https://rockinrio.com/rio/pt-br/informacoes/',
  '{"city":"Rio de Janeiro","state":"RJ","datePrecision":"month","pendingOrganizerSchedule":true}'::jsonb
),
(
  'sao-joao-campina-grande-2028', 'São João 2028 - Campina Grande',
  '2028-06-01 00:00:00-03', '2028-06-30 23:59:59-03', DATE '2028-06-01', 2028,
  'cultural', 'high', 'municipality', 'tourism_and_service_demand_spike',
  'BR', 'PB-CAMPINA-GRANDE', 'America/Sao_Paulo',
  'Janela sazonal projetada de junho para o São João de Campina Grande; programação e datas de 2028 ainda não publicadas.',
  'Pode elevar turismo, ocupação hoteleira, mobilidade urbana, alimentação e atendimento local.',
  false, 'tentative', 'Prefeitura de Campina Grande - calendário de edições anteriores', 'https://campinagrande.pb.gov.br/o-maior-sao-joao-do-mundo-lancamento-da-programacao-e-do-novo-layout-ocorrem-nesta-quarta-feira/',
  '{"city":"Campina Grande","state":"PB","season":"sao_joao","datePrecision":"month","pendingOrganizerSchedule":true}'::jsonb
),
(
  'sao-joao-caruaru-2028', 'São João 2028 - Caruaru',
  '2028-06-01 00:00:00-03', '2028-06-30 23:59:59-03', DATE '2028-06-01', 2028,
  'cultural', 'high', 'municipality', 'tourism_and_service_demand_spike',
  'BR', 'PE-CARUARU', 'America/Sao_Paulo',
  'Janela sazonal projetada de junho para o São João de Caruaru; programação e datas de 2028 ainda não publicadas.',
  'Pode elevar turismo, ocupação hoteleira, mobilidade urbana, alimentação e atendimento local.',
  false, 'tentative', 'Prefeitura de Caruaru - calendário de edições anteriores', 'https://conheca.caruaru.pe.gov.br/sao-joao',
  '{"city":"Caruaru","state":"PE","season":"sao_joao","datePrecision":"month","pendingOrganizerSchedule":true}'::jsonb
),
(
  'sao-joao-salvador-2028', 'São João 2028 - Salvador',
  '2028-06-01 00:00:00-03', '2028-06-30 23:59:59-03', DATE '2028-06-01', 2028,
  'cultural', 'medium', 'municipality', 'tourism_and_service_demand_spike',
  'BR', 'BA-SALVADOR', 'America/Sao_Paulo',
  'Janela sazonal projetada de junho para as festas juninas em Salvador; programação e datas de 2028 ainda não publicadas.',
  'Pode afetar turismo, eventos, transporte, alimentação e atendimento local.',
  false, 'tentative', 'Calendário sazonal de festas juninas', NULL,
  '{"city":"Salvador","state":"BA","season":"sao_joao","datePrecision":"month","pendingOrganizerSchedule":true}'::jsonb
),
(
  'festival-parintins-2028', 'Festival Folclórico de Parintins 2028',
  '2028-06-30 18:00:00-04', '2028-07-02 23:59:59-04', DATE '2028-06-30', 2028,
  'cultural', 'high', 'municipality', 'tourism_and_service_demand_spike',
  'BR', 'AM-PARINTINS', 'America/Manaus',
  'Janela projetada para o último fim de semana de junho, regra tradicional do Festival de Parintins; datas de 2028 ainda aguardam confirmação do organizador.',
  'Pode elevar turismo, ocupação hoteleira, transporte fluvial/aéreo, alimentação, atendimento local e demanda por serviços públicos.',
  false, 'tentative', 'Prefeitura de Parintins', 'https://parintins.am.gov.br/?q=277-conteudo-86807-estadao-lista-10-curiosidades-sobre-o-festival-de-parintins',
  '{"city":"Parintins","state":"AM","dateRule":"last_weekend_of_june","pendingOrganizerSchedule":true}'::jsonb
),
(
  'eleicoes-municipais-2028-primeiro-turno', 'Eleições Municipais 2028 - primeiro turno',
  '2028-10-01 08:00:00-03', '2028-10-01 17:00:00-03', DATE '2028-10-01', 2028,
  'civic', 'high', 'national', 'voting',
  'BR', NULL, 'America/Sao_Paulo',
  'Primeiro turno projetado para o primeiro domingo de outubro, conforme a regra constitucional para eleições municipais; aguarda calendário oficial do TSE.',
  'Pode afetar expediente, mobilidade, atendimento e operações de serviços em todo o país durante o horário de votação.',
  false, 'tentative', 'Constituição Federal, art. 29, II', 'https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm',
  '{"election":"Eleições Municipais 2028","round":1,"votingHours":{"start":"08:00","end":"17:00","timezone":"Brasília"},"dateRule":"first_sunday_of_october","pendingTseCalendar":true}'::jsonb
),
(
  'eleicoes-municipais-2028-segundo-turno', 'Eleições Municipais 2028 - segundo turno',
  '2028-10-29 08:00:00-03', '2028-10-29 17:00:00-03', DATE '2028-10-29', 2028,
  'civic', 'high', 'national', 'voting',
  'BR', NULL, 'America/Sao_Paulo',
  'Segundo turno projetado para o último domingo de outubro onde houver; aguarda calendário oficial do TSE.',
  'Onde houver segundo turno, pode afetar expediente, mobilidade, atendimento e operações de serviços durante o horário de votação.',
  false, 'tentative', 'Constituição Federal, art. 29, II', 'https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm',
  '{"election":"Eleições Municipais 2028","round":2,"conditional":true,"votingHours":{"start":"08:00","end":"17:00","timezone":"Brasília"},"dateRule":"last_sunday_of_october","pendingTseCalendar":true}'::jsonb
),
(
  'cirio-de-nazare-belem-2028-impacto', 'Círio de Nazaré 2028 - impacto operacional',
  '2028-10-08 00:00:00-03', '2028-10-11 23:59:59-03', DATE '2028-10-08', 2028,
  'cultural', 'critical', 'municipality', 'public_mobility_disruption',
  'BR', 'PA-BELEM', 'America/Belem',
  'Janela de impacto projetada para o Círio de Nazaré, celebrado no segundo domingo de outubro; a programação oficial de 2028 ainda não foi publicada.',
  'Pode afetar mobilidade, turismo, comércio, atendimento presencial, logística e serviços públicos em Belém.',
  false, 'tentative', 'Círio de Nazaré', 'https://www.ciriodenazare.com.br/',
  '{"city":"Belém","state":"PA","dateRule":"second_sunday_of_october","pendingOrganizerSchedule":true}'::jsonb
),
(
  'black-friday-2028-impacto-operacional', 'Black Friday 2028 - impacto operacional',
  '2028-11-24 00:00:00-03', '2028-11-24 23:59:59-03', DATE '2028-11-24', 2028,
  'commerce', 'high', 'national', 'commerce_peak',
  'BR', NULL, 'America/Sao_Paulo',
  'Pico promocional nacional projetado para a última sexta-feira de novembro.',
  'Pode elevar tráfego, transações, atendimento, logística, antifraude e incidentes operacionais.',
  false, 'scheduled', 'Regra recorrente de calendário comercial', NULL,
  '{"commerceEvent":"black_friday","dateRule":"last_friday_of_november"}'::jsonb
),
(
  'cyber-monday-2028-impacto-operacional', 'Cyber Monday 2028 - impacto operacional',
  '2028-11-27 00:00:00-03', '2028-11-27 23:59:59-03', DATE '2028-11-27', 2028,
  'commerce', 'medium', 'national', 'commerce_peak',
  'BR', NULL, 'America/Sao_Paulo',
  'Data promocional online projetada para a segunda-feira após a Black Friday.',
  'Pode elevar tráfego, transações, atendimento, logística, antifraude e incidentes operacionais.',
  false, 'scheduled', 'Regra recorrente de calendário comercial', NULL,
  '{"commerceEvent":"cyber_monday","dateRule":"monday_after_black_friday"}'::jsonb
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

-- Verification: confirm the 13 impact records and ensure none are
-- classified as legal holidays. Tentative records remain labeled as such.
SELECT slug, local_date, status, is_holiday, source_url
FROM impact_events
WHERE slug IN (
  'carnaval-2028-operacao-brasil',
  'dia-das-maes-2028-impacto-operacional',
  'dia-dos-pais-2028-impacto-operacional',
  'rock-in-rio-2028',
  'sao-joao-campina-grande-2028',
  'sao-joao-caruaru-2028',
  'sao-joao-salvador-2028',
  'festival-parintins-2028',
  'eleicoes-municipais-2028-primeiro-turno',
  'eleicoes-municipais-2028-segundo-turno',
  'cirio-de-nazare-belem-2028-impacto',
  'black-friday-2028-impacto-operacional',
  'cyber-monday-2028-impacto-operacional'
)
ORDER BY local_date;
