# Lower-half HSI presentation used by the Block E primary flight display.

var LayerPFDHSI = {
	name: DISPLAY_LAYERS.pfdHsi,
	compassLabelIds: [
		"compass-label-n", "compass-label-03", "compass-label-06",
		"compass-label-e", "compass-label-12", "compass-label-15",
		"compass-label-s", "compass-label-21", "compass-label-24",
		"compass-label-w", "compass-label-30", "compass-label-33",
	],
	svg: {
		file: "Nasal/displays/pages/BlockE/layers/PFD_HSI.svg",
		keys: [
			"hsi-hdg", "hsi-crs", "target-hdg", "target-crs","hsi_rose","hdgSel",
		],
		clipFrame: canvas.Element.PARENT,
	},

	new: func {
		return {parents: [LayerPFDHSI]};
	},

	setup: func {
		printDebug(me.name, " on ", me.device.name, " is being setup");
		foreach (var labelId; me.compassLabelIds) {
			var label = me.group.getElementById(labelId);
			if (label != nil) label.setAlignment("center-top");
		}
		me["target-hdg"].enableUpdate();
		me["target-crs"].enableUpdate();
	},

	update: func (noti = nil) {
		me["hsi_rose"].setRotation(-noti.getproper("headingTrue")*D2R);
		me["hdgSel"].setRotation(noti.getProper("apHdgBug")*D2R);
		},
};
