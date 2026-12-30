#!/usr/bin/env -S nu -n --no-std-lib

let editor = {
	# [[sort on]]
	# auto-reload: { enable: true, poll: { interval: 1000 } }
	atomic-save: true
	auto-completion: true
	auto-format: true
	auto-info: true
	auto-save: { focus-lost: true }
	breadcrumb: { enable: true, path: 'full' } # full / file / none
	buffer-picker: { start-position: previous }
	bufferline: always
	color-modes: true
	completion-replace: true
	completion-timeout: 5
	completion-trigger-len: 2
	continue-comments: false
	cursor-shape: { insert: bar }
	default-line-ending: lf
	default-yank-register: '+'
	enable-diagnostics: true
	file-picker: { hidden: false }
	gutters: { layout: [], line-numbers: { min-width: 2 } }
	insert-final-newline: true
	jump-label-alphabet: jfkdlsaeiwoxcmghruvnzbqpty
	line-number: relative
	picker: { scrolloff: 99 }
	popup-border: 'none'
	preview-completion-insert: false
	scrolloff: 99
	search: { max-matches: none, wrap-around: true }
	shell: [fish -c]
	text-width: 110
	trim-final-newlines: true
	trim-trailing-whitespace: true
	whichkey: false
	workspace-trust: { level: 'insecure' }
	# [[sort off]]
	lsp: {
		auto-signature-help: false
		display-inlay-hints: false
		display-messages: true
		display-signature-help-docs: true
		goto-reference-include-declaration: false
		snippets: true
	}
	soft-wrap: {
		enable: true
		max-wrap: 0
		wrap-indicator: ''
		max-indent-retain: 0
	}
	whitespace: {
		render: 'none'
		characters: {
			newline: '¬'
			space: ' '
			nbsp: ' '
			nnbsp: ' '
			tab: ' '
			tabpad: ' '
		}
	}
	auto-pairs: {
		'<': '>'
		'(': ')'
		'{': '}'
		'[': ']'
		'"': '"'
		"'": "'"
		'`': '`'
		'«': '»'
		'‘': '’'
		'“': '”'
	}
	end-of-line-diagnostics: disable # `disable` to bring back the old top-right diagnostics, otherwise hint / …
	inline-diagnostics: {
		cursor-line: disable
		other-lines: disable
		max-wrap: 0
	}
	word-completion: {
		enable: true
		trigger-length: 4
	}
	smart-tab: {
		enable: false
		supersede-menu: true
	}
	statusline: {
		left: [
			primary-selection-length
			selections
			current-working-directory
		]
		center: [
			message
		]
		right: [
			spinner
			register
			diagnostics
			search-position
			read-only-indicator
			file-type
			position
			total-line-numbers
			spacer
			position-percentage
			file-encoding
		]
	}
	shellmap: {
		'€': [nu --no-std-lib --stdin --config /home/axlefublr/fes/dot/nu/lvoc/crooked.nu -c]
		'+': [sh -c]
		'¢': [calc -t]
		'√': [julia -E]
		'@': [jq]
	}
	harp: {
		command: filetype
		search: buffer
		register: buffer
		mark: directory
		file: directory
		hotkeys: {
			global: l
			directory: k
			filetype: ';'
			buffer: j
			switch: "'"
			delete: '<del>'
			delete-all: '<S-del>'
			alt: /
		}
	}
	snippets: (
		open ~/fes/dot/helix/snippets.toml
		| merge deep { fish: (collect_fish_abbreviations) }
	)
}

let all_mappings = {
	C-s: signature_help
	C-i: [commit_undo_checkpoint open_above]
	C-o: [commit_undo_checkpoint open_below]
	A-left: goto_prev_tabstop
	A-right: goto_next_tabstop
	# -------------------------keyful--------------------------
	A-tab: ':open %sh(wl-paste -n)'
	C-tab: add_newline_above
	F12: add_newline_below
	down: move_line_down
	up: move_line_up
	C-up: copy_selection_on_prev_line
	C-down: copy_selection_on_next_line
	C-left: goto_previous_buffer
	C-right: goto_next_buffer
	S-up: move_lines_up
	S-down: move_lines_down
	S-left: unindent
	S-right: indent
	C-home: goto_file_start
	C-end: [extend_to_file_end collapse_selection]
	A-pageup: ('@<C-i>[[sort' + ' on]]<esc>@')
	A-pagedown: ('@<C-o>[[sort' + ' off]]<esc>@')
	# -------------------------saving--------------------------
	A-space: ':write-quit-all --unmodified'
	S-A-space: ':quit!'
	C-t: ':reload'
	# ------------------------function-------------------------
	F1: command_palette
	# F1: [
	# 	':noop %sh{git show "HEAD:%(relative_path)" >"/tmp/mine/HEAD!%(buffer_name)"}'
	# 	':open "/tmp/mine/HEAD!%(buffer_name):%(cursor_line):%(cursor_column)"'
	# ]
	F2: [
		":noop %sh(echo %(full_path) >/tmp/mine/blammo)"
		':noop %sh{footclient -ND %(working_directory) >/dev/null 2>/dev/null ; niri msg action consume-or-expel-window-left}'
	]
	F3: ':noop %sh(wind « bacon)'
	F4: [
		':noop %sh{rm -f /tmp/mine/finder-choice}',
		':noop %sh{foottitled.sh helix-popup -D %(working_directory) fish -c "FROM_POPUP=true finder"}',
		':open %sh{cat /tmp/mine/finder-choice}'
	]
	F5: [
		':noop %sh(wind helix %(full_path):%(cursor_line):%(cursor_column))'
		':bc!'
	]
	'S-F4': [
		':noop %sh{rm -f /tmp/mine/finder-choice}',
		':noop %sh{foottitled.sh helix-popup -D %(buffer_parent) fish -c "FROM_POPUP=true finder"}',
		':open %sh{cat /tmp/mine/finder-choice}'
	]
	'S-F6': [
		':noop %sh{rm -f /tmp/mine/yazi-chooser-file}'
		':noop %sh(foottitled.sh helix-popup yazi %{full_path} --chooser-file=/tmp/mine/yazi-chooser-file)'
		':open %sh{cat /tmp/mine/yazi-chooser-file}'
	]
	F6: [
		':noop %sh{rm -f /tmp/mine/yazi-chooser-file}'
		':noop %sh(foottitled.sh helix-popup yazi --chooser-file=/tmp/mine/yazi-chooser-file)'
		':open %sh{cat /tmp/mine/yazi-chooser-file}'
	]
	F7: ':noop %sh{wind lazygit -b %f:%l}'
}

let normal_mappings = {
	# [[sort on]]
	"'": [save_selection select_textobject_inner]
	"C-'": [select_mode ensure_selections_forward shrink_selection flip_selections normal_mode]
	# C-c: change_selection_noyank
	# C-d: delete_selection_noyank
	'"': [select_mode collapse_selection match_brackets normal_mode]
	',': trim_selections
	'.': extend_to_line_bounds
	'/': search
	'0': ':buffer-nth -r 1'
	'1': ':buffer-nth 1'
	'2': ':buffer-nth 2'
	'3': ':buffer-nth 3'
	'4': ':buffer-nth 4'
	'5': ':buffer-nth 5'
	'6': ':buffer-nth 6'
	'7': ':buffer-nth 7'
	'8': ':buffer-nth 8'
	'9': ':buffer-nth 9'
	':': split_selection_on_newline
	';': [save_selection select_textobject_around]
	'?': rsearch
	'A-/': [select_mode search normal_mode]
	'A-?': [select_mode rsearch normal_mode]
	'C-,': flip_selections
	'C-.': selection_syntax_symbol_picker
	'C-;': [select_mode ensure_selections_forward flip_selections shrink_selection normal_mode]
	'┏': goto_hover
	A-B: [add_newline_above move_line_up paste_before_all]
	A-O: paste_before_all
	A-b: [add_newline_below move_line_down paste_before_all]
	A-h: $'@<lt>(char -u 25a0)mc'
	A-i: continue_last_insert
	A-l: $'@<gt>(char -u 25a0)mc'
	A-o: paste_after_all
	B: [add_newline_above move_line_up paste_before]
	C-/: select_first_and_last_chars
	C-6: ensure_selections_forward
	C-h: [select_prev_sibling ensure_selections_forward flip_selections]
	C-j: shrink_selection
	C-k: [expand_selection ensure_selections_forward flip_selections]
	C-l: [select_next_sibling ensure_selections_forward flip_selections]
	C-m: [collapse_selection expand_selection]
	C-n: extend_search_next
	C-q: ':cd ..'
	C-r: select_register
	C-space: '@i<space><esc>'
	C-u: [save_selection select_all_siblings]
	C-w: flip_selections
	C-x: join_selections
	C: '@c<ret><esc>'
	D: mark_apply
	I: insert_at_line_start
	M: merge_selections
	N: [ensure_selections_forward flip_selections search_prev]
	O: paste_before
	P: null
	Q: split_selection
	R: copy_yank_to_register
	S-A-F1: [extend_prev_sibling ensure_selections_forward flip_selections]
	S-A-F2: [extend_next_sibling ensure_selections_forward flip_selections]
	S-A-F3: extend_search_prev
	S-A-F4: merge_line_selections
	S-A-down: decrement
	S-A-up: increment
	S: mark_replace
	T: redo
	U: insert_at_line_end
	W: mark_add
	X: join_selections_space
	Y: null
	Z: replace
	b: [add_newline_below move_line_down paste_before]
	c: change_selection_noyank
	d: delete_selection_noyank
	h: move_char_left
	i: insert_mode
	j: move_visual_line_down
	k: move_visual_line_up
	l: move_char_right
	m: [collapse_selection normal_mode]
	n: [ensure_selections_forward search_next]
	o: paste_after
	p: null
	q: select_regex
	r: copy_register_to_yank
	s: yank
	t: undo
	u: append_mode_same_line
	v: harp_mark
	w: flip_selections
	x: replace_with_yanked
	y: null
	z: [collapse_selection replace]
	# [[sort off]]
	# ---------------------------x↓----------------------------
	'÷': '@<space>w<ret>'
	'*': search_selection_detect_word_boundaries
	'#': remove_primary_selection
	'√': ':pipe math "$(cat)"'
	'$': rotate_selections_backward
	'+': rotate_selections_down
	'-': rotate_selections_up
	'=': rotate_selections_forward
	'≔': complete_selection_above_prev
	'≕': complete_selection_above_next
	'×': select_references_to_symbol_under_cursor
	'%': [save_selection select_all]
	'!': ':pipe €str trim'
	'…': ':char'
	'\': shell_pipe
	# ---------------------------c↓----------------------------
	'₽': null
	'^': '@aj<A-O>*<ins>'
	'@': toggle_comments
	'™': null
	'€': ":pipe €$in | if ($in | str substring 0..0) == '-' { str trim -c '-' } else { fill -w 57 -a center -c '-' }"
	'`': [collapse_selection switch_case]
	'_': switch_to_lowercase
	'—': select_character
	'¢': goto_last_accessed_file
	'~': '@%q<ret>'
	'&': '@q<ret>'
	'°': align_selections
	'|': shell_pipe_to
	# ---------------------------xc↓---------------------------
	'⊻': ':tree-sitter-subtree'
	'⊼': ':tree-sitter-highlight-name'
	'↔': remove_column_selections
	'⇌': keep_column_selections
	'↕': remove_line_selections
	'⥯': keep_line_selections
	'≺': rotate_selections_first
	'≻': rotate_selections_last
	'␈': null
	'␡': null
	'⤒': ':sort'
	'⤓': ':uniq'
	'‽': ':random'
	# ---------------------------cv↓---------------------------
	'⇇': remove_selections
	'⇉': keep_selections
	'⇊': 'switch_case'
	'⇈': 'switch_to_uppercase'
	# ---------------------------v↓----------------------------
	'∞': shell_append_output
	'✨': shell_insert_output
	'¬': 'shell_run_command_buffer'
	'←': null
	'↓': rotate_selection_contents_forward
	'↑': rotate_selection_contents_backward
	'→': reverse_selection_contents
	'█': complete_selection_below_prev
	'■': complete_selection_below_next
	'💡': null
	'❌': null
	'✅': null
	'❗': null
	'❓': shell_pipe_buffer
	# ---------------------------xv↓---------------------------
	'≠': null
	'≤': null
	'≥': null
	'≈': null
	'±': null
	'¡': null
	'¿': null
	# ---------------------------i↓----------------------------
	# [[sort on]]
	'(': jump_backward
	')': jump_forward
	'[': ':open %sh{baconator.rs prev %(full_path) %(cursor_line) %(cursor_column)}'
	']': ':open %sh{baconator.rs next %(full_path) %(cursor_line) %(cursor_column)}'
	'{': goto_prev_change
	'}': goto_next_change
	'«': goto_prev_diag
	'²': [':set-register / ^(=======|>>>>>>>|<<<<<<<)' ensure_selections_forward search_next]
	'³': [':set-register / ^(=======|>>>>>>>|<<<<<<<)' ensure_selections_forward flip_selections search_prev]
	'»': goto_next_diag
	'‘': [':echo selected!' save_selection]
	'’': repeat_last_motion
	'⁵': goto_last_change
	'⁶': goto_first_change
	'⁷': goto_last_diag
	'⁸': ':open %sh{baconator.rs last %(full_path) %(cursor_line) %(cursor_column)}'
	'⁹': ':open %sh{baconator.rs first  %(full_path) %(cursor_line) %(cursor_column)}'
	'⁻': goto_first_diag
	'󰟢': shrink_to_line_bounds
	# [[sort off]]
	'”': {
		# [[sort on]]
		'(': goto_next_class
		')': goto_next_entry
		']': goto_next_xml_element
		'}': goto_next_test
		'’': goto_next_comment
		'“': goto_next_parameter
		'”': goto_next_function
		# [[sort off]]
	}
	'“': {
		# [[sort on]]
		'(': goto_prev_class
		')': goto_prev_entry
		']': goto_prev_xml_element
		'}': goto_prev_test
		'’': goto_prev_comment
		'“': goto_prev_parameter
		'”': goto_prev_function
		# [[sort off]]
	}
	# ----------------------word motions-----------------------
	e: [move_prev_word_start trim_selections]
	f: [move_next_word_end trim_selections]
	C-e: [extend_prev_word_start]
	C-f: [extend_next_word_end]
	E: [move_prev_long_word_start trim_selections]
	F: [move_next_long_word_end trim_selections]
	S-A-F7: [extend_next_long_word_end]
	S-A-F8: [extend_prev_long_word_start]
	# -------------------------lining--------------------------
	C-A-x: [ensure_selections_forward extend_to_file_end]
	C-A-z: [ensure_selections_forward flip_selections extend_to_file_start]
	end: [ensure_selections_forward extend_to_line_end]
	home: [ensure_selections_forward flip_selections extend_to_first_nonwhitespace]
	S-end: [extend_to_line_end]
	S-home: [extend_to_first_nonwhitespace]
	A-end: [extend_to_line_end_newline]
	A-home: [extend_to_line_start]
	S-A-F9 : [extend_to_line_bounds ensure_selections_forward flip_selections select_line_below]
	S-A-F10: [extend_to_line_bounds ensure_selections_forward select_line_above]
	J  : [extend_to_line_bounds extend_line_below]
	K  : [extend_to_line_bounds extend_line_above]
	# --------------------------leap---------------------------
	'<': extend_prev_char
	'>': extend_next_char
	'A-,': extend_till_prev_char
	'A-.': extend_till_char
	# -------------------------keyful--------------------------
	# [[sort on]]
	A-ret: 'goto_file'
	F11: shell_run_command
	S-tab: "@<space>'<up><ret>"
	backspace: [save_selection select_all yank_to_clipboard jump_backward]
	esc: [save_selection keep_primary_selection normal_mode]
	ret: command_mode
	tab: "@<space>'<down><ret>"
	# [[sort off]]
	del: flip_selections
	# -------------------------saving--------------------------
	ins: ':write-buffer-close'
	S-ins: ':buffer-close!'
	A-w: ':write-buffer-close --focus-direction'
	C-A-w: ':buffer-close! --focus-direction'
	S-A-F11: ':buffer-close! --focus-direction'
	C-ins: ':write-buffer-close --focus-direction'
	# -------------------------paging--------------------------
	pagedown: page_cursor_half_down
	pageup: page_cursor_half_up
	S-pagedown: [select_mode page_cursor_half_down normal_mode]
	S-pageup: [select_mode page_cursor_half_up normal_mode]
	C-pagedown: goto_next_paragraph
	C-pageup: goto_prev_paragraph
	C-A-pagedown: [select_mode goto_next_paragraph normal_mode]
	C-A-pageup: [select_mode goto_prev_paragraph normal_mode]
	# : [collapse_selection select_mode goto_next_paragraph normal_mode trim_selections]
	# ----------------------characterwise----------------------
	left  : extend_char_left
	right : extend_char_right
	A-down: extend_visual_line_down
	A-up  : extend_visual_line_up
	# ---------------------------lsp---------------------------
	'┗': goto_declaration
	'┃': code_action
	'┻': goto_type_definition
	'━': goto_definition
	'┳': goto_reference
	'┫': goto_implementation
	'┓': rename_symbol
	'┣': hover
	'┛': "@'{*<space>l<ret>" # ⇇ ' select inside, { word tobj, * search for sel, ␣l worksp symb pick
	# '┛': ':open %sh{resolve_fish_function %(selection)}'
	a: {
		# [[sort on]]
		"'": ":toggle whitespace.render 'all' 'none'"
		';': ':toggle soft-wrap.enable'
		A: ':sh chmod +x %(full_path)'
		C-c: ':echopy %(buffer_name)'
		C: ':echopy %(relative_path)'
		I: ':fmt'
		O: ':reload'
		V: ':echopy %sh(ghl -pb HEAD %(relative_path))'
		X: ':echopy %sh(ghl)'
		a: match_brackets
		c: ':echopy %(full_path)'
		d: surround_delete
		f: surround_replace
		g: ':lsp-stop'
		i: ':write-all --unmodified'
		j: ':new'
		k: ':toggle enable-diagnostics'
		l: ':toggle lsp.display-inlay-hints'
		o: ':reload-all'
		p: ':write!'
		r: ':lsp-restart'
		s: surround_add
		u: [yank ':new' paste_before_all]
		v: ':echopy %sh(ghl %(relative_path))'
		x: ':echopy %{working_directory}'
		# [[sort off]]
		t: {
			k: ':pipe €"<kbd>" + $in + "</kbd>"'
			b: ':pipe €"<b>" + $in + "</b>"'
			h: ':pipe €"<h>" + $in + "</h>"'
			d: ':pipe €"<div>" + $in + "</div>"'
			c: ':pipe €"<cd>" + $in + "</cd>"'
			o: ':pipe €"<o>" + $in + "</o>"'
			i: ':pipe €"<i>" + $in + "</i>"'
			t: surround_add_tag
		}
		e: {
			's': ":pipe strip-wrapper-type.rs b"
			'w': ":pipe strip-wrapper-type.rs B"
			'x': ":pipe strip-wrapper-type.rs s"
			',': ":pipe strip-wrapper-type.rs t"
			'd': ":pipe strip-wrapper-type.rs b→"
			'e': ":pipe strip-wrapper-type.rs B→"
			'c': ":pipe strip-wrapper-type.rs s→"
			'.': ":pipe strip-wrapper-type.rs t→"
			'|': ":pipe strip-wrapper-type.rs p"
			'/': ":pipe strip-wrapper-type.rs /"
			'j': ":pipe strip-wrapper-type.rs backtick"
			'"': ":pipe strip-wrapper-type.rs doublequote"
			"'": ":pipe strip-wrapper-type.rs singlequote"
			'f': ":pipe strip-wrapper-type.rs begin"
		}
		w: {
			's': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' b", ensure_selections_forward, flip_selections]
			'w': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' B", ensure_selections_forward, flip_selections]
			'x': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' s", ensure_selections_forward, flip_selections]
			',': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' t", ensure_selections_forward, flip_selections]
			'd': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' b→", ensure_selections_forward, flip_selections]
			'e': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' B→", ensure_selections_forward, flip_selections]
			'c': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' s→", ensure_selections_forward, flip_selections]
			'.': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' t→", ensure_selections_forward, flip_selections]
			'|': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' p", ensure_selections_forward, flip_selections]
			'o': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' ''", ensure_selections_forward, flip_selections]
			'j': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' triple-backtick", ensure_selections_forward, flip_selections]
			'"': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' triple-doublequote", ensure_selections_forward, flip_selections]
			"'": [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' triple-singlequote", ensure_selections_forward, flip_selections]
			'f': [":pipe wrap-in-block.rs '%(indentation)' '%(selection_line_start_indentation)' begin", ensure_selections_forward, flip_selections]
		}
	}
	space: {
		# [[sort on]]
		':': harp_register
		';': "@<space>:'" # ⇇ ␣→: ⇌ harp_register, ' ⇌ toggle get/set
		A-c: null
		C-k: syntax_symbol_picker
		D: diagnostics_picker
		F: file_picker_in_current_buffer_directory
		G: null
		K: symbol_picker
		L: workspace_symbol_picker
		W: ':open %{buffer_parent}'
		Y: null
		a: harp_command
		c: changed_file_picker
		d: (open ~/fes/dot/helix/magazine.nuon)
		e: buffer_picker
		f: file_picker_in_current_directory
		i: local_search
		j: harp_search
		k: syntax_or_lsp_symbol_picker
		l: syntax_workspace_symbol_picker
		o: local_search_section
		r: harp_relative_file
		s: harp_file
		space: [':echo %sh{~/fes/dot/helix/generator.nu 2>&1}', ':config-reload']
		w: global_search
		# [[sort off]]
		g: ':open %sh(€"plans.gee" | if ($in | path exists) {} else { "%{working_directory}" | path basename | "~/fes/talia/" + $in + "/plans.gee" })'
		h: ':open %sh(€"thoughts.gee" | if ($in | path exists) {} else { "%{working_directory}" | path basename | "~/fes/talia/" + $in + "/thoughts.gee" })'
		b: ':open %sh(€"system.gee" | if ($in | path exists) {} else { "%{working_directory}" | path basename | "~/fes/talia/" + $in + "/system.gee" })'
		m: {
			# [[sort on]]
			c: ':lang css'
			f: ':lang fish'
			h: ':lang html'
			j: ':lang json'
			m: ':lang markdown'
			n: ':lang nu'
			r: ':lang rust'
			s: ':lang bash'
			# [[sort off]]
		}
	}
	g: {
		# [[sort on]]
		'"': [':sh rm %(full_path)' ':buffer-close!']
		D: null
		N: ':echopy %reg(+):%(cursor_column)'
		Q: ':cd %(buffer_parent)'
		c: null
		d: ':open %sh(create-new-script.fish ~/fes/dot/lai/fool)'
		g: ':reset-diff-change'
		i: ':sh sl.fish %(full_path)'
		m: null
		n: ':echopy %reg(+):%(cursor_line)'
		o: null
		q: ':cd %sh(git -C %(buffer_parent) rev-parse --show-toplevel)'
		s: ':open %sh(create-new-script.fish ~/fes/dot/lai)'
		u: ':echopy %sh{append_github_line_numbers %(cursor_line)}'
		y: null
		# [[sort off]]
	}
}

let insert_mappings = {
	# [[sort on]]
	# F11: '@<C-y> \<ret>' # ⇇ ^h (ins) ⇌ commit_undo_checkpoint
	'C-/': undo
	'C-;': harp_register
	A-down: steal_char_below
	A-h: $'@<esc><lt>(char -u 25a0)mc'
	A-l: $'@<esc><gt>(char -u 25a0)mc'
	A-up: steal_char_above
	C-e: [normal_mode move_char_left move_prev_word_start]
	C-h: complete_line_below
	C-j: expand_user_snippet
	C-l: complete_line_above
	C-u: kill_to_line_start
	C-v: ':squish-output wl-paste -n'
	C-y: commit_undo_checkpoint
	C-ц: [normal_mode move_prev_word_start change_selection_noyank]
	F11: shell_squish_output
	down: completion
	end: [commit_undo_checkpoint insert_at_line_end]
	esc: [':write --no-format --no-code-actions' normal_mode]
	home: [commit_undo_checkpoint insert_at_line_start]
	left: [commit_undo_checkpoint move_char_left]
	pagedown: null
	pageup: null
	right: [commit_undo_checkpoint move_char_right]
	up: completion
	# [[sort off]]
}

let russian_mapping = (open ~/fes/dot/helix/russian.nuon)
def rusify_key [] {
	let IN = $in
	$IN | if ($in | str length | $in == 1) {
		$russian_mapping | get -o $IN | default $IN
	} else {
		try {
			parse '{prefix}-{chr}' | into record | let obj
			$'($obj.prefix)-($russian_mapping | get $obj.chr)'
		} catch { $IN }
	}
}

def transform_value [] {
	default 'no_op'
	| if ($in | describe | $in starts-with record) {
		items { |key, value|
			{ key: $key, value: ($value | transform_value) }
		} | transpose -dr
	} else {}
}

def rusify [] {
	items { |key, value|
		let new_key = $key | rusify_key
		let value = $value | transform_value
		let new_value = $value | if ($in | describe | $in starts-with record) { rusify } else {}
		[
			{ key: $key, value: $value }
			{ key: $new_key, value: $new_value }
		]
	}
	| flatten
	| transpose -dr
}

def collect_fish_abbreviations [] {
	open ~/fes/dot/fish/abbr.txt
	| lines
	| str trim
	| where $it starts-with 💯 or $it starts-with 💡
	| str trim -c 💯 --left
	| str trim -c 💡 --left
	| str trim
	| split column ' → ' key body
	| each { |it|
		{ ($it.key | str trim): $it.body }
	}
	| into record
}

def generate_color_variations [] {
	items { |key, value|
		{ s: hex, c: rgb, d: hsl }
		| items { |suffix, type|
			{ $'($key)($suffix)': $"%sh{€open ~/fes/dot/colors.nuon | get '($value)' | get ($type)}" }
		}
	}
	| flatten
	| into record
}

let mappings = {
	normal: ($all_mappings | merge deep $normal_mappings | rusify)
	insert: ($all_mappings | merge deep $insert_mappings | rusify)
}

let entire_config = {
    theme: gruvbox_material
    editor: $editor
    keys: $mappings
}

$entire_config | to toml | save -f ~/fes/dot/helix/config.toml

let entire_config = $entire_config | merge deep {
	editor: {
		breadcrumb: { enable: false }
	}
}
$entire_config | to toml | save -f ~/fes/dot/helix/starve.toml

$entire_config | merge deep {
	keys: {
		normal: { A-space: ':quit-all!' }
		insert: { A-space: ':quit-all!' }
	}
} | to toml | save -f ~/fes/dot/helix/man.toml

$entire_config | merge deep {
	editor: {
		bufferline: 'never'
	}
} | to toml | save -f ~/fes/dot/helix/sleek.toml

$entire_config | merge deep {
	editor: {
		bufferline: 'never'
		soft-wrap: { enable: false }
	}
} | to toml | save -f ~/fes/dot/helix/pager.toml
