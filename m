Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162683;
	b=b29WBPEmxT3nyGP+0EKWrJNXsgg315YVjgQr0CCxeKi4Jmo1aiCygH3BZfF0V2ipZfG/
	 v2BMZlOkUkT17AVBQ5xaJrfvlNAxI9aW+gH86pw7INOsSWrX+d+dtNe/P5Cr2qjmuWPsa
	 BcMNpmy2j+irMJfEq6zZpOOL/AiTKziVlzGzrXR1WXSnd2bvJZO8FVtU6Gi4KV0gTOX1G
	 AT93KboKdw/3NNz9Tc8vDOJTSDn+cEJrgKpyUdHkyERp8DZiDoTEpscVR89UNUy7KgK+v
	 3nIyinm/7nSG+BdN1sk3vE7iHpVe4V2iHg+8fberJl6sqT8PnU2ZmTy2DPtD99GhRNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162683;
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
	bh=cFhwkMP0pmwv7cx1l7eKU3eQBk26fhSQ6d2lGt9Wi0g=;
	b=49bAHgwMUMUX6+PZkv0P4DEtPxHtCf2cKkGTz1nLDABpHO26PkDd8dl/sPQsWmYO8wI3
	 +35ASGsBRQOCW8wJLzMFGFWmpolBDtJAIKx1Lf1DXGXSruLTTFz14DDiKu8Dw/LXQqYdH
	 u4gtBS42NpbcN+fmSTcQJJN5N+aTIM84sRrE6hpk3ccUTzvEyvag3QJEq9sKVb0EnUtqU
	 N6GW6rGebjr/+UFK7VgsKzD5M1kaw+BRh6kn1nHZGgB0IQieydkd2MIfgan1S+jVGICeW
	 LSmzEZydtZb0/4bGzMMWqYElK92nP4g3hiOx36zmt0NzhZ02AGZ3B+YdweNm/9ni93A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Fy6+Q7pT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.38
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011038.outbound.protection.outlook.com [52.101.125.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B27D606A31A;
	Tue,  1 Dec 2026 22:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B27D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Fy6+Q7pT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zn/dBmZ0ZDZiv3vPn0WUIxWOdKjSqzs0S/Qzr7+zXCG5XacihGmGcy+1i1m/RBR7RHuuox8zWMteruRMlcUZ+DPAlrd3fZErGhI5L2gQR1ci9L47qcFLAltf0D3m48WBortvtuQb7VTTnl9wDjOZx7dns6aooijwznqr4VddcAQWJFFYg54GBqGkWCvduItLmOZRTn9D9JrqhLmpaCa4c9OVlKo0UAlDQj1h3I2gJHtRIFtd2ZB4t1txtTf4482F6UZyWIAmKvOA4ueOWn2ZVbyBMBbmotYjj2K+dcIP5y7XMIi7rezwUVCEOEX6ULjUkNgaK1ANT0lYDfjkXd4QEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cFhwkMP0pmwv7cx1l7eKU3eQBk26fhSQ6d2lGt9Wi0g=;
 b=qL0Uz2AyuHZN/p1L7Kn4+dvkPFJe/w09lYug/pzvnhtMgWMVZnUVnDkxVFrkm5iIwlO3wkBSNpk5Ua2nqQ5OZTSXZ39belhtXJghz4XvmCb8nvjWTAOlesfQDETxhqDKXoIS41S43AebJ1D9URRU8aQQHlvQwzFgFvX2qhqFMzGaS+vyQRdsaWyqNQJ4QzMBTr++KA/4PilF9DXVaRhaP50vWrKA16NVG/kcd+PjIYd1pRperM7+HKXnAPmQjE5fWwqfHtEUBn7Vp6KO9JXGdJsJVO6kGd1UNDH3IUKwkHolCjWNfG5rlM1HB6jB1IB3vsJV3o/lA1k2IGSZ2keaZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cFhwkMP0pmwv7cx1l7eKU3eQBk26fhSQ6d2lGt9Wi0g=;
 b=Fy6+Q7pTc3TwVivpw34S0qePXzqXvvoLNG8GDUdHySeIvTy1uCDgaFIZLHoDqR4edmZuOMwsKUT7kVrHkbBKdp+XKmHYhwoWyAx0YCtJ079JPqxTmskvu2WaR4QKKZ8O+5g3C51SYBcoq0Xpe0UZTsk6WWyW1FpkU4K4LhUg9oM=
Received: from OSTP286CA0014.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:223::6)
 by TYRPR01MB13866.jpnprd01.prod.outlook.com (2603:1096:405:219::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:38 +0000
Received: from OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:223:cafe::64) by OSTP286CA0014.outlook.office365.com
 (2603:1096:604:223::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D213.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:38 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id C855E3000274;
	Wed,  2 Dec 2026 07:04:36 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 11/15] counter: rz-mtu3-cnt: cache direction values
Date: Wed,  2 Dec 2026 00:02:53 +0200
Message-ID: <20261201220257.647022-12-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D213:EE_|TYRPR01MB13866:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a813fb1d-a84c-4ab5-9996-08df4ff717ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	BaOfzTXT8QjF72Wfj6+ovoB6FFYOn65sLVPoF+V+m95ut7675VO9oY4WDlIErJrPhvqaDloNJL+E/6XE3sRW8vJ0D1T5PAaD66x/XLxnyFUw6Tz16/IYcWs3CbG39FRYpCQhhYwu7GnefsfBJkT6ACNPtNWtNX5bM4TlEPH0kKjcgvFyrn3I74Lc33jXSvtdWVpQJ1kZKYsxGBMMLOf8PNDOyxefUaYPIq/wU0UStEDUL4oaVtKDWbh2P4NmK8tRC64Ocnq9t7j1E+lG/FpWUQItWMiyfp1QXycjiHbOBwO6rswinmIBvXPv53CihU9gOmf01gSnRI4a/2bKoat/pEIb35Otxsl6IGtwALvzfGT/j77lwJpT6KhbcNP1V8EvZcE2EbNAUr4Chn5CN9P4/Q9GO0BuwvqF7aiST7a+xdaXuyQ4iK4MMJfrnNZnMtvHC90vkt53LXrhQw/Az04GjxvubSkvClIqgwN+DYerJSSO+FG32TlLL203BOF4hsH5iNwjhXOY6eBXFgOojJtb0aKhnzomeX3HxH58uc/vcPoicYXUBd952vQSBvoWE6YB7zy3vZcOGpuf7Q6qgomSqYnWvdejV1htfkBDZwXNqxfakDEjVUzOB04tGAY99bxsXtn/0FnbrIgPdyBywc2PgqWBK3EZK6xreWaKjjuGolXbRckMxiY5/xTVOgjiMv++AiJqI9Y3M+LpQYBhUsCpsg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TS2bYmNM2Tqn6g4g8A0n2ResJECPE5pLMni8yr40x2X7gqFm5ef6V3UnqEyjcVuULY4Z3MiVoRy+o0u4Egxiqomn687bsADwNrNPByqCzn8J7Lafmo9FdsoWof4MYePOxsHigByMKNsaaD+NOqjMML+iuSFtS0+5NLqgenDwUcIYNykxEXjIiNHXRdfH9pCSLRPAMCXHoDrLx/pe5vBKXPS+hOW657+FUgsYxpoIFt1N4R2PXhiPqSg+nKjdeMRuiQ3/D72+aqKESaYaRytmqGHUVb3V5/cj/uaORNviUH5bDu5f1gk5jIhQj+fh74uTGNH/p9Uro/Hhk8ldyKlqhQjXjtuMICQFkyt2qV8geAWVwB7kYqnqa7x4J4hiOP+6zDXT/aB2N920LcEpN9WZpCfuoV7BEHkd2P/cGFyDbumwv7Mc2EecTlFmih5ku1TK
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:38.6214
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a813fb1d-a84c-4ab5-9996-08df4ff717ed
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13866

Reading registers without the count being enabled is an issue as the
ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
with PWM operations.

Cache the direction value on every read and on disable, and return the
cached value if the count is disabled.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * initialize cached directions from hardware in probe

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::direction documentation

 drivers/counter/rz-mtu3-cnt.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 4b13716d6cb7..0213042525c7 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -70,6 +70,7 @@
  * @count: Cache for count values
  * @timer_mode: Cache for timer mode values
  * @mtclkc_mtclkd: Cache for external input phase clock select value
+ * @direction: Cache for direction values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -78,6 +79,7 @@ struct rz_mtu3_cnt {
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool mtclkc_mtclkd;
 };
 
@@ -186,6 +188,13 @@ static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool enable)
 				      enable);
 }
 
+static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch)
+{
+	u8 tsr = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
+
+	return !!(tsr & RZ_MTU3_TSR_TCFD);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -318,18 +327,17 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	int ret;
-	u8 tsr;
 
 	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	tsr = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		priv->direction[count->id] = rz_mtu3_get_direction(ch);
 
-	*direction = (tsr & RZ_MTU3_TSR_TCFD) ?
+	*direction = priv->direction[count->id] ?
 		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
+
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -472,6 +480,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	priv->count[id] = rz_mtu3_get_count(ch, id);
+	priv->direction[id] = rz_mtu3_get_direction(ch);
 
 	if (id == RZ_MTU3_32_BIT_CH) {
 		rz_mtu3_disable(ch2);
@@ -821,8 +830,12 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
-	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
+		struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, i);
+
 		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
+		priv->direction[i] = rz_mtu3_get_direction(ch);
+	}
 
 	mutex_init(&priv->lock);
 
-- 
2.56.1
