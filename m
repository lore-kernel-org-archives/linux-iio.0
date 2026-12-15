Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344329;
	b=o/nx4z27HeWdh7Nal8Ncc6EBLj3Z5HtBUcVJIVsX2+jh03+m7hcuH2Q1KjeOEJjnbU0y
	 sPJI8UcWiCuvEIWP1f1wVFXvl4YQfH2Np3bUXVCFXsAGEtswLIQ56lu4VTLFiI1RMmh3B
	 8JlT7lK89YJhAlbyE8EaHVKSSDElMfeSXgKwFcmREZz8Hq567XEPzOGHq3aKM1LO4RcL4
	 MSm+4a+FkCgvALayasM3CMylr1u52AzOnVwYtIry4k78TU0OEBoX+7GIAnCr5Mph71WG3
	 WrOydPNE3+TVoxa+tbM/VEE0qUebJxygfRcs3ykdzCRLLCzC8myNxONaOsUJbuRQ03A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344329;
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
	bh=53QVLb+iIgOSr4tX0LwBa2ZJhTcB9FgTZfXO71+ckHI=;
	b=3Wc4G2iXNDa6thneIpv8/ze+sIni6tkydOzKzvMZ3vRJlWm3Bk9qwCLgLZpePsTfLqVs
	 NlCTx9yqYvTAVsLux5cII9czkOkVQsuvibPgHd/0tUtzDljUzD+CN559LIc/LqLqv7Q6m
	 /DjgFEKLI1vclUOOd7slL9+byqGrMdyBdOu2O1HDumV02fqFETzVn+D+9ji7zHJE5lQak
	 /lgUVUNZZpz/cSqhNx0y1BBO1rbQcNFIwO0rBdB3YnmD5eV7ZjywBJedl6VWxRz1ZO4xv
	 R2mvfz2BNekH7DIPod94i020nG+ksNrhQmsjqiF4X3zGq1F8xz/Agkp8KORHDRQ8e0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cvQhT67P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.49
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011049.outbound.protection.outlook.com [40.107.74.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0898C606A687;
	Tue, 15 Dec 2026 14:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0898C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cvQhT67P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PQsRipT2CMIpiiMIvMDeYm+sxOFZn+Snm6oDoHiiC9duCvGXyz2pw6oE6eVcUuJzlnNqDNL9qlCTXwPjQZdVWIaoS1Aeus2nsMUngzb9o23DeWPyBiFBC4Y91LJEyy69v4r0BCffkEV3Wph0sf+6hehvIol+kHU/t1dliVR/F4pLiBhsghTKRt0dzQSTDy8FPrKyDJZhprgiWHkciVYDKpcah5i2opH7Gr3GLwdSH4r8eUF8whyDRdquhVUdmRtTCZ9gjoRy3Iiiy8xxppAOPovZF6EPWm+mHI7F/Vj7ycJfgSu5f91yypNkyJV42U6cfy8YEs2mkNhAnHg65KKXaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53QVLb+iIgOSr4tX0LwBa2ZJhTcB9FgTZfXO71+ckHI=;
 b=mWk9NhNWDflnoRPY6ltt2JS0Ss+NY5vCZxt1FAjmIb1IOky6OgeIqNj+d9ukn2XP7e/lEUw76xgQlRgGL/Ku/KQK8qaYWxCRC7WH3mewn1Xo+mcVlrbcKuQ3Pz2o2lNuZOKCTPE5NIQ7hX81VhipWd44OgNLUDAV2qAHxC496TlAz3nN4GMOs0A/+5qlKeZnlqMltE/Bzs2XVgdT5LUhrITWrgW7D863ZbZ/LW9BzDtoeweV8qQJxc1aZvRwg0d8q6HtewOQVKXyOiD15SsM6WOI4kvSXA5QKJqv8NjgkiAQUvs0RAhjvKEIc/A6GNql43ObbGv1msVkj6SSVqTzxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53QVLb+iIgOSr4tX0LwBa2ZJhTcB9FgTZfXO71+ckHI=;
 b=cvQhT67PhLzx+6Uc4WrC04DVAQeO3cgTV9l8BrN1eJyn3AmZXwcrvOhVEY9zeonQTOPlbWBj5dqrUVkB7fM5uYq8X/e3VN7oDIaXnbp5C8uZJNKh8NqsK3ORRS7kld4HYAG5G8aVIkeEPcsxi6IhJfeThAaiM5ndFWv5pXLOJw0=
Received: from OSTP286CA0045.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:224::18)
 by TY4PR01MB14512.jpnprd01.prod.outlook.com (2603:1096:405:236::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Tue, 15 Dec
 2026 14:18:44 +0000
Received: from OS3PEPF0000003E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:224:cafe::ab) by OSTP286CA0045.outlook.office365.com
 (2603:1096:604:224::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003E.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:43 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id D047F30002BA;
	Tue, 15 Dec 2026 23:18:41 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 10/19] counter: rz-mtu3-cnt: unify ceiling values
Date: Tue, 15 Dec 2026 16:16:46 +0200
Message-ID: <20261215141655.768327-11-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003E:EE_|TY4PR01MB14512:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b6a11cee-c029-4ecb-2478-08df5ab65366
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|56012099006|6133799003|22082099003|18002099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dOnv6pkDPmT6vqGEhBWqqcp4FmHslg3/VH5pjs4LGWvGkm1UG+h68qfps+7j7b9xCiJ8MBE8/b8FcG8muzztIojtF5anyKG1vZOIsb7DOTXDseKqd8vThOG823IfJeeK3NskRstGC2v8sPuh82c90katCqsF7LXfNkomDr7mtQCwQTMeJLKxeg6cFr5FN40lQy15Fy9qCuoqjITvB1my3svnzI31nIITEpFyOFjkN4RPo5yi8KMPPZy0aNdxxzeLPVliGJa29Cl+/UWrfInIcZONAofYh/FPfFFMr0qwRUxnsAkgsBF0dpHf+d4kT30ggLSLtevCkVbEhyQBQ7S8IQX0cNvuBes2rFG3Hfm0ioV/H2h6MaH7aa+IxSC44suj0+umDNYqx8ORVIGXf8fbTnLPE5j5WvEyxN2h1GZ7FqqznN0g7LDq2qHwQCjM8ODsgxNjjO2DwzspMHjX0BRbADeIcVeu4QhFPlN3Pfr1ehL/4BEV+5D0O5bZl5Gh2UpYtAkzR5F5ra7cCaXeRvWlkx6HfHoBByTyk/ft0dOM9jEbrdlWxG+4EdyzMtSEnKNYIR2zU8VFZHsQkxF8ZfhiVnx80Zyh1q8OUtdduOGdfiNFAputs/muiVyGmBfw9oaqeu4q4ntOWKmy2csTwVvH94cQPOyPXKwjATMcfOyWtP6IMe5bNlJ0V+oWJSHyQzmWVebGCWWFNQFiqrl8vyKscw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PmaGXvNeImimWXH86LDM9LIl6v/PU4FjewrguF0yt2x7Mkp9Yua3/dI+esd1SXPQbR/fW2bLP/fSg2GAhWB9MP2NCA36PvuHb83NArShrmS5NnBRe427qC84JES5c1BKlsy1JSaUObXZjVp4j74REjQiOGv7vddWjELODiZvrmSoKGMN35FYTk8JAIUiSe+Vx18YK7DFqQ7sUtCt9c2K9ip7j8D0aOP/LSfDx2G46wSs4nRw9K7PSnQbgrC9+yoc7lGMv3ZGCUGs3+agtrwvr0d0ozmgr48I7YTC8HiTXeaKoNtcxmJFp1lAbQi0VqU54BW34iV0ChWVFwtSezviWI1uhs378x7m2zkCAJj3poTQdiDx1N4f2XJIOj/iEQ/g95d7q1cnAltKk5PE/sF2XnkTNH6d4cOGPLptYfCm0v6oIjkCManPpzsMAysJQMtJ
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:43.9010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6a11cee-c029-4ecb-2478-08df5ab65366
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14512

Writing to the 32-bit ceiling value clobbers the 16-bit ceiling values
as both are stored in a union. This was probably done to save a few
bytes of memory, but that memory is then wasted on code to handle the
two separate variables.

Move them out of the union and use a single u32 array to hold ceiling
values for all channels to simplify the code.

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
 * fix struct rz_mtu3_cnt::ceiling documentation
 * remove now-unused RZ_MTU3_MAX_HW_CNTR_CHANNELS macro

 drivers/counter/rz-mtu3-cnt.c | 36 +++++++----------------------------
 1 file changed, 7 insertions(+), 29 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 144728ee9289..44f4184bf9b5 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -69,7 +69,6 @@
 #define SIGNAL_C_ID	(2)
 #define SIGNAL_D_ID	(3)
 
-#define RZ_MTU3_MAX_HW_CNTR_CHANNELS	(2)
 #define RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS	(3)
 
 /**
@@ -78,17 +77,13 @@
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
@@ -373,27 +368,13 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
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
@@ -404,7 +385,6 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	const size_t ch_id = rz_mtu3_get_hw_ch(count->id);
 	int ret;
 
 	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
@@ -418,14 +398,12 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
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
@@ -438,6 +416,7 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
 	else
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
+	priv->ceiling[count->id] = ceiling;
 	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
@@ -882,7 +861,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
-	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -894,10 +872,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
