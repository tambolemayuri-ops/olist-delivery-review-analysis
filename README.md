# AI Delivery & Review Analysis (Olist, Brazil)

## Problem
Why do customers leave bad reviews, and what should the product team fix first?

## Key takeaway
Late orders average **2.27** stars against **4.29** for on-time orders, and "not received / late" is the largest complaint in a sample of bad reviews (42%).

## Data and tools
- Olist Brazilian e-commerce dataset (Kaggle): 99,441 orders, 99,224 reviews
- MySQL 8.0 for analysis
- AI (Claude) for comment classification

## Findings

**1. Late delivery goes with much lower ratings**

Late means delivered after the estimated date. Only delivered orders are counted.

| Delivery | Reviews | Avg rating |
|---|---|---|
| On time | 89,949 | 4.29 |
| Late | 6,410 | 2.27 |

**2. The longer the delay, the lower the rating**

| Delay | Reviews | Avg rating |
|---|---|---|
| On time | 89,949 | 4.29 |
| 1–3 days | 1,856 | 3.29 |
| 4–7 days | 1,756 | 2.10 |
| 8+ days | 2,798 | 1.70 |

**3. Reasons behind bad reviews (score 1–2)**

| Category | Share |
|---|---|
| Not received / late | 42% |
| Incomplete order | 17% |
| Defective / poor quality | 16% |
| Wrong / not as described | 13% |
| Cancel / refund / service | 7% |
| Unclear / other | 5% |

Method: 100 random bad reviews with a written comment (`ORDER BY RAND(7)`), one main category each, classified by AI.

## Product requirements

| Priority | Requirement | Problem it targets | Success metric |
|---|---|---|---|
| P0 | When an order is likely to be late, notify the customer with a new delivery date | Not received / late | Avg rating of late orders (now 2.27) |
| P0 | Check item count before dispatch; tell the customer if items ship separately | Incomplete order | Share of "incomplete" complaints (now 17%) |
| P1 | Seller scorecard for defects and wrong items, with review of repeat cases | Defective, wrong item (29% together) | Share of these complaints (now 29%) |
| P2 | Show cancellation and refund status on the order page | Cancel / refund / service | Share of these complaints (now 7%) |

**Example user story (P0):** As a customer, I want to know early that my order will be late, so that I can plan and do not have to chase support.

## Files
| File | What it does |
|---|---|
| `00_load_data.sql` | Creates the tables and loads the CSV files |
| `01_delay_vs_rating.sql` | On-time vs late ratings |
| `02_delay_groups.sql` | Rating by length of delay |
| `03_bad_reviews_sample.sql` | Draws the 100-comment sample |
| `bad_reviews_classified.csv` | The 100 sampled comments with AI category labels |

## Limitations
- The category shares come from a sample of 100 comments, not from all bad reviews.
- AI labels are not yet fully checked by hand.
- The delay and rating link is a correlation, not proof of cause.

## Next steps
Manual check of the AI labels, then a Power BI dashboard.
