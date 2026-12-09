Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817681;
	b=GH8tE7QWuKgA7aZUTE7B3JvZAyYaLyStP3nv6c5uwAc1ob6k0lS+gV6N0p+lfImhlJkQ
	 6eboSyZ7w2eUbrScm31CuRWv2KuAD1KijCR+aCR8X9bLnXiH0X49BPA4bUBNRCCyi8qsh
	 +ZyA1JWYLIm1G89rWzVSRUZGgxw4JE0AaHl4EsycYXLgWT42RK7aDZJsf/1obMwZtJR+h
	 05pHTzOC69OgMkRfAxKTmi65RX2sc2sUMjbj/sxKWgskllBWXnSnd2M1RFb4ZNLq4uHUm
	 TDkGsFpAsInFUGRRtqtOvj6ils/DgTIDaH7tTEMim4FrVXafSx8Lxa5f+OsrAy7rcAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817681;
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
	bh=fBDs6gcSDDKz1/7elKIxiIo++I5+6l9DQbvBCWyI3tk=;
	b=2+TLQVJJcppw7PWBogGqS5bjJwc1sTv8JmoMMBzDCXJJrvr6w1Rdncbn3a6iomTOcFOg
	 kZub9WUQ+IGAzjHsjwHPcQsHwRFdaZDdIrYiGZs24BD89bDd0Rm/YCd9Gjz/TgbtuRHUp
	 cqWxrtCDkC83b8jOQF8uo4oiZAy0zipf/ukZq11sx3/JBo8XLYgEfZkVAUO4WxgQ1bTfy
	 zqvcJaDX7PegBHlkCddp4/RAc2kCUQXk7LKoM+Xv8IzoTDoOfoeWRo2UtKn1TSbXCkR9c
	 CfLmQ4sKDW5isLgnpAqpDIBjYLPzHKsnX6d8aOBalYBf5Z23t3Ovt1EyQybIhb9FO9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GBLtQqUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502C0606A687;
	Wed,  9 Dec 2026 12:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 502C0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GBLtQqUm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pnhQv+1Us3kq2aDaDEBtkMP36//96uVIuE6maYLdC3qBssw7PKpoh8znlK9vrOLyqV+we75eUEJ0ZxS7AcPLtH9Ona5bjBcW/x+B4M7KyKh9bE2CYvPWcOXSKSZQpOt8smpb8mP8oo668LGeaWK5Y+2OVywHelUONbxo4nsUDyV+IrBuz13Zz4B9ghGLOSEMuYqwD7YhxK6RD5Mh048SGuNbqf+//qRyf0iz6aq/kwpWupv0bLyTaOjmAsgm37e0wAqPGLF5EQNLhcCW5IU/RmJfPSUpzGYEJ9IuL03rCQsNEbFl2j1yzfmdNLjgeNACvUAo5m2OWbQWNhntolKZHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fBDs6gcSDDKz1/7elKIxiIo++I5+6l9DQbvBCWyI3tk=;
 b=QSXFzCzcz5DmrQ9MAM8wzQI42fzKA0AhMNzMOqgT2bVDA6JrXNixU0UOg5KHM08Ds37qqghxsexL1uIRGyO29iyESZJnwSivoHGGZRrUgloUQSu0lImPyFt7Mgusrh/7WAzHsvZbBshChJ4kpbbVM0YTvsfoNSk9J+OnIndrPsGhLOXIxDm33hAWK8THeAXD8ARQqw5PyZW00ziMO4eAIMeJSH2F3yNy3lAyjCBcNUg61HBaVSQY/zgR9HnGcr36LlOzksN5dSWRBLybJ4AYH8AUoQF87o2tu1q4b2071RqQNbaPFeQt3ZSCAthUCEnKdOYWqy/ollP5nKxJDUBMaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fBDs6gcSDDKz1/7elKIxiIo++I5+6l9DQbvBCWyI3tk=;
 b=GBLtQqUmsh+cgHSK7TkzY/Y0WzUn9HeGaFOf864sLmbm6JWpC6V7nABZELoTfR/GoahzSXt6qku1k6PUTwWiEkPI3gjKylibK6Pj4QImgNoRb5lgOb4ax9G3oBGQGloIl880GByz+HoV4//qavkjq+jrMRm9D+rgk/QIL2sv//M=
Received: from TYWP286CA0007.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:178::15)
 by TYYPR01MB12195.jpnprd01.prod.outlook.com (2603:1096:405:f4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 9 Dec
 2026 12:01:15 +0000
Received: from TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178:cafe::88) by TYWP286CA0007.outlook.office365.com
 (2603:1096:400:178::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 12:01:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4C.mail.protection.outlook.com (10.167.253.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:15 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id CB3803000247;
	Wed,  9 Dec 2026 21:01:13 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 09/16] counter: rz-mtu3-cnt: cache count values
Date: Wed,  9 Dec 2026 13:59:32 +0200
Message-ID: <20261209115939.3587933-10-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4C:EE_|TYYPR01MB12195:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7b558b93-55fa-40d1-4e79-08df55ec20a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	vQvjeJ4xBrqLXIpCx7U9qT51ZPIT7OmyBFtXor4xrhZu5x5+LenrtqrAoFdO9Cxe+Zc7IhUxd8SZ6TP6gEzF5iR+PV5VIIb7H8v84JP7YRtiX9mTMwn4VLDk1D39C0HvhW5eXyPbYMkP5BKFABmgnXDNZ4gLvWibA65Bk0ODhZ08+R5WYFvN7h/swS8xgQzukqsOX0YLthQZX5m6VAsM6dgOGCkCiJsH1y3Qr1T07f87jl9YXJ+Ju255h0u4WIpCIdByaBiE1+gA9eLqV620GZhiMwmMt/w8OXbnwg2y/CzXDiSX7/WovB4enfhYeoGNYnLnfFw+9ujFCXzz6b0y6A9peImCH98BTRC7FBVp1ygokeKiy/MQxbm0vWyQRyKAIohDaJsZMGtZTgqBZb5oIN6ijdI37xTWa05AVYkMvjuztbW0jvXTtF6pswVuYnskyvhn37ftFvYCurKsEPxAwZHOKCvKmLj64l0cnXcfRWZPOYJ+xPTzeH8BgLY+k/syCjCHmHbgoZw9687IttZm5grex6xyiljB6B/GQTtBEK83CHVyc8p0lLxR4qRw8C1QNJe3/LGfXEqG08cvYs2cuqwEJ+PZrgELDkN8gooz3fAUEZCXR9jARjhvLQvf6kudXfQX4zXxYuykgPCayZwkcjSS4Y1g/ztk1b5A8YOs5lDHa9G4DK6whuuJyIRkBbVisAooQI9r/JUI9DNF7nqVXA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iGoK4lzbxREzMmftusrSOeS+2gK/A+Ne2YoXTnk+XrGEuKBs6+V2jqG3uwz6trBMfvGzu6ZBXNN3eKw2nVdNkF/AlKYcL+TwStxocmCwCRprScUCPZqAp4wTRXp57ZdwsFkoYAmD+4w+Jym89a1DVY8OFUfm2xaSq6NSYj4EaVlgOHk27yailW2GTB10Bat2v2561hmbiooAIz7QUaQNCr4hU1slUU+k+qDKauD0vvWQ4B/A74GeHaczRAjCUarmPnxTIPDI3va08L8YqSeqL6nGD4d9V/XWh5PNFqWkmAewCg8uLNvz8d62f2VCF76BPhtz1yvMmo/JOfCiEhvBOqc2mFs2IittI032xuaTrhToSkE4O11/hl/AhNIfJw0gzCuwVZHWfRySJ1xS1JWYw4fkZRubLRrtkUm0BjOD3C2qE1Ukm8QDBur5EIAM+F8X
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:15.7874
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b558b93-55fa-40d1-4e79-08df55ec20a7
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12195

If an MTU3 channel is used in counting mode, and then in PWM mode, when
returning to counting mode the count value is lost because the TCNT
register is overwritten by PWM mode.

To handle this issue, save the count value on disable and restore it on
enable, and also save it inside rz_mtu3_count_write().

To avoid writing the count value register when the count is disabled,
and to prepare for the removal of the rz_mtu3_lock_if_counter_is_valid()
function which is susceptible to TOCTOU races because of the ch->is_busy
check, only read or write the count value if the count is enabled.

Mask the count value to the channel's width before caching it, so an
out-of-range write to a 16-bit channel is truncated the same way
a direct register write would have been.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * no changes

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::count documentation
 * mask 16-bit counter value to preserve behavior

 drivers/counter/rz-mtu3-cnt.c | 47 ++++++++++++++++++++++++++---------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 2af39f9295b7..167213472e0b 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -67,11 +67,13 @@
  * @ch: HW channels for the counters
  * @count_is_enabled: Enabled state of Counter value channel
  * @ceiling: Cache for ceiling values
+ * @count: Cache for count values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 };
 
@@ -157,6 +159,23 @@ static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id,
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 }
 
+static u32 rz_mtu3_get_count(struct rz_mtu3_channel *const ch, int id)
+{
+	if (id == RZ_MTU3_32_BIT_CH)
+		return rz_mtu3_32bit_ch_read(ch, RZ_MTU3_TCNTLW);
+	else
+		return rz_mtu3_16bit_ch_read(ch, RZ_MTU3_TCNT);
+}
+
+static void rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
+			      u32 count)
+{
+	if (id == RZ_MTU3_32_BIT_CH)
+		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TCNTLW, count);
+	else
+		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -168,12 +187,9 @@ static int rz_mtu3_count_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		*val = rz_mtu3_32bit_ch_read(ch, RZ_MTU3_TCNTLW);
-	else
-		*val = rz_mtu3_16bit_ch_read(ch, RZ_MTU3_TCNT);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		priv->count[count->id] = rz_mtu3_get_count(ch, count->id);
+	*val = priv->count[count->id];
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -184,18 +200,19 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
+	u32 count_val = val;
 	int ret;
 
+	if (count->id != RZ_MTU3_32_BIT_CH)
+		count_val &= U16_MAX;
+
 	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TCNTLW, val);
-	else
-		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, val);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_set_count(ch, count->id, count_val);
+	priv->count[count->id] = count_val;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -382,6 +399,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 
 	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
 			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
+	rz_mtu3_set_count(ch1, RZ_MTU3_32_BIT_CH,
+			  priv->count[RZ_MTU3_32_BIT_CH]);
 
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
 
@@ -398,6 +417,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
+	rz_mtu3_set_count(ch, id, priv->count[id]);
 
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
 	rz_mtu3_enable(ch);
@@ -443,6 +463,9 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
+
+	priv->count[id] = rz_mtu3_get_count(ch, id);
 
 	if (id == RZ_MTU3_32_BIT_CH) {
 		rz_mtu3_disable(ch2);
-- 
2.56.1
