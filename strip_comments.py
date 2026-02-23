#!/usr/bin/env python3
"""Strip COBOL comments but preserve commented-out code.

Commented-out code is distinguished from regular comments by indentation:
- Real code lives in Area B (columns 12-72), so after the '*' in column 7,
  there are 4+ spaces before a COBOL verb or data reference.
- Regular comments have text starting within 0-3 spaces after the '*',
  often with border characters ('*', '-') at the end.
"""

import re
import sys

COBOL_VERBS = {
    'ACCEPT', 'ADD', 'ALTER', 'CALL', 'CANCEL', 'CLOSE', 'COMPUTE',
    'CONTINUE', 'DELETE', 'DISPLAY', 'DIVIDE', 'ELSE', 'END-CALL',
    'END-COMPUTE', 'END-DELETE', 'END-EVALUATE', 'END-IF', 'END-MULTIPLY',
    'END-PERFORM', 'END-READ', 'END-RETURN', 'END-REWRITE', 'END-SEARCH',
    'END-START', 'END-STRING', 'END-SUBTRACT', 'END-UNSTRING', 'END-WRITE',
    'EVALUATE', 'EXIT', 'GO', 'GOBACK', 'IF', 'INITIALIZE', 'INSPECT',
    'MERGE', 'MOVE', 'MULTIPLY', 'OPEN', 'PERFORM', 'READ', 'RELEASE',
    'RETURN', 'REWRITE', 'SEARCH', 'SET', 'SORT', 'START', 'STOP',
    'STRING', 'SUBTRACT', 'UNSTRING', 'WRITE',
}


def is_comment_line(line):
    """Check if line is a COBOL comment (col 7 = '*')."""
    return len(line) >= 7 and line[6] == '*'


def is_commented_out_code(line):
    """Determine if a comment line contains commented-out COBOL code.

    Key insight: actual code has Area B indentation (4+ spaces after the '*'),
    while descriptive comments start immediately after '* '.
    """
    if not is_comment_line(line):
        return False

    content = line[7:] if len(line) > 7 else ''

    # Count leading spaces in the content after '*'
    stripped = content.lstrip(' ')
    leading_spaces = len(content) - len(stripped)

    # If empty or all spaces, it's not code
    if not stripped:
        return False

    # Commented-out code has 4+ spaces of indentation after the '*'
    # (mimicking Area B positioning)
    if leading_spaces < 4:
        return False

    # Bordered comments end with '*' — not code
    if stripped.rstrip().endswith('*'):
        return False

    # Check if the first word is a COBOL verb
    first_word = stripped.split()[0].rstrip('.') if stripped.split() else ''
    if first_word.upper() in COBOL_VERBS:
        return True

    # Check for continuation lines of code: heavily indented data references
    # e.g., "                    HL-DS-BASE-PMT-RATE * 1.025 * HL-DS-GAF."
    # These have 10+ leading spaces and contain hyphenated identifiers
    if leading_spaces >= 10 and re.search(r'[A-Z][A-Z0-9]*-[A-Z0-9]', stripped):
        # But not if it ends with '*' (that's a comment border)
        if not stripped.rstrip().endswith('*'):
            return True

    return False


def strip_comments(input_path, output_path):
    with open(input_path, 'r') as f:
        lines = f.readlines()

    result = []
    for line in lines:
        raw = line.rstrip('\n\r')
        if is_comment_line(raw):
            if is_commented_out_code(raw):
                result.append(raw)
            # else: skip (it's a regular comment)
        else:
            result.append(raw)

    # Clean up excessive blank lines (more than 2 consecutive)
    cleaned = []
    blank_count = 0
    for line in result:
        if line.strip() == '':
            blank_count += 1
            if blank_count <= 2:
                cleaned.append(line)
        else:
            blank_count = 0
            cleaned.append(line)

    # Remove trailing blank lines
    while cleaned and cleaned[-1].strip() == '':
        cleaned.pop()

    with open(output_path, 'w') as f:
        for line in cleaned:
            f.write(line + '\n')

    orig_count = len(lines)
    new_count = len(cleaned)
    comment_lines = sum(1 for l in lines if is_comment_line(l.rstrip('\n\r')))
    kept_code = sum(1 for l in lines if is_commented_out_code(l.rstrip('\n\r')))

    print(f"{input_path}:")
    print(f"  Original: {orig_count} lines")
    print(f"  Comment lines: {comment_lines}")
    print(f"  Commented-out code preserved: {kept_code}")
    print(f"  Comments removed: {comment_lines - kept_code}")
    print(f"  Result: {new_count} lines (removed {orig_count - new_count})")
    print()


if __name__ == '__main__':
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} input.cbl output.cbl")
        sys.exit(1)
    strip_comments(sys.argv[1], sys.argv[2])
