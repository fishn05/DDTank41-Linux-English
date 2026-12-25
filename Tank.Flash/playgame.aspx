<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="playgame.aspx.cs" Inherits="Tank.Flash.playgame" %>

<html>

<head id="Head1" runat="server">
<title>DDTank</title>
    <script type="text/javascript" src="script/jquery-1.7.2.min.js"></script>
    <script type="text/javascript" src="script/dandantang.js"></script>
    <script type="text/javascript" src="script/rightClick.js"></script>
    <script type="text/javascript" src="script/swfobject.js"></script>
    <script type="text/javascript" src="script/isSafeFlash.js"></script>
<link rel="stylesheet" href="css/game-frame.css">
</head>
<body scroll="no">
<div class="stage">
    <header>DDTank <small>4.1</small></header>
    <aside class="left" aria-label="30 and 50 degree aim guides"></aside>
    <aside class="right" aria-label="20 and 65 degree aim guides"></aside>
    <script>
    // The original frame's range tables, in screen units (1 to 20).
    function addAimGuide(side, angle, power) {
        var table = document.createElement('table');
        table.createCaption().textContent = angle + '° aim guide';
        var head = table.createTHead().insertRow();
        ['Range','Power','Range','Power'].forEach(function (label) {
            var th = document.createElement('th');
            th.textContent = label;
            head.appendChild(th);
        });
        var body = table.createTBody();
        for (var i = 0; i < 10; i++) {
            var row = body.insertRow();
            [i+1, power[i], i+11, power[i+10]].forEach(function (v) {
                row.insertCell().textContent = v;
            });
        }
        document.querySelector('aside.' + side).appendChild(table);
    }
    addAimGuide('left', 30, [14,20,24,28,32,35,38,41,44,47,50,52,55,57,60,62,65,67,69,72]);
    addAimGuide('left', 50, [14,20,24,28,32,35,39,42,44,48,50,53,55,58,60,63,65,68,70,72]);
    addAimGuide('right',20, [10,19,25,30,36,40,44,48,51,54,57,60,63,66,69,72,74,76,78,80]);
    addAimGuide('right',65, [13,20,26,31,37,41,44,48,53,56,58,61,64,67,70,73,76,79,82,85]);
    </script>
<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" id="7road-ddt-game"
                                codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0"
                                name="Main" width="1000" height="600" align="middle" id="Main">
                                <param name="allowScriptAccess" value="always" />
                                <param name="movie" value="<%=Flash %>Loading.swf?<%=Content %>&config=<%=Config %>" />
                                <param name="quality" value="high" />
                                <param name="menu" value="false">
                                <param name="bgcolor" value="#000000" />
                                <param name="FlashVars" value="<%=AutoParam %>" />
                                <param name="allowScriptAccess" value="always" />
                                <embed flashvars="<%=AutoParam %>" src="<%=Flash %>Loading.swf?<%=Content %>&config=<%=Config %>"
                                    width="1000" height="600" align="middle" quality="high" name="Main" allowscriptaccess="always"
                                    type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" wmode="direct"/>
                            </object>
    <footer>Use the arrow keys to move and aim. Hold Space to build power, then release to fire.</footer>
</div>
</body>
</html>
