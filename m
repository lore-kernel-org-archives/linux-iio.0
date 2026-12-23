Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028804;
	b=n+xH3wBtaBKEhlv65QiNKvPLZWg4ttuTS5Eqq2b2aK8wM9oXnGUzq4lLgtbhAEG8UKzC
	 Fy/K6PeigPi1o4pW0zcnXfgpFbWK2qZvAUYrIMv1woKwf3sQNDfCCprRJubCz79Ktx6Lw
	 8kQtK0+kPC2Jbo/+JaWQkS8oVTFgfYCB+lsrnsoBU7P0nXhQXh+hjnaa4oRDnhjYAAO0E
	 t0cmv4HMXpIGs40+4wtMVhazgwRlf+l5+3ANtaQ2MFiV01zyEcKneTtuW2z48QvM8dXw+
	 1w+b6l8sYUupKg0RU7JGVa0nAmB25yeClmvvfg014uLKWcXkyTdflTjwk/tAOqdqyqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028804;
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
	bh=SVyrvxkLg6QvICNhctcDhT/AascI34FGd/y1n3AURxM=;
	b=KMkYoKUIkuCMgBlH1DgsCbKyr/vGnYEMrfDz1fuRelsPi8QvZnE7qU6csw6qd4qEbolH
	 dV6Ay55f5RUJodSVoKk2mzpnA5sz3aTu04WgtxBt/itxHPrh2QmuhxI9T7a/0krOSnhnr
	 lRzZdWt2JUHDK5OmNYOdz9BNuNTHd2YUzsKEXyKQRpDgWwNg2Bru84umVp5X/V5gUXiYY
	 RKpuKdPTS0YWk80Z9vhbBvBpQm1b2G+a52IPO0fulTCV/JIZI/MJhR8jFyZSkbxDTvgTU
	 QKmFwaEc+y3bohFyYkoxP4TqkIccgh6zhI4jY9RlD1RJ7tDpBBgTpXJDmnZouSZYH/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=GiNSS5Kr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.66
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011066.outbound.protection.outlook.com [52.101.70.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF944606A338
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 12:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF944606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=GiNSS5Kr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XsG2tASqxjEI9xktcmvhdpcnhZSpJwFn33QU3tTsSNQzZg+N2xaWTiSe6onGuCgXtWVboxIYQSht/asWzNKsI8G+Vl0UJ5YEq1/HnSA9SuIAz5KYv4Z3BroRDjoCAPlg1rkNHpC/yNPCd20+VedF2L4TPo1T9JILl32g3Wkflys9P4SWjDAH9dH5bcNKRgWpGKEVxVb+uepj2CmE8hRSe9hHyZ0fonU8H9DpFluX2wAbG9iuyjMojtsFbxswkmAOwp2KYvmyjWuvP/K+1Q45cVwr+asUU+RO806VI/xKbz/5KUa0OXN7JsHKFU6BqZhkyedIx8tsoDkpZX8m7F1VDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SVyrvxkLg6QvICNhctcDhT/AascI34FGd/y1n3AURxM=;
 b=HviUxgkPC5Kvpu47wYqW9tjk+j4ca7SFTcpECtwQwYn1puSqi+YtOEd+QKOx5AbT58XLZ604d5R3B1RE9vF/NKHCMeGPLhf4poHoZESl3SwUSlJTxjppblvyASEHqYL++JQxgcNoRt2OnSK2iGoQem1f6sD3ZFzAYGWdS3bvm4dmD1knLXTWj2XK8GGP3lsRN6C7llZjLpEX31kWsqO9UbtyaC788FOGZqddsPNXfxx4YfDEg4r65Id4mDe6SFqda8WGycIgyIGqNw2ciW4aJJYcGtPO81euEEvODjLKhsrF8wIKALIaDwqDHvTwCo354TXSU36jCOFZPtuXFX6xRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SVyrvxkLg6QvICNhctcDhT/AascI34FGd/y1n3AURxM=;
 b=GiNSS5Kr7mPvn7T1c2E6KeSe7TPCDOtQNXWQ+1dg7klgNpnwx4xtZyuFzty/BtEtipZ+Zesj3Omyc/K5gIy7gZ8X9/BV2QI4G+RbHFX9iYf1WpnNpNcmuwXSncUbrf9SrjeCWaVQMY1ysVH1UAf9CzX11aQK+EtS73Z1d6KSZgWP9paTjZP9IvLMYt/6yZSdy1LyhRRq5nsG8cjO5tZMa2C1Eqqxcpi6Ozk0GxCSlDBRWL5MG7jjjDNzL7idGe8CuWswBP4+gfd2tyqTxSrj518WVRJY/n/HmQeF9gcuubcRf+N5eeTeKZ6c9BKNc6CKPFDSCVwtj3ZaBXNAHnm/Tg==
Received: from MI3PEPF00008C02.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::46d)
 by AM9PR10MB4006.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1f2::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 12:26:40 +0000
Received: from MI3PEPF00008483.eurprd02.prod.outlook.com (2603:10a6:298:1::6a)
 by MI3PEPF00008C02.outlook.office365.com (2603:10a6:298:1::46d) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 12:26:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 MI3PEPF00008483.mail.protection.outlook.com (10.167.240.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 12:26:39 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 13:26:23 +0100
Received: from SI-C-011FT.fritz.box (10.142.169.160) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 13:26:22 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: <jic23@kernel.org>
CC: <Pavel.Ponomariov@de.bosch.com>, <andy@kernel.org>,
	<dlechner@baylibre.com>, <linux-iio@vger.kernel.org>, <nuno.sa@analog.com>
Subject: Re: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for locking
Date: Wed, 23 Dec 2026 13:25:52 +0100
Message-ID: <20261223122552.1767898-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222172701.322a31b4@jic23-hlaptop>
References: <20261222172701.322a31b4@jic23-hlaptop>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008483:EE_|AM9PR10MB4006:EE_
X-MS-Office365-Filtering-Correlation-Id: bfa04091-1e78-4cc1-81cb-08df60effeeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|10067099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	5zLxRWyM1sDobb4QjEDRbXAO6SwriF4e+J9R12pH8eEQAiV1IO9hk1N4e8qg4ArZKLEcbE64l/2HsMiYAe7VAE3/v5hnSaDLpRT14QGu1+VmhYBjgFIf6UmW+UJP5YvtL74n+Hxmg1ETP/6+axy9rKSO+DWaaDOL3NEi//zrxoqjjwS369KWfyNyLmXwcS5bWiUuWtupGIStAzCK2CLh5n6J0sCtCnuVtrLbClgEffMB8hbLBrv8lRr5ft6Myb0lFLNVEbw8NF2uUIfJOKJm748TaAiSfiHjFyNPiaULcOEWdh2SACBBh6W+uNOkZ5VDxXCQva8vyEuE81VVVK6qSbNpir0QJafe10s+gSedMxGLTt39G+KmjiZuRhLaqd94YQwNU7LiBWoWDFSqPaut3z2V7teJE+NSaG9gt1M9D4MytP/B39hON2v0YgHsS10j637W8VgmXu9yCsZravYXAsikM/tJKqqvQjim59j8dt+AfN9kqwdNVIQQIW3gOsUOJGa4h+9fZqz6LSjW0XajSNMEn7LJ/q8u9PZvbIcVRqTn+RFaseZJEqQp2GH7JIRIgQolK/OD5B8u6hf0G0NF7TmDIZNC30/nXspXpCUIdml0EjojjZ2vckn1EDEkYcHhlyLzO91beMzDUg02Xdewt20UrdCCe9I1cMlXWZoGzYg6U4YzojCzxLrWCb8UhSs4
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(10067099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DcTkvDXUEAYhxQryy1hFv3bQnroHyN+L4wi3Md2r54kFfl+/F0fOpbHEWJizcum+rvtEdwfMixtwnhQcmkf+mLThTwNFf9i6ikyxJU8bfXYjXik59QRXZKYiH9Gr4pSffoWSnePDjlLnxqXvMkRItzCsPQMiKiWjjxnI7MlSYFgB14VUmXcaigGgDDCDyPQolExqk9zxAt+U9FG7DcbV0/hGYNnqvC2eMDqIsuLaO5qQEnxoLRQx2HrU2iBGbapZ+XeNojOQd7tT4GHVUQfnrDOAkfqjTWaDrF6/CUBuMIKc13xqrQFQ7U+HlUfdjSRgKsNPTMTdWuEso2y9VtnB9whLyg7ogiWyZ/AzvbjfzXsdWUQHFLDvc2IBJjuubo5s78P7BJz2fMJdfNn3r3YxfhDWuiHPdTi2OQg1VFiDWeD9RB0txOop3iElaDQXhK7o
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:26:39.9318
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bfa04091-1e78-4cc1-81cb-08df60effeeb
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008483.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR10MB4006

Hi Jonathan,

I'm new here, so correct me plz if I'm wrong, but I thought that power
management issues (or potential issues) is a separate problem that would need
a separate patch. So I would prefer to focus on locking first.

Kind regards,
Pavel Ponomariov
