Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939446;
	b=3dlLNmPy5Kekh7uZHNz7NisiZmlAEdPwEPm8w6qVopu0uRY9ydjUC4FDAE3fdSDtLTnc
	 x1GQBTAv37L/Qcs1xnRsxYlCI1GxNPFc2Ie3R2qXXR+ZNm9cFVl5sO7nbDRhEwUAwU3AB
	 jwCyQZeJ7a7iGiznvN8e7BJNWMOTFStwVonv4wGz2SSnNYnQEhBTdR7jHXMcbum8iSbqu
	 tdwb1cfw0o0j6oLdrVlI7dzmZk6abiHm/Lbutafa+Lq/qc5TuE+YM8WZdDFfZyC7l0NZR
	 qI2gmLSkKDSW1vR8Q8rMA9epQkszHcPjIrp2UmQm2l85aeepLXSAm1wGNULp9RExzzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939446;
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
	bh=XO8XouhuPLDN0pKmcFZtc4EkH9sThTfUCFESz/RjBv8=;
	b=kcAdjhE9riWT3Y9F5jn9+tH+c8svBTD89W8cw3WaG91KzphoUQ9wXYc6qHgeAmLJcZZS
	 dNVWVuv3eu5GEs7wBKqp6PPoObPHpifLq5HazO6OjQ4K/MkCMDMQ5f5fDjcZuqnFH+5NF
	 UdpMILFRULt5xbuqG23msZDvwJqtAqwReWlBfk9PwwNmGSCZ7mbeVEvFdJyvcFGIbqxvO
	 tTU49D1OMfp7OM4dcx0IE44goIVtruuB8xs4l/c/VlWfAGkvR/6RxPIA7IKjjwJ2+I+bF
	 5DN0O0ub1TTjVqCe6R+Nfk9vssgWIFrbFFspHrdISs+mInHKnB4oJhDOOmki6P6MbRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=Sk+O8B3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.19
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013019.outbound.protection.outlook.com [52.101.83.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A0606A69C
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4A0606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=Sk+O8B3u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3ilxvWNi19XJ+ZkTm0W8bwOvrOboFqEufd0o1Zd2S1/qHDEANXCiJG5/EBd+vhtUcjQ+U+RSpdJX50KlhfFX+7UoVOiI3TnixrOrmpG7xydMCtZfqQJBG2Fk6JuJ0K/7+mjnQzSdGYCxf1y95mh8A0l1dPNUeHxw6x9RiJueqvweYdkevqLcpZnIKnA4KHrlsGPC6gQHK9VlqhW27jIWK+GCVbb0D+KdlMl5Vr0aZQ1n2er9wfOqTbTf98jKRydBcHD5dwyXM0zbsQHjw4dwpEpN8lMbJbGk/WNpU4OSq8OHHLBfn+KTmrN5AwUXBhYqlgqgb/DdHyNPT/yGQmJMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XO8XouhuPLDN0pKmcFZtc4EkH9sThTfUCFESz/RjBv8=;
 b=eyZQ2Fvypwf3HoZqgbSZ0oL8YVmfAG9DCQ7IZdzbocNWuQgiKCPFcMuJzduDa90F9fgejdo1qRT2P25xpYIFMN3etXRyCCMvyxW7ZDfd0ImQwRRJtSkcBag0I42bIqF+Tc7iep9DqJr/Y2l5D6eoX9pBsavRb1ArctdagZFWzoCIdXYJQHkmQFTPxARF8YNNwkPDcf1386dJa/dHOnNgrg4YKlRso2gs+nl3tM9EC72DomAwXAglcdswiHdxybLEJO5jrrk2jVfMBZkfjbVWbM5KtBYCvfrvutchRyP5OIigv0ei4/gyFsVP0qi0jxyK71dwj8COFIUxodozhI3Wjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XO8XouhuPLDN0pKmcFZtc4EkH9sThTfUCFESz/RjBv8=;
 b=Sk+O8B3usZgD7ph0up7IRLnf+hsHoUfiXaBFiDJyGa26tRgKEinhqrYhHiICwQjnO+JyPSj8AaCxMMDS/fbAovOZTUWz7tXcr/6unuqupbaddl7cup7DYMyIrdEWyVKJP/5/NCQ4jkvFZyGxk8QBWhWhtVvlBwcjP13HXCjnKm8kqTeju1xSP78kuv/YZoOK2FiJ4Ao67QDAU+HDgvpECD8cPSGMrzWEX4FgUWWx8NUcF0hF/oPoIVQ7AjVGZsdLsAJMIWjbPRRUUu/368PQy4k/Nzz3EgXhQDW9sCds4+NpeACJtD2b30bJ/BcGDD8KYLw1JOtQHx/wLvoddkEQ6Q==
Received: from DUZPR01CA0128.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::21) by PA1PR10MB8330.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:44d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:37:16 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:4bc:cafe::3f) by DUZPR01CA0128.outlook.office365.com
 (2603:10a6:10:4bc::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 11:37:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 11:37:15 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:36:53 +0100
Received: from SI-C-011FT.fritz.box (10.142.205.55) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:36:53 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>, "Ponomariov Pavel (XC-CP/ESD2)"
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for locking
Date: Tue, 22 Dec 2026 12:35:24 +0100
Message-ID: <20261222113524.4012099-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|PA1PR10MB8330:EE_
X-MS-Office365-Filtering-Correlation-Id: c9a37eb1-3484-45ba-dab4-08df601fedc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|10067099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	k8C8CFhMdDD6ncuCbCH9y61XA/4Uwqci2hcJYvhSU6mjTylepUJJSmS8ZBpcRQMFknL6V1Rv2MFEpFOfGjkFrT51pkm5EXfbQ5euzK4rs2I5I4vc4X7Ulww83s/zN2AAvydLNI4cYmzGv8Z2tsiSY3U1c6b9IH4WG8iq/w//4hZkKh8DWhkxrM+iEJyYFmV712mX+pP539cjesXsVw0BW9ORGgBfSgAkglLyFfdeqvYsJuXi+h12fE39krMBwRSmYlthUq8LNnELCH1srD+f9U/zmy1wKH/U6Ov9cANUHQeKQBAL7bW9UtRKV575VQuzPgY1eja0Gsy331HCJx5uIyvrGgyvK6uqnfLbtS+svPaEIt2WdnClfV2uL/NBZzLQDxmuCQAhecGowt8pg7CjYAyeX+sgc4Mze4limpj9npcaExtfDM7OEMxkdjWJogyvjdeh4xohFCyfbDYlnd619YCJXmurZOVqf6aBB0LOq2jinP/rs/mdlGlTSsOZBi3MF1DZSbwFkFg0BEYjb6aHzt9esKZmVECmeWAw0I2KJErU6lrYPvonrSZGNHERxxtyRw9y1OgU/BcW9xWPDRbJgHQmwm7NqFEr9tmx6D8/BpSX8Ig0piwlWrUc2VD5ZDwPGGTFOsuhCtnsBE963ToS4ECtYRLiSdfJ8nKrPEQ2GJqPH8Ybss/sl1iMJiJCij0WPRrE02XTrAGVuVWtC2zuQg==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	w3ciJsNspHASUSRwlqERMSTUjcKjD3kWY68V94s0HRWR//GRoZxcahTeezqmQk9yxVObCIJtpoeuF53QduiB3avywcwZyx/jGyqBCXQB836AC0JQL961dY507uBPbUvPqQd9mJm0HbAAQqf12neleGdj0mCE/3HRvQs8ybNUI7Td+MhpdYMLb1lOJ1WBl//yVsl1sXi5C7L9MQpkUbbqw0f3tVDnw5TApCs/n2OVyb1w8NKN9NMxUKulIwdLr8Q5iBkDSqNss8wvQz3kg49t00XTPIb//BHhEw8TMbMDTtUTTsyUo/9o6ypQ45hbSRPclBPilh5wq8LBjX+RbaDXwsH+pgyBChE1Vis+73yKQwRQPo4qlZsO6MwxvAq9ikf4ToPwbgDh/j7c6UuKJFiMgrgUTAj+gGpvwGRHzwxaxyUOH7FAlsnZKgXI93bbqr4p
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:37:15.8415
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9a37eb1-3484-45ba-dab4-08df601fedc6
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8330

Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
wrapper. This simplifies locking and ensures that mutex is automatically
unlocked when exiting the scope, including on early returns.

Compiled with arm-linux-gnueabihf-gcc 13.3.0 (ARM 32) and gcc 12.4.0 (x86)
Tested on BBB with an APDS9960 sensor attached.

The driver loaded, probed, and executed cleanly without any locking
regressions.

Signed-off-by: Ponomariov Pavel (XC-CP/ESD2) <Pavel.Ponomariov@de.bosch.com>
---
Changes in v4:
 - Replace scoped_guard() with guard() in appropriate scopes.

Changes in v3:
  - Replace break-based control flow with early returns in
    apds9960_set_it_time(), apds9960_set_pxs_gain(),
    and apds9960_set_als_gain().
  - Simplify apds9960_set_power_state() by removing redundant ret = 0
    initialization.


 drivers/iio/light/apds9960.c | 95 +++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 45 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index afe520de60e2..9dc67048a85b 100644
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
@@ -542,9 +544,10 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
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
@@ -554,10 +557,11 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
 		default:
 			ret = -EINVAL;
 		}
-		mutex_unlock(&data->lock);
 		break;
-	case IIO_CHAN_INFO_SCALE:
-		mutex_lock(&data->lock);
+	}
+	case IIO_CHAN_INFO_SCALE: {
+		guard(mutex)(&data->lock);
+
 		switch (chan->type) {
 		case IIO_PROXIMITY:
 			*val = apds9960_pxs_gain_map[data->pxs_gain];
@@ -570,15 +574,16 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
 		default:
 			ret = -EINVAL;
 		}
-		mutex_unlock(&data->lock);
 		break;
-	case IIO_CHAN_INFO_CALIBBIAS:
-		mutex_lock(&data->lock);
+	}
+	case IIO_CHAN_INFO_CALIBBIAS: {
+		guard(mutex)(&data->lock);
+
 		*val = data->calibbias[chan->channel];
 		ret = IIO_VAL_INT;
-		mutex_unlock(&data->lock);
 		break;
 	}
+	}
 
 	return ret;
 };
@@ -813,7 +818,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -829,7 +835,6 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 
 err_read:
 	data->gesture_mode_running = 0;
-	mutex_unlock(&data->lock);
 }
 
 static irqreturn_t apds9960_interrupt_handler(int irq, void *private)
-- 
2.43.0

