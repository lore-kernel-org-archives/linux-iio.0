Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431463;
	b=gi/A4J6F7nLTxx7Xc0K1QnRYpceayuQxrvvRTRqAKbiSTxn5dxisk+++7Y+PTKHY6lWe
	 aHFqFuUg1vEqp9yeJXuP8+njt2n4Qc30H/WrnUPBhpQnL1+ld44LWlLM7ggbmIif8R129
	 JxO9k2+aX8keL77Oyeu0I/nm2JW5MdR8n5metbwo9cQgBPDFiIccsHCz9AaYR7rM1bz5D
	 nJ49/P8bxXokAPRUWEKb4C/EPIIaru+WTHy5mpYNFcfE0rSyJhgo5XXrJDkyqCHLfWBZ/
	 9KobGULxNFSJqZCED9cPcY543xKMFuMu6Ws3Ftur9CRqsmXfn+YQ7G60TV/YrRnfEQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431463;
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
	bh=5N6NG9IQE09Zo6Td+qYVYu6014tEnMgBHLK0N4nrVko=;
	b=rDwxtOOfYgRsSck4z0oTo9EQtHhzYgmsljU76CjVq1Tr9kVQIcS7ED4DVjL6NMnWljNq
	 X8lIfkkFV+Nz9xSZkx/6KqCCohtQuvL/NMxjrz1o4Pxay1x92B6etAdcPbkdXWo9YA+6F
	 Zr+blcybM8YmriFrxf1VMySwCjbeSKSbauGiYpO98J/OkMXUk94pKUy1JQ69WxOmv6Ke4
	 xLCZW0atphrex79gc6Tec9+66mBZdgxsq1gvLKN+YMrbhC28Rm1G5Xp5Wd10hQ4cBsnrs
	 +QOfnth8cFYZFSf9JB/RTB17ARZQoDghRdROKKJ7KM9gwdRbO6I7w+/1piPh2P7eE4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=b0Mz9YeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.69
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010069.outbound.protection.outlook.com [52.101.228.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88759606A320;
	Wed, 16 Dec 2026 14:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88759606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=b0Mz9YeQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OAnGmgsRocsJFDFuYqoBBP28anKkB525+61Olf5mUcQYTbrnrKQn+FjDrnHBzKKrflFrjUTFfi83yKhllF2rBllV86fzDumjKPkeqQcfklUaiWvV6nPdqyYtJphQNkrklqgxaXVSFDUfkIeVlf/Lkx21aka2n1u2ma5I7QmXcdfxTw7I/82/GFSB2K/DMowxOKcUIx1CGfHc+Cc3Ykpw6aNAYshjv/6lT9y9YZuUXOhpq6Dc0H3VRR/EGtFaGxthdhL5mej8cxw6tZa68Az5K+SSJcjuy2bvGM99s7mfEFmExoZ6sdzaHdEAxHreYmnRjViIuv0vVWuFnyxPI/iWhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5N6NG9IQE09Zo6Td+qYVYu6014tEnMgBHLK0N4nrVko=;
 b=ehJ/6AF52r1cw0qW/KTctUIv+GZQkfG+tSE4NWaN0v2Jli9tytrvogrIMD/BFi4GL07XqvC1S65k3aHlDWzcWlYoAJz11SCBqdOrsS+MmR9xGoyHg5HoBT6sIhDghvAvozjxmbyr6xstrzY/tNMFW9oVkpMBGPsEwGw+ahj8twcSirobD3nl379vwqO9MiH/qj3QnQHsAgYx3Wa9u3lMjH6Hp+WvmVH8gBn6JTSrOeZ8+2ZyCKlSXS7AMemkc/g3ikRzGdaGyo6WfyzHxqkhQzsaqbrWYsqe31p4vVLmurFEL0D4Zf/8iNafCTTrJx83qzkSs0hiO7FQUhzNIU/3eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5N6NG9IQE09Zo6Td+qYVYu6014tEnMgBHLK0N4nrVko=;
 b=b0Mz9YeQfR/ZpXGN5CUsoJq73Ha7lpvHZgnAyesx5RHXFhv48dxQIU6paB3QTlkK386CLVI1CjrKwxxTtnFK0jBqjzvDhIIuA6U9T+VrQg+VVQeYem/zhV9frj5oaiytU/zoWup9oVyPBFvWq0GF4vEC9PCrHI0Swq4PZIBeMOs=
Received: from TYWPR01CA0036.jpnprd01.prod.outlook.com (2603:1096:400:aa::23)
 by OS9PR01MB16888.jpnprd01.prod.outlook.com (2603:1096:604:40b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:30:59 +0000
Received: from TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:aa:cafe::99) by TYWPR01CA0036.outlook.office365.com
 (2603:1096:400:aa::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:30:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4C.mail.protection.outlook.com (10.167.253.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 14:30:59 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id F3E8E30002BA;
	Wed, 16 Dec 2026 23:30:54 +0900 (JST)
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
Subject: [PATCH 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD
Date: Wed, 16 Dec 2026 14:30:34 +0000
Message-ID: <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4C:EE_|OS9PR01MB16888:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ee44e933-7d44-4b2b-5dde-08df5b813436
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|82310400026|1800799024|7416014|18002099003|22082099003|921020|10067099003|261102123227099003|261009223027099003|261021121427099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	4gsHDxuyTt/PE1xfIiUqE3KqqY8qezyruUvE4FttAhIHe5iwGbbq56KJngweLJMjP9kp1LGgaGfnH4W6+igYTP5TIR5v2hsSwF9SuLba2r7qrSQ47TLT6rS3E1VZtWwWPm8EOooQDeWvozUdVPxkJEKS2Pph7FvDBFALIkVPRpOC+zoeZWRJBnIwFZY6aEWeAvYL3kYhsw29bbA16MTdz91M6pIMQs2ek31RXNMKZlXAXLp0UVsP11QY8kZjODBaua7lpom7Y8DlFnM4ek0KgEkwpJYj63UMZCFBUknv2KBBa6SJS6gm8dHHy/d1h6LVyJfVE4yEEaJqtInorbK3DUuknymCNMVhMPHJjjytnkkkWHpZFHczH2xrc+VDQo7JgFB6wOnjA30bv2bC9BaAhXpEw31sq2+IDS1OAaL5mGQwUCnOcet0jgyqmriQw8gpKYpW5pLYaoIYFvKoXaIeNXyOQmnrfwWyZ9RUrtQq4yUiivB4qoZNDUO+1TsEOFhVpcyMZ7zcm7aakjGOCa+wb/Aw5esuaWlbvXOd841BLGdaqXKdfEU0ZQ0xOFEPQoYdhlKLWzRHpAIBFCebWepbzBgx46DmhCFS+m+7bIUS8jVF2ftxlOgsQHT/ZMRBqPLylRfVhHlawcMwfJnlq1rxqyghQ0DSfO8Uf45IR6ggdAQBIhoaOUjbaaOf/FyHfuC/a4bhwRn1LMltL4cDJrlz+OC3vu8gN8nvImpeBhMrQ+fnnVJRLbvEozwoGgsFw1/O
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(7416014)(18002099003)(22082099003)(921020)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3J6M6tkMz9qCxuS06+ppSA/vKeZr054DvGV3GYZZhj49JgXtJUEWFyGTahoB/XADYGUMmtn96COUHPO+50ivPKVFop9i25zjXX74vCgV63uFI3E/irRKbv6/hzswZnwVxaQYvkKaRAHQHO5pSCLlVJ3O7H/aFmmn1GMmCr5tYRPE0QKHuOfJAtcWmE62MiGP2Hkp2xArAmWBhxE1jIj/pH1WNlFR81ESCuRSZznUzg0Ya1YXH2xTStRL40r5coRwi3ZjKSNKXGL/oQS233UqW1x0/7JshkXeNdjVsZXVSzhKxfNHtSakmhi1N4ufDSMpJ6bOfvvqu20640OfFlSOg2rF44UXBhVP0l004MLBWjK3JHWTR0WDTboF3r+b/s/a4OkUfaRXps2cDEswtgZmIkYyAKFZZEMHJmh+nUbBWgKS5aFjXhfTabHRNxad8pyy
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:30:59.4277
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee44e933-7d44-4b2b-5dde-08df5b813436
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16888

Add the MTU3a pins and enable the node when PMOD_MTU3 is set. The PMOD
GPIO8 pin (PK0) is used as the MTU4_IOC_A PWM output, and the PMOD
GPIO13 (P84) and GPIO10 (P85) pins are used as the MTU_CLK_C and
MTU_CLK_D counter inputs.

These pins reach the PMOD only when SW_SD2_EN and SW_DPI_EN are 0, and
PK0 is also used as the CAN0 transceiver standby GPIO when
SW_GPIO8_CAN0_STB is 1. Stop the build if PMOD_MTU3 is set with any of
these options.

PMOD_MTU3 is 0 by default, as these pins are general PMOD GPIOs.

Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 .../boot/dts/renesas/r9a08g046l48-smarc.dts   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 21fd0b3a47b1..1c2f09eead05 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -23,6 +23,18 @@
 #define PMOD_GPIO6		0
 #define PMOD_GPIO7		0
 
+/*
+ * To enable MTU3a on the PMOD GPIO pins, set PMOD_MTU3 to 1:
+ *  - GPIO8 (PK0): MTU4_IOC_A, PWM output
+ *  - GPIO13 (P84): MTU_CLK_C, counter external clock input
+ *  - GPIO10 (P85): MTU_CLK_D, counter external clock input
+ */
+#define PMOD_MTU3		0
+
+#if (PMOD_MTU3 && (SW_SD2_EN || SW_DPI_EN || SW_GPIO8_CAN0_STB))
+#error "PMOD_MTU3 requires SW_SD2_EN=0, SW_DPI_EN=0, and SW_GPIO8_CAN0_STB=0"
+#endif
+
 #define KEY_1_GPIO		RZG3L_GPIO(J, 3)
 #define KEY_2_GPIO		RZG3L_GPIO(6, 4)
 #define KEY_3_GPIO		RZG3L_GPIO(6, 5)
@@ -183,6 +195,15 @@ &keys {
 #endif
 };
 
+#if PMOD_MTU3
+&mtu3 {
+	pinctrl-0 = <&mtu3_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+#endif
+
 &pcie {
 	pinctrl-0 = <&pcie_pins>;
 	pinctrl-names = "default";
@@ -220,6 +241,17 @@ i2c3_pins: i2c3 {
 			 <RZG3L_PORT_PINMUX(2, 1, 4)>; /* RIIC3_SDA */
 	};
 
+	mtu3_pins: mtu3 {
+		mtu3-ext-clk-input-pin {
+			pinmux = <RZG3L_PORT_PINMUX(8, 4, 14)>, /* MTU_CLK_C */
+				 <RZG3L_PORT_PINMUX(8, 5, 14)>; /* MTU_CLK_D */
+		};
+
+		mtu3-pwm {
+			pinmux = <RZG3L_PORT_PINMUX(K, 0, 14)>; /* MTU4_IOC_A */
+		};
+	};
+
 	pcie-clkreq-n-hog {
 		gpio-hog;
 		gpios = <RZG3L_GPIO(G, 6) GPIO_ACTIVE_HIGH>;
-- 
2.53.0

