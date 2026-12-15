Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344335;
	b=E8fM9pMX4D7+BlKjMtTwAH/geSCefLDVVbxGnNfxzVJ2VlnjmQTQfIyqcYvA0tmJ2olm
	 4XlF3hJZC07/+fgxvRHslOhNgKJNY6pmFsNO9MHW8HZxSugkr6kYHDYYErQD4duFhyhbw
	 UVB8YqxVkLKqnykhnp3OnY46fFKaUeJXoQcd3lf5B2DRkPL72tTgAoJJ7NfT9cAOc8UQ+
	 n0mifRp+721XrokWfjk0pIXt62PnmU6ITtRTraqIPXWAhCZAFAMdxovxB6TZU6ohSIxDf
	 hCej0vuwO0qKQseCHlVYIWAc2q/l2HJLHBncGMed6sOvNmmJ4GOTTCayPQJKZIHhuwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344335;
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
	bh=fWW/PONpyKjkzPWeH5rVva+us28k+4zEga0h2J/Yv0c=;
	b=fjCAlxX/UhRUgOGdIjbIcmsxmPE96kfLZl2/yGXHhhQSjrUfji7kLuCxp/Fx/U3AjhgO
	 MM9nu7IJfuf+OVzZVO5rcd4EEyfDLZwPwtx44TQHYU8fEnnQib4XGsYOKo9anhfpWjR95
	 BVHca7HodIMB8YOT3IgC/V2buqvXH9x6U88nHtbwJS1FROoRAr2JezuFLpEEfsEgsBGnw
	 LTg72aMaoriKaHihBEqrI9yl9zCOQW8aNQhWkXOl7uojYG+IoLSR2F/vSNMjNOGtQ/Tjb
	 lnzi73AZGkHO/JfBNvt2kGFjUiu9IZzg9pyYE6wcdmMfHNuAEameM68d1+J20XTjhnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NHr4edvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.14
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010014.outbound.protection.outlook.com [52.101.228.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79BE606A32D;
	Tue, 15 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NHr4edvj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FSkcPWoDIvFU4QK3QkoeXsiBK9HeN1Q2y9Oh3KLKVzU7XphGLrK6nD9OTrMm6x0Q1krrTjPL7iXJA39PZOkMv+gLrc7jn5xGDUu1FKyLJrcOcg2Tseqy/bzLyA5ehNwFOWtqBv+nB4wh5H5R3sCQRhso+MIS7qnFRVFnDcCHDaGTHXKV4Bh7FVlBA7Aw05catYk4/MBAn86K8NQBqBVKBf/afB9OQNbpAv/FKjxa4szsFKsrozSDWzynXWUMzxOSsJpW1tLHviYw/6xHXMzkWcJsHmva7VuTI5jYSzI36IrbfUAaeKXfZdsDmZmj0ea7bU+mYbKO13yRrxCZz77RpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fWW/PONpyKjkzPWeH5rVva+us28k+4zEga0h2J/Yv0c=;
 b=JGwEO1E5Eiqq3qKGMXXC1JhWdF5kO3wAgpIKV9isD1tZVbI3aFm1vpI+Txy4LQWx8AeS6n/OAr7p7zFWncbGLNn7XivJHMdhrZIwYn/xURD/AuNj5Jsh29+DKcIo18Mn1hd8qamv3ib6cGJVSbqPKhCcHJz39XKho5oFpDfyTqU8iEvGy7yK2hztBAC0kYYFE+FYMS2QKOUl59HsPZsg2ax1i73xR7ZHtkw3OJiuQeX/3QcASN56jCzSW3BpVXzO7dbN1eADAG135NfGN3Osef9vmtBIwCQQxnn5Bfz/u+e1ZkXR9lgeo9MAQ0p7DXHSX/SbkPkS4xFr9WCX+jwrsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fWW/PONpyKjkzPWeH5rVva+us28k+4zEga0h2J/Yv0c=;
 b=NHr4edvjpiT0xbyDjwqyQUUWtiFuchVRYjNIxXZJ/AR0AyvmUNAVc8ZIWWImQY9rqdQSLQbpGuiQHwGr8e94GjNP8upu6st14LLPUjz4DkTyRMSs1LDmNe/DHludozINrWFfRVdx1AjAG4JPB8lXw0oumdDD2rxxXJbwOoUKgDE=
Received: from TYCP286CA0258.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:455::6)
 by OS7PR01MB18552.jpnprd01.prod.outlook.com (2603:1096:604:4c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 14:18:49 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455:cafe::97) by TYCP286CA0258.outlook.office365.com
 (2603:1096:400:455::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:49 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id C3DCC3000283;
	Tue, 15 Dec 2026 23:18:47 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 12/19] counter: rz-mtu3-cnt: cache count values
Date: Tue, 15 Dec 2026 16:16:48 +0200
Message-ID: <20261215141655.768327-13-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|OS7PR01MB18552:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c62f82bb-2fac-45e2-9c0f-08df5ab656e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0lI0gD6f0B3DCP2cQjXgvkjYcfmCA5ZvNpF5atV/l6jlEvIVN706o6+WGIoeRxUNoTP8loRjqwbNi+EygvwSAYvkeWsKUhVl5Y9gfsO8ZIcinZxse4IulVg/m4uTBe+3X8pVwC018mjBL06qldTD/8C3NrBfuCq4BK3OPvoQkBZiFCCIC7SjSaJ13zKUIF6FlValWnwyAsLW9BctDx7ao4v9Eqxo7RglqUNFw2/qsBt1cIaPgpWupzCVIFpDqleQXxecBIgd5oVZ3Ht4boLjNtSyUemZpHC38Xdmv3lrS1s2xkejEf1DIHqPKO0C+o4LWtGTLfz3ZunEk8wMg2394mAlwkYNqvUCOGwD6pEOonPg55tIzRh+GD2xMrgWpYzij1pY5oHxLNBEPotrIxzFmNTwBrsSUzjPXZHOrv75QSHrSWKYbdoFpXkGLKrmTjr77tWYTcO98H17v+7bW/LoBwTwgsJHb+y4medk35EpoINDeMDlUOYUvTdshOG1Q5qWPm0fjhJn1PJnx2Spdv2tYuMJbuUh3tRreSsZgqP5Tx5CRIlqbnyN2Z1HJ+WT+nNqVtU2qr/+0U3YZOAN9HiDzGD/IRmzGUJ3395TYJGAOOsUHgPHBCJrIRylEhCscxWMemuBdl8Q/EVjuVLMHXuyzDCtmeh0X1OERXxDutjZBhrL4j4tmiDr9eqbsG0uWTyg5ECWYCR5k6VjtfCccZ9gPg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BS+iCBcvX5dufw3eKgEPfY3KH409jDVEw4N9ktOUvVhcreT9aNtGZK+GdtH0zgBWJMQquoMCpWk/QJf62wq5sgwUOUDV0fCNZUIOMNKqMc+0obsUx3GGQXqIS9ETHRgWH167duZStzqDksespWNkU+j6pslm7EJdrAlZAy0KjRSMy41+y7zkwHXjGzb+ty6nYUBHgw4vIMFSxp8QYtpw1eBkSsQxQEIVkk3BryCGuSxB9nP7Tk5vtDfR+ocnyRl26XgaA8gpDxklC919PjsFzeoCnL3HmnjbBsOfH7PQk/FnYhPA15C6BskFuBli+8Pv0eOedhod/TaPe2fEEaraXYkWHySXpXZFxnHFNwALzIxsPob8tHSl75ZIGuztyLu5820JZCdiYEMu3ZgrMzuwMbJIrz2dSuaqkQc67z+OlRlpzYOPXx9GTgKm5T82mpie
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:49.7699
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c62f82bb-2fac-45e2-9c0f-08df5ab656e3
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB18552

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
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das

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
index 6e8f47d330ec..592dc94da735 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -78,11 +78,13 @@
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
 
@@ -166,6 +168,23 @@ static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id,
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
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
@@ -177,12 +196,9 @@ static int rz_mtu3_count_read(struct counter_device *counter,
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
@@ -193,18 +209,19 @@ static int rz_mtu3_count_write(struct counter_device *counter,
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
@@ -439,6 +456,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 
 	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
 			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
+	rz_mtu3_set_count(ch1, RZ_MTU3_32_BIT_CH,
+			  priv->count[RZ_MTU3_32_BIT_CH]);
 
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
@@ -456,6 +475,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
+	rz_mtu3_set_count(ch, id, priv->count[id]);
 
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
@@ -502,6 +522,9 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
+
+	priv->count[id] = rz_mtu3_get_count(ch, id);
 
 	rz_mtu3_count_stop(counter, id);
 
-- 
2.56.1
