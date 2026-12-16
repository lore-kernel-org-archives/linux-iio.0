Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448253;
	b=xwhPpoeHRVABeWXUQ4EPHZzVip1XGWQKmSbRVMiJ3gbZvtIrNLs88gbKCtIP9mR1bSBH
	 OTaCC6ecBKTU321QRGo7Gwl3N+YJBX34xGiomPxsXYKrGAIQze2QKL7ETqNc74vPo+Ja0
	 C7EzDerrNI9zBaCHTPhGDQweF5UeW7G8gLVtzXeSEu2RnzCMokfjNWNMB0xBj+jdOjHnR
	 +JwkldNgfSwoNc9EZ87Te3qG72mjhxcbinFPtAQ0G8CF+UZVGNPceTVTbTItu4MO/v4mY
	 hVoYmHPotiYa78OPStoY47hvfgfVYMiHdRfFS8SZOACOzQ/Z/YG7Wf2+dxBxJxkSYSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448253;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=utm6cr2f8tKhgPOZPHhZ6u6nxBQ684De8QAgpzG7TWI=;
	b=4PAe1Wql6KQzC0n+oZAGE4LloousdZiGsOAc5L7D/y4vPxydJ4TvzkiW9Ap61fqiUFIX
	 b35mL5OvcB191vQft4QzlBWhO2uuyV0Z/hZXMLJt4V5bXibvNZSKkGtYHTtKg4bK6WkHI
	 rQsbMJ7fewUVBI8CnehHqWIYA0ZCCr3/tjYHQ+aAoTtn9y+HBsYtNpM8c7MfK6mWlJVBm
	 pqfl8bqfBI1esPfBw2rA91kGV+AZE8QLraii24fexAO4NDBTYWuXYVYK+rahqadvbgII6
	 B18BCIDZMxM8mKvXTLep0Necu3H3isAAVAlyEKW1PBLs7mxTG/bHWSs3XLVeUl34p/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b="Ls0Q/CRC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013020.outbound.protection.outlook.com [40.107.162.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814B0606A327
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 19:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=Ls0Q/CRC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gSK2OcSdF4cXgeYM7NhGccPytAOabndUL3fJnodk5oXxPMGVBmQc5ZnXAvnzvzZWtLwqnWDWWx/hHCCExSOkIp34u6Vn0hB/y8XvM2pJ+2ocdsvoZ7NY0gNBzr/QJiz5G2utHlnVr0wvO3NWz7czSVjfsg5teXLDY71LkIrSH2455b++0TRrmBt+ohLuuLwCaPM/Ty6iql6QgaBq2W2IRHVdqW40F7fews+fKRAacQTT0zA+iOiAl1kylOrOHdPy3AUTbN6j2v8NPH75AV8ljqiUAa5qp3X9mIkizthJ4R8IELNHdDwmFpw9Fr6sWGvEH5u//wX0nFbKv7t722Ssyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=utm6cr2f8tKhgPOZPHhZ6u6nxBQ684De8QAgpzG7TWI=;
 b=d2itEyqmvoQ5rs9rFNspb2bkXmaERm2jDg1H9usBgCHdudz1CIURZf6c3ABliVRvL3G3oNh2PzmkEMa5wm3sNjnOZUsD0dke+ZAjMm9FjrjbSdGCQlpZcfNsAQCwdJeTr+abnOC3e8Uc6xJBl6F0u0EA1D1ydYNa+txwr5ioLi8fHnfhIFyDqKoH/1DbKX+VhNdeVH8HlXZXAYeEM8IjU5tl49cmEz+UAWqsAR6IIljlQH2so3Zm+e2edukjQC79NLzJlI4XBe1Vj3WmLjgzhA5QhD1VpwRN0LcCGUwZPlFsnwOjX/E3smSdJU0fj0/S2UV5WVzXTmutVPMvcj5oLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=utm6cr2f8tKhgPOZPHhZ6u6nxBQ684De8QAgpzG7TWI=;
 b=Ls0Q/CRCQCXkRxeu1YqguiRbVKY3oIDyIWvEFrTadEKVk7OYQmWq2DKHUhvy0v1Tqi0XtP2ytva06FkZP78NcUEGSy5VMt0GoZlABx0whdKamIL+lawD8M6K2ARUZtLh1/41led+x4AcgThhu3pMbfNeKOJd1uQSgVSysZOZvbn+NhYtieo5ITKYj/O0DMItfYWr5O+QIqCjl8uny/p2/c6Qw1CCLbsj3Dqnp4T0whWx38SKECuKeRC1kTOnx6I6YPXDDDp53TJW/+bEh+YIGyPu1cna9P+3aSJvub5G97dZHTnb+9IOQ3744iWso1hYtp0CV7B4rMoThsU/P1Zi2A==
Received: from DU7PR01CA0044.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::28) by DB9PR10MB5305.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:339::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Wed, 16 Dec
 2026 19:10:48 +0000
Received: from MAD0EPF000008A8.eurprd04.prod.outlook.com
 (2603:10a6:10:50e:cafe::ab) by DU7PR01CA0044.outlook.office365.com
 (2603:10a6:10:50e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:10:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 MAD0EPF000008A8.mail.protection.outlook.com (10.167.241.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:10:47 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 20:10:22 +0100
Received: from SI-C-011FT.fritz.box (10.142.91.220) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 20:10:21 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>, "Ponomariov Pavel (XC-CP/ESD2)"
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH v2] iio: light: apds9960: Use modern guard wrappers for locking
Date: Wed, 16 Dec 2026 20:09:48 +0100
Message-ID: <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
References: <20261216151047.284219-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008A8:EE_|DB9PR10MB5305:EE_
X-MS-Office365-Filtering-Correlation-Id: 3afce9b1-5ab4-4aaf-253b-08df5ba84acf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|18002099003|22082099003|261026140227099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|6133799003|5023799004|11063799006|56012099006|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	x9EMcl0X6vRFLSRphe3MeW/a/oVJSegxJd/xQUXzT5kwEjAh7HSUEFVIj+v2QX+Wz6vVkP5yiUh4Frt4Sa4iLA+4Y/mtpz6jDGPE2vVrARkMIjiXRrk7Mzzj9vPLAd7dcui2f80y7nQY+MWQ5i90Uvw56lqgsnSyVmLYDNpRa8LcTBHXxNMmLJ+XeX7EwqAYTGBBP6k3FaZJ4SVUbF987FWmtdiOuFbhgLRwHGvf0LNMu3XNQJjTKQWR88OYIlPPy9y+aN86ADHUF9iTsO01FaPtqxnTAYbPialnTPpBHV6X1Y5E+RSxcWAIH/YfWZgaLvZhjCYNamX2kN8m9nT4xxtqzMdWUbm0e8R5ywL3/pjs0mWqyc0/SlFlpqbq6UHShNlMBzH9sh9xqwmcu80UTiIdK8OhnCAKKsOt1I5Clfs2YeEiNvVloB9v0tH9rCzcJ5mU+gTXCbhksAgMZ4xdwBqdAXOxH46LONj3h3AVM/gwMIlWN6v5PKp/8A8J/OUk3DG0LFDgkTq2+fk5+QEf/WT3OIu/K5/6qOO+cjfjicyXrXmBspEFPSdziSRrIM38aHCKr04pvFB4zah/98ezXXtcApBciYWh3G8L5RAt/4PiAEsEVvYRAT3KrXuYl+9ewCzAAa3LJ9h0AcUiXSFzFeF/T4Ic4joQYRDK1XljxetsWOve1fcqUoQhp1e3RilmaD6BKDc6GyKQ9ekGYCeeUw==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(18002099003)(22082099003)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wp3LTMxncAtd4L0pKRmWNTAedse/9u2Wi+vkEDXvgrwCt7CoOP/awm+DFA0Bpr/suJ7cXxqRMUQftB3cU3fS95XsKFSbGgl8LA2m4uaYlxEVyjWHVl0jtW7Bqr+YCqEvFpIfgtWJjsSQzK6yJPjNYWPsFWSKgUiIBuiYLOd6C8pakHPpOo7x8YCGgXMZ7P+J8n63ainFQX/n3bhAvKsuxl/XOH6UG6RMot55hVIoSCr4kiNjXf2aKco6aW79WeIB2SJlD0b/c4a46g7RsaAjRdxdoc3fotNvHSTzbAZsiU6q8eiFM8R3yfe4GQ7x1wQiDa9PtBkuwIMv/Z1OpSB3uVtNwlnuOtMWujJ0MIHOvXBvzGkMoOWtUFNu2es6PDPbUydCcwfYT+8ozQJ9NP9QiBwEdfdWhIGjy+uWxsm+gP2Vo0y8kB4bd50zBQyf9sk8
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:10:47.6465
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3afce9b1-5ab4-4aaf-253b-08df5ba84acf
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008A8.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5305

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
and scoped_guard() macros. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Tested on physical ARM hardware with the APDS9960 sensor. The driver
loaded, probed, and executed cleanly without any locking regressions.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
 drivers/iio/light/apds9960.c | 88 ++++++++++++++++++------------------
 1 file changed, 43 insertions(+), 45 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..cde21e90533a 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -410,13 +411,13 @@ static int apds9960_set_it_time(struct apds9960_data *data, int val2)
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
 		if (apds9960_int_time[idx][0] == val2) {
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
+
 			ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
-						 apds9960_int_time[idx][1]);
+							   apds9960_int_time[idx][1]);
 			if (!ret)
 				data->als_adc_int_us = val2;
-			mutex_unlock(&data->lock);
-			break;
+			return ret;
 		}
 	}
 
@@ -430,25 +431,24 @@ static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 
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
+			
 			if (!ret)
 				data->pxs_gain = idx;
-			mutex_unlock(&data->lock);
-			break;
+			return ret;
 		}
 	}
 
@@ -462,13 +462,13 @@ static int apds9960_set_als_gain(struct apds9960_data *data, int val)
 
 	for (idx = 0; idx < ARRAY_SIZE(apds9960_als_gain_map); idx++) {
 		if (apds9960_als_gain_map[idx] == val) {
-			mutex_lock(&data->lock);
+			guard(mutex)(&data->lock);
+
 			ret = regmap_update_bits(data->regmap,
 					APDS9960_REG_CONTROL,
 					APDS9960_REG_CONTROL_AGAIN_MASK, idx);
 			if (!ret)
 				data->als_gain = idx;
-			mutex_unlock(&data->lock);
 			break;
 		}
 	}
@@ -482,7 +482,7 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 	struct device *dev = &data->client->dev;
 	int ret = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	if (on) {
 		int suspended;
@@ -498,8 +498,6 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
 		ret = pm_runtime_put_autosuspend(dev);
 	}
 
-	mutex_unlock(&data->lock);
-
 	return ret;
 }
 #else
@@ -544,39 +542,39 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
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
 
@@ -813,7 +811,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -829,7 +828,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 
 err_read:
 	data->gesture_mode_running = 0;
-	mutex_unlock(&data->lock);
 }
 
 static irqreturn_t apds9960_interrupt_handler(int irq, void *private)
-- 
2.43.0

