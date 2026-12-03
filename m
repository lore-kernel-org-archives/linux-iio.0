Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305193;
	b=AlPUcfg/UA9sBdKU8lhRGN8MOMAcUN854pfwzH2L7jzDabGPJ06gnK/Vr8ihIXdzLsDM
	 rpgCzH5oV2uKG2Kg21Tz7m+HDLl9TfWnpaS2OKH+U6zdXqX/uv3iZkAKcqxfJVtrxN0QH
	 RgV844ji/h/EyYO2BpGZ6djgoFlJpI00W1R9XdQVtbLy/sVTvAcudGpEvYcimqSDTwu6W
	 bLHGcq3CYUPNc29jMjBs+ci7ufKd5qbojQXq9sNhPunm0FsVGDx+LjEe8mRhJE70lnA6V
	 CJ3ngzsSLhi85yjQZbBupDSqrVJt7iCfKsi6rlky0twk/GV4Im/AESvCB8UN4EduxWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=MOGDNtrOA2noIfgAWa+dYufgIK2Xx0unlu1c1KvBJgY=;
	b=LWuPAQTyqxAUrcdNainE6YEbg6UX3zdlDXkOQaDy5smdVYmZYipFJSYJlNf/IHYmAiUO
	 SJZysZWJsM88ktHnN0greLjuzolX4nOxWS95mVjwuGX7aYyBkVwD2VamsMhhy8bKetOt0
	 RqaG6EDiHReClu8S5sKSx8mhdhKJZYx8k/ZxrK0qrkW56Cv00RdNck0mundAMEQMULMIw
	 8sfJi3l4lj2vwPuATOGh1MAio/bQh6UQalC1HtTyXX6jw4iotJK9uPmjVXFcmH0GvOGKo
	 G5lx08avEw6iurqGgjMMGWvafAdK3STzLZvvN4XihtSud6zNGcVrPVzKG+QRyuxg8oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=rkYBeBvU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012046.outbound.protection.outlook.com [52.101.66.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107FF606A322;
	Thu,  3 Dec 2026 13:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=rkYBeBvU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gWSn6MrW1PlDcxnTyLI0xzwH4G79q9A7mftu8QFv1U/35kp9V02iIgeLOhCRGHzJ5HmXcklIzicR8ofaBU7zC3nWIeCEKjmH5tkI/sk2z99rd4ojj9nswHKhB+ZefjNFiqENAUGYCX3VBRerdIBMatFJLX3FV/cUVIIRvqsHIE2X8tqRneSZVs/7MjoC4GI5wVQQmyiihmws8xngdHWE+mHxxJ8sz6Tm6KkiO320XOB3r/okLgzjBOVf7fSM8IUZDKsppwhMDshKEQkcCw8/LfwK+mnHAwPkQ438PpO4QZ/itqaoUYxR6AANUs5nZ9rH53WENDTuDuNuqbeQ90kLQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MOGDNtrOA2noIfgAWa+dYufgIK2Xx0unlu1c1KvBJgY=;
 b=lh/+Sgqod3bzMIdUsMpa6U8PvTW2IQri8rlfbEMtcss3SqK8HzAX0HLR/RzqOSmgbe6e7yVx73Y2vJ6hYOjskicoVHizMLY0S8UYr7lKy5gak8Q+/0nVHHzXMrCjBZYHcuDqBztQXRt8NQydGdHFtWho6g9DK+8hkw3dWiXYCdOwKFBj5/QUMWunphNjTscWHuHQhRs7PMHvbG6WQ5/HVREgIEs4al+R8EG9EesfYiBPM7J65cbwCNhQR9G6SqI/KaiIF+3lPfHaO+3QhKWtv+CyRFZZOD5xaShcguUThqstq6Cf+JWiX25Ecu79gAAIczk9BlAigKGeMAyq44DpEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MOGDNtrOA2noIfgAWa+dYufgIK2Xx0unlu1c1KvBJgY=;
 b=rkYBeBvUCzGUeblLd+tjLVoZob9j1ViPCPMt55hdvTuSL58llJt43haPGMsimzGHcwh1dInmvAjhDGVtYeDSNEcPk4tNoPkKovZmlr7YCe3pNPQc6mTmhCMbhaUPw1+k1Km8svnxz02bff6B2cxvauQoZNvz2F7F0yFOAhBMMxE=
Received: from AS4P190CA0019.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5d0::18)
 by PRAPR02MB7955.eurprd02.prod.outlook.com (2603:10a6:102:294::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 13:39:49 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d0:cafe::10) by AS4P190CA0019.outlook.office365.com
 (2603:10a6:20b:5d0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 13:39:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 13:39:49 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 14:39:44 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH 3/3] iio: adc: ti-ads7924: Use fsleep for reset pulse
Date: Thu, 3 Dec 2026 14:39:22 +0100
Message-ID: <20261203133922.4047959-3-rickard.andersson@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203133922.4047959-1-rickard.andersson@axis.com>
References: <20261203133922.4047959-1-rickard.andersson@axis.com>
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
Content-Type: text/plain
X-ClientProxiedBy: se-mail11w.axis.com (10.20.40.11) To se-mail10w.axis.com
 (10.20.40.10)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885F:EE_|PRAPR02MB7955:EE_
X-MS-Office365-Filtering-Correlation-Id: f10e349e-22eb-493e-7f15-08df5142e6f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|10067099003|261022105027099003|11063799006|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261022075727099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	y51eaByN1izoJqP90MTXdjq/KHOquBhROotPLnvGK4AaQgVkpkcXZgdsh1aLT5kemCR4blsXmoD2F+JnEhAY78lIqDetDnE6P3ZYOyfv7H1QVxw9UioHRPdVXk8MYzd6l4caG3c4TQx+2s3J3KfvfvN5+s2luJZio5H1tZMgVVKAHhz5aF1+skd4yorRJ2yQB87Zg/k4p0ydGTGiCKgaqSZatx2nWUBXigAkaeKxtCP46Q0IDN2MoicWBJUbZ2Z7NptvJyuoGHQCz1HYGFgGaZ/IJgWBUFEon9z2Dj9fDVSx9CsVETjSEOKhNCBnxay6EzP4g6ARSo8sJ+LOBIQbY0FKxNkGGP80MGWRSdlRdw2XttZlUB6KOe/WWQDxTuG4tl3xQE8cr0jg2a3hDTaMRgZfefdZDLZYoVlwBXmA6MkorsNjJ9QMiOWuKt7Ht01dQrViUnzP+SwLA0oxmmx7p0eK8scczTDm/VZBa9bM32sRJvFJ+2AURNjp44OWJg6CFQkoiaa+Zg+4qaTt2A8yLY+Of156NbLWss8xvM8pKkgTH7IeO9F7EWboF3yDcJboZK1x3ATiQetuR0Oq5KgDM3jdvOf/E6TnYZQzu+2QbdW7BPvPnlK/DBjaqgjazLN64Wdww06I/PcKBOMSLxoLRWQPXkFDp50iMtP/SSeVQd5pik3RWturUhm0EEpckIbeRcg+gSw5iBkKSAlaoE4MfA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(10067099003)(261022105027099003)(11063799006)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022075727099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GvE38OlZAf6slNnWj+Z7LyMteRK65WxW+k9PTCyodcqKb40+L2X9HeQlDkW+GCXeL//1qqAb4xXSVFjD/dXeMbqC0dGx/ITwgEqKVZ5UA99Iori1xqy3fD5vIUo7p66h1hcrNqOk48HDgGq5CwtnvEUT80sn8z7Ug/qlN19i1vQWp+ICyxkzARf5WA8v576RHNBPfrINntYTUzdnD+Uw3Np7PXiw47ixceqKJbldV77DFM0eCRsZTNX3eHIwvUWWMylNClf0CgY/HJTbnO61+CZqsWZfa+zIYu5JJ4cy9NemR7u2D2Xss2KMrTB95JZUx37HTqdomPWZ9PxXBjNT5EZlA+uobUEF9oLqeH1rwPlJGXeBBO4B98/lGbcbVvMwXh6OvBEt+QMPmMgAGv4DTa/PP+JF38O90+MoVBoSwGhmXIPDI5Wz5133on4Dx7hM
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:39:49.3807
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f10e349e-22eb-493e-7f15-08df5142e6f3
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAPR02MB7955

From: Rickard x Andersson <rickard.andersson@axis.com>

The reset pulse in ads7924_reset is generated with mdelay, which
busy-waits. ads7924_reset is only called from probe,
which runs in process context, so sleeping is allowed.

Replace mdelay with fsleep to make whole reset function
being able to sleep.

Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index 82700cb4e932..8d23b15a384c 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -325,7 +325,7 @@ static int ads7924_reset(struct iio_dev *indio_dev)
 	if (data->reset_gpio) {
 		gpiod_set_value_cansleep(data->reset_gpio, 1); /* Assert. */
 		/* Educated guess: assert time not specified in datasheet... */
-		mdelay(100);
+		fsleep(100 * USEC_PER_MSEC);
 		gpiod_set_value_cansleep(data->reset_gpio, 0); /* Deassert. */
 		/*
 		 * Startup time after reset is not specified in the datasheet.
-- 
2.43.0

