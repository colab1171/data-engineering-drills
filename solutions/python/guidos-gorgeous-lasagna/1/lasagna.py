"""Functions used in preparing Guido's gorgeous lasagna."""

EXPECTED_BAKE_TIME = 40
PREPARATION_TIME = 2


def bake_time_remaining(elapsed_bake_time):
    """Return remaining bake time (in minutes) derived from EXPECTED_BAKE_TIME."""
    return EXPECTED_BAKE_TIME - elapsed_bake_time


def preparation_time_in_minutes(number_of_layers):
    """Return total preparation time (in minutes) for the given number of layers."""
    return number_of_layers * PREPARATION_TIME


def elapsed_time_in_minutes(number_of_layers, elapsed_bake_time):
    """Return total time elapsed (in minutes) preparing and baking the lasagna."""
    return preparation_time_in_minutes(number_of_layers) + elapsed_bake_time