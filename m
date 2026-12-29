Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558352;
	b=j7jRA1R+3HtKoTO31mTWJovZqSY1VJ+Cn5G+QoZqdUNA7ngYYgzdeXVHduShZCAyZ/EL
	 4BlY5dLlmcXt0wJBQ/RmX2RQiBcE6sIIMiQp5udcU0OfRb98hcqwsXO1CORiwHpuxeQNr
	 fSOUctj6aIHOkRPkuX/tGiBuPfqhnzLp9VxWlxdpAzowoO3owrXx+Kq69vcg+PIPR95g1
	 T9BIKCW8f34ELIez7OCAieBS9c9qYnav8RUdLW9VymZ/llxhtTzYvnzBmn++f/r9tuYAr
	 9LrDxdbJ7hQMn5lGh6GSpP/3bLYrSlg8rJ7zjNqXbaeQ7MKEvcWLJ51ctojBG8pi4vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558352;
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
	bh=fU8OuRv2OyRENO3bkIkiIj86ab6ySv7NL9KJBKVyK8I=;
	b=NMvmGIvIA5LPehPK8UCR4P0WN36Y9k6+dF3hFRng0ATAYNopf249iUtoP6Zs8MV6A5bt
	 QJZzm7udXCZ7j6fx+SXBGMJhhbuJEHx86Fv99lxbqmOSMYaNcWTi1Kde4KmyUYtFgpMqi
	 7Stkt7+9VUoQdTJ+JrgzkduUIvqYskVRz3bCGTrRm3jPnspvssjMy/c2joAozZSDe93ne
	 FJTfHfeL25iL8gWS/S/q/k78RrVNQxTLfsbYkbvqVpZHqZflRKURUgS+dm/W35E7IYNf1
	 ttE5MKhfY+8/+TVMvjORQScd0nUycv9bPzsGiFO8QVEiTV27WGoDHv1pzUT4kfcG2ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=UzPotPRP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AED606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 15:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10AED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=UzPotPRP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o8QbfXoKabgqt6OvkABeU3A/gmDcuphKSdx4krrveoK8QCobR/dyJyKLY41trUdAcbzFUM1GUYMJrOr7NGsa6OIyVcmBnwL+tBXBUaKA15Cd+PrwfemNsM/YKwY/l35WIFUJ7qyafZjd8xQoyeo04/CDeGXpJiUZOByawGy9bx6Zi5zVYQ5yPuKlo5o6WldiqDrfMpVVsjTSyB1+eihk2abOZhs97wanSq1cVfcZgIaN9edI5tpGnqWKkrDgvilhEcdqbV/v3iqOu+KdLiC/LTVYIB4xQwvKv4xWEqaWt+lkVwJlAyloPyjhX4AuO6kla+GrLGMV9bKVhkszN0uZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fU8OuRv2OyRENO3bkIkiIj86ab6ySv7NL9KJBKVyK8I=;
 b=hF2wFgfmr/CE3wl9TPnTuFTiNeW82lYqGwe8YHiG3laVVrDxfe6tZ5QhgqP4G/3Vw0ZTgJqJfKTassVrkxvguEDAXTKxov7g5Em54WAVVzKRniDpBj5UOVFUI6JxLcBWFYJN1p16X4ZCoQ8bKjwobp9jbSqQbPvEH7JgWidYGZ7ZBX6jLXBFp3UK2A1Z5oMLqsOI2HPo2AY9LZSJBAPJRsnOrvm+xpvX0B10W774Lak4JspYaLd3OLV+yfgChYBokPwfQ8xmT2KthDSkgehEWnn7piGYGKvFMz8nrughPN4C5QM+A6udFkO+nsS/mY0RaKqJ7w1n1xo/HqCXw9UOJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fU8OuRv2OyRENO3bkIkiIj86ab6ySv7NL9KJBKVyK8I=;
 b=UzPotPRPT7nj8y1GuJrBeGPZR7HbwNExJywyoFMewYqSb1xdBxBBRSv9f4NbJAmh0MVxGrOpnIOTQnk0XHkbias68qa0QEAes7e5rwhpVi/5sYQY2CvSLTwub0t/MM6XulWrCVaFvT8k7xcjGVcslxrX33PnHPx789H9f53wurzM4l+UZEvmuG98GNxMSbs5VDmTSoT3C0PwYMj7vFo9OmZnJRlAgcvCqmSkAPotxwegtEGgiluiSDzgObeCl8UkEAMwu3GhrPmMl4xZ+0LSEVZPXxJ+S0VwJW5/IPWYK/VqMwhX9vHcAPIDPmR9webQ0Q0GvJkDUTtLjESM10tofQ==
Received: from DUZP191CA0011.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f9::9) by
 GV2PR10MB6957.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:d6::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 15:32:24 +0000
Received: from DB1PEPF000509EC.eurprd03.prod.outlook.com
 (2603:10a6:10:4f9:cafe::38) by DUZP191CA0011.outlook.office365.com
 (2603:10a6:10:4f9::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 15:32:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 DB1PEPF000509EC.mail.protection.outlook.com (10.167.242.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Tue, 29 Dec 2026 15:32:24 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 16:32:23 +0100
Received: from SI-C-011FT.fritz.box (10.142.171.124) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 16:32:23 +0100
From: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
To: <jic23@kernel.org>
CC: <andy@kernel.org>, <dlechner@baylibre.com>, <crofts@kernel.org>,
	<linux-iio@vger.kernel.org>, <nuno.sa@analog.com>, Ponomariov Pavel
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH v7] iio: light: apds9960: Use modern guard wrappers for locking
Date: Tue, 29 Dec 2026 16:31:50 +0100
Message-ID: <20261229153150.1069325-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EC:EE_|GV2PR10MB6957:EE_
X-MS-Office365-Filtering-Correlation-Id: 10a4e6ab-0701-49bc-e387-08df65c0f008
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|261223233116899003|18002099003|10067099003|261009223027099003|261009221227099003|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	t28n3kliFsa3XTX0GdNXmN0/TqLpzkJCLvuD/pjWp6vua3n05Cq8c1DfgbzStYTkWZN7JLFUKkUfcRxql4MmEQEqbnbDW+qk9VPs3mZzsmAkhIU4s+LbhW8VG4xwV8MqEVR0QOiTRvHjquX44X7tFNpqqOtYVya8mm5C4oDicFJ1dH7m98ZQgiBD/F49tgiPwF8XKlM9NclsVvtAwNQONm0YxaTDIFFwL+uu4nI8F7AJfEjj0eZCWgEwd/RSowwrPLNF3u0r+PFrzpK7PQgvfKiZIFoYOHdhLyCqDdlEwdiNKwKZg4IhljtrtDuwfFbzffONlmP2VHPzPjli+Vi3/X97WryJbYzYPIeZgrU+e/pH3gE0nf3459b4yEIeTClsNZy9J0CKiUHgg+UeQRVqaJDk+CfVqKbeiMPsBcKaDibDBlF0XR055FRIm4ffv9j329KVQPpOf0kSJKuiq+suUZlfzcHXQf/L9qlhg4mlqtC6jaIQAkCzpn3C5fIHJSzQr4BnSPdedfRa0EZV/q7Q4uIgEWiQjdsWm+JYxUv7Wd3swuVH7n5MFc9zsnRBLE8fmGSmxRzN4E4CUY1nbxkw8iqsJp5LMICzq6rbML+jHlO1ljnaR0SGtFd7ecNrCG8LHin0koMtUUJ5u3bvHJlgXQr4SPXtYD8tba4gZu4QDvWegoCyuUanPY+i5A1a1HFmo6dxoq1gXIxIu64NbZnwKw==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(261223233116899003)(18002099003)(10067099003)(261009223027099003)(261009221227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Oh1f9z6onHzOl2VE7en7eU1m0a+sk/2CqltKAapGh6rFha5wxLw6RwjjYtpLlFQl3aCy5hgmWiwagiZXxX26IBXsY1v/HuBdXjydZRbYoMdZHnd2yNBPk+e1R1KXbs3BlbnwFlXpsRszZ7Scd2c/oTW6uypJ+cry8I1Eln7DIqW74HEotbdkOrB6NNVnt2ZmgKUq3PzIJVWkl1e/bVI/1SbEu+e5SLkqXJaCtAsYi3E4Mk7S3GT0Y0Gu6VldCovlnLcb4lJTU4gSfkmzQHvX/UKbUOum4ee4nXU5xZds5H29jU/yc8Vp6QDLvp4LJg7ZPW6F2qhyKxkDbGU/GtWxZ+mT/G5IOnEVC1XRhe1mSdvC/CmTtbfBm1lWKYDxBsNtNDV3ZcMNquzgSpK6f4mtDlS+kchvno4vVWHYqpOw98IP8aalLHPr7/EUOt7IiFt
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 15:32:24.4171
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10a4e6ab-0701-49bc-e387-08df65c0f008
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509EC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6957

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
macro. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Signed-off-by: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
---
Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
Tested on BBB with an APDS9960 sensor attached.

The driver compiled, probed, and executed cleanly without any locking
regressions.

Changes in v7:
  - Removed XC-CP/ESD2 from 'Signed-off-by'                   (Jonathan)
  - Rewrap code parts and reduce lines number.                (Jonathan)

Changes in v6:
  - Move locking out of loop scope in apds9960_set_it_time,
    apds9960_set_pxs_gain and apds9960_set_als_gain.          (Andy)

Changes in v5:
  - In apds9960_read_raw return early from IIO_CHAN_INFO_INT_TIME,
    IIO_CHAN_INFO_SCALE and IIO_CHAN_INFO_CALIBBIAS           (Jonathan)
  - Move compile and test information to the changelog.       (Joshua)
  - Put 'break' instead of 'goto' in read_gesture_fifo.       (Joshua)

Changes in v4:
 - Replace scoped_guard() with guard() in appropriate scopes. (Andy)

Changes in v3:
  - Replace break-based control flow with early returns in
    apds9960_set_it_time(), apds9960_set_pxs_gain(),          (Andy)
    and apds9960_set_als_gain().
  - Simplify apds9960_set_power_state() by removing redundant ret = 0
    initialization.                                           (Andy)

 drivers/iio/light/apds9960.c | 164 +++++++++++++++++++----------------
 1 file changed, 88 insertions(+), 76 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..ace0477bb798 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -405,87 +406,101 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
 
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
+	ret = regmap_update_bits(data->regmap, APDS9960_REG_CONTROL,
+				 APDS9960_REG_CONTROL_PGAIN_MASK,
+				 idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
+
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(data->regmap,  APDS9960_REG_GCONF_2,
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
+	ret = regmap_update_bits(data->regmap,  APDS9960_REG_CONTROL,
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
@@ -494,13 +509,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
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
@@ -542,42 +554,43 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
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
@@ -813,7 +826,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -821,15 +835,13 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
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

