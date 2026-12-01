Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162698;
	b=I0gHNfkgUfKX9mTR2JlHlLi2Kd0y9zvoVV7ykFyrvGEEHE2wQa2NIX8Y3hu1As9ZpqDh
	 IRPhoUKzUifA2RTrX5hQ0MKhx06GTujwPHA4BJNi6kUOidThxsndko+BP4acS8r2QaeGy
	 PFE0nH0Vb4dPDbXbYtxmZd7oSkRkJBi2PGYorQ6BfpTHtrgj8p6SIk+/t4GvBs6HXCBRS
	 aGXP0bBmB4lfIqGgBl4ejrcEFB4nB6UwlEKdB/j8N3cR6WBVb7eZ7zLTdwJDB9t/oAKAI
	 e4KYwtVzphI0+7ZQi2lEQUSz2hy+Cm+jDQC5uI/+/8ZZdBpeEH+lby0EV5AgKmRNxuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162698;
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
	bh=yBpckovbq3AhqLKIWvJCXgXc3yIkA2k++5BiMkv8RTk=;
	b=IQa0BwJwMAJjVPHLENPKRgEmJ2dG9orekkS6/SW3SArTGjfGFr/1di4ZMcz/8U7PIy8T
	 P9G+2KG8wtlLfcFnCjJr2l+UjMchGeyzxPQCy8s9cps/X5znPiDl4ytwxGncy32GEDmUu
	 r4JnAwmhHz/q9fh7tP1FcQivI4CDInc5LqNcDjfayUldMLLBi432nqdcpp6Awtzy6vWZv
	 IzrIEb5f7biNOw4p8nLZjK3kj1BNrvmoR/kPbkGR6DoTghkYWx3RuAJaENWahKwDm3OhI
	 KUqHPYpfNzVRfGJ6pZBu5pJyX+ktrGSODAkJeiUB6IWZAP8hBjISyApHRTMp0fO0Fyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DOgzvQ+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.15
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011015.outbound.protection.outlook.com [52.101.125.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B13606A320;
	Tue,  1 Dec 2026 22:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DOgzvQ+t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OBqU9BxQ7P6fTwg7oazbc53P4vR5tRlweLAKB/u53b7TPXMv3qjHjvclePsCCULvl9V3hKcjqqJWgFZs1Sd6TH4512z5cfFdU5sY3Vnq2zUBIIslsEeZdsCJ/8d7uqQHjH+OmtpGUIxiZo7vXtOzokTwp73eVZ8O3RXm+Y2cdIAkMf5huN/8lmyu79aTyi4hBFsUl4LmpfLpOP5gP9MYwyYIJPvy/MTcoPfNxrK92+aBK7sgFeKB1+qc9SvysK02aqaFizgc0ONWjh8XrO2yK6mZGjZkZ21Jzaa6aGIlzPVCSeIXrq+xva9yjM0NqY/uBztIApqnlU+P6QGSJwzlFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBpckovbq3AhqLKIWvJCXgXc3yIkA2k++5BiMkv8RTk=;
 b=wf0v1+Q1trCMRHU+TnMYM07nIkIeXEaWZdiPGxKXT8BEA6LzcVj/x1HMfbWBsK2T5XRcpMA+YQ6DUY8YqclQZclsZcs1PQjPd519FiuXkK3rvPMKGevpxqEW1msNytQ2ajqeX8tkaVG2vZuP5BS0ps2m0yBu7AOAZzA3c6AzrRDJ+/X5X1Vojvh1X+L2YnZLgCVDt30eVTqTxgVzTM4zxLA3zcAWCGPipTyj46rVDnA8JrVpbt4TTtamoeHbCY+XDgg9pmcsAnkba5D0zD85o/N70T7MWGXBBSfzDSuaXgoSP4O7Y1eXVkN9jSgQenBfRcdMU9t9c86CAOrN1001sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBpckovbq3AhqLKIWvJCXgXc3yIkA2k++5BiMkv8RTk=;
 b=DOgzvQ+t9rpbxSwTXOEozE1qoOkh6xgwY7AdFMZqnOep6eEsRV36AKNkjsaZc0V5oIDwvPCElgZngSXMJr0wa5oic9mazPRqi//ptIH0gI+9yF292G3ZYlR4bAZazMZrj1rTvkH2TnFlot/LI76Qmg7+ttgHDyAmbmKoOd5MTKc=
Received: from OS3P301CA0015.JPNP301.PROD.OUTLOOK.COM (2603:1096:604:21d::16)
 by TYYPR01MB12841.jpnprd01.prod.outlook.com (2603:1096:405:15e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:51 +0000
Received: from OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21d:cafe::3f) by OS3P301CA0015.outlook.office365.com
 (2603:1096:604:21d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20F.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:51 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 9B5263000274;
	Wed,  2 Dec 2026 07:04:49 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 15/15] counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()
Date: Wed,  2 Dec 2026 00:02:57 +0200
Message-ID: <20261201220257.647022-16-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20F:EE_|TYYPR01MB12841:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 588af7ca-6c1c-4f50-649a-08df4ff71f94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	3Yixhe/gYc0ArfIPIPjiTC0CGWU/+2CUTFPjyQRG1zSfAJLBfk2zd8RzIDw0WusZkBipknr9lIVwvxLFFyWgKCNgzGIZtEjY5Cbe/IUK5srjdRo3J7Knm75kOIXdLODue7COJI61eyCuBv4I0ekuoeFaleo20ud90t8j4F1yMnHHpaIfn2U14f7bvC9vzagF4ro/N3zJutng4AULEQp2J8TbM3M9jnOuwaavvXosL6fiSks/lQzipd7qkDir8qGjKAkMPq+t/xM3SBL9zkTNqDQqLwt2PH1oboDNmiBDVEES0OcMu0h5P8Mptut0fM/dvcfkjBBWjxNSpovKNZhWMrlBmLw1ulxH/4hf7MtxN7alG2Di9+NxcG6Koy7zjewmPJ0x2nc7fcn7sUGGJiGIDQ6YuQ8sQZs1dWUhCLs7CjIl6icBv7K4gObTSPhd0Xb94x9ieBRXZIrp0Jl5hs5HqhOlOGIVD/nixbEtPWR5muMqMP4ChyuTqXMMsvhsfn5ECiMKsXz5ZgCwtrOmO1nqz52dGYvQvz5dS4QW48cKwj0zdxOcUp6UVsQXlcdvyIo+bOoLUyEvjPjp3lo/J4n+78zzqgwGPnVjCx8smz/F7Zfq91Tom+EX3L7h8dovcmvGpawbr3O+sg/LX8DE9Ny01QC5WC6Ij0bFifEPMSnWk5KSBtfHCjIMHSTiX7BE/oOo2H8UlBS7bFE3WPyCV+EsGw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g/vKJoi8nv1B9cUQjXdMIp6eHWbKq9jsHAxFZCa2xFoTNRrjUHBh9vRqoAm1/1IL64BQKWLuzFs3w4QgN5eFwQ2CyGo5sw2ZEdSc2Mb5butsy+ghgn+UxKzYLPGol4nABzbH1EPoZLAUaoq3OeTB/UwwvvFFLmtBQn5n0sdLVaMqjXnK2qr6S7AseiI3eRFxzk3lylVCEYZaM6Jzw2hC8RlcSqF/Z3kJ1XS+qT4duUEiCsI5Qgf9EdPfZAEo1QkXhq0VjaeQX1YeatsCcPBUb8JNQvAFCb8DGlv0FgbveHLWGBwBeChvRIk860gXBUWSMbXMCaSIG88fkhCfMeJvOxKBhoSCGptT8Iw8Fv+3ZEjcqC4+nHVqW26D9kkb6SthOW1tmpO6yEbVlKxUYJz7U85eOgmXVLDHJSPv0Y0a7tfhBtSUPtjLq2B7qFo4+1jg
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:51.4594
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 588af7ca-6c1c-4f50-649a-08df4ff71f94
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12841

pm_runtime_get_sync() may increment the runtime PM usage count even if
the resume fails, which requires an explicit pm_runtime_put_noidle() to
balance it.

This driver ignores the return value of pm_runtime_get_sync(), risking
accessing device registers even if resume failed.

Replace it with pm_runtime_resume_and_get() and handle errors properly.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V4:
 * add Fixes tag
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 56a60dce5859..ee65cdd061bb 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -436,7 +436,10 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
 		return 0;
 
 	if (enable) {
-		pm_runtime_get_sync(counter->parent);
+		ret = pm_runtime_resume_and_get(counter->parent);
+		if (ret)
+			return ret;
+
 		ret = rz_mtu3_initialize_counter(counter, count->id);
 		if (ret < 0) {
 			pm_runtime_put(counter->parent);
-- 
2.56.1
