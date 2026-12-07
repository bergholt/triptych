module main

import math
import os

// ============================================================
// I. GLOSSEMATIC INVENTORY AND STRATA
// ============================================================

const nouns = ['apertures', 'auguries', 'apparitions']
const verbs = ['align', 'thicken', 'emerge']
const adverbs = ['rhythmically', 'vertically', 'recursively', 'now']
const orders = ['suffix', 'prefix']

const anchor_ordinal = 48
const drone_hz = 110

enum Category {
	noun
	verb
	adverb
	order
}

struct LexiconMeta {
	register  string
	reference string
	mode      string
}

const lexicon_meta = {
	'apertures':    LexiconMeta{'latinate', 'autonomous', 'event'}
	'auguries':     LexiconMeta{'latinate', 'autonomous', 'event'}
	'apparitions':  LexiconMeta{'latinate', 'autonomous', 'event'}
	'align':        LexiconMeta{'latinate', 'autonomous', 'action'}
	'emerge':       LexiconMeta{'latinate', 'autonomous', 'action'}
	'rhythmically': LexiconMeta{'latinate', 'autonomous', 'manner'}
	'vertically':   LexiconMeta{'latinate', 'autonomous', 'manner'}
	'recursively':  LexiconMeta{'latinate', 'autonomous', 'manner'}
	'thicken':      LexiconMeta{'germanic', 'autonomous', 'tactile_density'}
	'now':          LexiconMeta{'germanic', 'deictic', 'temporal_utterance'}
}

// ============================================================
// II. EXPRESSION-FORM: CARDINALITY AND STRIDE
// ============================================================

fn cardinality(cat Category) int {
	return match cat {
		.noun { nouns.len }
		.verb { verbs.len }
		.adverb { adverbs.len }
		.order { orders.len }
	}
}

fn system_cardinality() int {
	return nouns.len * verbs.len * adverbs.len * orders.len
}

fn stride(cat Category) int {
	return match cat {
		.adverb { 1 }
		.verb { adverbs.len }
		.noun { adverbs.len * verbs.len }
		.order { adverbs.len * verbs.len * nouns.len }
	}
}

// ============================================================
// III. SELECTION (BIDIRECTIONAL DECODE / ENCODE)
// ============================================================

struct Selection {
	ordinal int
	noun    string
	verb    string
	adverb  string
	order   string
}

fn decode_selection(ordinal int) !Selection {
	count := system_cardinality()
	if ordinal < 1 || ordinal > count {
		return error('ordinal out of range: ${ordinal}')
	}
	os_stride := stride(.order)
	ns_stride := stride(.noun)
	vs_stride := stride(.verb)

	k := ordinal - 1
	oi := k / os_stride
	r1 := k % os_stride
	ni := r1 / ns_stride
	r2 := r1 % ns_stride
	vi := r2 / vs_stride
	ai := r2 % vs_stride

	return Selection{
		ordinal: ordinal
		noun:    nouns[ni]
		verb:    verbs[vi]
		adverb:  adverbs[ai]
		order:   orders[oi]
	}
}

fn encode_selection(noun string, verb string, adverb string, order string) !int {
	oi := orders.index(order)
	ni := nouns.index(noun)
	vi := verbs.index(verb)
	ai := adverbs.index(adverb)
	if oi < 0 || ni < 0 || vi < 0 || ai < 0 {
		return error('invalid functive in selection')
	}
	return 1 + oi * stride(.order) + ni * stride(.noun) + vi * stride(.verb) + ai
}

// ============================================================
// IV. SYNTAGMATIC FUNCTION AND MANIFESTATION
// ============================================================

fn syntagmatic_function(sel Selection) string {
	if sel.order == 'prefix' {
		return '${sel.adverb}, ${sel.noun} ${sel.verb}'
	}
	return '${sel.noun} ${sel.verb} ${sel.adverb}'
}

fn poem(ordinal int) !string {
	sel := decode_selection(ordinal)!
	return syntagmatic_function(sel)
}

fn poem_ordinal(text string) !int {
	for n in 1 .. system_cardinality() + 1 {
		if poem(n)! == text {
			return n
		}
	}
	return error('poem not found: ${text}')
}

// ============================================================
// V. CONTENT-FORM: SAROS 126 (1179 J - 2459)
// ============================================================

struct SarosEntry {
	n     int
	year  int
	month int
	day   int
	kind  string
	gamma f64
}

const saros_table = [
	SarosEntry{1, 1179, 3, 10, 'partial', -1.5356},
	SarosEntry{2, 1197, 3, 20, 'partial', -1.4880},
	SarosEntry{3, 1215, 3, 31, 'partial', -1.4344},
	SarosEntry{4, 1233, 4, 11, 'partial', -1.3717},
	SarosEntry{5, 1251, 4, 22, 'partial', -1.3041},
	SarosEntry{6, 1269, 5, 2, 'partial', -1.2291},
	SarosEntry{7, 1287, 5, 14, 'partial', -1.1500},
	SarosEntry{8, 1305, 5, 24, 'partial', -1.0658},
	SarosEntry{9, 1323, 6, 4, 'annular', -0.9799},
	SarosEntry{10, 1341, 6, 14, 'annular', -0.8922},
	SarosEntry{11, 1359, 6, 26, 'annular', -0.8038},
	SarosEntry{12, 1377, 7, 6, 'annular', -0.7168},
	SarosEntry{13, 1395, 7, 17, 'annular', -0.6318},
	SarosEntry{14, 1413, 7, 27, 'annular', -0.5506},
	SarosEntry{15, 1431, 8, 8, 'annular', -0.4737},
	SarosEntry{16, 1449, 8, 18, 'annular', -0.4030},
	SarosEntry{17, 1467, 8, 29, 'annular', -0.3391},
	SarosEntry{18, 1485, 9, 9, 'annular', -0.2811},
	SarosEntry{19, 1503, 9, 20, 'annular', -0.2314},
	SarosEntry{20, 1521, 9, 30, 'annular', -0.1892},
	SarosEntry{21, 1539, 10, 12, 'annular', -0.1551},
	SarosEntry{22, 1557, 10, 22, 'annular', -0.1266},
	SarosEntry{23, 1575, 11, 2, 'annular', -0.1061},
	SarosEntry{24, 1593, 11, 22, 'annular', -0.0906},
	SarosEntry{25, 1611, 12, 4, 'annular', -0.0803},
	SarosEntry{26, 1629, 12, 14, 'annular', -0.0725},
	SarosEntry{27, 1647, 12, 26, 'annular', -0.0675},
	SarosEntry{28, 1666, 1, 5, 'annular', -0.0624},
	SarosEntry{29, 1684, 1, 16, 'annular', -0.0565},
	SarosEntry{30, 1702, 1, 28, 'annular', -0.0484},
	SarosEntry{31, 1720, 2, 8, 'annular', -0.0375},
	SarosEntry{32, 1738, 2, 18, 'annular', -0.0211},
	SarosEntry{33, 1756, 3, 1, 'annular', 0.0006},
	SarosEntry{34, 1774, 3, 12, 'annular', 0.0284},
	SarosEntry{35, 1792, 3, 22, 'annular', 0.0618},
	SarosEntry{36, 1810, 4, 4, 'annular', 0.1031},
	SarosEntry{37, 1828, 4, 14, 'hybrid', 0.1498},
	SarosEntry{38, 1846, 4, 25, 'hybrid', 0.2038},
	SarosEntry{39, 1864, 5, 6, 'hybrid', 0.2622},
	SarosEntry{40, 1882, 5, 17, 'total', 0.3269},
	SarosEntry{41, 1900, 5, 28, 'total', 0.3943},
	SarosEntry{42, 1918, 6, 8, 'total', 0.4658},
	SarosEntry{43, 1936, 6, 19, 'total', 0.5389},
	SarosEntry{44, 1954, 6, 30, 'total', 0.6135},
	SarosEntry{45, 1972, 7, 10, 'total', 0.6872},
	SarosEntry{46, 1990, 7, 22, 'total', 0.7597},
	SarosEntry{47, 2008, 8, 1, 'total', 0.8307},
	SarosEntry{48, 2026, 8, 12, 'total', 0.8977},
	SarosEntry{49, 2044, 8, 23, 'total', 0.9613},
	SarosEntry{50, 2062, 9, 3, 'partial', 1.0191},
	SarosEntry{51, 2080, 9, 13, 'partial', 1.0723},
	SarosEntry{52, 2098, 9, 25, 'partial', 1.1184},
	SarosEntry{53, 2116, 10, 6, 'partial', 1.1589},
	SarosEntry{54, 2134, 10, 17, 'partial', 1.1931},
	SarosEntry{55, 2152, 10, 28, 'partial', 1.2213},
	SarosEntry{56, 2170, 11, 8, 'partial', 1.2426},
	SarosEntry{57, 2188, 11, 18, 'partial', 1.2591},
	SarosEntry{58, 2206, 12, 1, 'partial', 1.2711},
	SarosEntry{59, 2224, 12, 11, 'partial', 1.2791},
	SarosEntry{60, 2242, 12, 22, 'partial', 1.2836},
	SarosEntry{61, 2261, 1, 2, 'partial', 1.2873},
	SarosEntry{62, 2279, 1, 13, 'partial', 1.2899},
	SarosEntry{63, 2297, 1, 23, 'partial', 1.2940},
	SarosEntry{64, 2315, 2, 5, 'partial', 1.2991},
	SarosEntry{65, 2333, 2, 15, 'partial', 1.3087},
	SarosEntry{66, 2351, 2, 27, 'partial', 1.3209},
	SarosEntry{67, 2369, 3, 9, 'partial', 1.3392},
	SarosEntry{68, 2387, 3, 20, 'partial', 1.3624},
	SarosEntry{69, 2405, 3, 31, 'partial', 1.3928},
	SarosEntry{70, 2423, 4, 11, 'partial', 1.4282},
	SarosEntry{71, 2441, 4, 21, 'partial', 1.4706},
	SarosEntry{72, 2459, 5, 3, 'partial', 1.5188},
]

fn saros(n int) !SarosEntry {
	if n < 1 || n > saros_table.len {
		return error('saros ordinal out of range: ${n}')
	}
	return saros_table[n - 1]
}

// ============================================================
// VI. MUTATION: COMMUTATION AND PERMUTATION
// ============================================================

struct Mutation {
	kind  string // 'commutation noun', 'permutation order', etc.
	n1    int
	n2    int
	years int
}

fn displacement(n1 int, n2 int) int {
	e1 := saros(n1) or { panic(err) }
	e2 := saros(n2) or { panic(err) }
	return e2.year - e1.year
}

fn characteristic_interval(cat Category) (int, int) {
	s := stride(cat)
	return s, displacement(1, 1 + s)
}

fn commutations(cat Category, n1 int) []Mutation {
	sel := decode_selection(n1) or { return [] }
	mut res := []Mutation{}
	match cat {
		.noun {
			for alt in nouns {
				if alt != sel.noun {
					n2 := encode_selection(alt, sel.verb, sel.adverb, sel.order) or { continue }
					res << Mutation{'commutation noun', n1, n2, displacement(n1, n2)}
				}
			}
		}
		.verb {
			for alt in verbs {
				if alt != sel.verb {
					n2 := encode_selection(sel.noun, alt, sel.adverb, sel.order) or { continue }
					res << Mutation{'commutation verb', n1, n2, displacement(n1, n2)}
				}
			}
		}
		.adverb {
			for alt in adverbs {
				if alt != sel.adverb {
					n2 := encode_selection(sel.noun, sel.verb, alt, sel.order) or { continue }
					res << Mutation{'commutation adverb', n1, n2, displacement(n1, n2)}
				}
			}
		}
		.order {
			for alt in orders {
				if alt != sel.order {
					n2 := encode_selection(sel.noun, sel.verb, sel.adverb, alt) or { continue }
					res << Mutation{'permutation order', n1, n2, displacement(n1, n2)}
				}
			}
		}
	}
	return res
}

fn all_mutations_from(n1 int) []Mutation {
	mut res := []Mutation{}
	for cat in [Category.noun, .verb, .adverb, .order] {
		res << commutations(cat, n1)
	}
	return res
}

// ============================================================
// VII. MARKED CELLS: REGISTER, DEIXIS, BODY
// ============================================================

fn is_deictic(n int) bool {
	sel := decode_selection(n) or { return false }
	return sel.adverb == 'now'
}

fn is_tactile(n int) bool {
	sel := decode_selection(n) or { return false }
	return sel.verb == 'thicken'
}

fn is_bodily_break(n int) bool {
	sel := decode_selection(n) or { return false }
	return sel.verb == 'thicken' || sel.adverb == 'now'
}

fn is_germanic_alignment(n int) bool {
	sel := decode_selection(n) or { return false }
	return sel.verb == 'thicken' && sel.adverb == 'now'
}

// ============================================================
// VIII. EXPRESSION-SUBSTANCE: THE OVERTONE FIELD ABOVE A2
// ============================================================

struct PartialWeight {
	partial int
	weight  int
}

fn spectrum(word string) []PartialWeight {
	mut counts := map[int]int{}
	for ch in word.bytes() {
		if ch >= `a` && ch <= `z` {
			p := int(ch - 96) % 12
			counts[p]++
		}
	}
	mut keys := counts.keys()
	keys.sort()
	mut res := []PartialWeight{cap: keys.len}
	for k in keys {
		res << PartialWeight{k, counts[k]}
	}
	return res
}

fn partial_weight(word string, partial int) int {
	for pw in spectrum(word) {
		if pw.partial == partial {
			return pw.weight
		}
	}
	return 0
}

fn touches_fundamental(word string) bool {
	return partial_weight(word, 1) > 0
}

fn all_lexical_words() []string {
	mut words := []string{}
	words << nouns
	words << verbs
	words << adverbs
	return words
}

fn fundamental_free_words() []string {
	mut res := []string{}
	for w in all_lexical_words() {
		if !touches_fundamental(w) {
			res << w
		}
	}
	return res
}

fn grounding(n int) int {
	sel := decode_selection(n) or { return 0 }
	return partial_weight(sel.noun, 1) + partial_weight(sel.verb, 1) +
		partial_weight(sel.adverb, 1)
}

// ============================================================
// IX. FORMATTING AND PRINTERS
// ============================================================

const month_names = ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct',
	'Nov', 'Dec']

fn pad_left(s string, width int) string {
	if s.len >= width {
		return s
	}
	return ' '.repeat(width - s.len) + s
}

fn pad_right(s string, width int) string {
	if s.len >= width {
		return s
	}
	return s + ' '.repeat(width - s.len)
}

fn format_gamma(g f64) string {
	scaled := int(math.round(math.abs(g) * 10000.0))
	int_part := scaled / 10000
	frac := scaled % 10000
	sign := if g < 0.0 && scaled > 0 { '-' } else { '' }
	return '${sign}${int_part}.${frac:04d}'
}

fn before_reform(y int, m int, d int) bool {
	if y < 1582 {
		return true
	}
	if y == 1582 {
		return m < 10 || (m == 10 && d < 15)
	}
	return false
}

fn format_date(e SarosEntry) string {
	cal := if before_reform(e.year, e.month, e.day) { ' J' } else { '  ' }
	return '${pad_left(e.n.str(), 2)}. ${pad_left(e.day.str(), 2)} ${month_names[e.month]} ${e.year}${cal}  '
}

fn format_spectrum(spec []PartialWeight) string {
	mut parts := []string{cap: spec.len}
	for pw in spec {
		p_str := if pw.partial == 0 { 'silence' } else { pw.partial.str() }
		if pw.weight > 1 {
			parts << '${p_str}x${pw.weight}'
		} else {
			parts << p_str
		}
	}
	return parts.join(' ')
}

fn print_epigraph() {
	println('Nulle archive sans dehors.')
	println("-- Jacques Derrida, Mal d'archive, Galilee, 1995, page 26")
	println('--')
}

fn print_manifestations() {
	print_epigraph()
	for n in 1 .. system_cardinality() + 1 {
		text := poem(n) or { panic(err) }
		println('${n}. ${text}')
	}
}

fn print_saros_edition() {
	print_epigraph()
	for e in saros_table {
		text := poem(e.n) or { panic(err) }
		println('${format_date(e)}${pad_right(e.kind, 9)}${text}')
	}
}

fn print_glossematic_edition() {
	print_epigraph()
	println('expression-form / content-form')
	println('--')
	for e in saros_table {
		sel := decode_selection(e.n) or { panic(err) }
		text := syntagmatic_function(sel)
		println('${format_date(e)}[${sel.order}: ${sel.noun} / ${sel.verb} / ${sel.adverb}]  ${pad_right(e.kind, 9)}gamma ${format_gamma(e.gamma)}  ->  ${text}')
	}
}

fn print_mutation_edition() {
	print_epigraph()
	println('mutation: the chain held, one cell exchanged')
	println('--')
	for cat in [Category.noun, .verb, .adverb, .order] {
		s, years := characteristic_interval(cat)
		println('${pad_right(cat.str(), 8)}stride ${pad_left(s.str(), 2)}  interval ${pad_left(years.str(), 3)} years')
	}
	println('--')
	a_text := poem(anchor_ordinal) or { panic(err) }
	println('from ${anchor_ordinal}. ${a_text}')
	for m in all_mutations_from(anchor_ordinal) {
		e := saros(m.n2) or { panic(err) }
		text := poem(m.n2) or { panic(err) }
		sign := if m.years >= 0 { '+' } else { '' }
		println('  ${pad_right(m.kind, 19)}-> ${format_date(e)}${pad_right(e.kind, 9)}gamma ${format_gamma(e.gamma)}  ${sign}${m.years}y  ${text}')
	}
}

fn print_sounding_edition() {
	print_epigraph()
	println('drone A2 ${drone_hz} Hz; partial = alphabet position mod 12; noun, verb, adverb')
	println('--')
	for w in all_lexical_words() {
		spec := spectrum(w)
		suffix := if touches_fundamental(w) { '' } else { '   [no fundamental]' }
		println('${pad_right(w, 13)}${format_spectrum(spec)}${suffix}')
	}
	println('--')
	for n in 1 .. system_cardinality() + 1 {
		sel := decode_selection(n) or { panic(err) }
		g := grounding(n)
		println('${pad_left(n.str(), 2)}. ${pad_left(g.str(), 2)}  ${sel.noun} ${format_spectrum(spectrum(sel.noun))} | ${sel.verb} ${format_spectrum(spectrum(sel.verb))} | ${sel.adverb} ${format_spectrum(spectrum(sel.adverb))}')
	}
}

// ============================================================
// X. EDITION CHECKS
// ============================================================

fn check(cond bool, label string) {
	if !cond {
		panic('sun_check_failed(${label})')
	}
}

fn self_check() {
	// Cardinality & Eclipse coverage
	check(system_cardinality() == 72, 'cardinality')
	check(saros_table.len == 72, 'eclipse_coverage')

	// Inventory <-> LexiconMeta bijection
	words := all_lexical_words()
	check(words.len == lexicon_meta.len, 'inventory_meta_count')
	for w in words {
		check(w in lexicon_meta, 'inventory_meta_present')
	}

	// Unique poems & bidirectional selection round-trip
	mut seen := map[string]bool{}
	for n in 1 .. 73 {
		sel := decode_selection(n) or { panic('decode failed') }
		re_encoded := encode_selection(sel.noun, sel.verb, sel.adverb, sel.order) or {
			panic('encode failed')
		}
		check(re_encoded == n, 'selection_roundtrip')
		text := syntagmatic_function(sel)
		check(!(text in seen), 'unique_poems')
		seen[text] = true
	}
	check(seen.len == 72, 'unique_poems_count')

	// Marked counts
	mut deictic_c, mut tactile_c, mut bodily_c, mut germ_c := 0, 0, 0, 0
	for n in 1 .. 73 {
		if is_deictic(n) {
			deictic_c++
		}
		if is_tactile(n) {
			tactile_c++
		}
		if is_bodily_break(n) {
			bodily_c++
		}
		if is_germanic_alignment(n) {
			germ_c++
		}
	}
	check(deictic_c == 18 && tactile_c == 24 && bodily_c == 36 && germ_c == 6, 'marked_cells')

	// Anchor & Boundaries
	e48 := saros(anchor_ordinal) or { panic(err) }
	check(e48.year == 2026 && e48.month == 8 && e48.day == 12 && e48.kind == 'total', 'anchor_saros')
	check((poem(anchor_ordinal) or { '' }) == 'now, apertures emerge', 'anchor_text')
	check((poem_ordinal('now, apertures emerge') or { 0 }) == anchor_ordinal, 'anchor_reverse')
	check((poem(1) or { '' }) == 'apertures align rhythmically', 'boundary_1')
	check((poem(36) or { '' }) == 'apparitions emerge now', 'boundary_36')
	check((poem(37) or { '' }) == 'rhythmically, apertures align', 'boundary_37')
	check((poem(72) or { '' }) == 'now, apparitions emerge', 'boundary_72')

	// Characteristic intervals
	_, adv_y := characteristic_interval(.adverb)
	_, vrb_y := characteristic_interval(.verb)
	_, nou_y := characteristic_interval(.noun)
	_, ord_y := characteristic_interval(.order)
	check(adv_y == 18 && vrb_y == 72 && nou_y == 216 && ord_y == 649, 'characteristic_intervals')

	// Sounding checks
	mut free := fundamental_free_words()
	free.sort()
	mut germ := []string{}
	for w, meta in lexicon_meta {
		if meta.register == 'germanic' {
			germ << w
		}
	}
	germ.sort()
	check(free == germ, 'fundamental_free_equals_germanic')
	check(partial_weight('thicken', 8) == 2 && partial_weight('emerge', 5) == 3, 'partial_weights')
	check(partial_weight('recursively', 1) == 1 && spectrum('align').len == 5, 'sounding_details')

	// Least grounded lines are exactly germanic_alignment
	mut min_g := 999
	for n in 1 .. 73 {
		g := grounding(n)
		check(g > 0, 'no_zero_grounding')
		if g < min_g {
			min_g = g
		}
	}
	for n in 1 .. 73 {
		if grounding(n) == min_g {
			check(is_germanic_alignment(n), 'min_grounding_is_germanic_alignment')
		}
	}
}

// ============================================================
// XI. ENTRY POINT
// ============================================================

fn main() {
	self_check()
	edition := if os.args.len > 1 { os.args[1] } else { 'saros' }
	match edition {
		'saros' { print_saros_edition() }
		'manifestations' { print_manifestations() }
		'glossematic' { print_glossematic_edition() }
		'mutation' { print_mutation_edition() }
		'sounding' { print_sounding_edition() }
		else { eprintln('Unknown edition: ${edition}. Use: saros | manifestations | glossematic | mutation | sounding') }
	}
}
