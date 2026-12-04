Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386535;
	b=M2G3IqGYElzuvBMobEvNZz1tF08RRfrJh9IVxH1nyOOrfR9VRMsOdrZloE3+YUHENemE
	 BIuAXcc8aAL9ZyH8YHJrCYhDymHy1j5CHjaQoQdlR3zGhZdV2BMtYicMqyyZ++VUygpbE
	 uwgljdUiGkp+D2UHQgHFaa5vA+svusTEF4RgZvgQeMLNthNx88cfvn/BL/mlA4ytOhtTd
	 MWeXIOE0RryRzyoq6njzk4F3q4amRIzoKsX2jGlV5OCe5AjXCUz6KvhABKvahSHiiDAr2
	 HVCxIsxS0rmdsqVUaiv0WIrYLK9SM2tcgQaDJOS75Q8E/3pTqbAMZaTISL/OMBUQBBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386535;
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
	bh=viahn7L6AaGOpf/DApn21Bi862raAhiRm0txmRKn9j8=;
	b=NmaK5qG4gBEm+LIAe1sn3s+KJ6pm7CGvtRHLWn7ObGt/MosLI0p3lv0IwS9sjO/59iK/
	 XpZqCW7x414Y9AAogsD/a9jSrqyx33bqWxen6Q4YhGK6nFH3LCqQtEJIZix93ekq4qjhF
	 BMG2y6wh7eP6lQwHcSiH5J3yc3apo5iknzFBuuDKY7H5hVpxxYMf/BoU5pjamb+Wp4oEs
	 UsPv3ylTAXj4WhVbG+VeaGCwALRB44GSToqKTgdnLZ+FxfzdHHnXMIcSUbu2qtr9xNWk3
	 R9XYbRmEOx14UACDHzZC1i3bxClpa0vhQVKF8XPd3O9md2Vp7U1wvyMFyD+1k/dFbVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JVIRJtfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013049.outbound.protection.outlook.com [52.101.72.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F0D606A336;
	Fri,  4 Dec 2026 12:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F0D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JVIRJtfd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ncXN1sRec00AQiYXfdqdPo7dIbtc0re0kIKp6djMbstDfeTxTQZiOnZvK0vEXbfXMIL/9cFhEh3d1hl5GkuQ/jOiC44oz/K6c9kPHH2Ri75TlyJ8VtTXYHlOQ5KHyhnW0620+zxtFbqCX4b83n0wkOvlAMs6dhamK6C2sxG7cLgB2PSavXkrYwHw1cpSsinpcGBT0yOwBFlueSu8BQVgzSJ8XVwcF6DFepbUhtbRzUccyPjRtHMwpulKGR0myQcz9gelPiX4D6Kf5v6rRaQ0M0aZMbcOUNGAVHR7RWfvN2mKrr7Z23PagP2Kq8n/QyDKXATwTtUrGcVH0ZomBBWsdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=viahn7L6AaGOpf/DApn21Bi862raAhiRm0txmRKn9j8=;
 b=PgqL+KnkuZAelbketA8P1FPFAx0QH9K0PYrniyW0WcyZ1lEOs7PsG2MbHuFD+He3M9tjvpW6UTrLf7C+xDJsEQAzsbUu0AsiE6i+RiPhKQ6uFAgaJHGA7rIiEEZpycN1kAvSWHsfrbASgYuuKb2rOGVy+lolQoBdrPzmTYLSmn/R0lUXWEcsbvzHK14cMeB/l4W/5Cq1RNHYk+s/rUu+Kq5juydzjcTNCj0/zbnuNwcbQVAcQ1LzoHnyhHi+S932lwjKO/4CYh1hVFBpuiWeORZJeYZ0hMrBst2l6zxk4V/CV6hheUMeNz42N4zPSSUL5ch5KjXAEN3vww2W9biuUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=viahn7L6AaGOpf/DApn21Bi862raAhiRm0txmRKn9j8=;
 b=JVIRJtfdAT8g+KSwdFxlWcPAC4WUwU0uJX5c5D3P0gJ6LoE6oCfDkyYyvXawqUM8VgUmES3Edg2C0cf6pGbvyC70BNqpvaBI+XHcchnrV1wVduAnXdZH4MS6M1dm1Q+gHfZ9lmjEKcPsngUT0Je99/o81KtxiV8fwDjfhhANyAo=
Received: from AM9P192CA0007.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::12)
 by PAWPR02MB9224.eurprd02.prod.outlook.com (2603:10a6:102:343::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 12:15:28 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:20b:21d:cafe::52) by AM9P192CA0007.outlook.office365.com
 (2603:10a6:20b:21d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:15:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:15:28 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 4 Dec
 2026 13:15:19 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH v2 3/3] iio: adc: ti-ads7924: Use reset controller for hardware reset
Date: Fri, 4 Dec 2026 13:14:58 +0100
Message-ID: <20261204121458.744588-4-rickard.andersson@axis.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|PAWPR02MB9224:EE_
X-MS-Office365-Filtering-Correlation-Id: ad611a96-fa04-4e18-05ce-08df520048d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Z2GlHbPD+nqVMjFORJeLdzKVt5E6QXX60lW9nB66aOdsFJTleGqTJyVjPCc/HtWt0SA7zCUgJkQar8bO34E6ou1qKtfe4Tt7rU92RAatm2WbpGCNMTHo73rtXiAexzLGIiipqHc5zjwxNa0yJON8bNrlsQip1CNaIJ1f8uFwSbCY3jbO9B/rhoTYsBK6QNqTMYo4TryJwekjENhyi8Yxghs4o06EGJ24qIHlPDVFzBZX2s9izWHYPOR4xdELmASnxuhQej2wFqygNYATZJn3prGaWJC9g9RKgpsBJ6gaIcYapuA/yElR7uTrisbxd9g+ZTV5MsuWan7Yv5WUE4cRcQjYQ0ULqDL8B5P0093zvbV9w5Xlk2JiR2l5CsqP48uhqtWyojHV7j1TF9rJBAMf1PwUxS9V2n+wrE1uoalYi041VZu5UB3XCnIcGhedlI8K8HcBRq20WY6iJ9YTTQFzzKwm+dv4gYmXoTdurcGWu803exujmDzrO36nhml3O10BUUlaNqzE3OSF4NTM/k94k9wrrkxJJuUb47l2sncpkvajdUJcakre16VuhIk4OepNX9USYUn7k2q5H85KXaa+fbm2cGs3MhtdsuzNvsa4JCh3CZ6khUBFs4hzmCMaeLAniXiWquDkN6ax2VlA5Q5bn+GgPM8t/MgcnHbVQwRW3FdrjbQ8sHPNoebgMnMtp2SvCclx0HcG2ElD0l6BAag7/A==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qtth+ji+kgx9hAK5Ijznyk2OX7KqGisuwnj/lnnPhnpLEAKTZa+bPPqRYwYqAeTdODTFOEvebFOMHbL1mcDOHylNMV6/KQnM3JUWthCv3L3C7K1LORdDAdmjYxDm3Bz4IyV9h6etCr8W3U9AeKQOViKB3uQPu2ORkm6y62pRMDqfDsAZBh55Ia27Cq0wcrxqTDujcDkCAFgM8bVtJySv9sEut7jtRq7Ctm1853jNbZKeIS3PWmfAIYD4ai+/tFtDHwPwUKVR9JZvEbnHFEgurL7dMw70QJC5ycrRlck0s9FzYpfllXMLyJDSiDdRoOCTp+ggM8aZ6nnWiDVcDWO0/o2j1c5yzAL8VdxPV4kr9i4inKOyyn7mze7gBIBRzQ9NHCD+wIhP9tm+uZfiuhJxSBaIh+5GB8UH4OIZXaYRXhcsLFmPH8gH1mbgGh422fkO
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:15:28.5047
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad611a96-fa04-4e18-05ce-08df520048d4
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR02MB9224

From: Rickard x Andersson <rickard.andersson@axis.com>

The reset GPIO may be provided by a controller that can sleep, such
as an I2C GPIO expander. ads7924_reset() toggles it with
gpiod_set_value(), which triggers WARN_ON(can_sleep) in gpiolib on
such systems.

Use the reset controller API instead because it can sleep.

Note that the hardware reset now requires CONFIG_RESET_GPIO. Without
it, the reset GPIO will be unused.

Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index c19441586b02..e8a215df96ce 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -14,7 +14,6 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
-#include <linux/gpio/consumer.h>
 #include <linux/init.h>
 #include <linux/irq.h>
 #include <linux/i2c.h>
@@ -22,6 +21,7 @@
 #include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/types.h>
@@ -135,8 +135,8 @@ struct ads7924_data {
 	struct regmap *regmap;
 	struct regulator *vref_reg;
 
-	/* GPIO descriptor for device hard-reset pin. */
-	struct gpio_desc *reset_gpio;
+	/* Reset control for device hard-reset pin. */
+	struct reset_control *reset;
 
 	/*
 	 * Protects ADC ops, e.g: concurrent sysfs/buffered
@@ -321,12 +321,17 @@ static int ads7924_set_conv_mode(struct ads7924_data *data, int mode)
 static int ads7924_reset(struct iio_dev *indio_dev)
 {
 	struct ads7924_data *data = iio_priv(indio_dev);
+	int ret;
 
-	if (data->reset_gpio) {
-		gpiod_set_value(data->reset_gpio, 1); /* Assert. */
+	if (data->reset) {
+		ret = reset_control_assert(data->reset);
+		if (ret)
+			return ret;
 		/* Educated guess: assert time not specified in datasheet... */
 		msleep(100);
-		gpiod_set_value(data->reset_gpio, 0); /* Deassert. */
+		ret = reset_control_deassert(data->reset);
+		if (ret)
+			return ret;
 		/*
 		 * Startup time after reset is not specified in the datasheet.
 		 * Need to wait before the first register access on some systems.
@@ -367,11 +372,10 @@ static int ads7924_probe(struct i2c_client *client)
 
 	data->dev = dev;
 
-	/* Initialize the reset GPIO as output with an initial value of 0. */
-	data->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
-	if (IS_ERR(data->reset_gpio))
-		return dev_err_probe(dev, PTR_ERR(data->reset_gpio),
-				     "failed to get request reset GPIO\n");
+	data->reset = devm_reset_control_get_optional_exclusive(dev, NULL);
+	if (IS_ERR(data->reset))
+		return dev_err_probe(dev, PTR_ERR(data->reset),
+				     "failed to get reset control\n");
 
 	mutex_init(&data->lock);
 
-- 
2.43.0

