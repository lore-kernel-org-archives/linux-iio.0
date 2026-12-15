Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344354;
	b=lo7o7bV958vvvsungqMkwZB3NpKFvYsmYCJEeKv8ukf7l4jwUGVhinl4D+RW3l0vxD3P
	 TOqb+L1WYeoegYkBwL0SDZika5mb0ggDXPGAcbc/roRdFW4MClBWxydW2FNAHuxGtUzPB
	 7y82kIeSicAD+H8pl27uEl13V1wKVCm1Zf4KbEZgHNrKMEk/XL6IqKRxe3X0e4eCX35hy
	 OE3/7S8O/hMr2HpBGVS2ebazmxAfunAZOCu5PZhyO1Zmwmdo9IyjNIWlfAFZihN8Zuaa5
	 1qtXsNgTfT3wGX9MJ0TlazdiBItuKAC4AetTgQwd2KxlLO3oVGJ0JdphGagWo6s5cfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344354;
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
	bh=iBxJc1DXi6c0XETghpowRCEQzTMN5ogZI46bThXcN6A=;
	b=0BUQSMx0uv6r6BHDUYX+xuSKHQs+8nYEZ0pC4Z3l4dP6I901jKTeZp1GJm7AhXy4HL6A
	 9xMSMOEoqd7n8AnRdBHXfFKjQPtJpeJ3UHvlfx8SaDA5AzeDqKnGQOZOX1BxYuViiGiC/
	 0li+NxevNJVgsD5oP1FrOgU19KNgbNjKT4b5Qxq4RxhACOhbxm+39wyzYVousxqHcQYVe
	 cvJutOWw+ixs2PZXx/GCKxdv0rhROqpiWzPtu0UbeKK5sOM5GNyKigZVOBPgt5QrCr9Cd
	 ns3yXj2hPU/hTeOowRy1QK2l8bYxncJDSt7OyL4nHUL+zQ7pUhGyzk5KZLmtM/yLEwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aBhFRPUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.52
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010052.outbound.protection.outlook.com [52.101.228.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A85606A322;
	Tue, 15 Dec 2026 14:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A85606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aBhFRPUM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L4xj+wPPo199es+lH7iSQqjXCAoxn4/qp9KE+hGFERjxGVrm4P5B3LL9UnD7VUYkOd1QBojdxmwRqvRkQG2jWw5vscb7aT7wFXd8cKtk9mjJ2fXl6dWou0JOdB12t3Qd9eyHOr3wYZO89U9uVNSSSvJ0yYQ/YWlP5I/DMGKn/XBLT7Kg712V6g9z79jzo8H6QlEPWJM6fqF2exVtzifMUP1vYoDYAOHbaCOaWMP0j3zc16zFKcowmwaucafdIkKtCgFAwiIcQ4o8zo+4pIeFSOffDFFaSN57sef0QCnHCHZM/M5YJRl1mxXOwBWMc0MpXFQdlJl2etoWG8kvr4Z1bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iBxJc1DXi6c0XETghpowRCEQzTMN5ogZI46bThXcN6A=;
 b=MaxSp7+LPP3brjXYDcnDL25Xy2bHKRAYBdBvJ8Iwy752qwbgfA7f57n+G+dSq/RXR4RzD9luiazZYXrJJT8CE9zk1Qj4IeJcyW8XgW//MNSzjnCdvL1FaZRFXqcPTWPSbONFOGr3uvhS7xziM9b9fOTN4wJ9cadfTxr8ISFphoA+QW3rGdtWN8vgYpkSk+KXMxUiWVU5zD2u4sMPLyjXnkvsFZ6ty4jwOmL6EUaYj26upWAVbS6fLzqPyLWIl2S7RbE2Mt7kwmkN8/REn7eTPAqFXLrwBRYIdk0XKDxkFmcv31CMQIZZJAmr+oH73Soq3ptjPXm/3N8laLn1DrhfGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iBxJc1DXi6c0XETghpowRCEQzTMN5ogZI46bThXcN6A=;
 b=aBhFRPUM5qCMUFsvcrS3NKDht9XoxFF4HYs7sOlfnI4yZUE3wO3pnFiQ8oEpryAJdKcrnIRPMLvDyEjuTsnoe91xAS9mcACjrj3m73hO2Fudt+JVqbfdRO3vKph2QcNYjMdMj6+uZw9ntuNaK6HtqbGgAO9NBccCzGhc38cD/6g=
Received: from TYCP286CA0129.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:2b6::17)
 by TYCPR01MB6978.jpnprd01.prod.outlook.com (2603:1096:400:bb::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 14:19:10 +0000
Received: from TY2PEPF00005624.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6:cafe::ab) by TYCP286CA0129.outlook.office365.com
 (2603:1096:400:2b6::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:19:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005624.mail.protection.outlook.com (10.167.240.55) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:19:10 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 58C9830002B7;
	Tue, 15 Dec 2026 23:19:08 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 19/19] counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()
Date: Tue, 15 Dec 2026 16:16:55 +0200
Message-ID: <20261215141655.768327-20-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005624:EE_|TYCPR01MB6978:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a707d073-80d7-46d6-9ba8-08df5ab66357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261021123027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	fR8Dsg12ZXoRarw33+c2IN3MPkPf6hPNkPt0DJ08+WYnMbePaJhNOQMjg4wNAqylo7EvctkLETuC4ljeKcRthWGMP3kGDVMMl1uCK1WBhV3eWbpOJLGiJzTDr14kMTOYHI71rVny0Eycs0t8AkiL5/kQcR8Cy6Z9ZE/zRxRixpAoJGiEui0rMLpD5imop6dx8HnVSv7NGwXgrV87EWdfrU7DNYhNGSyyMiWLc/iCXMCGfZ+B4gOh+uXeYwsw+aG7yrucl5veglwXARLySOlzEjmbwN/tQCu6DKRQ4pBptL+gILzOcqyqhFaG2brYy6cS+V8iwpK/Sx+hI/95eBti/qqdsBFPEDeIrsRlxCZYV2RkjtO9KEUeoKqY7Hg3YjBT3eknbuipx8stw7C7RxphQ5qNgTbayyrTSxp2QJ3JbetF/ArQ3KsBjb2bQXwoWG3pOdXAQW7xL7YEFdaxM0Z6ZQfuhxSGY8gOS6/yvIW3d0Nd3OqtbEpSfLuRCBmLQVBw3olZpPXZrZLOLRs0xdQH8JnqkhSt41KclqNkgCMh/4afIfsYfVmprxftiN/wQrq6/m6UUiH/EW7ru9x2VaWPzIFMaKlbpbXytAMnMraH4gyzjBltyyYdvvVuy+JAPnOr0BWaOCdn7F+gckeRMcZNbERSja30Mc5SDcvwOePxVYvwdl2HSLcbsmpzhVIHGk1TZwze9l8ZpkxNn8afSiLBTg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5HTxzRm1mowJc3vG2eNQd7RMzATFJq3wl/X4D6joCA8p6sNm7h5RdciNIDKzfBFT5UTmtrz0TlImpiqqM3ArLtlUc7+Jitb+M9DysrC+J4R5C+DSA5r4oJbRMkVaAar9+ydznb+vwzZSRAyJevXIxtxT0me2jPrJWcN5hTsFOcmAvoY6kr9y/mmWG3XHOhAJ5JOIPf6c0m4Ew3waS5yKq+qztABhifbZo+5r0N5BcExjfC35LcQxbFXtuWQsEtwn21jPRSF0EEOHdkl1Dd5zFrCGhhTjwWlb3KYfT0JRBvj21bcPl9VsMSMj+uCtP0Y65w0M/3HmKeiweYNcSjGZAumfOpr4n1OKB6gyIB29GQyvyfTTHkhQoUO+WtWnwCRk80wLZLbn0xLRTm0HKY6ncidQehKAbVudE3cBUWsmI4+SYpIfGSqyrKL23UwVOz5u
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:19:10.6622
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a707d073-80d7-46d6-9ba8-08df5ab66357
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005624.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB6978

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

V6:
 * no changes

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
index 80d73ca357ea..e359f18bb914 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -500,7 +500,10 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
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
