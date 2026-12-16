Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431458;
	b=EbJW5zxj7mWBQw1WYApYWsaWo6SjPyMC2Hzill/JwXUdvAR+13vh+s2OVrrbcZ1Kl5oL
	 vgiFoJ8eb4Xwj+UYQaVFqvnu5CwKYYJyLED1NNTDEU6AvXbHsyR4GpA6smULk0NPzfKYq
	 qUtV370R1z/wdoveznPHvkgkpkbvTvzyu85MucfV8KMomHdnT8mSsyxsxeglnPcUHNyqh
	 zMQuPkbTtC2A6rgAp6v3xIhCeJ24ss07LoPl88qmiy9CI8AQdfiQCvbsYAQFfWmfO4kB4
	 2MiqmT82nBzUIVUp/U+xvXqh5tuPX2xa/JueO+xWRXzdN88EshpFeB2KD3q5M6SHmfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431458;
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
	bh=Xk2VWu4NbZZGPCT1qphg9Nwde0jSYaMj29C8ZWKJHLQ=;
	b=Qh3zI+XVUtQezkp86TiFblvW0NYMijCtFKhcc0E6xz3ptt3cgqCRPBXIUXX0eK/935li
	 79kZq3FFRTstffCa3z+qriR91wryOyqGd8Lwr3T7fJ34an9a2A/SOsEQ37ZKHhdeWRNbG
	 w4AT9EtNu19+RFdukqg3PkzOKXwxDFj160Wy+FCzs7q4VJbtXw2YHbAN4/suljAwa7G5l
	 2JFkAA958BoDAiAypTYFjMQoLj48CY1XeIJjOQ7pWxBBdL3UzpYeD2CbQJ9/JUD2+7Anp
	 TsPb0uwZnWHVl9RcOAVrVMS122I63E9Y+TAkXSUSWOqVztZzO6lyZI1KdRkUoyOdbXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cJOK6nDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.14
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010014.outbound.protection.outlook.com [52.101.229.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279A8606A337;
	Wed, 16 Dec 2026 14:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279A8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cJOK6nDc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1wGvo+kbUdbr/HHpk2MSC/RjVc/UMeoBAtcG2xqmuGKWGzYvLFpgqrgUwxztk0ZqYDre9JtI2cGWLd4FeDk7PsSI40vKJvvdLLa54PWaGCMUmubY1uPYzugkijils3vIgXA132JDvZtG57iDFnd8VCE6RruJ7ZW9xippAZFUfdgP6IurrrmId2O4yQb5/lJZ9NaqKc/L05q6h7lmZJlDYrg+v8lQt1VBc8CaJpRh5eBMvYbMHuw5P0zUck2ulic73F89yvZ6uQp7oR2uk4eysSvJ5o1d8rPyX6gkRql1V3MOf8mYKJXmHFMpFBrBe4YG7EzmRLh2s+qrXBwV5Z34g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xk2VWu4NbZZGPCT1qphg9Nwde0jSYaMj29C8ZWKJHLQ=;
 b=wLvzWbrblMz9g+mdenKJvyeBbiJqRFViWj5nPcR2d9Ay5pnDLAuVenPVkjbz4JkzXjqy9ey4SwWkjxVK9lWNiC9tN7XffMkncOKgX/y0PDiz4lkeVYsNn4oEmYk/XFTUb6bNd9NaVSpl8DUDSeubCWS1yBMNI6bB/IDXEJrhZAHuaY/xlAQepEDalYET48hz84deHnNrtL7Kx7UzYKcOOpGA0EoZiZBGOhKKsUsKbboZteoB6y3rLD0p7L4/8cKBxkeUWSGlTcVBiYyvd0BCNsXZG4XZ5pcZoPfuF070eTihZt7QUQA1d9O1yLQr7yRgR9sVSG1pFFlDMnK6jcoSjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xk2VWu4NbZZGPCT1qphg9Nwde0jSYaMj29C8ZWKJHLQ=;
 b=cJOK6nDcv8B7RgOx8gEpoMlFjtiqYqssH0astxIXNLMFBKO0v5FARfMDy85Tk+tNVqUmFoXVs0UNOi9ZW8vfs+Zg4KRzTnKm2pWwZITDOhNwQTbYFpVVbzi+cJ/P03wi0Q7prBWFBlqwhetjcUJ45tbipBUC3yMMKZ+fEWCn4OA=
Received: from TY4P286CA0039.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:2b2::7)
 by TY3PR01MB10143.jpnprd01.prod.outlook.com (2603:1096:400:1d8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:30:54 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b2:cafe::5b) by TY4P286CA0039.outlook.office365.com
 (2603:1096:405:2b2::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:30:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 14:30:54 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 1E268300024B;
	Wed, 16 Dec 2026 23:30:49 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] arm64: dts: renesas: r9a08g046: Add MTU3a node
Date: Wed, 16 Dec 2026 14:30:33 +0000
Message-ID: <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|TY3PR01MB10143:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a3311b26-622d-4a38-e446-08df5b81314d
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|7416014|22082099003|18002099003|921020|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	QJlHOAwvMw4N9dtoEUGb0/7D3vijqJgM1jO5op9VCLvvOI8j5n4AkPqE4LFiL6UkAPrdcls5oI0/ferv+llsb3XzCF+HcfN4wwJXDwxWYmgH3ppgle8GIHnxDNQTRSqpcUNtPihWVyV5yF6RYNLxvbMS9LLgTtNog8JualZk0vtxvnNKMPjTixsHHYA91s4Ltx89x7lXBArvIDqHl4QNQcFW0k2+b85O//ndtCokW1gEndMLbybCaG/AwsNN1LpBshdsoKRAi4LioEr73bKD8RCmK/opI0Za4x4udp2aB9+sFf9vmtkKG84H3EF9AVCjMywYM8l4+dhhREN7IfJ3wg8ZoLmeFGzzsUHIbO82kSc7IdE0mvsSWYo3Xp6KiWk4GcQ7FixqGhP1/JUUlugesxI+JZ3qnlC9PftTtbwU1xh3cudUiZeL21Xs2LD5YDgccICA2p95Il8DiIQxY3rOnkIxRclK363j9Jx0ZMrZjblkWuT6kixxrDjifbrEe+YY+xpkC4eY0Tl+TT8BFVJkLIrrM6w8cW8xWgoIsMRlBLfxFgC9uQ6WP0lQ6REjhBwazw1jb/U80vriPDzh5qMSAL4jy5Kt8nXqkVJZfup4zOtdhPpE3CAr02CumxMs+gWHbU4egfLs8AUYGzChHKeI5jyHUkVvHHKHujyS/MkDrrGC8Ebt44QAWsltwcRbIguzv+owt/fms9QUx6ZS72cX9uxjM6cYph+fXzb5xNGhQ1t6nIV3i+GiKALafwKyjQda
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	R5hTD5aMqAs+UvMNkgeLUdgkJUCD/fivFK9Q/6JQawcyGBro8DDOsnmWo0c4rS7pQJW8LIe1XCNGBHAR6uYZZnMjbuiC/Dy5iBkntX8pw6+epkfcgJzzRxUGJHOM6xJpr/VmWiAM5FRWzqpdL6papSZ9UOp4f5E7lVbStI1VEA5dCYpm20vPuQ0crvhcVOP/OS6AUZ8hp4KSN12WcPfl4Itz3Y6+2UZm6Atk0gxkZPpBdcmRQd9AYZChUp9d851jNbBePGGAgieAN6VVxe0QB3ptZtV/3H0fKVFrm1dRnlxGjGnGc6vuHiQEy/NjxngbC+ZeNi0ATIam7L91PiQfFY42zpwxq6R4oQQvAeCeLID88x0Nid+Ir4/ePmKxeG+IQGusBTkJPqFBZT92hOYWIEenXWBU7vMjxkhDiQHYXDXzD3wngEn5sjxqDc3UaTfq
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:30:54.5484
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3311b26-622d-4a38-e446-08df5b81314d
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB10143

Add the MTU3a node to the RZ/G3L SoC DTSI.

On RZ/G3L the ICU INTPMSEL{0,1} registers control the routes of
all 43 MTU3a interrupts to the GIC, and 29 of these SPIs are
shared with GPT. None of the MTU3a interrupts reach the GIC at
reset. The PWM and counter drivers do not use interrupts, so the
reset selection is kept.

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

