#!/usr/bin/env bats
# parley — punctuation engine spec.
#   Run:  ./test/bats/bin/bats test/      (uses the vendored bats)
#   or:   bats test/                      (if bats is on your PATH)

setup() {
    load 'test_helper/bats-support/load'
    load 'test_helper/bats-assert/load'
    source "${BATS_TEST_DIRNAME}/../lib/punctuation.sh"
}

punctuate() { printf '%s\n' "$1" | parley_punctuate; }

# --- The Kraken: the signature smoke test. ☠️ ---
# One gloriously fun-to-say line that exercises spoken "exclamation point" -> !,
# the dramatic "!!" doubling, and "ellipsis" -> ... all at once.
@test "wakes the Kraken" {
    run punctuate "Let no joyful voice be heard exclamation point Let no man look to the sky with hope exclamation point And let this day be cursed by we who ready to wake ellipsis the Kraken exclamation point exclamation point"
    assert_output 'Let no joyful voice be heard! Let no man look to the sky with hope! And let this day be cursed by we who ready to wake... the Kraken!!'
}

@test "exclamation point -> !" {
    run punctuate "stand fast exclamation point"
    assert_output "stand fast!"
}

@test "doubled bang -> !!" {
    run punctuate "fire exclamation point exclamation point"
    assert_output "fire!!"
}

@test "question mark -> ?" {
    run punctuate "where be the rum question mark"
    assert_output "where be the rum?"
}

@test "period -> ." {
    run punctuate "make it so period"
    assert_output "make it so."
}

@test "comma joins, no leading space" {
    run punctuate "aye comma captain"
    assert_output "aye, captain"
}

@test "ellipsis from 'dot dot dot'" {
    run punctuate "and then dot dot dot silence"
    assert_output "and then... silence"
}

@test "parens hug their content" {
    run punctuate "open paren below decks close paren"
    assert_output "(below decks)"
}

@test "trims surrounding whitespace" {
    run punctuate "   trim me   "
    assert_output "trim me"
}

@test "plain prose passes through untouched" {
    run punctuate "no punctuation words here"
    assert_output "no punctuation words here"
}
