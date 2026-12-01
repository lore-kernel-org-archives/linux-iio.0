Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162680;
	b=OjVTX1TW15egfQtK4vO2tMxcDA4plbpOcCUcqe8bu4jxaYq1gsfKYXlyfZpv0Sx1ct7D
	 p2RqauAzzQvzYsBWez5sLmfV2ZrSXjLuI3Z/QFq611N9eLbC23J6P4vaMxM7SXOzZMvkf
	 Qdy3gj0cAnpx8iHc0rvGswAH/g94xKKCY4oT/PDY0Fnxhv3ak6xsR+8yPGWBj1LwecALn
	 6DD8z3iWdmguPjxDODMio4IUPPPEF4BXanbVu99X4oFOTmdKUdE1M4j7L2I1IYUYortCW
	 6yydgrNng9TcBUgLd+oI2stYl0aWwVSoW27+6pvsOJbANOA2qTT74qct1+f1CHGsjQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162680;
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
	bh=tpU7pMytT0S6JOeQatxL2L6XAROG9SfCwy/YWQRsy3E=;
	b=s2vFeoCoxSB+SY0lxR7ThgHaUmqHk9w9+pq35lzMu7EY7obIxSAxpUUsDgVxIXwnX/g3
	 Rnp1uVNMFTATq0ymAt4NuSkUBKGPf7ICfJAbHLWJ+vFODexmnHyPnYUqq7mniPQg9YLBz
	 tb4a5v8vP3E3b7o6cHw4AXiXlctf0quRJTimSjskY2g0nTPLEyfbZ/Vk1LLkctvGlCqSH
	 Brvakp+3icEyK7szprZ2+6F5brnSjNZP6QZzlyngGtT3wJRM7073RqMH5p3pXQTQB5SYz
	 CxhZj7h3gdj+zvFQe33SINSCLcbk2c6AEXws5mCLTVEdps7nOSAwjHtHqbhnAQEIATg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M81TCRz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.22
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011022.outbound.protection.outlook.com [40.107.74.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B85B606A31A;
	Tue,  1 Dec 2026 22:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B85B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=M81TCRz5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w0jLVyA/mU3UMUV/Uw2ZMTvKHodCRh/+JqwR4Rmz3gB6LgJAYN/DL+HP79Vg0vTqRRVsppxmhZqKFBdzGxwXbfu+Ql6G1JbiHuM5km98/SaKCq1vGfribFT9lNzbWBOpHVeArklWdtjUaVZdixDexOV7X/NDQ7Ro0YA/VruHueHFFJwpTObnRCi/NOAR1g+/UNMdN9uBlAyeGKsBQlVkKLw6FHQP3CJ6iHY/ijv4l+FsQ4Z16KbvOXvEEkZ1fbXMvsA7dUpW5+O7t/i5Zk5kHrChBwLtTP/U/Vn1ZoqYIJuCzWSDHhQMgIxh2odOFw3rVLYFaomJ6k9iiuz24xu51w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpU7pMytT0S6JOeQatxL2L6XAROG9SfCwy/YWQRsy3E=;
 b=A3xEyAp0uGRjbD5TzlTVYvsCLy2OO6lidtbQY2vOhl/UIRliIrX0TY6dxBYZrK8SpUf/Q35avMenisU7NQ62jykOSa95ZJ01dyE1Xc+4tLIjeF1nniFbX1CT1J57H54jRI7GMF8H3rOhVwTGN6fHrYjK/QIWe8MdhT5uwQJE2NE7E2JFarotRifzGZFDomXU/T1uJZ3zn71ax+padcHXsjcM5bSVZ8YfFDjIKE1KNNFBwbTrIpwVSTSQL1NzexZB+yOOmXsmPts/C72wlvG7yLoRMnmlgp9+lA9Qf3p+OcHvFopiw43H4vac47tazvfot1mfWrS6b1YaF0d12boGKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpU7pMytT0S6JOeQatxL2L6XAROG9SfCwy/YWQRsy3E=;
 b=M81TCRz5HUPq02y40dYsN5dZTgZ1mwa/Lk88ZtMVkpAjKZbaSYn8TfehlMFeHVnT1cWZ4aULeuDTNs17ZpU7ddQJ/RFL8SDUdaqJwG1Q+0CecurB5MeEofu6edlez6v6fLHvtOm37HKka4vwy0hmn7y1UkQgsVeF6BLs2eCzk6U=
Received: from OS7P286CA0011.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:26c::14)
 by TYCPR01MB8250.jpnprd01.prod.outlook.com (2603:1096:400:103::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:33 +0000
Received: from OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:26c:cafe::42) by OS7P286CA0011.outlook.office365.com
 (2603:1096:604:26c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D214.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:32 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 246CD3000274;
	Wed,  2 Dec 2026 07:04:30 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 09/15] counter: rz-mtu3-cnt: cache function values
Date: Wed,  2 Dec 2026 00:02:51 +0200
Message-ID: <20261201220257.647022-10-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D214:EE_|TYCPR01MB8250:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e47b9e7a-0bb2-4fe4-9ad0-08df4ff71490
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|6133799003|261009223027099003|18092099006|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	4KC0f9hGwFiQl6g8YPYwdbyWUQs+V48klCx5xVpAT8YY3xR7Cnl4FjEW0IdXcOZY7G37rFkRHsdrFDzsObcA6F0S032PgOjCIoAdmf+PU+Vzsmb65C4txD5G6Uh2ayaR04iMo6N5Q1idDi3hvDWKT2eupSCIxHU2gzixZGo2AByNO5s60llf+0Dvxe34P4E0taVDEdpdVklMFYKZlugD+HEszzzpe9gVjy97OFRvlbKbcmnjCy7Z6Ubehda+8V6DCfxsYULilKGIHDqL0MeudhdczN6q7yHxzliJEIvtAK/k4I8kEZdtPaeBBJwJl5/gSGkbkkU1x+lOz9GuIvtslI1u5DJsTVr4LWQsAbdxjD1X1kJM9MxkgRZiaAQKxAg599ATrPjNXMUQ+Kt7uzVKa+aEvq/fuRvPHnsXAj367e12IDr37SWhI5qkvkOL4x8qskKQ3oNlQIo6p7G1TLf50A/q0nWIwI6ett7mfMpGDDAOMynt0hwAa+2EWJg4ENcBW2Twl6KN68dIQ94k1zteRqYCgPqDTzrkYDrwLD6dEJBxFomIAfZO9e1tRms50WzoAh07TyenSOfIiu44kkkDttTuZbHab/nqVn9Av8HsxbodMp5Vpbg6cDZ0oXGwcKrLPgJepehBXUEpANRPsGROZ1wm+IRxT1yH+U/RcVK1fP1LWRnkIcCz0Zx0jjPToMedMb34QJYqByIWK1w17XnH1A==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(6133799003)(261009223027099003)(18092099006)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7IwEs7Sl8N3NEywM1kXMyk57QreuVwAj54PdLx9BdTztzzTzSJ10uyW0MaKt/LABz1WqroMD4/xXyAvpsIe5C6GBzqiyS3y81sqzGvhhAUUEL2/LrfyhdpOoTwCpFfIkdrNKHbRO33+9LngEThrEw5RnY52ubJLAyrqVspva9D/12j7oVPrN5E1EN26pvvE3/KkS9ecVfLPPBHROel0NgWiUoFTcZOrzpbkq7fakcY7EvYidSivb4cLofvFZfQh0aQnH2yWA+GmHz1nGNqUOpFAfzTlYOD9u37bCOtz9eZb1WddsivYeZndDqqp5syYYuEoHMuC4R6V7K8UGH54PnbJNxfwbBwtSyoCu8TPB34MuS/0SxbjUph92OVdpLiFs6ki+Ej3gk1VY58MSLNnYrJy/AFatYuC6IGnDF5hHgMvwW5cJ0ThdFBD+6HPWJ7XS
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:32.9795
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e47b9e7a-0bb2-4fe4-9ad0-08df4ff71490
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8250

If an MTU3 channel is used in a specific phase counting mode, when
disabling it and enabling it again, the user set mode is lost because
the timer mode register (TMDR1) is initialized to the default value.

Save the timer mode after setting it and restore it on enable.
Use the cached value to determine the function in
rz_mtu3_count_function_read_helper().

Avoid writing the TMDR1 register when the count is disabled to prevent
writing registers without actually owning the channel, as the busy check
inside ch->is_busy can race with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::timer_mode documentation

 drivers/counter/rz-mtu3-cnt.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 98e09e052aec..dc9b27461043 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -68,12 +68,14 @@
  * @count_is_enabled: Enabled state of Counter value channel
  * @ceiling: Cache for ceiling values
  * @count: Cache for count values
+ * @timer_mode: Cache for timer mode values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 };
 
@@ -218,17 +220,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 	return 0;
 }
 
-static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *const ch,
-					      struct counter_device *const counter,
+static int rz_mtu3_count_function_read_helper(struct rz_mtu3_cnt *const priv,
+					      int id,
 					      enum counter_function *function)
 {
-	u8 timer_mode;
-
-	pm_runtime_get_sync(counter->parent);
-	timer_mode = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TMDR1);
-	pm_runtime_put(counter->parent);
-
-	switch (timer_mode & RZ_MTU3_TMDR1_PH_CNT_MODE_MASK) {
+	switch (priv->timer_mode[id]) {
 	case RZ_MTU3_TMDR1_PH_CNT_MODE_1:
 		*function = COUNTER_FUNCTION_QUADRATURE_X4;
 		return 0;
@@ -260,7 +256,7 @@ static int rz_mtu3_count_function_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, function);
 	mutex_unlock(&priv->lock);
 
 	return ret;
@@ -299,9 +295,9 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(counter->parent);
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
+	priv->timer_mode[count->id] = timer_mode;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -394,8 +390,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
+	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
+			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
 
 	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
 			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
@@ -413,9 +409,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
-
+	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
 
@@ -644,7 +638,7 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, &function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, &function);
 	if (ret) {
 		mutex_unlock(&priv->lock);
 		return ret;
@@ -811,6 +805,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
+	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -822,6 +817,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
+		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
 
 	mutex_init(&priv->lock);
 
-- 
2.56.1
