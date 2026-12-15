-- Seed: Brazilian holidays for 2028
--
-- Scope mirrors the 2026 coverage currently exposed by v1:
-- national holidays, national optional dates, state holidays and covered capital/municipal holidays.
-- Movable dates are calculated from Easter Sunday 2028-04-16:
-- Carnaval 2028-02-28/29, Ash Wednesday 2028-03-01, Good Friday 2028-04-14,
-- Nossa Senhora da Penha 2028-04-24, Corpus Christi 2028-06-15.
-- Círio de Nazaré is the second Sunday of October: 2028-10-08.
-- Federal optional dates below are projections from recent MGI calendars.
-- Verify them against the 2028 annual ordinance when it is published.
-- Fixed national dates follow Laws 662/1949, 6.802/1980 and 14.759/2023;
-- fixed state/capital dates carry forward the laws represented in the 2027 seed.
--
-- No one-off bridge date is projected for 2028.

WITH source (name, date, type, description, is_fixed, location_code) AS (
VALUES
  ('Aniversário de Belém', DATE '2028-01-12', 'municipal', 'Fundação de Belém do Pará', true, 'PA-belem'),
  ('São Sebastião', DATE '2028-01-20', 'municipal', 'Padroeiro do Rio de Janeiro', true, 'RJ-rio-de-janeiro'),
  ('Aniversário de São Paulo', DATE '2028-01-25', 'municipal', 'Fundação de São Paulo', true, 'SP-sao-paulo'),
  ('Nossa Senhora dos Navegantes', DATE '2028-02-02', 'municipal', 'Padroeira de Porto Alegre', true, 'RS-porto-alegre'),
  ('Aniversário de Macapá', DATE '2028-02-04', 'municipal', 'Fundação de Macapá', true, 'AP-macapa'),
  ('Aniversário do Rio de Janeiro', DATE '2028-03-01', 'municipal', 'Fundação da cidade do Rio de Janeiro', true, 'RJ-rio-de-janeiro'),
  ('Aniversário do Recife', DATE '2028-03-12', 'municipal', 'Fundação de Recife', true, 'PE-recife'),
  ('Aniversário de Aracaju', DATE '2028-03-17', 'municipal', 'Fundação de Aracaju', true, 'SE-aracaju'),
  ('Aniversário de Florianópolis', DATE '2028-03-23', 'municipal', 'Emancipação de Florianópolis', true, 'SC-florianopolis'),
  ('Aniversário de Porto Alegre', DATE '2028-03-26', 'municipal', 'Fundação de Porto Alegre', true, 'RS-porto-alegre'),
  ('Aniversário de Curitiba', DATE '2028-03-29', 'municipal', 'Fundação de Curitiba', true, 'PR-curitiba'),
  ('Aniversário de Salvador', DATE '2028-03-29', 'municipal', 'Fundação de Salvador', true, 'BA-salvador'),
  ('Nossa Senhora da Penha', DATE '2028-04-24', 'municipal', 'Padroeira do ES e de Vitória - Feriado municipal', false, 'ES-vitoria'),
  ('Aniversário de Cuiabá', DATE '2028-04-08', 'municipal', 'Fundação de Cuiabá', true, 'MT-cuiaba'),
  ('Aniversário de Fortaleza', DATE '2028-04-13', 'municipal', 'Fundação de Fortaleza', true, 'CE-fortaleza'),
  ('Fundação de Brasília', DATE '2028-04-21', 'municipal', 'Aniversário de Brasília', true, 'DF-brasilia'),
  ('São Jorge', DATE '2028-04-23', 'municipal', 'Padroeiro do Rio de Janeiro', true, 'RJ-rio-de-janeiro'),
  ('Corpus Christi', DATE '2028-06-15', 'municipal', 'Feriado municipal de Florianópolis', false, 'SC-florianopolis'),
  ('Corpus Christi', DATE '2028-06-15', 'municipal', 'Feriado municipal de São Paulo', false, 'SP-sao-paulo'),
  ('São João', DATE '2028-06-24', 'municipal', 'Feriado municipal de Recife', true, 'PE-recife'),
  ('Nossa Senhora do Carmo', DATE '2028-07-16', 'municipal', 'Padroeira de Recife', true, 'PE-recife'),
  ('Aniversário de João Pessoa', DATE '2028-08-05', 'municipal', 'Fundação de João Pessoa - Nossa Senhora das Neves', true, 'PB-joao-pessoa'),
  ('Nossa Senhora da Assunção', DATE '2028-08-15', 'municipal', 'Padroeira de Fortaleza', true, 'CE-fortaleza'),
  ('Aniversário de Teresina', DATE '2028-08-16', 'municipal', 'Fundação de Teresina', true, 'PI-teresina'),
  ('Aniversário de Campo Grande', DATE '2028-08-26', 'municipal', 'Fundação de Campo Grande', true, 'MS-campo-grande'),
  ('Aniversário de São Luís', DATE '2028-09-08', 'municipal', 'Fundação de São Luís', true, 'MA-sao-luis'),
  ('Aniversário de Vitória', DATE '2028-09-08', 'municipal', 'Fundação de Vitória', true, 'ES-vitoria'),
  ('Nossa Senhora da Luz dos Pinhais', DATE '2028-09-08', 'municipal', 'Padroeira de Curitiba', true, 'PR-curitiba'),
  ('Aniversário de Boa Vista', DATE '2028-09-09', 'municipal', 'Fundação de Boa Vista', true, 'RR-boa-vista'),
  ('Aniversário de Porto Velho', DATE '2028-10-02', 'municipal', 'Fundação de Porto Velho', true, 'RO-porto-velho'),
  ('Círio de Nazaré', DATE '2028-10-08', 'municipal', 'Segundo domingo de outubro - Belém do Pará', false, 'PA-belem'),
  ('Aniversário de Goiânia', DATE '2028-10-24', 'municipal', 'Fundação de Goiânia', true, 'GO-goiania'),
  ('Aniversário de Manaus', DATE '2028-10-24', 'municipal', 'Fundação de Manaus', true, 'AM-manaus'),
  ('Consciência Negra', DATE '2028-11-20', 'municipal', 'Feriado municipal do Rio de Janeiro', true, 'RJ-rio-de-janeiro'),
  ('Consciência Negra', DATE '2028-11-20', 'municipal', 'Feriado municipal de São Paulo', true, 'SP-sao-paulo'),
  ('Nossa Senhora da Apresentação', DATE '2028-11-21', 'municipal', 'Padroeira de Natal', true, 'RN-natal'),
  ('Aniversário de Maceió', DATE '2028-12-05', 'municipal', 'Fundação de Maceió', true, 'AL-maceio'),
  ('Nossa Senhora da Conceição', DATE '2028-12-08', 'municipal', 'Padroeira de Manaus - Feriado municipal', true, 'AM-manaus'),
  ('Nossa Senhora da Conceição', DATE '2028-12-08', 'municipal', 'Padroeira de Cuiabá - Feriado municipal', true, 'MT-cuiaba'),
  ('Nossa Senhora da Conceição', DATE '2028-12-08', 'municipal', 'Padroeira de Teresina - Feriado municipal', true, 'PI-teresina'),
  ('Nossa Senhora da Conceição', DATE '2028-12-08', 'municipal', 'Padroeira de Boa Vista - Feriado municipal', true, 'RR-boa-vista'),
  ('Nossa Senhora da Conceição da Praia', DATE '2028-12-08', 'municipal', 'Padroeira de Salvador', true, 'BA-salvador'),
  ('Aniversário de Londrina', DATE '2028-12-10', 'municipal', 'Fundação de Londrina', true, 'PR-londrina'),
  ('Aniversário de Belo Horizonte', DATE '2028-12-12', 'municipal', 'Fundação de Belo Horizonte', true, 'MG-belo-horizonte'),
  ('Aniversário de Natal', DATE '2028-12-25', 'municipal', 'Fundação de Natal (coincide com Natal nacional)', true, 'RN-natal'),
  ('Aniversário de Rio Branco', DATE '2028-12-28', 'municipal', 'Fundação de Rio Branco', true, 'AC-rio-branco'),

  ('Confraternização Universal', DATE '2028-01-01', 'national', 'Ano Novo', true, 'BR'),
  ('Paixão de Cristo', DATE '2028-04-14', 'national', 'Sexta-feira Santa', false, 'BR'),
  ('Tiradentes', DATE '2028-04-21', 'national', 'Dia de Tiradentes', true, 'BR'),
  ('Dia do Trabalho', DATE '2028-05-01', 'national', 'Dia Mundial do Trabalho', true, 'BR'),
  ('Independência do Brasil', DATE '2028-09-07', 'national', 'Dia da Independência', true, 'BR'),
  ('Nossa Senhora Aparecida', DATE '2028-10-12', 'national', 'Padroeira do Brasil', true, 'BR'),
  ('Finados', DATE '2028-11-02', 'national', 'Dia de Finados', true, 'BR'),
  ('Proclamação da República', DATE '2028-11-15', 'national', 'Dia da Proclamação da República', true, 'BR'),
  ('Dia da Consciência Negra', DATE '2028-11-20', 'national', 'Dia Nacional de Zumbi e da Consciência Negra', true, 'BR'),
  ('Natal', DATE '2028-12-25', 'national', 'Nascimento de Jesus Cristo', true, 'BR'),

  ('Carnaval', DATE '2028-02-28', 'optional', 'Segunda-feira de Carnaval - previsão de ponto facultativo; validar portaria MGI 2028', false, 'BR'),
  ('Carnaval', DATE '2028-02-29', 'optional', 'Terça-feira de Carnaval - previsão de ponto facultativo; validar portaria MGI 2028', false, 'BR'),
  ('Quarta-feira de Cinzas', DATE '2028-03-01', 'optional', 'Previsão de ponto facultativo até 14h; validar portaria MGI 2028', false, 'BR'),
  ('Corpus Christi', DATE '2028-06-15', 'optional', 'Previsão de ponto facultativo; validar portaria MGI 2028', false, 'BR'),
  ('Sexta-feira após Corpus Christi', DATE '2028-06-16', 'optional', 'Previsão de ponto facultativo; validar portaria MGI 2028', false, 'BR'),

  ('Criação do estado', DATE '2028-01-04', 'state', 'Feriado estadual de Rondônia', true, 'RO'),
  ('Dia do Católico', DATE '2028-01-20', 'state', 'Santo Sebastião - Feriado estadual do Acre', true, 'AC'),
  ('Dia do Evangélico', DATE '2028-01-23', 'state', 'Feriado estadual do Acre', true, 'AC'),
  ('Carnaval', DATE '2028-02-28', 'state', 'Feriado estadual do Rio de Janeiro', false, 'RJ'),
  ('Carnaval', DATE '2028-02-29', 'state', 'Feriado estadual do Rio de Janeiro', false, 'RJ'),
  ('Data Magna de Pernambuco', DATE '2028-03-06', 'state', 'Revolução Pernambucana de 1817', true, 'PE'),
  ('Dia da Batalha do Jenipapo', DATE '2028-03-13', 'state', 'Feriado estadual do Piauí', true, 'PI'),
  ('Autonomia do Estado', DATE '2028-03-18', 'state', 'Instalação de Tocantins', true, 'TO'),
  ('Dia de São José', DATE '2028-03-19', 'state', 'Padroeiro do Amapá - Feriado estadual', true, 'AP'),
  ('São José', DATE '2028-03-19', 'state', 'Feriado estadual do Ceará e padroeiro de Fortaleza', true, 'CE'),
  ('Abolição da escravidão no Ceará', DATE '2028-03-25', 'state', 'Feriado estadual do Ceará', true, 'CE'),
  ('Nossa Senhora da Penha', DATE '2028-04-24', 'state', 'Data Magna do Espírito Santo - Padroeira do Estado', false, 'ES'),
  ('Fundação de Brasília', DATE '2028-04-21', 'state', 'Aniversário de Brasília', true, 'DF'),
  ('Tiradentes', DATE '2028-04-21', 'state', 'Dia de Tiradentes (feriado nacional e especial para MG)', true, 'MG'),
  ('Dia de São Jorge', DATE '2028-04-23', 'state', 'Padroeiro do Rio de Janeiro', true, 'RJ'),
  ('Aniversário do Acre', DATE '2028-06-15', 'state', 'Data magna do Estado do Acre', true, 'AC'),
  ('Dia do Evangélico', DATE '2028-06-18', 'state', 'Feriado estadual de Rondônia', true, 'RO'),
  ('São João', DATE '2028-06-24', 'state', 'Feriado estadual de Alagoas', true, 'AL'),
  ('São João', DATE '2028-06-24', 'state', 'Feriado estadual de Pernambuco', true, 'PE'),
  ('São Pedro', DATE '2028-06-29', 'state', 'Feriado estadual de Alagoas', true, 'AL'),
  ('Independência da Bahia', DATE '2028-07-02', 'state', 'Feriado estadual da Bahia', true, 'BA'),
  ('Emancipação Política de Sergipe', DATE '2028-07-08', 'state', 'Data Magna de Sergipe', true, 'SE'),
  ('Revolução Constitucionalista de 1932', DATE '2028-07-09', 'state', 'Feriado estadual de São Paulo', true, 'SP'),
  ('São Tiago', DATE '2028-07-25', 'state', 'Feriado estadual do Amapá', true, 'AP'),
  ('Adesão do Maranhão à Independência do Brasil', DATE '2028-07-28', 'state', 'Feriado estadual do Maranhão', true, 'MA'),
  ('Fundação do Estado', DATE '2028-08-05', 'state', 'Feriado estadual da Paraíba - Nossa Senhora das Neves', true, 'PB'),
  ('Início da Revolução Acreana', DATE '2028-08-06', 'state', 'Feriado estadual do Acre', true, 'AC'),
  ('Criação da capitania', DATE '2028-08-11', 'state', 'Catarina de Alexandria - Padroeira do estado', true, 'SC'),
  ('Adesão do Grão-Pará à Independência do Brasil', DATE '2028-08-15', 'state', 'Feriado estadual do Pará', true, 'PA'),
  ('Dia da Amazônia', DATE '2028-09-05', 'state', 'Feriado estadual do Acre', true, 'AC'),
  ('Elevação do Amazonas à categoria de província', DATE '2028-09-05', 'state', 'Feriado estadual do Amazonas', true, 'AM'),
  ('Nossa Senhora da Natividade', DATE '2028-09-08', 'state', 'Padroeira do Tocantins', true, 'TO'),
  ('Emancipação Política de Alagoas', DATE '2028-09-16', 'state', 'Feriado estadual de Alagoas', true, 'AL'),
  ('Revolução Farroupilha', DATE '2028-09-20', 'state', 'Feriado estadual do Rio Grande do Sul', true, 'RS'),
  ('Mártires de Cunhaú e Uruaçu', DATE '2028-10-03', 'state', 'Feriado estadual do Rio Grande do Norte', true, 'RN'),
  ('Criação do estado', DATE '2028-10-05', 'state', 'Feriado estadual de Roraima', true, 'RR'),
  ('Criação do estado', DATE '2028-10-05', 'state', 'Criação do estado do Tocantins', true, 'TO'),
  ('Criação do estado', DATE '2028-10-11', 'state', 'Feriado estadual do Mato Grosso do Sul', true, 'MS'),
  ('Dia do Piauí', DATE '2028-10-19', 'state', 'Aniversário do estado', true, 'PI'),
  ('Dia do Comerciário', DATE '2028-10-20', 'state', 'Feriado estadual do Rio de Janeiro', true, 'RJ'),
  ('Assinatura do Tratado de Petrópolis', DATE '2028-11-17', 'state', 'Feriado estadual do Acre', true, 'AC'),
  ('Dia do Evangélico', DATE '2028-11-30', 'state', 'Feriado estadual de Alagoas', true, 'AL'),
  ('Dia do Evangélico', DATE '2028-11-30', 'state', 'Feriado distrital', true, 'DF'),
  ('Nossa Senhora da Conceição', DATE '2028-12-08', 'state', 'Padroeira do Amazonas - Feriado estadual', true, 'AM'),
  ('Emancipação do Paraná', DATE '2028-12-19', 'state', 'Feriado estadual do Paraná', true, 'PR')
),
inserted_holidays AS (
  INSERT INTO holidays (name, date, year, type, description, is_fixed)
  SELECT s.name, s.date, 2028, s.type, s.description, s.is_fixed
  FROM source s
  WHERE NOT EXISTS (
    SELECT 1
    FROM holidays h
    WHERE h.name = s.name
      AND h.date = s.date
      AND h.year = 2028
      AND h.type = s.type
      AND COALESCE(h.description, '') = COALESCE(s.description, '')
  )
  RETURNING id, name, date, year, type, description
),
target_holidays AS (
  SELECT id, name, date, year, type, description
  FROM inserted_holidays

  UNION ALL

  SELECT h.id, h.name, h.date, h.year, h.type, h.description
  FROM source s
  JOIN holidays h
    ON h.name = s.name
   AND h.date = s.date
   AND h.year = 2028
   AND h.type = s.type
   AND COALESCE(h.description, '') = COALESCE(s.description, '')
)
INSERT INTO holiday_locations (holiday_id, location_id)
SELECT h.id, l.id
FROM source s
JOIN target_holidays h
  ON h.name = s.name
 AND h.date = s.date
 AND h.year = 2028
 AND h.type = s.type
 AND COALESCE(h.description, '') = COALESCE(s.description, '')
JOIN locations l ON l.code = s.location_code
WHERE NOT EXISTS (
  SELECT 1
  FROM holiday_locations hl
  WHERE hl.holiday_id = h.id
    AND hl.location_id = l.id
);

-- Verification: inspect the 2028 record and location counts by scope.
SELECT h.type, COUNT(DISTINCT h.id) AS holiday_records,
       COUNT(DISTINCT l.code) AS covered_locations
FROM holidays h
JOIN holiday_locations hl ON hl.holiday_id = h.id
JOIN locations l ON l.id = hl.location_id
WHERE h.year = 2028
GROUP BY h.type
ORDER BY h.type;
