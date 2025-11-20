(define-data-var risk-assessor principal tx-sender)
(define-data-var hazard-counter uint u0)

(define-map hazard-identification
  { hazard-id: uint }
  {
    facility-id: principal,
    hazard-type: (string-ascii 50),
    process-stage: (string-ascii 50),
    description: (string-ascii 100),
    identification-date: uint
  }
)

(define-map probability-analysis
  { probability-id: uint }
  {
    hazard-id: uint,
    occurrence-likelihood: uint,
    frequency-per-year: uint,
    probability-score: uint,
    historical-incidents: uint
  }
)

(define-map severity-evaluation
  { severity-id: uint }
  {
    hazard-id: uint,
    consumer-impact: uint,
    health-severity: uint,
    business-impact: uint,
    severity-score: uint
  }
)

(define-map mitigation-strategies
  { mitigation-id: uint }
  {
    hazard-id: uint,
    strategy-description: (string-ascii 100),
    effectiveness-rating: uint,
    implementation-cost: uint,
    priority-level: uint
  }
)

(define-public (identify-hazard (facility principal) (h-type (string-ascii 50)) (stage (string-ascii 50)) (desc (string-ascii 100)) (date uint))
  (let
    ((hazard-id (var-get hazard-counter)))
    (map-set hazard-identification
      { hazard-id: hazard-id }
      {
        facility-id: facility,
        hazard-type: h-type,
        process-stage: stage,
        description: desc,
        identification-date: date
      }
    )
    (var-set hazard-counter (+ hazard-id u1))
    (ok hazard-id)
  )
)

(define-public (analyze-probability (hazard-id uint) (likelihood uint) (frequency uint) (incidents uint))
  (let
    ((probability-id (var-get hazard-counter)))
    (map-set probability-analysis
      { probability-id: probability-id }
      {
        hazard-id: hazard-id,
        occurrence-likelihood: likelihood,
        frequency-per-year: frequency,
        probability-score: (/ (* likelihood frequency) u100),
        historical-incidents: incidents
      }
    )
    (var-set hazard-counter (+ probability-id u1))
    (ok probability-id)
  )
)

(define-public (evaluate-severity (hazard-id uint) (consumer-impact uint) (health-severity uint) (business-impact uint))
  (let
    ((severity-id (var-get hazard-counter)))
    (map-set severity-evaluation
      { severity-id: severity-id }
      {
        hazard-id: hazard-id,
        consumer-impact: consumer-impact,
        health-severity: health-severity,
        business-impact: business-impact,
        severity-score: (/ (+ consumer-impact (+ health-severity business-impact)) u3)
      }
    )
    (var-set hazard-counter (+ severity-id u1))
    (ok severity-id)
  )
)

(define-public (establish-mitigation (hazard-id uint) (strategy (string-ascii 100)) (effectiveness uint) (cost uint) (priority uint))
  (let
    ((mitigation-id (var-get hazard-counter)))
    (map-set mitigation-strategies
      { mitigation-id: mitigation-id }
      {
        hazard-id: hazard-id,
        strategy-description: strategy,
        effectiveness-rating: effectiveness,
        implementation-cost: cost,
        priority-level: priority
      }
    )
    (var-set hazard-counter (+ mitigation-id u1))
    (ok mitigation-id)
  )
)

(define-read-only (get-hazard (hazard-id uint))
  (map-get? hazard-identification { hazard-id: hazard-id })
)

(define-read-only (get-probability (probability-id uint))
  (map-get? probability-analysis { probability-id: probability-id })
)

(define-read-only (get-severity (severity-id uint))
  (map-get? severity-evaluation { severity-id: severity-id })
)

(define-read-only (get-mitigation (mitigation-id uint))
  (map-get? mitigation-strategies { mitigation-id: mitigation-id })
)

