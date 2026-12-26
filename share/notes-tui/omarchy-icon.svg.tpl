<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Notes</title>
  <desc>A dark window with lines of text between two big square brackets, as the tabs of the notepad, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" gradientUnits="userSpaceOnUse" x1="120" y1="160" x2="392" y2="352">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The brackets. -->
    <g fill="none" stroke-width="36" stroke-linecap="round" stroke-linejoin="round">
      <path d="M176 160H132V352H176M336 160H380V352H336" stroke="{{ icon_shadow }}" transform="translate(0 8)"/>
      <path d="M176 160H132V352H176M336 160H380V352H336" stroke="url(#main)"/>
    </g>
    <!-- The note. -->
    <g fill="none" stroke-width="24" stroke-linecap="round">
      <path d="M200 212H312M200 256H312M200 300H268" stroke="{{ icon_shadow }}" transform="translate(0 8)"/>
      <path d="M200 212H312M200 256H312M200 300H268" stroke="{{ icon_mark }}"/>
    </g>
  </g>
</svg>
