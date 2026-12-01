Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162678;
	b=oB+APU3DbAWP9x/RVQcg//qWQQj4GDg/dnZtDBXvjxiyooc4mf/TmgL/kNufs7GuG7NE
	 W62d1/g9rrB53w9LN6mYge7fQTXVL/Hc0tY5KqbsRoJTZcreHSh4JySTW8yjJZWMgqmvb
	 jAgt0dp40cBKDt04af5uxSvEurJgH+a9modhysDwpTnEqgF66frdcqgPGb/bqloLK+9Rd
	 PCUZqe5U1RGinM/DywV6eb+NDQYlT0VbB9B9igGYxh4NlQtZ387HeXiXcv2dpxo9FMaiN
	 uGxpruGLWZQhGPFjF6D/1nKSjX10KUwlykbv6cFxxqnlkgjnp/EbJ9pqWQlZbmEU8uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162678;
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
	bh=F8GRTQGcKHYa28shQFsOF32EWY5gvyJJvXi5QC99W4k=;
	b=xRGyIQt4RvR/Dm9mC1hntz9OZlWRoqjzJpIXTAgUV27kQgiqh36T+6AVz187E8Shi1TZ
	 Yl/jwxRBPYVczPAGoHng11pJAREuuBF0mcT5SCH0tp8P7vp679Y5vkhMck5mfkCORjijo
	 S+cp6P1o3kyc9I1nFUk/7Ng8Awqa4IZDka8h/sJlhT4qMWVI8wB2MUOoGF1b1ZLg4p0Zp
	 xrsAdrtJN1tPbGdYDYqZyoWTXtfS/Slaz1hV560O8EpLiCYCw8JL984k/um49MkTr+nPK
	 6CynXqKNyPqQeXRfoLnLza1RtBphwPAEAjsUuMhIiKajlIdyBGHFyrNcasimuyz5l1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OinRs6Qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.12
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010012.outbound.protection.outlook.com [52.101.229.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3DA606A31A;
	Tue,  1 Dec 2026 22:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OinRs6Qj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PLEg+X0hhSkWXf4AQyOInIklzsz+MsNjpFg3UkLCpmRk7mGv5Mvan9e+P4r8JAyyR7IuimGJtPMUdHQ8OLiOUXCrhlGmB5K/JzCI906mWxHqV/KSdCeOQ5wbAZplorheXfu+H6wcMU+g757SqX0IcL29L+1tClvbtT7SBmj65qngpVzr84loxYNEdDwkuY9ESpqtMf1ep+jdJ52XRDdCmYgMYA4UmamiJ6JXbBaGoKoqTAL7RI9K26sCZUSjTaGD+oVrrlEizLjHj5ByHQjMJIWEDVYoPIOWQTr0YwCZjOTwHsHlkKX7wPHCRNNO6c5ApirZPGs24U8ybWU6ymbOOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F8GRTQGcKHYa28shQFsOF32EWY5gvyJJvXi5QC99W4k=;
 b=xRce3/HUNZEZhKMcD+UhmlY1JztwqujhS2CJhH9bJBn7QpvDf1FaW9owAyJhMxdlxDa62cAXuGwA79cnekhknWJgPaDCoilOS5cE+971ozLmIrsnKR92LrlejdDoUrPlK/443m+2+PUzh2zVcQm8ONHwi362NWbyTwli1Zs6WUnYHlCm3t/bo3BtinLFcGZ2yuGNgVanzZ+0bCtxpkuClVTjUkZMuMXd4MKXiaVU1xB8kZnxXZkeTyBU3plHvHSJavoVfqP0gGdKA9VrwqsaBGzkZzE7zNqKt4SBzQIdm5iizJlgpceU8w26WQ0g7VZXrcQrSPANcYPR6hzS0anjMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F8GRTQGcKHYa28shQFsOF32EWY5gvyJJvXi5QC99W4k=;
 b=OinRs6QjCMJ7rv1sguB+s9HSNi4k6M74juczw/A7VLwKGroIckmPemOkCqS/RsxY42MjEEzLn/h8MTncxYQYN2scB8AYczTTR2W4n7TgbqmAoqcw+bkg2hyHrqlRIqAwAjDEE5aDm1Uw7+pBNZfMPHoWr6w938V3pKXCDWaxRIQ=
Received: from OS0P286CA0115.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:169::6)
 by TY3PR01MB11191.jpnprd01.prod.outlook.com (2603:1096:400:36f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:30 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:169:cafe::9a) by OS0P286CA0115.outlook.office365.com
 (2603:1096:604:169::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:30 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 555A53000274;
	Wed,  2 Dec 2026 07:04:28 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 08/15] counter: rz-mtu3-cnt: cache count values
Date: Wed,  2 Dec 2026 00:02:50 +0200
Message-ID: <20261201220257.647022-9-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TY3PR01MB11191:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7480284e-31b6-48e3-fcc4-08df4ff712e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|56012099006|261026121527099003|261021121427099003|10067099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	oyYDl8xe3cQQjHE218vZQso4LSnzPEomxwbI4+MHTC3QsYgqrHlpZK22/wvAC0F2F9cAV2pZ4AhzHi4p5wKHcFD3gNZxlGqnYMoAW+6RpI6B/Cm/6kU78yk2Rn2RcrhQu4QX1HSR6D4dgq1kb+VP2z4d93e4XdFzT/65o8ZpbhrrjOg0X1SZT7/aWI+2wrUhYkuErGPzZDCUTgNGfuuiTAfipATXXIJ59RCSAVDgEYoEjDEncQ5+e5K1TO1de0xp33uXMP30KJ6Yi4Nrf4pn4vpnnBsvQ7TEHZxybgW9bGZN3SgzY9C3lynTyAeDduZbPLXBxOH2OcmbJX18TBhMwz+FoICPIZmJQabBc74S8ZEMb8QIc0mulYIzmPB8XOxYzH4ts4JtpBE7+W4Ndv6E7Id5+f5rtdMWYnARfj1h0itbXJKLOWVJVByYnAH+oQaCfjgstMdcIZfyFZAUOa/Vg89c6cavAAvskEnRIaG4yaEHb2MQlEQqStdzSjrlOvC4YH7VU0KJ3A+za3Euk1NoG5HYnQzHNN9PdbvfJuQYswKucYxiF+XXaI0uT3cuq0IB9p7P2TmMt4IoLAsZprE9m347JvanIoJPvsiWcZ5bsiCl8wxJw4udjosnudS/bscFZ6IbVHieZ+/G0mb3vOTtJD7ZnQg5u8UOxX5LYCRZxbZWlf+w/TjUWTlVjrpkvfBJbhd4GUS/TAngdnKnjQtOrw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(56012099006)(261026121527099003)(261021121427099003)(10067099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PxxDKWYACgpqoafTL6Aq6n0lLjFrb5DdYpf9Ce5tCKgGtzlOl49J+yfgF8h8ZnUrd6J+EMqZg3+d6Bt5HrrwbsnULEAhdpK4EWM8mSzqVTG315WSPzlp+2RVTIgvz/VLzrkcVtJrPqP/p7onvLGgwcCP/OZtXTXLBpfcXxEiFpoxKYxXD8+7kOK3U6qPRtl2O85rW6I9gZUa1g0cvDzUSPcalk2vD0zE9Js6A+7bM2hgBd/3rxkTJVGwwJz1khe048khGwX6ZwrFw6Rl3m1ElHUE6K/DBz5axDUgstc76ad9mB1o8+l0Wc6vuo0hUk8KjM2JurmT+MEaZZqDQUCztr46aD+/Rq/5kxrcm1MNy7bLcivKaDSscaCpPJ6+0wgMUMuRXGQsbJhbSehGvXnh8F+SIM6J+Z9z/NuIMbuwtA6rYKSVWhkc0pAH4ZxfCM5O
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:30.1711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7480284e-31b6-48e3-fcc4-08df4ff712e3
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11191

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
index ff89ad409270..98e09e052aec 100644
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
