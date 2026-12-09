Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817703;
	b=DrMA6hh6/OorMp/bxjMfaJPY9gwziovZefKVj++9swRcn+BckmeQSsIwUvFl8Idv+4Aa
	 6v88S71Vxny1yM4BRNv1Lc9VbWgWb4FsNTkNT28bxAGphLUf1j5EvvKqAmyx/z02AAF5U
	 6x9D4wh0NvIAnmldu04fY9bl3Y2l83RtLhfjZaf0+ulIBsEcJnLrCQiS/SbdW4us8NTlP
	 H+tHxI1LtxgXgYMuWaGpLbMvX04haZscgs4KF8sV3Tawkgz2yb1d5/ICPv35OPyXL0BIM
	 8Z+iQGQ3iCRhZGpmfJdIW0JX64VTx8g9RNpZKEpeMN/Aa8QGm1Et2StWIheMNRvr1xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817703;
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
	bh=I9tIwvPEVpz6BxK8Kk5tI5DGkLJvmtpKDzxGwGJiG2Y=;
	b=FQfa0/BvQ3T97nmXfmSR1ffco3S9wdo3JmHzaDWx7tVTGohzS/6V0Ju7nJTa7boEnhPd
	 hqV7dvyudhPKlPwZ23N6Cz2LCFxz2EwCq902NhUTg/DFn+6BtQgUHw2Gisab2s/db90NQ
	 EWlfu0CAY8itwb8FvddRyCetjRT0m22Hubz79ClqlmNLoO6jjzTVYCzVhuCRZ358AxYpK
	 BMfMq2c/LJAdYkDZZIJ89qXeOP8F/ykhhjdgPJOwuNXZFXRyW6MXUvgZJnXS5eLji28iz
	 R7VuZHrtM9PPsK7L3hkb9DDN0pbMTEswl3iwvrOfb6ZZHWFkqnq1fxAvbpo92kHyFmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=LAo6sgtG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.41
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011041.outbound.protection.outlook.com [40.107.74.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C52606A32F;
	Wed,  9 Dec 2026 12:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=LAo6sgtG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NfSBSL34n1FXT7tlX+RQAEayN9q51ls986ffs3jMXb09pAfuKRXmMZU+VQkCehVziqfBTiCCl8Xn2EY37Co8BG0JN8sWDxGKHSw6ZqG8uE6F1CDgapcH2IF8j+i7RkFOrIlrhcxywdblAaTkHKOhzXaoyfnDhnQVtLMip8sHupLnihfvnmmny6UPlzMrdjxL/TGhwrnk/Ryp6yon4kbwOVehmwZ3LhRvnnGXvND4SD7eC96bbMO+5rNP6PtNWulmBBtE78301mRyH83suLEQa/4jehfc1BeZaVx0XfIqBBBJJzA+wMKV2cKlWaVOZZF3F5CFjVNZpJIMZjd6eF/mqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I9tIwvPEVpz6BxK8Kk5tI5DGkLJvmtpKDzxGwGJiG2Y=;
 b=SbZs1S7sLzJkMehwtjnqOPlaBi0XR570t/gOsIG+G5aNq2SHzlv3IcJAmvc6+VNvbMfvBhczXk/g3tNrXxBxouZPMSsO+Hw/yJ2WckBbNe6W7bNc7WV2K2ly/ehZs4bheZf3V/TZbiw6WJ87Cn+iM3wCb0/y4dL19l2rRjcX7dvogq8lB72l2681xDV22dFNUHi/k0aQa8OwjXQJQ5Id4Z551iOBlCvwBdwDAlOlHHRI33mzDUQ6QJbdNL3YJTiZ2YjdvAs/nva9Exl4vG191herS2XIsbfCOYmNs/feBWlOp7P+MEnGccy9/xMf4PsvGcbZUNCrPLiWkRhyx6d70Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I9tIwvPEVpz6BxK8Kk5tI5DGkLJvmtpKDzxGwGJiG2Y=;
 b=LAo6sgtGB9CSKa33ENeRAOlxrV4wZ4OlEzkHSJLRtj7zSLhivq14J9SCIRtU+U8dSHB1RSUOFg9OzcoBYO+oaJu2ZBMujwL0nke2nWTAMRyjOajrgi18E09haAK4RuyrQawNpue9JoxlzsGgJdDX77ce8TPyuIzHKVQOrXktWgM=
Received: from OS3PR01CA0022.jpnprd01.prod.outlook.com (2603:1096:604:db::9)
 by TYYPR01MB15150.jpnprd01.prod.outlook.com (2603:1096:405:1a3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:38 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:db:cafe::aa) by OS3PR01CA0022.outlook.office365.com
 (2603:1096:604:db::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:38 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 0815D3000247;
	Wed,  9 Dec 2026 21:01:35 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 16/16] counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()
Date: Wed,  9 Dec 2026 13:59:39 +0200
Message-ID: <20261209115939.3587933-17-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|TYYPR01MB15150:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 5dbfe2e8-6360-41d7-73df-08df55ec2df0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SjbJMm1QjKY/URz8FxNqHnY2BeTk4XDyE3n2AB30Ffsm/xScTsHk4wUpE+9dJ/KD166XoVnbkWBO8vtDJxtNZhQ9z8dXkh45WrKMvVHFC/8+VV4gg02zLKcz0j/XPZ+dI34ZjWriJcE9GKJa5oiLVPBoX1cRdJRCZkRW6FXOdoqaNno10lR0tB4/1QLV0xltbt2OtDrqqjYTnpAaKtUAgstRQ94bKHzV65buUq87xyWGtzj06bVaz8O7hP9jbbYgI5QkVmq8cgTPeJIpmzJJZPXMazsT5VI5Wi8NkhQd1dl639HD4MSHFNBuGIaZtc1mLXMMrNR/AKzyK0vvCzFp3jxMJOKrerSklPVinE1G7B22Illc49kGircrx3fQ38BqXuLeLlCB6VE5hleK1EMMXrZfhdmHSD95TB7poi6ssuiBRm2+Hen943/mBoC7ByBm2vADxmvKLV7znDHBs9Bj0jfM2fF2sWMV2JketByQxOq1CkeR1CBCjHyi1UBNBn+Ba7kcfosnuE/zh0SG8aB5Z/2nygI379tX8ALIF9eulos1zWbvhu5etEQv16Rga171STiBcmF8OC7TsbJl5GTSv4OFA6opG3sy1iirW3rev6xASJM9BCzo/w67FArR87OQk1HHxpJ9thGrsxxHMgizzB6ndchQs155/khsRM/xRee0kDSOcweH60Q1+EdmaGdP1LbJGCt/0jv/Yt7/yN7odQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JqQh8vRFuwkcDp3Iq0jcbiqGVrnNdHVeOLlh2MHhkJwAsrLoa95fJv6TZ47XY81+u4NsKQ6KErab68/1xI3zrGAlo9Pi1BIXFCsC+NmsLVPaQ+v53AVNSa4MjoPrDPT7vojbnwOZHKrPAf3QTiN9m2CZhNLV0sgBQGeyGShkWE75hWLs3TjrQgcAfYMOYmFH+iPwVugjFGswiEV+WqatDFANSY5KeTJmD/EfmHlphxQJeTS6ef8GDVRpoTG09SVtQXtyV7v9wy9ygTIgFHmVnuGMsDx5+7ECGl3gwhO6yfPdQSShVB1NvmhD0F8eUyUDrrld1HmyTHyHREkmn2GUFGZm6CsKu2/uQ3nbbjJt9NoAAbZBgrm9P1pGj9CD9v/5XdWMemDLLsOajFjINWiO8gsnXJNUJQl2GhFpjz78BwYHoBtMfDuzyFeYZHr+pJzz
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:38.0634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dbfe2e8-6360-41d7-73df-08df55ec2df0
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB15150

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

V5:
 * no changes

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
index 08bc463c2d7d..58ccb448bc28 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -445,7 +445,10 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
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
