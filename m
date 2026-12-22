Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920862;
	b=drYqIgNJJr8eXzw7ciL30+77xVLgwBCArUvu5WJ1JQNXtyUGzh0kVKrjGUApByVkhe9V
	 F9ZZ6V24dToa66KTh1v28c9Y60rrLn/h5AmVBp7BToL7OM5WnnG//r0m7fHIZ/R62lHWn
	 0X88tRs96BF0B6Dx+WNn0OWLq9AjCUeW+L17/3uVtsIyzWFPrZV0CCCatd0ql+iI7Bj8t
	 s+qUUdN2ndNQOSiGNtiHloQpXEni9xMdfDTyKCVsc6j7sdG4JWE4yQdYEUNW9Wr0v3RMa
	 j1jkSY+XitlpQidqxdUz79TQGIh/ItoYIAcg9GUZfxs6bEvdLs2USflDTeWm5/CrLVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=RxOjTb5QM3oypDedCs/zQKh8CL8BKz2ddzRdU1Sbp6I=;
	b=1ht6UugIca5zHt3SZRgIHjdVnbDG6BCOozuMuaxScqGtcdUf3DV3C/TzxYj1jTJcEPBh
	 4qe4fmHX1UVKPi7dkjL5ddLK8BrmIzQxBSeT4WV53FD/Vd1/izziLAc0DExPZOZcoGzrk
	 uCXwj0e5UTD6pCy5ssiqzAu5RjMHxvTFJSpI5/2MP7R8xtl8iYB2LoDsyqeuR/BYqo/SG
	 qEC4Q6kgoPm58PUxHXoR7D5mLZTimq2j5bKAOfWbJ+ZQ4LFxwOMlFu6h8gnOi7Nw/XbAr
	 +EXaZDUigICLdTxlSHScwcrSwABELR6uZRlAXHfpsTBQUUh5ESB9AR9oDzzelySiF5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U2jQz+5a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEB9606A336;
	Tue, 22 Dec 2026 06:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEB9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U2jQz+5a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYWCdCWCY0AMTv+gO+8B0r67/Gal5nS1iLeWugCvXoeh2JGRDCDKf7MwEyBnYhjm+2EGVzD9v9SAavtOGTW20fFHKWopIDQTkVKhzFqTFBGdX8q18bJ1NnC2E/Nj0vsQlApiWmN01YuomBp8j6viv/4KpweiO5tLYe2nVir5pHUYqyUuzIoOM7XQI1HcCJ6zB5ZWZVN9UOjuaYJRJSqVzr+8wdsKUcJfaZwx1qd35kcMiNWMnMVg9KvgNzIhPx6366BqvJnisijXOdtqlIU+2o6dkvU6WgdKWEOjiKxeIxzyfEMXAvk4h2R41Ghl2SLGKMlbvB7ibW2OG6iDbtdh2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RxOjTb5QM3oypDedCs/zQKh8CL8BKz2ddzRdU1Sbp6I=;
 b=a7FKkiIkqNMPx2BVKvQYVMaqHlljFelssyCBl0NWq//mbo79ZsY4bK8FPq1zY3yWS55JyEkvQwUkRU5Ac4984C4Mg6BgzNVVlVo3iFy2spa+IJaau+/Phbo2Gyrgel9KPvz38RNUI/pPQG2mEUEW3fmlDjRrTTASnnFP5MFhDAMh+K7AfLDFbo+KE4I595f4KUgdO3j91YCapKpLBjvzZDOJONwKaziT3hDEU8v8tAHqwQ5S0OsTYEUUH3jbc4934lZ33pZ0rkQ1CN0kLdNE6XVBxIlzEj4y5CUiROIvwMtNQXD4j60Ijb2/y1gNHJRf01K0jo0xp9MwMcBKymtYaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RxOjTb5QM3oypDedCs/zQKh8CL8BKz2ddzRdU1Sbp6I=;
 b=U2jQz+5a/qZyPgyoWOaixbHRnHtUAuKMgcNCfqPD3ZWnFuIwdwGR5S0qs/qeZFpmsiGlKmFoHz1j70IogkNBCTvwOIYDZc80dJ7Q9lNASZ6Vp7EGLMKRgz2BS1SdWuG/Qs3NOx7nnzyRuv5o//peUJGkTNpMWE9TYwlT8GBxifU=
Received: from PH8PR20CA0016.namprd20.prod.outlook.com (2603:10b6:510:23c::20)
 by SA0PR12MB4366.namprd12.prod.outlook.com (2603:10b6:806:72::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 06:27:38 +0000
Received: from PH4PEPF0000B60C.namprd21.prod.outlook.com
 (2603:10b6:510:23c:cafe::2c) by PH8PR20CA0016.outlook.office365.com
 (2603:10b6:510:23c::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 06:27:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60C.mail.protection.outlook.com (10.167.243.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 06:27:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 00:27:36 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 00:27:33 -0600
From: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>
CC: <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Dileep Kumar Nagavarapu
	<dileepkumar.nagavarapu@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
Subject: [PATCH v7 3/4] iio: adc: xilinx-xadc: Add .setup_channels() to struct xadc_ops
Date: Tue, 22 Dec 2026 11:56:53 +0530
Message-ID: <20261221-togreg-v7-3-543f4ae2a589@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60C:EE_|SA0PR12MB4366:EE_
X-MS-Office365-Filtering-Correlation-Id: bccf6eb0-6a1e-4b7d-9747-08df5ff4ac75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261026140227099003|261102130727099003|261026121527099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	AESUTiIJWXTEJM5nS5e27ahB71sa73Sq5OmPvFCoZ+rE+hkcegpz/GvcOlhJ6tudZVQOfAbzsTPwlRsSXUKwXLAtdLELQBmxDH5UD47suqQkcwrRSiwUcMlCm7NS6lWeTllyw7IPPtGMSrOmvBY07NSFfQ4OPfbPncg1BZy6gXPVZAATW1ey5YvStPbV5HqXj/VEGj0PAiFDneWyC/YZQ4rDtTFrssPeRAHmko4maIfbWytxsrF5sW6qaMXOvOlFmWAjDiCOehJfDQ5TcKZGxW89ffJ09nQgvfmC2y2mwcvHx2Uu+rl8eey7F+lYoelXe4khbiPPQHG2+JzAFRTCoiqbxlM/5nFu0uDSc5L8agDhxIt7S9bTlJ/OklKbu8oKDOIHAoK4LSppFw6TanRhclaNTp9Wz8NVzOB/p98WXPpQlzx7g218y80C/BG4MPCdMAThdQKBAx3MJf3oCQ67RTJxKOhJNH1v89us6fos/iPjiWeDSyWeJ/Nn3o14DApQpZGHyzRO/7CRiMLDI/gKa10nH9bFonkEsIhWfCMBvJf4RUgk4cqsKEygrp3jWTlgmRFCq6DqMyy30HIsGz9nRFZ9gF7iyWJJTHi+DeXhR2J3ESrGC3xJuZkq+jr7csj/cMhW5PrIoUilOfKUsJkonV1MR8iBfT1gKg5ANgT8hLt8a3PvWVkMwc8JBvrBNE8Jqg+mfVg9sFMTtZSgyeRjHw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102130727099003)(261026121527099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HB2aj5yjWgY6k+iU/BXqNZGNqvi23t+XlH4WUT5dwMGHRroeuPTgqZQvtzsg0eihHr+Cmkvlo69I1jJbJq/Y+wQbnletbKDoGGw9PidH/LyrMVhDO/M4ZAwrcFZSMyIBLFVvVM/zRs7wJ9FMnfBSas+nX195yJWzzhgc/lvRdMKmDb5TeRPf30/0rWvAqvbgtAkYcI+lTbqxdLf1/7XjLBztBrhsbivrgqnr7OCOGIlwoZiewwb/T6+TQrUueQ+EC87XvpEskaijh1j9Q+uDgUonvbJjtYVddqItPk9q1riuSR+roYM+Pfa5TpoTPTziwnsYwidmw8RCfxYUrn9LNKDPytbdmHt7D8DFLimESzzMNmRvm2Udjde7dsFoh+/2ACOzPhWHLxXuHERxTXaB9ItfWdKbP+DyTxrNi2ZvJCTJSIyQKHe4XPH1O7yxpUgm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:27:37.9210
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bccf6eb0-6a1e-4b7d-9747-08df5ff4ac75
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4366

Add .setup_channels() function pointer to struct xadc_ops to enable
different interfaces to have custom channel setup logic.

Export xadc_parse_dt() as it will be used by the I2C interface
support added later in this series. This avoids duplicating
the devicetree parsing logic across interface files.

Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
---
 drivers/iio/adc/xilinx-xadc-core.c     | 6 ++++--
 drivers/iio/adc/xilinx-xadc-platform.c | 3 +++
 drivers/iio/adc/xilinx-xadc.h          | 2 ++
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
index 885ed0133796..7c12a1d94839 100644
--- a/drivers/iio/adc/xilinx-xadc-core.c
+++ b/drivers/iio/adc/xilinx-xadc-core.c
@@ -634,7 +634,7 @@ static const struct iio_info xadc_info = {
 	.update_scan_mode = &xadc_update_scan_mode,
 };
 
-static int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
+int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 {
 	struct device *dev = indio_dev->dev.parent;
 	struct xadc *xadc = iio_priv(indio_dev);
@@ -740,6 +740,7 @@ static int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 
 	return 0;
 }
+EXPORT_SYMBOL_NS_GPL(xadc_parse_dt, "IIO_XADC");
 
 static const char *const xadc_type_names[] = {
 	[XADC_TYPE_S7] = "xadc",
@@ -765,9 +766,10 @@ EXPORT_SYMBOL_NS_GPL(xadc_device_setup, "IIO_XADC");
 int xadc_device_configure(struct iio_dev *indio_dev, int irq,
 			  unsigned int *conf0, unsigned int *bipolar_mask)
 {
+	struct xadc *xadc = iio_priv(indio_dev);
 	int ret;
 
-	ret = xadc_parse_dt(indio_dev, conf0, irq);
+	ret = xadc->ops->setup_channels(indio_dev, conf0, irq);
 	if (ret)
 		return ret;
 
diff --git a/drivers/iio/adc/xilinx-xadc-platform.c b/drivers/iio/adc/xilinx-xadc-platform.c
index e3b74193ee18..5ffab93da59e 100644
--- a/drivers/iio/adc/xilinx-xadc-platform.c
+++ b/drivers/iio/adc/xilinx-xadc-platform.c
@@ -435,6 +435,7 @@ static const struct xadc_ops xadc_zynq_ops = {
 	.get_dclk_rate = xadc_zynq_get_dclk_rate,
 	.interrupt_handler = xadc_zynq_interrupt_handler,
 	.update_alarm = xadc_zynq_update_alarm,
+	.setup_channels = xadc_parse_dt,
 	.type = XADC_TYPE_S7,
 	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
 	.temp_scale = 503975,
@@ -540,6 +541,7 @@ static const struct xadc_ops xadc_7s_axi_ops = {
 	.update_alarm = xadc_axi_update_alarm,
 	.interrupt_handler = xadc_axi_interrupt_handler,
 	.enable_eos_irq = xadc_axi_enable_eos_irq,
+	.setup_channels = xadc_parse_dt,
 	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
 	.type = XADC_TYPE_S7,
 	/* Temp in C = (val * 503.975) / 2**bits - 273.15 */
@@ -555,6 +557,7 @@ static const struct xadc_ops xadc_us_axi_ops = {
 	.update_alarm = xadc_axi_update_alarm,
 	.interrupt_handler = xadc_axi_interrupt_handler,
 	.enable_eos_irq = xadc_axi_enable_eos_irq,
+	.setup_channels = xadc_parse_dt,
 	.flags = XADC_FLAGS_BUFFERED | XADC_FLAGS_IRQ_OPTIONAL,
 	.type = XADC_TYPE_US,
 	/**
diff --git a/drivers/iio/adc/xilinx-xadc.h b/drivers/iio/adc/xilinx-xadc.h
index b8eac40ef151..4bb6a33972a3 100644
--- a/drivers/iio/adc/xilinx-xadc.h
+++ b/drivers/iio/adc/xilinx-xadc.h
@@ -82,6 +82,7 @@ struct xadc_ops {
 	unsigned long (*get_dclk_rate)(struct xadc *xadc);
 	irqreturn_t (*interrupt_handler)(int irq, void *devid);
 	void (*enable_eos_irq)(struct xadc *xadc, bool state);
+	int (*setup_channels)(struct iio_dev *indio_dev, unsigned int *conf, int irq);
 
 	unsigned int flags;
 	enum xadc_type type;
@@ -216,6 +217,7 @@ static inline int xadc_write_adc_reg(struct xadc *xadc, unsigned int reg, u16 va
 #define XADC_FLAGS_IRQ_OPTIONAL		BIT(1)
 
 struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type);
+int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq);
 int xadc_device_configure(struct iio_dev *indio_dev,
 			  int irq, unsigned int *conf0, unsigned int *bipolar_mask);
 int xadc_read_samplerate(struct xadc *xadc);

-- 
2.44.4
