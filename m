Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060311;
	b=VKFUe9FmgRvzyorYfLjnQaX18Sw7aU5/tdi2CvNZaUCJq1CIP/GC7KGjfvhaC0ogyjYB
	 rKBCNy1l1FTVRKO0/BaInh6wxrLk1tMB2qPyVjL5qWPDAzK/igoX+eXuD7Bhu5o6DoQnv
	 oH/uIyNqw/4SVn+ehbCm7F1fTfuzLD3YCqPsLwVaSV4r/uDJLwpYpjAcApybVcbmeivqP
	 C49+LU1QzLlU/0KmojmD6XG3bqNxKAd/LYWap9FCt7wOWiRulKY/ciztvsxQIAF2LXD5m
	 OqLqKIDLPpFBBOD5JuMldoeoWegeojR4zwNG6KAw8ccqvYn0fFeT8NXT55KvJ68mTHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060311;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ua6p01rCZT0lPl6tpsfc2AiA169K0W7MHif3FoewuhI=;
	b=VW38w1TgyLM+mFIaYSH7YHuIkQMIPJy0NiBp0AsyEZ/LMounKW7g916j3va1lE6lWYj8
	 oZrBH+XWG1859zZYV1RqXfxV4uA4Z2LXmDmsv7ridc1caZRFNuz/KC3fwtPDWJvRou93x
	 kcOwMsV+pwRAQdyGYfx1cwPQDcXFSp7xatZxFqAXvlL2fq6M1jbKAPUh4CRI5pHU2SoPU
	 WtvlEFhqhzKNB+3DdL6eD84DJLlB3mNyIB8s0wchRy2Zm1f0K809p4yFRNnNQBdO1tC04
	 73fUL1KE9OAlWq4+1q+qHe225q/v9uJ4QQyeBhrePE0Q5dLsALo02fz3zLvNEvTzMmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oxE5ZAbb;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kcIfLQII;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBDD606A69F;
	Mon, 30 Nov 2026 17:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBDD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oxE5ZAbb;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=kcIfLQII
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjQaZ2968116;
	Mon, 30 Nov 2026 12:38:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Ua6p01rCZT0lPl6tpsfc2AiA169K0W7MHif3FoewuhI=; b=oxE5ZAb
	boVPCo/iKOS3eDiuEsOgw74V+4/R1fFVlzb4d8FNTTRYUIOxHR96uf/2lok4bPE3
	cBu9/dtGVvf3y1mdCujhlBimonnoPauOaS3Zm3Ld2d7FzHvKvTyfZnTM08JjV0Dd
	xmrThura37LBp/ZXRYMjiEULdTw42AF845QChnZVMB0QFzui+ms5+XAlNwnAVj5q
	8p7Vz3QAbACb/1+cY/PU/bqBbomzzJS7pBPC7pTqcjvZ24dYgB1rfSnD3Rp67r6O
	edxPmngdj1ZbYvTjRvx22Z2upYrilRQNo2aUnQ8dw3WlWvG4Ro8ZLeUz7KsfsR9y
	MUaSiw4hnvikmBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Ua6p0
	1rCZT0lPl6tpsfc2AiA169K0W7MHif3FoewuhI=; b=kcIfLQIIGZ3Ct0kTGkaLv
	MD16S1Nex2+4Zq0TPxFZZ3WbQLB3oZa97c0P12rlR3iH1ZV92hWZfvcdicA7WK37
	oBF0iiaN8g6cUi6ZAsq64sdMUR+1YHcSdv3f0o2BD8J+dOIsh6Pd35nWyw51CCrJ
	6/uRxxGDDyLmXeK+Q/HM7Efc3kuDNGeBztoNFDDI+zzCA2pnhRgIAV1PqGRKM3hK
	XoBcyFKzwnetOspOyvneABPUWBOuhWlwMpEHDuLtv3drSJLSoTyPTco9E+fY6+Yn
	0CQkZO013C3Tl3/5euMYKs4PBMGF1u1GkzHPiFJZ9gyqW1cYYgZUzmcWeZwM/lBV
	w==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012028.outbound.protection.outlook.com [52.101.48.28])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8hvm5fn5-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:15 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/zcVY02BWIO4BtA6UMYl1MfI/kjmKmmt5QB1vWgyVNW6rNd7RZUnXowPwFZ0+Iz6w6/+4NkgaUnTapdCmj5GffmT28kFGQQBfsJBk94sFI5BVTLlCMGE12HcYDUTRslKSn6iVHW+PzrwOXjQxrYPyWUMEPAMpFO8az/tT2L1anzD8R4vcRYObfc9yfNt0Xly660Fgw/hU+LQG3QRc43Gn5PSC9e71z7HFEZ7sBY7KXo6msiYT6M7mfzG6WBKkb/Zf90N5uf/+VixAbEfMMJPlJ7DmLTIX1lF2N7TDYkn0zVKsCiOFhlSIdevPZ1WKb4YryCyz0xM6abIqX++Qpgfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ua6p01rCZT0lPl6tpsfc2AiA169K0W7MHif3FoewuhI=;
 b=kV9MlvKyuZXik1qwWfbMvZ/F7ZMaAe2W5PmaABsoisEQJ6kQ6sVzK6ObvmtqBk5QRrV9KMB1K1zwufvo4oCjWKvHYO0R9IsUnrGbyucx0X1ONGzoFAX31fHVhKkFFNfOrkSLd5yDKxUREt9ywY91Vy9cp47G3bhR7cw7VFTV9esb1PktYBsjVZ2zwj14HIc/otBhVGgdbCV2DQ9+bgRf1AgtII5A9wWke3wQkT7Aa2fqxUecqhLPHZlEcaf8+samMxGZHsHzB2hccYY1PuUvx+f02AxpVit66CCdcfoS3w5FbDrk9A6L1ca7dHU7YNt34kCqVt51t4jt418vY4fuHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:38:12 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:38:09 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:12 +0000
Subject: [PATCH 14/16] iio: frequency: ad9523: sync the dividers at the end
 of probe
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-14-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
In-Reply-To: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=928;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=HgeqIb1hQNikwwCfcZTZEaV7l+BIYBmPr4IH5UgZ2WI=;
 b=sbCC16cBlyEwC6YOA/PL/C+yYuveib+92r5QQdRE1GEhrnUsoZXmRIJDxV2GbDn2i+hMMfLuE
 sWEyJ4ZMy/zChGXDu25MLFickoE9tFPbid3KNrM4Z8vajYK2TFxQExU
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0060.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|FT1PR03MB055788:EE_
X-MS-Office365-Filtering-Correlation-Id: dbea40e8-5dd9-4e51-c36e-08df4f08b352
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 hL0eqr45JwKiY49Gp8xNLiCQZM1H+fJx0X9BQEzjvnftUlfzza7EcX9ow8stxtt742AwL8oBqfN0CZdXmg7ym0Fc3XImWZbJSDzrB2aZFixTci0IrD0p1gGoh+iVAsRlfTQpMfsLSu+Itcsp8B0/xablgx3mAe3PZS8Rb0xBBkwHvnQ9llGD+lXt6d2enSlZhCVFgZ0lvqDjH4OqqyZuhewRFGgUx76v4cJh5rfR0o5SbZ/JBqfQ4tByeSsxnxcrAU153u7bzyiFVCFSbD7+RO7JCG84dzXEKM7bAasSKlScar/2ucAia1lmR22YvW6ipB65qMsEonSuUfGxcOa3LafV2G0GtAEhK3t8G6wJ/EIQhKbtPvqf/ZUfQ+J6biYWsddDpphTV0faaeskYzCLQrgNRlpTH2lByXMFDPz3jgruIFIuZZizLHJeURdeSQcutNDyJ3UOpsPTVLKB8n7RcMlIE/MrufwwLq/rKL9CB6glnlwmknWLkTueGi2dz3+EvSi9/cybCMU5ZPJk/vWF9d+KGovWJm8eCHSW6t7K4sifc32j046bohb/mQP0P71ItTi+mc9IzdKpxJpWpDPDhMKdOtCyGCutTauJttR0sEicIFKGrPfAAtLYDFBWnmBKFn+bgjTGeLQHHuDrkr77oAuVuAOzIggh8QwZyJYWCZE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SFFReC93ajd4Q1MzZ0lmOTZ6cVBXTlM5ek5xZmEvMnBRL0F0RHYreWZhZUR6?=
 =?utf-8?B?WU5mbm1IVVJwd254RU9nbk80Y3VnNEpMT052NjNBU0NzVnRHOGt6aXBMSXpk?=
 =?utf-8?B?dGdnR1dHQzMzbjAya0QxdURVbXErNkdQZ0ZaeE9Pd1RnL2xPQ2VjSm8xUVBu?=
 =?utf-8?B?SnRwNVR2TmVXcE1xTGtEaVlTRmYzNU94MytsL2M3VEhLbkIzL3IwaEo5RXgz?=
 =?utf-8?B?amszVDJEcnBsQld4Y1hYUmFkOEFxYWpVZnNiOERSTUl0VnUrQ0tpVHNKZmc0?=
 =?utf-8?B?Ym5PU3ZieW5DaERBTHo0U3J5aFpEdGRrb3BsZWdMODN2NGN3ZHJqZlMyTXVp?=
 =?utf-8?B?MXdNMzdTb3FITktRZGRvU2RNSGlrYzREdE11aVcrNnZhNFhGYjkxRncyQkNZ?=
 =?utf-8?B?bTdKTXI4UWlaUVNXMm5ReVVKRFA3cEZ2VC9CUGEvMFpubHZWVkQ2YW54UlRS?=
 =?utf-8?B?NXdyNFNoMVd3eFpsL2tBSTJEdW9LY1lQcWJwTk85VnJBRXhvd3cxUW5GUW1G?=
 =?utf-8?B?SXlyR0RlYWxsc1BtOWVybGE5NjdGNlRKR0hiSWZEL2dpRXNzY21GUUxONkh2?=
 =?utf-8?B?aFpQZG5XU1RwTDdvcFVVenV4cFQ3SmJtTnRrelREUVFJU2dlQ21vd2hheDIy?=
 =?utf-8?B?Z3haQVd3N2ZSRzVlOWQrcDhXZThZR3pNWkxDdlpLTVVRdk80WG1aMGZlNkEz?=
 =?utf-8?B?dDBVU1NDZHR6Vm9WYlF4WkpBbDFaSDNGZ0FtbTdpOU1HaHgwQ3N1Z05jVWFE?=
 =?utf-8?B?bWxPOU40a0xZelRvU2k4ejRMZU9zcW85UE1oUkMwR1VXN2ZUT0VvNUFTM2Jz?=
 =?utf-8?B?QzREVWlOcldjYVNDdHEvVnJFT01pY0lpdFZHalAyQS9mYmR2bXVNZmkzYU50?=
 =?utf-8?B?a2R1bmtyeGp6M1lnSGNnQU9TODZ3NndpT1QyQVdidWt3dEU4bnZtTmdmOXFF?=
 =?utf-8?B?V1h1N0Rra3JQSmlKK3oyUmR5ZEtEeklmdjA4Qm8yVXFUZlZrZ2VkNUUvVFRN?=
 =?utf-8?B?WmdvQzByOGpNalVvSnFpaWFlc3p5c2JqQTdUMHlnV1J5K3dsbm5Lb2lsZUds?=
 =?utf-8?B?UXlJT3dYdFBXZnlPL1NSTW9URklLN1NENHJ0clV1cVpOTWZqWVZjTXNQYS9X?=
 =?utf-8?B?YkYrbHVxQjNBdXkvRTR3TmlqcU9lU01GTW54NGZTOUdabW85ditwZjZNcWtD?=
 =?utf-8?B?QjR4Ryt1VWhJZmF4bXpCdUl1ai93bnFTV2ppV053SFQwSUtGWVZTbjFMVzF1?=
 =?utf-8?B?Qk9VZy9PQTdLMmw1V1Q5NEhIL21xNW82U3k5Y0Uxc25JeERybE51LzNGM3M3?=
 =?utf-8?B?citQQURYS3BqK2thaXhnL0QySFRVV1Mwb21QRFFWTElpZVlNaVQzVWViMTEx?=
 =?utf-8?B?NkViRWpITjBzaWZ2UlQ4MjVLcjJManNTK1ZsSDRrQkpORysvRyt6SXRPRTVK?=
 =?utf-8?B?T2owM2pvV0xZSjZzMTNZMjlRT3pQd0R1R0szM0pvZ0pCeEptbW93ZGRUVGgx?=
 =?utf-8?B?bGwrd0lWanEzOVVobWlYamFqMnpTSVdEUi9SYWNrR29DbCt3Y0VSdEpFak9l?=
 =?utf-8?B?aWFhRGc0QUJza3BjY1BKS2taWk40anFwK2JDYXR6UE5raXhYZjd4Mk16SnNt?=
 =?utf-8?B?V0RYSGVMNVpQR09wUUdVQ21VMVExTFZ1aFVqalNFbGo3c3c4dUNWeThRY3Vh?=
 =?utf-8?B?NjRETTYwYzlQQnZ3WEdpUzk0NERieGkrZWVnaDVMMHVKZmtnSHArWEI0cHRi?=
 =?utf-8?B?cy94WCtZN0tVWTVhc3RpTFR5SmQ3NDJqZHRleTdtMHVoQ25kQUovc2VnQk04?=
 =?utf-8?B?OWpFMTltUHorRWkrY0FNa2hRY0FkSVdvL2Y0Q2ZDeTI4Y2hEMHNNWTJ0dEhm?=
 =?utf-8?B?QjdXRnkrdElqbUhJSWdPYzllandXS0FWTXhYL09aSDZkWEdMaC9Qd3JMcXNN?=
 =?utf-8?B?T1p5ejBOcU9KRFliZWdWZUI0UGZDTWpRZWFKYjBUazZjVW5obFlWMHVDYnZa?=
 =?utf-8?B?Zk5FZnMzbEdTUEwrbE0wMy9FdXg1S3grVFlCVExKWkRVeWRNVTR6WTVXYjBV?=
 =?utf-8?B?ZG45TEkxQkpyZ095aFNlOVRWaTN5NzBQb3N3V2xMRUxqQ0tXU2FKdXB6Q2k0?=
 =?utf-8?B?MjBtZk42eWh5RWZKd3NlcHJUb3FUL1hFQmQybXBUWE54SFcrVWU2NDFNYUFH?=
 =?utf-8?B?ZXJXbWVITDJMc3dRRmd4d3N1U1VRVW5XTEkvVzdDa1daREIyRFk2U01ueDFz?=
 =?utf-8?B?L2hUOTNDR2ZhVnh3WEJwZWpKd1o2eGJDdWVRQWdwRFRZV2lqSEFCTUs4aVNY?=
 =?utf-8?B?SGtGYVZma29jSmlVRXM5OU1FeWNYQXd0KzZteUIxZ1J0WjUvTVkxQT09?=
X-Exchange-RoutingPolicyChecked:
	N12CXShhdmzfjcNOSYMX9MhFS1aG2Pvx8E50TFr3TtRIjv9axJMIduFPTzEgQXUc2wvHJR5I9xPVMl/F/KE18LY2gIVBo2VRRTwA2na4n9cdt51mmrChcwfFVK+0TCJHgCW+Ek1jeZSEDX4RiN4ny3Aub2qS2zH+kWPI433R52VbKqph7G7qoBvmlDgKusgwNw9tmUin/Ssu5PTpX1YfjfMW70JRAdhGnmzWNp9pJK70H3FDsxTXkyknB8MY3R791toL3mleNdhe4r/uMm+NBs7pnv/xH4EUES5fDt7QLQdc+53wfJQJFego9/EmlVT77WYHCjvpbNe28HoMNjSzvw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbea40e8-5dd9-4e51-c36e-08df4f08b352
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:38:09.8681
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AjsgbDSlWvcFQ5ioOrIm2fVpZwZ224XJGM7KrSwrhVIMHeDxvfi+RioLQn4TfRrjqsv/oc2xs4DhLXCQo+iazA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Authority-Analysis: v=2.4 cv=eLGGH3p1 c=1 sm=1 tr=0 ts=6b0db487 cx=c_pps
 a=4FhRDsKUqNVV+vA+egT0Jw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=kYtktaPKUZYRtFPsrdYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXwq0dIEeixyMk
 P/c3LVSWvcUwlPW6DT7UVkOybBq7i4qLLFfmV/5G1LcKcm/tFnBCyfSlzP7ogIa8cWkPQdR8svl
 M+tK67yn1tZnE/RGhdJSaiEH3ATtp//Xd6GbcHD6K/4gcJfAnWmH
X-Proofpoint-GUID: _9XLWrW8yM_UjDXrg1tYfPNQHUM5f1TS
X-Proofpoint-ORIG-GUID: _9XLWrW8yM_UjDXrg1tYfPNQHUM5f1TS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXzcbUifeQ/kUO
 DRYARStmRX/4RPSuD3JBZEQEya6AHFV7nt5fhoDcA4tk8ngKdB1RV6Xf2sjaJgKFTpDBjngFWYx
 HhkSKsxXAlJBiudDJ9D9P1YvnyilOqzkQAXBiOi7cxvve23UZ9YHy5jgq2AwibkDLWZcQARmUEZ
 pWhQpJBLVb6mVtJ91oocxpqkyP2Z+Fi+blBv3HglojkJNHHhnLTvwfy1MwSEr1wrYmnmtTdN/FY
 4LXjoPG9JXPminc4Nmfq5HaaTigUvXIFXgIVW6KNwJdxdzMKARBTjObY1gGf8IKQepPn4MYjUD0
 NpwrL6NETQrxEGAQDQ49cDrPs5NjACN093+xHi4Bbdnb5a/ovhC5F8vxNE91yTdu7hKgg9mPeAF
 ncwQvc2acoOwsBuOHWBPq4JDeWYZlSymPNsmkuoYxvO0NYMgDqqpm6wRFP6a/3EBr2/h8zy+4JQ
 QIrUt0ILkwR/4vq55wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

The datasheet recommends initiating a distribution sync after the VCO
calibration, so that the outputs get the deterministic phase
relationship given by the programmed divider phases. The driver never
does this on its own, leaving it up to userspace through the
sync_dividers attribute.

Sync the dividers once everything is set up during probe.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index f0caaae4d39a..216b1a92ce1a 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -1409,6 +1409,10 @@ static int ad9523_probe(struct spi_device *spi)
 	if (ret < 0)
 		return ret;
 
+	ret = ad9523_sync(indio_dev);
+	if (ret < 0)
+		return ret;
+
 	return devm_iio_device_register(dev, indio_dev);
 }
 

-- 
2.56.0

