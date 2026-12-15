Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344309;
	b=qsVpvCYDIduapp/0nZp7axRPJLeyxTj4ixwLLhmw/p1KQbGcPn7lUAdwKR5S4oHAC1OK
	 gTysCwy5jdaH5ByU0WLM7O7v9uRGAFEEJLFQYHitaBqb/Pg2JK8CJ6aVJ/A82ltwuwHH6
	 5oy+9N1zKRZaKXVxu/NpV03K9ZlWgxGsjJTRaY7tN/y5aXL6rpjDbibTt6Kl5Zt5MBM2L
	 EIIZebQ+0d8wT31GekJaFiU17oD1mPPDKjUXSRL4Tn0fvAImBmevapFPElAouGsMQZJmj
	 dZ+y+H5IDufB047smvVPoX5q16rV+t1W6h1jo6IFXryNFBPnFYgWwYh2kiOJqp+YSdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344309;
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
	bh=exLLyeQ1SUKG+VtYwEAUNveT17dIjmFptzHiOvWkRZg=;
	b=dyjg/ogXbiuZxkaJeMmmqtsDOYD2GeWLconflgYuqvn7GaFQe3+2PiOkfzkLZZH6TUJW
	 lj5ry3KPnVDJ3HXBw3MOeXDil+zIV9rCqFJ3SACiobfBWPFvkXHY+uUNH1UAPRzAKIn2U
	 N89dxjeQPdW4rQ9jtBT0oDH/4vzxluAmU4b7DqVRz5YSW7f73nVVVzey/yAaa+tljU6on
	 uUf9CAnGnUXP5+zr2JoODx9g0MC1U61UDrfDw8hXaWFYe60ZvFO6WDalTUWsRbR87tyc/
	 qm4SK9BGBuwmcFLiV3X7RSOpi8kp35jklUDVZiLyQx/wUQP7N6rurxlvocnENU623NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RzU8O6RX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011049.outbound.protection.outlook.com [52.101.125.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBFA606A31F;
	Tue, 15 Dec 2026 14:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RzU8O6RX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=otxoBpMwUNSBbL4mbcLiAlsl3efIdOQN/9bIks5OcfHw5j32Vsa+gyMDy/XSwORzAhl6fcjad8a2iK2un4SHTkGkz+1QpjBHqWsirV6Ek5jU38wUtYOWwTdVdXLkoxPDlhbt/p7ycDUM8JSu4+NMiQDehzuFvN2V1aCvwJmnQ+6UsKIESvhA7Lkzh2H3pxaj1KtGqXYjmQmao7Omg/wZsHzLkOmLO0SnsearrtvDmVtyAlC3luHLDzD4uw6dbG8pyt61gFuIDi4+G6pJyzaLFAZnjCkspAyj1OG9NwHPzMbOk405DOoWrOpMFiw0+js3RJP2vVgVA758pdFpVl8Yng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=exLLyeQ1SUKG+VtYwEAUNveT17dIjmFptzHiOvWkRZg=;
 b=HET9buZ9RwX/Q16YMgHB2VDJRq0ZC3hCWZ44LxWqkfk7Jn98QIkpOLe2wFzo7QfaT7Q/eIkSByh7nFd+tr7iEbgcEeLXH/DpT/sgrFyk02pw2hGTMf28jO2zhk/LKBPEWAOOWu0+n34Z7D7C/S1LO/jPT2QlRNmW9Mk9tdP2EoIgCGUZHjZItq2A/otrGYZx+YqTO5SDMXCRcB/Yo5ZiSS6K8gdI0zKzz9NLdegMlGd0h+oxkb/y/KqZ4ch2v3gGm4VVY3l/Fg+4qbufYfmtDvCVONXIX6p+PxxfYI5eym9aKdr7d61o3l4HPSDiSk4b1tUSwZJuS/cWdfMx+LJGuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=exLLyeQ1SUKG+VtYwEAUNveT17dIjmFptzHiOvWkRZg=;
 b=RzU8O6RX6LUDtXQc0WkGlwI6CMf1agvxRDZanD0b6OIkFpOIg7DaUweJtgA3taDqvMXfstEbE07wkOz3pqQUKW17PRZDHO0TA7im59ZHscrlarfAnRj5hC/ViWxjgP4KeuNJSIzDJy0B+DhxSvkJ5ynY5Ya26TNBGaH6/mNZ2J8=
Received: from TYCP286CA0305.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:38b::16)
 by TY5PR01MB173420.jpnprd01.prod.outlook.com (2603:1096:403:52f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:25 +0000
Received: from TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b:cafe::7b) by TYCP286CA0305.outlook.office365.com
 (2603:1096:400:38b::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005621.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:25 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 16D6B3000283;
	Tue, 15 Dec 2026 23:18:22 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/19] counter: rz-mtu3-cnt: disable enabled counts on unbind
Date: Tue, 15 Dec 2026 16:16:40 +0200
Message-ID: <20261215141655.768327-5-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005621:EE_|TY5PR01MB173420:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f28e3849-b89d-4360-94e5-08df5ab64851
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|82310400026|1800799024|23010399003|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261009221227099003|261009223327099003|261009221727099003|261009223027099003|261022105027099003|261009220027099003|261028144727099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	nIduRxyPc2v/7Hl3ChGT0JTD/bH3V0AY0Zi3EK27mGX4IR+E+unkhtQGLcAd8L8x6qw36I24Gc8nmF5cqPVxGySHMpWlNUbia3Rn9byzOU8fJLc/B8iyrtymmfPrb5QbKRay/sOsHjQv0pQIToQN7t869YIwdy3KKgN5wkJnTOXWedv5L24FmuSSy4Jay4xYv19kub5AerR3fL853IpVkptEoNQgGEIp1kHekFL5aU6Y2ZSGNXAUbWYRs3Nlyu2ZNQzlcN6ZMuyPpFW6d0WFbUQDGuePcI/uyYUGcAcaKKFejgRnu14V4MxCpNZ63D3Or1k+5yxIp+6oc1e2reGJBHSGr1Gk7p1gdtJ3P7nOWm6PGmxibyTkeFYDj9rnIdBrw3eocqRkliV6GeM/t4ytHtZMGL9jax1PGqJ9312+sjgO2WeA0EBrdF7DT3XgtbxghodTxTHFkE/uy1adc7C829JXppX2A2BGSZO1Nyf97S4stS6bxL12thswmMQe2A9BndRzEB7zDF1xpAajEjbasznGju/gJTjj9yOOKERdPoOmULd60WDsODadsc3zIxPysm+lqtBUsvHGCH8JzLSPyigbTcNbdBNbg2B5EuIK1PBZKpTJ1TBVDLdH79ZIk4A8nqJ6jAzWriQOcGQemWrKWmjLpA+YKPRGcsMV4yjzDXBxVpYdGSGhsUuTOlpKHslOc9Sd8Z+WDQCSniBSCkSajA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(82310400026)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261022105027099003)(261009220027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wgroiy3QC+pYm68sp4Dhn2YAvGnkDDvhA8f5sOFg+OHmzK4kSoPF+Q8xqRecUT7r1txH46jPtYgQYjvPhqqWJ/FkUzSVvf4MUABQPhRIcFfLRuOzuCIXRPPMYYzagDwjVUx8Kni5Do3vJFVCGh8eI2854YKq/kEVLz3998IL4NXfMAut4QYTGwfp6aY3x3kzGNQ//RqCgEkiYorP2B9I3zTYtmwZGHUeCRmpkhF1tpmC/k6gFvQW7Wd9oOokNNGZEPeXg0Dlplbuu8ZhDlUDS2ajoa68MgWyxF8+/AuC1LlUCQ9eyzKSb/4+NF8/PQG8a3dCyV7aC4uCNm/5y11/AwHgim21zO5p6pC+7SZxG/SIOTSKEde6eLSbgiYQQZavihqmhOx4CjIdBCmK5cutlkFZn5EuHtMHKNg/qBRgff0z6QneVXBAviM6KPbMdERI
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:25.3242
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f28e3849-b89d-4360-94e5-08df5ab64851
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB173420

Unbinding the driver while counts are enabled leaves them running,
leaks their runtime PM references and keeps their channels claimed.

Enabling the counts after rebinding, or requesting PWM on their
channels, then fails.

Disable all enabled counts on unbind.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das
 * add stable tag

V5:
 * new patch

 drivers/counter/rz-mtu3-cnt.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 3237ffa80531..22d8c5d71a5a 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -833,6 +833,26 @@ static void rz_mtu3_cnt_pm_disable(void *data)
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
@@ -877,6 +897,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
