Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344322;
	b=1yz3Nsj5zNTXCrwpcc8VPCLlHnLmRfL6QJtJm9KLz53Eb/tO3LtwpN9pkEMypOmyDo37
	 X11WFVdOd6kLafElIV+Lri3X+DjsrIWTzJ3wjOmDrmBYq+pdjTpdambNoUE9pyBNqZhm+
	 BmITcUh/ndifnu7w0SqqY0rrsLyBCu+pr64PEApOCtExm/I0yrqGpV1b9AQh2r2yn+tZg
	 gu02Ujogv7qqhwB2CqCXg6jaoEEWipEKS8GgfnyXRSKYPeysAWPXAzK9jXKGP1aWYx4Kq
	 0lFA85faz9n7lu4c6nt3IcYx0xx+6uhUlrdiUOgShD4keHDC2cx5ehJnjRdm1/pNwew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344322;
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
	bh=zo4p31G4wrNYf7fxA1TF1HIdqCbEouokcW7oN3CneI8=;
	b=Y6EWy9Y7t6MprzjWJZooA0hbodUM39sOsTwIr3dbS5mbuYJMspi7Vy4GedOVLlNQUnPb
	 Avg7+vOzGq85431JS06YIhHiI2hcXXLgThH+IJWrpZL6f9JXkJV8tvLIIAOGI5E9pIiZ0
	 GHPtkqi+oGtu5X1l619Mi5Pwrsvt3pLhrPHMoJ8s+BzhkdjSCheASmu4Tzwx1WZNyIMpk
	 5Ob4luVlj+opK16gwXwIvV2qcb3Db66KWpg2hilEaZqQuaQlw7bcmalQgnh6klmxiDnRf
	 t0+Ojomg3AVpedLJRiLm6fURQlRQiuF9Mfj1A28eiiusQkMhyM3nn/8uPVHo31phz2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GOZl915W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.36
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010036.outbound.protection.outlook.com [52.101.228.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B492D606A696;
	Tue, 15 Dec 2026 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B492D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=GOZl915W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c/gXB8mtOrUcxsQQ/UnU7OP93gvpmfpvtzvek0PqI4KG18kEPvpXTCpKkwHwtKgdDCCVkQ7py0ZuK2sCl1nmGUnU7WgZ6Z9pUovOKrk43O55+zTu3t4x0A3WgLCjlY/DE1sR6RKEPqFJP+Tw0pLY1mvud1bk5ebEepYjfX5pxkO5hiIbq2Ox9xn2d8y905qbGVBTZjn9vMOAJ7QYlDKbwYqw5bKjv0vf2BNDKGwo1RpXJIT1nGfieZM1qfOH1qngJ7TDIIjeIpdBO2UUsdEolKn3RNCgpp4Kfs3fPRlig550j/R2yWygWYEK5PrBv3+OWbklptRwB8OFI/2p5o8R9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zo4p31G4wrNYf7fxA1TF1HIdqCbEouokcW7oN3CneI8=;
 b=HWxpCUfYBB9SwHttiYEOI5DF+4E52JYuUONBVzQn8yWpK82byyEls4fl0mJi26QUPczbwT9jz25zwzP1yMrTGWBnj9K64cP/2NbyPudjZ2O4gQua3Hz15MKXX8qrxrFG86IeUgrycmCbvosA2RqrC7/MpqkOrA0wmZ1kbsbymZguFX86YQA6Ek6n1taAUlNywO69nW/gUza+/zSZgy9qKQti+55NJZVtTAo4UcnRcoc5Nd572r9BUw/D5FcuUpT7R2JidhiNHtDT4LxFWyVB49dMsjU9cfsierHkdxVuVvr0U8r1PDhXbS6xFnQBz1nRqry2budicdaFzV5fMeXfqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zo4p31G4wrNYf7fxA1TF1HIdqCbEouokcW7oN3CneI8=;
 b=GOZl915WeHsT7/vNsZXD84HQqGywQ4pYPHugJjudHtBXFOO35G0q9X/g1hU/p2bh9PGO8TWPcCgDqfOdzIeWBiT33L6m4Cgfu/Ep/9pjTfi9g/rw4dFLboeSP4NsHmEszHntyDd/uJdIPrZnAIfkuokCAOp5wTQGhfP2Xl9DZGQ=
Received: from OS0P286CA0085.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:b0::18)
 by OSCPR01MB16214.jpnprd01.prod.outlook.com (2603:1096:604:3ea::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:38 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:b0:cafe::ae) by OS0P286CA0085.outlook.office365.com
 (2603:1096:604:b0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:38 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 3023C3000283;
	Tue, 15 Dec 2026 23:18:35 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM handling
Date: Tue, 15 Dec 2026 16:16:44 +0200
Message-ID: <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|OSCPR01MB16214:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 585f2439-8aaf-469e-a7f8-08df5ab64ffe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|261009220027099003|261009221727099003|261009221227099003|261009223327099003|18002099003|22082099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x5/6ggQk9V6ALUI8XGKmxxCVE0dNJp/ulldeCRMkLXLRKGFYTiJpXkQg5aErgPifMmYUEVN96vTqiXNNYYKzMOE1lVFegiancQpcdVn6/7EBWAxG+VqeCjuwKJFyCDwhiKReowcXX5OLiAxQ9ryB0hjZ32bF/TZ3N0iV5NnGo83sXt0Qpi5R6gIOaJUVZiU4g/MtDt4cTCgJWkJZABmhnJsIIUx4kzAzh87wwy1+TjK2cfOAM88aN5yBQ0aqKyQQhLT3WnSWoN3GdFI95Q6fwiMHjhHPOqBGchXeVucmo3wojFPnGozs0UgbyZ2Ecp25H5OtBEHVUYpJbrSMRMOx8ydBUOtFuN/lAkbjuhDA8FF6i3L81k/efyVVZFEMSpXJOl7dIfKMTQ92IcGGxNJxGbJO34utS10usQxUtyxlzFZQH+Ykov89fZ6qB0+J4THvqziIBY/LhzjFOK8qAIoqNTASI1qBbs7l/ov0+MOImWR4Z8/FEiZ1QHs4IyA4bFcHmQkYGZVkk8s1ZCtAzucFM26iOHUSfM7J3pO9NVNyLj2RwIJ08yWP2kNOTPMKLprgmYRXyj4ddquoY+YgT9pezgv/o1Jk7e5A2ubifA3exGERwg28i56Pu47edvtFyZSJEk8VTC+ueGyQDnfljwscpku7n3k1aica3yrLEctflddfw5Hqc1+5AwY5DwHm9mjR1Dw7HDNta+xlFIAts9ku/Q==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223327099003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Qt0axuGv4Pi4EEIX9GKvucnJS2Vt5nLbAMB0WwoiE4A5tzqh6X14oKP7tHIbGqGzFtvIPQN1bpr4B1MjsDmV8kNyIFskGj7TMjddMyTgMZHtk+oMiIhm9bFlGQGOPhzmL0H9xo8AOomJcoCvOx+viRvznHn7uF2soyDJtSGD4i7CMzCH0NZwWAAKjAq8jNp0gua4bsxRkkrp3o10sLmBc8soOWBgkju+KFGYOF9BWx5ujsJR+SZCq4qNr2BFU/nousxqlte9OjtX/79BkJnTwVCZITbWaepYmo0ccaf1SMlytUfFIObpQA2Fcb9vZkOrJ9ozmrRpeP7PeJ5z1LBm0pi39tv3kNEs5+rtYiXUup4GjsAY54+gQcXw79Tp3poGEE13xrNR3PTcyQp8Z/aeNc60zbF4iaKEP2PjeuxW0jq/h9Tv1Vjso00im0d+W2OH
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:38.1806
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 585f2439-8aaf-469e-a7f8-08df5ab64ffe
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16214

The clock is already managed by the CPG power domain attached to the
parent device for all supported SoCs.

When runtime PM is enabled on the parent device, __device_attach()
temporarily resumes the parent for the duration of the child's probe and
drops the runtime PM reference afterwards. Runtime PM usage by the child
device also keeps the parent device active.

As a result, explicit runtime PM handling in the counter driver is not
necessary. Remove it.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * no changes

V5:
 * adapt to the new unbind patch

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * remove struct rz_mtu3_cnt::clk documentation
 * remove clk.h include

 drivers/counter/rz-mtu3-cnt.c | 46 +++--------------------------------
 1 file changed, 4 insertions(+), 42 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 5df777a38a72..2a5e3bf6ceb9 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -6,7 +6,6 @@
  */
 
 #include <linux/bitfield.h>
-#include <linux/clk.h>
 #include <linux/counter.h>
 #include <linux/mfd/rz-mtu3.h>
 #include <linux/module.h>
@@ -76,7 +75,6 @@
 /**
  * struct rz_mtu3_cnt - MTU3 counter private data
  *
- * @clk: MTU3 module clock
  * @lock: Lock to prevent concurrent access for ceiling and count
  * @ch: HW channels for the counters
  * @count_is_enabled: Enabled state of Counter value channel
@@ -84,7 +82,6 @@
  * @mtu_32bit_max: Cache for 32-bit counters
  */
 struct rz_mtu3_cnt {
-	struct clk *clk;
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
@@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext[] = {
 				 rz_mtu3_ext_input_phase_clock_select_enum),
 };
 
-static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev)
-{
-	struct clk *const clk = dev_get_drvdata(dev);
-
-	clk_disable_unprepare(clk);
-
-	return 0;
-}
-
-static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev)
-{
-	struct clk *const clk = dev_get_drvdata(dev);
-
-	clk_prepare_enable(clk);
-
-	return 0;
-}
-
-static DEFINE_RUNTIME_DEV_PM_OPS(rz_mtu3_cnt_pm_ops,
-				 rz_mtu3_cnt_pm_runtime_suspend,
-				 rz_mtu3_cnt_pm_runtime_resume, NULL);
-
 static void rz_mtu3_cnt_pm_disable(void *data)
 {
 	struct device *dev = data;
 
 	pm_runtime_disable(dev);
-	pm_runtime_set_suspended(dev);
 }
 
 static void rz_mtu3_cnt_disable(void *data)
@@ -923,20 +897,16 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = counter_priv(counter);
-	priv->clk = ddata->clk;
 	priv->mtu_32bit_max = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
 	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++)
 		priv->mtu_16bit_max[i] = U16_MAX;
 
 	mutex_init(&priv->lock);
-	platform_set_drvdata(pdev, priv->clk);
-	clk_prepare_enable(priv->clk);
-	pm_runtime_set_active(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 	ret = devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, dev);
 	if (ret < 0)
-		goto disable_clock;
+		return ret;
 
 	counter->name = dev_name(dev);
 	counter->parent = dev;
@@ -950,28 +920,20 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
 	ret = devm_add_action_or_reset(dev, rz_mtu3_cnt_disable, counter);
 	if (ret)
-		goto disable_clock;
+		return ret;
 
 	/* Register Counter device */
 	ret = devm_counter_add(dev, counter);
-	if (ret < 0) {
-		dev_err_probe(dev, ret, "Failed to add counter\n");
-		goto disable_clock;
-	}
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to add counter\n");
 
 	return 0;
-
-disable_clock:
-	clk_disable_unprepare(priv->clk);
-
-	return ret;
 }
 
 static struct platform_driver rz_mtu3_cnt_driver = {
 	.probe = rz_mtu3_cnt_probe,
 	.driver = {
 		.name = "rz-mtu3-counter",
-		.pm = pm_ptr(&rz_mtu3_cnt_pm_ops),
 	},
 };
 module_platform_driver(rz_mtu3_cnt_driver);
-- 
2.56.1
