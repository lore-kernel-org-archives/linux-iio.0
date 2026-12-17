Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529698;
	b=alZJLVmVMYfG3RaaOIMvpgEJurfmoqEa+hcBoXc0tNDv5+z4kXkG8ByoWVFXolMPrIxg
	 WC0bR+Qj7esJwjIOvMlIiEwJsWPgHrQqunN3LF3EHb7NTsrq19PiZsqX90i7Dlh5oUIio
	 DU9Z1KY9Iqf9EDtLrjZUWYR7oaqcsnryWal4HqANY+33IqGuQWMQHSnvqvmCL3+dQsqJ7
	 RYRO1y4ZpORENvuf04uxxQq8K+38UVXb6pcBNEmOUptZhZIMdcdMJwmwjBSdXslfmwezp
	 jHYIe/SReTvzxDkXgh0knJ/Dp+6nGK/LnlQx5UsccwVXXe/X7X31cuHQRD6PgRQT8Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529698;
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
	bh=7OJr2h9rqxI0QqAU/N+PiiECbBoieWIwfy2Yn1rKGRI=;
	b=3xEZVWpHey+10gOQIjCqwdDT9u/F/vLAhtMjzLjpvY5bUdJ8lI+GsuEo+oDemiqx4Qcd
	 NyY2yicDB6s8L9RGnMfkTn3ugdfxYGCqC7Snr68PwQ8W0sYuQA6At0AvilcDHBDxUn5+x
	 BMxeTiacQo6QMM68mtpQUSuZvaT+lKp67/THEZFam+HOclrowazkqkBmu6Iu+DG5iW2AF
	 UJeo4pkLWvTHpuwNwL5PgAzjcH66DwWrcVnE9xQJPKig2yCj201CoTEk5DciZaMQnkXVz
	 aXqUxBdZvnrcNqTcsEHww6Ef4qi9LdvsYucEfjBULtI4mF5H7fmRWmm/aCa8xzXnqdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=KEKmNVmN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011052.outbound.protection.outlook.com [52.101.70.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D75606A329
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 17:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D75606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=KEKmNVmN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R9peZ7p50SkAOq7NfL4D8NivAc2PnJhnMIfZzBEYJxQXD+0vGmfBhC9ZYUlu6htKt2Mf28bBnvHXe3NAC0SnSCE5GBkEteHbhNI0B5lYxXLd2wNS6n+kFf+PBPANObI1OCXwZnLTiB0PmlBnumD6VitgAqKgkbgIbMtMBZrDgDPjSWq4A4cKhYvoXhWSayYBPnfd8P1gR0q3z1EoYRn4GQboVTfbgrWUgA+uwelf//MkGPCovt1xtO+Dw32zHalx1xDQyBzEVTFmSo6r598b0hpNQ7ua3mnZsfXjBYsCSWeRg2BXC0NBuIKAULgZMl4JxkwBQ7ywyyeOzgz9mdwBgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7OJr2h9rqxI0QqAU/N+PiiECbBoieWIwfy2Yn1rKGRI=;
 b=uvAWmTwc2C3maHdbOkMxIMM9BKCSG29geSarzGJJkeQAMjIy03waQcGJ/tUafv1f+w97G7xNeQv5MtszImWZxGLthGvB3BOfCx2zynGeBDAxQHZurgjFx/jH0JfWjEvPT9/BEXcNkgO51qHTq8fUg3kDLUZRLAkS7/wKp1su2DFMwLwRGXFh9S/1z32GS0OAqFe5CgVnf8g3yXeQ5bd5DmUr0xbZidMcCknB6jC0K0c16dJphDOsW9YLGwEueJTrAVX1PmPkn6EVx5p6BZk4hcDfDwgzjJThw9xS51IwNwNyBItEctkRqe28pdiHwE+SMLp/LPp3GbckBUgD2xSgJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7OJr2h9rqxI0QqAU/N+PiiECbBoieWIwfy2Yn1rKGRI=;
 b=KEKmNVmNSKRVsmhKzLe1WK+wHKTj3qvVuNax0PzAdd+GsTYILG6/ykXyPdHEYBM3WTFx87CcCu6xPDvNtixgTI9WCblt4Kx6IxcgAcKYWJsc84iXmyeHX+8kT2L0naZE+0mI4cpliyUjWvMIf9H6dbUJJh2rZ1Kh42LmEfZRQ59DSIKbp7qs8pHmhFrDZJmv5c0yvOmKpCcbZhhHrB8ZqFyttsfABRMQIbwrqZioNbesdwXdCfbUbrobqlYeTwXr+FNBuMpcTnMMl1EuSYijCH0q6RYOli84tUd44U1NqhW6IsRUuojR2eNgRVqR/slK6kKYBTIq5MM++SnnV3De+A==
Received: from PA7P264CA0429.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:37d::9)
 by GV1PR10MB5820.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:53::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 17:48:10 +0000
Received: from ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
 (2603:10a6:102:37d:cafe::a7) by PA7P264CA0429.outlook.office365.com
 (2603:10a6:102:37d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:48:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 ZR1PEPF0000E6B6.mail.protection.outlook.com (10.167.241.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:48:10 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 18:47:44 +0100
Received: from SI-C-011FT.fritz.box (10.142.118.75) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 18:47:44 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>, "Ponomariov Pavel (XC-CP/ESD2)"
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH v3] iio: light: apds9960: Use modern guard wrappers for locking
Date: Thu, 17 Dec 2026 16:56:32 +0100
Message-ID: <20261217155632.1972665-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayMEp6xhZnJxdUs7@ashevche-desk.local>
References: <ayMEp6xhZnJxdUs7@ashevche-desk.local>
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
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B6:EE_|GV1PR10MB5820:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cccf81-f291-4c3c-a21e-08df5c65ea73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|56012099006|5023799004|11063799006|261009223027099003|261009221227099003|6133799003|18002099003|22082099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2AGN9rdKFaMTXYt78FYLmiHDVgSsaFENdYhtiaLH+o0t0ROMv91SD7zSMiqHx3U//1RAlpTh8c5MnBdTWQONkj0iId5H/kWQrVKot8Fkeb2tcGaOOCaob1rrGTe9RS+vlheBpdRvowysTJdC5+fVyF/ht8queWM5248AYxaQOVEdthlLin5JbjnZnDvZxMNKRGCuLWAi/IURR5H5PFw8oTYyhsybcb1qkdXrVgjIwgTJwrQPzgTSWyfEqZmSu1UKGIRWwbTz5sF7nIG0LIrxO59zqKtVCCC4Pykz7VL1QoyqaO6dJghY7Za/o726tJxBiWH2c0BFqZZ6w8IHxTIUn6JPILlaN+tMFz4u8KaNqCZtJRjw3TlNZLzG+I7rTgLHilf2qKMd1XoE3f16nMjILZFQ5a4AJ+Necgz5ChrHPBAJz+enZeM+eMUZONa+OmRfx0R/+OOwPFU8Yz8gOgUsC3m5NLHyDE7SgvEVhyrWrrPlxeulg40G4i5jxUVemCNzUfqamjW6SenL4GCky8WeXVyCVyOo9XWBPUuer2t3fW2HObpNiZNWFik3KKYiTf3pCJ5cGyx2Q7WMbYw/Ju4+GuyJ4hJ8DHaCKpVRbOJ57dCHSPe91Q9soXedJIslh/uibt2zW6hmoGBPtSax5TDQCLZtRN+002yrK0JjYl72PkYX8pVkHjUxLV6cOC+lyxE7r40aRPfV4lqLFtX1khTqjA==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(56012099006)(5023799004)(11063799006)(261009223027099003)(261009221227099003)(6133799003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Pi4GvGiVKlAG8aHUPCZMD/n3aS37IGQQFHg8buDhppNG71CtuOBFSeXCAt2X9QA00G4Vwm0xptODXAIP7YdkdImPVFP+Nh1RdgB3krgvW6lmGUdhF7PmsnZGD7ugS6i5LFihXsEeIlBr8gmI+4lw48RiDC/+vOz2e0FXstrmk1a6PLEt2cZKdkiY5gWGPy4USG0rtQHxbR5tTq6nG/L0r+3/Qj6f5mhRxlMLKYxdCAHl2zHujt/xev8Vihp77Y3H65mVqeYwbNqj9QQ1peWisZP7PT+LwnW9ze0lokGWjPMDDUb4TBWg8P9d4Mxedrs9D4JCHun7g212R71lw0fLdcr+fPjTPwI+GdHtWeBbhC019bs2T8Tnk/18kWWxVJY+9tpJtSpta0CB2h8FcRG28czDv4Hx+1gWC4R00SrVYYJUee9YpmYqf1hmCwbMr+ci
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:48:10.4023
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cccf81-f291-4c3c-a21e-08df5c65ea73
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB5820

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
and scoped_guard() macros. This simplifies the execution pathways, makes
the code cleaner, and prevents potential resource leaks by ensuring locks
are automatically released when exiting the scope.

Tested on physical ARM hardware with the APDS9960 sensor. The driver
loaded, probed, and executed cleanly without any locking regressions.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
Changes in v3:
  - Replace break-loops with early returns in apds9960_set_it_time(),
    apds9960_set_pxs_gain(), and apds9960_set_als_gain().
  - Simplify apds9960_set_power_state() by removing redundant ret = 0
    initialization.

 drivers/iio/light/apds9960.c | 128 ++++++++++++++++++-----------------
 1 file changed, 65 insertions(+), 63 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..fcb90492f2eb 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -345,6 +345,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -405,87 +406,91 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
 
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
+		int ret;
+		bool suspended;
 
 		suspended = pm_runtime_suspended(dev);
 		ret = pm_runtime_get_sync(dev);
@@ -494,13 +499,10 @@ static int apds9960_set_power_state(struct apds9960_data *data, bool on)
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
@@ -544,39 +546,39 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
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
 
@@ -813,7 +815,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -829,7 +832,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 
 err_read:
 	data->gesture_mode_running = 0;
-	mutex_unlock(&data->lock);
 }
 
 static irqreturn_t apds9960_interrupt_handler(int irq, void *private)
-- 
2.43.0

