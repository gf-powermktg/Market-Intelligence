<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Market Intelligence — Audience Targeting Tool</title>
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/PapaParse/5.4.1/papaparse.min.js"></script>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;1,9..40,400&family=Space+Mono:wght@400;700&display=swap" rel="stylesheet">
<style>
:root{--b0:#0a0e17;--b1:#111827;--b2:#1a2235;--b3:#1f2a40;--bI:#0d1321;--bd:#2a3550;--t1:#e8edf5;--t2:#8896b3;--t3:#556380;--blue:#3b82f6;--cyan:#06b6d4;--grn:#10b981;--amb:#f59e0b;--rose:#f43f5e;--vio:#8b5cf6;--gM:linear-gradient(135deg,#3b82f6,#06b6d4);--r:12px;--rs:8px;--rx:6px}
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'DM Sans',sans-serif;background:var(--b0);color:var(--t1);min-height:100vh}
body::before{content:'';position:fixed;top:-50%;left:-50%;width:200%;height:200%;background:radial-gradient(ellipse at 20% 20%,rgba(59,130,246,.06)0%,transparent 50%),radial-gradient(ellipse at 80% 80%,rgba(6,182,212,.04)0%,transparent 50%);z-index:0;pointer-events:none}
.A{position:relative;z-index:1}
header{padding:14px 24px;display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid var(--bd);background:rgba(17,24,39,.85);backdrop-filter:blur(20px);position:sticky;top:0;z-index:1000}
.lo{display:flex;align-items:center;gap:11px}.lo-i{width:34px;height:34px;background:var(--gM);border-radius:9px;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:14px;color:#fff;box-shadow:0 0 18px rgba(59,130,246,.3)}.lo-t{font-size:16px;font-weight:600}.lo-t span{color:var(--cyan)}.bdg{font-family:'Space Mono',monospace;font-size:9px;letter-spacing:1.5px;text-transform:uppercase;color:var(--t3);background:var(--b2);padding:5px 10px;border-radius:20px;border:1px solid var(--bd)}
.G{display:grid;grid-template-columns:370px 1fr;min-height:calc(100vh - 57px)}
.L{border-right:1px solid var(--bd);background:var(--b1);overflow-y:auto;max-height:calc(100vh - 57px);display:flex;flex-direction:column}
.sec{padding:18px;border-bottom:1px solid var(--bd)}
.sl{font-family:'Space Mono',monospace;font-size:9px;letter-spacing:2px;text-transform:uppercase;color:var(--t3);margin-bottom:12px;display:flex;align-items:center;gap:7px}.sl::before{content:'';width:6px;height:6px;border-radius:50%;background:var(--blue)}
.tabs{display:flex;gap:3px;background:var(--bI);border-radius:var(--rs);padding:3px;margin-bottom:14px}
.tab{flex:1;padding:8px 5px;font-size:11px;font-weight:500;color:var(--t3);background:0;border:0;border-radius:var(--rx);cursor:pointer;transition:.2s;font-family:'DM Sans',sans-serif}.tab.on{background:var(--b2);color:var(--t1);box-shadow:0 2px 8px rgba(0,0,0,.2)}.tab:hover:not(.on){color:var(--t2)}
.tc{display:none}.tc.on{display:block}
textarea,input[type=text],input[type=number],select{width:100%;font-family:'Space Mono',monospace;font-size:11px;background:var(--bI);border:1px solid var(--bd);border-radius:var(--rs);padding:10px 12px;color:var(--t1);outline:0;transition:.2s}textarea:focus,input:focus,select:focus{border-color:var(--blue);box-shadow:0 0 0 3px rgba(59,130,246,.1)}textarea{resize:vertical;min-height:100px;line-height:1.6}textarea::placeholder,input::placeholder{color:var(--t3);font-family:'DM Sans',sans-serif;font-style:italic}
.fl{font-size:11px;font-weight:500;color:var(--t2);margin-bottom:5px;display:block}.fg{margin-bottom:12px}.fr{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.fd{border:2px dashed var(--bd);border-radius:var(--r);padding:24px;text-align:center;cursor:pointer;transition:.3s;background:var(--bI)}.fd:hover,.fd.dg{border-color:var(--blue);background:rgba(59,130,246,.05)}.fd input{display:none}.fd-i{font-size:24px;margin-bottom:5px;opacity:.5}.fd-t{font-size:12px;color:var(--t2)}.fd-t strong{color:var(--blue)}.fd-h{font-size:10px;color:var(--t3);margin-top:3px}
.btn{display:inline-flex;align-items:center;justify-content:center;gap:6px;padding:10px 18px;border-radius:var(--rs);font-family:'DM Sans',sans-serif;font-size:12px;font-weight:600;border:0;cursor:pointer;transition:.25s}.btn-p{background:var(--gM);color:#fff;box-shadow:0 4px 14px rgba(59,130,246,.3);width:100%}.btn-p:hover{transform:translateY(-1px)}.btn-p:disabled{opacity:.5;cursor:not-allowed;transform:none}.btn-s{background:var(--b2);color:var(--t2);border:1px solid var(--bd)}.btn-s:hover{background:var(--b3);color:var(--t1)}.btn-sm{padding:6px 12px;font-size:10px}
.act{padding:14px 18px;border-top:1px solid var(--bd);background:var(--b1);margin-top:auto}
.pills{display:flex;flex-wrap:wrap;gap:4px;margin-top:8px;max-height:80px;overflow-y:auto}.pill{font-family:'Space Mono',monospace;font-size:10px;background:var(--b2);color:var(--cyan);padding:3px 8px;border-radius:20px;border:1px solid var(--bd);display:flex;align-items:center;gap:4px}.pill .x{cursor:pointer;opacity:.4;font-size:12px}.pill .x:hover{opacity:1;color:var(--rose)}.zc{font-family:'Space Mono',monospace;font-size:10px;color:var(--t3);margin-top:5px}
.R{overflow-y:auto;max-height:calc(100vh - 57px);padding:18px}
.mc{height:320px;border-radius:var(--r);overflow:hidden;border:1px solid var(--bd);margin-bottom:18px;box-shadow:0 8px 30px rgba(0,0,0,.4)}#map{height:100%;width:100%}.leaflet-container{background:var(--b0)}
/* ── ZIP tooltip dark theme ── */
.leaflet-tooltip.zcta-tip{background:var(--b2,#1a2235);border:1px solid #2a3550;color:#e8edf5;font-family:'Space Mono',monospace;font-size:11px;padding:8px 11px;border-radius:8px;box-shadow:0 4px 16px rgba(0,0,0,.5);pointer-events:none;line-height:1.6}
.leaflet-tooltip.zcta-tip::before{border-top-color:#2a3550}
/* map legend */
.map-legend{position:absolute;bottom:12px;right:12px;z-index:800;background:rgba(17,24,39,.88);border:1px solid #2a3550;border-radius:8px;padding:8px 12px;font-family:'Space Mono',monospace;font-size:10px;color:#8896b3;backdrop-filter:blur(8px)}
.map-legend span{display:inline-block;width:14px;height:14px;border-radius:3px;vertical-align:middle;margin-right:6px;border:1.5px solid rgba(59,130,246,.9)}
.kpis{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin-bottom:18px}
.kpi{background:var(--b2);border:1px solid var(--bd);border-radius:var(--r);padding:16px;position:relative;overflow:hidden;transition:.3s}.kpi::before{content:'';position:absolute;top:0;left:0;width:100%;height:3px}.kpi:nth-child(1)::before{background:var(--gM)}.kpi:nth-child(2)::before{background:linear-gradient(135deg,#f59e0b,#f43f5e)}.kpi:nth-child(3)::before{background:linear-gradient(135deg,#8b5cf6,#06b6d4)}.kpi:nth-child(4)::before{background:linear-gradient(135deg,#10b981,#3b82f6)}.kpi:hover{border-color:rgba(59,130,246,.3);box-shadow:0 0 25px rgba(59,130,246,.15)}.kpi-l{font-size:9px;font-weight:500;color:var(--t3);text-transform:uppercase;letter-spacing:1px;margin-bottom:7px}.kpi-v{font-size:24px;font-weight:700;letter-spacing:-.5px;line-height:1;margin-bottom:4px}.kpi:nth-child(1) .kpi-v{color:var(--blue)}.kpi:nth-child(2) .kpi-v{color:var(--amb)}.kpi:nth-child(3) .kpi-v{color:var(--vio)}.kpi:nth-child(4) .kpi-v{color:var(--grn)}.kpi-s{font-size:10px;color:var(--t3);font-family:'Space Mono',monospace}
.cg{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-bottom:18px}
.cc{background:var(--b2);border:1px solid var(--bd);border-radius:var(--r);padding:18px}.cc.fw{grid-column:1/-1}.cc-t{font-size:13px;font-weight:600;margin-bottom:2px}.cc-st{font-size:10px;color:var(--t3);margin-bottom:14px;font-family:'Space Mono',monospace}.cw{position:relative;height:220px}.cw.tall{height:270px}.cw.xt{height:320px}
.st{font-family:'Space Mono',monospace;font-size:11px;color:var(--cyan);padding:7px 10px;background:rgba(6,182,212,.08);border:1px solid rgba(6,182,212,.2);border-radius:var(--rx);margin-bottom:8px;display:none;text-align:center}.st.vis{display:block}
.sh{font-size:10px;color:var(--t3);margin-bottom:6px;font-style:italic}
.dl{display:flex;justify-content:center;gap:16px;margin-top:8px;flex-wrap:wrap}.dl-i{display:flex;align-items:center;gap:5px;font-size:10px;color:var(--t2)}.dl-d{width:8px;height:8px;border-radius:50%;flex-shrink:0}
.tw{background:var(--b2);border:1px solid var(--bd);border-radius:var(--r);overflow:hidden;margin-bottom:18px}.tw-h{padding:12px 16px;border-bottom:1px solid var(--bd);font-size:13px;font-weight:600}.tw-s{max-height:380px;overflow:auto}table{width:100%;border-collapse:collapse}th{text-align:left;font-family:'Space Mono',monospace;font-size:9px;letter-spacing:1.5px;text-transform:uppercase;color:var(--t3);padding:9px 12px;border-bottom:1px solid var(--bd);background:rgba(0,0,0,.15);position:sticky;top:0}td{padding:9px 12px;font-size:11px;border-bottom:1px solid rgba(42,53,80,.4);color:var(--t2)}tr:hover td{background:rgba(59,130,246,.03);color:var(--t1)}.mn{font-family:'Space Mono',monospace;font-size:10px}
.bg{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:16px}.bc{background:var(--b2);border:1px solid var(--bd);border-radius:var(--rs);padding:12px;text-align:center}.bv{font-size:17px;font-weight:700;color:var(--amb);margin-bottom:2px}.bl{font-size:10px;color:var(--t3);line-height:1.3}
.ph{background:var(--b2);border:1px dashed var(--bd);border-radius:var(--r);padding:30px;text-align:center;margin-bottom:18px}.ph-i{font-size:28px;margin-bottom:8px;opacity:.4}.ph-t{font-size:13px;font-weight:600;color:var(--t2);margin-bottom:4px}.ph-d{font-size:10px;color:var(--t3);max-width:380px;margin:0 auto;line-height:1.5}
.ad-section{border-left:3px solid var(--blue)!important;background:linear-gradient(135deg,rgba(59,130,246,0.04),rgba(6,182,212,0.02))!important}
.ov{display:none;position:fixed;inset:0;background:rgba(10,14,23,.85);backdrop-filter:blur(8px);z-index:2000;align-items:center;justify-content:center;flex-direction:column;gap:16px}.ov.on{display:flex}.sp{width:42px;height:42px;border:3px solid var(--bd);border-top-color:var(--blue);border-radius:50%;animation:sp .8s linear infinite}@keyframes sp{to{transform:rotate(360deg)}}.lt{font-size:12px;color:var(--t2)}.ld{font-family:'Space Mono',monospace;font-size:10px;color:var(--t3)}
.es{display:flex;flex-direction:column;align-items:center;justify-content:center;padding:60px 24px;text-align:center}.es-i{font-size:40px;margin-bottom:12px;opacity:.3}.es-t{font-size:15px;font-weight:600;color:var(--t2);margin-bottom:5px}.es-d{font-size:11px;color:var(--t3);max-width:320px;line-height:1.6}
.slog{padding:12px 16px;max-height:140px;overflow-y:auto;border-top:1px solid var(--bd);background:var(--bI);flex-shrink:0}.sm{font-family:'Space Mono',monospace;font-size:10px;padding:2px 0;color:var(--t3);display:flex;gap:6px}.sm .ts{opacity:.5;flex-shrink:0}.sm.er{color:var(--rose)}.sm.ok{color:var(--grn)}
.ebar{display:flex;gap:6px;margin-bottom:18px}
::-webkit-scrollbar{width:5px}::-webkit-scrollbar-track{background:0}::-webkit-scrollbar-thumb{background:var(--bd);border-radius:3px}
@media(max-width:1200px){.kpis{grid-template-columns:repeat(2,1fr)}}
@media(max-width:900px){.G{grid-template-columns:1fr}.L{max-height:none;border-right:0;border-bottom:1px solid var(--bd)}.R{max-height:none}}
</style>
</head>
<body>
<div class="A">
<header><div class="lo"><div class="lo-i">MI</div><div class="lo-t">Market <span>Intelligence</span></div></div><div class="bdg">Digital Audience Targeting — v9.2</div></header>
<div class="G">
<aside class="L">
<div class="sec">
<div class="sl">Input Method</div>
<div class="tabs"><button class="tab on" data-t="paste">Paste Zips</button><button class="tab" data-t="upload">Upload CSV</button><button class="tab" data-t="radius">Radius</button><button class="tab" data-t="state">State</button><button class="tab" data-t="dma">DMA</button></div>
<div class="tc on" id="tc-paste"><div class="fg"><label class="fl">ZIP codes (comma, space, or newline)</label><textarea id="zipIn" placeholder="e.g. 98101, 98102, 10001, 90210..."></textarea></div></div>
<div class="tc" id="tc-upload"><div class="fd" id="fd"><input type="file" id="fi" accept=".csv,.txt"><div class="fd-i">📄</div><div class="fd-t">Drop CSV or <strong>browse</strong></div><div class="fd-h">Should contain a ZIP code column</div></div></div>
<div class="tc" id="tc-radius"><div class="fg"><label class="fl">Address (press Enter)</label><input type="text" id="addr" placeholder="e.g. Spokane, WA"></div><div class="fg"><label class="fl">Or click the map</label><div class="fr"><input type="text" id="rLat" placeholder="Lat" readonly><input type="text" id="rLng" placeholder="Lng" readonly></div></div><div class="fr"><div class="fg"><label class="fl">Radius</label><input type="number" id="rMi" value="25" min="1" max="500"></div><div class="fg"><label class="fl">Unit</label><select id="rU"><option value="miles">Miles</option><option value="km">Km</option></select></div></div><div style="margin-top:8px;font-size:10px;color:var(--t3);line-height:1.5">💡 Uses TIGERweb ZCTA centroids for distance filtering.</div></div>
<div class="tc" id="tc-state"><div class="fg"><label class="fl">Select State</label><select id="stSel"><option value="">— Choose a state —</option></select></div><div style="font-size:10px;color:var(--t3);line-height:1.5">Fetches ALL ZCTAs in the selected state from Census API. Large states may take a moment.</div></div>
<div class="tc" id="tc-dma"><div class="fg"><label class="fl">Search DMA Market</label><input type="text" id="dmaSearch" placeholder="e.g. Seattle, New York, Chicago..."></div><div class="fg"><label class="fl">Or select from list</label><select id="dmaSel" size="8" style="height:160px"><option value="">— Loading DMAs… —</option></select></div><div style="font-size:10px;color:var(--t3);line-height:1.5;margin-top:6px">Uses county→DMA mapping + Census county→ZCTA crosswalk to find ZIP codes in the DMA.</div></div>
<div id="zw" style="margin-top:12px;display:none"><div class="zc" id="zcnt"></div><div class="pills" id="zp"></div><button class="btn btn-s btn-sm" style="margin-top:6px" onclick="clearZ()">Clear All</button></div>
</div>
<div class="sec"><div class="sl">Census Options</div><div class="fg"><label class="fl">Dataset</label><select id="cDS"><option value="acs5" selected>ACS 5-Year</option><option value="acs1">ACS 1-Year</option></select></div><div class="fg"><label class="fl">Year</label><select id="cYR"><option value="2022" selected>2022</option><option value="2021">2021</option><option value="2020">2020</option></select></div></div>
<div class="slog" id="slog"><div class="sm"><span class="ts">--:--</span> Ready.</div></div>
<div class="act"><button class="btn btn-p" id="goBtn" onclick="go()">🔍 Analyze Market</button></div>
</aside>
<main class="R">
<div class="mc" style="position:relative"><div id="map"></div>
  <div class="map-legend" id="mapLegend" style="display:none">
    <span style="background:rgba(59,130,246,0.18)"></span>Targeted ZIP
  </div>
</div>
<div class="es" id="es"><div class="es-i">🎯</div><div class="es-t">No market selected</div><div class="es-d">Enter ZIP codes or use the radius tool to start your analysis.</div></div>
<div id="res" style="display:none">
<div class="ebar"><button class="btn btn-s btn-sm" onclick="expCSV()">📊 Export CSV</button><button class="btn btn-s btn-sm" onclick="expJSON()">📋 Export JSON</button></div>
<div class="kpis">
<div class="kpi"><div class="kpi-l">Total Population</div><div class="kpi-v" id="k1">—</div><div class="kpi-s" id="k1s">—</div></div>
<div class="kpi"><div class="kpi-l">Median HH Income</div><div class="kpi-v" id="k2">—</div><div class="kpi-s">weighted avg</div></div>
<div class="kpi"><div class="kpi-l">ZIPs Matched</div><div class="kpi-v" id="k3">—</div><div class="kpi-s" id="k3s">—</div></div>
<div class="kpi"><div class="kpi-l">Avg People / HH</div><div class="kpi-v" id="k4">—</div><div class="kpi-s" id="k4s">—</div></div>
</div>
<div class="cg">
<div class="cc"><div class="cc-t">Household Income Distribution</div><div class="cc-st">click bars to select & sum</div><div class="st" id="incS"></div><div class="sh">Click bars to select — click again to deselect</div><div class="cw tall"><canvas id="chI"></canvas></div></div>
<div class="cc"><div class="cc-t">Age Distribution</div><div class="cc-st">click bars to select & sum</div><div class="st" id="ageS"></div><div class="sh">Click bars to select — click again to deselect</div><div class="cw tall"><canvas id="chA"></canvas></div></div>
<div class="cc fw"><div class="cc-t">Gender × Age Distribution</div><div class="cc-st">male vs. female per age cohort</div><div class="cw tall"><canvas id="chGA"></canvas></div></div>
<div class="cc"><div class="cc-t">Gender Breakdown</div><div class="cc-st">Census ACS</div><div class="cw"><canvas id="chG"></canvas></div><div class="dl"><div class="dl-i"><div class="dl-d" style="background:#3b82f6"></div>Male</div><div class="dl-i"><div class="dl-d" style="background:#f43f5e"></div>Female</div></div></div>
<div class="cc"><div class="cc-t">Race & Ethnicity</div><div class="cc-st">Census ACS</div><div class="cw"><canvas id="chR"></canvas></div></div>
<div class="cc"><div class="cc-t">Educational Attainment (25+)</div><div class="cc-st">click bars to select & sum</div><div class="st" id="eduS"></div><div class="sh">Click bars to select — click again to deselect</div><div class="cw tall"><canvas id="chE"></canvas></div></div>
<div class="cc"><div class="cc-t">Internet Access</div><div class="cc-st">Census ACS</div><div class="cw"><canvas id="chN"></canvas></div></div>
<div class="cc fw"><div class="cc-t">Children in Market</div><div class="cc-st">Census ACS — population under 18 by age band | <span style="color:var(--t3)">national avg shown for comparison</span></div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:12px">
<div class="bc"><div class="bv" id="kidU5">—</div><div class="bl">Under 5</div></div>
<div class="bc"><div class="bv" id="kidU10">—</div><div class="bl">Under 10</div></div>
<div class="bc"><div class="bv" id="kidU18">—</div><div class="bl">Under 18</div></div>
<div class="bc"><div class="bv" id="kidPct">—</div><div class="bl">% of Pop Under 18 <span style="font-size:9px;color:var(--t3)">(US: 22.0%)</span></div></div>
</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:12px">
<div><div class="cc-st" style="margin-bottom:4px">Children by Age Band</div><div class="cw"><canvas id="chKid"></canvas></div></div>
<div><div class="cc-st" style="margin-bottom:4px">Households with Children</div>
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:8px;margin-bottom:8px">
<div class="bc"><div class="bv" id="hhKids">—</div><div class="bl">HH with Kids</div></div>
<div class="bc"><div class="bv" id="hhKidPct">—</div><div class="bl">% of All HH <span style="font-size:9px;color:var(--t3)">(US: 32%)</span></div></div>
</div>
<div class="cw"><canvas id="chHHK"></canvas></div></div>
</div>
</div>
<div class="cc"><div class="cc-t">Commute & Work From Home</div><div class="cc-st">Census ACS — transportation to work | <span style="color:var(--t3)">national avg shown</span></div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px;margin-bottom:10px">
<div class="bc"><div class="bv" id="wfhPct">—</div><div class="bl">% Work From Home <span style="font-size:9px;color:var(--t3)">(US: 15.2%)</span></div></div>
<div class="bc"><div class="bv" id="wfhCnt">—</div><div class="bl">WFH Workers</div></div>
<div class="bc"><div class="bv" id="transitPct">—</div><div class="bl">% Public Transit <span style="font-size:9px;color:var(--t3)">(US: 4.2%)</span></div></div>
</div>
<div class="cw tall"><canvas id="chCom"></canvas></div>
</div>
<div class="cc"><div class="cc-t">Poverty & Employment</div><div class="cc-st">Census ACS | <span style="color:var(--t3)">national avg shown</span></div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px;margin-bottom:10px">
<div class="bc"><div class="bv" id="povPct">—</div><div class="bl">% Below Poverty <span style="font-size:9px;color:var(--t3)">(US: 12.4%)</span></div></div>
<div class="bc"><div class="bv" id="empPct">—</div><div class="bl">% In Labor Force <span style="font-size:9px;color:var(--t3)">(US: 63.0%)</span></div></div>
<div class="bc"><div class="bv" id="unePct">—</div><div class="bl">% Unemployed <span style="font-size:9px;color:var(--t3)">(US: 5.3%)</span></div></div>
</div>
<div class="cw"><canvas id="chPov"></canvas></div>
</div>
<div class="cc fw"><div class="cc-t">Hispanic/Latino Population by ZIP</div><div class="cc-st">Census ACS — % Hispanic/Latino (top 30 ZIPs)</div><div class="cw"><canvas id="chL"></canvas></div></div>
</div>
<!-- BLS CONSUMER EXPENDITURE -->
<div class="cc fw" style="margin-bottom:18px">
<div class="cc-t">Consumer Expenditure — Per Household</div>
<div class="cc-st">BLS CE 2022 | market (income-adjusted) vs. nationwide</div>
<div class="bg">
<div class="bc"><div class="bv" id="b1">—</div><div class="bl">Market Spend / HH</div></div>
<div class="bc"><div class="bv" id="b2">—</div><div class="bl">Entertainment / HH</div></div>
<div class="bc"><div class="bv" id="b3">—</div><div class="bl">Food / HH</div></div>
<div class="bc"><div class="bv" id="b4">—</div><div class="bl">Transportation / HH</div></div>
<div class="bc"><div class="bv" id="b5">—</div><div class="bl">Healthcare / HH</div></div>
<div class="bc"><div class="bv" id="b6">—</div><div class="bl">Apparel / HH</div></div>
</div>
<div class="cw xt"><canvas id="chB"></canvas></div>
</div>
<!-- PER-ZIP TABLE -->
<div class="tw"><div class="tw-h" style="display:flex;justify-content:space-between;align-items:center">Per-ZIP Detail<div style="display:flex;gap:6px"><input type="text" id="zipFilter" placeholder="Filter ZIPs…" style="width:140px;padding:5px 8px;font-size:10px"><button class="btn btn-s btn-sm" onclick="expCSV()">Export</button></div></div><div class="tw-s" style="max-height:450px"><table><thead><tr><th onclick="sortTbl(0)" style="cursor:pointer">ZIP ⇅</th><th onclick="sortTbl(1)" style="cursor:pointer">Pop ⇅</th><th onclick="sortTbl(2)" style="cursor:pointer">HH ⇅</th><th onclick="sortTbl(3)" style="cursor:pointer">Avg HH Sz ⇅</th><th onclick="sortTbl(4)" style="cursor:pointer">Med. Income ⇅</th><th onclick="sortTbl(5)" style="cursor:pointer">% Female ⇅</th><th onclick="sortTbl(6)" style="cursor:pointer">% Hispanic ⇅</th><th onclick="sortTbl(7)" style="cursor:pointer">% College Grad+ ⇅</th><th onclick="sortTbl(8)" style="cursor:pointer">% WFH ⇅</th><th onclick="sortTbl(9)" style="cursor:pointer">% Poverty ⇅</th><th onclick="sortTbl(10)" style="cursor:pointer">% Internet ⇅</th></tr></thead><tbody id="tbody"></tbody></table></div></div>
<!-- ADVERTISING & MEDIA -->
<div style="margin:32px 0 24px;padding:16px 0;border-top:2px solid var(--blue);border-bottom:2px solid var(--blue);text-align:center">
<div style="font-family:'DM Sans',sans-serif;font-size:16px;font-weight:700;color:var(--blue);letter-spacing:1px;text-transform:uppercase">📺 Advertising & Media Planning</div>
<div style="font-family:'Space Mono',monospace;font-size:10px;color:var(--t3);margin-top:4px">streaming TV • audio • reach modeling • frequency planning</div>
</div>
<!-- TV ECOSYSTEM -->
<div class="cc fw ad-section" style="margin-bottom:18px">
<div class="cc-t">TV & Streaming Ecosystem</div>
<div class="cc-st">local HH × national platform penetration rates</div>
<div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:14px">
<div class="kpi"><div class="kpi-l">Ad-Supported HH</div><div class="kpi-v" id="tvAd">—</div><div class="kpi-s">74.2% of total HH</div></div>
<div class="kpi"><div class="kpi-l">Non-Ad-Supported HH</div><div class="kpi-v" id="tvNon">—</div><div class="kpi-s">25.8% of total HH</div></div>
</div>
<div style="margin-bottom:14px"><div class="cc-st" style="margin-bottom:6px">All Platforms — Est. Ad-Supported HH (sorted by reach)</div><div style="position:relative;height:500px"><canvas id="chALL"></canvas></div></div>
<div style="display:flex;gap:6px;margin-bottom:10px"><button class="btn btn-s btn-sm" onclick="expTV('csv')">📊 Export Streaming CSV</button><button class="btn btn-s btn-sm" onclick="expTV('json')">📋 Export Streaming JSON</button></div>
<div class="tw" style="margin-bottom:0"><div class="tw-h">Platform Data — Copy/Paste Ready</div><div class="tw-s" style="max-height:350px"><table id="tvTbl"><thead><tr><th>Platform</th><th>Type</th><th>Nat'l %</th><th>Est. Local HH</th></tr></thead><tbody id="tvTbody"></tbody></table></div></div>
</div>
<!-- AUDIO STREAMING -->
<div class="cc fw ad-section" style="margin-bottom:18px">
<div class="cc-t">Audio Streaming Landscape</div>
<div class="cc-st">estimated ad-supported listeners in market (national penetration × local pop 18+)</div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:14px">
<div class="bc"><div class="bv" id="auTotal">—</div><div class="bl">Est. Audio Streamers</div></div>
<div class="bc"><div class="bv" id="auAdPct">—</div><div class="bl">% on Ad Tier</div></div>
<div class="bc"><div class="bv" id="auAdHH">—</div><div class="bl">Ad-Reachable Listeners</div></div>
<div class="bc"><div class="bv" id="auPct18">—</div><div class="bl">% of Pop 18+</div></div>
</div>
<div style="position:relative;height:280px"><canvas id="chAud"></canvas></div>
</div>
<!-- STREAMING MODEL -->
<div class="cc fw ad-section" style="margin-bottom:18px">
<div class="cc-t">Streaming Penetration Model</div>
<div class="cc-st">modeled from Census income, broadband, and age data per ZIP</div>
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:14px">
<div class="bc"><div class="bv" id="smApps">—</div><div class="bl">Avg Streaming Apps / HH</div></div>
<div class="bc"><div class="bv" id="smElig">—</div><div class="bl">Streaming-Eligible HH</div></div>
<div class="bc"><div class="bv" id="smHeavy">—</div><div class="bl">Heavy Streamers (5+ apps)</div></div>
<div class="bc"><div class="bv" id="smAdHH">—</div><div class="bl">Ad-Supported HH</div></div>
</div>
<div class="cw"><canvas id="chSM"></canvas></div>
</div>
<!-- REACH & FREQUENCY -->
<div class="cc fw ad-section" style="margin-bottom:18px">
<div class="cc-t">Reach & Frequency Planner</div>
<div class="cc-st">uses local streaming model to estimate deduplicated reach across platforms</div>
<div style="margin-bottom:14px">
<label class="fl">Quick Select</label>
<div style="display:flex;flex-wrap:wrap;gap:6px;margin-bottom:10px">
<button class="btn btn-s btn-sm" style="background:rgba(245,158,11,0.3);color:var(--amb);border:1px solid var(--amb)" onclick="selGroup('FAST')">FAST — $33 CPM</button>
<button class="btn btn-s btn-sm" style="background:rgba(16,185,129,0.3);color:var(--grn);border:1px solid var(--grn)" onclick="selGroup('vMVPD')">MVPD — $38 CPM</button>
<button class="btn btn-s btn-sm" style="background:rgba(59,130,246,0.3);color:var(--blue);border:1px solid var(--blue)" onclick="selGroup('SVOD')">Subscription — $48 CPM</button>
<button class="btn btn-s btn-sm" style="background:rgba(244,63,94,0.3);color:var(--rose);border:1px solid var(--rose)" onclick="selGroup('SPORTS')">Sports — $42 CPM</button>
<button class="btn btn-s btn-sm" style="background:rgba(139,92,246,0.3);color:var(--vio);border:1px solid var(--vio)" onclick="selGroup('ALL')">All Platforms — $39 CPM</button>
<button class="btn btn-s btn-sm" onclick="selGroup('NONE')">Clear All</button>
</div>
<label class="fl">Or pick individually (click to toggle)</label>
<div id="platPicker" style="display:flex;flex-wrap:wrap;gap:6px;margin-bottom:12px"></div>
</div>
<div style="display:grid;grid-template-columns:repeat(5,1fr);gap:10px;margin-bottom:14px">
<div class="bc"><div class="bv" id="rpPlats">0</div><div class="bl">Platforms Selected</div></div>
<div class="bc"><div class="bv" id="rpMktHH">—</div><div class="bl">Market HH</div></div>
<div class="bc"><div class="bv" id="rpRaw">—</div><div class="bl">Combined Reach (raw)</div></div>
<div class="bc"><div class="bv" id="rpDedup">—</div><div class="bl">Deduplicated Reach</div></div>
<div class="bc"><div class="bv" id="rpPct">—</div><div class="bl">% of Market HH</div></div>
</div>
<div style="border-top:1px solid var(--bd);padding-top:14px;margin-top:4px">
<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px"><div class="cc-st" style="margin-bottom:0">Platform CPMs</div><button class="btn btn-s btn-sm" onclick="$('cpmPanel').style.display=$('cpmPanel').style.display==='none'?'block':'none'">⚙ Edit CPMs</button></div>
<div id="cpmPanel" style="display:none;margin-bottom:14px;padding:12px;background:var(--bI);border:1px solid var(--bd);border-radius:var(--rs);max-height:200px;overflow-y:auto">
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:8px" id="cpmInputs"></div>
</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:14px">
<div class="bc"><div class="bv" id="rpWtCPM">—</div><div class="bl">Weighted Avg CPM</div></div>
<div class="bc"><div class="bv" id="rpTotalCost">—</div><div class="bl">Est. Cost for Market</div></div>
<div class="bc"><div class="bv" id="rpCostPerHH">—</div><div class="bl">Cost per Reached HH</div></div>
</div>
</div>
<div style="border-top:1px solid var(--bd);padding-top:14px;margin-top:4px">
<div class="cc-st" style="margin-bottom:10px">Impression-based calculator (auto-calculates)</div>
<div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:12px;margin-bottom:14px">
<div class="fg"><label class="fl">Total Impressions</label><input type="number" id="rcImp" placeholder="e.g. 500000" value="500000" oninput="calcReach()"></div>
<div class="fg"><label class="fl">Avg Frequency</label><input type="number" id="rcFreq" placeholder="e.g. 4" value="4" step="0.1" oninput="calcReach()"></div>
<div class="fg"><label class="fl">CPM ($)</label><input type="number" id="rcCPMIn" placeholder="e.g. 25" value="25" step="0.5" oninput="calcReach()"></div>
</div>
<input type="hidden" id="rcHH" value="0">
<div style="display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:16px">
<div class="bc"><div class="bv" id="rcReach">—</div><div class="bl">Est. Unique HH</div></div>
<div class="bc"><div class="bv" id="rcPct">—</div><div class="bl">% of Market HH</div></div>
<div class="bc"><div class="bv" id="rcEff">—</div><div class="bl">Frequency</div></div>
<div class="bc"><div class="bv" id="rcCost">—</div><div class="bl">Est. Cost</div></div>
</div>
</div>
<div style="border-top:1px solid var(--bd);padding-top:14px;margin-top:4px">
<div class="cc-st" style="margin-bottom:10px">Budget-based calculator (auto-calculates)</div>
<div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:12px;margin-bottom:14px">
<div class="fg"><label class="fl">Budget ($)</label><input type="number" id="rcBudget" placeholder="e.g. 10000" value="10000" oninput="calcBudget()"></div>
<div class="fg"><label class="fl">CPM ($)</label><input type="number" id="rcCPM2" placeholder="e.g. 25" value="25" step="0.5" oninput="calcBudget()"></div>
<div class="fg"><label class="fl">Frequency</label><input type="number" id="rcFreq2" placeholder="e.g. 4" value="4" step="0.1" oninput="calcBudget()"></div>
</div>
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px">
<div class="bc"><div class="bv" id="rcBImps">—</div><div class="bl">Impressions from Budget</div></div>
<div class="bc"><div class="bv" id="rcBReach">—</div><div class="bl">Est. Unique HH</div></div>
<div class="bc"><div class="bv" id="rcBPct">—</div><div class="bl">% of Market HH</div></div>
</div>
</div>
</div>
<!-- Placeholders -->
<div class="ph"><div class="ph-i">🔌</div><div class="ph-t">Future API Integrations</div><div class="ph-d" style="max-width:600px;text-align:left">
<strong>Free APIs available now:</strong> Census poverty/SNAP data (B17001, B22010) • Commute mode & work-from-home (B08301, B08006) • Vehicle ownership (B08201) • Veteran status (B21001) • FCC Broadband Map (fixed broadband availability per census block) • BLS Local Area Unemployment (LAUS series) • USDA Food Access Atlas (food desert indicators)<br><br>
<strong>Paid/Partner APIs for future:</strong> SeatGeek/Ticketmaster (event & ticket sales) • Spotify Ads API (audio streaming reach per DMA) • iHeartMedia (terrestrial + digital radio) • Nielsen (actual DMA-level TV ratings) • Comscore (digital audience) • MRI-Simmons (consumer behavior/psychographics)
</div></div>
</div>
</main>
</div>
</div>
<div class="ov" id="ov"><div class="sp"></div><div class="lt" id="ltx">Fetching…</div><div class="ld" id="ldx"></div></div>
<script>
const KEY='7d4bd98bc393fd34e73617465bbdeeb336d5d96a',NATMED=75149;
const BLS={total:72967,ent:3458,food:9343,trans:12295,hlth:5850,app:1945,hous:24298};
const TV={adPct:.742,nonAdPct:.258,broadcast:.296,streaming:.456,cable:.248};
const AUDIO=[
  {n:'Spotify',reach:38,adPct:70},{n:'Pandora/SiriusXM',reach:22,adPct:80},
  {n:'iHeartRadio',reach:14,adPct:95},{n:'Amazon Music',reach:13,adPct:40},
  {n:'YouTube Music',reach:12,adPct:65},{n:'Apple Music',reach:10,adPct:0},
  {n:'Audacy',reach:5,adPct:95},{n:'TuneIn',reach:4,adPct:85}
];
// NOTE: Decimal precision is intentional — whole-integer %s caused duplicate HH estimates
// for any platforms sharing the same integer. One decimal gives each platform a unique value.
// Fox additions: Fox Sports App (SPORTS), Fox Weather (FAST), Fox Nation (SVOD)
const PLAT=[
  // ── FAST ──
  {n:'Roku Channel',t:'FAST',p:69.0},
  {n:'Samsung TV Plus',t:'FAST',p:34.1},
  {n:'Tubi (Fox)',t:'FAST',p:31.2},
  {n:'LG Channels',t:'FAST',p:19.2},
  {n:'Vizio WatchFree+',t:'FAST',p:15.1},
  {n:'Xumo Play',t:'FAST',p:13.8},
  {n:'TCL Channel',t:'FAST',p:11.6},
  {n:'Pluto TV',t:'FAST',p:10.3},
  {n:'Plex',t:'FAST',p:8.4},
  {n:'Fox Weather',t:'FAST',p:5.8},
  {n:'Crackle',t:'FAST',p:4.2},
  {n:'Local Now',t:'FAST',p:3.6},
  {n:'CW App',t:'FAST',p:3.1},
  // ── SVOD (Ad-Supported Tiers) ──
  {n:'Disney Bundle (Disney+/Hulu/ESPN)',t:'SVOD',p:33.0},
  {n:'Peacock',t:'SVOD',p:26.4},
  {n:'Paramount+',t:'SVOD',p:18.1},
  {n:'Netflix (Ad-Supported)',t:'SVOD',p:14.8},
  {n:'Max',t:'SVOD',p:11.9},
  {n:'AMC+',t:'SVOD',p:7.8},
  {n:'Discovery+',t:'SVOD',p:4.1},
  {n:'Fox Nation',t:'SVOD',p:2.3},
  // ── vMVPD ──
  {n:'YouTube TV',t:'vMVPD',p:7.9},
  {n:'Sling (TV + Freestream)',t:'vMVPD',p:5.9},
  {n:'DirecTV (Stream+Free)',t:'vMVPD',p:5.2},
  {n:'Fubo',t:'vMVPD',p:4.8},
  {n:'Philo',t:'vMVPD',p:1.2},
  // ── SPORTS ──
  {n:'Fox Sports App',t:'SPORTS',p:7.2},
  {n:'Victory+',t:'SPORTS',p:3.0},
  {n:'NFL+',t:'SPORTS',p:2.8},
  {n:'MLB.TV',t:'SPORTS',p:2.5}
];

const G1=['B01003_001E','B01001_002E','B01001_026E','B01001_003E','B01001_004E','B01001_005E','B01001_006E','B01001_007E','B01001_008E','B01001_009E','B01001_010E','B01001_011E','B01001_012E','B01001_013E','B01001_014E','B01001_015E','B01001_016E','B01001_017E','B01001_018E','B01001_019E','B01001_020E','B01001_021E','B01001_022E','B01001_023E','B01001_024E','B01001_025E'];
const G2=['B01001_027E','B01001_028E','B01001_029E','B01001_030E','B01001_031E','B01001_032E','B01001_033E','B01001_034E','B01001_035E','B01001_036E','B01001_037E','B01001_038E','B01001_039E','B01001_040E','B01001_041E','B01001_042E','B01001_043E','B01001_044E','B01001_045E','B01001_046E','B01001_047E','B01001_048E','B01001_049E','B11001_001E','B11001_002E','B11001_007E','B19013_001E'];
const G3=['B19001_001E','B19001_002E','B19001_003E','B19001_004E','B19001_005E','B19001_006E','B19001_007E','B19001_008E','B19001_009E','B19001_010E','B19001_011E','B19001_012E','B19001_013E','B19001_014E','B19001_015E','B19001_016E','B19001_017E'];
const G4=['B25010_001E','B16001_001E','B16001_003E','B15003_001E','B15003_017E','B15003_018E','B15003_019E','B15003_020E','B15003_021E','B15003_022E','B15003_023E','B15003_024E','B15003_025E','B28002_001E','B28002_002E','B28002_013E','B03002_001E','B03002_003E','B03002_004E','B03002_006E','B03002_012E','B03002_009E'];
const G5=['B11005_001E','B11005_002E','B11005_003E','B11005_005E','B11005_007E','B08301_001E','B08301_003E','B08301_004E','B08301_010E','B08301_019E','B08301_021E','B17001_001E','B17001_002E','B23025_001E','B23025_002E','B23025_005E'];
const VGS=[G1,G2,G3,G4,G5];

let selZ=[],M={},map,rC,rM,CH={},incSel=new Set(),ageSel=new Set(),eduSel=new Set();
const $=id=>document.getElementById(id);

document.addEventListener('DOMContentLoaded',()=>{
  map=L.map('map',{center:[39.83,-98.58],zoom:4});
  L.tileLayer('https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',{attribution:'©OSM©CARTO',maxZoom:19}).addTo(map);
  map.on('click',e=>{if(aT()==='radius'){$('rLat').value=e.latlng.lat.toFixed(6);$('rLng').value=e.latlng.lng.toFixed(6);dR();}});
  document.querySelectorAll('.tab').forEach(t=>t.addEventListener('click',()=>{document.querySelectorAll('.tab').forEach(x=>x.classList.remove('on'));document.querySelectorAll('.tc').forEach(x=>x.classList.remove('on'));t.classList.add('on');$('tc-'+t.dataset.t).classList.add('on');}));
  const fd=$('fd'),fi=$('fi');fd.addEventListener('click',()=>fi.click());fd.addEventListener('dragover',e=>{e.preventDefault();fd.classList.add('dg');});fd.addEventListener('dragleave',()=>fd.classList.remove('dg'));fd.addEventListener('drop',e=>{e.preventDefault();fd.classList.remove('dg');if(e.dataTransfer.files.length)hF(e.dataTransfer.files[0]);});fi.addEventListener('change',()=>{if(fi.files.length)hF(fi.files[0]);});
  $('addr').addEventListener('keydown',async e=>{if(e.key!=='Enter')return;const q=e.target.value.trim();if(!q)return;lg('Geocoding…');try{const r=await fetch('https://nominatim.openstreetmap.org/search?format=json&q='+encodeURIComponent(q)+'&limit=1');const d=await r.json();if(d.length){$('rLat').value=(+d[0].lat).toFixed(6);$('rLng').value=(+d[0].lon).toFixed(6);dR();lg('Found: '+d[0].display_name,'ok');}else lg('Not found.','er');}catch(e){lg('Err: '+e.message,'er');}});
});
function aT(){return document.querySelector('.tab.on').dataset.t}

function pZ(t){return[...new Set(t.replace(/[^0-9\n,; \t]/g,'').split(/[\n,; \t]+/).map(z=>z.trim()).filter(z=>z.length>=3&&z.length<=5).map(z=>z.padStart(5,'0')).filter(z=>/^\d{5}$/.test(z)))];}
function hF(f){const r=new FileReader();r.onload=e=>{const p=Papa.parse(e.target.result,{header:true,skipEmptyLines:true});let z=[];if(p.meta.fields){const c=p.meta.fields.find(f=>/zip|postal|code|zcta/i.test(f))||p.meta.fields[0];z=p.data.map(r=>String(r[c]||'').replace(/\D/g,'')).filter(x=>x.length>=3&&x.length<=5).map(x=>x.padStart(5,'0')).filter(x=>/^\d{5}$/.test(x));}if(!z.length)z=pZ(e.target.result);z=[...new Set(z)];selZ=z;sZ();lg(z.length?`Loaded ${z.length} ZIPs`:'No ZIPs found.',z.length?'ok':'er');};r.readAsText(f);}
function sZ(){const w=$('zw');if(!selZ.length){w.style.display='none';return;}w.style.display='block';$('zcnt').textContent=selZ.length+' ZIP(s)';const mx=40;$('zp').innerHTML=selZ.slice(0,mx).map(z=>`<div class="pill">${z}<span class="x" onclick="rZ('${z}')">×</span></div>`).join('')+(selZ.length>mx?`<div class="pill" style="opacity:.5">+${selZ.length-mx}</div>`:'');}
function rZ(z){selZ=selZ.filter(x=>x!==z);sZ();}function clearZ(){selZ=[];sZ();$('zipIn').value='';}

function dR(){const lat=+$('rLat').value,lng=+$('rLng').value;if(isNaN(lat)||isNaN(lng))return;const mi=+$('rMi').value||25,m=$('rU').value==='miles'?mi*1609.34:mi*1000;if(rC)map.removeLayer(rC);if(rM)map.removeLayer(rM);rC=L.circle([lat,lng],{radius:m,color:'#3b82f6',fillColor:'#3b82f6',fillOpacity:.1,weight:2,dashArray:'6 4'}).addTo(map);rM=L.circleMarker([lat,lng],{radius:6,color:'#3b82f6',fillColor:'#fff',fillOpacity:1,weight:2}).addTo(map);map.fitBounds(rC.getBounds(),{padding:[30,30]});}

async function radZ(){
  const lat=+$('rLat').value,lng=+$('rLng').value;
  if(isNaN(lat)||isNaN(lng)){lg('Set center first.','er');return[];}
  const mi=+$('rMi').value||25,km=$('rU').value==='miles'?mi*1.60934:mi;
  lg('Querying TIGERweb for ZCTAs…');
  try{
    const dLat=km/111.32,dLng=km/(111.32*Math.cos(lat*Math.PI/180));
    const env=JSON.stringify({xmin:lng-dLng,ymin:lat-dLat,xmax:lng+dLng,ymax:lat+dLat,spatialReference:{wkid:4326}});
    const url=`https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/PUMA_TAD_TAZ_UGA_ZCTA/MapServer/11/query?where=1%3D1&geometry=${encodeURIComponent(env)}&geometryType=esriGeometryEnvelope&inSR=4326&spatialRel=esriSpatialRelIntersects&outFields=GEOID,CENTLAT,CENTLON&returnGeometry=false&resultRecordCount=5000&f=json`;
    const resp=await fetch(url);
    if(!resp.ok){const t=await resp.text();lg(`TIGERweb HTTP ${resp.status}: ${t.substring(0,100)}`,'er');throw new Error('HTTP '+resp.status);}
    const data=await resp.json();
    if(data.error){lg(`TIGERweb error: ${JSON.stringify(data.error).substring(0,120)}`,'er');throw new Error(data.error.message||'Unknown');}
    if(!data.features||!data.features.length){lg('No ZCTAs in bounding box. Try larger radius.','er');return[];}
    const result=[];
    data.features.forEach(f=>{const a=f.attributes,code=a.GEOID,clat=parseFloat(a.CENTLAT),clon=parseFloat(a.CENTLON);if(!isNaN(clat)&&!isNaN(clon)){if(hv(lat,lng,clat,clon)<=km)result.push(code);}else result.push(code);});
    lg(`${result.length} ZCTAs within ${mi} ${$('rU').value}`,'ok');return result;
  }catch(e){lg('Radius err: '+e.message,'er');return[];}
}
function hv(a,b,c,d){const R=6371,r=x=>x*Math.PI/180,dl=r(c-a),dn=r(d-b);return R*2*Math.atan2(Math.sqrt(Math.sin(dl/2)**2+Math.cos(r(a))*Math.cos(r(c))*Math.sin(dn/2)**2),Math.sqrt(1-(Math.sin(dl/2)**2+Math.cos(r(a))*Math.cos(r(c))*Math.sin(dn/2)**2)));}

async function fC(zips){
  const yr=$('cYR').value,ds=$('cDS').value,bsz=40,zb=[];
  for(let i=0;i<zips.length;i+=bsz)zb.push(zips.slice(i,i+bsz));
  const tot=zb.length*VGS.length;let dn=0;
  lg(`Census: ${tot} requests…`);sL(true,'Fetching Census data…',`0/${tot}`);M={};
  for(let b=0;b<zb.length;b++){const zStr=zb[b].join(',');
    for(let g=0;g<VGS.length;g++){const vStr=VGS[g].join(',');
      const url=`https://api.census.gov/data/${yr}/acs/${ds}?get=NAME,${vStr}&for=zip%20code%20tabulation%20area:${zStr}&key=${KEY}`;
      try{const r=await fetch(url);dn++;uL(`${dn}/${tot}`);if(!r.ok){lg(`Fail b${b+1}g${g+1}: ${r.status}`,'er');continue;}const d=await r.json(),h=d[0],zi=h.indexOf('zip code tabulation area');for(let i=1;i<d.length;i++){const z=d[i][zi];if(!M[z])M[z]={};h.forEach((k,j)=>{if(k!=='NAME'&&k!=='zip code tabulation area')M[z][k]=d[i][j];});}await slp(120);}catch(e){dn++;lg(`Err: ${e.message}`,'er');}
  }}const n=Object.keys(M).length;lg(`${n}/${zips.length} matched`,n>0?'ok':'er');
}

async function go(){
  const t=aT();if(t==='paste')selZ=pZ($('zipIn').value);else if(t==='radius')selZ=await radZ();else if(t==='state')selZ=await stateZ();else if(t==='dma')selZ=await dmaZ();
  sZ();if(!selZ.length){lg('No ZIPs.','er');return;}
  $('goBtn').disabled=true;try{await fC(selZ);if(!Object.keys(M).length){lg('No data.','er');sL(false);$('goBtn').disabled=false;return;}render();sL(false);lg('Done!','ok');}catch(e){lg(e.message,'er');sL(false);}$('goBtn').disabled=false;
}

// ═══════════════════════════════════════════════════
// MAP — fetch real polygon geometry for matched ZIPs
// ═══════════════════════════════════════════════════
let zctaLayer=null;
const TIGER_GEO='https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/PUMA_TAD_TAZ_UGA_ZCTA/MapServer/11/query';

async function showMapBounds(){
  // Clear any previous layer
  if(zctaLayer){map.removeLayer(zctaLayer);zctaLayer=null;}
  $('mapLegend').style.display='none';

  const matched=Object.keys(M);
  if(!matched.length)return;

  lg(`Fetching polygon boundaries for ${matched.length} ZIP(s)…`);
  sL(true,'Loading ZIP boundaries…',`0 / ${matched.length}`);

  // Batch into groups of 50 to stay within URL length limits
  const BSZ=50, allFeatures=[];
  const batches=[];
  for(let i=0;i<matched.length;i+=BSZ)batches.push(matched.slice(i,i+BSZ));

  for(let bi=0;bi<batches.length;bi++){
    const batch=batches[bi];
    const whereClause=`GEOID IN (${batch.map(z=>`'${z}'`).join(',')})`;
    const url=`${TIGER_GEO}?where=${encodeURIComponent(whereClause)}`+
      `&outFields=GEOID&returnGeometry=true`+
      `&geometryPrecision=4`+          // fewer decimal places → smaller payload
      `&maxAllowableOffset=0.001`+      // simplify polygons ~100m tolerance
      `&resultRecordCount=500&f=geojson`;
    try{
      const r=await fetch(url);
      if(!r.ok){lg(`Boundary batch ${bi+1} HTTP ${r.status}`,'er');continue;}
      const gj=await r.json();
      if(gj.features)allFeatures.push(...gj.features);
      uL(`${Math.min((bi+1)*BSZ,matched.length)} / ${matched.length}`);
    }catch(e){lg(`Boundary err batch ${bi+1}: ${e.message}`,'er');}
  }

  sL(false);

  if(!allFeatures.length){
    lg('No boundary geometry returned — check TIGERweb availability.','er');
    return;
  }

  // Build GeoJSON FeatureCollection and add to map
  const geoData={type:'FeatureCollection',features:allFeatures};

  zctaLayer=L.geoJSON(geoData,{
    style:()=>({
      color:'#3b82f6',        // border: brand blue
      weight:1.8,
      opacity:0.9,
      fillColor:'#3b82f6',
      fillOpacity:0.13,
      dashArray:null
    }),
    onEachFeature:(feature,layer)=>{
      const zip=feature.properties&&feature.properties.GEOID;
      if(!zip)return;
      const d=M[zip]||{};
      const pop=parseInt(d.B01003_001E)||0;
      const hh=parseInt(d.B11001_001E)||0;
      const inc=parseInt(d.B19013_001E)||0;
      const wfh=parseInt(d.B08301_021E)||0;
      const cmT=parseInt(d.B08301_001E)||0;
      const wfhStr=cmT>0?((wfh/cmT)*100).toFixed(1)+'%':'—';

      layer.bindTooltip(
        `<div style="font-weight:700;font-size:13px;margin-bottom:4px;color:#3b82f6">${zip}</div>`+
        `<div>Pop: <strong>${pop.toLocaleString()}</strong></div>`+
        `<div>HH: <strong>${hh.toLocaleString()}</strong></div>`+
        `<div>Med. Income: <strong>${inc>0?'$'+inc.toLocaleString():'—'}</strong></div>`+
        `<div>% WFH: <strong>${wfhStr}</strong></div>`,
        {sticky:true,className:'zcta-tip',offset:[12,0]}
      );

      // Highlight on hover
      layer.on('mouseover',function(){
        this.setStyle({fillOpacity:0.35,weight:2.5,color:'#06b6d4'});
        this.bringToFront();
      });
      layer.on('mouseout',function(){
        zctaLayer.resetStyle(this);
      });
    }
  }).addTo(map);

  // Fit map to the loaded polygons
  try{map.fitBounds(zctaLayer.getBounds(),{padding:[40,40],maxZoom:12});}catch(e){}

  $('mapLegend').style.display='block';
  lg(`${allFeatures.length} ZIP boundaries rendered`,'ok');
}

// ═══ RENDER ═══
function render(){
  const zips=Object.keys(M);
  const v=(z,k)=>{const x=parseInt(M[z][k]);return isNaN(x)||x<0?0:x;},vf=(z,k)=>{const x=parseFloat(M[z][k]);return isNaN(x)||x<0?0:x;};
  let tP=0,tM=0,tF=0,tH=0,fH=0,nH=0,iW=0,iC=0,hS=0,hC=0;
  const age={'0-4':0,'5-9':0,'10-14':0,'15-17':0,'18-24':0,'25-34':0,'35-44':0,'45-54':0,'55-64':0,'65-74':0,'75-84':0,'85+':0};
  const mAge=new Array(12).fill(0),fAge=new Array(12).fill(0);
  const inc=new Array(16).fill(0);const incL=['<$10K','$10-15K','$15-20K','$20-25K','$25-30K','$30-35K','$35-40K','$40-45K','$45-50K','$50-60K','$60-75K','$75-100K','$100-125K','$125-150K','$150-200K','$200K+'];
  let eT=0,eHS=0,eGED=0,eSC=0,eAs=0,eBa=0,eMa=0,ePr=0,eDo=0,lT=0,lS=0,nT=0,nY=0,nN=0,rT=0,rW=0,rB=0,rA=0,rH=0;
  let hhKT=0,hhKY=0,hhKMar=0,hhKSM=0,hhKSF=0;
  let cmT=0,cmCar=0,cmPool=0,cmTrans=0,cmWalk=0,cmWFH=0;
  let pvT=0,pvY=0,empT=0,empLF=0,empUn=0;
  const rows=[];
  zips.forEach(z=>{
    const p=v(z,'B01003_001E'),m=v(z,'B01001_002E'),f=v(z,'B01001_026E'),h=v(z,'B11001_001E'),fm=v(z,'B11001_002E'),mi=vf(z,'B19013_001E'),hs=vf(z,'B25010_001E');
    tP+=p;tM+=m;tF+=f;tH+=h;fH+=fm;if(mi>0&&h>0){iW+=mi*h;iC+=h;}if(hs>0){hS+=hs*h;hC+=h;}
    const ma=[],fa=[];for(let i=3;i<=25;i++)ma.push(v(z,`B01001_${String(i).padStart(3,'0')}E`));for(let i=27;i<=49;i++)fa.push(v(z,`B01001_${String(i).padStart(3,'0')}E`));
    age['0-4']+=ma[0]+fa[0];age['5-9']+=ma[1]+fa[1];age['10-14']+=ma[2]+fa[2];age['15-17']+=ma[3]+fa[3];age['18-24']+=ma[4]+ma[5]+ma[6]+ma[7]+fa[4]+fa[5]+fa[6]+fa[7];age['25-34']+=ma[8]+ma[9]+fa[8]+fa[9];age['35-44']+=ma[10]+ma[11]+fa[10]+fa[11];age['45-54']+=ma[12]+ma[13]+fa[12]+fa[13];age['55-64']+=ma[14]+ma[15]+ma[16]+fa[14]+fa[15]+fa[16];age['65-74']+=ma[17]+ma[18]+ma[19]+fa[17]+fa[18]+fa[19];age['75-84']+=ma[20]+ma[21]+fa[20]+fa[21];age['85+']+=ma[22]+fa[22];
    mAge[0]+=ma[0];mAge[1]+=ma[1];mAge[2]+=ma[2];mAge[3]+=ma[3];mAge[4]+=ma[4]+ma[5]+ma[6]+ma[7];mAge[5]+=ma[8]+ma[9];mAge[6]+=ma[10]+ma[11];mAge[7]+=ma[12]+ma[13];mAge[8]+=ma[14]+ma[15]+ma[16];mAge[9]+=ma[17]+ma[18]+ma[19];mAge[10]+=ma[20]+ma[21];mAge[11]+=ma[22];
    fAge[0]+=fa[0];fAge[1]+=fa[1];fAge[2]+=fa[2];fAge[3]+=fa[3];fAge[4]+=fa[4]+fa[5]+fa[6]+fa[7];fAge[5]+=fa[8]+fa[9];fAge[6]+=fa[10]+fa[11];fAge[7]+=fa[12]+fa[13];fAge[8]+=fa[14]+fa[15]+fa[16];fAge[9]+=fa[17]+fa[18]+fa[19];fAge[10]+=fa[20]+fa[21];fAge[11]+=fa[22];
    for(let i=0;i<16;i++)inc[i]+=v(z,`B19001_${String(i+2).padStart(3,'0')}E`);
    const et=v(z,'B15003_001E');eT+=et;eHS+=v(z,'B15003_017E');eGED+=v(z,'B15003_018E');eSC+=v(z,'B15003_019E')+v(z,'B15003_020E');eAs+=v(z,'B15003_021E');eBa+=v(z,'B15003_022E');eMa+=v(z,'B15003_023E');ePr+=v(z,'B15003_024E');eDo+=v(z,'B15003_025E');
    const lt=v(z,'B16001_001E'),ls=v(z,'B16001_003E');lT+=lt;lS+=ls;
    const nt=v(z,'B28002_001E'),ny=v(z,'B28002_002E'),nn=v(z,'B28002_013E');nT+=nt;nY+=ny;nN+=nn;
    const rt=v(z,'B03002_001E'),rh=v(z,'B03002_012E');rT+=rt;rW+=v(z,'B03002_003E');rB+=v(z,'B03002_004E');rA+=v(z,'B03002_006E');rH+=rh;
    const hkt=v(z,'B11005_001E'),hky=v(z,'B11005_002E');hhKT+=hkt;hhKY+=hky;hhKMar+=v(z,'B11005_003E');hhKSM+=v(z,'B11005_005E');hhKSF+=v(z,'B11005_007E');
    const ct=v(z,'B08301_001E'),ccar=v(z,'B08301_003E'),cpool=v(z,'B08301_004E'),ctrans=v(z,'B08301_010E'),cwalk=v(z,'B08301_019E'),cwfh=v(z,'B08301_021E');
    cmT+=ct;cmCar+=ccar;cmPool+=cpool;cmTrans+=ctrans;cmWalk+=cwalk;cmWFH+=cwfh;
    const pt=v(z,'B17001_001E'),py=v(z,'B17001_002E');pvT+=pt;pvY+=py;
    const ept=v(z,'B23025_001E'),elf=v(z,'B23025_002E'),eun=v(z,'B23025_005E');empT+=ept;empLF+=elf;empUn+=eun;
    const wfhP=ct>0?((cwfh/ct)*100).toFixed(1):'—';
    const povP=pt>0?((py/pt)*100).toFixed(1):'—';
    rows.push({z,p,h,hs:hs>0?hs.toFixed(1):'—',mi,fP:p>0?((f/p)*100).toFixed(1):'—',hP:rt>0?((rh/rt)*100).toFixed(1):'—',bP:et>0?(((v(z,'B15003_022E')+v(z,'B15003_023E')+v(z,'B15003_024E')+v(z,'B15003_025E'))/et)*100).toFixed(1):'—',wfhP,povP,nP:nt>0?((ny/nt)*100).toFixed(1):'—'});
  });
  const wm=iC>0?iW/iC:0,ah=hC>0?(hS/hC).toFixed(2):'—';
  $('k1').textContent=tP.toLocaleString();$('k1s').textContent=tH.toLocaleString()+' HH';$('k2').textContent='$'+Math.round(wm).toLocaleString();$('k3').textContent=zips.length;$('k3s').textContent=`of ${selZ.length}`;$('k4').textContent=ah;$('k4s').textContent=tH.toLocaleString()+' total HH';

  Object.values(CH).forEach(c=>c&&c.destroy());CH={};incSel.clear();ageSel.clear();eduSel.clear();$('incS').classList.remove('vis');$('ageS').classList.remove('vis');$('eduS').classList.remove('vis');
  const ax={color:'#556380',font:{size:9,family:'Space Mono'}},gr={color:'rgba(42,53,80,0.3)'};

  const iBg=gd(16,'#3b82f6','#06b6d4'),iBd=iBg.map(c=>c.replace('0.85','0.25'));
  CH.inc=new Chart($('chI'),{type:'bar',data:{labels:incL,datasets:[{data:inc,backgroundColor:iBg.slice(),borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>{const t=inc.reduce((a,b)=>a+b,0);return c.raw.toLocaleString()+' ('+(t?((c.raw/t)*100).toFixed(1):0)+'%)';}}}},scales:{x:{ticks:{...ax,maxRotation:55},grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}},onClick:(e,el)=>{if(!el.length)return;const i=el[0].index;incSel.has(i)?incSel.delete(i):incSel.add(i);uSC('inc',inc,iBg,iBd,incL,'incS','HH');}}});

  const aV=Object.values(age),aK=Object.keys(age),aBg=gd(12,'#8b5cf6','#3b82f6'),aBd=aBg.map(c=>c.replace('0.85','0.25'));
  CH.age=new Chart($('chA'),{type:'bar',data:{labels:aK,datasets:[{data:aV,backgroundColor:aBg.slice(),borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()+' ('+(tP?((c.raw/tP)*100).toFixed(1):0)+'%)'}}},scales:{x:{ticks:ax,grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}},onClick:(e,el)=>{if(!el.length)return;const i=el[0].index;ageSel.has(i)?ageSel.delete(i):ageSel.add(i);uSC('age',aV,aBg,aBd,aK,'ageS','people');}}});

  CH.gen=new Chart($('chG'),{type:'doughnut',data:{labels:['Male','Female'],datasets:[{data:[tM,tF],backgroundColor:['#3b82f6','#f43f5e'],borderWidth:0,cutout:'65%'}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>{const t=tM+tF;return c.label+': '+c.raw.toLocaleString()+' ('+(t?((c.raw/t)*100).toFixed(1):0)+'%)';}}}}}}); 
  CH.race=new Chart($('chR'),{type:'doughnut',data:{labels:['White','Black','Asian','Hispanic','Other'],datasets:[{data:[rW,rB,rA,rH,Math.max(0,rT-rW-rB-rA-rH)],backgroundColor:['#8b5cf6','#f59e0b','#06b6d4','#f43f5e','#556380'],borderWidth:0,cutout:'55%'}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'bottom',labels:{color:'#8896b3',font:{size:10},padding:10,boxWidth:10}},tooltip:{callbacks:{label:c=>c.label+': '+c.raw.toLocaleString()+' ('+(rT?((c.raw/rT)*100).toFixed(1):0)+'%)'}}}}});
  CH.ga=new Chart($('chGA'),{type:'bar',data:{labels:aK,datasets:[{label:'Male',data:mAge,backgroundColor:'rgba(59,130,246,0.75)',borderRadius:4,borderSkipped:false},{label:'Female',data:fAge,backgroundColor:'rgba(244,63,94,0.75)',borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'top',labels:{color:'#8896b3',font:{size:10},padding:12,boxWidth:12}},tooltip:{callbacks:{label:c=>{const t=c.dataset.label;const total=c.dataset.data.reduce((a,b)=>a+b,0);return t+': '+c.raw.toLocaleString()+' ('+(total?((c.raw/total)*100).toFixed(1):0)+'%)';}}}},scales:{x:{ticks:ax,grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}}}});

  const eNo=Math.max(0,eT-eHS-eGED-eSC-eAs-eBa-eMa-ePr-eDo);
  const eduLabels=['< HS','HS Diploma','GED','Some College','Associate','Bachelor','Master','Professional','Doctorate'];
  const eduData=[eNo,eHS,eGED,eSC,eAs,eBa,eMa,ePr,eDo];
  const eBg=gd(9,'#10b981','#06b6d4'),eBd=eBg.map(c=>c.replace('0.85','0.25'));
  CH.edu=new Chart($('chE'),{type:'bar',data:{labels:eduLabels,datasets:[{data:eduData,backgroundColor:eBg.slice(),borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()+' ('+(eT?((c.raw/eT)*100).toFixed(1):0)+'%)'}}},scales:{x:{ticks:{...ax,maxRotation:45},grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}},onClick:(e,el)=>{if(!el.length)return;const i=el[0].index;eduSel.has(i)?eduSel.delete(i):eduSel.add(i);uSC('edu',eduData,eBg,eBd,eduLabels,'eduS','people');}}});
  CH.net=new Chart($('chN'),{type:'doughnut',data:{labels:['Internet','No Internet'],datasets:[{data:[nY,nN],backgroundColor:['#3b82f6','#f43f5e'],borderWidth:0,cutout:'60%'}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'bottom',labels:{color:'#8896b3',font:{size:10},padding:12,boxWidth:10}},tooltip:{callbacks:{label:c=>c.label+': '+c.raw.toLocaleString()+' ('+(nT?((c.raw/nT)*100).toFixed(1):0)+'%)'}}}}});
  const hR2=rows.map(r=>{const z=r.z,rt=v(z,'B03002_001E'),rh=v(z,'B03002_012E');return{z,pct:rt>0?((rh/rt)*100):0};}).filter(r=>r.pct>0).sort((a,b)=>b.pct-a.pct).slice(0,30);
  CH.lang=new Chart($('chL'),{type:'bar',data:{labels:hR2.map(r=>r.z),datasets:[{label:'% Hispanic/Latino',data:hR2.map(r=>+r.pct.toFixed(1)),backgroundColor:'rgba(244,63,94,0.7)',borderRadius:3,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toFixed(1)+'% Hispanic/Latino'}}},scales:{x:{ticks:{...ax,maxRotation:60},grid:{display:false}},y:{ticks:{...ax,callback:v=>v+'%'},grid:gr}}}});

  const kidU5=mAge[0]+fAge[0],kid59=mAge[1]+fAge[1],kid1014=mAge[2]+fAge[2],kid1517=mAge[3]+fAge[3];
  const kidU10=kidU5+kid59,kidU18=kidU5+kid59+kid1014+kid1517;
  $('kidU5').textContent=kidU5.toLocaleString();$('kidU10').textContent=kidU10.toLocaleString();
  $('kidU18').textContent=kidU18.toLocaleString();$('kidPct').textContent=tP>0?((kidU18/tP)*100).toFixed(1)+'%':'—';
  CH.kid=new Chart($('chKid'),{type:'bar',data:{labels:['Under 5','5–9','10–14','15–17'],datasets:[{label:'Children',data:[kidU5,kid59,kid1014,kid1517],backgroundColor:['#f59e0b','#3b82f6','#8b5cf6','#10b981'],borderRadius:6,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()+' ('+(kidU18>0?((c.raw/kidU18)*100).toFixed(1):0)+'% of under-18)'}}},scales:{x:{ticks:ax,grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}}}});
  $('hhKids').textContent=hhKY.toLocaleString();$('hhKidPct').textContent=hhKT>0?((hhKY/hhKT)*100).toFixed(1)+'%':'—';
  const hhNoKid=Math.max(0,hhKT-hhKY);
  CH.hhk=new Chart($('chHHK'),{type:'doughnut',data:{labels:['HH w/ Children','HH w/o Children'],datasets:[{data:[hhKY,hhNoKid],backgroundColor:['#f59e0b','rgba(85,99,128,0.5)'],borderWidth:0,cutout:'60%'}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'bottom',labels:{color:'#8896b3',font:{size:10},padding:10,boxWidth:10}},tooltip:{callbacks:{label:c=>c.label+': '+c.raw.toLocaleString()+' ('+(hhKT>0?((c.raw/hhKT)*100).toFixed(1):0)+'%)'}}}}});

  const cmOther=Math.max(0,cmT-cmCar-cmPool-cmTrans-cmWalk-cmWFH);
  $('wfhPct').textContent=cmT>0?((cmWFH/cmT)*100).toFixed(1)+'%':'—';
  $('wfhCnt').textContent=cmWFH.toLocaleString();
  $('transitPct').textContent=cmT>0?((cmTrans/cmT)*100).toFixed(1)+'%':'—';
  CH.com=new Chart($('chCom'),{type:'bar',data:{labels:['Drove Alone','Carpooled','Public Transit','Walked','Work From Home','Other'],datasets:[{data:[cmCar,cmPool,cmTrans,cmWalk,cmWFH,cmOther],backgroundColor:['rgba(85,99,128,0.6)','rgba(139,92,246,0.7)','rgba(59,130,246,0.7)','rgba(16,185,129,0.7)','rgba(245,158,11,0.85)','rgba(85,99,128,0.4)'],borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()+' ('+(cmT>0?((c.raw/cmT)*100).toFixed(1):0)+'%)'}}},scales:{x:{ticks:ax,grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}}}});

  $('povPct').textContent=pvT>0?((pvY/pvT)*100).toFixed(1)+'%':'—';
  $('empPct').textContent=empT>0?((empLF/empT)*100).toFixed(1)+'%':'—';
  $('unePct').textContent=empLF>0?((empUn/empLF)*100).toFixed(1)+'%':'—';
  CH.pov=new Chart($('chPov'),{type:'bar',data:{labels:['In Labor Force','Employed','Unemployed','Below Poverty'],datasets:[{data:[empLF,empLF-empUn,empUn,pvY],backgroundColor:['rgba(59,130,246,0.7)','rgba(16,185,129,0.7)','rgba(244,63,94,0.7)','rgba(245,158,11,0.7)'],borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()}}},scales:{x:{ticks:ax,grid:{display:false}},y:{ticks:{...ax,callback:v=>v>=1e3?(v/1e3)+'K':v},grid:gr}}}});

  // Trigger polygon map (async, non-blocking)
  showMapBounds();

  const adHH=Math.round(tH*TV.adPct),nonHH=Math.round(tH*TV.nonAdPct);
  $('tvAd').textContent=adHH.toLocaleString();$('tvNon').textContent=nonHH.toLocaleString();
  const allP=[...PLAT].sort((a,b)=>b.p-a.p).map(p=>({n:p.n,v:Math.round(tH*p.p/100),t:p.t,p:p.p}));
  const tCols={FAST:'rgba(245,158,11,0.8)',SVOD:'rgba(59,130,246,0.8)',vMVPD:'rgba(16,185,129,0.8)',SPORTS:'rgba(244,63,94,0.8)',OEM:'rgba(6,182,212,0.8)'};
  CH.allP=new Chart($('chALL'),{type:'bar',data:{labels:allP.map(p=>p.n),datasets:[{data:allP.map(p=>p.v),backgroundColor:allP.map(p=>tCols[p.t]||'#556380'),borderRadius:3,borderSkipped:false}]},options:{indexAxis:'y',responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>{const pl=allP[c.dataIndex];return pl.v.toLocaleString()+' est. HH | '+pl.p+'% nat\'l | '+pl.t;}}}},scales:{x:{ticks:{...ax,callback:v=>ab(v)},grid:gr},y:{ticks:{color:'#8896b3',font:{size:9,family:'DM Sans'}},grid:{display:false}}}}});
  _tvData=allP;
  const tvTb=$('tvTbody');tvTb.innerHTML='';
  allP.forEach(p=>{const tr=document.createElement('tr');tr.innerHTML=`<td class="mn">${p.n}</td><td class="mn">${p.t}</td><td class="mn">${p.p}%</td><td class="mn">${p.v.toLocaleString()}</td>`;tvTb.appendChild(tr);});

  const pop18plus=tP-kidU5-kid59-kid1014-kid1517;
  let totalAudioListeners=0,totalAdListeners=0;
  const audLabels=[],audReach=[],audAd=[],audCols=[];
  const audColors=['#1DB954','#00A0EE','#C6002B','#00A8E1','#FF0000','#FC3C44','#2D72D2','#1C1C1C'];
  AUDIO.forEach((a,i)=>{const listeners=Math.round(pop18plus*a.reach/100);const adListeners=Math.round(listeners*a.adPct/100);audLabels.push(a.n);audReach.push(listeners);audAd.push(adListeners);audCols.push(audColors[i]||'#556380');totalAudioListeners+=listeners;totalAdListeners+=adListeners;});
  const audDedup=Math.min(Math.round(pop18plus*0.68),totalAudioListeners);
  const audAdDedup=Math.round(audDedup*0.72);
  $('auTotal').textContent=audDedup.toLocaleString();$('auAdPct').textContent='72%';$('auAdHH').textContent=audAdDedup.toLocaleString();$('auPct18').textContent=pop18plus>0?((audDedup/pop18plus)*100).toFixed(0)+'%':'—';
  CH.aud=new Chart($('chAud'),{type:'bar',data:{labels:audLabels,datasets:[{label:'Total Listeners',data:audReach,backgroundColor:audCols.map(c=>c+'CC'),borderRadius:4,borderSkipped:false},{label:'Ad-Supported',data:audAd,backgroundColor:audCols.map(c=>c+'66'),borderRadius:4,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'top',labels:{color:'#8896b3',font:{size:10},padding:10,boxWidth:10}},tooltip:{callbacks:{label:c=>c.dataset.label+': '+c.raw.toLocaleString()}}},scales:{x:{ticks:{color:'#8896b3',font:{size:10,family:'DM Sans'}},grid:{display:false}},y:{ticks:{color:'#556380',font:{size:9,family:'Space Mono'},callback:v=>v>=1e3?(v/1e3)+'K':v},grid:{color:'rgba(42,53,80,0.3)'}}}}});

  const ratio=iC>0?(iW/iC)/NATMED:1,adj=Math.max(.5,Math.min(2,ratio));
  $('b1').textContent='$'+Math.round(BLS.total*adj).toLocaleString();$('b2').textContent='$'+Math.round(BLS.ent*adj).toLocaleString();$('b3').textContent='$'+Math.round(BLS.food*adj).toLocaleString();$('b4').textContent='$'+Math.round(BLS.trans*adj).toLocaleString();$('b5').textContent='$'+Math.round(BLS.hlth*adj).toLocaleString();$('b6').textContent='$'+Math.round(BLS.app*adj).toLocaleString();
  const bCat=['Housing','Transportation','Food','Healthcare','Entertainment','Apparel'];
  const bMkt=[BLS.hous,BLS.trans,BLS.food,BLS.hlth,BLS.ent,BLS.app].map(x=>Math.round(x*adj));
  const bNat=[BLS.hous,BLS.trans,BLS.food,BLS.hlth,BLS.ent,BLS.app];
  CH.bls=new Chart($('chB'),{type:'bar',data:{labels:bCat,datasets:[{label:'Your Market (per HH)',data:bMkt,backgroundColor:'rgba(59,130,246,0.8)',borderRadius:6,borderSkipped:false},{label:'National Avg (per HH)',data:bNat,backgroundColor:'rgba(85,99,128,0.5)',borderRadius:6,borderSkipped:false}]},options:{indexAxis:'y',responsive:true,maintainAspectRatio:false,plugins:{legend:{display:true,position:'top',labels:{color:'#8896b3',font:{size:10},padding:12,boxWidth:12}},tooltip:{callbacks:{label:c=>'$'+c.raw.toLocaleString()}}},scales:{x:{ticks:{...ax,callback:v=>'$'+ab(v)},grid:gr},y:{ticks:{color:'#8896b3',font:{size:11,family:'DM Sans'}},grid:{display:false}}}}});

  const tb=$('tbody');tb.innerHTML='';window._rows=rows;window._sortCol=-1;window._sortAsc=true;
  rows.sort((a,b)=>b.p-a.p).forEach(r=>{const tr=document.createElement('tr');tr.innerHTML=`<td class="mn">${r.z}</td><td class="mn">${r.p.toLocaleString()}</td><td class="mn">${r.h.toLocaleString()}</td><td class="mn">${r.hs}</td><td class="mn">${r.mi>0?'$'+Math.round(r.mi).toLocaleString():'—'}</td><td class="mn">${r.fP}%</td><td class="mn">${r.hP}%</td><td class="mn">${r.bP}%</td><td class="mn">${r.wfhP}%</td><td class="mn">${r.povP}%</td><td class="mn">${r.nP}%</td>`;tb.appendChild(tr);});
  $('rcHH').value=tH;$('rpMktHH').textContent=tH.toLocaleString();
  calcStreamingModel(rows,tH);renderStreamingModel();initPlatPicker();
  setTimeout(()=>{calcReach();calcBudget();},100);
  $('zipFilter').oninput=function(){const q=this.value.toLowerCase();const trs=tb.querySelectorAll('tr');trs.forEach(tr=>{tr.style.display=tr.cells[0].textContent.includes(q)?'':'none';});};
  $('es').style.display='none';$('res').style.display='block';
}

function uSC(key,data,bg,bgD,labels,elId,unit){const ch=CH[key],sel=key==='inc'?incSel:key==='age'?ageSel:eduSel,ds=ch.data.datasets[0];
  if(!sel.size){ds.backgroundColor=bg.slice();$(elId).classList.remove('vis');}
  else{ds.backgroundColor=data.map((_,i)=>sel.has(i)?bg[i]:bgD[i]);let t=0;const sl=[];sel.forEach(i=>{t+=data[i];sl.push(labels[i]);});const gt=data.reduce((a,b)=>a+b,0);$(elId).innerHTML=`<strong>Selected: ${t.toLocaleString()} ${unit}</strong> (${gt?((t/gt)*100).toFixed(1):0}%) — ${sl.join(', ')}`;$(elId).classList.add('vis');}ch.update();}

function gd(n,c1,c2){const s=hR(c1),e=hR(c2);return Array.from({length:n},(_,i)=>{const t=n>1?i/(n-1):0;return`rgba(${Math.round(s.r+(e.r-s.r)*t)},${Math.round(s.g+(e.g-s.g)*t)},${Math.round(s.b+(e.b-s.b)*t)},0.85)`;});}
function hR(h){h=h.replace('#','');return{r:parseInt(h.substr(0,2),16),g:parseInt(h.substr(2,2),16),b:parseInt(h.substr(4,2),16)};}
function ab(n){return n>=1e9?(n/1e9).toFixed(1)+'B':n>=1e6?(n/1e6).toFixed(1)+'M':n>=1e3?(n/1e3).toFixed(1)+'K':n.toLocaleString();}
function slp(ms){return new Promise(r=>setTimeout(r,ms));}
function lg(m,t=''){const el=$('slog'),ts=new Date().toLocaleTimeString('en-US',{hour12:false,hour:'2-digit',minute:'2-digit',second:'2-digit'}),d=document.createElement('div');d.className='sm '+(t==='er'?'er':t==='ok'?'ok':'');d.innerHTML=`<span class="ts">${ts}</span> ${m}`;el.appendChild(d);el.scrollTop=el.scrollHeight;}
function sL(on,t,d){$('ov').classList.toggle('on',on);if(t)$('ltx').textContent=t;if(d)$('ldx').textContent=d;}
function uL(d){$('ldx').textContent=d;}
function expCSV(){const z=Object.keys(M);if(!z.length)return;const vs=[...new Set(z.flatMap(x=>Object.keys(M[x])))];let c='ZIP,'+vs.join(',')+'\n';z.forEach(x=>{c+=x+','+vs.map(k=>M[x][k]||'').join(',')+'\n';});dl(c,'market_export.csv','text/csv');}
function expJSON(){const z=Object.keys(M);if(!z.length)return;dl(JSON.stringify(z.map(x=>({zip:x,...M[x]})),null,2),'market_export.json','application/json');}
function dl(c,n,t){const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([c],{type:t}));a.download=n;document.body.appendChild(a);a.click();document.body.removeChild(a);}

function sortTbl(col){
  if(!window._rows||!window._rows.length)return;
  const keys=['z','p','h','hs','mi','fP','hP','bP','wfhP','povP','nP'];
  const key=keys[col];if(!key)return;
  if(window._sortCol===col)window._sortAsc=!window._sortAsc;else{window._sortCol=col;window._sortAsc=col===0?true:false;}
  const asc=window._sortAsc;
  const rows=[...window._rows].sort((a,b)=>{let va=a[key],vb=b[key];if(typeof va==='string'){va=va==='—'?-1:parseFloat(va)||0;}if(typeof vb==='string'){vb=vb==='—'?-1:parseFloat(vb)||0;}return asc?va-vb:vb-va;});
  const tb=$('tbody');tb.innerHTML='';
  rows.forEach(r=>{const tr=document.createElement('tr');tr.innerHTML=`<td class="mn">${r.z}</td><td class="mn">${r.p.toLocaleString()}</td><td class="mn">${r.h.toLocaleString()}</td><td class="mn">${r.hs}</td><td class="mn">${r.mi>0?'$'+Math.round(r.mi).toLocaleString():'—'}</td><td class="mn">${r.fP}%</td><td class="mn">${r.hP}%</td><td class="mn">${r.bP}%</td><td class="mn">${r.wfhP}%</td><td class="mn">${r.povP}%</td><td class="mn">${r.nP}%</td>`;tb.appendChild(tr);});
}

let _tvData=[];
function expTV(fmt){
  if(!_tvData.length){lg('Run analysis first.','er');return;}
  if(fmt==='csv'){let c='Platform,Type,National %,Est. Local HH\n';_tvData.forEach(p=>{c+=`"${p.n}",${p.t},${p.p}%,${p.v}\n`;});dl(c,'streaming_platforms.csv','text/csv');}
  else{dl(JSON.stringify(_tvData,null,2),'streaming_platforms.json','application/json');}
}

let _mktHH=0,_mktAvgApps=0,_mktEligHH=0,_mktHeavyHH=0,_mktAdHH=0;
function calcStreamingModel(rows,tH){
  let wgtSum=0,wgtCnt=0,eligHH=0,heavyHH=0;
  rows.forEach(r=>{
    const hh=r.h,mi=r.mi,netPct=r.nP==='—'?0.85:parseFloat(r.nP)/100;
    if(hh<=0)return;
    const incFactor=mi>0?Math.max(0.5,Math.min(1.5,mi/75149)):0.85;
    const netFactor=0.3+netPct*0.7;
    const apps=5.0*incFactor*netFactor;
    const clampedApps=Math.max(1,Math.min(9,apps));
    wgtSum+=clampedApps*hh;wgtCnt+=hh;
    const eligThisZip=Math.round(hh*netPct);eligHH+=eligThisZip;
    if(clampedApps>=5.5)heavyHH+=Math.round(hh*0.40*netPct);
    else if(clampedApps>=4.0)heavyHH+=Math.round(hh*0.20*netPct);
  });
  _mktHH=tH;_mktAvgApps=wgtCnt>0?wgtSum/wgtCnt:5.0;_mktEligHH=eligHH;_mktHeavyHH=heavyHH;_mktAdHH=Math.round(tH*0.742);
}
function renderStreamingModel(){
  $('smApps').textContent=_mktAvgApps.toFixed(1);$('smElig').textContent=_mktEligHH.toLocaleString();$('smHeavy').textContent=_mktHeavyHH.toLocaleString();$('smAdHH').textContent=_mktAdHH.toLocaleString();
  const light=Math.max(0,_mktEligHH-_mktHeavyHH-Math.round(_mktEligHH*0.3));
  const moderate=Math.round(_mktEligHH*0.3);const noStream=Math.max(0,_mktHH-_mktEligHH);
  CH.sm=new Chart($('chSM'),{type:'bar',data:{labels:['No Streaming (no broadband)','Light (1-2 apps)','Moderate (3-4 apps)','Heavy (5+ apps)'],datasets:[{data:[noStream,light,moderate,_mktHeavyHH],backgroundColor:['rgba(85,99,128,0.5)','rgba(6,182,212,0.6)','rgba(59,130,246,0.7)','rgba(245,158,11,0.85)'],borderRadius:6,borderSkipped:false}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false},tooltip:{callbacks:{label:c=>c.raw.toLocaleString()+' HH ('+((_mktHH>0)?((c.raw/_mktHH)*100).toFixed(1):0)+'%)'}}},scales:{x:{ticks:{color:'#556380',font:{size:10,family:'Space Mono'}},grid:{display:false}},y:{ticks:{color:'#556380',font:{size:9,family:'Space Mono'},callback:v=>v>=1e3?(v/1e3)+'K':v},grid:{color:'rgba(42,53,80,0.3)'}}}}});
}

let _selectedPlats=new Set();
function initPlatPicker(){
  const wrap=$('platPicker');wrap.innerHTML='';_selectedPlats.clear();
  const exclude=['YouTube TV'];
  PLAT.forEach(p=>{
    const btn=document.createElement('button');btn.className='btn btn-s btn-sm';
    const preSelect=!exclude.includes(p.n);
    if(preSelect){_selectedPlats.add(p.n);btn.style.cssText='font-size:10px;padding:4px 10px;transition:.2s;background:rgba(59,130,246,0.3);color:var(--t1);border:1px solid var(--blue);';}
    else{btn.style.cssText='font-size:10px;padding:4px 10px;transition:.2s;';}
    btn.textContent=p.n;btn.dataset.name=p.n;
    btn.onclick=()=>{if(_selectedPlats.has(p.n)){_selectedPlats.delete(p.n);btn.style.background='var(--b2)';btn.style.color='var(--t2)';btn.style.border='1px solid var(--bd)';}else{_selectedPlats.add(p.n);btn.style.background='rgba(59,130,246,0.3)';btn.style.color='var(--t1)';btn.style.border='1px solid var(--blue)';}updatePlatReach();};
    wrap.appendChild(btn);
  });
  updatePlatReach();
}
function updatePlatReach(){
  const hh=_mktHH||0;$('rpPlats').textContent=_selectedPlats.size;
  if(!_selectedPlats.size||!hh){$('rpRaw').textContent='—';$('rpDedup').textContent='—';$('rpPct').textContent='—';return;}
  const localBBRate=hh>0?Math.min(1,_mktEligHH/hh):0.85;
  const streamCeiling=Math.round(hh*localBBRate*0.90);
  let rawReach=0;_selectedPlats.forEach(name=>{const p=PLAT.find(x=>x.n===name);if(p)rawReach+=Math.round(hh*p.p/100);});
  const totalWeight=PLAT.reduce((s,p)=>s+p.p,0);let selWeight=0;_selectedPlats.forEach(name=>{const p=PLAT.find(x=>x.n===name);if(p)selWeight+=p.p;});
  const share=selWeight/totalWeight,avgApps=_mktAvgApps||5.0;
  const pAtLeastOne=1-Math.pow(1-share,avgApps);
  const dedupReach=Math.min(Math.round(streamCeiling*pAtLeastOne),streamCeiling);
  $('rpRaw').textContent=rawReach.toLocaleString();$('rpDedup').textContent=dedupReach.toLocaleString();$('rpPct').textContent=hh>0?((dedupReach/hh)*100).toFixed(1)+'%':'—';
  buildCPMPanel();
}
const DEF_CPM={FAST:33,SVOD:48,vMVPD:38,SPORTS:42};
const GROUP_CPM={FAST:33,vMVPD:38,SVOD:48,SPORTS:42,ALL:39};
function selGroup(group){
  _selectedPlats.clear();
  if(group!=='NONE'){PLAT.forEach(p=>{if(group==='ALL'||(group==='FAST'&&p.t==='FAST')||(group==='vMVPD'&&p.t==='vMVPD')||(group==='SVOD'&&p.t==='SVOD')||(group==='SPORTS'&&p.t==='SPORTS')){_selectedPlats.add(p.n);}});}
  document.querySelectorAll('#platPicker button').forEach(btn=>{const name=btn.dataset.name;if(_selectedPlats.has(name)){btn.style.background='rgba(59,130,246,0.3)';btn.style.color='var(--t1)';btn.style.border='1px solid var(--blue)';}else{btn.style.background='var(--b2)';btn.style.color='var(--t2)';btn.style.border='1px solid var(--bd)';}});
  updatePlatReach();
  if(group!=='NONE'){const preset=GROUP_CPM[group]||39;setTimeout(()=>{document.querySelectorAll('.platCpm').forEach(inp=>{inp.value=preset;});updateCPMCalc();},50);}
}
function buildCPMPanel(){
  const wrap=$('cpmInputs');wrap.innerHTML='';
  PLAT.forEach(p=>{if(!_selectedPlats.has(p.n))return;const div=document.createElement('div');div.style.cssText='display:flex;align-items:center;gap:4px;';div.innerHTML=`<span style="font-size:9px;color:var(--t2);flex:1;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${p.n}</span><span style="font-size:9px;color:var(--t3)">$</span><input type="number" class="platCpm" data-plat="${p.n}" value="${DEF_CPM[p.t]||25}" step="0.5" min="1" style="width:60px;padding:4px 6px;font-size:10px" oninput="updateCPMCalc()">`;wrap.appendChild(div);});
  updateCPMCalc();
}
function updateCPMCalc(){
  const hh=_mktHH||0;if(!_selectedPlats.size||!hh){$('rpWtCPM').textContent='—';$('rpTotalCost').textContent='—';$('rpCostPerHH').textContent='—';return;}
  let totalWeight=0,cpmWeightSum=0;
  document.querySelectorAll('.platCpm').forEach(inp=>{const name=inp.dataset.plat,cpm=+inp.value||25;const p=PLAT.find(x=>x.n===name);if(p){totalWeight+=p.p;cpmWeightSum+=p.p*cpm;}});
  const wtCPM=totalWeight>0?cpmWeightSum/totalWeight:25;
  const dedupStr=$('rpDedup').textContent.replace(/,/g,'');const dedup=parseInt(dedupStr)||0;
  const freq=4,imps=dedup*freq,cost=imps/1000*wtCPM;
  $('rpWtCPM').textContent='$'+wtCPM.toFixed(2);
  $('rpTotalCost').textContent='$'+(cost>=1e6?(cost/1e6).toFixed(1)+'M':cost>=1e3?(cost/1e3).toFixed(1)+'K':Math.round(cost).toLocaleString());
  $('rpCostPerHH').textContent=dedup>0?'$'+(cost/dedup).toFixed(2):'—';
  $('rcCPMIn').value=Math.round(wtCPM);$('rcCPM2').value=Math.round(wtCPM);calcReach();calcBudget();
}
function calcReach(){
  const imp=+$('rcImp').value||0,freq=+$('rcFreq').value||1,hh=+$('rcHH').value||0;if(!imp||!freq)return;
  const reach=Math.min(Math.round(imp/freq),hh||Infinity);
  $('rcReach').textContent=reach.toLocaleString();$('rcPct').textContent=hh>0?((reach/hh)*100).toFixed(1)+'%':'—';$('rcEff').textContent=freq.toFixed(1)+'x';
  const cpm=+$('rcCPMIn').value||25;$('rcCost').textContent='$'+(imp/1000*cpm).toLocaleString(undefined,{maximumFractionDigits:0});
}
function calcBudget(){
  const budget=+$('rcBudget').value||0,cpm=+$('rcCPM2').value||25,freq=+$('rcFreq2').value||1,hh=+$('rcHH').value||0;if(!budget||!cpm)return;
  const imps=Math.round((budget/cpm)*1000);const reach=Math.min(Math.round(imps/freq),hh||Infinity);
  $('rcBImps').textContent=imps.toLocaleString();$('rcBReach').textContent=reach.toLocaleString();$('rcBPct').textContent=hh>0?((reach/hh)*100).toFixed(1)+'%':'—';
}

// ═══ STATE & DMA ═══
const STATES={AL:'01',AK:'02',AZ:'04',AR:'05',CA:'06',CO:'08',CT:'09',DE:'10',DC:'11',FL:'12',GA:'13',HI:'15',ID:'16',IL:'17',IN:'18',IA:'19',KS:'20',KY:'21',LA:'22',ME:'23',MD:'24',MA:'25',MI:'26',MN:'27',MS:'28',MO:'29',MT:'30',NE:'31',NV:'32',NH:'33',NJ:'34',NM:'35',NY:'36',NC:'37',ND:'38',OH:'39',OK:'40',OR:'41',PA:'42',RI:'44',SC:'45',SD:'46',TN:'47',TX:'48',UT:'49',VT:'50',VA:'51',WA:'53',WV:'54',WI:'55',WY:'56'};
function initSt(){const s=$('stSel');Object.keys(STATES).sort().forEach(k=>{const o=document.createElement('option');o.value=STATES[k];o.textContent=k;s.appendChild(o);});}
async function stateZ(){
  const fips=$('stSel').value;if(!fips){lg('Select a state.','er');return[];}
  lg('Fetching ZCTAs for state…');
  const B={'01':{W:-88.5,S:30.2,E:-84.9,N:35},'02':{W:-180,S:51,E:-130,N:71.4},'04':{W:-114.8,S:31.3,E:-109,N:37},'05':{W:-94.6,S:33,E:-89.6,N:36.5},'06':{W:-124.5,S:32.5,E:-114,N:42},'08':{W:-109.1,S:37,E:-102,N:41},'09':{W:-73.7,S:41,E:-72,N:42.1},'10':{W:-75.8,S:38.5,E:-75,N:39.8},'11':{W:-77.1,S:38.8,E:-77,N:39},'12':{W:-87.6,S:24.5,E:-80,N:31},'13':{W:-85.6,S:30.4,E:-80.8,N:35},'15':{W:-160.3,S:18.9,E:-154.8,N:22.3},'16':{W:-117.2,S:42,E:-111,N:49},'17':{W:-91.5,S:37,E:-87.5,N:42.5},'18':{W:-88.1,S:37.8,E:-84.8,N:41.8},'19':{W:-96.6,S:40.4,E:-90.1,N:43.5},'20':{W:-102.1,S:37,E:-94.6,N:40},'21':{W:-89.6,S:36.5,E:-82,N:39.2},'22':{W:-94.1,S:29,E:-89,N:33},'23':{W:-71.1,S:43,E:-67,N:47.5},'24':{W:-79.5,S:38,E:-75,N:39.7},'25':{W:-73.5,S:41.2,E:-70,N:42.9},'26':{W:-90.4,S:41.7,E:-82.4,N:48.3},'27':{W:-97.2,S:43.5,E:-89.5,N:49.4},'28':{W:-91.7,S:30,E:-88,N:35},'29':{W:-95.8,S:36,E:-89,N:40.6},'30':{W:-116.1,S:44.4,E:-104,N:49},'31':{W:-104.1,S:40,E:-95.3,N:43},'32':{W:-120,S:35,E:-114,N:42},'33':{W:-72.6,S:42.7,E:-70.7,N:45.3},'34':{W:-75.6,S:38.9,E:-74,N:41.4},'35':{W:-109.1,S:31.3,E:-103,N:37},'36':{W:-79.8,S:40.5,E:-72,N:45.1},'37':{W:-84.3,S:33.8,E:-75.5,N:36.6},'38':{W:-104.1,S:45.9,E:-96.6,N:49},'39':{W:-85,S:38.4,E:-80.5,N:42},'40':{W:-103,S:33.6,E:-94.4,N:37},'41':{W:-124.6,S:42,E:-116.5,N:46.3},'42':{W:-80.5,S:39.7,E:-75,N:42.3},'44':{W:-71.9,S:41.1,E:-71.1,N:42.1},'45':{W:-83.4,S:32,E:-78.5,N:35.2},'46':{W:-104.1,S:42.5,E:-96.4,N:46},'47':{W:-90.3,S:35,E:-81.7,N:36.7},'48':{W:-106.7,S:25.8,E:-93.5,N:36.5},'49':{W:-114.1,S:37,E:-109,N:42.1},'50':{W:-73.4,S:42.7,E:-71.5,N:45.1},'51':{W:-83.7,S:36.5,E:-75.2,N:39.5},'53':{W:-124.8,S:45.5,E:-116.9,N:49},'54':{W:-82.7,S:37.2,E:-77.7,N:40.6},'55':{W:-92.9,S:42.5,E:-86.8,N:47},'56':{W:-111.1,S:41,E:-104.1,N:45.1}};
  try{
    const b=B[fips]||{W:-125,S:24,E:-66,N:50};
    const env=JSON.stringify({xmin:b.W,ymin:b.S,xmax:b.E,ymax:b.N,spatialReference:{wkid:4326}});
    const url=`https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/PUMA_TAD_TAZ_UGA_ZCTA/MapServer/11/query?where=1%3D1&geometry=${encodeURIComponent(env)}&geometryType=esriGeometryEnvelope&inSR=4326&spatialRel=esriSpatialRelIntersects&outFields=GEOID&returnGeometry=false&resultRecordCount=10000&f=json`;
    const r=await fetch(url);const d=await r.json();
    if(!d.features||!d.features.length){lg('No ZCTAs found.','er');return[];}
    const zips=d.features.map(f=>f.attributes.GEOID).filter(z=>/^\d{5}$/.test(z));
    lg(`Found ${zips.length} ZCTAs for state`,'ok');return[...new Set(zips)];
  }catch(e){lg('State err: '+e.message,'er');return[];}
}

const DMA_BOUNDS={"Salt Lake City, UT - ID - WY DMA":[-115.68,37.123,-108.839,43.017],"Zanesville, OH DMA":[-82.112,39.812,-81.812,40.112],"Yuma - El Centro, AZ - CA DMA":[-115.511,32.604,-113.786,33.177],"Youngstown, OH - PA DMA":[-80.953,40.611,-80.109,41.47],"Yakima - Pasco - Richland - Kennewick, WA - OR DMA":[-120.813,45.314,-118.354,47.318],"Wilmington, NC DMA":[-78.77,33.97,-77.747,34.762],"Wilkes Barre - Scranton, PA DMA":[-77.773,40.574,-75.111,41.965],"Wichita Falls & Lawton, TX - OK DMA":[-100.406,33.004,-97.69,34.791],"Wichita - Hutchinson Plus, KS - NE DMA":[-101.956,37.034,-96.092,40.328],"Wheeling - Steubenville, WV - OH DMA":[-81.657,39.301,-80.418,40.666],"West Palm Beach - Ft. Pierce, FL DMA":[-80.991,26.496,-80.274,27.856],"Wausau - Rhinelander, WI DMA":[-90.636,43.796,-88.712,46.229],"Watertown, NY DMA":[-75.959,43.684,-75.011,44.683],"Washington, DC - MD - PA - VA - WV DMA":[-79.339,37.972,-76.362,40.156],"Waco - Temple - Bryan, TX DMA":[-98.98,30.363,-95.797,31.701],"Victoria, TX DMA":[-97.092,28.645,-96.791,28.945],"Utica, NY DMA*":[-75.648,42.462,-74.791,43.615],"Tyler - Longview (Lufkin&Nacogdoches), TX DMA":[-95.585,30.955,-94.026,33.329],"Twin Falls, ID DMA":[-114.991,42.192,-113.413,43.459],"Tulsa, OK - KS DMA":[-96.93,34.722,-94.512,37.341],"Tucson (Nogales), AZ DMA":[-111.931,31.383,-109.6,32.118],"Tri - Cities, TN - VA - KY DMA":[-83.502,35.957,-81.36,37.438],"Traverse City - Cadillac, MI DMA":[-86.411,43.491,-83.867,46.648],"Topeka, KS DMA":[-97.799,38.08,-95.235,39.97],"Toledo, OH - MI DMA":[-84.743,40.69,-82.978,42.046],"Terre Haute, IN - IL DMA":[-88.627,38.512,-86.653,40.028],"Tampa - St. Petersburg - Sarasota, FL DMA":[-82.922,27.018,-81.155,29.009],"Tallahassee - Thomasville, FL - GA DMA":[-84.88,29.836,-82.581,31.313],"Syracuse, NY DMA*":[-77.008,42.294,-75.576,43.582],"St. Louis, MO - IL DMA":[-91.656,37.357,-88.769,39.518],"St. Joseph, MO - KS DMA":[-95.382,39.526,-94.255,40.628],"Springfield, MO - AR DMA":[-94.0,35.775,-91.194,38.45],"Springfield - Holyoke, MA DMA":[-72.864,42.02,-72.412,42.669],"Spokane, WA - ID - MT - OR DMA":[-119.891,45.392,-115.3,48.948],"South Bend - Elkhart, IN - MI DMA":[-86.849,40.891,-85.276,42.152],"Sioux Falls (Mitchell), SD - IA - MN - NE DMA":[-101.275,42.396,-95.474,45.922],"Sioux City, IA - NE - SD DMA":[-98.045,41.772,-94.528,43.526],"Shreveport, LA - AR - OK - TX DMA":[-95.178,31.223,-92.832,34.212],"Sherman - Ada, OK - TX DMA":[-97.5,33.533,-95.263,34.887],"Seattle - Tacoma, WA DMA":[-124.234,46.368,-119.599,48.972],"Savannah, GA - SC DMA":[-82.816,31.346,-80.523,32.939],"Santa Barbara - Santa Maria - San Luis Obispo, CA DMA":[-120.486,34.595,-119.886,35.497],"San Francisco - Oakland - San Jose, CA DMA":[-123.589,37.04,-121.571,39.533],"San Diego, CA DMA":[-116.843,32.869,-116.543,33.169],"San Antonio, TX DMA":[-101.199,28.151,-96.747,30.479],"San Angelo, TX DMA":[-101.523,30.341,-99.197,32.043],"Salisbury, MD - DE DMA":[-75.841,37.962,-75.243,38.857],"Sacramento - Stockton - Modesto, CA DMA":[-122.357,37.461,-119.735,40.173],"Rockford, IL DMA":[-89.811,41.602,-88.673,42.5],"Rochester, NY DMA":[-77.931,42.461,-76.892,43.329],"Rochester - Mason City - Austin, MN - IA DMA":[-93.884,42.91,-91.94,44.175],"Roanoke - Lynchburg, VA - WV DMA":[-81.207,36.443,-78.454,38.539],"Richmond - Petersburg, VA DMA":[-79.213,36.547,-76.303,38.405],"Reno, NV - CA DMA":[-120.812,37.579,-116.906,41.411],"Rapid City, SD - MT - NE - WY DMA":[-107.054,41.398,-101.428,45.733],"Raleigh - Durham, NC - VA DMA":[-79.612,34.785,-77.219,36.867],"Quincy - Hannibal - Keokuk, MO - IL - IA DMA":[-92.298,39.351,-90.096,40.745],"Providence, RI - New Bedford, MA DMA":[-71.769,41.329,-71.019,42.018],"Presque Isle, ME DMA":[-68.454,46.387,-68.154,46.687],"Portland, OR - WA DMA":[-123.981,42.876,-117.647,46.418],"Portland - Auburn, ME - NH - VT DMA":[-71.467,43.291,-69.044,45.207],"Pittsburgh, PA - MD- WV DMA":[-80.492,39.306,-78.946,41.551],"Phoenix, AZ DMA":[-114.146,32.835,-109.121,35.797],"Philadelphia, PA - DE - NJ DMA":[-76.079,38.947,-74.533,40.902],"Peoria - Bloomington, IL DMA":[-90.327,40.095,-88.437,41.369],"Parkersburg, WV - OH DMA":[-81.666,39.069,-81.006,39.581],"Panama City, FL DMA":[-86.302,29.704,-84.687,31.0],"Palm Springs, CA DMA":[-116.17,33.604,-115.87,33.904],"Paducah - Cape Giradeau - Harrisburg, KY - IL - MO - TN DMA":[-91.113,36.138,-87.721,38.45],"Ottumwa - Kirksville, IA - MO DMA":[-93.261,39.669,-91.798,41.186],"Orlando - Daytona Beach - Melbourne, FL DMA":[-82.256,27.846,-80.633,29.616],"Omaha, NE - IA - MO DMA":[-97.691,39.981,-94.549,42.187],"Oklahoma City, OK DMA":[-100.01,34.335,-96.14,36.954],"Odessa - Midland, TX DMA":[-104.389,29.673,-101.286,32.449],"North Platte, NE DMA":[-101.846,40.897,-99.826,42.079],"Norfolk - Portsmouth - Newport News, VA - NC DMA":[-77.246,35.624,-75.523,37.895],"New York, NY - CT - NJ - PA DMA":[-75.201,39.691,-72.768,42.029],"New Orleans, LA - MS DMA":[-90.988,29.285,-89.361,30.985],"Nashville, TN - KY DMA":[-88.462,35.026,-84.974,37.06],"Montgomery, AL DMA":[-87.911,31.107,-85.563,33.078],"Monterey - Salinas, CA DMA":[-122.183,36.206,-120.881,37.219],"Monroe - El Dorado, LA - AR DMA":[-92.791,31.217,-91.084,33.353],"Mobile, AL - Pensacola, FL - MS DMA":[-88.789,30.504,-86.442,31.739],"Missoula, MT DMA":[-115.304,45.913,-113.27,48.453],"Minot - Bismarck - Dickinson, ND - MT - SD DMA":[-105.962,44.95,-99.291,48.968],"Minneapolis - St. Paul, MN - WI DMA":[-96.579,43.529,-91.699,48.129],"Milwaukee, WI DMA":[-88.927,42.431,-87.783,43.865],"Miami - Ft. Lauderdale, FL DMA":[-81.171,25.312,-80.34,26.301],"Meridian, MS - AL DMA":[-89.269,31.855,-88.067,32.905],"Memphis, TN - AR- MS - MO DMA":[-90.973,34.105,-88.428,36.361],"Medford - Klamath Falls, OR - CA DMA":[-124.364,41.353,-120.497,42.968],"Marquette, MI DMA":[-89.514,45.705,-86.027,47.491],"Mankato, MN - IA DMA":[-94.828,43.226,-93.919,44.453],"Madison, WI DMA":[-90.913,42.51,-88.922,44.097],"Macon, GA DMA":[-84.201,31.814,-82.397,33.41],"Lubbock, TX DMA":[-102.98,32.586,-100.628,34.239],"Louisville, KY - IN DMA":[-86.645,37.141,-84.959,39.157],"Los Angeles, CA DMA":[-119.234,33.516,-115.966,36.78],"Little Rock - Pine Bluff, AR DMA":[-94.349,33.284,-91.054,36.069],"Lincoln & Hastings - Kearney Plus, NE - KS DMA":[-101.848,39.635,-96.537,43.03],"Lima, OH DMA":[-84.289,40.635,-83.989,40.935],"Lexington, KY DMA":[-85.179,36.63,-82.788,38.58],"Las Vegas, NV DMA":[-116.68,35.783,-114.823,37.911],"Laredo, TX DMA":[-99.438,26.795,-99.022,27.883],"Lansing, MI DMA":[-84.989,41.741,-84.224,43.092],"Lake Charles, LA DMA":[-93.519,29.669,-92.638,30.816],"Lafayette, LA DMA":[-92.978,29.69,-91.63,30.891],"Lafayette, IN DMA":[-87.539,40.153,-86.744,40.542],"LaCrosse - Eau Claire, WI - MN DMA":[-91.945,43.06,-90.462,45.619],"Knoxville, TN - KY DMA":[-85.128,35.289,-82.945,36.994],"Kansas City, MO - KS DMA":[-95.488,38.064,-92.958,40.507],"Joplin - Pittsburg, MO - KS - OK DMA":[-95.893,36.488,-94.186,38.036],"Jonesboro, AR - MO DMA":[-92.048,35.697,-90.263,36.5],"Johnstown - Altoona, PA DMA":[-79.385,39.859,-77.654,41.636],"Jacksonville, FL - Brunswick, GA DMA":[-82.776,29.456,-81.292,31.516],"Jackson, TN DMA":[-88.992,35.053,-88.027,36.116],"Jackson, MS DMA":[-91.487,31.025,-89.338,33.278],"Indianapolis, IN DMA":[-87.461,38.691,-84.861,40.931],"Idaho Falls - Pocatello, ID - WY DMA":[-114.444,42.305,-110.4,45.123],"Huntsville - Decatur - Florence, AL - TN DMA":[-87.994,34.203,-85.573,35.403],"Houston, TX DMA":[-96.845,28.364,-94.372,30.969],"Honolulu, HI DMA":[-159.709,19.441,-155.299,22.2],"Helena, MT DMA":[-112.684,47.04,-112.384,47.34],"Hattiesburg - Laurel, MS DMA":[-89.993,31.019,-88.553,32.16],"Hartford & New Haven, CT DMA":[-73.41,41.259,-71.786,41.983],"Harrisonburg, VA - WV DMA":[-79.491,38.03,-78.72,38.835],"Harrisburg - Lancaster - Lebanon - York, PA DMA":[-77.798,39.745,-76.084,40.753],"Harlingen - Weslaco - Brownsville - McAllen, TX DMA":[-98.936,25.957,-97.429,26.66],"Greenwood - Greenville, MS DMA":[-91.445,33.12,-89.672,34.082],"Greenville - Spartanburg, SC- Asheville - And., NC - GA  DMA":[-83.983,33.973,-81.484,36.142],"Greenville - New Bern - Washington, NC DMA":[-78.058,34.571,-76.081,36.18],"Greensboro - H.Point - W.Salem, NC - VA DMA":[-81.387,35.174,-79.185,36.858],"Green Bay - Appleton, WI - MI DMA":[-89.392,43.588,-87.117,45.692],"Great Falls, MT DMA":[-113.115,46.881,-106.382,48.806],"Grand Rapids - Kalamazoo - Battle Creek, MI DMA":[-86.44,41.766,-84.857,43.795],"Grand Junction - Montrose, CO DMA":[-108.734,37.541,-108.13,39.085],"Glendive, MT DMA":[-105.707,46.145,-104.316,47.478],"Gainesville, FL DMA":[-83.322,29.147,-82.205,29.899],"Ft. Wayne, IN - OH DMA":[-85.942,40.287,-84.421,41.793],"Ft. Smith - Fay - Springdale - Rogers, AR - OK DMA":[-94.916,34.733,-93.504,36.449],"Ft. Myers - Naples, FL DMA":[-81.979,26.011,-81.074,27.335],"Fresno - Visalia, CA DMA":[-120.759,35.989,-118.673,37.697],"Florence - Myrtle Beach, SC - NC DMA":[-80.063,33.788,-78.829,34.987],"Flint - Saginaw - Bay City, MI DMA":[-84.997,42.804,-82.851,44.487],"Fargo - Valley City, ND - MN DMA":[-99.63,45.959,-95.219,48.926],"Evansville, IN - IL - KY DMA":[-88.574,37.078,-86.461,38.583],"Eureka, CA DMA":[-124.055,40.588,-123.745,41.842],"Eugene, OR DMA":[-124.211,42.99,-122.598,44.649],"Erie, PA DMA":[-80.216,41.518,-79.131,42.21],"Elmira, NY - PA DMA":[-77.568,41.62,-76.612,42.542],"El Paso, TX - NM DMA":[-106.988,31.152,-104.348,32.575],"Duluth - Superior, MN - MI - WI DMA":[-93.91,45.752,-89.614,48.458],"Dothan, AL - GA DMA":[-86.143,30.742,-84.701,31.692],"Detroit, MI DMA":[-84.061,41.758,-82.455,43.573],"Des Moines - Ames, IA - MO DMA":[-95.069,40.273,-92.383,43.357],"Denver, CO - NE - NV - WY DMA":[-116.367,37.049,-101.513,44.405],"Dayton, OH - IN DMA":[-85.167,39.551,-83.614,40.691],"Davenport - Rock Island - Moline, IA - IL DMA":[-91.695,40.699,-89.361,42.501],"Dallas - Ft. Worth, TX DMA":[-98.749,31.564,-95.433,33.863],"Corpus Christi, TX DMA":[-98.861,26.791,-96.725,28.575],"Columbus, OH DMA":[-83.8,38.927,-81.661,41.006],"Columbus, GA - AL DMA":[-85.544,31.484,-84.056,33.072],"Columbus - Tupelo - West Point, MS - AL DMA":[-89.867,32.955,-87.947,34.88],"Columbia, SC DMA":[-81.773,33.292,-80.096,34.524],"Columbia - Jefferson City, MO DMA":[-93.112,38.001,-91.302,39.615],"Colorado Springs - Pueblo, CO DMA":[-105.602,37.168,-102.413,39.05],"Cleveland, OH DMA":[-82.821,40.292,-80.612,41.884],"Clarksburg - Weston, WV DMA":[-81.234,38.319,-79.426,39.664],"Cincinnati, OH -IN - KY DMA":[-85.422,38.364,-83.329,39.776],"Chico - Redding, CA DMA":[-123.294,39.442,-121.429,40.887],"Chicago, IL - IN DMA":[-89.026,40.829,-86.577,42.475],"Cheyenne - Scottsbluff - Sterling, WY - NE DMA":[-104.817,41.177,-103.557,42.235],"Chattanooga, TN - GA - NC DMA":[-85.836,34.636,-83.927,35.768],"Charlottesville, VA DMA":[-78.712,37.851,-78.129,38.579],"Charlotte, NC - SC DMA":[-82.078,34.442,-79.578,36.565],"Charleston, SC DMA":[-80.801,32.608,-79.195,33.748],"Charleston - Huntington, WV - KY - OH DMA":[-83.544,37.321,-80.582,39.506],"Champaign - Springfield - Decatur, IL DMA":[-90.326,38.916,-87.586,40.898],"Cedar Rapids - Waterloo&Dubuque, IA - WI DMA":[-92.94,41.18,-90.745,43.443],"Casper - Riverton, WY DMA":[-108.752,42.747,-105.336,44.18],"Butte - Bozeman, MT DMA":[-113.249,45.005,-111.056,47.088],"Burlington, VT - Plattsburgh, NY DMA":[-74.407,43.215,-71.584,44.976],"Buffalo, NY - PA DMA":[-79.538,41.59,-77.754,43.402],"Bowling Green, KY DMA":[-86.808,36.628,-85.151,37.45],"Boston, MA - NH DMA":[-72.884,41.166,-69.846,43.676],"Boise, ID - OR DMA":[-119.159,42.691,-114.686,45.007],"Bluefield - Beckley - Oak Hill, WV - VA DMA":[-81.786,36.977,-80.253,38.192],"Birmingham, AL DMA":[-88.223,32.594,-85.498,34.384],"Binghamton, NY DMA":[-76.461,42.033,-74.804,42.621],"Biloxi - Gulfport, MS DMA":[-89.263,30.34,-88.493,31.021],"Billings, MT - ID DMA":[-110.971,44.256,-105.38,47.567],"Bend, OR DMA":[-121.556,43.854,-121.256,44.154],"Beaumont - Port Arthur, TX DMA":[-94.538,29.726,-93.595,30.943],"Baton Rouge, LA - MS DMA":[-91.825,29.567,-90.555,31.337],"Bangor, ME DMA":[-70.273,44.353,-67.401,45.948],"Baltimore, MD DMA":[-77.163,38.311,-75.686,39.693],"Bakersfield, CA DMA":[-118.87,35.153,-118.57,35.453],"Austin, TX DMA":[-99.374,29.702,-96.739,30.884],"Augusta, GA - SC DMA":[-83.007,32.417,-80.884,34.151],"Atlanta, GA - AL - NC DMA":[-85.645,32.697,-82.94,35.224],"Amarillo, TX -NM - OK DMA":[-103.697,33.921,-100.057,37.342],"Alpena, MI DMA":[-83.816,44.534,-83.434,45.182],"Alexandria, LA DMA":[-93.337,30.946,-91.82,31.743],"Albuquerque - Santa Fe, NM - AZ - CO DMA":[-109.595,31.912,-103.29,37.478],"Albany, GA DMA":[-84.782,31.03,-82.691,32.067],"Albany - Schenectady - Troy, NY - MA - VT DMA":[-74.655,42.095,-72.986,43.836],"Abilene - Sweetwater, TX DMA":[-101.071,31.593,-98.651,33.33]};
function initDMA(){
  const s=$('dmaSel'),names=Object.keys(DMA_BOUNDS).sort();
  s.innerHTML='';names.forEach(d=>{const o=document.createElement('option');o.value=d;o.textContent=d.replace(' DMA','');s.appendChild(o);});
  $('dmaSearch').addEventListener('input',e=>{const q=e.target.value.toLowerCase();[...s.options].forEach(o=>{o.style.display=o.value.toLowerCase().includes(q)?'':'none';});});
}
async function dmaZ(){
  const sel=$('dmaSel').value;if(!sel){lg('Select a DMA.','er');return[];}
  const b=DMA_BOUNDS[sel];if(!b){lg('DMA bounds not found.','er');return[];}
  lg('Fetching ZCTAs for '+sel.replace(' DMA','')+'…');
  try{
    const env=JSON.stringify({xmin:b[0],ymin:b[1],xmax:b[2],ymax:b[3],spatialReference:{wkid:4326}});
    const url=`https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/PUMA_TAD_TAZ_UGA_ZCTA/MapServer/11/query?where=1%3D1&geometry=${encodeURIComponent(env)}&geometryType=esriGeometryEnvelope&inSR=4326&spatialRel=esriSpatialRelIntersects&outFields=GEOID&returnGeometry=false&resultRecordCount=10000&f=json`;
    const resp=await fetch(url);const data=await resp.json();
    if(!data.features||!data.features.length){lg('No ZCTAs found.','er');return[];}
    const zips=[...new Set(data.features.map(f=>f.attributes.GEOID).filter(z=>/^\d{5}$/.test(z)))];
    lg(zips.length+' ZCTAs in '+sel.replace(' DMA',''),'ok');return zips;
  }catch(e){lg('DMA err: '+e.message,'er');return[];}
}
document.addEventListener('DOMContentLoaded',()=>{initSt();initDMA();});
</script>
</body>
</html>
