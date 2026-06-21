# shellcheck shell=bash
# parley — spoken-punctuation engine.
#
# parley_punctuate is a pure filter: reads transcript text on stdin, writes the
# cleaned-up text on stdout. No file I/O, no globals — so it is trivially
# testable (see test/punctuation.test.sh) and safe to source anywhere.
#
# Rules, in order:
#   1. Trim leading/trailing whitespace on every line.
#   2. Replace spoken punctuation words with their symbols (longest phrases
#      first, so "exclamation point" wins before a bare "point" rule could).
#   3. Pull punctuation back against the word before it ("wake !" -> "wake!"),
#      and hug parens against their content ("( foo )" -> "(foo)").

parley_punctuate() {
    sed \
        -e 's/^[[:space:]]*//; s/[[:space:]]*$//' \
        -e 's/\bopen paren\b/(/gi' \
        -e 's/\bclose paren\b/)/gi' \
        -e 's/\bopen parenthesis\b/(/gi' \
        -e 's/\bclose parenthesis\b/)/gi' \
        -e 's/\bopen quote\b/"/gi' \
        -e 's/\bend quote\b/"/gi' \
        -e 's/\bclose quote\b/"/gi' \
        -e 's/\bexclamation point\b/!/gi' \
        -e 's/\bexclamation mark\b/!/gi' \
        -e 's/\bquestion mark\b/?/gi' \
        -e 's/\bperiod\b/./gi' \
        -e 's/\bcomma\b/,/gi' \
        -e 's/\bellipsis\b/.../gi' \
        -e 's/\bdot dot dot\b/.../gi' \
        -e 's/\bquote\b/"/gi' \
    | sed \
        -e 's/ \([.,!?]\)/\1/g' \
        -e 's/( /(/g' \
        -e 's/ )/)/g'
}
