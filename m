Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162670;
	b=c89sqH3Uh0FQPQaV0o20XggSRHG5Jbwlv8lO2FlzkD/wolEBdxV+07LkaabEOWdRwq7P
	 skb+PV4Qu6S3R/eFt5LmNv529niWJ4y2UTiNYZjoqK04vvVD5VvulCOzeOVBPoxbUB1PO
	 +wvYWPk1IwpOUKVMwz1vDLRCWBSc5ptchQlwZ6j6GVTNXD685RnlEIRAg0JiwlcU8PYrl
	 GXfi7pWr9lOIQ6FQxMLNUZnRJLxzwtfEsYe/f0tYgTHUwa4Su0yRhTHyDD/WGQ6kA3vAX
	 mFENH9OGi8u5qsOtwhBTz/ILDH/yKy2JolNLUlYpt+eLFM7MPxz6x1a3P3yRBa4gmAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162670;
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
	bh=1rOvEQx0JvG9TTEVn8XxBBqr3Hpto7/ORe9iAssXu1U=;
	b=Oufg22TqGFwpT3mF5KWM7bGbAbznR2x7q22QTxpyhTpUzaIXgz9k+T9vMHkqxClo6cD/
	 lvfIpo09JeGyaroekbKXizYbAxuQl2NwA8l+uscmnKgy8JtFcOLYLGiJOGuKNchFw0IYx
	 YoCvLecpa2cWTELvscSqsL/J9yw6zVs0Yw7nLpvWrIuTDzilfwWtvYDNaKOtwTDvlYzaD
	 RAg8xOzfnU6S8LpIUxkZEtBKsAuFUtQXdJxUa1w+MVuS2x1ZDJhM0MkNK5sZa02dfr+By
	 B65tTXo6GBEYFiB3Y79tamtVMYYAGQi7L1e6m+aVplL5ESwU8Z5lEY2BHb/PHoG0nCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="FEVmx8/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.23
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011023.outbound.protection.outlook.com [52.101.125.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C065606A31A;
	Tue,  1 Dec 2026 22:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C065606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FEVmx8/O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ik/+fAXWQmuoe3cpoLIyPXlCQ1zveaW673Fgo18MmYqTffbdv1luz/cvWQpByb6fYISeEOrECAtKiIFt7HWwywEQ23qra2z1vdsbKJDWC7JtniA+bCp8wa8WemlgF6hN5u/IYBBh8VHD55bT37pFDNwxx78PeZLsHxNDSomnaDrjlgaPPqXu+ZGcLhJUsacHAKlE4iva0wF/i1baaXolQM5c7S0lbscYm6HUTR6fkvlboFIRMb0GHa+GjkD+sq0B1/sfBfuk70o+C/b4h9ApEgDvzlL7N/7IfpTTwM9rmajjXgXQYeuI0GvGfaFcv+a+btKNQrfpmt3lWrkv/KJr+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1rOvEQx0JvG9TTEVn8XxBBqr3Hpto7/ORe9iAssXu1U=;
 b=UXsq4Fwf8xa4UAlJtSgAAkO9mzAnlbBiLK61te6Lj/5zEv4KIKU91o/JZ+Lv5N0ujHA89ZV3D8WxCzNH0oE0OK+qxEbPG7pI+Q17kBulKkp5GG0GzcffwllrQab0aagoxsi0LkG6p2lQ+1KtVtWTD5O8LrXpQfmAMi9jfH5/vHn9+GpZVPuqOCYlGk0QWZEBtPRcN0zpRgGtevAY0hWuyBoIU4UFlN1fnIoNCQmpVHBQrdw+whi7ouBfpPE7+Rfnknttq6mV7rI4ICe2gtDUCRJTEW2Pj6l8P4fpYD94vDCWgGoBV9IJousDyb8uyf53FSUuACb10Ojl6cvL7DpLhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1rOvEQx0JvG9TTEVn8XxBBqr3Hpto7/ORe9iAssXu1U=;
 b=FEVmx8/OJIdX+FkHbpv1XqhNtXklRFJOvjfN9gbNsXvlPrBXVHnJHJVQu33/ryJuG+QNLrbE36LMsxgWxhzztHXyda3fdsgn+t5K5pF0jKqm2iTXTIhtq/sl/7PC7Or81NLVqLj+uAjfQgJkErX9s8TuZTnMxDWssD8gBFXEKM0=
Received: from OSTPR01CA0068.jpnprd01.prod.outlook.com (2603:1096:604:21a::13)
 by TY4PR01MB15964.jpnprd01.prod.outlook.com (2603:1096:405:2bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:23 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21a:cafe::2a) by OSTPR01CA0068.outlook.office365.com
 (2603:1096:604:21a::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:23 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id B948D3000274;
	Wed,  2 Dec 2026 07:04:21 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 06/15] counter: rz-mtu3-cnt: unify ceiling values
Date: Wed,  2 Dec 2026 00:02:48 +0200
Message-ID: <20261201220257.647022-7-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TY4PR01MB15964:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 71e5bb04-3d0a-4707-27e4-08df4ff70ef4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	TFUgSae2tR9ivD226EXnqrlQlhrfxAmm1fqaNJF3oUaYAA1qq1szYGlU4PNM+OZ+C71tRaClH7ZgTLe3TsqlxbjoL9+6FZfpTQMUnybC+Me2/I+/A7Ci5n9fVTdeNZv4ilW/b9y06tI1h4KL5uJAfJ0wcp07oA+cnEcR2BZTzM12uYP0OA1PrJuDEIbFoiSDKMitmQciG/93IuespUro8Hp/DOqdaSWYfEx4M0JTIVtXhyutAEMwL6qWCO3lYrBD7NIgIYzyL5r3uFh0LGSexFciiHKV0dnocBH9pFb0uRakdNLQpHK/w86K7YT2FMHt9qKuWw9vwjpLaw1QN4XSYli+esKKs+sqJjSWS+0YGIZ+gVDo2tHEXLMhY6itrC0Fs7VXkQ/CS/ckrXKuGUSooH5KsL/Mj+l4DDjS85Oiq2m8XOVdC17olyM/oeCXfBTYlxhsY/FF7gDjMnHu4UAYWxDbgbKcryIkMI6s4NjfAJZEO4dnmQCACCZTVHQBBET44+ZwSUaIBhCmuVAhH+/x5WBXbvMm+L3ddvnYhdFB2QT9QvsWSXh0bSnOVuSHXsEYPOmH7hHIFkmRhwqxPdfv/wzEG2u//F8pbQk+7mwfqTbCxap5G3hZYOqiM3YedKrQOai1b+86i+de3WcB2LET01mw8cmEJocT9zgb5o5dduR/5ofdTeJEKLMIbYwzWJj9PJtvHVbueIhVeqOb4pla9g==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ofpk5YJgvS20NOI8sKonudElR318QdNGVL8IakKmyH+739p6mosXcrDuIdnU4kvAmAckpuHBnA8z9iv6Qs3ztlYIppRuUrQ6lfvmaYZbCBs2do3Z98ozpF9zh8TOxi6EjiHkcU1XS38epheHYdqYiDGVsERQ7JeYZB7GuytUgQVwI8lzGCxc7bxfP4DsGHMUshtAVGZhmQiXk5jWaoWAgYtYdOELLq/17dpsuyyPFQvlEgb2G792rnWxSyX9V+aZNWO9tkJ9ILQUwP+iS6Wd+xlx9AvtWpKNTzYLTkDVBQdcSVzXY24pzvfcnjWs/wYDx815LdiHh+8t/7bhYM3gR+2foXEkDy2EvgguW54o6VY4UOdxKzD242Vag4+nryCOTllIg4SvRTOq9Rtc7UKyO3x0cOBViwTXJvyRT6RJUJpB8yAdddj0OED33Twx6The
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:23.5659
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71e5bb04-3d0a-4707-27e4-08df4ff70ef4
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15964

Writing to the 32-bit ceiling value clobbers the 16-bit ceiling values
as both are stored in a union. This was probably done to save a few
bytes of memory, but that memory is then wasted on code to handle the
two separate variables.

Move them out of the union and use a single u32 array to hold ceiling
values for all channels to simplify the code.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * no changes

V3:
 * no changes

V2:
 * fix struct rz_mtu3_cnt::ceiling documentation
 * remove now-unused RZ_MTU3_MAX_HW_CNTR_CHANNELS macro

 drivers/counter/rz-mtu3-cnt.c | 36 +++++++----------------------------
 1 file changed, 7 insertions(+), 29 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 23dbca3b5cfb..97bdf2d3d760 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -58,7 +58,6 @@
 #define SIGNAL_C_ID	(2)
 #define SIGNAL_D_ID	(3)
 
-#define RZ_MTU3_MAX_HW_CNTR_CHANNELS	(2)
 #define RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS	(3)
 
 /**
@@ -67,17 +66,13 @@
  * @lock: Lock to prevent concurrent access for ceiling and count
  * @ch: HW channels for the counters
  * @count_is_enabled: Enabled state of Counter value channel
- * @mtu_16bit_max: Cache for 16-bit counters
- * @mtu_32bit_max: Cache for 32-bit counters
+ * @ceiling: Cache for ceiling values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
+	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
-	union {
-		u16 mtu_16bit_max[RZ_MTU3_MAX_HW_CNTR_CHANNELS];
-		u32 mtu_32bit_max;
-	};
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -314,27 +309,13 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	const size_t ch_id = rz_mtu3_get_hw_ch(count->id);
 	int ret;
 
 	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
 	if (ret)
 		return ret;
 
-	switch (count->id) {
-	case RZ_MTU3_16_BIT_MTU1_CH:
-	case RZ_MTU3_16_BIT_MTU2_CH:
-		*ceiling = priv->mtu_16bit_max[ch_id];
-		break;
-	case RZ_MTU3_32_BIT_CH:
-		*ceiling = priv->mtu_32bit_max;
-		break;
-	default:
-		/* should never reach this path */
-		mutex_unlock(&priv->lock);
-		return -EINVAL;
-	}
-
+	*ceiling = priv->ceiling[count->id];
 	mutex_unlock(&priv->lock);
 	return 0;
 }
@@ -345,7 +326,6 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	const size_t ch_id = rz_mtu3_get_hw_ch(count->id);
 	int ret;
 
 	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
@@ -359,14 +339,12 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 			mutex_unlock(&priv->lock);
 			return -ERANGE;
 		}
-		priv->mtu_16bit_max[ch_id] = ceiling;
 		break;
 	case RZ_MTU3_32_BIT_CH:
 		if (ceiling > U32_MAX) {
 			mutex_unlock(&priv->lock);
 			return -ERANGE;
 		}
-		priv->mtu_32bit_max = ceiling;
 		break;
 	default:
 		/* should never reach this path */
@@ -381,6 +359,7 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
 
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
+	priv->ceiling[count->id] = ceiling;
 	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
@@ -799,7 +778,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
-	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -807,10 +785,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = counter_priv(counter);
-	priv->mtu_32bit_max = U32_MAX;
+	priv->ceiling[RZ_MTU3_16_BIT_MTU1_CH] = U16_MAX;
+	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
+	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
-	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++)
-		priv->mtu_16bit_max[i] = U16_MAX;
 
 	mutex_init(&priv->lock);
 
-- 
2.56.1
