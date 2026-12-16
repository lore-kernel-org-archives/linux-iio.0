Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431453;
	b=Yf0qBLVBhr4Rayrjcivg7DoM03ewwjYk8grSduAvF9sX4Dn/P8X6j1E2v0zKW6HZcgQ7
	 ankxL+ph23Q3Rcq9vojbZlrBnojp327eM2eai3xJs5J+LselJDMslYwA4/TwBX5pbK95k
	 PfCdK+6UwqkIAsZqqvmVwTu209hE11TkgBu2y2iNMh4HhH/5lHBfL96uXxcE+C/s6w8HG
	 BH09XsTNarmIB7DknlYX1x6oLDFgN6HsZtVvI0r5ASUkrK+xcUr20OtzB756bOr/+95dn
	 jfTOsLrmQ+7CGfaBznM0XfheSEYW2Du4tiUBKs/hVjtmC9hEwGmNFSHFyUEHRE0P/Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431453;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=l45O+M/8i2CLMcrWIu+tkh7cBBzyJdEKrBlcHpwnZO0=;
	b=ddODurC8lC/9f8rv31aVouLqZuwF2g5SlDmf1iOJGwDY6B1zhJ4RExgkxdW+pT9E9Kze
	 I4WfYTwFLRA8zQWDequE5i4aR19nMa3oDdG+wIkqXEOd2/hi2ACKHrGGNd+mS/sP6IuPe
	 K6eDM1mnKc4khvgLK7zN0A0o0qw6FbhUoIZ1Dq4nsB87U5OAEe9wRFiP79AiRlJTHkckH
	 kPSoDesdwWqiov2yKZPC3uFHMgdK5OHWABHTOz1S8TFa/Mq91Gaa2IyaPBGKPmq9+L3gQ
	 H97rmvKIyP9xfy/G6jqf/bU5Y/c2mSlXAAtsV8S7lcDReeZKpXHYidbkcwarHav4KYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=HfEMTj7v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010030.outbound.protection.outlook.com [52.101.228.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F88606A321;
	Wed, 16 Dec 2026 14:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F88606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=HfEMTj7v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FV28rkxoLXpXkAhH8a9ke3lZDuJnHRAuQY0zPvtdmTceJ1jpRSRsJPG9XxysPHVII8AdssRQS+qEuKy00/gcSV8LP03GXovTb8otxJttnH/L5gb1/xiNkk9cgH9yf/95z15P+8C4jrjQUzp76/YJU8VyeSnhBzXGbWM4frkxlUMgLStYKxWhestU5P1rrbK8gmJiNOcEuW5Fr81ho8z0BorFELJZuej2l5be96MZBNLan3mBCXpXtt3t+XcSpq/k2O354cn1H/5A1IBP6+5o+ykMlW/QB1SLc11iAS0/kuINGmjx8XJQIRi5War6wVqfBSebmcG6xfzTYchlEkcBug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l45O+M/8i2CLMcrWIu+tkh7cBBzyJdEKrBlcHpwnZO0=;
 b=kltQ/cQ7t/9kgvQuVebaWok0KJmZ51GHXG7oIAKqAVQJRcKNVXl5Ao1E/bvItw+0Sy+dLcuTRhYl2gOcctURP1za7Lu24YO7VRQuXLg43F6qTztXLwK+XwLUV9SsfxPU1tU0qq9DiOga3EJiWNaYr56cK7Mnn6yD5GV78NR/NiwvbQrhKh2fJKevU6I9ihk6287l9fPAE58swz/+hhIIZf8E8+ZolNdMXsYxKqtCsUrDtxxKeP9vputGaoeKbsLEl+5PsbkvhhvTPBR+sXvrpQVLQQutUo/7dHbYhxZmmXwQ1s7OSKZK9DtuUtBd5TD9AmORBjvytVzLouk7FjdGdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l45O+M/8i2CLMcrWIu+tkh7cBBzyJdEKrBlcHpwnZO0=;
 b=HfEMTj7vZujCGSCAOTqRP+Ehg/Ag0C8CxO3/g1mGctdOFwe6EglERWT/NoPsGfQpdTFo7yB/BOjEuf3pfJWSyqcxWShnP+lpeK5CRrWTtI7BBJzgasXanuk1RYSdSqtIk8tN1r9TeWcOKiLY3/idfw0LQYH+iKBO0+0DuYlx4WQ=
Received: from TYCP286CA0026.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:263::17)
 by OS7PR01MB17890.jpnprd01.prod.outlook.com (2603:1096:604:445::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 14:30:50 +0000
Received: from TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263:cafe::5f) by TYCP286CA0026.outlook.office365.com
 (2603:1096:400:263::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:30:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4F.mail.protection.outlook.com (10.167.253.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 14:30:49 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 3599830002BA;
	Wed, 16 Dec 2026 23:30:44 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] clk: renesas: r9a08g046: Add MTU3a clock and reset
Date: Wed, 16 Dec 2026 14:30:32 +0000
Message-ID: <20261216143034.135345-3-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4F:EE_|OS7PR01MB17890:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 26dd4b9a-238b-4666-b67c-08df5b812e64
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|7416014|18002099003|22082099003|921020|261026140227099003|10067099003|261022115727099003|261021135927099003|261022075727099003|261021130227099003|261026135527099003|261021123027099003|261021133027099003|261026121527099003|261021121427099003|261026130827099003|261022113327099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|11063799006|261009221227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	QkinAwHiIRMqJOlXTGglnqyTb07PXQCGv3XSRmm1+lnElv/UxxY97eZLDS95q/bIGHD4uB1ZUqiy0AVLCUzLY1O7WRC7W7BuB/P+PpYTWFSmBC02d0zYOqzsErJdSe7hSJ5ngv6NtXm3Yz6RD57q4YJqfG1tu3UnVTvqlfULvpeWARweKX/DVPdx0X9jCtPneZ3JtlQocWOhpqWtEpHNkrLlFkvDv/VvYY+O6VHOjMYOGm6kYMHZtLJMPxlpQfCj37sqcW6TsLthxI1U5h5z/YmCLLUFD1VpSJXTWGNgsIqJn3GMGfnvvnNKEaZdsJuA6ipS5kpplB3+m82OSQLvsw04ZDD/5VJQo8dwMMSTbzlQvM64e1cMS19bum0QcX2T02psCTyApcRdx8JFrtDM8IFF8OVeInGX7oL1QdC6rihQVD3poGLXIOhN1TFxyVjmebn10InZIxqNFN83oboSxwf3d1mrNmOZjtYbb39mpgLAdZLATk7G5Y3eBxsWTl0pMen58enIGOpcUvDfv79oSs1/hVJmVUuydtUCmIuwXzHUbD2eF/5bq9HCBDpzaK0l/W/Eng7W1/Luya1zk98umLV4gqJXpNNqdGl011E1yJfoQtZsFCS5GybZ/xsEoQ9EsN8RSGeH8p2+ZhOVsaP1fLPo2Yxp7vlMsfhPnwUVUyPBlEuIIeJxLnPPweuDPJU4bUAdMwsSXW2a0dMIzx4S1X0moKWqWXDt2NLT6KxukIJsOi/g2/dtd4l0aoyUlUxH
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(7416014)(18002099003)(22082099003)(921020)(261026140227099003)(10067099003)(261022115727099003)(261021135927099003)(261022075727099003)(261021130227099003)(261026135527099003)(261021123027099003)(261021133027099003)(261026121527099003)(261021121427099003)(261026130827099003)(261022113327099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(261009221227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ShKHFcpohXNs7k3aKqGEcRXDuj0V0ZootodsLzOs5Nglt5F1FCcAQOWCIgUiKkjkqAX2rMZ6hOS9lyOBxGVdkZ3YUJGf5dJLSPTikDkVwKd9EQdTzp5HV+fVaFS4L+VyOLojocnYJNmCHVRyzHoVSsxOKPE4/8lzuApENahZ6STkljrxpoDED6GErKWqPhSf7tD+RZJqyuI+c98NqtCQkHaikY08+XLONkWgzWmWSnxFfmIN+ZF8PS+PhVvWBh3UBTAG/kDO0RZ4Hp0lNEPnxa3z00oXXqbwwFj6CV2TCPwjloW7azyzPX2wkbGdLLUvm/55BLX5ePxrJ/9rHjVioMIl2XILSUVC3qg+5bAQjcLtjRm3eybV0N5sfo9wMgGoMXM/vha0cX7MCDzXw7EIH0VZeKB0LOgu6bprhS5EGO3d7GG8gQGGJ18bkD1OzrP4
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:30:49.6455
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26dd4b9a-238b-4666-b67c-08df5b812e64
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17890

Add the MTU3a module clock and reset entries.

Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
 drivers/clk/renesas/r9a08g046-cpg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/renesas/r9a08g046-cpg.c b/drivers/clk/renesas/r9a08g046-cpg.c
index 3833f88125ea..8f64031b553d 100644
--- a/drivers/clk/renesas/r9a08g046-cpg.c
+++ b/drivers/clk/renesas/r9a08g046-cpg.c
@@ -410,6 +410,8 @@ static const struct rzg2l_mod_clk r9a08g046_mod_clks[] = {
 					MSTOP(BUS_REG1, BIT(2))),
 	DEF_MOD("dmac_pclk",		R9A08G046_DMAC_PCLK, R9A08G046_CLK_P3, 0x52c, 1,
 					MSTOP(BUS_REG1, BIT(3))),
+	DEF_MOD("mtu_x_mck_mtu3",	R9A08G046_MTU_X_MCK_MTU3, R9A08G046_CLK_P0, 0x538, 0,
+					MSTOP(BUS_MCPU1, BIT(2))),
 	DEF_MOD("wdt0_pclk",		R9A08G046_WDT0_PCLK, R9A08G046_CLK_P0, 0x548, 0,
 					MSTOP(BUS_REG0, BIT(0))),
 	DEF_MOD("wdt0_clk",		R9A08G046_WDT0_CLK, R9A08G046_OSCCLK, 0x548, 1,
@@ -614,6 +616,7 @@ static const struct rzg2l_reset r9a08g046_resets[] = {
 	DEF_RST(R9A08G046_IA55_RESETN, 0x818, 0),
 	DEF_RST(R9A08G046_DMAC_ARESETN, 0x82c, 0),
 	DEF_RST(R9A08G046_DMAC_RST_ASYNC, 0x82c, 1),
+	DEF_RST(R9A08G046_MTU_X_PRESET_MTU3, 0x838, 0),
 	DEF_RST(R9A08G046_WDT0_PRESETN, 0x848, 0),
 	DEF_RST(R9A08G046_SDHI0_IXRST, 0x854, 0),
 	DEF_RST(R9A08G046_SDHI1_IXRST, 0x854, 1),
-- 
2.53.0

