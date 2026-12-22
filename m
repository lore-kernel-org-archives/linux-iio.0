Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928539;
	b=BrXkdo2YCtkkts/5RVCuT6xQT2N+Jfqhnyg0r9VNfzgF1xMYtqY2+kAH6COUq5f0Bl1J
	 aNrHU93lt0YISbYGr/qnLKCQwBkrqehorrxtz/cups4TNT719+TVXoQYla9CB9116X5Nl
	 ja2kZt+UnNccPVEOf0voAOyio7+hhZToPbGtCQ5cP14y7/FM44aOS+mNXG8qE+Hu040ix
	 JRRCBnrr48RPDoEiGZHD6pdOhd0Rk96ABq/663b/V//40bX/O2zfy+P85ChxtMwle9yMy
	 KBGnfC9plM+Gww/HpsLD4e2B7teWl2TNoYFnHE9f8FTxygLXanZw3G6BqiUbLIoIGVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928539;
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
	bh=1CINWGHnp08SFyeVtXdls4/UC6mcta5kJnXCMEFeva0=;
	b=E9S33jKtb2yEoE8syKM25Y+Ans6FRQ7oKK2q2N57884hezD1rOPoua4RmgL7AfuKk4zB
	 aultc4wkdllCsvN8eyQBNBU/opJvzg8R2F+33peN2tlNkEJ2FsyWhzFcRsN1Y1UcuEiZI
	 Q3SNk0P/Ub+BmXGGZt5f8IFmBZsLzn0RXLcpnlXqqKQ5djZdk0KrF48ijuahbbsfZQ3Wb
	 Ag2KFu9iA+Mlo/D9iCStxxxQaFL0bfR2Y1TuxbnXpG4D7I47OEmgkVH9D1/8hgYogh34l
	 +C77T3r5x8LDi6a8tf/YIt9A5HnngLDxeqKkBW65PTn5H7L4K4thhg/rk/3axUjP6Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=o7idVGRy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.10
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011010.outbound.protection.outlook.com [52.101.125.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85160606A33F;
	Tue, 22 Dec 2026 08:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85160606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=o7idVGRy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E6jj165iCaM9WvxKot/UmhsYu4eGSPyeReR8D++FOfVKA2+geim9Wm8BlFBau3K6jb6OfAOv7/Kpm14M5KVQfsRezVi/mxzkw7uI+k1oJCrPvXWuzzTEvVJHNMwHM3mepovFYmHIVGkU92Vwq3c1ZAAPkz6qymAmkXBE26EGwOWpj3BCBio7LVqGrTLXZtH6LdEt5uJ0aTM6vQNhQ5vPnH6t2BBj2zE6oMXKuoCO6bexuC315V8K1xR3e/qhfA0zukV3sV1QEDF0pyVEY20cQ5SBn/09Pv5GNQy+AigLGOL8R5IvTVgPQuQj+2LsH7u8mFdtSxsN/BArlvLtOE1neg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1CINWGHnp08SFyeVtXdls4/UC6mcta5kJnXCMEFeva0=;
 b=lz858PhWVWFl5WZC4Mr49hfc6XqXBtaUU5XaG9Y1ZByH/AKAK9EEpRqGdDexmUxI9h4sJHQkd9kroFDWkh0ck8zkh1ovIN1BsQ+pA33Z5odTevvBAKC6jpfgWfsPeAu2L//yiH0ObWn4AFOTRNa2FakKQxD+WT52jWFDhrGgSn9uiQgLfSWz/OPUxelgbMbKl3mctASAZVfRnXVjJxLJq2f8/Ggwb/cy5kEmzOOjfUT9mXzFtYbXpjcohjtFcXzw9PkMmIMGfn0DkIKB41EngIHTGweMLW3TlqT7qK+biXVdnPnpLhms2ngot8zxBpUkBZUp36u9/5muOQYO4CBaVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1CINWGHnp08SFyeVtXdls4/UC6mcta5kJnXCMEFeva0=;
 b=o7idVGRyoA4jFCcOy02MWBCcVtbtplGGxU0tPhTgZHY5nHE0sk5KCAIg2XsfmgFqv90C5Dwfh0QAhQlzd0n6NTmqOC+0gPpFF1a2PVVYyPRbyv+9rI1ddOIXP3IFiUBqr7TvNA2S4gM4iz7kdvZeXDOQtJZTCZGbIuvC8vw+6N0=
Received: from TY6P286CA0031.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:3b7::12)
 by OSOPR01MB068512.jpnprd01.prod.outlook.com (2603:1096:604:4b5::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:35:34 +0000
Received: from TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7:cafe::65) by TY6P286CA0031.outlook.office365.com
 (2603:1096:405:3b7::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 08:35:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005023.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 08:35:34 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.81])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id D8A683000241;
	Tue, 22 Dec 2026 17:35:30 +0900 (JST)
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
Subject: [PATCH v2 3/3] arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD
Date: Tue, 22 Dec 2026 08:35:16 +0000
Message-ID: <20261222083516.148366-4-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005023:EE_|OSOPR01MB068512:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 2811d439-dd87-45b2-d29d-08df60068bf6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|7416014|376014|56012099006|11063799006|3023799007|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	45hnlJEZkdq57c3BKp7UMQdNgt9dAhMXOgn0eQJGT0mTLOglo/OIs10k6cIIEPJN/ayokXuZyUqCgAdfaUZ/aVQd007702gZeCpq+JfkwSn1QF24tyBtcxkU9wlWjESd4Pd5/5LlN8abmQc0TZCe0uNer+pkFewQPeTR7Ety6Ug5dqbfzVLl8rsrtGSHPiULUV4C6Fm0+xRPonHFGa4dxXXU+Lc35J7XthcLDnKOTbz6s22nAoYTaQBX0juikdVHNC4I2Zl9H6Cfxr2nRN5Z0TGpx2mZgnd9I8FiKXAirGVrbzrG0XWsdIxHOsTOl3c230C94dyQwskxaH0i5t/xKBn2ozVEw3mgr5z5hYZM7LvKI2/DgeqRzCnPd3GjPIkHxsihzmYoqAziEBAhX0njmxHKFbXggYgewWJG4Segwj6DWl4YNOgx9kfDtjt7AQRsH242AFWoQLgqGIrXlZEHJ3Inlubmr5EJo7jswtwUU8dpu2yhkmO8XMDMynr2wsIOtGDagCkNlvzFSQiVI4H76Iawe9kAD0tfaalXnO1127vCupr3etKBmrpcIQ7KuepMCrZ6ugC/wyRrEGG6tZ1IrHUCbs3w2Grt+YTUmceAKe1Ekx/q20SGYnxIfVnDoIzpzdc+hNLfGLmlSeRPrkbfjJo5Jssg83x8r955szpt3J00OoFZi7Y/ufkmEbMb4y2ABOp3fMlA7OCiAl8aG6oRXA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	E6dfyjudJq76IMPZQ8zZ+tiYDO88X4OCzXuovxJmaufYnLQLz194uyo3hJA0SbDiiKoKOMWuWvtNTx7o2m/u7cmYtAoBTgcbvkKgXDVsLEE+V0Q5QG/oUpV2XIhhaeNf/jFp8kfFtT0qoTF4CG1ps4FBCsqPIYUU81G3qEb2nspT7XAQoiQRHYPNnVEFpqLPfuO+MJg1dgVqlBBcM4s5nZOPXQ0tZ09m95NG3vONHSuzux8lE9+9h+AzXrw6M9RjwRr9HYIj0bkZcmOAdbz5iNacU753eldzcRuTKMOT9nx0rMlPx98jzz7L2qJ2T3KzCoj7XiGCKktrDCnsJYYdWLPr3ttWIfhgHFfmOsWaaHT3nEv7fVy7Rk5lbCyFG3cz/JATdP2c8qmyjIX6HMBddqOsMVCdp5uEGOKks5nY/yywCMKJpRwBBftHcfhes6Q2
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:35:34.3673
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2811d439-dd87-45b2-d29d-08df60068bf6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB068512

Add the MTU3a pins and enable the node when PMOD_MTU3 is set. The PMOD
GPIO8 pin (PK0) is used as the MTU4_IOC_A PWM output, and the PMOD
GPIO13 (P84) and GPIO10 (P85) pins are used as the MTU_CLK_C and
MTU_CLK_D counter inputs.

These pins are on a 1.8 V supply, so set their power-source to 1800.

These pins reach the PMOD only when SW_SD2_EN and SW_DPI_EN are 0, and
PK0 is also used as the CAN0 transceiver standby GPIO when
SW_GPIO8_CAN0_STB is 1. GPIO8 and GPIO13 also need the carrier board
switch SW_M2_DIS.4 to connect them to the PMOD. Add the SW_GPIO_PMOD
macro for this switch and describe it in renesas-smarc2.dtsi. Stop the
build if PMOD_MTU3 is set and any of these options does not match.

PMOD_MTU3 is 0 by default, as these pins are general PMOD GPIOs.

Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 .../boot/dts/renesas/r9a08g046l48-smarc.dts   | 39 +++++++++++++++++++
 .../boot/dts/renesas/renesas-smarc2.dtsi      |  7 ++++
 2 files changed, 46 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 21fd0b3a47b1..ca5f3a7e544c 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -15,6 +15,7 @@
 #define SW_GPIO4		1
 #define SW_GPIO8_CAN0_STB	0
 #define SW_GPIO9_CAN1_STB	0
+#define SW_GPIO_PMOD		1
 #define SW_I3C_EN		0
 #define SW_SER0_PMOD		1
 #define SW_SDIO_M2E		0
@@ -23,6 +24,22 @@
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
+#if (PMOD_MTU3 && !SW_GPIO_PMOD)
+#error "PMOD_MTU3 requires SW_GPIO_PMOD=1"
+#endif
+
 #define KEY_1_GPIO		RZG3L_GPIO(J, 3)
 #define KEY_2_GPIO		RZG3L_GPIO(6, 4)
 #define KEY_3_GPIO		RZG3L_GPIO(6, 5)
@@ -183,6 +200,15 @@ &keys {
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
@@ -220,6 +246,19 @@ i2c3_pins: i2c3 {
 			 <RZG3L_PORT_PINMUX(2, 1, 4)>; /* RIIC3_SDA */
 	};
 
+	mtu3_pins: mtu3 {
+		mtu3-ext-clk-input-pin {
+			pinmux = <RZG3L_PORT_PINMUX(8, 4, 14)>, /* MTU_CLK_C */
+				 <RZG3L_PORT_PINMUX(8, 5, 14)>; /* MTU_CLK_D */
+			power-source = <1800>;
+		};
+
+		mtu3-pwm {
+			pinmux = <RZG3L_PORT_PINMUX(K, 0, 14)>; /* MTU4_IOC_A */
+			power-source = <1800>;
+		};
+	};
+
 	pcie-clkreq-n-hog {
 		gpio-hog;
 		gpios = <RZG3L_GPIO(G, 6) GPIO_ACTIVE_HIGH>;
diff --git a/arch/arm64/boot/dts/renesas/renesas-smarc2.dtsi b/arch/arm64/boot/dts/renesas/renesas-smarc2.dtsi
index 234ca287ed28..85871591379c 100644
--- a/arch/arm64/boot/dts/renesas/renesas-smarc2.dtsi
+++ b/arch/arm64/boot/dts/renesas/renesas-smarc2.dtsi
@@ -31,6 +31,13 @@
  *	0 - Connect to GPIO9 PMOD (default)
  *	1 - Connect to CAN1 transceiver STB pin
  *
+ * Please set the switch position SW_M2_DIS.4 on the carrier board and the
+ * corresponding macro SW_GPIO_PMOD on the board DTS:
+ *
+ * SW_GPIO_PMOD:
+ *	0 - GPIO8, GPIO9, GPIO12 and GPIO13 can drive the M.2 control signals
+ *	1 - GPIO8, GPIO9, GPIO12 and GPIO13 connect to PMOD (default)
+ *
  * GPIO keys are enabled by default. Use PMOD_GPIO macros to disable them
  * if needed.
  */
-- 
2.53.0

