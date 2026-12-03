/**
 * @license Copyright (c) 2003-2021, CKSource - Frederico Knabben. All rights reserved.
 * For licensing, see https://ckeditor.com/legal/ckeditor-oss-license
 */

CKEDITOR.editorConfig = function( config ) {
	config.toolbar = [
		{ name: 'basicstyles', items: [ 'Bold', 'Italic', 'Underline', 'Strike', 'Subscript', 'Superscript', 'CopyFormatting', 'RemoveFormat' ] },
		{ name: 'paragraph', items: [ 'NumberedList', 'BulletedList', 'Outdent', 'Indent', 'Blockquote', 'JustifyLeft', 'JustifyCenter', 'JustifyRight', 'JustifyBlock' ] },
		{ name: 'links', items: [ 'Link', 'Unlink', 'Anchor' ] },
		'/',
		{ name: 'styles', items: [ 'Styles', 'Format', 'Font', 'FontSize' ] },
		{ name: 'colors', items: [ 'TextColor', 'BGColor' ] },
		{ name: 'insert', items: [ 'Table', 'Smiley', 'SpecialChar' ] },
		{ name: 'editing', items: [ 'Find', 'Replace' ] },
		{ name: 'tools', items: [ 'Maximize', 'ShowBlocks' ] }
	];

	// Preserve table attributes and styles in existing documents.
	config.extraAllowedContent = 'table[align,border,cellpadding,cellspacing,height,summary,width]{*}(*);'
		+ 'caption colgroup col thead tbody tfoot tr td th[align,colspan,height,rowspan,scope,span,valign,width]{*}(*)';
};
