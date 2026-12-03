Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305191;
	b=J7gUB5gNlgw4akrjfEwGoEgbnDRB2Ih+40JBGLPffT25ezafA6081ZhNbmakaVT/9Oa0
	 vWKs86L2+XWgpiHyHNpcLfbvo5CHrSYmsJO2PfU7Vix1Az3zSAgL5buWytLRp//D/yEkF
	 AFVlimQm8FIbTMt3P/Qv8tv/QgWHttd5l/nhWlIDnnJRUiwlhYTs6Ziu4C7g9rFadETcy
	 YoK4T3nEcG51cBZLSh3QypXRUbPA5NmPCQ8BWYA/hzpTxZrXFLdFn9SBPmDUBRG4QyJv2
	 qLwSvBBmo3sSn7YsQ37GEWDRElwagEQpkU4ZUzFRJETq2LuZJ7z+4XWVeZkern+SQew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305191;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=vPdKgMiqhyRvnbyyhwdwveaGbMKS0h3hMM20rfNVjfo=;
	b=5CK59OjFObwWIjlRTZxl6KUALEsOLCEuhh3Qc/T+Mkxf2PT8ygE36kkVpRiqoxE4L5n7
	 MZ906io3Nu8QxyA6SkYYrLzFjcnbIJkUezIsP4ZUq+V2+qCH78956ZgL//v/o0kmdkz+R
	 6VDx2mGIH+C0/BG5DNNuxTJvK3LibQ+Imd9eUtb4P00/2GNFp0og7IkFlllAtBK9vgL2S
	 bpZY6ltxXz2aOED3rgDTGWaLlR7Ou3PHBtvM9Fu3vojyI9CvskcjhzFyDDSJfyAitr4Rb
	 VUK0BDzYaY7MF506MX1kYxdYuIkzI3gb8Eq0cL4Kc3dOE5zoZs3vehfHlv3C9Q0Jt2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=flCj0HUb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.64
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013064.outbound.protection.outlook.com [52.101.72.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A93606A334;
	Thu,  3 Dec 2026 13:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A93606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=flCj0HUb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNS/ODxeSXhRl486w+3SIW12Z/1Mwv2WoxzFL1UhJSRKhZ/RgwETnyoTiWJwS/mn4gANjdCh4438Yirq2TKiDljhHK5nRzvcSZUNatZYRMRz6S7tKOAiXQomFQdYVDnaIBjwhVJuauos+17gpuyG1ntc4U1pz6afQyD8mNkAXYyJ4rfi0ntFdFOvrwW+CF/R7thUVg5Ca77xqJLWpVKkI/WnnOJ3E7QUrhimuzuOexfeho5772t6TVipbETWR9FEPYj345mZVnxnC76G38+Ge/fEwnaVVHbwX19UkWhUcd7ocesR59SP58cSVOl48+c4T+GleOkrY3gix7ExYw8Bxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vPdKgMiqhyRvnbyyhwdwveaGbMKS0h3hMM20rfNVjfo=;
 b=oTS18NrGXewQFg8uTFR17ykDpzBmLLo5sW+v8ZNescai+bn6the58p6eP61giVaka1Yrnj+1wP96up2XwlcRuFrcMYmHs4ElC4VdYxfz+J5dImpUFFgJHDJ8FpvdJONKpNwt79n7R59aDr193u4PBfpTCJNXd8PYtrRMmjAGR9+xOYmrNXBlC9xmgTYE99l1lyjD8cl2LmG1URGtr6ctPKS0f4GFvxQJpo9KkLSKrK0JWE+qfz969lVjLxGsNyWWwWlRo3UvMDH+NJd9ceTqn0TsB/MDz+oUKqoRA943O7krq6FhEz5ZBIts5X7abzsRzmS72dk46xiSnF5SfH5/sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vPdKgMiqhyRvnbyyhwdwveaGbMKS0h3hMM20rfNVjfo=;
 b=flCj0HUbusy86to3NAR3FOQb6BC0cgZm8t1CTmcVT5MXwpKL5E7fIiqbwayNxwi9hD2J4O5ZIJXpn9UmfJ3wVriQiQkRudi8uOHvSz4JQl5aRsrUGCPa61UPA+q4ANs8HDc/ER3r2PhVIbH/H1Zm8b3X1sEAvvxVxMCDAQTyvXM=
Received: from AS4P190CA0019.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5d0::18)
 by AS8PR02MB7030.eurprd02.prod.outlook.com (2603:10a6:20b:2e5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 13:39:45 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d0:cafe::5e) by AS4P190CA0019.outlook.office365.com
 (2603:10a6:20b:5d0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 13:39:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 13:39:45 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 14:39:44 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH 1/3] iio: adc: ti-ads7924: Allow sleepable GPIO for reset
Date: Thu, 3 Dec 2026 14:39:20 +0100
Message-ID: <20261203133922.4047959-1-rickard.andersson@axis.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885F:EE_|AS8PR02MB7030:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a6c2f4c-5a35-4c30-2c67-08df5142e48a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|11063799006|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	kvbef2F7vWshcTnjaka4oax0pgKPCq0U9vfRFZO7nT4/P7wUe0vtJQIyoardrcNYXDuUDxDr2ZBNZ/OfWE/A4uLSGs+nA4VZobORZzKzixUXeJklC5ahMPNCMi03YIw28Uezh6u7thosK1Bx2DAHWGl8uLqz1J9soCI3VZCvX3ydXWDP76LUx0QKewBaaE7QgNst5/EPl1jkmbW/rjXry9rifWIBpJIWo52/3ht/dyqXM34bfghwjs/MGeODT6QsEju0QJIxS8LqS+TVoQmckHgQ3FK3BsuGf5A+zPvkdTCGhUuh99AeJX8O1BCbHCm6YEkasEKzPaOc6l48eA57XyhAPHqVJW9DYr9nG00YGYzDOw0ic1InQz/emSrO+GZ5VzWk1t28qGEagHJuSq39rTLMVLTUTUMM8SikqsHTXFJ4MBQngdU+Ru/0srjcb6rNLnJ5WgO7M6kktAs+AEEL7iaqDgmFbRMd3pjl2ma1sl2bQeICTEJLffrZj/1nQSWFABAdirEcIYOV4LLcQl2IhUC+YaZyILgdO4/ITHOaqJ/OWFzVQyYGReWA2UCXbmECWW7+iHdP5gjo0YAhhaisFKNuIvdo21W+xspMCn6x4Vevh3zom1kdXwApT0QcFpD+yqkeSdsOMF6o7LwOqSjuqJz+Km9AL86MsIBfCYFYnDrTe+NoZ6UPHvd35yeVwYZF+J/idPFxGwshuxak080vBg==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cMCycwlpS6jrMdoU3j/eLiMSAJsUS/pzmjccqszeSb/GQzAQ7N1kxzJH+sMMvNlY9pGgePW7lOfVYcVlCnVVdNG5qoRv6v7Dxu5mRR/aOFiw30PQydJ2EylHQMMXYvZK9cbaFbQT0rfJJ2OrKZMtmXSenc1q+bQszkJD186WBkgFSh8zjVb/i6I+Lgy0lenV7XBY089wljgXDiyQWBWr3XHxZaNiusEowULujvyCr08HW/AwUOfI0qV07O0FBRHuJHkCpbZyn93ME1VjUTl7GgSkOUacnvKxcYma48vLdamwslTKzfJc9c+QlxttQAK11FxU2hOP84LQC8wIx9MIMeLqzakALYCbBE++01HBFprj/eLcXApuYKXs7jdgqnXiW/hLEOnQwZkP2bdj/of23O0We7i9P5L2FsxBFccHOK6WwmRVFdtU35ZVYnzeFmK4
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:39:45.3361
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a6c2f4c-5a35-4c30-2c67-08df5142e48a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB7030

From: Rickard x Andersson <rickard.andersson@axis.com>

The reset GPIO may be provided by a controller that can sleep, such
as an I2C GPIO expander. On some systems this triggers a
WARN_ON(can_sleep) stacktrace in gpiolib.

Use gpiod_set_value_cansleep instead. ads7924_reset is only called
from probe function, so sleeping is allowed.

Fixes: 4d82b2f98a25 ("iio: adc: ti-ads7924: add Texas Instruments ADS7924 driver")
Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index ff30a52d2850..b357f131018c 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -323,10 +323,10 @@ static int ads7924_reset(struct iio_dev *indio_dev)
 	struct ads7924_data *data = iio_priv(indio_dev);
 
 	if (data->reset_gpio) {
-		gpiod_set_value(data->reset_gpio, 1); /* Assert. */
+		gpiod_set_value_cansleep(data->reset_gpio, 1); /* Assert. */
 		/* Educated guess: assert time not specified in datasheet... */
 		mdelay(100);
-		gpiod_set_value(data->reset_gpio, 0); /* Deassert. */
+		gpiod_set_value_cansleep(data->reset_gpio, 0); /* Deassert. */
 		return 0;
 	}
 
-- 
2.43.0

