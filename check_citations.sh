#!/bin/bash

# check_citations.sh - Check for undefined citations in LaTeX files

# Extract all citation keys from .tex files
echo "=== Extracting citations from .tex files ==="
citations=$(grep -hoE '\\cite\{[^}]+\}' *.tex | sed 's/\\cite{//;s/}//' | tr ',' '\n' | sort -u)

# Extract all bibliography keys from .bib files
echo "=== Extracting bibliography entries from .bib files ==="
bibkeys=$(grep -hoE '@[^{]*\{[^,]+' *.bib | sed 's/@[^{]*{//' | sort -u)

# Find citations that don't have corresponding bib entries
echo ""
echo "=== UNDEFINED CITATIONS ==="
for cite in $citations; do
    if ! echo "$bibkeys" | grep -q "^${cite}$"; then
        echo "  ❌ $cite"
    fi
done

# Count statistics
total_cites=$(echo "$citations" | wc -l)
undefined=$(for cite in $citations; do
    if ! echo "$bibkeys" | grep -q "^${cite}$"; then
        echo "$cite"
    fi
done | wc -l)

echo ""
echo "=== SUMMARY ==="
echo "Total unique citations: $total_cites"
echo "Undefined citations: $undefined"
echo "Defined citations: $((total_cites - undefined))"
