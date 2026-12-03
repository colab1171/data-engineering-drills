# ==========================================
# DAY 01 - PYTHON (Exercism)
# ==========================================
# Topic: Guido's Gorgeous Lasagna
 # Constants: Define fixed rules at the top in SCREAMING_SNAKE_CASE so all functions can read them without hardcoding.
 # Functions: Use def, snake_case parameters, a first-line """docstring""", and return (not print()) to pass data back.
 # Composition: Call one function inside another ($f(g(x))$) to stay DRY and avoid repeating logic.
 # Import Guard: Wrap local test calls in if __name__ == "__main__": so they only run when executed directly.
 # PEP 8 Style: Add spaces after commas, comment templates with #, and remove trailing blank lines.

# ==========================================
# 2. BASELINE SYNTAX (Python Basics)
# ==========================================

# --- Module-Level Constants (SCREAMING_SNAKE_CASE) ---
# CONSTANT_ONE = 40
# CONSTANT_TWO = 2

# --- Pattern 1: Single-Responsibility Function ---
# def function_one(parameter):
#     """Describe inputs and returned value."""
#     return CONSTANT_ONE - parameter  # 'return' hands data back to the caller

# --- Pattern 2: Function Composition f(g(x)) ---
# def function_two(parameter_1, parameter_2):
#     """Reuse function_one instead of repeating its math."""
#     return function_one(parameter_1) + parameter_2

# --- Pattern 3: Import Guard + Execution ---
# Runs ONLY when executed directly (python day_01.py), stays quiet if imported.
# if __name__ == "__main__":
#     result = function_two(3, 20)
#     print(result)  # 'print' displays to terminal; it does NOT pass data
# 
# =========================================================================
# Delibrate Variations 
# =========================================================================
# ------------------------------------------
# 3. DELIBERATE VARIATIONS (Zero-Hint Drills)
# ------------------------------------------
"""
### Drill 1 : ETL Pipeline SLA Estimator
- **Goal:** Estimate runtime and track whether a daily ETL job breaches its 60-minute SLA.
- **Constants (Module-Level):**
  - `DAILY_SLA_MINUTES = 60`
  - `MINUTES_PER_PARTITION = 4`
- **Rules:**
  - Place a docstring on line 1 inside every `def`.
  - Never hardcode `60` or `4` inside a function body.
  - Guard test `print()` calls inside `if __name__ == "__main__":`.
"""


# Constants:
DAILY_SLA_MINUTES = 60
MINUTES_PER_PARTITION = 4
RETRY_PENALTY_MINUTES = 5
COST_PER_MINUTE = 0.25    # Dollars per minute of active compute
CLUSTER_BOOT_COST = 1.50  # Fixed dollar fee every time a cluster starts
BILLING_DAYS = 30   # Days in one billing cycle


# Problem 1: sla_minutes_remaining(elapsed_minutes).
# Expected: (25) -> 35 | (65) -> -5
def sla_minutes_remaining(elapsed_minutes):
    """
    Return minutes remaining before breaching DAILY_SLA_MINUTES.
    """
    return DAILY_SLA_MINUTES - elapsed_minutes

# Problem 2: partition_load_time(num_partitions)
# Expected: (6) -> 24
def partition_load_time(num_partitions):
    """
    Return total minutes needed to load `num_partitions`
    """
    return MINUTES_PER_PARTITION * num_partitions

# Problem 3: total_pipeline_time(num_partitions, transform_minutes)
# Expected: (6, 15) -> 39
def total_pipeline_time(num_partitions, transform_minutes):
    """
    Return total runtime by calling `partition_load_time` inside this function
    """
    return partition_load_time(num_partitions) + transform_minutes


### Drill 2: Nested Composition 
"""
In real ETL pipelines, tasks sometimes fail and retry, adding cluster restart overhead. This variation pushes you to
chain two existing functions together ($h(f(g(x)))$) while introducing a third parameter and a new constant.
"""
# New Constant (add at the top with your other constants):
# RETRY_PENALTY_MINUTES = 5

# Problem 4: sla_buffer_after_run(num_partitions, transform_minutes, num_retries)
# Return minutes remaining in the daily SLA after running the pipeline AND
# paying the retry penalty (num_retries * RETRY_PENALTY_MINUTES).
# Rule: You MUST call both `total_pipeline_time` and `sla_minutes_remaining`.
# Expected: (6, 15, 2) -> 11 | (10, 15, 2) -> -5

def sla_buffer_after_run(num_partitions, transform_minutes, num_retries):
    """
    Return SLA minutes remaining after pipeline runtime and retry penalties.
    """
    return sla_minutes_remaining(total_pipeline_time(num_partitions, transform_minutes) + (num_retries * RETRY_PENALTY_MINUTES))


### Drill 3: Cloud Compute Cost Estimator (4-Level Composition)
"""
Estimate daily and monthly cloud warehouse costs for your ETL pipeline.
- **New Constants (add to top of Section 3):**
  - `COST_PER_MINUTE = 0.25`    # Dollars per minute of active compute
  - `CLUSTER_BOOT_COST = 1.50`  # Fixed dollar fee every time a cluster starts
  - `BILLING_DAYS = 30`         # Days in one billing cycle
- **Rules:**
  - Include a docstring on line 1 of every function.
  - Reuse existing functions—never repeat partition or runtime math.
  - Use clear local variables inside complex functions instead of one giant line.
"""

# Problem 5: daily_pipeline_cost(num_partitions, transform_minutes, num_retries)
# Return total dollar cost for ONE day's run:
#   1. Compute cost: total active minutes (pipeline runtime + retry penalty) * COST_PER_MINUTE.
#   2. Boot cost: the cluster boots ONCE for the initial run, PLUS once for each retry.
# Rule: MUST call `total_pipeline_time`.
# Expected: (6, 15, 2) -> 16.75 | (4, 10, 0) -> 8.0
def daily_pipeline_cost(num_partitions, transform_minutes, num_retries):
    """
    Return total dollar cost for one day's pipeline run including compute and boot fees.
    """
    compute_cost = (total_pipeline_time(num_partitions, transform_minutes) + (num_retries * RETRY_PENALTY_MINUTES)) * COST_PER_MINUTE
    boot_cost = (1 + num_retries) * CLUSTER_BOOT_COST
    return compute_cost + boot_cost


# Problem 6: monthly_budget_remaining(monthly_budget, num_partitions, transform_minutes, num_retries)
# Return dollars remaining in `monthly_budget` after running the pipeline daily
# for the full billing cycle (BILLING_DAYS).
# Rule: MUST call `daily_pipeline_cost`.
# Expected: (600, 6, 15, 2) -> 97.5 | (200, 4, 10, 0) -> -40.0

def monthly_budget_remaining(monthly_budget, num_partitions, transform_minutes, num_retries):
    """
    Return remaining monthly budget after running the pipeline for BILLING_DAYS.
    """
    return monthly_budget - (daily_pipeline_cost(num_partitions, transform_minutes, num_retries) * BILLING_DAYS)

# Execution (Import Guard):
if __name__ == "__main__":
    assert monthly_budget_remaining(600, 6, 15, 2) == 97.5, "Error in function"
    assert monthly_budget_remaining(200, 4, 10, 0) == -40.0, "Error in function"
    print("All tests passed!")