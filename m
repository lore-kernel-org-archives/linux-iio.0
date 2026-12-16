Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797433919;
	b=W/VxUMfmGcjIfKMSsM+B8k8ghcxGaAl8JcxElyfqt7XzAH0hyK1Z+6V6zMkLFnxSRHFf
	 7Cue4ZO3Nsnxv2FAPhTZ30XHWLcl8IYc2WMVtoqa0dmk2lGd6SyfDx2lxXX7TZi0i5nYE
	 SEmXA0NOMkGk6K8LSUJvvsdg01KKxmYXKMsxUE9q8c1O9yHZn6oPKpMyLx1yr+h3h7xDd
	 ShQB++9uuktmxCynI3kCrC19gZFZ1CFDjK1R+Hv4yMZIM0ugwGD/H12wLWJPAhnghsceV
	 DOEprvCU71+5zQBlW4eQkcVdhXkWNUlpL/yFkYr+s+xioYL1oo2WMK+QOtvwEVM1OUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433919;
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
	bh=UDXhcjE9XZPVtF6XbZCNSchkbyBP7m+J/dN0NVbxRWg=;
	b=DvyAyrXxgFu9ZJ2tZTpOnOh8kX0Pl8bJyP4FuQc5M/8rckOp+xBlJR0JiYtmOBGxW2KD
	 gpBsoylRdtaM3hIh8QtdCIQp52Vohf3I8PVOkHETrq0LTDHiAVOWwZaQINL3awqqGpZBc
	 Oxg1PJu6On8935JEfcDy3Cs8NSLWrRrQrVoXC8bdNKi6G9XsiFvoqbdm4avprxlhiphwG
	 vXhqgVI/Ah2yFIrE2/jPUIzUiBE2DmAEOcZlrEn4Oqqaa77ALogieR/x0dkQ3+zyebjX/
	 aUZL5d7Ir4Je+3pNhqvuitAfSeAO0zFIkurLnMzOpPqKItoqiB7IDSMIFHMXeX1GnKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=jfCQUMvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013030.outbound.protection.outlook.com [40.107.162.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E58606A333
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 15:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E58606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=jfCQUMvB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCssT7QVAlKCb7GNEem1LuVEhpqruzte6gvXlcelDYqUJBGQI6MC/R9+dIK64P8hcDxpTVyyuxZE4O9XUHNw94FCGduzWhMJl4zoZZ8qP2Pg4TOMiiSRA6Ylx82kWHdY6pL04a1uHm1AURpxNrBPgYXbCmlWYcuNz2iDN9FCSfBj7V4oXHGc5obkvc3N0N99OP2r31VEDnmlJZybfW/31qKHBpG+BsTZSBBvyfyjDq2lZu1HIKE7zFachg2aiKKALHsJhIlWi/9grCVySespTERz6wD1cLL4okmUMv6HGic7/i9XWMTodiLut0c/W41Qd4Nnl/MuZ0+FzuJsoHcEog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UDXhcjE9XZPVtF6XbZCNSchkbyBP7m+J/dN0NVbxRWg=;
 b=Sne/V7pVkhjx0UJ2VYcMx1NOnm5T2cqKyaI64+GxuoaBUCaQiChYNhqIjhiAsdfx2GAnUOI8skcRfP4UET4p8JyWQ2YIh/lJn6KOTwL40ZEPsSqnjKoSy4RzJC995BBMWxWLRg1SWotqjYfeYtXv1J8Mc9Wp5Bb68ZtaTmDx97ALexC+OebrUqktJS2iib7l8NRiSC2VOxfqVv/4VWaGx3hUp+8aXmy6WGZrPht43XfbS9dT4CHnCHbI4vNJ76O7ZtaV7nXAp+A6xPCwXhWfKa+lKxcHkXN0CP1QravJQVLPohVhIhKrqZcHEb/SncCqkSCbYwUiK2DbMw2m42dFPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UDXhcjE9XZPVtF6XbZCNSchkbyBP7m+J/dN0NVbxRWg=;
 b=jfCQUMvBRL/YOA29NltTvsq6akaTDiOgWN6WA+BvJXxH07t+Ew86qKxIrADVm9z3TV+VP2LnDmDStepCQeARP0YVJPf6ouMlYt0kAdoyKLhmhBH+cClItgUF4mOiEMCuVElh6Fyz24tgk6vOyDSZwzHvg2VsAfo9bGWuGrPsvws584jR0fRSNuTHaJTY/7yB/Je2sruOs5bTu+2RfjZ0HBDfTuSJJnpYGkcV977e4VteJqXmgTdJ0K/8XeutSsfRnGTLJr1FVXXXfFaPwK9rGkLlb99J3tNsfrwQMZlpUE/F25fYQ1RBqpL3gZtlozpGGi0zRLZmhBhfn+hZDIiEag==
Received: from DB9PR01CA0030.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::35) by PA1PR10MB8969.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:447::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 15:11:51 +0000
Received: from DU2PEPF00028CFD.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::40) by DB9PR01CA0030.outlook.office365.com
 (2603:10a6:10:1d8::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:11:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 DU2PEPF00028CFD.mail.protection.outlook.com (10.167.242.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 15:11:50 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 16:11:22 +0100
Received: from SI-C-011FT.fritz.box (10.142.91.220) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 16:11:22 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>, "Ponomariov Pavel (XC-CP/ESD2)"
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH] iio: light: apds9960: Use modern guard wrappers for locking
Date: Wed, 16 Dec 2026 16:10:47 +0100
Message-ID: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028CFD:EE_|PA1PR10MB8969:EE_
X-MS-Office365-Filtering-Correlation-Id: bb23d36f-67e8-49cb-5cea-08df5b86e962
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|5023799004|56012099006|261009223027099003|6133799003|261009221227099003|18002099003|261022075727099003|261026140227099003|261026130827099003|261026121527099003|261102123227099003|261028144727099003|261022113327099003|261021130227099003|261022115727099003|261022105027099003|261021121427099003|261021123027099003|10067099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	yPeOOLI+Ccn9jc2AjiyqtQV/fzmvCcaTkfxzG9hNZbjEK/gsjeWLSl1GdvKb7+Bg2T1uwvuvtEMXQBiOY7Odz/UWM6cFNzauywK0/fb2Hm0ZjNt2yhSq0VvF/WzzEes0I0CHGyrMORwQKNkudjQSct377Jn4hQgJuL5sw+vDVRZurPly+MVACotJnTPziJMLPkAvhWVlIVNg7T0SFMb+u4esPr6KMzmDoeQLfUDeRo6y+dhx29x4G2ixRtFe+vII7YOJWuEkVwlxGEbapPwp3iqV2BqwvrWfaYB2RLdVywKiTdwQYTJcjwRWvSHok+J3T0my23VGIZYjE6Tx2TNAdsxDBYCEwbmtVsHXf+uWJWpXgUYCNaRY/YnLsMnEcV6zhSQDUNpREmLFE8tjyFQZ8mPhYQWKbYpHBuK7OqLQJ5Om+DYlKa7Qm9FWqmIcezGvyMmNqjnmsQuRykOdkygl6NYzYchyqzkM1eAEUlamW3UaPm7bzUboYgW33ZoKn/ep6Y2eMY80/4TU98tbF59ChyHq/Kecaw2DbYgSkDRFojqrgqmhkXNv1vJ3wiar3Tla7dqV2wyy4YYwoMsvh/RhDlIMzJFxscJt4NhF/t8Gn472kYUv5rLD7GzyYETw1fCIWi7dWKjB39QVfwntcRzDmRLpNhCl2h5oEROwyZ6nJvKFDtzJOaRJ+48b1oXnpeqD4eVDVS3ELbg6o1aHFrspxQ==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(261009221227099003)(18002099003)(261022075727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022113327099003)(261021130227099003)(261022115727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	srIW80xPj0SwIHV73juV/OmaSIrt+fvx3JXVdOlNTQ8EHa/Zbzv38UaIbtvgHMgf5RKVNAaAR3O+t1RkCnWysgEsyRQRdWddgIA+iGZpI/sD1Fp3FN0bzruPmyHtNntL67ZmDoVcWUvnGxwjUIV6rsOZexnnSU2x+9JAg7JbtVc3Z7eZguHXBwA9kuCj0giS5hbt510WyXV25d97ub3kG++M6YoEOIzNGjUqcigAfNbbXxAtItE7jD9t/b1QSN3n2aV/HSqMFNHwc/Yi/Z4NpHT8NrBvfAD1csJbp+3LkOWJbGVM6k6JVs4KOOdCWQEr5kgpTmA7C/tETsW8ky+uR+jWjjNdNGiTPVkm/AoD+gFlIO8X370H2l4A6iHQCFv77wKuPG0d7FD83SXAXH6L3Jw4phv2rB13IdwCVoEMDqVjvLPx+a1RWlsNI5brgGED
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:11:50.8173
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb23d36f-67e8-49cb-5cea-08df5b86e962
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028CFD.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8969

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
and scoped_guard() macros. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Tested on physical ARM hardware with the APDS9960 sensor. The driver
loaded, probed, and executed cleanly without any locking regressions.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
Hi Jonathan, David, and IIO team,

This patch modernizes the locking patterns in the apds9960 light driver
to use the kernel's modern guard APIs. I have compiled and verified the
driver on physical ARM target hardware to ensure no regressions occur.

Best regards,
Pavel

 drivers/iio/light/apds9960.c | 83 +++++++++++++++++-------------------
 1 file changed, 38 insertions(+), 45 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..9f71ac0370b8 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -410,12 +410,12 @@ static int apds9960_set_it_time(struct apds9960_data *data, int val2)
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
 		if (apds9960_int_time[idx][0] == val2) {
-			mutex_lock(&data->lock);
-			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
-						 apds9960_int_time[idx][1]);
-			if (!ret)
-				data->als_adc_int_us = val2;
-			mutex_unlock(&data->lock);
+			scoped_guard(mutex, &data->lock) {
+				ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
+						   apds9960_int_time[idx][1]);
+				if (!ret)
+					data->als_adc_int_us = val2;
+			}
 			break;
 		}
 	}
@@ -431,15 +431,13 @@ static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
 		if (apds9960_pxs_gain_map[idx] == val) {
 			/* pxs + gesture gains are mirrored */
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
 			ret = regmap_update_bits(data->regmap,
 				APDS9960_REG_CONTROL,
 				APDS9960_REG_CONTROL_PGAIN_MASK,
 				idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
-			if (ret) {
-				mutex_unlock(&data->lock);
+			if (ret)
 				break;
-			}
 
 			ret = regmap_update_bits(data->regmap,
 				APDS9960_REG_GCONF_2,
@@ -447,7 +445,6 @@ static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 				idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
 			if (!ret)
 				data->pxs_gain = idx;
-			mutex_unlock(&data->lock);
 			break;
 		}
 	}
@@ -462,13 +459,12 @@ static int apds9960_set_als_gain(struct apds9960_data *data, int val)
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
 		if (apds9960_als_gain_map[idx] == val) {
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
 			ret = regmap_update_bits(data->regmap,
 					APDS9960_REG_CONTROL,
 					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
 			if (!ret)
 				data->als_gain = idx;
-			mutex_unlock(&data->lock);
 			break;
 		}
 	}
@@ -482,7 +478,7 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 	struct device *dev = &data->client->dev;
 	int ret = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	if (on) {
 		int suspended;
@@ -498,8 +494,6 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 		ret = pm_runtime_put_autosuspend(dev);
 	}
 
-	mutex_unlock(&data->lock);
-
 	return ret;
 }
 #else
@@ -544,39 +538,39 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
 		break;
 	case IIO_CHAN_INFO_INT_TIME:
 		/* RGB + ALS sensors only have integration time */
-		mutex_lock(&data->lock);
-		switch (chan->type) {
-		case IIO_INTENSITY:
-			*val = 0;
-			*val2 = data->als_adc_int_us;
-			ret = IIO_VAL_INT_PLUS_MICRO;
-			break;
-		default:
-			ret = -EINVAL;
+		scoped_guard(mutex, &data->lock) {
+			switch (chan->type) {
+			case IIO_INTENSITY:
+				*val = 0;
+				*val2 = data->als_adc_int_us;
+				ret = IIO_VAL_INT_PLUS_MICRO;
+				break;
+			default:
+				ret = -EINVAL;
+			}
 		}
-		mutex_unlock(&data->lock);
 		break;
 	case IIO_CHAN_INFO_SCALE:
-		mutex_lock(&data->lock);
-		switch (chan->type) {
-		case IIO_PROXIMITY:
-			*val = apds9960_pxs_gain_map[data->pxs_gain];
-			ret = IIO_VAL_INT;
-			break;
-		case IIO_INTENSITY:
-			*val = apds9960_als_gain_map[data->als_gain];
-			ret = IIO_VAL_INT;
-			break;
-		default:
-			ret = -EINVAL;
+		scoped_guard(mutex, &data->lock) {
+			switch (chan->type) {
+			case IIO_PROXIMITY:
+				*val = apds9960_pxs_gain_map[data->pxs_gain];
+				ret = IIO_VAL_INT;
+				break;
+			case IIO_INTENSITY:
+				*val = apds9960_als_gain_map[data->als_gain];
+				ret = IIO_VAL_INT;
+				break;
+			default:
+				ret = -EINVAL;
+			}
 		}
-		mutex_unlock(&data->lock);
 		break;
 	case IIO_CHAN_INFO_CALIBBIAS:
-		mutex_lock(&data->lock);
-		*val = data->calibbias[chan->channel];
-		ret = IIO_VAL_INT;
-		mutex_unlock(&data->lock);
+		scoped_guard(mutex, &data->lock) {
+			*val = data->calibbias[chan->channel];
+			ret = IIO_VAL_INT;
+		}
 		break;
 	}
 
@@ -813,7 +807,7 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -829,7 +823,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 
 err_read:
 	data->gesture_mode_running = 0;
-	mutex_unlock(&data->lock);
 }
 
 static irqreturn_t apds9960_interrupt_handler(int irq, void *private)
-- 
2.43.0

