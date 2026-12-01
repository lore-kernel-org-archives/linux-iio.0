Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162659;
	b=Ml3SCBs0OfyfEX15F7I7qoJfEA70XqRVXZZ5OyQYV9494tDFfYE1oFdobqadUxWmpLiG
	 UIB9zMNjLsVNGHwB4+8fipGgq06VruheNRipaZkZDshn1qmfeQU53llR3s5mWIBxo230I
	 lQxTpsTmC6Hes/YMyfxUp5nnF8Sq6n8rOgF0Abcu2K8eKAPDGdFZuG0VdLnkdX5ua7NaF
	 5lIx/fT/9jiUhQIcqMJEloe19x+RChbN5ZbKQw5TnJOT+3KkFW+q+MxG9swFQu9x43A96
	 8qLsXq1FvaftH8yrU8BGKvS4GPwXSMcBsKRgsOo0hLd0meG8zSX6HVJaf5i8c00eiHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162659;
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
	bh=fcbY3wJZnApJXQsPXZMV4c3v5SYwNF1pKQWujzov0HY=;
	b=obSikQpegJ4IsGLDMNHkOyWaPwXqlLJZoh18oj3EKPA32eFVBoz5kZI3iLpuizre0zpX
	 QcatWrnxiYL0bVyW435zR2c9voGouNwQlJR/lyQ6zJ2kRbgdJVBih+3XcV3RBh1eUY+ot
	 /tE4/YJU2/nVpQIkDjMrDJBpoxOs93Rj9qql4wI461yAHWoGdu1nsaOQ+ovliWEdyGRQ8
	 elMjoCRT6VbsCqyEBpAZPQfz7H0ocBL7GiIKtSSAd4svvA9jD8B++M2JrXjFcVSEPlSy/
	 KkQMUZYoDu8aHgjkr9hQaGM4KIfP+Nr721tXBkl/u8ujz8GKZlwvOXqc1N+GS7MWGVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="BTDrF/Ch";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.62
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011062.outbound.protection.outlook.com [52.101.125.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0105E606A32F;
	Tue,  1 Dec 2026 22:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0105E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BTDrF/Ch
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OmK6dpxs9L+3oN48P59VtT2Ij5ApbxQBh3RiJ+ehco0y2RXOHdx1FlWrxys3kFO77SBvZ2a1fAnMpliCnDAGNMFiN06OBJaKcKRMfztWRZD5y7WAlix/j5oRJsz3VSed1KtPlAgqlHFzWliKXalhuMrEM/Dxmjh+tJP/lpcBwCgCVs8MIZTOQdPYR2RmpnH2gVdhpoCErxIXqXR4tNGpskeFJtjGzWs0j7WS4IfSOKIxHieTQdLj/AQ62SkvYUNYz+jqtjdi4S7nK3InSDmlZgTJYSx2QHPgI8mwQ7q9PVZktZNN1/mHr2Pj7QrdnIle0mT71pQ2NlPyYH0dR6yd2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fcbY3wJZnApJXQsPXZMV4c3v5SYwNF1pKQWujzov0HY=;
 b=ao8pqBVdWJI0jXdneiFE2QDlkZSbE7EZ7/OvFZW3y4j5CvptkTeYa08NtPXsqCBJgkxHCY0D0WF5pdHK3g10zm3g+a3slkb+ZQKqrogfB8v6rpe7XS8dl9+M5MnE2QCDFCk2vjQm0ePUlvj3L8ADfXTJef7cIJQJZDRmUuGncmWpfbmiLlT+OBpc1ln5YFzYNCyxzie0p59qvzNvRoH9Fk3Lu3uM/3rPdOzKbQdj7wYx2UN26oWCQOpCQGxyQUlAsvWhG8SeUjFZptw0Yzps5w/BCDNkAuYmnGYX/wQl+TNiEWmLXDeXEb7LpJ6ukl+4VMZU4c54M34pJfS4dgJTew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fcbY3wJZnApJXQsPXZMV4c3v5SYwNF1pKQWujzov0HY=;
 b=BTDrF/ChxCffBsM/xfBi+hIKgeljG5VOagtDS9giX8EG8Zb3ovmAg/E6fFO7DMfqnHnmqhGewTKJ/MF+by7eyKbbpPqSJxwkW5fMLmiBMa0ErRKibASF0WlhaO8qjYsxI42HeJORIFlbURCpeoCOJvvCJbXNvGgBwDdSnUdMKfs=
Received: from TYWP286CA0015.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:178::13)
 by OSBPR01MB16288.jpnprd01.prod.outlook.com (2603:1096:604:3f8::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:12 +0000
Received: from TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178:cafe::88) by TYWP286CA0015.outlook.office365.com
 (2603:1096:400:178::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005021.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:12 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 8C11D3000274;
	Wed,  2 Dec 2026 07:04:10 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 02/15] counter: rz-mtu3-cnt: remove manual runtime PM handling
Date: Wed,  2 Dec 2026 00:02:44 +0200
Message-ID: <20261201220257.647022-3-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005021:EE_|OSBPR01MB16288:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f0ad9979-8c54-44e4-0e19-08df4ff70839
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261021135927099003|261022113327099003|261022105027099003|261022075727099003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	lbKBx4ylwzEwiTfjfO3sjFOUx9sBCW06IK7lef93fdfsEsWvIuq1DvsbSNMSfu0niYg7jimxjzJZkJ1lqJ3O8Z5qwUS8oGLOxXR4S+sA5Bi1hgLcbCsXcrgNiWModke2DpfbaT37szMLEWMS1ZvFvDVqRGgTtlh63/6rfvPETVJjLPrrrMBbL0DSzvFGH6s/c9zIuN5T05SY5ALpdboDZZ7+r7NhYIeG8A896d02SYXfisSVjB45Sv0QsmbmVG+CVtzsdJxA6a3rkZ3qKVgG8xTj2cDVLD5QhFWRJJcSiLS9guv2sQGR+Hh4QGUtaxSQvS/VwechXg2HuD+Q7Z2+y4SAcgZEYn66xaU6XF2JWe62QtjVlYCNqCYuKtelzocpHDLMEQvrOgrTN/Ql3Ql80liDq6n4QHvHrX6PXMU0hyTMjfpkU7ohzKNjk6EyNSmkYSpW3bitYEPD9Md/qFaOITJjzMk93X9N/y7HCMjxOqxBqTX/IIY6I9Mk8ERzMs73g4ErxN9O26cae+KCzxbf7kLda8/EAGqzWUeLS1Hqta5/2vdWNv2GZ+LDHjQhuSYqcYl9IOQNymc5uyz2Q2GuJY+YLTUEd7B8Zd+m0Jy9pX/BWVCEbEF2ROM+E5XIrkTv6ItK3efTAvZiFZx0sJDZ9eB9wS89Gj8vv6RO+lCbeSspHs3h024knFY4EjKEvqgea4V11g+QwNSa1v9U91O4qA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4QIQlXUC81iNOXJDjcDKZUp41+GeowLEWNFK+uJxsTJ+1Mf3OzM9bdd4GpHUlrSA0Wo8/Ew+SSfBsGwZf9UKOWjoMffevy3A6UTD67mFo0z610uIPmwrwarD4OUfjphnzuBBbCCT99wH+mOSgzKs7gILnMoRMqjYAAyWL9kixCViOZ0YQC9SK66YuCqNKH0dldDZAK48NbIW1Adym6PYRAa8/oDOAz+SDObsRsOl2sHn4el6+UKNfm74RItUq892dBFBmeVQdjszS1+mPlLKCe4fE9MtCfxqB+YHAjJuzLmegicuNCXBoxku2L+XQ+FSt2czS/EBK9W3PEF5jF7Vrl8G4JIRCj0hfg6UdVj+yu43/yk8Uyu/47+zEKjB3QnSYf1HPBpvumdvETl/g5jWQALxlJfcqpBzKzaeylIrY06ptryDjUgEAvdoRxAwaC87
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:12.2866
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0ad9979-8c54-44e4-0e19-08df4ff70839
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSBPR01MB16288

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

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * remove struct rz_mtu3_cnt::clk documentation
 * remove clk.h include

 drivers/counter/rz-mtu3-cnt.c | 44 +++--------------------------------
 1 file changed, 3 insertions(+), 41 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index bafb8ef82afb..d8f13c5ac525 100644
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
 
 static int rz_mtu3_cnt_probe(struct platform_device *pdev)
@@ -851,20 +825,16 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
@@ -878,24 +848,16 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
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
