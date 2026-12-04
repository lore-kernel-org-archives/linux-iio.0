Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386527;
	b=W9guUu4irKVvZQL9uRB9UocYZnRqjm4dZ4TnryNwtuX1ugtT6oxy9FZWtmKOwn6NXQaC
	 1HB4P0RJI4T5Ap1Ryog/clWKdcR2xfVjV3dWFElN9InHjnUbS9kcTmtUsPeopRxFVh2k8
	 QT47JbwokVWktHHs9hp6zK+JULH9EI8wcY2f7RBWk6qWSew6x9nKP02vO8qf4pTPHq/AD
	 edV2aGIsbv376brycnnOL8lMTZdJ+D/QnZ/S7bNUYF0Kw34QxESoTIS2fPaYelinH/hBp
	 nMte2xUtCtpANi1yLLiXcvnixEnvomcKluKwPPnSsvidoka42pVdUS2PeimvC2FWXlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386527;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=ED6VyMFNPh66gaGYYfzvvg/9RI09t3OqW8I63fwFEDg=;
	b=g+UNMPG8neY0Sjzm+bk2CNY4LIXbecN64/YwpwZwFQ4viy62IVjrCaehVOcoV1nrJ/B+
	 tD1HNrVdjT4ZSYQ20IxaTOkawhnwQQb63PAzzuQLm1bHwVKSNgGmhtookuXHkZSs8Chgj
	 A2Jgl3ACcsA0+yEjCKFegTBt9Xpmqgg5fmEigvSS7ZFZDs6ybQnQgmE4dWfuo2QbtxZIA
	 X9rVxA/ZF/pcFdFKmkikH+ulTjgpTYUOEKL1E48us/o3rG9gDCDvc7LHDAtsdXljxCFdw
	 MGJ2C2HvlNIG42/RcjDc9rDi2fxmvJnm6dDbfOgeFtY5MpvB/JfmEhrNAmeQ6oXx4Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=WwahYcNK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.32
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013032.outbound.protection.outlook.com [40.107.162.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC108606A322;
	Fri,  4 Dec 2026 12:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC108606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=WwahYcNK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qtfLgxqktCFlM7tE8KQGzB7ur5mqVEj+MFTijLVpAGmi/6LzXdBxU+OWM8299hUbyphfDDd3rAD/2kGL6T5FjIjJIIe+AJotfCANsLKfnwi/ngNDBrgzahuNXxZ+2gjywYjUE/sg2rLIpyo4H8+Kdg7pdMwSdqj6sVvVSUU96Ka4fhVR8JrmjnstCmI9VhoHE/mkfFcOvUcg7fbUoC2jq/DasJvj5itK42pmAoOThSwE1a4GM5YXcafLGebI+9fOlYcyfTL/dD+rNCaEQ/EKnPzGakITLFcbqBr7zapB1u7QoTaIuk6BSOarro+eOVR3Q8Q8JK2mejpsVC7zt/BnrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ED6VyMFNPh66gaGYYfzvvg/9RI09t3OqW8I63fwFEDg=;
 b=BaIAogv5INipy58Ufx0xsEAaYm8Qk0IPymFps9OGBdidOtq0A7Uk6NyuMVZxUYhnq5Bsv5A1m7848H1bg8lpixSy9rZJ7amAAiDVnppDt4Sxnv1zMih66ZFkU95+iq5rRmm9qAbqyLVH26wIAMeJuE9nrSHGzIJe4rHUhEUcEgBAAE1V9uPsUeCP3ioj+atyq9UElrrZZeesGb3pGQ16jmKc0nR+t0CDZjdj2TMryLxpWWPjX9GYJO+XQGFOi/QGvlCzhJaa32dFJ47xZE+T2y7vFM6AFFhuHwo3eexac7EdZBWODQwyqzIAyYNMmSS+fi80NycsOTJSRwC4N44tlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=dimonoff.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ED6VyMFNPh66gaGYYfzvvg/9RI09t3OqW8I63fwFEDg=;
 b=WwahYcNKdimNOPoDvk8EpT406VW9e7nZnKoxZxORei5On/Xutt24AzSYmWISeZp2qSDlce40xahE2W/nQH5P0JuqZE+T4z3RFAzxbHMXbaXCL8bLKZyxgiNrMcQzm/wHRuEwgdsERYqLKLiUEaVtHFe7/eqnA/vWD0KWf8d8pTE=
Received: from AM9P192CA0008.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::13)
 by PA1PR02MB11053.eurprd02.prod.outlook.com (2603:10a6:102:48c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:15:22 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:20b:21d:cafe::3d) by AM9P192CA0008.outlook.office365.com
 (2603:10a6:20b:21d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 12:15:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 12:15:20 +0000
Received: from pc50632-2232.se.axis.com (10.4.0.13) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 4 Dec
 2026 13:15:18 +0100
From: Rickard Andersson <rickard.andersson@axis.com>
To: <hvilleneuve@dimonoff.com>, <jic23@kernel.org>, <dlechner@baylibre.com>,
	<nuno.sa@analog.com>, <andy@kernel.org>, <linux-iio@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <rickard.andersson@axis.com>, <kernel@axis.com>, Joshua Crofts
	<crofts@kernel.org>
Subject: [PATCH v2 1/3] iio: adc: ti-ads7924: Wait after hardware reset
Date: Fri, 4 Dec 2026 13:14:56 +0100
Message-ID: <20261204121458.744588-2-rickard.andersson@axis.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204121458.744588-1-rickard.andersson@axis.com>
References: <20261204121458.744588-1-rickard.andersson@axis.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|PA1PR02MB11053:EE_
X-MS-Office365-Filtering-Correlation-Id: b8f08735-da18-474c-7d09-08df5200440b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|261026121527099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261028144727099003|18092099006|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	7vlCxmj/O6Tnao9Kx2KH7cgbWB8Ee4iH/3zLnkkFWxVSM2SLNnhjUsecwkzIBKb077JzsTVXAA85FsEM846bjZ2EXPnNhPfDOFThfLGasXCP74i2y0JHQQvruvDYap93TWiEagAyHb85llAxELT2E0w5FYJTgoEo0A089Xa8CUPJexvbB4S/1ntZbSDOMglRHWQfK7FBFIXtILEKDkDPWj2nwKE5CUbdEwnyPvDPZCRM9adSqo90INnUdf5WAYyD0tDumx67pCsf3MWtMuk/uQMty+z9UsB8hnxhSeq92xEI7yS9vDnjH2fCuftDyWn5i0RsWZlk2hzgt3uWUfmVMXYisNPi2BL+BIWFO1tjSCaT7GuZgb/DAlMgAwSiRgBa6CPGm17UltIB6tlZS2zqHC6x66j6Yi74QlZfW/9KC1CIW9R3Tv+91+ypw3FtIdIUUJ25w+8SmLAGsIngg5EP/+lXKwPUUzgSa6pkr63sWF6bcnjwbCFbirF54Ui8dhwFgY7/sYEn1FLrWe0UgDMR7hrbowYA6hPflj0H1n6BW2A+R4BTDVtFbjDtoAorpK9baxhDwMyNlp8t4jEpv9lY35wFyi3BctGd6ttUgledNryDVwd1R5ZiZdKmbKoIR3HKs8H/4NqXctSq1xgkaPfS5DOgqjfJWzCcy10fw56/gbSh53CPdnbaVjvFXT7df1XTXjj0Au+8TFEtCuw0Qa2DQg==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261028144727099003)(18092099006)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	36y1noRC/P0ucr7LhgcgJI2SZdOlR+M9QWSogr3WzKPfVb+1nX7I8Y4TkA8t1Klr5+W682AXAojeNoMplLw3XhWm2RptK9LGz+NvVyOkYA6lEqGF2nudX+k1MkIxitE/2i0tZyJIPysbm+Upk7OeEkSNE+ec6qF62/e50agT1DuGLA4XBXOkeEd5YvhpdKEbDiztslb/gREM6bXLCgqNWw3rdleAWEiqqqlWYJtnxp0IByVjny5l4RB9xFkhGWA2MMmuSCKtwKy0f5FlkaNGgNv3I2TWUJNtXN0aPMJumrPKcYlVACtolcasg7QLQWjNbw+WwoGeLoSaWSyKq0jrwcCfNSwI3jfRqsPdv4DapID3f1jnVLBrTYiUbGKP5w1G+YQ7c4iA0115rookZU0PN0gFwyWp0324uMEYzFp0iemz4WGLMwrIVtxv05b16ksz
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:15:20.4810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8f08735-da18-474c-7d09-08df5200440b
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR02MB11053

From: Rickard x Andersson <rickard.andersson@axis.com>

After the reset GPIO is deasserted, ads7924_reset() returns and the
driver immediately writes MODECNTRL. On a board where the reset line
is on an I2C GPIO expander (TCA6424), this first write fails:

  ads7924 2-0049: failed to set awake mode (-EIO)
  ads7924 2-0049: error -EIO: failed to set conversion mode

The device responds normally on the bus some time later. The
datasheet does not specify a startup time after reset, so wait
10 ms before the first register access.

Fixes: 4d82b2f98a25 ("iio: adc: ti-ads7924: add Texas Instruments ADS7924 driver")
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
---
 drivers/iio/adc/ti-ads7924.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ti-ads7924.c b/drivers/iio/adc/ti-ads7924.c
index ff30a52d2850..7b3fcfb98ae2 100644
--- a/drivers/iio/adc/ti-ads7924.c
+++ b/drivers/iio/adc/ti-ads7924.c
@@ -327,6 +327,11 @@ static int ads7924_reset(struct iio_dev *indio_dev)
 		/* Educated guess: assert time not specified in datasheet... */
 		mdelay(100);
 		gpiod_set_value(data->reset_gpio, 0); /* Deassert. */
+		/*
+		 * Startup time after reset is not specified in the datasheet.
+		 * Need to wait before the first register access on some systems.
+		 */
+		fsleep(10 * USEC_PER_MSEC);
 		return 0;
 	}
 
-- 
2.43.0

