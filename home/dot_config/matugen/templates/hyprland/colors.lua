hl.config({
	general = {
		col = {
			active_border = "rgba({{colors.primary.default.hex_stripped}}AA)",
			inactive_border = "rgba({{colors.outline_variant.default.hex_stripped}}AA)",
		},
	},
	misc = {
		background_color = "rgba({{colors.surface.dark.hex_stripped}}FF)",
	},
})

hl.window_rule({
	match = { pin = true },
	border_color = {
		colors = {
			"rgba({{colors.primary.default.hex_stripped}}AA)",
			"rgba({{colors.primary.default.hex_stripped}}77)",
		},
	},
})
