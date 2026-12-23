Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798033045;
	b=vdhrQvQXLEoPzo3+Px4EF1Y3o+hJmrbHNt4DGhzcpQVAkFC0HuQFpiJ1WtMO2Pg+eS62
	 gKc2HcMVZrFLXC0KHeyjWv50IWOcmpWuGWwh6MwoRfCbe/bYKxVLg2GDDddq6VKHgtnx7
	 zKPoH4ZWY9VWNSBYIZ6ORWu/HLD03m30QwawXS+UZATlg1ymgqM2KcXcdrT9Q4m7IeBrG
	 6ljMUqcN04OxiolkK1n9jF7fLugmrUrOx2D/+lo7fAKiyFQbpH5bAoHSmqPxpOml0yvD7
	 lkVbC6J356S0zfn5uMfRMfdcrAZmD9VvoCH7HwtCC5pUBwJjb2tS3+3vSbWYOhlqiPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033045;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=SZ+Bs1DhLlSwN13AyiSkrF0bUi4ezSkMetJTw4n472c=;
	b=XD/RI0OUtZv/04nvrGAgTukPWCSPSsImtPvPWGDhiYgDnY3BpazASQyZw9Pr46omQk9O
	 AH2I/gmU76cUTj9JmXp5LG7FBq3XRaepgbOxgbHeNad1mnVPC/xE/y/I3/ik17lAI/ir8
	 0/0WMO+N4Xg7mcj79X1tRCd0KRGKqDU0+fwFX+GDZeAA44b2fUyJFix2Oyr0JltBx/Vu/
	 eRrARQsvekj4z2qtV43F+xxR7feZfpkxxbC1t4xIdHV8p4zVWqNxCT04YzscYQ3HeCSQA
	 aLqIdQwzwch5plHjUofyOHsfADyyEaUAdLmbivNN15s8dFHHS/IBLI5o2umXH49vrKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=cXpxRkRk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.60
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011060.outbound.protection.outlook.com [52.101.65.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28799606A338
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 13:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28799606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=cXpxRkRk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=auoNyornkwA7IIjecKIqIxRZ/IzvXN5zUJaDjfzmThddJNcKqJNuRBaue7okQCWLQttIVzasNfKAc9EOLBSPfQj2XxaGq8x1H8IK0EFCsJlTkFzP+8vxQT99psTjpZmagyboDYUDd3CvVFt+AnbRaROI8T0gISNK8nFOvlxH5v61N327OFBmr+9P8UZ+qX7sAb3PQemn+qizRCngWpGUWHZ9U9FONG4kbREYDAUeG85WckrJboGtGp1Af70ZoOaoA4uZ7gPZcUWRoMcRNot7uR53GT1DNckHHLeWSRPZC2ugad8f8lkaca5V568Q16x7BgKMzQGvZpoBJei9Av/3Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SZ+Bs1DhLlSwN13AyiSkrF0bUi4ezSkMetJTw4n472c=;
 b=v2tQbz/8+PQgPLDu+2Snjt0DYieAUPVwgnso3kVTh9RuNfCCJ3AHoLjdfo8GcZert0MlLexnwlXIyQUxTpRuU4HBMx9RDrL9UOu2eRYPm1gLfDShKfMU8KJ3kdxXdseXQ2MlOLnITdYuPQbrghP1rlmxZe7OmI28RXqh8MqFLZmkujvL7dB7ZWUaKai3PwWXzKqRFH0K9CyVweXMxFUUTMfQ9jfC41zhFv1mGLlqKyy4IFgL1xxvFTQXs3iIL4nqc24tmFh/woB3mQVP80U1zopKGt8527+mF/n5eWPA9PoOOXqAvb45+yIB2cC/UwwJnV+LOs1pdelCpOVL2Q8R2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SZ+Bs1DhLlSwN13AyiSkrF0bUi4ezSkMetJTw4n472c=;
 b=cXpxRkRkX9GV+pr4uCRImoJeIn9H6rQvj8jbKOWZ0x2YzLNcFdV70F22g9EQBYKfE89asOWzZ/XIMuasAvZdm0o/g44+KI7ybOh4CtBUvDA9oXD5Td/K4boMdbHDVe5+kDM5RJQOSeZHkvE8Zb/E7jPA6m5XXLU+1L2NkUCB6w4N0ZDNlI9Eb1Dtm+4feD9AnRARXrakdzFGCGimtbOkGKsa+3g0IigInxbDV8AdBrgmUZFrEoJsqIybuWGIAawYfOS92nHML6+Jb39Uiw8RmAlyy1ECkfTR28e/mkuqcXnZLyrlFboc76bD4C4T/l2CoouFzEUk/3p5UouG4cVwog==
Received: from DBBPR09CA0036.eurprd09.prod.outlook.com (2603:10a6:10:d4::31)
 by AM7PR10MB3953.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17a::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 13:37:19 +0000
Received: from DU2PEPF00028D05.eurprd03.prod.outlook.com
 (2603:10a6:10:d4:cafe::35) by DBBPR09CA0036.outlook.office365.com
 (2603:10a6:10:d4::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 13:37:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 DU2PEPF00028D05.mail.protection.outlook.com (10.167.242.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 13:37:19 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 14:36:57 +0100
Received: from SI-C-011FT.fritz.box (10.142.169.160) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 14:36:57 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: <crofts@kernel.org>
CC: <Pavel.Ponomariov@de.bosch.com>, <andy@kernel.org>,
	<dlechner@baylibre.com>, <jic23@kernel.org>, <linux-iio@vger.kernel.org>,
	<nuno.sa@analog.com>
Subject: [PATCH v5] iio: light: apds9960: Use modern guard wrappers for locking
Date: Wed, 23 Dec 2026 14:35:56 +0100
Message-ID: <20261223133556.1891472-1-Pavel.Ponomariov@de.bosch.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D05:EE_|AM7PR10MB3953:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a2bbaef-75e2-4bfd-4382-08df60f9ddf4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006|56012099006|5023799004|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	SLs95K1/BZtULBB5HPQzt/m+YfUoStXu96q0ny3mmY51yufFwqWkqumVaLVQljLKo2HbwkZWf9bPuN8X77rJWv9596FhiU4X4crcn2pnQrHMmNLpDaKUe6lDMEaZD/Sq1+imqMEmF5OeJv3zLwM7WBd8+04wmKHq4ZUCudx4gCHceCyyBaOcT80lLsKBIUaniSnn/8YheAUyrOH6jzE8zIsRhrnSmtPPU71n38mrrqyolXXNarJNlzvJY5YWhJ4k1RMfMQ/zCRi7runqC5GcBjUMiA6Y1sY4PTqjmQJdI7c7b4z48iHgIwLdQdlCQzpocB7skk2yxKOJ+kVGnjeqJY6Fkm82xSXUaeIVPNvlX7fKt8a6JG1fv/a2Xgyk1Edq7w9U0Ugyq+tkiW7xEE7YBbgh0hwXg0+CUNZ1+Rl9u7cQmR9z1s3baQDFU6tZFJZvw4cmIRO3+P2WgfBpcj0Mc2uphgnISd5JaiiBPnTQir7uvPehU2yHYg6QBelBN7D4hoLQVWwYVUFugeTfJsT8uSUD0PkAjkSkZOC3h/jYHRj9zJKmWJ0NoQYpSTULExXlqJqTkdA7m/Kb3EfskYQo2ShyByWgDUEeIEsn5My5OsmSN8Ot/6Z69qfTTKrloj83glJGwyAB6zp1L/xMkdxrVI/ke/qukFaPfYUqTisIJax84Ka0W46K2zaofFvISN1vxhU5KrkPenF1AtqOexlFFA==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006)(5023799004)(261009221227099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g5RurMhbOxTSMl+yDZfjuSLm1yG8IHN72PgqAdfvyeZO5Oni98qpD9ypDoS8qq4AkhP1Sp60NXKrHhFBDWEH8DQTnxuNp8ImZ3jGFjuel/BVXl5q7xIv62LOttmV3DaszAErsevJU7aTV6faijJ7FEZAgW7vhTDxB31G3ed6QANxJscxg6QviMxBg2W621Z/M35zM4MfpzZAC3B0ZiHVpq4+C1LU6xgekVH4qCPIPRaslvKIIJYgRxvNyCF3ltIEnVA3o65kwz6HLeoM3+l1G7EI+6A3ftSqwCNBnrT3uoRAo6RcUO73qeZ6C3tLedRsem8xEKOoXQwZ4FmDGurAcxrjBbL/rlElXllfPF3kierkjJOWPhclBQvqUI4xiOsu1J/aCrxCQHcjUdx1z2KsraySc4xVZIyMh8JNXg558liqyPM9G9WH2TFL9QxonlA0
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 13:37:19.5190
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a2bbaef-75e2-4bfd-4382-08df60f9ddf4
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D05.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3953

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
macro. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
Tested on BBB with an APDS9960 sensor attached.

The driver loaded, probed, and executed cleanly without any locking
regressions.

Changes in v5:
 - In apds9960_read_raw return early from IIO_CHAN_INFO_INT_TIME,
 IIO_CHAN_INFO_INT_TIME and IIO_CHAN_INFO_CALIBBIAS       (Jonathan)
 - Move compile and test information to the changelog.      (Joshua)
 - put 'break' instead of 'goto' in  read_gesture_fifo      (Joshua)

Changes in v4:
 - Replace scoped_guard() with guard() in appropriate scopes. (Andy)

Changes in v3:
  - Replace break-based control flow with early returns in
    apds9960_set_it_time(), apds9960_set_pxs_gain(),          (Andy)
    and apds9960_set_als_gain().
  - Simplify apds9960_set_power_state() by removing redundant ret = 0
    initialization.                                           (Andy)


 drivers/iio/light/apds9960.c | 123 ++++++++++++++++++-----------------
 1 file changed, 64 insertions(+), 59 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..1bebc3142971 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -405,87 +406,94 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
 
 static int apds9960_set_it_time(struct apds9960_data *data, int val2)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
 		if (apds9960_int_time[idx][0] == val2) {
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
+
 			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
-						 apds9960_int_time[idx][1]);
-			if (!ret)
-				data->als_adc_int_us = val2;
-			mutex_unlock(&data->lock);
-			break;
+					   apds9960_int_time[idx][1]);
+			if (ret)
+				return ret;
+
+			data->als_adc_int_us = val2;
+
+			return 0;
 		}
 	}
 
-	return ret;
+	return -EINVAL;
 }
 
 static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
 		if (apds9960_pxs_gain_map[idx] == val) {
+			guard(mutex)(&data->lock);
+
 			/* pxs + gesture gains are mirrored */
-			mutex_lock(&data->lock);
 			ret = regmap_update_bits(data->regmap,
 				APDS9960_REG_CONTROL,
 				APDS9960_REG_CONTROL_PGAIN_MASK,
 				idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
-			if (ret) {
-				mutex_unlock(&data->lock);
-				break;
-			}
+			if (ret)
+				return ret;
 
 			ret = regmap_update_bits(data->regmap,
 				APDS9960_REG_GCONF_2,
 				APDS9960_REG_GCONF_2_GGAIN_MASK,
 				idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
-			if (!ret)
-				data->pxs_gain = idx;
-			mutex_unlock(&data->lock);
-			break;
+			if (ret)
+				return ret;
+
+			data->pxs_gain = idx;
+
+			return 0;
 		}
 	}
 
-	return ret;
+	return -EINVAL;
 }
 
 static int apds9960_set_als_gain(struct apds9960_data *data, int val)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
 		if (apds9960_als_gain_map[idx] == val) {
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
+
 			ret = regmap_update_bits(data->regmap,
 					APDS9960_REG_CONTROL,
 					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
-			if (!ret)
-				data->als_gain = idx;
-			mutex_unlock(&data->lock);
-			break;
+			if (ret)
+				return ret;
+
+			data->als_gain = idx;
+
+			return 0;
 		}
 	}
 
-	return ret;
+	return -EINVAL;
 }
 
 #ifdef CONFIG_PM
 static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 {
 	struct device *dev = &data->client->dev;
-	int ret = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	if (on) {
-		int suspended;
+		bool suspended;
+		int ret;
 
 		suspended = pm_runtime_suspended(dev);
 		ret = pm_runtime_get_sync(dev);
@@ -494,13 +502,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 		if (suspended)
 			usleep_range(data->als_adc_int_us,
 				     APDS9960_MAX_INT_TIME_IN_US);
-	} else {
-		ret = pm_runtime_put_autosuspend(dev);
+		return ret;
 	}
 
-	mutex_unlock(&data->lock);
-
-	return ret;
+	return pm_runtime_put_autosuspend(dev);
 }
 #else
 static int apds9960_set_power_state(struct apds9960_data *data, bool on)
@@ -542,42 +547,43 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
 		}
 		apds9960_set_power_state(data, false);
 		break;
-	case IIO_CHAN_INFO_INT_TIME:
+	case IIO_CHAN_INFO_INT_TIME: {
+		guard(mutex)(&data->lock);
+
 		/* RGB + ALS sensors only have integration time */
-		mutex_lock(&data->lock);
 		switch (chan->type) {
 		case IIO_INTENSITY:
 			*val = 0;
 			*val2 = data->als_adc_int_us;
-			ret = IIO_VAL_INT_PLUS_MICRO;
-			break;
+
+			return IIO_VAL_INT_PLUS_MICRO;
 		default:
-			ret = -EINVAL;
+			return -EINVAL;
 		}
-		mutex_unlock(&data->lock);
-		break;
-	case IIO_CHAN_INFO_SCALE:
-		mutex_lock(&data->lock);
+	}
+	case IIO_CHAN_INFO_SCALE: {
+		guard(mutex)(&data->lock);
+
 		switch (chan->type) {
 		case IIO_PROXIMITY:
 			*val = apds9960_pxs_gain_map[data->pxs_gain];
-			ret = IIO_VAL_INT;
-			break;
+
+			return IIO_VAL_INT;
 		case IIO_INTENSITY:
 			*val = apds9960_als_gain_map[data->als_gain];
-			ret = IIO_VAL_INT;
-			break;
+
+			return IIO_VAL_INT;
 		default:
-			ret = -EINVAL;
+			return -EINVAL;
 		}
-		mutex_unlock(&data->lock);
-		break;
-	case IIO_CHAN_INFO_CALIBBIAS:
-		mutex_lock(&data->lock);
+	}
+	case IIO_CHAN_INFO_CALIBBIAS: {
+		guard(mutex)(&data->lock);
+
 		*val = data->calibbias[chan->channel];
-		ret = IIO_VAL_INT;
-		mutex_unlock(&data->lock);
-		break;
+
+		return IIO_VAL_INT;
+	}
 	}
 
 	return ret;
@@ -813,7 +819,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -821,15 +828,13 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 				      &data->buffer, 4);
 
 		if (ret)
-			goto err_read;
+			break;
 
 		iio_push_to_buffers(data->indio_dev, data->buffer);
 		cnt--;
 	}
 
-err_read:
 	data->gesture_mode_running = 0;
-	mutex_unlock(&data->lock);
 }
 
 static irqreturn_t apds9960_interrupt_handler(int irq, void *private)
-- 
2.43.0

