<?php

return (new PhpCsFixer\Config())
	->setIndent("\t")
	->setUsingCache(false)
	->setUnsupportedPhpVersionAllowed(true)
	->setRules([
		'@PSR12' => true,
		'array_syntax' => ['syntax' => 'short'],
		'list_syntax' => ['syntax' => 'short'],
		'ternary_to_null_coalescing' => true,
		'braces_position' => [
			'functions_opening_brace' => 'same_line',
			'classes_opening_brace' => 'same_line',
			'anonymous_functions_opening_brace' => 'same_line',
		],
	]);
