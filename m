Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817668;
	b=BorZLAlwhmy8GUhNt7wfmO44H/XBmutyQ4JaudaoZqAX4yaLKf3+GW53vul3SkG2sj0q
	 RG0uRpiB7N5DWpvIuwsaUKFgIdYA/BxFqsXDRCGB/qex8WLB8aDraoO8llvzy5+x4VblT
	 t8Dz55Soie5lVWqANnlGVKxVEoN7FVe4XONlzYJ1Ev47AQlwb8wcVp8UYUKxW4vDVZ2rk
	 /BhVc6YagEdMVYQwXAGzzv4CCN9AeP+vSpn5K0vJRNVBDiYqKSR3UwIWbxjkGDNDEIo7o
	 uH89DVzUoS1kpJkn6SIuy1Otu3jrIDoPabQNDovQgElRkZm1J+ixLRv+urCO1NtksDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817668;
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
	bh=EaDlieJUEMDR41hFrQMb46o6IZGwri6eRjm2Leo4e2o=;
	b=B1SXG/OBi3jgGkZs2ZjLdPG1p02RvTTa7dxw+mdqOVgxetIjexmezXBhsIUJBDMANydt
	 I5id3tTm+hvXGELiCca5gqMc6qWVm0aH95JbES0/0g3ul8qQZi3gGYfMJ0zW+L9ugFkef
	 ismDkD5wTj7PaqjICYigxgzLWawiXEJ83Wbqyvy+KK8P3d+3Ne26NHCedVBcEGlEMiy7o
	 Z29AfzewTiBF6rk4LhHm2c8sCaAEMyQkIt1P3AVZl0EPDy91P/XYiDPuRTwMUvSfUilwO
	 Reac75tFuJnR37B4wUHbFLQ+MU6NL2QFs+mxIuCZrYCOehQn6UKCtZGviyLANR+im8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cVPTUeiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011039.outbound.protection.outlook.com [40.107.74.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F41606A330;
	Wed,  9 Dec 2026 12:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F41606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cVPTUeiD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yiYmJVpeFw6rDp1vjC72wOqpesMbW4vLWqZ2Oic2xmpyPtbXgy22C5546B3DYMNy53TUuNnYlU7/4AfSLyXdhs5V9giV8vzY9dwJoi7wABSj3q9VluOZvCCrbEptOZAc/z0gjhgGmO+vD1XkoDux0WDfS0QKdx5yx0iWuDRnFXdHvUL3wUEO4NXDFjg4Ww4QC369HK/YCnbzULDMKXIbechYZs3p7XtqeLzgqEmQYMoO7Hzz7qtd9nYh7lzNdwWK111/D9otuxE1Iopa8FixGjcx6a4DLarOQvJN1dfoJ+JLt+Loeyso5/3wAj90bWY1xgIdIxolO84AfX5bJg6Nqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EaDlieJUEMDR41hFrQMb46o6IZGwri6eRjm2Leo4e2o=;
 b=XvXfpwrMWoXaPVroo+rXPx2n03ez3vfXipHM+F3Po1v/5BWNa0LdhT3/xzb3kR1paz62XjqihFb64q2K6J+qGFQa/CTSj907YlqLzlk2lTDEuiUvu6O98WpCI2Uu2uOX4aEQ3kyhpTEQhlX0nbcjGKpuT3Oew5+7AqxBnSqmjPWPhlcM1MvTjI1dAlSe07I+EBFY4tV7pBLdAYEdyt6S4XVmo9exbPSKbpMeofE/biya73L0pd/FjJKuLqjhkgiLrVWtfYUSvw9NQahC9OPvU1sCX+zWl0UNtU3xMQZDH7pV1L4aDw27QYozHc/r+b6hya9kFJXIq1COh7tutRwfug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EaDlieJUEMDR41hFrQMb46o6IZGwri6eRjm2Leo4e2o=;
 b=cVPTUeiDIqdWDyfw6hiraGIaVR0k8V41fIFlsISgpoDG/3eL+9qGqmmuZRaturtJ4upx6tXhUH62PayLSYRY68BrLO5lw3EhUVlCYVW86a+5lsYR9uxct7mPZb/opQDmzDL8tNw6JycEIhAsGmrlrCRr0FyLUpKiZEl8log9CbQ=
Received: from TY4P286CA0050.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36e::19)
 by TY7PR01MB14357.jpnprd01.prod.outlook.com (2603:1096:405:246::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:03 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e:cafe::70) by TY4P286CA0050.outlook.office365.com
 (2603:1096:405:36e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 12:01:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:03 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 024B93000247;
	Wed,  9 Dec 2026 21:01:00 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 05/16] counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
Date: Wed,  9 Dec 2026 13:59:28 +0200
Message-ID: <20261209115939.3587933-6-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|TY7PR01MB14357:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e783e9ef-19c6-49be-d139-08df55ec1910
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	btonfbMr5xlQvvyrIrxFApkQkwaXqKJDbp/u3U/orPYP8qpcrizuDBHL+r+ghoiAnDP3Ne5FvKgXXxnLU4AjohsySvwFIuhVpj5hSld72yDS8CZb8/P/pOnaGUdbPsiKOSx7lb8RmYSWm4YCDmzkl9ZrBqNmZ+Cbvb0QjiyKwX5ScT9CVuqfqHLrTLkkocA0CORJP0k4MKFLXO/LGk86zuYwDAH4daJyMrUQSlglpybw0PkwXMf5wA7JTpnTT8ws6Ifjq0mE961Wep9/f7voFe+zniYXAgT7prlu1P8TGLLpDmFGVMk4sd5zf/LGhyfAJhhSm5ZZUQqOA789er7+3bwxnxLy8WW2yyBHAXlttWewC3F3ivOv8ZwVY/HR8yGjA8n2mGO52iT4MvT1Pv8PO5McEi499Kmy0ka9gZLtuulyY0POyVhCN4K8rekRUuhK/zGwkkSiYA0UJGTh3bBMYbhHsTMxehE/pVBcrqQsCuEfGT9nlIp/ClKksr0+Jilb3cTY6MXduL4jxQWLZc7onSr2m327iGxuyNlypy9cbVDn8Jw9ry0v/afB3Bl+7w11iKeUMPhGVV4K2gdOsUuiLGYgqUxym6jesIiNltRN06gviStN0Agi+5339wkFwEdAlK16GP7+xpBlyeuUq7WOYewzRtx0lZRDwFnEz5pQaJohxx6CcTOpvY2mgNwIVlmzBl4k/8GoT6Vx9mrU/pTFmw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	k+K9UwORsxe1vmXvXnpiwVfpyM7qQIK4q2/G2dliebRVUlAM42nXLBh+3MxO6DzgwE39a5RyRy3DMV8elYeLFCpS2lGQXxEZPk3vrJO1vUWgILuG5rzbt6pj+2HEiYp/ZrtqqCwNbx2Ma6DYF9zC6MIU1BTszPt9peQ23Dgpz8Q2XpUaCNOc/ibeFTtnNNgacf1wT921h235Kcq8ilnbWxSiEpv+ZZVrnX+Puv2Ay1y2v4+siuj8Kyk/okDNxXBPCblRHEFNDBFn/4Sg5oOWd7ZMV3sGItospWrQUtDHJIHuGw4T1HvVDrpnIdeYXOY8TfR+Sa03swEDpbyuRmY+oz4thWxEIILgjQGQJxB3XX1RyLNlnO7bxRO7HX0cZf7Yn6msZgfzTbiIRWOIyTH5SNERVcNvzBQELRQutlOo8Sk22BLWyL8vhaUbzwZ8ocXg
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:03.0558
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e783e9ef-19c6-49be-d139-08df55ec1910
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB14357

devm_pm_runtime_enable() has the same semantics as the current logic,
use it.

Enable runtime PM right after allocating the counter to prepare for
reading the initial hardware state.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * enable runtime PM right after counter allocation

V4:
 * no changes

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index d8c6167b8948..58630bb88272 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -804,13 +804,6 @@ static struct counter_comp rz_mtu3_device_ext[] = {
 				 rz_mtu3_ext_input_phase_clock_select_enum),
 };
 
-static void rz_mtu3_cnt_pm_disable(void *data)
-{
-	struct device *dev = data;
-
-	pm_runtime_disable(dev);
-}
-
 static void rz_mtu3_cnt_disable(void *data)
 {
 	struct counter_device *counter = data;
@@ -844,6 +837,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	if (!counter)
 		return -ENOMEM;
 
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	priv = counter_priv(counter);
 	priv->mtu_32bit_max = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
@@ -851,10 +848,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		priv->mtu_16bit_max[i] = U16_MAX;
 
 	mutex_init(&priv->lock);
-	pm_runtime_enable(&pdev->dev);
-	ret = devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, dev);
-	if (ret < 0)
-		return ret;
 
 	counter->name = dev_name(dev);
 	counter->parent = dev;
-- 
2.56.1
