Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817673;
	b=rYPjRZupvjmSEE5gv7QeiSAXZV6qTdwPttR/bQVcLWL7szbLVKRbKzwAMC5kR9j55+xc
	 vftctelFWXdDbhG6m6HRy+FySw8gnxQPNgJnXEZn0mTXxBso7yJ3HUgr48CWQIdDb4V/w
	 thIbPVn6Y/cV0R31kap6iRvZXqLPHASCizXEaavQnhal5U0W540OfbMba6FHZqTnePfBM
	 9r/9n1RO3oDZ8m+PW9tGBgH8pnZpq6BXdeFyTeSc6T/dEAm/zs87JBqjfEYZCo/KsJMn7
	 sYV7018P1hH/h/5mF1kMpjLtwZzzUADwdYMMiG/D7+QNTnv5Z2Slg+jVfGcX0ToI4cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817673;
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
	bh=RT6po2cCQcr3P31WKsH3wboUMmOCW+nWTVxMXfOeggU=;
	b=Glsas/k92ZvgxC1WbhvKVIfgy7rYsIauwGHQUvSoZlOGZP90H+vyeDUSP5j/D8q9A/tP
	 1tWeM9YTJTbO7uQjAoLrb1BYBSXHwi9wKKu2rZGbTtKwRN8yXmyN1MoJgd0XBNrZxEMr/
	 JV20V/5BGOq0QfipZNo1if6pakGbhdd5uR5Q8kC7U/A0Xc+4kDsdrixz/PlS5iEEl5cFq
	 BDkw0ej9P2oJYU+jwWJdoutzrb2NYiGgtufDYdlihX15FGa4xuZHwm2Uie5BPniwPbT3u
	 +mk/46f2xdoMVaeXvivffgGphIpCwmgtvPEB3KYXobLbeVKmPw2F5s4NXTryCaAupPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xdb4RVf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.60
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010060.outbound.protection.outlook.com [52.101.228.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC18606A32D;
	Wed,  9 Dec 2026 12:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xdb4RVf+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hUKiaGArpUrMlCIj0fMyc+eTwzLKXHWkk7Dmwl/IT6pvBfF/NZ/9eVVkaIjC7hbfAZtAAs3SpufBOtbUbOmgUIzc5a8azVjnGIUifZ0dSAWmxPpYjWIh/t2gVkRjNJODBPMLFlNUFcnY5d7+gmoUPqxKmZJnRpSnhsgIzllFi+XGCqMlfn7dTQf7kGPuxH5LXBfmkuzwTewF9nFsfBskwZRzQZIgdHmpBjrp+jvp+dle3pxPRPIySzmiBMmpw2HJI2T2pl2bW1eX8Kyr3HqDQR8JHYY2ZOKEp0qT0u1SZB3Lo+Dzaznfc2cVZfoWp8a11cS/0gjBwmtmuZdKffxWSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RT6po2cCQcr3P31WKsH3wboUMmOCW+nWTVxMXfOeggU=;
 b=Gqhe4y9HUQ7Cg0Pq6ZI2+3CyowYd2lq27NIU5jq3aQozGoq4P0lih8rPUqnI5bNa4R96BXeTPorRn1c1RD+WBBRJUK13H3VmMOOkejfU8WNn+pfzmoFyCzGvcHfPcPw6YnAn6H0vTfZAi/8K0wyBqOxOXgSR1Ur2rKwHsPXvqkrZqfex8yEiDZudZWNf9BSIW7ZjOG305iLU810pGN/eq6PoHWQRi/qyXxKerb6Lbhybxpckm9BqvO7URasnQ70RGsdLPkyb6dgzcQ38DqZ0mHNQinO57TCARm8mwcCx9K3VSUAkO3kgAh2YujVY4LVnMbxGy7BNNTEE8+pHAsgyCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RT6po2cCQcr3P31WKsH3wboUMmOCW+nWTVxMXfOeggU=;
 b=Xdb4RVf+qXCHHQD2T5aqQ4qFPdhzDOPKVQK2dFeIcxe1BWOu2pfIyESJG792hkPQUY4YyRDT0pbYLT5B/XO16b9TSdrEVIZUQYpqt9xvbklSSSNbk1XhgkxGi+4lABBMAW7zYschoUN8X8LS6HskSGcz56dXpc55R3IQeEMniXk=
Received: from TYWPR01CA0018.jpnprd01.prod.outlook.com (2603:1096:400:a9::23)
 by OS7PR01MB17824.jpnprd01.prod.outlook.com (2603:1096:604:441::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:09 +0000
Received: from TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:a9:cafe::93) by TYWPR01CA0018.outlook.office365.com
 (2603:1096:400:a9::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF0000501F.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:09 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 546FE30000AF;
	Wed,  9 Dec 2026 21:01:07 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 07/16] counter: rz-mtu3-cnt: unify ceiling values
Date: Wed,  9 Dec 2026 13:59:30 +0200
Message-ID: <20261209115939.3587933-8-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF0000501F:EE_|OS7PR01MB17824:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e3b397da-bf03-47b9-cded-08df55ec1cd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RkGb360Rc1567aFQLm+haEUAECgZbb2vUwX7A7bb8rAfhZULYJMd2WAydEDg7ZC0n2nBRfMAZV6kUoKag7zxrsFUu5F4ZlptBjSoVAgfl2lclbUaxtPLbg61PdfAFdZi8aK21sk1LgATTgYCGgjTFX2hjVyvz7jnfC1crKBvHKSQoRn3isdINYizNllG8+sfjocwmRbwxqRoIGM9JSOUSAcioK2pxgn4eZIPjAZaDI4tHnaLrXyORj3M9rjqGtK2fPuvcjOo2ECk/b9zZHGCU3WQJ/fYoSvQi2iCnzrsS9jH/W7Zlv4Tyesm2dsiH8rb6q92APyrnhAXndymR435949CY5O9cwya7TZr19zXQrMRk5aSJOTYWivtQ3k1Vw0/XMzPgNz3BXRL70WiZ50XIazvbiSn+EtRw/6SLo9xYLK4VMlsuAobHFk+KHx98OzMQF78KnYAGGX6CBmzhb1uGy2X0FRGo/o6uw8T8YWjjqhmfU2oUaVr0ODY4FtcMSC5b2lR2TaGW6+Jy7Gn3z+3obxoM1REtitlmf4qCdncrgJnLuHOS0+IgGwoxXxU/oEWT/vopPpmlpGt68sR/N7CVlT9NyotfUj77ORu42vJB60edqpMwLCygdtgs4GUF4NzeLMX4o7exmkDfRQ09SHMM6+XjCA+mjGRYIuSrR00DBYSxgOJA3oXaivkWIFWdTD8s/e+80HIEw7U4wLXwjzzbQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Tdjf4ps+SKv4ekEoE9GCwE3sDtUgW8xkDEB9F56a0Yg6aAXfCXXebBHy0nziI/nQqrPrdbGNc/qh8bPPNKTjxrgZrhZJA9rm1z1LHxtIIxk+XMZCvh2bwJKrm3tGcaX5GpvXUilVcQr0Ef0F3ixNDUcQGO7Q04mysi3XfUcCWVIpS/NgatzB2f7lBNerN7W0r/Fb0hyNpOFD7Acf4qdTx5y3kgrnmgquQ+YCmVrDKJAn1ORQdPXQ7CvcFIwPm9A5eb+fANpTg0M5x/d7uHhBUBswHsIeMi0ZRFaLreUJjdhaJt7S3d32+kWqF7zi9UGP83gY2so3n0Wo9CZqZgt3GfF/MM7/SCzbSyimZvVonu1J8cDyTPrMG5QRkoJ82FclqZGFmwMqHyMF+dspMGPPMXqDqD+iaKt6qSUYou6E/UoY8UJ5tAGn9PUb7Lub9HJR
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:09.3861
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3b397da-bf03-47b9-cded-08df55ec1cd6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17824

Writing to the 32-bit ceiling value clobbers the 16-bit ceiling values
as both are stored in a union. This was probably done to save a few
bytes of memory, but that memory is then wasted on code to handle the
two separate variables.

Move them out of the union and use a single u32 array to hold ceiling
values for all channels to simplify the code.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * no changes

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
index 66d2fdfa79ce..ab327ef41dd0 100644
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
 
@@ -819,7 +798,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
-	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -831,10 +809,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		return ret;
 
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
