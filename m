Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953407;
	b=rza6wCEaOzM9xQZH6kzGgJWGcnMN/Irr7sEF9Nfw3b/3ZibK+R7hynPX8T3urhQtejSM
	 MlwvSU6DtM4Mul/IvuNj6+NuJlLXcc1oQwaHEmcQe4JsH9Xy8o0fojlvY4nVxK4iErpRi
	 lydk6Hnzb5ViSm8Qv4i4RP0JYiaZjOuL0CPQ49dZv0aKtvwBZY6S7OEkmeT06XBPILKsT
	 T/T8GdAWWnfua13534AqLlzPYhgDTTrcGBH/sXR1XuDwYDBmylIl78uZs+Nhxhw6sLW9r
	 nDK0CWjkFWZfnihbLNyFizm/BPnhaSDXugDTNrLAuuWEMJw3AOKwx1TH0DlxPaqG3XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953407;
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
	bh=B0qn3rGviNnLdgaMljrZ8IAh1YFSMnn5L8r4097PzlE=;
	b=olxAujMPegRSqS710U3CyZKOP7m6U5MEojEwAfY2nX3zB1+8rlK8L+RbmgGP8FSuH9rp
	 j4aT82Kpzka5ndDUNCtCgC3GVcOcfEIGaoB25T4LhnF45gkTDjn3+FGCWbbcQjf9J5Y4J
	 BV4FktNm+zudbeKUn+Yj8JpO1gGF8eCtBExgODqNP+HUO+c31vxEciWkJKFGygjR6E0CA
	 vi9GPclxYQzKS5DBisgcmZpGijl3sOGbNTu34ZYKlwoow6ZNcuW00jju9cEotYumuOTm+
	 z1TNPKYVYWxQbqqjV4C43ITUL6s71uE29FYq8OFo4tAkAwFYivXxwWuOJw2cEyM4cRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=kTmbRcpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013000.outbound.protection.outlook.com [52.101.72.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277B1606A334
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=kTmbRcpK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M3nddlhlnqTMa9V0Uv6bnJ20QVfEcUFltfjviT4/u1NQL2RhpQ5JhzJtcZ0E2c+YYi8spx3ThqrMd9qUvMStO2pNYj6nW38isdFdFgNjz5JcqLtEKVRgt7ZHwDlxY4aDfbFNd12nAjkJqJwaNz12VTzmFfYZMkt1+4WvMP7YbykJS0ktN1o2C4uCo48SYgjyWp6FnsCjj7ZX2S/e9BMukH+xFNSr1KNBcXz37KoJBR3vNwNvX/tLS9n4jlDhskHTh9On7KphxUQxGsIL5uohbF30eaYnpfuCnkizABqUJo46izjHlYVW2/6o3l4Sbrl2EbCrr4DvVEoYHCn/KBGNAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B0qn3rGviNnLdgaMljrZ8IAh1YFSMnn5L8r4097PzlE=;
 b=vbHDZQNSp5zCnLUz0twX069DPkEQj0x6gn1qMdev0NQi2fX5KeCHT9kuzK2tUBCPBSKjU6G58N3C41MzYmjiFHc1NlpSfbfeVG+qLoCuR636k78aPNrh+QKpuOFRISvOWWr/5po3OrPWWq0Bi/NXcf+gihy64+IQdHUpAiZ2mDTSkM/6Ah/Q07DBGkvhJTm6bUX5/5pBYp4iDWYULs+y4XLSjD93RNDDMlgD0QR3BnazcP+60PaMstoBS9OfBGepiuysGefqF845Q5YAfvAPeiqgF8Ra280OzzytkrB9R8yIqtsTM0HlgodDULSesMnrm4qX1okdz5U85nVTds56Bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B0qn3rGviNnLdgaMljrZ8IAh1YFSMnn5L8r4097PzlE=;
 b=kTmbRcpKba/w7mjherV93mY3DzJxA9DWBTi4ITu9Uu0zK5kK0u4H+zomF0Cs8Dr7BmAPfXE6H0fRjMohsHD07MdqKyobT4cZTiKy1T+DHkgYVGJKffLuRGa4G5oGcoRjqCOjchKSlk9RPEVjcGp9gZdPobzXM6Qhi/hNjvVK/v2Hpei4FH2VUJMqCoMlvirIu3DY1K1J6FAW15WQdPNy0Nxq7M8YEM2IfXZtz/VERryGuAG9GugvdyN5wa0yGGt2m44cFbggOXKmMg+BwJVTyuFa1eH+IWD4qBR0MN9L5QJdiXLswMxHJ+MQRgd/lMU8ZXa3JGljcJBf3OMZgVuyeQ==
Received: from AS4P191CA0004.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:5d5::10)
 by BR0PR10MB544799.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:2c8:66::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 15:30:02 +0000
Received: from CPH1EPF0000051D.eurprd04.prod.outlook.com
 (2603:10a6:20b:5d5:cafe::83) by AS4P191CA0004.outlook.office365.com
 (2603:10a6:20b:5d5::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 15:29:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 CPH1EPF0000051D.mail.protection.outlook.com (10.167.241.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 15:29:39 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 16:29:38 +0100
Received: from SI-C-011FT.fritz.box (10.142.205.55) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 16:29:38 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: <crofts@kernel.org>
CC: <Pavel.Ponomariov@de.bosch.com>, <andy@kernel.org>,
	<dlechner@baylibre.com>, <jic23@kernel.org>, <linux-iio@vger.kernel.org>,
	<nuno.sa@analog.com>
Subject: Re: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for locking
Date: Tue, 22 Dec 2026 16:29:08 +0100
Message-ID: <20261222152908.148824-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5da73ebc-4b4a-413d-8df5-c56a225f5884@kernel.org>
References: <5da73ebc-4b4a-413d-8df5-c56a225f5884@kernel.org>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051D:EE_|BR0PR10MB544799:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d978c73-7479-4b34-9dfc-08df604064b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|18002099003|22082099003|261028144727099003|10067099003|261022105027099003|261026140227099003|261102123227099003|56012099006|261021121427099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9Mtdb2PDBEzbp3UwIhGKeXhOGz3R34wakRRLgX7C2TC9Ds97/4b+wDkO5hig3lR3SlNtkUHKnLcfjFw4myrRRO9eIOklCHeX1Hgj93h2QdIHVkaCkK7doFV312u3r2E0lR+J+5Ui94xijhVQJ5+5hNsedXpAdGD8LMoN0b0Fe1kYDLpg0GJlQXKb6wgDRFqeQE/YFfTYCb/rKmmg+VjvqGOXdoyvjj5NRa1KPKG97BmTr1Kp9P+cqd9HsQJrp/xw1dxSXneiCqIC0Lmt210Bd4AdFcr2954ODlWeMeszEOocTICS3/UhOec3QNX+FOSc5s1MQyIRS6eJnO4IA6rldT6vCPBQsKMN2lXc3egW+6Bl2XVAk0MFxYp5Giq/OWMPj+694LBjfEzw9AMd6UPHO1/tm4e1L3W/Q7+4Z+oC5zOFmanGFWdVHnEDP1Prf2hoY5AX3O1m+o70SY0xQzzs6GpMBaJfGproKn6lIz/JXeappEWaLXP5vXR04bF4YfZDPbZyPAYzN49E8+Svt/JIrlNGz8/EtFhzGhzUhVJR57CJCDziLedqqeRI97Jdp158rxaUUKtJCZzG/vW37aPVHPWTRvcFhG0e//pQTtrlbIsyu1PzRXYLwad/2Q2rMXhN9T6PlUmTb945ocjw3sdljWuAuHKw9r5jQvVypIeKY7lvkyuBu3Ps7Kn1NCgFBvKPya4hL/be+TuYt92G1E3ReA==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8S+SB1UoFepnp5uH23AmzwR7RcECSCQ02/U/PKm5tDlAtC7rSGMr6j9anmgCejECl5v0opnojc/e24zus6chiBj9LDOaN2evHEf6pFy2/X2IPNMcSbuervcebQzZmbcUG1tXLK4If7n3bSkjdTPZdwW0y9P9ZWxUFfTNiUYAbif6fwNg9VSVm45wPmQGIO0ALznwrgqG/oqx7LVRYKrI48XGCgNjAy1BP+IVi6siSUSJ355KY/kcyZMIYpcw+FTFh8OL5tfCUWFtu4X41vUiOOheUYqRPvVCnS9baRiXg0oWR4aT1y3Or9rYdAPub2/SQyLHB+3G0cQNr0gWKkZwYYIpOoRK84hZlPeD3MkKhoSPMfW5a4BMzsmTY6hBw/wzhHs1i2ymwrlkMiP9X6XMWRFdi2IN8pqHwcAJHXAtoXiZNyc8EPB2kBOeGm3zEKj4
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:29:39.2616
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d978c73-7479-4b34-9dfc-08df604064b1
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR10MB544799

Hi Joshua,

Should I insert a blank line only in apds9960_set_als_gain functtion or in
other functions as well ?


 static int apds9960_set_it_time(struct apds9960_data *data, int val2)
 {
-   int ret = -EINVAL;
+   int ret;
    int idx;

    for (idx = 0; idx < ARRAY_SIZE(apds9960_int_time); idx++) {
        if (apds9960_int_time[idx][0] == val2) {
-           mutex_lock(&data->lock);
+           guard(mutex)(&data->lock);
+
            ret = regmap_write(data->regmap, APDS9960_REG_ATIME,
-                        apds9960_int_time[idx][1]);
-           if (!ret)
-               data->als_adc_int_us = val2;
-           mutex_unlock(&data->lock);
-           break;
+                      apds9960_int_time[idx][1]);
+           if (ret)
+               return ret;
+
+           data->als_adc_int_us = val2;

            Should I also add blank line here as well ?

+           return 0;
        }
    }

-   return ret;
+   return -EINVAL;
 }

 static int apds9960_set_pxs_gain(struct apds9960_data *data, int val)
 {
-   int ret = -EINVAL;
+   int ret;
    int idx;

    for (idx = 0; idx < ARRAY_SIZE(apds9960_pxs_gain_map); idx++) {
        if (apds9960_pxs_gain_map[idx] == val) {
+           guard(mutex)(&data->lock);
+
            /* pxs + gesture gains are mirrored */
-           mutex_lock(&data->lock);
            ret = regmap_update_bits(data->regmap,
                APDS9960_REG_CONTROL,
                APDS9960_REG_CONTROL_PGAIN_MASK,
                idx << APDS9960_REG_CONTROL_PGAIN_MASK_SHIFT);
-           if (ret) {
-               mutex_unlock(&data->lock);
-               break;
-           }
+           if (ret)
+               return ret;

            ret = regmap_update_bits(data->regmap,
                APDS9960_REG_GCONF_2,
                APDS9960_REG_GCONF_2_GGAIN_MASK,
                idx << APDS9960_REG_GCONF_2_GGAIN_MASK_SHIFT);
-           if (!ret)
-               data->pxs_gain = idx;
-           mutex_unlock(&data->lock);
-           break;
+           if (ret)
+               return ret;
+
+           data->pxs_gain = idx;

            Should I also add blank line here as well ?

+           return 0;
        }
    }

-   return ret;
+   return -EINVAL;
 }

---
Kind regards,
Pavel Ponomariov
