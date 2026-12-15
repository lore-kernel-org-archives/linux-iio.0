Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344317;
	b=UOHP4g0s6VU3X7Y4utOc4rAfqfDhtD2cxkdv7Ow230mTiYKXnHCZe319EodTNq8hujeS
	 Nkg0DKR3+2ooiDLM53V+/OPes2jAfae2fnaEEfMrL3ekJRi5YqVSZc6FVLOlYzraN24oo
	 skd9fon9Zi2uEKjIGXdLejhXHD2C53CTRUlzgCzuxWtFA74TSTpr/hgWRkRSPKIHi5c/U
	 ETDrsbgodqSd91PgdkfOSb9ft/ZeuW+yKk102tV8DeRMpDc964KznWV6QdYu0KrRd6iT1
	 mAT+D8Mi79gt/qqIN2DljrGmrCvrCtPoAES9tkogWtDL5KaBoCEM8Qycz9AmeYD02ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344317;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=chQ69xWqHPTP63i/rxyfsF82/S/I1jW5r6cg9TVKUP4=;
	b=reHCBTxUdgkt8vbXFXE873xItEo3ftfDgvVwN1aUzTzsgkFn7XnLw53+323XAhqurUJG
	 mnk0glHoQkfD7HB39bJUgYoiVi20rLPdID7HyW2/1+YC6E83vS79K4xgHSDmELceSfFeX
	 9VBin3u8sbe83MCHQaNrUj5B9lYi/CD1fs/HiBIMxKSgvG9KwDKxccSPOszw/dYwelJUi
	 YHs2ZG0SHD9dx0oD5oZ/bwRcFds6DwcaxfnCMABkrynQSUk7IAj5y4Q7H3sx3QQu6hrzh
	 pHF7SqL+KvlmEB6I2vt7o/teYLNLkdBD3A+Y2GFYrTMVKT5B9ACc/2JMVIhiKbAFrjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SgEbdtnD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.1
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010001.outbound.protection.outlook.com [52.101.229.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA72606A31D;
	Tue, 15 Dec 2026 14:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SgEbdtnD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yXsvpMjkaj4sL6/MQRYxNkn/fZRIMiMhHzDueQFlee+g5AHmhUPwYGIOVpjP0tSj/9ExS04tQJfBqrLHj4rVBRkrYjRPfbI97Bmg0Y2nEcN+zZLbZ0O70doqIom+U8CpVP/JdznHPIG5ZeL1MN0NlnBMvSkIb51rZuYZPK2ncUJHkjNjAZLJXX5LyzYAutzo4wzU2nmZ1O1ZMeVogLtBWZAE2D4idLHFL8LN8ckzP+T/egju8/qsZdfXbAVBH3nf66oBHcNu7ox0FiLMx9P6NC3CWS9QXCLw9hzts5OPkQAMMiEHZ6Id9iVKSX0Qk9BXPJ3mMLDdmEdkNG9eWnRArQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chQ69xWqHPTP63i/rxyfsF82/S/I1jW5r6cg9TVKUP4=;
 b=vvUhLHiuavcafMT6vZ05zq18QET8gf+3TmB6V2/KHBt2ztJgtJY/KjKAkYQT96nERubCez+DC1ulTT6NfAqkwaYkcn1lcyhO188ugnyZ9rSgugDDB/B72Z7cMJlocbZFSy4WnHNjDSkdNCdFkhgIa9s+vO1AmxjRMAmVAPKPFv+GtDhIp73wSB7d6CDZqC8Tgs6dX0FvqJJpORpy65X2i6zCxYGniMABVWKK3er69LWmuJ9mdFkFaNJBSFRHt84+Fx1XMaTtTzKi7PvdkSBUx9Bn/XXtABVKl9SWzbPyqyMki3AkoD4f5/fxlSsQbLEmd+aHawn/SOSwibGjG99xnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chQ69xWqHPTP63i/rxyfsF82/S/I1jW5r6cg9TVKUP4=;
 b=SgEbdtnDymOOZY+G+oSOJZlj9asMDolEiSgHJFOJ7aDG2XqLEJCSSRIhOhfP3trqxA73zvZ2u8e+6MgwJSW40+U9LWnZnTsTvPSMQZs5kC8z1Q9NQRlydzzmwuvT3ucr/SiAVZ0pBt92R94mWcWryXXpPF27KLjy/Am8AVZZS8g=
Received: from TYCP286CA0304.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:38b::12)
 by TYCPR01MB10149.jpnprd01.prod.outlook.com (2603:1096:400:1ed::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:18:32 +0000
Received: from TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b:cafe::2f) by TYCP286CA0304.outlook.office365.com
 (2603:1096:400:38b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005621.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:32 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id D54B130002B7;
	Tue, 15 Dec 2026 23:18:29 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	stable@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 06/19] counter: rz-mtu3-cnt: count rising edges in pulse-direction mode
Date: Tue, 15 Dec 2026 16:16:42 +0200
Message-ID: <20261215141655.768327-7-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005621:EE_|TYCPR01MB10149:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a49544f7-0b1f-49d2-95ae-08df5ab64c85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021135927099003|261022113327099003|261026121527099003|261009223027099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	FHl9CXLRrHo5AqXcrSxSJx6uDdQIZ+s229k6jciiBNfHqfSe0JBHU/NeDrENdkgyXbfD+H8uh7aujsDaZ0wJfX+tGzMUnnLUDL+z/bcZZFG3qdnewsL15atcTJnrP/cql5tSGH8V1cbGJ6SyFfAnWAGTQtxjdiE4HJGgOpbLHmsnu1JCwkxZ2b2Pe8MPc8mhE3vLYJVWarrZ2Etu+XvHb/t1+tMOPSnytgFgd84L/Egfc6F53fbK0Klc8pgiuHZm9A1BawbKcfEkU+j5t2vYSjhsrYfkFpzpWHBBOoedi1dE0/mq5ze7aQ28lu/kpybV4bl8/dXnwTpmMLJU0c7KHjayMar9G2NefaVEOwROrEJX51EP5sqDWUjCFtCWcNIqEDz0sKpw2EVO6ZbPuFJyumHBxLfO9VBrRb6661pUkpvZbADZ9dmc0CHke8WCZg0B37ijwvWol2O6g1UnXdt9S8ih0mmlBzzsltOyQpjPFzevNnUIhCSW2hd7p7WnPSl5eF4RSAndu1Irq/9A+QBt1vQtVNhr8y2/bpcWnk5lKGDrNa5v6WJw5UORF4FgjHSGTgH1So8SW4TAWpEbeW9ea1u8CeXNkSr45FsYHxLN6tcUFnyWgLOCaOb4WLJn1I99a6zLm95JRVywSeu7FMDn9egCR5tDGrOHKIGEBvSI5nYhDk9qSLMiJDuPhKzvEYf35B9jDnul6X6UtyvKFxM1mQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021135927099003)(261022113327099003)(261026121527099003)(261009223027099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9yfqPG5VcslEJnw33Goj3NR5bSD4qUzc1WxWfyr7pfHe859zd8TomWHT1khXPoeD7R4+BEeYj+yP9R7bqbDic/vAi3sAN2XcNk8J5QAVtG22oaRoHtgOPari8FW7jBmUHIwzaJMT8cfcUyL97YqvdmsUNBPQ43q360nUMpjzx/LUi3GU6kmec6I0BkGSbH3linti0bu1WSBlCyuwAlBCwBFw82RDLZAjlwm6YXa8l/M1aWgNBqBL2R1/3y36xVrdSvc5t4/+/tqiLN4rQpFXeXoX28lBgDtGFWe2HUaAIzU9prMnCRbC/LXUUK7U91GTuyYjuCCtqnN6x3CZ+Uiz8jnGa+KjfJJhDSE9ibhE6dgakzHCBjyN8xNRAF5KlKypnh5M6xz8QLFWX6QPfB8R6w6MQk5ZnSF1opiC8JAndAX9KH9s56ZSrpJGwPbhdjHK
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:32.3757
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a49544f7-0b1f-49d2-95ae-08df5ab64c85
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10149

From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

The pulse-direction function is implemented using phase counting mode
2, and is reported as counting on the rising edges of MTCLKA or MTCLKC.

In phase counting mode 2, TCR2.PCB selects which edges of MTCLKA or
MTCLKC are counted. The driver never changes it, and its reset value
0b00 counts only falling edges.

Set TCR2.PCB to 0b01 for the pulse-direction function to count only
rising edges, matching the pulse-direction definition and the reported
synapse action. Set it to 0b00 for every other function.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V6:
 * new patch

 drivers/counter/rz-mtu3-cnt.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 6e0d64692312..a4a1a5c51850 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2022 Renesas Electronics Corporation
  */
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/counter.h>
 #include <linux/mfd/rz-mtu3.h>
@@ -20,6 +21,7 @@
  *   TMDR3: Timer Mode Register 3
  *   TIOR: Timer I/O Control Register
  *   TCR: Timer Control Register
+ *   TCR2: Timer Control Register 2
  *   TCNT: Timer Counter
  *   TGRA: Timer general register A
  *   TCNTLW: Timer Longword Counter
@@ -47,6 +49,15 @@
  */
 #define RZ_MTU3_TMDR3_PHCKSEL	(1)
 
+/*
+ * PCB: Phase Counting Mode Function Expansion Control
+ * Selects the counted edges in phase counting modes 2, 3 and 5.
+ * 0: falling edges, 1: rising edges of MTCLKA and MTCLKC in mode 2
+ */
+#define RZ_MTU3_TCR2_PCB		GENMASK(4, 3)
+#define RZ_MTU3_TCR2_PCB_FALLING	0
+#define RZ_MTU3_TCR2_PCB_RISING		1
+
 #define RZ_MTU3_16_BIT_MTU1_CH	(0)
 #define RZ_MTU3_16_BIT_MTU2_CH	(1)
 #define RZ_MTU3_32_BIT_CH	(2)
@@ -226,6 +237,15 @@ static void rz_mtu3_count_start(struct counter_device *counter, int id)
 	}
 }
 
+static void rz_mtu3_set_pcb(struct rz_mtu3_channel *const ch, u8 pcb)
+{
+	u8 tcr2 = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TCR2);
+
+	tcr2 &= ~RZ_MTU3_TCR2_PCB;
+	tcr2 |= FIELD_PREP(RZ_MTU3_TCR2_PCB, pcb);
+	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR2, tcr2);
+}
+
 static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *const ch,
 					      struct counter_device *const counter,
 					      enum counter_function *function)
@@ -280,6 +300,7 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
+	u8 pcb = RZ_MTU3_TCR2_PCB_FALLING;
 	u8 timer_mode;
 	int ret;
 
@@ -293,6 +314,7 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		break;
 	case COUNTER_FUNCTION_PULSE_DIRECTION:
 		timer_mode = RZ_MTU3_TMDR1_PH_CNT_MODE_2;
+		pcb = RZ_MTU3_TCR2_PCB_RISING;
 		break;
 	case COUNTER_FUNCTION_QUADRATURE_X2_B:
 		timer_mode = RZ_MTU3_TMDR1_PH_CNT_MODE_4;
@@ -312,6 +334,7 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 	if (priv->count_is_enabled[count->id])
 		rz_mtu3_count_stop(counter, count->id);
 
+	rz_mtu3_set_pcb(ch, pcb);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
 
 	if (priv->count_is_enabled[count->id])
@@ -429,6 +452,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 
 	/* Phase counting mode 1 is used as default in initialization. */
+	rz_mtu3_set_pcb(ch1, RZ_MTU3_TCR2_PCB_FALLING);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
@@ -442,6 +466,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 
 	/* Phase counting mode 1 is used as default in initialization. */
+	rz_mtu3_set_pcb(ch, RZ_MTU3_TCR2_PCB_FALLING);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
-- 
2.56.1
