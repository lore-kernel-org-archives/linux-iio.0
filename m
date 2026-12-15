Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344318;
	b=ynG30U0GUcE+3hkZGHREXuqiw/yNJYa4vctQU+JTdpLMlVGWLLI9S/8Jn2XUc2tdqYJG
	 2NxMeYfk5juvUzrC3mGMeekkctFTUaCf/vFY6dyr6yUJA3UwArG1wFFn/QYVSUjb4DjR7
	 EC8RSNUrmwE3+9lORciqo/raCvlFmOv8BWgj+LMe0S99Z2G9itzoEtO8E5sesDxZhYgpu
	 7zpCNLbVgElYCbv8W7/8IY8KmT9kJKEx3BfgGTLM00hmWa+lJYEWVH03gquAYCogPBXF/
	 ontJF/4K+HnVSFIaw/StvrLU/Ptx74a3YJMMvbedWqPc3JMFxjnqazL/CeS64bcqt+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344318;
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
	bh=x2goc6ywkstb2IOw5NbNiJ1h/PEUfWVKptxBJYFJzQI=;
	b=1d2hdqTM9agmlYQYeO8MxoH6jd5U8x5iGKCVWGqeJ68Udb77UyG6z0ShsuEMG8+NZuW/
	 YoKzF7EJrtFd0VFDxvS8snlIL1j9iy7W6pdSkYSV01XLwYPVTSv2gMKJ8F+c+36yCRpx7
	 kOkhDdCQtJ5uO4HTRfmefWO7hUDC1XKha3Sh3Nu/TwSqR17V0IivpxfrXlLZKBZnhP6wK
	 88M1NRuJImEoViFd1ja/oqf7sG0O8Dc0EDLlerU0hb/8vvzywj8G931P0tjQ6bBbPYoWL
	 UYt4xJOY7NhDOITwHQQG+Jq6mgQ1srj8VwR4E7UfqNx2Fes48cp+csbFYxGzq5jshoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fj+ZVzcV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010040.outbound.protection.outlook.com [52.101.229.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6193C606A332;
	Tue, 15 Dec 2026 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6193C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fj+ZVzcV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x8vFi78E3Q4erNv4nLzx6y4gNxK8I6It4mFn7UF7LQEqTWUP9AcaW/Ri8rkmwYYR7KPa8yOMEoexOtSlp+QFn0pX3ivLU8zS6Kcj8mygpWy0MYxlyiLCxyUgIxrhxmO38baTxy1tEdc102pRmQnDZp3kQgt4mA3GtPYZmrFMVhRqyTjb59/VuW++F0Q+GnFB7hosdKvNM3C3R2dyMljINxPI4dpdcqiVJla8igRgtfXq94O+6NxbMwvMlShgmIN8eiV8eoH7fL0wZhU9W5J/dg9VE9m0ErH34+RV0HVC+dFkmVaZHUwFyWznT1wtXiKtBX+hZ1aIkVX9rFe0AN28xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x2goc6ywkstb2IOw5NbNiJ1h/PEUfWVKptxBJYFJzQI=;
 b=aQQ2Jw7EWz6wNWOxMYby610FcX/RUjrtwpRl36bs9yHXVPZ0UjAcKNngMRRYXtSnkvtNcvOr0OvHT3GfRcyQoONYAghTUa7b+QfCLC2quV/BXRs0tq878QyGPcl8msNWpDN2Qbw1b9t6pAQ4VjRdw1OHSBe/TDaPn9b3JO0Zp4IJlFr9bIQSRicG89Wjk9lCkqpkl9kzUnFin/GBCtApD2/a+5Lko0EAlgmFpqI89ZxVPd4sqVL3V4XTHQgaqpTWTksvY2gPaBD4H2V2+voOPdg61rmw0Zk26fvEUxAo+V2YcPYUw9dWjKrvgXCaHzxKvfnfuQlh0SxSV7Xxhoa7pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x2goc6ywkstb2IOw5NbNiJ1h/PEUfWVKptxBJYFJzQI=;
 b=fj+ZVzcVn/qvqS2LIaHaiuQVTiaPfIAcZSELpuPCLLtW+gJ3sghUtMdh0Qe73StUT9raNruPnAacuU4EeYxnSJTYqO+vMxZjM7LD3tOORDeHBgcZRi1vsbfrkGXfpXxEBJyjzjje21UoFI4YX+eqHTF/d3ZSZti23bCRnasXwnc=
Received: from TYCP286CA0109.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:29c::6)
 by TYYPR01MB12870.jpnprd01.prod.outlook.com (2603:1096:405:15c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:18:35 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c:cafe::62) by TYCP286CA0109.outlook.office365.com
 (2603:1096:400:29c::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:35 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 479473000283;
	Tue, 15 Dec 2026 23:18:33 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 07/19] counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
Date: Tue, 15 Dec 2026 16:16:43 +0200
Message-ID: <20261215141655.768327-8-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|TYYPR01MB12870:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 832aa81e-5309-4d33-d881-08df5ab64e42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|7136999003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	tzV4ISd/0JjrWLQfkxsYmU0KE5hlOT+MhFc+fwAisni355ctyOcKNRwV5P/+sV7izG9UD53Hpcw2+fs2yytrWg8YsWmL+VDMqCefLVmBfJGYZsuVmtGdPrj3TSbvkRxR402NFJyxmsD78k2VVmQFoI3ee7N5yFBgV7GTzE/bInmgU7Lab7+MnjAqokDzyuWUuYZKOXUs42jLv6A7bBRAM39hD6sZtiH59TCyjWx6hcFvnlyzzEeixNeSs57cK4RvNdYbQBV+8l3cs+rteEyn7nURXDsV9qt8Go2hyUGwYx1PdscF82fxu07PdPilkhwpbYVOgeZq389JOf/eFNEqBvEOB/X3Dsp2L/fDxOkhKJ/Ohd8VJBlvzBQblMeToes3M37xAlOgPBfR4Wt5FmJ4WVwzkCqXmfg+63xgYEmSlDJkTGZqTcus98muA6cBAUejV6dlyuYIODp3JX2ymzP1xL6zpO4Biu0MC5wQuves9N6S3t8iqLdpMni+0d34Mvu6GU0VoqpwDRgBTukVULrxMZDaPSbE2SmtbUyUCz2CBfpDV+ajjJ/AR4iBzklPZ/M0UAnTh1XhIvoRzZiqLO3sk6nc5r0Ul8IsDv9gqVfhAlOKV6sJxe0UGH6NilwketB0jVuFqjA03ajup5Y5/eKtbgjt2VgV83z7L80Vmo6IbnpBmskp3ZGTtkjdgXfYVbHGm9dBdFsSL9f9BjGu11j+tg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(7136999003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3T3ozlcP82ocnENmf8VPiKdSqHCTr7nzdTZWb238sVrUXUEYNcnFmubw212g63+VYxUTSiRFcIame31YrYdIn96q0YUoombotr4CF3vwY+r7U+6PD9J/492fpdntrRmCV60NQjSSlyRvAHkhv6Mt/q1udU2yZOvfCsmZlP152HWbQhsaHeW3Uua6WPWN4L4nGnin+HjoP4kOLwhG2VxsQ+taMDtxMCTwCiAZkkyMhe7DluhVIWT7AkA2S5liGXkMz4CMzC4IsP/CXFAHq7KF2OZym420WVcQdZxGRUrgeciM5Iv4PouvQbC/Ffn5E17tVEwrz/qfo/C+TcY24acsggo9PqrdqprOxC6T8VXZm7qlRK+UQYIPv74zQ07HZu3nO+X8ORyjQiowbeLLFxetakYTd6v3dsF+cXxi7CEeGtmyww2r7A6b9d70nxQqWNh4
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:35.2941
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 832aa81e-5309-4d33-d881-08df5ab64e42
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12870

struct rz_mtu3_channel::dev is now unused. Remove the assignment to
prepare for removing it entirely.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * no changes

V5:
 * no changes

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index a4a1a5c51850..5df777a38a72 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -914,7 +914,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct rz_mtu3 *ddata = dev_get_drvdata(pdev->dev.parent);
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
-	struct rz_mtu3_channel *ch;
 	struct rz_mtu3_cnt *priv;
 	unsigned int i;
 	int ret;
@@ -927,12 +926,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->clk = ddata->clk;
 	priv->mtu_32bit_max = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
-	ch = &priv->ch[0];
-	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++) {
-		ch->dev = dev;
+	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++)
 		priv->mtu_16bit_max[i] = U16_MAX;
-		ch++;
-	}
 
 	mutex_init(&priv->lock);
 	platform_set_drvdata(pdev, priv->clk);
-- 
2.56.1
