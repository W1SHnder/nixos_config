/* 
  distancethreshold: Minimum cutoff for a gestures to take effect 
  degreesleniency: Offset degrees within which gesture is recognized (max=45)
  timeoutms: Maximum duration for a gesture to take place in miliseconds
  orientation: Number of 90 degree turns to shift gestures by
  verbose: 1=enabled, 0=disabled; helpful for debugging
  device: Path to the /dev/ filesystem device events should be read from
  gestures: Array of gestures; binds num of fingers / gesturetypes to commands
            Supported gestures: SwipeLR, SwipeRL, SwipeDU, SwipeUD,
                                SwipeDLUR, SwipeURDL, SwipeDRUL, SwipeULDR
*/

unsigned int distancethreshold = 125;
unsigned int distancethreshold_pressed = 60;
unsigned int degreesleniency = 15;
unsigned int timeoutms = 800;
unsigned int orientation = 0;
unsigned int verbose = 0;
double edgesizeleft = 50.0;
double edgesizetop = 50.0;
double edgesizeright = 50.0;
double edgesizebottom = 50.0;
double edgessizecaling =  1.0;

char *device = "/dev/input/by-id/usb-Wacom_Co._Ltd._MultiTouch_Sensor-event-if00";

Gesture gestures[] = {
	/* nfingers  gesturetype  command */
	{ 2,         SwipeDU,     EdgeBottom, DistanceAny, ActModeReleased, "pidof wvkbd-mobintl || wvkbd-mobintl -L 192 &" },
	{ 2,         SwipeUD,     EdgeBottom, DistanceAny, ActModeReleased, "pkill -9 -f wvkbd-mobintl" },
	{ 2,         SwipeUD,     EdgeTop, DistanceAny, ActModeReleased, "pidof wmenu-run || wmenu-run &" },
	{ 2,	     SwipeDU,     EdgeTop, DistanceAny, ActModeReleased, "pkill -9 -f wmenu-run" },
	{ 2,         SwipeRL,     EdgeAny, DistanceAny, ActModeReleased, "swaymsg workspace next" },
	{ 2,         SwipeLR,     EdgeAny, DistanceAny, ActModeReleased, "swaymsg workspace prev" },
	{ 3,         SwipeRL,     EdgeAny, DistanceAny, ActModeReleased, "swaymsg move container to workspace next" },
	{ 3,         SwipeLR,     EdgeAny, DistanceAny, ActModeReleased, "swaymsg move container to workspace prev" },
	{ 2,         SwipeDRUL,   EdgeAny, DistanceAny, ActModeReleased, "swaymsg fullscreen" },
	{ 2,         SwipeURDL,   EdgeAny, DistanceAny, ActModeReleased, "swaymsg move container to scratchpad" },
	{ 2,         SwipeDLUR,   EdgeAny, DistanceAny, ActModeReleased, "swaymsg scratchpad show" },
	{ 3,         SwipeDU,     EdgeAny, DistanceAny, ActModeReleased, "swaymsg floating disable" },
	// URDL and the like are pinches. Figure out how to allocate
	//{ 1,         SwipeURDL,   EdgeAny, DistanceAny, ActModeReleased, "swaymsg fullscreen" },
	//{ 2,         SwipeURDL,   EdgeAny, DistanceAny, ActModeReleased, "ghostty &" },
	//{ 3,         SwipeUD,     EdgeAny, DistanceAny, ActModeReleased, "echo fart" },
};
