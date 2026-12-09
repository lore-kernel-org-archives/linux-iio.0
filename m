Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817659;
	b=UDw0qu22dflFuZECMVergfYa5ScoNjk+ARtxg4gcaS9/NmBjhERUDQ8hR+kGwQ3HsAJb
	 jRIhx8FgsW1FlIRv5HXU7n+gQxNh0/z7pxJU1j/yRURYaCZmhlUkTG7vw/UwpOz1Nvmu6
	 xzBzcbJvOlpLI9aMMHPWFKfwXRMSZVJS1XwewDxZilEFFTdvd01IMzfU3Sj+i1zVvDdGh
	 A8xApQlZM/hTzicLP3/HyXUg1zdu1CX7wVfpQ7us0hoba2q1X8FDX2CwRcQa8bAGECyYo
	 lBaxRh54oK7E8aT5dqHU58Olt+2dEztdq+SvfsDvxDctuX2b6ksqzj0Visx9XYpkTCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817659;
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
	bh=51+8gxTPNsjnzzNg3um293Bo9vDg9WAbMLvzyMM0cYA=;
	b=kAr+T0UjabvAeG56mrU8fi3bctaOG65uVb62olWJfO7ysigd/nJi55S28CDbx4hFNDau
	 btfxqGbXb2ZaJphaf6G45yQBVzrUfLR9uZ9K5gLpMOZdPpnxX/VejO04zzjRgyiUxU/K8
	 BlaOI+wswMGks21JRUkLuMIcjh1B3dIm/o9UpQ6DcW8WmeqEc2/BRiqxBADcO4Hrsnpt6
	 5rmDO1hsepLLMrLC02ScW+BycMl33P5ov7xWg0g4ko9lh7ytXVI232HqjszoFGQAsq1aI
	 WtEocnffEj9PjI8PSSlGpYmbIzyfuRBVq3P+hW5WA6ss9bEiDl/kLdWKkDr1uCg9M0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="FJzK6O/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010007.outbound.protection.outlook.com [52.101.228.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50026606A33A;
	Wed,  9 Dec 2026 12:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50026606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FJzK6O/f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KrBFaqJJXS4mkttCJZS6aEEnub/G2CzhbtnwXz235uiZVpR1JAnM0urvualQvwT7tufG8yRrJxFR7ufSPLRagJdNHgjuy9HA1+OB8T2AuZ3c99RFe6qRqZAnj5b8VKEH3Ug/rAGL9sSi9hd7uaWulFcos7+1/lD+H8jyCKevrPlt6ndnnXd2wDRUDjYamCwNs5cUUTvIhThzzwIDkgeX0bZ4pCSPt1miPEm63aE0WQ5aryUgZnKftw5CNk5RS21yeoJoHDQP0cxz5ftQLt0uR7s8UggFjsmcqUHPR/UigvtIf6jgXuV62gy1WV3fQeIRr5051mlwL0xSc+2MC0QxXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=51+8gxTPNsjnzzNg3um293Bo9vDg9WAbMLvzyMM0cYA=;
 b=YicrCVD6D6CVsWecoEGvr/ePf1MWhvIAtSniC1f9hZHMlBetiMyc6iPT1cpb58Fdb0gq8N2/yeFvZbpmnJOYlYV+QpDpjktv29TdW2vd9E2SA5HzO6xWE+iRT/Cq0S73gPK2KZfw1xkJUQX7BGpwSrFl3cR3fxWgGuyit8kX6UBj+slG8k7BTjQFE1xA1BunMkjYtdgVLRc9cmvn70aJCupc1nwZZHfCT3RZqoOIHTxTuQtEMBieygvcoxhKxmyY9gjtgiGns6zYlm5tuzBxoHbl5FQGv2qgVtBaxL4o+T49yoFtuvcg1FLSllLp8aA6pQ2Sb89cNhmFfb9u7lROaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=51+8gxTPNsjnzzNg3um293Bo9vDg9WAbMLvzyMM0cYA=;
 b=FJzK6O/fJMvdkL2xLIM8fTzg9s6DugoH99VC7kV9MVsi3WWYZOZ+KpH/SZYSfcNa0H6+I7uVw3DBLTdVtWfZIfouSS6FficEYwK+ftPJM/HvXcFKVJurtr2xJjf0bCZQTiTWU6fOoZbsKWOmUkZIaJhN0yqpJ5zeW8YdthRKMyE=
Received: from TYCP286CA0170.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:3c6::11)
 by OS9PR01MB507043.jpnprd01.prod.outlook.com (2603:1096:604:54a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:00:53 +0000
Received: from TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6:cafe::1c) by TYCP286CA0170.outlook.office365.com
 (2603:1096:400:3c6::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:00:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4C.mail.protection.outlook.com (10.167.253.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:00:52 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id DC5DE3000247;
	Wed,  9 Dec 2026 21:00:50 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 02/16] counter: rz-mtu3-cnt: disable enabled counts on unbind
Date: Wed,  9 Dec 2026 13:59:25 +0200
Message-ID: <20261209115939.3587933-3-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4C:EE_|OS9PR01MB507043:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 8fba910b-3668-4e41-e78f-08df55ec1308
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|56012099006|261028144727099003|10067099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261009223027099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	K2+3KXJr7ENHqaH1KnuXpF7JbtISJJi3THVX7IQJbkGMn+q2RxPWT6oOCjiCus6XU/uOw6vlbwgaZVjmfIWrVXU2cbdo+e839ShZlaox3VxCLaRByqLZS22CBM7tyanXZwq6rhSrPqYPFS6h0J3GRccwjmwDbs6gNIC89UaavHSUD2wsWR2VoSNu9rCHZP5wA8i0Lk5qYPpK5hhTWzolrcbGMa0aEDbOP0yVjW1JkUIHwHnohq8LoWa95ZRcMLYC5BDolABWOQkxu6F/L3h6wgzmybCKcChEh3I6tW0vlYUvMAPv/wuJYAdfyNN2OTilD98AK12VTkCIOMNhu4bNq6dboXvBzrtpCiE2KgZUZDLNPj211pStXqFUEgOHt34U3vNEseutmlqbsadDUE+/wbB8wETNqvZQQV1vgKeI5Yq6j+XLo8C4v+7+2sbAQNdpfUYanIgpMvVtkq++hGPsI1ghg0hqEiW83M91P0e22IMlUr+5mLlUX+euFl6cs8xisRyK6b5LcYSIGQvTPWdwlrdbM2hFPYDnmTefAY8tm8b5B3hjloHqAhOIiHdVTIwaN4K7+JsIiT7NZHKZS70xJofVgUi4pSTwqfz1Lst+9n2mFWyG5NHLNIWDKGJx1Ns2m/w0228iXk6/MxVN08OEZI8+PaQUbpSbN5CYIvBBfNyYPGT/ucIeribZBkuTJ3/gSprOyjJk5tcgTIw0VUh8yA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8T1BBSJ+hDaeGnitvyYIwCOWy633EKtzoDSvkOKf2bmpz/pxAsQmXHaAeAF+he6G3zfemDEWG9BtglgS8GVM/HxSg3unzKQ6tdP2M39RzzZTlfe1HFEC9OwVFehR4HDkKHpudIu7fuMd4NyV37TslU5GPT0ry5/GD29nN07gBY1pODOiPniHTXVyvu9sNjymJIx0xBZmg/h/wXxNYAYefpUC2BaCQLYTlikQTP8u5VGegL4LA4lStwttxSekiUnQy1n6ollpHAJN8xwCydhERSqJbMXDgMPPFPTERk+hiM0uMmXgTyrxtjZSU5HU0El9mxM5Ds+h+tQWm7DpXLTZtbuO35YM9R2EXw0KHdJglJKwDRnEmPeMAm4p3t+AGL1QguIV1WKTnYcx9O9EPTmPlSzpusMP36vrWc9CB2kQ8kQKZpg/HjssHGk3LTejvQx/
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:00:52.9387
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fba910b-3668-4e41-e78f-08df55ec1308
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB507043

Unbinding the driver while counts are enabled leaves them running,
leaks their runtime PM references and keeps their channels claimed.

Enabling the counts after rebinding, or requesting PWM on their
channels, then fails.

Disable all enabled counts on unbind.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * new patch

 drivers/counter/rz-mtu3-cnt.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index e9f31cd83e00..a030f9f03d15 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -837,6 +837,26 @@ static void rz_mtu3_cnt_pm_disable(void *data)
 	pm_runtime_set_suspended(dev);
 }
 
+static void rz_mtu3_cnt_disable(void *data)
+{
+	struct counter_device *counter = data;
+	struct rz_mtu3_cnt *priv = counter_priv(counter);
+	unsigned int i;
+
+	mutex_lock(&priv->lock);
+
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
+		if (!priv->count_is_enabled[i])
+			continue;
+
+		rz_mtu3_terminate_counter(counter, i);
+		priv->count_is_enabled[i] = false;
+		pm_runtime_put_sync(counter->parent);
+	}
+
+	mutex_unlock(&priv->lock);
+}
+
 static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 {
 	struct rz_mtu3 *ddata = dev_get_drvdata(pdev->dev.parent);
@@ -881,6 +901,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	counter->ext = rz_mtu3_device_ext;
 	counter->num_ext = ARRAY_SIZE(rz_mtu3_device_ext);
 
+	ret = devm_add_action_or_reset(dev, rz_mtu3_cnt_disable, counter);
+	if (ret)
+		goto disable_clock;
+
 	/* Register Counter device */
 	ret = devm_counter_add(dev, counter);
 	if (ret < 0) {
-- 
2.56.1
