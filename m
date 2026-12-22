Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928533;
	b=RtOC4UVgRj8d+OeN8DMReqg6vLiinDBumHkvQ1GXdXYNYedn9R6hiwMplgIjEwpPZl9E
	 xpLrq4EGA7jHBnTuI1LIMcVnLUk1AOS+7GQPVz0sgDNvuUt1p7eMT/6IyzGevQFaFSy6h
	 LU3fH4eavKkQ9gXHb9cKYQuOHDs3R0G6rVdNJB8yKggQ3+ib6RqIIHwkKE3sZs0I82pDZ
	 i4kIKp3VstK3xgHG2s+QtqL3hIh/jMqgUzZMOoIo5KjMoZn9NDI2M4hhbpb2TtQak7aO5
	 V4uJncOQeB0FiIlRq/lb/q1xPxeJ7OLsqq4tHCbm4OZOv55pa+TKI+BZYFZzoIyuYlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928533;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7xtUMw7xZlW5FJ6gdKQHqoReUtLPwoNzNVCu7cfixXE=;
	b=vtM6vo/bsKBpHgjoTMAlwrKh9m1L9aNg+gUo6Y+Z3fo+Cqghxj1pAG4xVwLFhgcn/lRK
	 mUqsutVSdJgSGcKiblomqP93pqDLDNMT9OcM3Y+mcUXGX0yCpoqr4PtnAVRH3jfAs7W0w
	 r6lRRpoQHMNQFAtQZmjpKBnS+wwwWaa2SqdSqt9h7cvuI65fugKYnHPfkBKHNq1+Q8R1T
	 u+jr2ASlOXF9EZBly6IGQ/iB/pxWApoK6Zc29SX6uQ/vD4cfHW1P6GO/fJwZ29D7NBbQ3
	 SFI0yBkW2jLEYwaTC1VcLadSrrRYmqgdtX9ScgNX65/+ZQ9yTOabvDs5mx2Tj/YTt2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RG8OjSRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.64
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010064.outbound.protection.outlook.com [52.101.228.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94123606A338;
	Tue, 22 Dec 2026 08:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94123606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RG8OjSRt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3KqNFF81x+cdosQvUxUhRirhvjPxY51b6l9H6K/bQriQT6vaMY503vr1UIf+pu+MgLokK5FRRYP/o72YP3OkwjXG66dihdoWmu04FnGdfDaHEJSN6bOQpwlZO0WPtdPE9viQyjck6wTDU7HuwEAUB+J8tUqtLZt2bHt1eLHOg0KOAB+SQycIEzJ90IdyrMWBxfVFDtdGVm07ejvhLcZsWLIoCqonffCpZXxw5BMAzAGLEJDpMm3cHVOslvsf54a86eRCnyHH/kjIIhznaHQut5Cy7KqJOwT8Bu9ds3ikl4yyJkoXdcyo8SoBC4eMRY3yi3JE4MbhwiV7KPAdpvK4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xtUMw7xZlW5FJ6gdKQHqoReUtLPwoNzNVCu7cfixXE=;
 b=O9PBcL0/viHgxR+/yKudVncwCMnzNluiUte9d1Zx5mKSX+mIpnOCfmZwPMz3HUT3XBaaUaTsvMcufmlmBdDDcXe9u15rjKiudVpjgBX6W0OnRYXhJorA3nQZj+j9pcTLNcz8mYseZgDBqneKcpjj/hERh8Q3ZqRtmozv4JOUd6ZUf/167fzcjo32H1XQ1aUoQufBLVLWROyS1hyCBidWVgquKg1OkgawxfQbdCGTDDl/QrBwHlfXH7mL6ppc2bZDuyEhe487vL9IrpuWUm7TEtBHSV6UVl6C+pwJsgexbN8QTH9K6C8yW3BJ32Tz/BkDwYiMQMxfsmYsh6ihcXHmlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7xtUMw7xZlW5FJ6gdKQHqoReUtLPwoNzNVCu7cfixXE=;
 b=RG8OjSRt57A2p5+d+3Yk8jPYjPLGrd+sofSrK/x0N7p+sKDWHgR+tqRGoUV0I0ggBhjE0njfopAFuCX7TWGDxBgH4Ra0CVJj1D19HIg3QWWIJJx3OZAoBHYjyJ/toHgRduVXoTx46vsCSqg72qKyKueXHIlrkvmXV8Fdj0L1UqA=
Received: from TYZPR03CA0007.apcprd03.prod.outlook.com (2603:1096:405:1d1::22)
 by OS9PR01MB145330.jpnprd01.prod.outlook.com (2603:1096:604:53b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:35:30 +0000
Received: from TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:1d1:cafe::a4) by TYZPR03CA0007.outlook.office365.com
 (2603:1096:405:1d1::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Tue,
 22 Dec 2026 08:35:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD8.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 22 Dec 2026 08:35:30 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.81])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 7F28A30002BC;
	Tue, 22 Dec 2026 17:35:26 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] arm64: dts: renesas: r9a08g046: Add MTU3a node
Date: Tue, 22 Dec 2026 08:35:15 +0000
Message-ID: <20261222083516.148366-3-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD8:EE_|OS9PR01MB145330:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7dd5e1f3-d0e8-4c01-a761-08df6006895c
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|7416014|23010399003|11063799006|56012099006|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	sEuXnB/lp5MXY1Xua/RLnru/npNgXlWhCihlGzl24lIwOFVRGwx8RGUJ5GJB9/PVLOn4HqFRzuSTGG4jDa3iOWdmbhoFMW/SpghhFMLBJQw6Wn9kmS8UrZDGE6/R1VMs1QMPI2vLa6IdkGjOk9QZ4K1ey+9o66rrjrMGIboFs2rGA0FBenwSx6UhSnweBX5Tun9IjNh78MXyVy8c7DkCDHx/EpjcvMhfI+NnGfdJ2i0b0JgAVgA6o9B+szAhZmPcIHE/2dMXuZMtTWZc/lBSt3KHrQv18fIefH5uJfwjaBkryQ7oeTQzfbmDeXNOPRfD86VdM1qj/pR7ahTd2ygtyv7B0DQEp58TcHZLUDeRK81bS2GOtMnlh9hCwWTyMKAQ/pL9NTkw06uY51Xk73sD2ayZFTyspv6dGfM2SRnmmOfdxSncCdZtkVpy4SOSIESyZpW7RhExVqFJsl6r30uBuHyfD4dbGHg3DjW4bnLQk77H11Sil5Iwzi42CMLg+FjJfBT6ktdlUV+Npc5FjpJUHSRxrMdKl+XdydJngfjUQdXiaDJSd8T7hS+LH86OyLoAS5wbK3je3+RwHEOjdyWDVxIwQGq/BQWthsmhhMF8AoITxiMy+5WNPPjNnJ2xEm07YJVBVkjTOIDylAJHBKz7F5EALddDA1eGWk7l+Uw/iZ8DzQjrKkt7JxBaCGVJ+SBln3OlyS+kl+yyXB1viUQJ8g==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(7416014)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LKdxK1iwcjR4y7OS9AlWiVcPINQpWwx4AA7jR9SFwjbNhIuwiSOtTn/mDeEgCgbTIfAQyc8ue7DbvxTi1Ev/y/hHQ8bID3u4roEjBk0xHsUgokhiPgaCBvOE4xeHrybKlW+5L8xL+RdoZHj+X44MX/fsRbt7ttPPri8Q4mFP7aP/NqQAyxtpmR99tFGi9SD9yk0MIS1ivYVDGMEZA369mHgE7pC03V/euI+8+wNwQjuDfsfRItVz6eeiQWL5nm+147+Uo5dVT3xZUGGC6lKJCvrv9HNOO56brZPoUu++MYByO5uQqTmeKKwfQxhHwuefM9AI0oh6kcPMtM+0C1Q3pmHgSrmVS0Z8/Kvati+MRkmRQEoVI6oPx4xzZrC6VUyJA07fTFW4GQFh1j+ldGv9qUbC/8sXkDCq3Q9diAUvj9RC9xG2y44Vt4uv25RrQK4Y
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:35:30.0007
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dd5e1f3-d0e8-4c01-a761-08df6006895c
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB145330

Add the MTU3a node to the RZ/G3L SoC DTSI.

On RZ/G3L the ICU INTPMSEL{0,1} registers control the routes of
all 43 MTU3a interrupts to the GIC, and 29 of these SPIs are
shared with GPT. None of the MTU3a interrupts reach the GIC at
reset. The PWM and counter drivers do not use interrupts, so the
reset selection is kept.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 69 ++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index 16c84a717b5f..8454e728a3f6 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -277,6 +277,75 @@ soc: soc {
 		#size-cells = <2>;
 		ranges;
 
+		mtu3: timer@10001200 {
+			compatible = "renesas,r9a08g046-mtu3",
+				     "renesas,rz-mtu3";
+			reg = <0 0x10001200 0 0xb00>;
+			interrupts = <GIC_SPI 205 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 206 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 207 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 208 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 210 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 217 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 218 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 219 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 220 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 221 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 222 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 229 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 230 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 231 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 232 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 233 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 234 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 241 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 242 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 243 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 244 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 245 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 246 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 253 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 254 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 255 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 256 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 257 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 258 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 265 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 266 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 267 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 268 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 269 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 277 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 278 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 279 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 280 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 281 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 282 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 289 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "tgia0", "tgib0", "tgic0", "tgid0",
+					  "tciv0", "tgie0", "tgif0",
+					  "tgia1", "tgib1", "tciv1", "tciu1",
+					  "tgia2", "tgib2", "tciv2", "tciu2",
+					  "tgia3", "tgib3", "tgic3", "tgid3",
+					  "tciv3",
+					  "tgia4", "tgib4", "tgic4", "tgid4",
+					  "tciv4",
+					  "tgiu5", "tgiv5", "tgiw5",
+					  "tgia6", "tgib6", "tgic6", "tgid6",
+					  "tciv6",
+					  "tgia7", "tgib7", "tgic7", "tgid7",
+					  "tciv7",
+					  "tgia8", "tgib8", "tgic8", "tgid8",
+					  "tciv8";
+			clocks = <&cpg CPG_MOD R9A08G046_MTU_X_MCK_MTU3>;
+			power-domains = <&cpg>;
+			resets = <&cpg R9A08G046_MTU_X_PRESET_MTU3>;
+			#pwm-cells = <3>;
+			status = "disabled";
+		};
+
 		scif0: serial@100ac000 {
 			compatible = "renesas,scif-r9a08g046", "renesas,scif-r9a07g044";
 			reg = <0 0x100ac000 0 0x400>;
-- 
2.53.0

