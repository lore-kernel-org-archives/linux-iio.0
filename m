Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162682;
	b=vP8P51jsLXHo8ZvS26T4eJAXsW5i9HARUgaA2bsF5D/+BsagurxNY7i0Jou8b2NZmsgC
	 /Arj8tYyUZY5KPJ30cSfHccdm/UfKxMO0iW7vPapBbJ+kjDzoJ30fTTMq1QI7rcIz9D+b
	 fag3tl/O8Vt1Ug34xOtdxmY+fbOSctCSvOeWr+v1KX/+I0a5PGEptLbB4epNYS2rRc2o6
	 9rmdeg8Hmm3xtv1Ed/3R5IYcQ7TXdZP28ofYxFNTWNlY9dlUeweEWor2VAnRXgS2KvMRC
	 qUYk5Yh0BuX8Lao9/Yy435Wz9EWWsUKVdfVu0uv9VhfwZRGcVRY8akMK95WPG6yNG4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162682;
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
	bh=88kNrbNfE4nNj5K2vNQqZrx+BsjcPTMYIqzbz1tvuwE=;
	b=uEJ+Qg9mkLbSMomphbRSqsz+DDSCrO1SFuMdnVH6w+of1A8Myib2N0pmeKoIpGZTn1S9
	 PLq4iXVKRm8go1p7Wvkf1MyDx0Hk8ptIplA+iH/vacQVbbnYNXb8sHd2rfkHySlG0wnul
	 WwkBNSy8QZcZSvzjN7WmtNK+QC2y5Ep3BO/IetkTQVqbzGZ9b9xUGuuNMRNbwF4Jmb4SK
	 4lpzSmygjp2MxJ+kcnEpI+rYaT8JXLADS5bq1XEohw1rZ/Oteg/+ES6pswKX7x/jMaAaa
	 km3pUyon1n+XqYEeBwRx+LSnY2/v//L45KlaUwUdqUxde5ll9sNb3RnP3SG+CIxFjPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Sl7XVx7F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.21
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010021.outbound.protection.outlook.com [52.101.229.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D163606A31A;
	Tue,  1 Dec 2026 22:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D163606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Sl7XVx7F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qx3mmYtHf8TqvBBbLtTY0y8xM2O2P703W0qSuBw+LtXWK0QgBtfgMx0EGdQVbdJmmE7ugMKBwurLU+dALl8qfNx4NVZgSv6JHMUGvV9d3Inba3cB49/+cdecU5Mvg2zcdIgL4Zm4A4E/gh7lThQ5uYy/KEQk/ikh33nupjvfsqkx0hqnlk8M+1TTQHDk3R/ehzfp+axlXoym8n2WESOT/mYWJ9lyr3VTPSM62US/zQWYco6PKi3EvVqqfMou/lbONC8sD6nH5wkrzp5UoIr2s4v6d5ArOkAzjjsEsCr+BKPbr4mVyA0rRKqw6S53Z9KzIssxc4fWy94C1QJp1SpT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=88kNrbNfE4nNj5K2vNQqZrx+BsjcPTMYIqzbz1tvuwE=;
 b=IkskfgAgsatLKOHg2U5evh/KY1Yq3qiAhoR+KWrQ7Kgvc8xGc59tT2NEltE4CsP+dzFNkjzyLMBxi+R9ZTmqjK0qhx4nM+YNaxpziba4zMxMwC6a7TeuhibUxAtZwskev3yGWR4sE01lxBiFObbQebZTYjsSiuu9BM7fPV8EeAG8pgYgiN/P6ZFZhH9JtVdIyhrnHpYevADFtGLCdt4lHokAhlN6JpH/BCj5gHXHM7Cm1gE8ETaKVB1gaev76EpsLQiL3MYqwGWtMa5DhTZZipgnr5umHiDU+x0QjNZbaveKQihqLH5p6MOwiwNj19eajhwbpc6skh9lk1lOeArQOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=88kNrbNfE4nNj5K2vNQqZrx+BsjcPTMYIqzbz1tvuwE=;
 b=Sl7XVx7FstZE3wD8WAp6AukNZu6JrCCkelOs84es5rXqVdhVqkWLMjzv51BAAauR1c6kGd3jeTFHPF8YSUautjnGIu9zWaOUoNczRYWAsrhr8AIHgNVgxtLD6VXHzRSmKNslWAmNn/8wlOMBBDlJNiG/4eC5Sd72948VuvcjWn8=
Received: from OS7PR01CA0120.jpnprd01.prod.outlook.com (2603:1096:604:258::20)
 by OSZPR01MB8467.jpnprd01.prod.outlook.com (2603:1096:604:16e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:35 +0000
Received: from OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:258:cafe::9f) by OS7PR01CA0120.outlook.office365.com
 (2603:1096:604:258::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20D.mail.protection.outlook.com (10.167.240.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:35 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id D99CA3000274;
	Wed,  2 Dec 2026 07:04:33 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 10/15] counter: rz-mtu3-cnt: cache external input phase clock value
Date: Wed,  2 Dec 2026 00:02:52 +0200
Message-ID: <20261201220257.647022-11-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20D:EE_|OSZPR01MB8467:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 90dee7b5-210e-4ba3-0399-08df4ff7162d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	k9R59LzLHKgNTH4qtQu1KTY69Ffh+ltTto+qCIILybgDzJ0MAMhSX/mmTJGRFgKlerqDxD5t0cgxQ5zB/HuMwV4b/9OilCiw4Xy4WaAW2Hb8is6iddcWRTUneJEHeSWVz348in65b4nvZ6zf3Qcc8O10z+Nz6CnJ9IoWemofwaQ/EABXV4Df6ZMtLymmaFImSbSQ/8Vg8vf9Rm6Z56c7Szw3SetWflAvAXBbbYbhbbc4Jv5qVJSImq1qFU6huZ4i7BmIlT39svyXQhXvIOFd1KUPRjeDpjlXxMTroEFHxjt3iE3EbZ+ABYUv2NEul2hK2kAjiNVfHeHV7LsFo2nNQ53iQk/B3uQVp+gv6J+7GhJ5y1li7WBsr8tcGhjusEewC+ASfVCT9ZxZ+oBXPYSNshKKrLLsZbMxkMLuBcA8NeSyY80R1zLyWFq5bJ+DyK8FpWhmncA1SFNbyVQb45269yoSHUSs6aEAUbZE0CWMBdIYQXE17SVn1YJIv0WOjTUeOlSxHv8stdXdX5ceDdKY/FR93YwbCgasWA4u5bXktavnEH37pZ7sOGq0Ph2wPqwq2kSRS5qpnODgm00PdfTAnsu20Jp7qhiYayQoj2yfDMlm7ros6VybciWuJBTzguKNE6QsHiYB4HgonrsDQJsJFo+RlWCMchgggURTZrVgSFLz5EQ/fraBUzvcwZcLp/SeqsEiyFqMyFbMOjqZ9Sbw0g==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LQSXQ4RaBt2faLccUBuD3PVAabmIietkbHm005L6WB4BHg8C6qUJp08RHU6FsvetmCozoYkyn+2+NaCWEnt+QLVvnacsWjcfu/HU/GB5nEpZaC37yrZ7bBSGYEeANhxpDqEL9XHFEv+qI9QeWVgXRGvKEWq+NOhZMph26UuWUSL4ZYZOt1mjgSmqrraOLgVkLoizFgf8Se40jgh4qKLHslCdRuGh+ipRMIaTxq/gtlCO6Z1Yp7Ro3SmdNKVb8SmsmUwxeviNDFextodBlk/LGe32TmFn/Lpgb7HLLlFnvBgXMowd0HjH8eONllo4VFpU/8QxyIJr/i9GKsTaIs+SOL2o7sey9LBN/MKELEQvEvDBWhA3FLDRCIBqif31ox5lvKqMtEGl1MWBJN0ouCXNTJ+BS+KqeUPmG2eSZQhQemJNPVU+42F8nKFYz6OszsWX
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:35.6837
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90dee7b5-210e-4ba3-0399-08df4ff7162d
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB8467

PHCKSEL selects between MTCLKA-MTCLKB and MTCLKC-MTCLKD pins for the
external input phase clock.

PHCKSEL only affects the 16-bit count backed by MTU2 and the 32-bit
count.

Cache the value written to external_input_phase_clock_select and restore
it on enable to bring the external_input_phase_clock_select sysfs entry
in line with the other entries.

Initialize the cached value to true, matching PHCKSEL's reset value so
behavior is unchanged for a count that gets enabled without
external_input_phase_clock_select being written explicitly.

Always use the cached PHCKSEL value to remove the need to access
registers while counts might not be enabled.

Only restore it for the count backed by MTU2 as changing PHCKSEL for
MTU1 does not affect the pins used for the external input phase clock.

Check if any of these counts are enabled before writing the new PHCKSEL
value.

This prevents writing registers without actually owning the channel,
as the busy check inside ch->is_busy can race with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::mtclkc_mtclkd documentation

 drivers/counter/rz-mtu3-cnt.c | 36 +++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index dc9b27461043..4b13716d6cb7 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -69,6 +69,7 @@
  * @ceiling: Cache for ceiling values
  * @count: Cache for count values
  * @timer_mode: Cache for timer mode values
+ * @mtclkc_mtclkd: Cache for external input phase clock select value
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -77,6 +78,7 @@ struct rz_mtu3_cnt {
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool mtclkc_mtclkd;
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -178,6 +180,12 @@ static void rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count);
 }
 
+static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool enable)
+{
+	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_PHCKSEL,
+				      enable);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -390,6 +398,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
 			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
 
@@ -409,6 +419,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	if (id == RZ_MTU3_16_BIT_MTU2_CH)
+		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
@@ -570,17 +582,13 @@ static int rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
 						    u32 *ext_input_phase_clock_select)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	unsigned long tmdr;
 	int ret;
 
 	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-	pm_runtime_put(counter->parent);
-	*ext_input_phase_clock_select = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
+	*ext_input_phase_clock_select = priv->mtclkc_mtclkd;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -596,11 +604,10 @@ static int rz_mtu3_ext_input_phase_clock_select_set(struct counter_device *count
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	rz_mtu3_shared_reg_update_bit(priv->ch, RZ_MTU3_TMDR3,
-				      RZ_MTU3_TMDR3_PHCKSEL,
-				      ext_input_phase_clock_select);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[RZ_MTU3_16_BIT_MTU2_CH] ||
+	    priv->count_is_enabled[RZ_MTU3_32_BIT_CH])
+		rz_mtu3_set_phcksel(priv->ch, ext_input_phase_clock_select);
+	priv->mtclkc_mtclkd = ext_input_phase_clock_select;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -630,8 +637,6 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	enum counter_function function;
-	bool mtclkc_mtclkd;
-	unsigned long tmdr;
 	int ret;
 
 	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
@@ -648,10 +653,8 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	*action = COUNTER_SYNAPSE_ACTION_NONE;
 
 	if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
-		tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-		mtclkc_mtclkd = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
-		if ((mtclkc_mtclkd && is_signal_ab) ||
-		    (!mtclkc_mtclkd && !is_signal_ab)) {
+		if ((priv->mtclkc_mtclkd && is_signal_ab) ||
+		    (!priv->mtclkc_mtclkd && !is_signal_ab)) {
 			mutex_unlock(&priv->lock);
 			return 0;
 		}
@@ -813,6 +816,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = counter_priv(counter);
+	priv->mtclkc_mtclkd = true;
 	priv->ceiling[RZ_MTU3_16_BIT_MTU1_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
-- 
2.56.1
