Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386532;
	b=CevgrgH5J4ksNnsxksduq1WJk6jOxrPwCocqnI9ecVWqLeKwGgxlkukGpHZeoTXTCvE0
	 xACodTkm7swcsOqEeEQ6cz6CViISoO1S8CSNMpLoLLRzSS+lRflpqkj4WkmXGG7gLxf2Z
	 4Gd2u67Ixp1BQzdYUWBxxdQjontfVpZllR8GaXMetUz6hYQQnqf1h1i9xv5NCHe5GWB8X
	 EaPvhkg8GYG1rt55qmIl054PO2yUDHE2Mw0o397ysnnzsYbMSRGPkeXvX9v5VBJIyJpwP
	 IKkfk4Mxv0HkWfyFtqA+FmKBla3XI0EbfvkbfFFBh02PypuxTbNBM1NUYN7PvbwcTqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386532;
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
	bh=MyTJHPCLn1QPLp9C9J5kHnetRjy4AgYkKW1kVTlHMV4=;
	b=DCX2hyHhUZjoP7lA0FWe2gw+YGido1ru5RVQ6Pr2BLcaDas9MQaMmSmyDDfdZ+U8vcLH
	 KgkqTE3+xdRpSRX7mew/2/aWh+IzAY93PBgKirIfHkgyL1Cqa3JhY4R/8w8JJYb4x2yPn
	 unusjIO3kRoPx4ykADCOIply90XYkrJHHscsu+//3lyGJmt4TAId3DrvqOvdfl3wGIgxW
	 pukVSnB5n/zUlb3pWTQD8pPY6Ej0vzp2QHyoDcgAVgERV9NMICxwX8wYumJJwczddZ1RL
	 v6f9T7PHMX0ugx+WNxGGKf7n6skdan1M9OqJY40b1ZJSU6hHrzydwl2IwEPU3FN5n2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=M7qKNr+6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.56
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011056.outbound.protection.outlook.com [52.101.70.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0551606A32D;
	Fri,  4 Dec 2026 12:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0551606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=M7qKNr+6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s9O1kOvO/ZucmzhjbFmwUEnwWESLJV9rL0IdEHumFq9u3+zTlutEA6WXD3LgFIbU0ZfzlQd0mMqJElfEY7YmqjtpmE2BCtVQU3MbAo9fEGSQswNFPfFb5w9GVnK4j8Ljx6f7FYe8YgrAg15CLi+qOu4cSRvBDSka/QS93S53U5JjNZQYiCvqU736eynuIpOe1SFcp8gdAJJX/gilMKE6BvEsOStpViuX/yp6nh2hzTJJtEBJMcaiUIgc1VJfxrB/FpI3DtXf0LOKyXSkuwIuKPNZTsjYvk9EAkzxZWpiaB1zxVcxoC3Hq9mpANKeDnG4AdMusBHS6Ml9inzRSEBF4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MyTJHPCLn1QPLp9C9J5kHnetRjy4AgYkKW1kVTlHMV4=;
 b=kn7uJ06jbCDy0tltLGKxmHjn/NAnc/FWWAmUrNKfwykcrwQ7ONy2AJMY7ku+dLjdh3Mw0oRP+C7t6oXNrpazxiu/Ap6mRBdzcGJqVXnVd8yzM7a/6oP8q7Y5aDvjmyAXhhyqVBtUk0Q8gWDkM+a2zeiaEcOr0Qkt4IjnqLcInyTLd2faD+G2RaKiDh3SsLPXbgPZ3+M5VoRLgBn4HC/OhP2cV+UapzGujQRpJ1vqovu4pEJvMZOsX8mT/k5QEXLPvskId5T/3b0xjpuVErbt4Fl/aFeRWl0/BkbwptyD4pG7CIZqzzctzKJY3R1j30wn/mYwLqIli9fP7uvKLcjcig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MyTJHPCLn1QPLp9C9J5kHnetRjy4AgYkKW1kVTlHMV4=;
 b=M7qKNr+63P89nggyOapv5tlLpEXP1uNe4hOjUZBZjSxtR18QpKY32YPb0CyiOxMELsO1r2u3SSW9kNL5zz7gWFzXLWgJ4OClQHsgid1uw8Jn8kRjqltwjf1eRW8mmlyWMzOhFx6L37FvW6D2y6i9GQk8oAgx146DyUfkYi/+Kak=
Received: from AM9P192CA0012.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::17)
 by GV4PR02MB11279.eurprd02.prod.outlook.com (2603:10a6:150:299::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:15:26 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:20b:21d:cafe::49) by AM9P192CA0012.outlook.office365.com
 (2603:10a6:20b:21d::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:15:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:15:26 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 4 Dec
 2026 13:15:18 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH v2 2/3] iio: adc: ti-ads7924: Use msleep() for reset pulse
Date: Fri, 4 Dec 2026 13:14:57 +0100
Message-ID: <20261204121458.744588-3-rickard.andersson@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204121458.744588-1-rickard.andersson@axis.com>
References: <20261204121458.744588-1-rickard.andersson@axis.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|GV4PR02MB11279:EE_
X-MS-Office365-Filtering-Correlation-Id: b68fe0ea-a127-4bf1-ee0e-08df52004762
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	yLQ/xnq8yQ6I/k0JMT7SZ79Z94arEcvHfDJohp6oQTT8oQ8Ue94kC0vg1fn2+248x+UbnZ5zppuiUZi3nZ1yZHgi+grlX4t//8gNLoMbcn9CheVzXXgv+XFy48xpQr3MuiRsqYJ08oWqvRBk0mQ0hsaf6CdtvLLy6P4vyaFdvwIsTlH+zoFuKAlAVm9D3P650S4CkXYX1XgRiErjUdTgm/7lPgY+unSjYp3jgEOakk8bY26nKv/0dmzSbf1WZ6u4Svl47ToZ3630nZfZCWHGf8EzU8lz/pGDMf++xNag4FAjSJttHRJ5xeeUV6CtYsyH7b4ZBkb1SokHI6zjtoJuXwgBZ4R4fmj0jx8eDfeYZOPF+NRdh5GKJX23/YFyq3Y/cZd+Rz9sglCKGttZ17SapkiqNMZjtMll7JNN3+aiUvN/vghGkmFp04KmXxxE7siwd1pc0As7BAndseA9SD66WNNri+lRvb3oirUkmHqyjwQwmFMhoe6iI/DEU4u+mbttgn45ZfMurAqWBD7tSVJYBZrlB72HkJY89h899n+rM1GjNj1gFU4Q1hpPxK7A6z0t5H3K7HJ31xbPwEWElmU+Zb3YdMFZ/xHbc42uIpxzmkoprU1XJQz4AmNsIrzlObXXzY7Md6gdoittZngnq7pzOBFkvREtVM+iVgtR5TlxBGmHEBq/DlJF/GU1DZve1MRWen5AjKKawHvcRiYtsr96jw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AE7Iw6ps/MatMKF7J/NPJ/ckOWbdc35BfNiBB1Sc0unh6uIp+lrf1FZJG+oNmWqlhT+qwfvQKzaoy9Zas25cORCcCSxdiEPeMF3Ad8j8LrtoSaBUo8JmxJf91kCnjRN+1kYTWo6gk3DnGcloCPZ+mWGULKekdordRAqnWzLWa6tK/aTAP2K9GbCnhgUZwundvv/OiTOKixENwK6RBtOowU+NfZWVWYDd1vFHiYaUN4wiuFMlbYgyupBGJ0rKWXoRdHlrP/uzsaXz7Yd3pbD8N+YCT8AaTP/bUsIybhWPNSucT1HxwtBQpj0ihIVA18YsQg+NpFbmt2J23DAx+SpkmpuFD8MSzGyGwf89OhSrBjdb5dJAyc6PsMfOc8EELno1EuiEMpqNrsELIBgaX6wpFeF5CrePp+s+Q7o/2yD9PJJ7N9azliN+JISPIBGwcoXb
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:15:26.0863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b68fe0ea-a127-4bf1-ee0e-08df52004762
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR02MB11279

From: Rickard x Andersson <rickard.andersson@axis.com>

The reset pulse in ads7924_reset() is generated with mdelay(), which
busy-waits for 100 ms. ads7924_reset() is only called from
ads7924_probe(), which runs in process context, so sleeping is
allowed.

Replace mdelay() with msleep().

Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index 7b3fcfb98ae2..c19441586b02 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -325,7 +325,7 @@ static int ads7924_reset(struct iio_dev *indio_dev)
 	if (data->reset_gpio) {
 		gpiod_set_value(data->reset_gpio, 1); /* Assert. */
 		/* Educated guess: assert time not specified in datasheet... */
-		mdelay(100);
+		msleep(100);
 		gpiod_set_value(data->reset_gpio, 0); /* Deassert. */
 		/*
 		 * Startup time after reset is not specified in the datasheet.
-- 
2.43.0

