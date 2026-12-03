Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305193;
	b=PzYCYHBWNnqLhAIr7bSl6oNUQisQWuMWzudHcEUBgTscCHVUR6RZcfMR3nZoxzqCy8Zg
	 CFk8AGvBymSHnEUkEdBE56xliCIDVIxhz+Ll1iwlTuoDHikG1/kerirFA8U3Xn/29vDPt
	 FOxJnncrv3Zdgvsy1PtTK7P9BPRCTvK8TBxo45Q397gGdOsDwnkBObXouUeeTU9T+So4A
	 4FXyTGDSVwvW9ytR6pRaoBQq08dQPLfxSQkrLk4oLgJrX0yHjwOT7TfyZSXEeOaMQgfLs
	 fKNFc6+eQzYAnhpYTB9GM4VnHCYNu/RqyJObXSaPc8pj10Sf1W9yxOYrapUiTlVotaQ==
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
	bh=dBh9akvnzumiDVNTUbYKto7xsiO/odm1jYd1sno2GYg=;
	b=J9wZM3F28gMhwUSeFRo0p2HNxN4KPMEHWT/vekdYIriw5WWyjAFYUf6nAHVJvP0xO4H+
	 pYxUupEwKG2i2jP7uDJGZZfiP5FMm7SK9HjvBCcF2jt4MveUp/hzJq6qlKEBgOeK8nky7
	 JSNzkS1fGlgs+es8POcgj5T9ZB4MY9/jNP3gavcQ3lpmWK9k1Ju++ZOkVNljAgj0DRahW
	 AMCuNKU4Gb1a4nM+4XOzwIa3B3AD962lDWnGL46z70LGxTRj276pccuD0qQND9DnWrM1M
	 gq79gk6jeolksffoOKISLPJJXJG0N2Fr6DdX/2U94dqekknnkwRuIVjkGB4ejT4SIKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="S/dFVoVX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.45
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013045.outbound.protection.outlook.com [40.107.162.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4399606A32F;
	Thu,  3 Dec 2026 13:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4399606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=S/dFVoVX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBWLlfVukyrZTvtsU+fmgLQ2ZNHDVxsY1rlspx9cMyYeE2rtH+PhUblosyWwgwxv+xCcec5ocQZFKc0WG3F3zpM385lnW0Pydf9VOBE5Lo9O+u0CTLbd9WmPgKX2dZQDMp26tSoQOjzIgnuXpkdRdVzhXJm6YdLNlFbnq/2Uagnm6YtIciPpEYduI8AivxwZ9sAQVqFwidKn5VvXMoEa9CWpdIknLzvp9Jf2kwp6v9AVQHXYZph76XZAmFbkYw8vxHCeHMAzD1lWqhooXFzk37aA8DnVBVdnInvoa2ciq6LL6Dy2E+mu7xcufglaGjAtYfNC3qFkEzp7Txgu2kV6Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dBh9akvnzumiDVNTUbYKto7xsiO/odm1jYd1sno2GYg=;
 b=fyMAouBSuUOy8WgLd9koxzv+VDG16e+ytSpPa8hk5gRRkse5Ch6ApHYpUSHsejkz+hRdf8N5ezs+03qGYGdHAR40KDeNMlHrxuFlj0MY39YpXuH5RjN1eyKTvbbd5RhlCpm/JK+G31EMFd7Z+RasbzFBjuAfx8O9X/4ZO0lqi9vJ34PBjvdm0lQvVBeXzBWa5V5jfkEr0T1SHjeIP4ItWgU2384uin9JD2ouJtgW1s/NTW4Ex/VRfdZ5j8JP0bk2bumJ3dEeUuICyRrmVpoq88LXdkQt3lwCLf69tn1QV+wRkXVBxIBoBlLw7s3YrDsZEPbMFSodC6nVBT3coxvutw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBh9akvnzumiDVNTUbYKto7xsiO/odm1jYd1sno2GYg=;
 b=S/dFVoVXsQEh0a9kfbucdBoH1gip2Kg9fDW2TPynAWQCAxMmUVeykTJU7cGEdF8VGX58iPxQtTBRRc8e9KcotQMMfOe93LfNzj+oKuTChlSomqyiEymbI1FVSpfaZjCBasCYUZfR/SfnwX2CRvwkFeX/sXEBfnJ3b2GNapThT48=
Received: from AS4P190CA0019.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5d0::18)
 by AS1PR02MB7920.eurprd02.prod.outlook.com (2603:10a6:20b:4a2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Thu, 3 Dec 2026
 13:39:48 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d0:cafe::8f) by AS4P190CA0019.outlook.office365.com
 (2603:10a6:20b:5d0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 13:39:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 13:39:48 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 14:39:44 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH 2/3] iio: adc: ti-ads7924: Wait after hardware reset
Date: Thu, 3 Dec 2026 14:39:21 +0100
Message-ID: <20261203133922.4047959-2-rickard.andersson@axis.com>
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885F:EE_|AS1PR02MB7920:EE_
X-MS-Office365-Filtering-Correlation-Id: 49b5f59b-6792-49a1-e5c1-08df5142e667
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|18092099006|3023799007|10067099003|56012099006|261022105027099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	DGcVh2AUdspZyvjkNgVp4T7nBWMPQhNar6BKtuyKMCxEgyt6YQi+R7IQ653HLDW2s8wCP2YpbsPhwo0UWsjUnAWOzTsQihTp2VV8Az3VtoZ0S9ZFkJLHMUKFNIFh/6xGrNBlUkP+JWlZ2IgmqZ6Ev9HPzSH1T8TJj/28Da9yvUKZhoZqTjw7dt2P2KAfR9lbFYoC33kluz6ghxvGvkzE2pZ9EXdBMH+wmktjhKXMhCpvmUqE2S55mYLMIZgRcl1glolLEUZbdWHGTBaLvZojKwbilQH8m6LUMxLPVUeHc1iMRopxZQYOb6sh+7J5B9sN+ZN/s4QuH+GkrbllZMaRyOq+u1X8tfp5RJw1JTUfKXH1//YQyJI8HD8sKdg2D8Rs3ryMgC7eyDSkeI/8WMg+oR4gyC/gNI2RxSQePPSMHSS/5ts1t4IiKD7ZmNb7Aaq1R/odeperP+gZUKpzPgSutzmf3/2eKf1szMEFH1S7y8wfTD6WF+OwhMnfgVKIk1e1UiUJznsToAZ6mEbFDW/MPzNFU/zT6oYyVUKGS+slwbG3gXXRgWEbERa94d+IxnXLusfv0c8zqpDQJLbp2fTfs0/gXaB1gvf43ixRDEnjS93Gk2PCyHbxZLOXWDRZQWo52NrTvUxBNGwAWNP5L1V8ytK7RNpnsq4qM2batbq2FsAeIf0wtJqoUzBsF0c/nv0y5pHcbek0mTJkIRyRZBlXbA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(18092099006)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	z76LlUHJTCjlaRgNMI65In7kClIqag8Cz5tey29TpFiUkPkHvvY5BEn9zTwVxjrtf41cMyc5ppkj3pBjgTL/67ajyNYr141RpM96iXRHr8B8df6I/Gbcpg2LHPr8ueX7UDE/BWRdPjF8vjN7Hdley9smd6sNSdlJJiVeLB52y1PtxQ/POwYIYaKtLpl/GLrrSm/fv5LGWQGJriVNFlCTNP1W8aUtbI7bwNcC2bdI57XPuVIsCToGUoW1sya2oJS7znR5HpEOJa37phZn2jxZw6fZJcXf+Ea2kYhPMI5ITO1jU3aWiTqakLoBDNKNmr/gTMeoyDaQ5c4Rz4WpRovjn0nMH3uuU6oEILxoILGHlBaDmo3DR80MNc12aN6vmSA/PauR/6NX1RRXh/ny/RATE9RlAQbu/2D+hcfVGwZQEXGtaTthGBUWSU8HXXanO1nD
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:39:48.4660
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49b5f59b-6792-49a1-e5c1-08df5142e667
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR02MB7920

From: Rickard x Andersson <rickard.andersson@axis.com>

After the reset GPIO is deasserted, the driver immediately writes
MODECNTRL. On a board where the reset line is on an I2C GPIO
expander (TCA6424), this first write fails:

  ads7924 2-0049: failed to set awake mode (-EIO)
  ads7924 2-0049: error -EIO: failed to set conversion mode

The device responds normally on the bus some time later. The
datasheet does not specify a startup time after reset, so wait
10 ms before the first register access.

Fixes: 4d82b2f98a25 ("iio: adc: ti-ads7924: add Texas Instruments ADS7924 driver")
Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index b357f131018c..82700cb4e932 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -327,6 +327,11 @@ static int ads7924_reset(struct iio_dev *indio_dev)
 		/* Educated guess: assert time not specified in datasheet... */
 		mdelay(100);
 		gpiod_set_value_cansleep(data->reset_gpio, 0); /* Deassert. */
+		/*
+		 * Startup time after reset is not specified in the datasheet.
+		 * Need to wait before the first register access on some systems.
+		 */
+		fsleep(10 * USEC_PER_MSEC);
 		return 0;
 	}
 
-- 
2.43.0

