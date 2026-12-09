Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817663;
	b=ICPbZoCgdbI38rG9oV9cL14j51wXEyr7VKbLk8tP47Pe3Uh+fa33OHDOiIFgMSFxMxP7
	 Kw1aoj565miRyouyqe9yAhqpgQqrzibMwAaljxrBCgHv7IiWYetIMuUFG5McHxaGosrsc
	 twBdLEMQAGzK0WgfKbTbW30lvf82IrA+s0r7mY+wrawCid7nW1f+5Bn0myO+WnHzuA9dx
	 DJfQqZJaIS0wTNoSqYYJKD262uT0HiG9XK4Mnc2MM69XhChrE5Fm+BdHOO9HFUhCRs+l7
	 R0v4omWevNVnlZFwR/tysrFUl7BAzW6cn/vACL5SL6f0e+dqwpr/XP+YkXGwqZZddww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817663;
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
	bh=oH21TLSQWNupN04xFEL/d4O1iIFa/UlXCYEHSV3Zyqw=;
	b=vAqXdiNbaDziEJL00lka5xEkg/8vNMwYk36XsYHRot2ki1Tffaib34UDlnvdlt1vZ5np
	 reKp3Truedd9wS0XcmqfGBX9KKU4L1wTgQApHvd5yroVvf2CLMBBO9tIeZDExnpTtqGo4
	 XDAm9G3wZHKqyHzHi4bGqHt52dx3gODcLbW7mnZjNJJRdN8Ka2A+PURYUUZ1CgzqUmodv
	 zxdb2LzxGB9hsGAfSL7WcqB/Xi2XUCFEIDXz+Xn8arX9Qmn93pZePOHYvN4+SZBIV7cHH
	 QtHLCERcUNAysPc4EPFDcVg/HwS6m2SOmdo56AzphsKEs99oC1Ngv4J7T+oiEUTCeBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Z9y5v1jQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.60
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010060.outbound.protection.outlook.com [52.101.229.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0349C606A32D;
	Wed,  9 Dec 2026 12:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0349C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Z9y5v1jQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUUbde6lK4trQX4Y00US30uWYTHiB1JBaInalYM8KwmQ8+TmqxR6ndk2wBtGae+WCdMuGPnfyPStw8tzLKb1gbeRtDD8xw9QLBBxgHMeNIWbsxEBG2Mq45oZWAm1JKTk64i+ABbDnd4cPevySMxRLgRwbmYXCCbp67AXeELTfAL2tOXwWxrNRVGDnMV+rj1f65Gyp56dYUZCcq6QbT+p3nwitsy+kboNKB/WaVpDymzggo/malItsZJCGl37mifSMzgt4d5SgUjbeGi5qGproGpfxoU3vf2Wiu0qt8WgiM+0fe2lifPdtOH+dBmazUiiZ5iuKV/pNNxNSDyR7Hjrug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oH21TLSQWNupN04xFEL/d4O1iIFa/UlXCYEHSV3Zyqw=;
 b=mFs4DfJdekjwReuBvfwK3ODzzPaTjP+gRliF3q41Djyj4+Unw3rt3V1knfDDfmocChOI2eqXTxHCQzy/z3hgIzx04gbchozQgzbQs6O+DYqOZt3xUwG/w2BEbpuwTmTBrba3OtUgDYO6LYkmeq+Wed3B2L7S9uWmusgFvSbskhktQWbVsSGYr32Gt1cHbo2EUwZn0VB49Gf66YB+/dQ3715tUehx0E1j/s5DjPbCkXnAI36rfp04Nd1Vpwv4/xkVQsW4uyeqx/4sUw2OlzbBGEsM01Ij6oRIBjIFBHRmdmPPI3WqZfYIs28QcfeN6FM1DWZnusTOlLIHelOJvEXWtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oH21TLSQWNupN04xFEL/d4O1iIFa/UlXCYEHSV3Zyqw=;
 b=Z9y5v1jQpdYHFKNUO8XzZ1yKvSCRk+fNOUyeASG/YlXNJwLJ3TuStiEmYuJwXqLcVcdhTB5u9bURjTinzq5fkIdemgNpYGg6JKku/JR2z+XRP5YK/M18pg1vl13M3FFZ6FfdlrqkkUm6gkOBLss15fxTFs2z7kJf+a5ECooOaic=
Received: from OSTPR01CA0090.jpnprd01.prod.outlook.com (2603:1096:604:218::9)
 by OSCPR01MB13614.jpnprd01.prod.outlook.com (2603:1096:604:37e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:00:59 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:218:cafe::7d) by OSTPR01CA0090.outlook.office365.com
 (2603:1096:604:218::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:00:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:00:59 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 7A5E83000247;
	Wed,  9 Dec 2026 21:00:57 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 04/16] counter: rz-mtu3-cnt: remove manual runtime PM handling
Date: Wed,  9 Dec 2026 13:59:27 +0200
Message-ID: <20261209115939.3587933-5-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|OSCPR01MB13614:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 67c66d10-08c5-4ee2-3398-08df55ec16ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|10067099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261009221727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261022113327099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	gBgmcdnTe6jpSjwgmiZPTERlpaWSvFJ+S7QK7gzpgOCmgLSZdqqWbtJ+moAANRm0bRf3DFlXM8XYfV4TJ2yzcGyybX/SGsILfBBY7cMJtskoQfj2N3vR1clZdpav2iA0Zk9hkEms+RNdQrpht2sosRVSrsAnXXkZUK0/IVxkLuA4xGWr4YUCMgIfikLLx58l2xeYGXUSqgZjZP1lAE7QF5CCOOPo22zPpDGwWwn0IufGxTRq1T7Moo54r3tfBsDrvWXucvslNICX2/1Na8GdpmMyUBaSk8STIkEc0YVQnBYa4qraaxSG/EgFzL7H8FHKDlJTMBqIfWOs1azUR/ITkjGnSdXM8UN1HAbsfL2P2oO5gasKVuS2f69nXFzTnJ3lvAdYHbP/Gki+0VRwVDr6+3DrbFXJ5cpeLECaimEVGFUaBCEDZLSo4YoeRWSXtd3nQZLKDufgqVVwoL2biYz+7j8mgz3TqPwn9WkARc694HZmAcQc1MTn+XbbXutwSnzi6/vU3FrQNLzlFRq0Fov1eKyAV4D/NKV2C/AbZvEUtQJRH+WInkqURtp42Y0mEDj5sSd0gLUl1LaAo4NUGq/nSGziNG6PG1cloG9eOBuEFMEDu9hiEVcP6WQqBdXHGwqsx9DTSVhatXamOP9Nsf/EHyZ/uVuUyOoPDg8MN7VUXd9VcE/qNdSi8q6hAHkDUQhRR2nIGks5jEvtVbpcK9Gdfw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009221727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022113327099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Kh/vnSz8vu/o4lj2ZhFe7UQQ5CUNqLVc+mnV3+7oJ+keblq44/vCBqOE7L1EL+N1t/7Ju8zZLJ1TeYFfaaKktwhQ5AKRF+AHKIOeOwgtUaZEfEUDmpW18wHKCWM/rI+dVLCBQdVnZJZHs3w6rDJYA2cYNDR7KhnjhD3zMKRgFB5iOTO0PHfp+4Q+1oIH6pFS4uWS6jvEwqEaK4MqsHnLJ4GnJk84V/TPR52OUf4RteeLElhsgxGJ+sMa9s9oJy7RVjC9/I41Dk5yLlV9Qqw0GyH0uF2I3rpAjIJxzMsiqs5ZoBVSKzstcmJ1jQ0Y+uUR2oTw9xr4aIJI3rsI0uoKcsSlvLvLo3032XXYmKmLaF5qfsFAXe1bSTfnjHl5UkraHfZ9/JojZQyXyYLfvcoT5vsxtB9LToXlYLeGFB8bwoz+fyyn/xAFh1NctegMmYgD
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:00:59.5733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67c66d10-08c5-4ee2-3398-08df55ec16ff
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB13614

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
index 9f7c2ab0c3f5..d8c6167b8948 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -5,7 +5,6 @@
  * Copyright (C) 2022 Renesas Electronics Corporation
  */
 
-#include <linux/clk.h>
 #include <linux/counter.h>
 #include <linux/mfd/rz-mtu3.h>
 #include <linux/module.h>
@@ -65,7 +64,6 @@
 /**
  * struct rz_mtu3_cnt - MTU3 counter private data
  *
- * @clk: MTU3 module clock
  * @lock: Lock to prevent concurrent access for ceiling and count
  * @ch: HW channels for the counters
  * @count_is_enabled: Enabled state of Counter value channel
@@ -73,7 +71,6 @@
  * @mtu_32bit_max: Cache for 32-bit counters
  */
 struct rz_mtu3_cnt {
-	struct clk *clk;
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
@@ -807,34 +804,11 @@ static struct counter_comp rz_mtu3_device_ext[] = {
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
@@ -871,20 +845,16 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
@@ -898,28 +868,20 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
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
