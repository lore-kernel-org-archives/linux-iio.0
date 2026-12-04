Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386525;
	b=q0AYtLnLDrdTk3QEKbaeJojDk8pdDIqVBw7pyqOIUHRD/izXQVzyQRZrEYLbCXjQI7RI
	 /I9iwr+BKLzOI2ouU+P6N4Ff+O2YQBNKW0O7NWkWZamLlJvxB8UauX2854gXU8nvkItvn
	 VbEpO/g07hiBEb7NHMSmYDjFmK8yzdI+cgDgQqWSMql8/9IyZZscVxhd56uq7QpO7POSx
	 EV1L6O5Gknq5n5stSeQf8N3vRz9/oi3eRbhBShyd8EVGzPoSplNO3/XxsIDZtdbWYV9oA
	 qW4TitScH3A2MjzupeWFSKCJKe2DT3UZvRcQEaGXlIvAS9RatC2GU/wpV9Ul50wnAJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=J3O4iuLhvNwujazygzmk2rZv5O+mQsNCrxwQx1Y73rA=;
	b=rDJO2GxldMBXsiQdYT2mw938j4baDxOiP7JExsFXV6NsGEfMsnRR1YYfV+aRmxwtf9Gr
	 oSQlcbCzclrR41ZQPua/g1WsUKd6SPJuD2RDJIQ/AdhPX1DcGmx5PW/EGiTnkwlb6mTUg
	 rYBqNRnqI05mCO2hUZwPhkQo/D9wEA/LH22xLAaT7qrHhCSapfwrYmHwfkW1zFN0aPtPJ
	 Ia+pVaeXdJb2w7dRvEdsj0+PItE8cbPNfJWslSmcyyy2z8nU+mTuqqi4LzmMdrs/dg/BM
	 eegSb1jju5ziHI60zM6wblR0UKjIEo3p/Ubu1RwrlAaej1ezrRDdhtx5Fli3sQhwi+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=XjdIRjut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4218606A32F;
	Fri,  4 Dec 2026 12:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4218606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=XjdIRjut
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URMQSBTU+JywbzGb2NxdLQKmmdo87gsP+A0roI+Dy2g/QIq3fM3/+bzk9nZTKQVqy+TWOcxlINlq4HCmJ1cpzMhV6pLRsTPTci7qObbg/CVLmMK7wL9vy6fJMyLWEPlRHOTYWihm12MtjLhkxatPm8FfKESk4BxoBTamCOnSHf5ybEQMuZ41oEu2ohD5K1LvxsR2eQYSe/LPG0oO4XbAtlzjfrn3xLnTETCedXxRXzwlawpyxTzv0pzvJwxcyhqsT0RGVau0jfgeu+HF9oKvMo4Nr7czSxE6LVAT+Bkih2ijOPODQpCCz/4IYWM66tbIcmLF2tkm/autwA5l981MZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J3O4iuLhvNwujazygzmk2rZv5O+mQsNCrxwQx1Y73rA=;
 b=drwrBE2lhJythqRlBtcmONL5I1YyD7wBj1eoWw1DHAEC3s8WKLmGr4tOhfQDwKJxtP6mDe15b0gWTcC69TThXOEvTw3q96+poQt56yLT1GECGENBITm+XWN1fQ5RhiKC0sJI+H8V4VRICeFWs/5S7KKFvm9F3J9tmpFIB1WwvR0vvfd359P5/PS/z5eWqPTtwTpBtHfXP6/bxOhCCR47g4FyOOWZ6VCmYcdXUv8d3ccKzz7pY6Qqar2a7GPX1ELLQEsmTBUuNi6e2ElPo7M7CEEK/xG/cJyZjDCn3whC1x0CD3WgfpX68vGM2ntF7JhlcAJY0fDKE2ZZgBNQWt9FKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J3O4iuLhvNwujazygzmk2rZv5O+mQsNCrxwQx1Y73rA=;
 b=XjdIRjutPbfiS57heV/Zs5jjRlKQ1DL39oXaaGtwDUBdC19qzFSSBn3rbVRpAji7j7Z2pleU6cG3x7KYMWubmf1We91dITHhaUbzkC4MWCgPmZnG0rCpqhg0FcOeUHnX5ksjVtHgzr6fPDwEuVECb2sIpoiGG/jpiSi8G6Qcigg=
Received: from AM9P192CA0010.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::15)
 by VI1PR02MB6271.eurprd02.prod.outlook.com (2603:10a6:800:19c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:15:19 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:20b:21d:cafe::a8) by AM9P192CA0010.outlook.office365.com
 (2603:10a6:20b:21d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:15:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:15:19 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 4 Dec
 2026 13:15:18 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>
Subject: [PATCH v2 0/3] [PATCH v2 0/3] iio: adc: ti-ads7924: Fix hardware reset
Date: Fri, 4 Dec 2026 13:14:55 +0100
Message-ID: <20261204121458.744588-1-rickard.andersson@axis.com>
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
X-ClientProxiedBy: se-mail11w.axis.com (10.20.40.11) To se-mail10w.axis.com
 (10.20.40.10)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|VI1PR02MB6271:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dc10720-9a73-473c-6de0-08df52004380
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261021121427099003|10067099003|56012099006|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	YmjDMuGSbq4ny3r2mcsoW0WeILNk8ndVL66eMfH+O+VXr/PIR9cBXSRHdb6QxLjV4McVLrSWb6IgaUShzoyLGRhx+2zEHnlCr+9cPOsgVKAg7UYhsTkdB0SUFkkt+wkVrSgggvjbuCdqycbhqeot2Wyqhnepe27gw05A1W1vlLE5ndKPWJvOBfNEAB4rmIr6orHLih20UrfK1DMySOX0CasQKqdK52kHo39I5jhjw33+ZKjWZ32E3+MSS5rbPNZMs5B34iRzgI81ckXAyraL4B6mJt7WCzvfa9CzWs7ZYlEigCF6WflIj+AvLrpgZya+8gUIpITSdLHv7eGjQPSqHdk1bMmV9KbTuf7IRHmrrC4Br/TsyYF7LkIirgLd5wWVcVB+uYis0SQshMUH3Cjr65/VqEP4AXy1DUo2Xjcwcqs9wq5iFSvaa9JFKI+6VEi+iEKpQDSeLMu0WrLC31dacNijeS4gBI+FcFVc1UShvo1f840waUrX8TEMy3xb6MaRtxxfg88UaJAG5NR7SuMmQPrnlIPhKErw68IZQmG3PzkGUsldtwNwfBPmUSzWQgtbDgdNPoM53qV0crPXqdZcn77LbGxiyiFOtJiWnmyM1YRgWHfQk9MraErXTNDUWVDJHE/+UWbnUKyO3phpmTgCO3Pc9pnGOE+jDlWCRsy7OBMvZOb3SlDBohpImYnfFuZwyJR6TjXFcDbW95T9xY+C9w==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261021121427099003)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IHiXWMrXZpJy+jNRjMY2bVLgy9X/+jAnYy9OWusILmZd9VmRBjhlk6BrJ1rx2rQdSe0cULUtrxY5ToDIfJnZ+DeCQrayiKwuEfVBuQoYOGl8vGQ4aplBsl5Nb3tguMZMLtcac5HHo2OlGJXMjQaL5ZxPRJ3xis9us6FWEiaKWQPy977lvKffXMQJK8cmdHqJNL5nS+R1MpMmBlYrR0vEDpfPLLdjK5jaMkxpcPV/GbCxOPUNvymvcNhE7CaceEcR/r2GGg/ZlCcz+DvyBzZ106iRx1MlF7X/ekso3DF55kzGB1ZWZlOg/UJ+YIvcOJB4QM/GhY3npSxtI8hyO1EQeQUcKOhATjt9gmgFt92e1AvL9DHv3OJit98gDMP9p5lYA1AGpfdc3h7DGD5m9YjO4wwI1Y5Z0nsRHjsHZnY/02v4WLXNBk9+zkdeZ11S70gS
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:15:19.5678
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dc10720-9a73-473c-6de0-08df52004380
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR02MB6271

From: Rickard x Andersson <rickard.andersson@axis.com>

Changes in v2:
- Replace "Allow sleepable GPIO for reset" with a conversion to the
  reset controller API, as suggested by Andy Shevchenko. The
  reset-gpio driver already uses the _cansleep() GPIO calls.
- Use msleep() instead of fsleep() for the 100 ms reset pulse
  (delays of 20 ms or more should use msleep()).
- Move "Wait after hardware reset" first, since it is a fix.
- Use func() notation in commit messages.
- Collect Reviewed-by from Joshua Crofts on patch 1.

Rickard x Andersson (3):
  iio: adc: ti-ads7924: Wait after hardware reset
  iio: adc: ti-ads7924: Use msleep() for reset pulse
  iio: adc: ti-ads7924: Use reset controller for hardware reset

 drivers/iio/adc/ti-ads7924.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

-- 
2.43.0

