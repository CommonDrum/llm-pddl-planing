#!/usr/bin/env python3
"""
Helper script to run the PDDL analysis tools.
"""

import sys
from src.analysis.analyze import main

if __name__ == "__main__":
    sys.exit(main())