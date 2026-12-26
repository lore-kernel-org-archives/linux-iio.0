Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798318494;
	b=0+l2UsgaI8J9peSi0kLhdb+dL7CgNRmkPDovc/KU1mrVTqJv3nTQnjofzaxcjpnhlY56
	 N1uuYpArXQl7nI6qtTTP8qJvVlW7Oaiik9R2LpwQ6tD6e7nH1RmtSC8aYqTtaF7mrvKdV
	 sfu4j8MYT4KYUFDQrhF/IwkiqRlHojbycuoFBZXaPXLcKgNH+QJrXfLvkhpSr5Y0COOO8
	 VyknUtHBfFJNIRA0cfNlZZw8eC54b4BQ4pLLWFGchEagNL6Jg5VKELQpM0FIe3XTcXlDu
	 uqBxh50DuVSyZxsXDEfsHfa/oHsAam6KnApQ+BdKl9vr31cEXW/xAKQcFp/zy9uuShQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318494;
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
	bh=BTAEWQ2kMHSHPF8rdVDMxLxQLy7DtZvS+jhcsnc940w=;
	b=h/GAkJ0BcOVJsSKtbl0vOAY7hhpuK4UV1j4F3F22FddnECoOwe5EsYkv4s5A36lu4Xe6
	 IXGNeyshW3Z3xoURrZBVxD4lU1P4lHi6kc6I9Pdq2C2LOoV2jG/asb3k70WO7l7QUtdlg
	 PYLUEZQRdf7c+XITk6Wceh7y2GZOe7nRUAm6Mpdij064cCxw3FgHhro9YLi8KqnnABItT
	 Bu8KprItD4r1ycck8YGr1/le3n9OJOtZjLaQGW8PtDT/E1cRxUl1mzGKKeBvB1paFGLW1
	 qzhC1ipByKHeJlWGK10y/LOkTRomOOibCwz7upl0D/DvYRSrbYSUNu7G7tD0NlKkStQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=BkHToWAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.42
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010042.outbound.protection.outlook.com [52.101.84.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F426606A320
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 20:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F426606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=BkHToWAJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PyBG/XwIdUCzxWMnZU5zSITpS5EiBJJcPsvT7njV7m6bQZ8oI7sIExVvJMsjLYEfIn+bo2Y3CSBoV60NuvkpNT9BY/xj/BBGSjKBYQym6JE2DTCKoBupjXgD7D1mZxcVK7cJ1QsmBhBQYvYEH9lvd7+ZNx+pbhQKNPINeTlQQqmKQnzmQSo8EXxS9tJwtdNxkvAP2zHXkbfXFI4qA/+YczSJljkIfGybp32y5xYw1m9M29XuLNyXHKDKRTbPtYKmXJ9K4qtmewuFpSMXC/ZrCOzKCTHFGR+olgSd/IivWyLPxAYMxwhViNHYQdzmFq0kdIBMa66mcTDzSiWTR45lKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BTAEWQ2kMHSHPF8rdVDMxLxQLy7DtZvS+jhcsnc940w=;
 b=rdZKQFDAHF28aJWA0fHkoDlAFaUGbsglNZO/ZQFRTqFDf0EqkVPXMJRemFihDWQEFwKc89H/cD/Sa4oRCtG0aJjFIxMrtLepZtfet0m9UbRvtiE/1cPiynfG4mR/un24ZIT5C4O3oamYj/axRI8acIv2jVdipipACvQocBElkGS9CozXrYIc1owXe7o+SYzuKB0q7DsJ1DPzYJtbb/tYElpz2ElZzN0jMCfHk/kXcffhlPUauU7VfYTQghkoCEdgOOm9VCKNOhjwKPdAeWzLeYL6Q7VN3hfHFSp6zvUoTXunB19jUSlBUYDf52vR0AJ/sTk66WShyxC5noV7yDRJFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BTAEWQ2kMHSHPF8rdVDMxLxQLy7DtZvS+jhcsnc940w=;
 b=BkHToWAJn4+11ezGrXq4dpboxopGgS581IqKwFYEyco9zD48kHMtz5mUD16XYqcRj8ojlNBLIWo/4P1HKoiS0FyQNa4Lkb+wEmT4nr3XXEf4qqpUFPgVfWJeniMK+QVVFWU1WSv/RE4RcJoOjg3cXdRKChORf3AObJoNh4mz5YgiqQjB0t+77hCK/jPMSCUT742M0bMDw6taDvDjlcwh/wmuSbO2wmenp6R+mnW/dF4XHdJJ45lshCuwPJca/JHra53bq2jHHzt1LUYNbOORQSXNhJJQABfjYaViJL5F2O60T0mYv7t9wMKtw/qvmVs/Vm28IYCoqQFj1OTkEx6YOw==
Received: from MA2P292CA0020.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::10) by
 MRWPR10MB9809.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:501:88::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.13; Sat, 26 Dec 2026 20:54:48 +0000
Received: from MAD0EPF000008C5.eurprd05.prod.outlook.com
 (2603:10a6:250:0:cafe::3d) by MA2P292CA0020.outlook.office365.com
 (2603:10a6:250::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sat,
 26 Dec 2026 20:54:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 MAD0EPF000008C5.mail.protection.outlook.com (10.167.241.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 20:54:47 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 26 Dec
 2026 21:54:45 +0100
Received: from SI-C-011FT.fritz.box (10.141.100.134) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 26 Dec
 2026 21:54:45 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: <crofts@kernel.org>
CC: <Pavel.Ponomariov@de.bosch.com>, <andy@kernel.org>,
	<dlechner@baylibre.com>, <jic23@kernel.org>, <linux-iio@vger.kernel.org>,
	<nuno.sa@analog.com>
Subject: [PATCH v6] iio: light: apds9960: Use modern guard wrappers for locking
Date: Sat, 26 Dec 2026 21:54:12 +0100
Message-ID: <20261226205412.4024633-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C5:EE_|MRWPR10MB9809:EE_
X-MS-Office365-Filtering-Correlation-Id: 6101d556-b303-494b-bcde-08df63927a4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|261223233116899003|82310400026|23010399003|376014|18002099003|261026140227099003|10067099003|261009221227099003|261021121427099003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	z/CXvj6qi17X5f19Ua9QWVbtDtW2pNKv3eXfp/Et4TPwzQEj7v9QdfEd5KCaOtOT47xepluPLIdejzNT/y/KKtq1R8j17mhxCc6X5/MB9Qfd4p1sz88qQIz2HxH+hVKtPIoAhPh01ympVM8k1sj45cUKo239an0DJwjlGe9iX6mmXCWkjJVJzdEAlgOSsDuI4T9VxSW2ZaFJgBL4td31YrOb/RaHQJM9Uoji8Jac352qYzvHmtf2VWsIBLTeY35h/elNNA/clcRrtSItaZUxeRv6gYO9W+6pkA4diJ0dNWrUdMVd2vIqNyIlvaqQfPNcStr6zyjVTEDRGnxOyKNJp455GtguVf0sW9sqV3BZ8pUBKeYLdwKBkviXStNNBxZgFD7ts7UVnKWS5RAEa/IpFoaKTONJTpdf6aTSHHUXKuKykTacn2+/N9MDs2/LW/1U8k6m5lR4xAPmGx3lmBDlJfxD06WnMkYcF5aT2oanA/3P/APAwypRsRtxqqwv5FET4aNzcucy3rm7Rr2f9bDt2rwpoO24wQ4kS6wfqkSxnvpax2O0PkgPCd/3FpQEb1D1bBgOPUEJdKWqT9StGC3r/ndVXwi8IH388IQhpz4tAXIuHXVU69oDZqboKSRyEoG7MDCuHHg/Vjnwy700Wk0IH5pT1mg0dv8xJCBH80P1Kia3U84q9iZxZ3XXpsSsxhJFEGazNughbliYdN+kOKNe9Q==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(261223233116899003)(82310400026)(23010399003)(376014)(18002099003)(261026140227099003)(10067099003)(261009221227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eQ0b7YNfW7d9m1CwIem1I4f+brt0QyNoUgztCMFg28OwR4868VRvvdKZA+QxZKKTyYuGxek1eR0Vj9ioDodKd3mf3JtOEz0a/KPlFSDa/2nqIYfBglnFGkt6qx0rxzTC/l2dN+MZMX3tpsRHmzrcIY342aN3WmA9dn5L/owb9WlWjhFKSy7eBJ3NpG/CCCVs2NQV0J9JTfA9GvZ87hvi5FjgZp/CAAZj0gHz+gqrfxK3L08Ndzs5RO02CUnxgtAlfO/BhL91U1s9M866c7ub1/mn8rL/bFmImSOQMYR00leZQ6ZygPYuMDASCZCiDOGzRxXUp3yohfnt+2YzvTBFwbdysyyM73ZWxM2zM2SFoz5Izah/F3R7EdENCTfVI80qv4vTub0YW6rRquG4SfGz+Y/f+dLWJ/r9eJP9kHhXGa2fPFnZ1FimCycL1AIBfLub
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 20:54:47.6929
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6101d556-b303-494b-bcde-08df63927a4b
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C5.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR10MB9809

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
macro. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
Tested on BBB with an APDS9960 sensor attached.

The driver compiled, probed, and executed cleanly without any locking
regressions.

Changes in v6:
  - Move locking out of loop scope in apds9960_set_it_time,
    apds9960_set_pxs_gain and apds9960_set_als_gain.          (Andy)

Changes in v5:
  - In apds9960_read_raw return early from IIO_CHAN_INFO_INT_TIME,
    IIO_CHAN_INFO_SCALE and IIO_CHAN_INFO_CALIBBIAS           (Jonathan)
  - Move compile and test information to the changelog.       (Joshua)
  - put 'break' instead of 'goto' in read_gesture_fifo        (Joshua)

Changes in v4:
 - Replace scoped_guard() with guard() in appropriate scopes. (Andy)

Changes in v3:
  - Replace break-based control flow with early returns in
    apds9960_set_it_time(), apds9960_set_pxs_gain(),          (Andy)
    and apds9960_set_als_gain().
  - Simplify apds9960_set_power_state() by removing redundant ret = 0
    initialization.                                           (Andy)

 drivers/iio/light/apds9960.c | 167 +++++++++++++++++++----------------
 1 file changed, 91 insertions(+), 76 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..5cd7c293902a 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -405,87 +406,104 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
 
 static int apds9960_set_it_time(struct apds9960_data *data, int val2)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
-		if (apds9960_int_time[idx][0] == val2) {
-			mutex_lock(&data->lock);
-			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
-						 apds9960_int_time[idx][1]);
-			if (!ret)
-				data->als_adc_int_us = val2;
-			mutex_unlock(&data->lock);
+		if (apds9960_int_time[idx][0] == val2)
 			break;
-		}
 	}
 
-	return ret;
+	if (idx == ARRAY_SIZE(apds9960_int_time))
+		return -EINVAL;
+
+	guard(mutex)(&data->lock);
+
+	ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
+			   apds9960_int_time[idx][1]);
+
+	if (ret)
+		return ret;
+
+	data->als_adc_int_us = val2;
+
+	return 0;
 }
 
 static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
-		if (apds9960_pxs_gain_map[idx] == val) {
-			/* pxs + gesture gains are mirrored */
-			mutex_lock(&data->lock);
-			ret = regmap_update_bits(data->regmap,
-				APDS9960_REG_CONTROL,
-				APDS9960_REG_CONTROL_PGAIN_MASK,
-				idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
-			if (ret) {
-				mutex_unlock(&data->lock);
-				break;
-			}
-
-			ret = regmap_update_bits(data->regmap,
-				APDS9960_REG_GCONF_2,
-				APDS9960_REG_GCONF_2_GGAIN_MASK,
-				idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
-			if (!ret)
-				data->pxs_gain = idx;
-			mutex_unlock(&data->lock);
+		if (apds9960_pxs_gain_map[idx] == val)
 			break;
-		}
 	}
 
-	return ret;
+	if (idx == ARRAY_SIZE(apds9960_pxs_gain_map))
+		return -EINVAL;
+
+	guard(mutex)(&data->lock);
+
+	/* pxs + gesture gains are mirrored */
+	ret = regmap_update_bits(data->regmap,
+				 APDS9960_REG_CONTROL,
+				 APDS9960_REG_CONTROL_PGAIN_MASK,
+				 idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
+
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(data->regmap,
+				 APDS9960_REG_GCONF_2,
+				 APDS9960_REG_GCONF_2_GGAIN_MASK,
+				 idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
+
+	if (ret)
+		return ret;
+
+	data->pxs_gain = idx;
+
+	return 0;
 }
 
 static int apds9960_set_als_gain(struct apds9960_data *data, int val)
 {
-	int ret = -EINVAL;
+	int ret;
 	int idx;
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
-		if (apds9960_als_gain_map[idx] == val) {
-			mutex_lock(&data->lock);
-			ret = regmap_update_bits(data->regmap,
-					APDS9960_REG_CONTROL,
-					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
-			if (!ret)
-				data->als_gain = idx;
-			mutex_unlock(&data->lock);
+		if (apds9960_als_gain_map[idx] == val)
 			break;
-		}
 	}
 
-	return ret;
+	if (idx == ARRAY_SIZE(apds9960_als_gain_map))
+		return -EINVAL;
+
+	guard(mutex)(&data->lock);
+
+	ret = regmap_update_bits(data->regmap,
+				 APDS9960_REG_CONTROL,
+				 APDS9960_REG_CONTROL_AGAIN_MASK, idx);
+
+	if (ret)
+		return ret;
+
+	data->als_gain = idx;
+
+	return 0;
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
@@ -494,13 +512,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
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
@@ -542,42 +557,43 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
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
@@ -813,7 +829,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -821,15 +838,13 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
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

