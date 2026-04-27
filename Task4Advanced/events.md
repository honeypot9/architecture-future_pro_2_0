# Каталог событий и интеграций "Будущее 2.0"

## Матрица событий, источников и подписчиков

| Событие                         | Домен-источник | Bounded Context                         | Подписчики                                       | Минимальный контракт                                                                  |
|---------------------------------|----------------|-----------------------------------------|--------------------------------------------------|---------------------------------------------------------------------------------------|
| **PatientRegistered**           | Медицинский    | Patient Care / PatientProfile           | Customer 360, Fintech Lending, Data Mesh         | `{patient_id, demographics, consent_flags, registered_at}`                            |
| **ClinicalCaseOpened**          | Медицинский    | Patient Care / TherapyCase              | Diagnostics AI, Pharma Supply, Data Mesh         | `{case_id, patient_id, care_plan, estimated_cost, domain_version}`                    |
| **ClinicalObservationCaptured** | Медицинский    | Patient Care / TherapyCase              | Diagnostics AI, Data Mesh                        | `{case_id, observation_type, payload_ref, captured_at, producer}`                     |
| **CaseClosed**                  | Медицинский    | Patient Care / TherapyCase              | Data Mesh, Customer 360, Financial Reporting     | `{case_id, patient_id, outcome, total_cost, closed_at}`                               |
| **AIStudySubmitted**            | Diagnostics AI | Diagnostics AI / AIStudy                | Model Ops, Data Mesh                             | `{study_id, case_id, data_references, study_type, submitted_at}`                      |
| **AIReportPublished**           | Diagnostics AI | Diagnostics AI / AIStudy                | Patient Care, Data Mesh, Compliance              | `{study_id, case_id, model_version, confidence, report_uri, findings_summary}`        |
| **DrugBatchDispatched**         | Pharma Supply  | Pharma Supply / Supply Chain            | Logistics, Compliance, Data Mesh                 | `{shipment_id, case_id, batch_no, drug_code, quantity, dispatched_at}`                |
| **DrugBatchReceived**           | Pharma Supply  | Pharma Supply / Supply Chain            | Patient Care, Data Mesh, Compliance              | `{shipment_id, case_id, batch_no, expiry, cold_chain_status, received_at}`            |
| **CreditApplicationCreated**    | Финансовый     | Fintech Lending / Loan Origination      | Risk Scoring, Payments, Data Mesh                | `{application_id, patient_id, amount, purpose, score, channel, created_at}`           |
| **CreditContractCreated**       | Финансовый     | Fintech Lending / Credit Contract       | Payments, Data Mesh, Customer 360                | `{contract_id, application_id, principal, interest_rate, term, currency, created_at}` |
| **PaymentScheduleGenerated**    | Финансовый     | Fintech Lending / Credit Contract       | Payments, Data Mesh                              | `{schedule_id, contract_id, instalments_count, total_amount, generated_at}`           |
| **PaymentAuthorized**           | Финансовый     | Payments & Billing / Payment Processing | Fintech Lending, Data Mesh                       | `{payment_id, contract_id, amount, method, authorized_at, authorization_code}`        |
| **PaymentSettled**              | Финансовый     | Payments & Billing / Payment Processing | Fintech Lending, Data Mesh, Customer 360         | `{payment_id, status, settled_at, fee, processor_reference, net_amount}`              |
| **DataProductPublished**        | Data Mesh      | Data Mesh Platform / Data Products      | Self-service Portal, Compliance, Downstream Apps | `{product_id, domain, version, schema_ref, owner, sla, published_at}`                 |
| **DataQualityAlertRaised**      | Data Mesh      | Data Mesh Platform / Data Quality       | Domain Teams, Compliance, Monitoring             | `{product_id, severity, failed_check, detected_at, resolution_deadline}`              |
| **CustomerSegmentUpdated**      | Customer 360   | Customer 360 / Segmentation             | Patient Care, Fintech Lending, Marketing         | `{segment_id, criteria_hash, members_delta, valid_from, updated_at}`                  |

## Преимущества событийного подхода для "Будущего 2.0"

### Сравнение с текущей архитектурой (Camel + DWH)

| Критерий                        | Текущая архитектура (Camel + DWH)                                                                              | Целевая событийная архитектура                                                                                                                 |
|---------------------------------|----------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------|
| **Time-to-market**              | Каждая интеграция требует: синхронных маршрутов Camel, правок в SQL Server, изменений PowerBuilder интерфейсов | Домен публикует события один раз, подписчики подключаются самостоятельно. Новые витрины собираются из потоков событий без изменения источников |
| **Масштабируемость**            | Монолитная БД SQL Server и централизованная шина Camel становятся узкими местами при росте нагрузки            | Kafka и Flink масштабируются горизонтально. Данные разделены по топикам доменов. Каждый домен масштабируется независимо                        |
| **Независимость доменов**       | DWH содержит смешанную бизнес-логику всех доменов. Сложно выделить ответственность                             | Bounded contexts владеют своими агрегатами и событиями. Data Mesh обеспечивает контрактный слой между доменами                                 |
| **Near-real-time обработка**    | DWH работает в пакетном режиме, формирование отчётов занимает часы                                             | Потоки событий доставляются за секунды. Self-service BI работает с почти реальными данными через потоковые витрины                             |
| **Надёжность и восстановление** | Camel-маршруты сложно тестировать, откаты выполняются вручную. DWH восстановление требует долгого времени      | События версионируются, хранятся в журнале (event journal). Возможность переигрывания событий для восстановления состояния                     |
| **Подключение партнёров**       | Требует индивидуальных адаптеров на Camel для каждого партнёра                                                 | Партнёры получают AsyncAPI спецификации и могут публиковать/потреблять события с mTLS аутентификацией                                          |

### Бизнес-выгоды для "Будущего 2.0"

#### 1. Ускорение разработки и вывода новых продуктов

- **Новые финтех-сервисы:** могут подписаться на события медицинского домена и предлагать таргетированные продукты
- **Медицинские инновации:** ИИ-сервисы получают доступ к потоковым клиническим данным для обучения моделей
- **Партнёрские интеграции:** фармацевтические компании интегрируются через стандартизированные события поставок

#### 2. Повышение гибкости аналитики

- **Self-service портал:** работает поверх согласованных контрактов событий, не зависит от PowerBuilder
- **Гибкие отчёты:** пользователи конструируют отчёты из потоковых витрин без ожидания ночных ETL
- **Экспериментальный анализ:** возможность создавать временные витрины для тестирования гипотез

#### 3. Соответствие регуляторным требованиям

- **Аудит и трейсинг:** все события логируются с полным аудитом
- **Контроль доступа:** fine-grained авторизация через Keycloak + OPA для событий
- **Конфиденциальность данных:** медицинские и финансовые данные маскируются в аналитических событиях

#### 4. Снижение операционных затрат

- **Автоматическое масштабирование:** Kafka и обработчики масштабируются по нагрузке
- **Упрощение мониторинга:** единая observability стека для всех событий
- **Снижение зависимости от легаси:** постепенный отказ от SQL Server и Camel

### Технические преимущества

#### Для Data Mesh реализации:

- **Дата-продукты как first-class citizens:** домены публикуют события как дата-продукты
- **Схемы как контракты:** Schema Registry обеспечивает совместимость между версиями
- **Качество данных в реальном времени:** мониторинг качества как поток событий

#### Для интеграции легаси:

- **Антикоррупционный слой:** изолирует новую архитектуру от старых форматов данных
- **Поэтапная миграция:** возможность параллельной работы старой и новой систем
- **Read-only доступ к DWH:** временное решение для совместимости во время миграции

#### Для геораспределения:

- **Георепликация событий:** Kafka поддерживает мультирегиональные кластеры
- **Локальная обработка:** домены могут обрабатывать события в ближайшем регионе
- **Резервные копии:** события реплицируются для disaster recovery

### Измеряемые улучшения

| Метрика                            | До трансформации | После трансформации      | Улучшение |
|------------------------------------|------------------|--------------------------|-----------|
| Время формирования сложного отчёта | 2-4 часа         | < 10 секунд              | 99.9%     |
| Time-to-market новых интеграций    | 2-3 месяца       | 1-2 недели               | 75%       |
| Доступность аналитических данных   | EOD (end of day) | Near-real-time (1-5 сек) | 99.9%     |
| Время восстановления после сбоя    | 4-8 часов        | < 30 минут               | 90%       |
| Стоимость хранения данных (TCO)    | 100%             | 60-70%                   | 30-40%    |

## Миграционная стратегия к событийной архитектуре

### Этап 1: Внедрение Event Backbone (0-6 месяцев)

1. Развёртывание Kafka кластера с Schema Registry
2. Создание антикоррупционного слоя для публикации событий из DWH
3. Пилот в 1-2 доменах (финансовые расчёты, пациентский поток)

### Этап 2: Расширение на критические домены (6-18 месяцев)

1. Постепенная миграция доменов на публикацию собственных событий
2. Запуск потоковых витрин для аналитики
3. Внедрение Data Mesh принципов

### Этап 3: Полный переход (18-36 месяцев)

1. Отказ от точечных синхронных интеграций
2. Переход на доменную аналитику на основе потоков данных
3. Депрекация легаси Camel шины и DWH

## Заключение

Событийная архитектура обеспечивает "Будущему 2.0" необходимую гибкость, масштабируемость и скорость для достижения
стратегических целей:

- Независимое развитие медицинских и финансовых направлений
- Быстрое подключение новых партнёров (фармацевтика, оборудование)
- Near-real-time аналитика для оперативного управления
- Соответствие регуляторным требованиям при масштабировании на новые регионы

Переход от интеграции через Camel и DWH к событийно-ориентированной архитектуре является критическим для поддержки роста
компании в трёх направлениях: продукты, география и данные.
