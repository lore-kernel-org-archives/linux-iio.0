Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344325;
	b=0S2QFn8fzfa8vhBNWo1VxYoHloldCgRlKNfgu95k4tDNfXtumfU1cagyWJ8wZ2ALSzub
	 r3rCwUy7CwDIXY255Cr66XdB+yWwUqfEO02qbWPWOEp5+aRExf1yJjLHAjj/QbJRKfJx+
	 a9DhdsOifMN778Z+x3cUz3eqxfZvsjtxQRVZSESf4xFNCyNDS6MH5qLX1oGRe/77XkH4v
	 Mih83sRc3QSDXkgEiLk/4GBHKGHLo2IHizcJCTCUmvJOpvHYbc/WShbZLgqXpZrca/YCM
	 FoGWvwMj9X5awnh8mVIinH0wcODSHDrsKy610MRJN7t2Yk03IrJW/xztQ5tdzHpsZ/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344325;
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
	bh=PJF665cOb/Ue26OF+O8HTlciZR1HTvQ1O5wma390mTk=;
	b=Ff9N2lw3S4GVeMXQE8y2G9cdoTgFnWupVQoTVdIvZW14vI79N8eifcZD5Oa5ZJ0Sc5Qq
	 yjj/1zpCo3kzS+B5oVB+XpCdYasJzizqq/GewX2JEVj65KAkNTSOEo/CUZ20753IfRcAK
	 9FX2hJlVMYU5HT6Y3Z1nbmPPIHqISweLnSAM1whnO0lVD5H1b5lvjiRVd6mMaFBEEUpac
	 2EwshdPXeZs9gSJgrLxQntUKf6WgdlVwdN1THkfSAc+8s4dUXXIieA8UQX2wXFDpEswBS
	 kfzZV0tqeiqyo/Mgq1iZ0M4S4ucaRSokRaViM3oYTgsfXV61jADXyjtXi0KbzfYZNTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ceR8bLKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.34
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011034.outbound.protection.outlook.com [40.107.74.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5102E606A6AF;
	Tue, 15 Dec 2026 14:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5102E606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ceR8bLKO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bMFiCqMlnMhyAh8ELej9REQZllGOc2romxeGsDFC/tWp5W95vTlX/e7V+iB+5qpHBUoGQuWWL4eTvc3U1mFRRP4Tl3SLowwlbV/lxQnoNjiYHTle4HmlmchKz1imci//+dj2f/5uaPfjO6tvyTQ1x3SkL/a/Lf6q+tz+0WKHEv4NAb2XCMjJ2EFmMI/fKjImiOTVnB0cwl/49EClckaIWJx9AGD5jfmz+b0vDMqZd3TcjnOnjzyOnsAKlw0EwiAuvHwW3AFjsIqKxihAJBL/BgeBdhFKiKr68uUq2T5bHSjH2Jwmd8HWPWqHUs3hMOJZrexZmMAJAL6hNh0l3vVUqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJF665cOb/Ue26OF+O8HTlciZR1HTvQ1O5wma390mTk=;
 b=SZDJfkx6OJwXsJYd/kutgiOiL7GLs/fNAuQdo1QP5xlc2qq+PYYyLgvRwfUUJX2cJ85EZn96t7Z+g5yP4scWl90w3bMuX/GWP3UwHWWZmJpRE16kING94WZliqbt4lS0Q1Ep8Uco77Z52HI9PLGr8TRpmVqvxT7N/W8ZzCINW9uPnEArckfS1ActCW1tqLRqFLxNIuRKr8TLK5Hbd1EDI/a+H0TdBxeSOuN63g/ZxStmE18X4/o7TWqD/x6oXMNkAoVrJqjzJtZ/Cb/7KvKTGYV1vsq2epwexDBSF+tOfkxWi8Z3sFOxpIwvWveZF+Y1AgKMAITe4hl7wkt/BDnZdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJF665cOb/Ue26OF+O8HTlciZR1HTvQ1O5wma390mTk=;
 b=ceR8bLKOTqGxodhYGeNKOtBgZizns8bWwtVHLrJxXYg99ZOCz01Z1sfs7/vv0Qd5XVaK0XCWh+ljZoOVfTMoclIEMvokONhVR/faBlqRb1DR8xgobuQ7WaNmhCtGCtJpLlg5kmDhoSFkfiZGK3k35uDEWBk3mwSzEpmVcSYCfv8=
Received: from TYCP286CA0257.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:455::8)
 by OS9PR01MB12263.jpnprd01.prod.outlook.com (2603:1096:604:2e9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 14:18:41 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:455:cafe::5b) by TYCP286CA0257.outlook.office365.com
 (2603:1096:400:455::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:41 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 0F07C30002B7;
	Tue, 15 Dec 2026 23:18:38 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 09/19] counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
Date: Tue, 15 Dec 2026 16:16:45 +0200
Message-ID: <20261215141655.768327-10-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|OS9PR01MB12263:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 02c4cf0e-636c-4102-c0e9-08df5ab651ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6ft5r7i78vl0L5tyM9gpEWh28s4GKWxTLtlIvUc0HirI5p2IEc82VS6sshQhWhEWOjTzFwZ5vK0s5RigKXLB0xtfVAKXAFsKe/tW+DNmm9yrE7pECr/X8BJPK46kOslDoWGerG1PgnTrQLJgpSAY+oYx+K3IUtNnJ57teqf/nm2QoN3Cw53NlhqIO0yr4/Nbu19oBlxxUoDEAzC6peuE474TQYS3rqcJkGRpq2pXGnVvRTHWLT9Z8y0GDSCAMMkrM18A+RfI7Nm6wkB0X1VraBCzM9DPFN9Ou+LQ8QFVvGK5K5CI1DE4mesZPch4r6yiH0/kT4bHxktnkhW1dwLgKmgRzE8phG9H3meqxkc2igbLEBZZQCR35KnMVQQBoyNRQdP3WaVlzoeo31WSrtZGOz7f5GPRX0pHUVR6nOVRr2TivpYacS8vIks0yGpIG/SGItaFkbaZkYSX2PoHLPGSmTAkqC7s8lKAqQpHz5CVeoismg+7pPMfvkxQd4OKv2mYH5X++L9HfLTr7/GE98OVBaDYeu92/s6bQXBQQVHfLyH8RCI9Vbqt2+G8Jn8OpIKitFeXcb56BaRp1Fz8Fvt3T3emq/lqBm8Bjr69hB+wR/f59WbGkWWZdOy2jZUCKilUKaIUicA30KSuEvNXuRLM3ct5oKcCvC5bxhabDbJemN2B1ZZ9HVPeVgsmAOnobNUNgGW+FwACAAV9vFjLgYHNqA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xE5KyL+Mqq250JCySqHXLLVX0DCdKzt0h51HlQ6IFAG9fTcQUN+l/+bECJtOlaoliXrgZVXenwPK4P7YzCWMZJ7D9QeIwvINhAIrBFOduTDDLX7Dw5moEnv3JvNSMMjguIFo7sydS8NbYcg4ARJnRjrDknMXDDTDoJw3V003dFrV1TBmR8nmmu9I9nP9BZaCgnXg2s1a97SH9tKt8Q8+ahJaWppcKPfPuJpq8+T63DRugU93r4nyAfSubz7jLspODdpFm+nogIo5tadR7G/BsncePQXhBFQnZ7k3r0y83f+ptOxSJMultbJYN7S2ntKGCNFllrpezOAeRDmu0C1EgDMoHDVFeaorXZCpGHy0hXnj6HlrSng0l4vGHhxpbvJJB/LOtPcJ2NYkuVZKzdXmbQJWS4bhTBZgy3RT65UAbS4OnXaivGEtN+yX6sr9kKFt
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:41.0273
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02c4cf0e-636c-4102-c0e9-08df5ab651ad
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB12263

devm_pm_runtime_enable() has the same semantics as the current logic,
use it.

Enable runtime PM right after allocating the counter to prepare for
reading the initial hardware state.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das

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
index 2a5e3bf6ceb9..144728ee9289 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -856,13 +856,6 @@ static struct counter_comp rz_mtu3_device_ext[] = {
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
@@ -896,6 +889,10 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	if (!counter)
 		return -ENOMEM;
 
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	priv = counter_priv(counter);
 	priv->mtu_32bit_max = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
@@ -903,10 +900,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
