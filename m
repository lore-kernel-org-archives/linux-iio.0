Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798583819;
	b=heVa6vKefl+vbzTOAvkEKXQcpAbggYAZseBsPaGH2Wd2sRwzTx+6MIkuB4Sk5zrVvQHV
	 nbN1S2CpHjkNAEfrUPdNAzEj56SoUd7pJ9uqHY1WvCa4PatU3P9VCiyy8TEGxTn0e1Jdh
	 CU3HD9uq7ev/egI6ejzHVgLJyQnQaVeAplEEq7pUBfNKncrK7SbCUvDggPS6wPWQj68AD
	 wUFKoBGwK5M3E+wfFqAP1E5E9AR7tMIyERbGGMI9cFfJnlkjPiyeE7Fa65StbFbrs7HFK
	 8ebogNYGIj4sK6mXCuwpZSFBIM6x/rFZIiOAFQMZh4J+6Q1tRGDv+l36/bHryYBa28A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583819;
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
	bh=3dXtWWAlWyd+7dmcgkimFQIof03Jyja2pXG+NO1v594=;
	b=wP5aiHoMUYMZgaep7VTc9/MKccXHAcdLGc04jheeT0fMj1PyjvOxDKhkSrQwCfKcuFzn
	 jD6jI9cgXi4zUX3ItgogmtBXV1XOXoxaYC/vkwNbkZPxt85GlozmLL7lb3pYu8c4OeU0k
	 j2VnFri0MlfJW6cgc69EGbE7ZY7Z9Wwuvem8hy65S/ve1hNVcgQMPVkt1o3vDO965kuLp
	 iz2e6RResLEj3cIan19zS0XmIXlj/jHEdrY9LA3hjdETw+VMP6Q207WiCkJucDwYLvN3C
	 hDlcBIKTShp1GRdJ9tgxeSNEUcLo3KNAL4gSozCbUHwVkBqJRkWK0ibMXNP2h9Z665g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=Ki+CLgdl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013023.outbound.protection.outlook.com [52.101.72.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FC4606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 22:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=Ki+CLgdl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+an1Mc1bpwniyj8sitPthqiZ926wgK54QYiKAQc4J5NNU6v7AXzrD1mMY8Z3wkon23I3oGXq2G98N70Hd1deaYJs8L6nHv0PVuBfg+ZwZYj/tmz2CjVRsH2RW0lUAkbPj8ce+BwLopnKurCCP5tk/H5R9mMYnVakJXyfuwl9yK7aWdT6NJiaRVi2++kh2pmTgTkhLk8EEJmOHy/IOAXiEJlz3GcP/nBjBX/4qYvuzHYWX3Ac6UAUuBeAkjAXm+HwAkJ/GAjdtGnJ3l2OE4usBVEzo2vmGNBXG4h4oS2MkhnVt3+2/CDF0G4z5rpL6SBbSpdPs0waASUGK2hUrDZxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3dXtWWAlWyd+7dmcgkimFQIof03Jyja2pXG+NO1v594=;
 b=AA6ZeaPceSXXS46ItBQDyDHE1l56ngEOGJEPVrGCHekruciNQeKn1/1rmFJ2IM6V3R9tgxGiHOn9gihXlmvFthgoekH1TJCsjS+dNg3M4H7lNLNmE3OQK5zpAz3EZkP3TiDUalXKKlYfgfCxdAwdI3/cTzmBUwmkTh/PiesHhxSXypG94RaOWj9iA4qfzElYskQBTh+9C7oMVYDJ4eK4ty7s6AZB+NM9KVVTtlZk5qONBAwKNUj7c7Dcv6v9qA80cLMb1DnCVI40lE+3nYnnVrHCT2k5JZS9rhAoPKJnlH6pAIFhG/CFUyo/T0GLKGthpIJpH0m7gRWz+AgJ3sgnsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3dXtWWAlWyd+7dmcgkimFQIof03Jyja2pXG+NO1v594=;
 b=Ki+CLgdlI0nCKYSUL3ojj6wEn845jahWPnBYj/EEQf3liy4Sinoa4NlfBlmZQRckZmGaaPcFXKtv/E5xqgAC23NMAVrxDn+c0aK9XiHdUOTgpRUkU8s5xjUSfKdC/JI6Z47OFoi3xZGW+q3dKoovWFyA/AG7kdPHvybx72mjxsQQhqLImSz3AaeGhQ334O2xk87V4cCxOzWc3GIqhtQ1gxF8Gaftg4vVv6xfvYN5s8guLmEgc3KO6qjmjg3Tedjy3F86rTDZJ9rse2KuE+WIlOUaHnWSMZM5y9G2i5Ar4mJoLSjX7qJBpCLC99TFMrYsSyNzMWP9k23dH5qQuvgM0Q==
Received: from PR3P191CA0008.EURP191.PROD.OUTLOOK.COM (2603:10a6:102:54::13)
 by GV2PR10MB815379.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:3ba::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 22:36:54 +0000
Received: from ZR1PEPF0000E6BC.eurprd07.prod.outlook.com
 (2603:10a6:102:54:cafe::5a) by PR3P191CA0008.outlook.office365.com
 (2603:10a6:102:54::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 22:36:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 ZR1PEPF0000E6BC.mail.protection.outlook.com (10.167.241.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 22:36:54 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 23:36:54 +0100
Received: from SI-C-011FT.fritz.box (10.142.171.124) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 23:36:53 +0100
From: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
To: <jic23@kernel.org>
CC: <andy@kernel.org>, <dlechner@baylibre.com>, <crofts@kernel.org>,
	<linux-iio@vger.kernel.org>, <nuno.sa@analog.com>, Ponomariov Pavel
	<Pavel.Ponomariov@de.bosch.com>
Subject: [PATCH v8] iio: light: apds9960: Use modern guard wrappers for locking
Date: Tue, 29 Dec 2026 23:32:30 +0100
Message-ID: <20261229223230.1649892-1-Pavel.Ponomariov@de.bosch.com>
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
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6BC:EE_|GV2PR10MB815379:EE_
X-MS-Office365-Filtering-Correlation-Id: bbab324b-2903-472f-38fc-08df65fc3d46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|261223233116899003|82310400026|1800799024|18002099003|261102123227099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261009221227099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	FNzRVLiIs9qaYqJqIbVtu0sBWrrVOq2eCL95xZn/k0nEeFZ6qniv51/kbsO8xMmtraOfvkOxOKxXlm5sVShORUULsen2fmIp6gV7Wz9lGXm2Pflq3YXgza9agQ9WPC8HJ88CiZThCnVbuY1S3BX7VJXi6xoo00wE2zfTyjQbI22TC6xyEQZjZVpG/QURGCANOqnZ0tmJGss1CtZBI2HlGxBcNDe23uEAabWXRDWoioXcRY3+nheQxUyBBqJ9lw8SCY47GAtmzT/Y5upk9l885v1os3xIfukN/yRiWJNJnW0DtEhpZ/y4+sTToF1ZZK8owVTikn+VOS/w8uyI3qzA3ExrqSFoG06o+kJtmt86gevJ1NU0v2WCPQF8d+Zjo+rAuXDxqVPXlp3QnguKrou6eCKKnlpQWtR6kEIc5AA3B0rlUNdPlSQrKPCeV1y0rat2pJ9pHNIwlY8tm0hmboVvU/ARnA3js+CSAFpLDJLA4Xak1M7RVOevdzsA14YnIZxRoXMyim/7DZYGwCo2svLdkmYLpfxBm5okRVtJRNjsPmq90U7+u5W5A3a+JVSVgLtb2BEb8Nj1S1pBjG3lub/kY6ntTIzZTARlY8R1OslxTfe/Hvjc7Aq1++72nQGh0uxPrtlHY6eKYN46N7TsioWHD46zYOxk63K2nYbiOMMtG+18RMwcTU8nksypKt9TfiDjDgdgqweI4ZA2qgiqK8pimw==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(261223233116899003)(82310400026)(1800799024)(18002099003)(261102123227099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009221227099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ymBAoEiH33GP64UCcuhl7HGI5X3oMuH3JkD8qUluVr+qC8/dZ5mHuZQ5ur+l9PGzUmnRnII4PipjUuyONwITzBPcc/ZHLnNXBJFhF8g+kwaVbul4X2PeasxUT40ERPIoxYR69dePSBfCNZ+VdwuXXi0J/qddg4b8emRJUYX2JUeajMpNCVlKkp3PYxQUTzBUTaSrSnfJqqNJXyDU/O94CKxUDzTA4eBpXueiI/8qn+ZOiNAEsUYRoUpA1RQ/ME981UF8RWowcYsoGoTKM6rWZd0lD5Z+fOF7xWHM5aiubxSERaYl8ddazmmuEQbFNcEXRkSXeE2ak8W914IgLTHm4KkUyRCGU8ICmHqfOj5cot1bpI+vfxNW32MgbUCu74AYHAC+p1QJpirQ+ZGpp0Q1RN4fZfImBVxrb/pI0SLKbAOz/pL4BPiSS9c1Cq7pe4pX
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 22:36:54.3305
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbab324b-2903-472f-38fc-08df65fc3d46
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6BC.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB815379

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

Changes in v8:
  - Rebased to jic23/testing and ugraded mutex_lock/unlock in 
	apds9960_power_on with modern guard()() macro.            (Jonathan)                       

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
 
 drivers/iio/light/apds9960.c | 155 +++++++++++++++++++----------------
 1 file changed, 84 insertions(+), 71 deletions(-)

diff --git a/drivers/iio/light/apds9960.c b/drivers/iio/light/apds9960.c
index f7d8b1b60eb2..d8619a0e0ae9 100644
--- a/drivers/iio/light/apds9960.c
+++ b/drivers/iio/light/apds9960.c
@@ -350,6 +350,7 @@ static int apds9960_set_calibbias(struct apds9960_data *data,
 		return -EINVAL;
 
 	guard(mutex)(&data->lock);
+
 	for (i = 0; i < 2; i++) {
 		if (apds9960_offset_regs[chan->channel][i] == 0)
 			break;
@@ -402,75 +403,89 @@ static const struct reg_field apds9960_reg_field_enable_pxs =
 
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
 
 static void apds9960_power_on(struct apds9960_data *data)
@@ -478,7 +493,7 @@ static void apds9960_power_on(struct apds9960_data *data)
 	struct device *dev = &data->client->dev;
 	int suspended;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
 
 	suspended = pm_runtime_suspended(dev);
 	pm_runtime_get_sync(dev);
@@ -487,8 +502,6 @@ static void apds9960_power_on(struct apds9960_data *data)
 	if (suspended)
 		usleep_range(data->als_adc_int_us,
 			     APDS9960_MAX_INT_TIME_IN_US);
-
-	mutex_unlock(&data->lock);
 }
 
 static int apds9960_read_raw(struct iio_dev *indio_dev,
@@ -524,42 +537,43 @@ static int apds9960_read_raw(struct iio_dev *indio_dev,
 		}
 		pm_runtime_put_autosuspend(&data->client->dev);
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
@@ -829,7 +843,8 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
 {
 	int ret, cnt = 0;
 
-	mutex_lock(&data->lock);
+	guard(mutex)(&data->lock);
+
 	data->gesture_mode_running = 1;
 
 	while (cnt || (cnt = apds9660_fifo_is_empty(data) > 0)) {
@@ -837,15 +852,13 @@ static void apds9960_read_gesture_fifo(struct apds9960_data *data)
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

