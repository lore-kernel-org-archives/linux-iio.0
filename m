Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420184;
	b=S/LVcPwDVm1ECi6xI+A9ZyRjHKo4MjvnqHQQjGyHDowe7Aagv7dUNpIrPYacRtbhJh18
	 GBbH+iztEwae3Mvk7B6SEGyYIDyX++yZCP7p/nPFzg6i2Kab3I0Yyf6XT19FUdLcdDrAT
	 jmfhWplt9IgN27dXHA5+T0ePtjUgZYQwGYWJtRxvDSyJsccMgNp8b8oXGp+4gyS2gyJxn
	 5DyWEOJ1SvqfjNnr8EVZ07Rb1yCfcNRhCr07M67kUYC7JpGaguXtdVWxNA2HCND5M9kIF
	 qAmZbfyNUMTyXccO+1bYiMLk3OU8IVe459YhWRUOtmwXvRs8TzNTYjOSjscjlwQWkCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420184;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5lLG/EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=;
	b=P0GgR60Gx+IiYMWqx8uAaa68Jf8BogzbXgkQNh0uAr7zMPjRv+O3c4XpWIOHw865xHn4
	 hJZgOVW2kRUEGkzXhKe2zgmmVouD5PGolTeUy2cVdfGAALttKKUm/RB2BhGN8jSx/KK0/
	 mp2oo4eikVqfQKs5mVxtk4/qr43n080yf0h4t5+OLf1FulCED1yc1XiqzB6mjsHTz5fUu
	 UrXlMWtK8MXUVypHr0naXGBk091Ia41GGyWobekGOqFK296/9Va2PZBJgvDYc/XVGpFgt
	 Fc3knJWPqm7OyzsDqScKrCAq9YBJAIA9Kfuch6A5cancJPxOlHhfZyuEHGW2XDD7IYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=OhFaJ2Du;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="wFFZ/MXj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045C9606A32D;
	Wed, 16 Dec 2026 11:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=OhFaJ2Du;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=wFFZ/MXj
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BXYi817166;
	Wed, 16 Dec 2026 06:22:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=5lLG/EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=; b=OhFaJ2D
	ulm6RDavkm3G5j5xrg0P/Y3wkUCXCbUnx/ikJmKlR/Mf/Sc3Jt88SCy0Z9veH0Xs
	1hzxhuyzDLY8TSMrTICBQUGJ1e5Yj9hjiVMPBr5NRtRuJ+wZP0POoey7k1LYAiQ2
	+RGuR1LWEn+OfGWX0dT8kTNefzWQ3t+M6ak2UDwvNZW2U7IWBQcqNVNP0db8Zhq5
	MIB5Oo0Ei9GdMcGYvLB/QrSQAQr/eZME5Nsog5+/mdxA8YwZN7OFk2iLfOal/Q8q
	d507tlpPinIt9kBlqMjgktLKWUXHwa95PZdA6eo8vMn9AbkVsgcYv85Y4yibp/2m
	Mf4JFCcSKlCH1kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=5lLG/
	EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=; b=wFFZ/MXjlcx54RJrXD5ui
	dBBXZ57mNCdsjr3kTguTug7q/2tO+52qWZl1R9oEKknkBtdggCJmb3+zsKP42OTb
	nn0mMWsM5DsiYLWNc8FdnxT2375k+uXGg7Nyls4LDF9Qt0xqHrlC2E5aA+IHNuek
	dIbmCdLNT2hG10enn1WY0T2jl9CfChMlUNtGDz24tNeY/Usvs640wbQm0sH46LHy
	P33ERygqdQOHjInozUuOXS80nIawggQJ+NX4ss45HjGGv8MXJNtLKGSDVL33SEvK
	OGvwlTnuniRo8Hhw478EfEhGgZdYu+SNwQmgjVEnKoZmk3XlNUeqpvmKCvQau3J1
	A==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013014.outbound.protection.outlook.com [40.107.201.14])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vcgc-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:57 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=re2kCH7aJP8BZ/9GrSlqHTDEL6OjLlD+TbLEqCboZNag16cAdl7CtlzeS5VLt09BXBtw+AruikGn+wkYQbQIlRNZnPvI2PzOkovMG24UqjdDszHSCAMX4M1gmGPUQSY0GKETaCuiDqTdnAg+EabH6wBmkPSAPRhSL8CSU4IOH1SDF3DN/lcvMZo98t9X0lnf28ezcnzJ3rfXL3oroR0iNXrsgmsAlrp6k2i3nBjLYCAYDpr1ai7Oj93B5YEfIFOs6V/xv71rdSbCt7KBzkhrAKV3J//kQ51w19IR1Ruu0Ixcc3g0VZUOynxadqaDS65aKNIbe8wgwD51ma7EM5nHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lLG/EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=;
 b=rCJfW2RJkyBIQ0JtF/sr5lt7/4gnAu3oDQElD/AQulP03N1yDT39TyMx/ABgDHXMg02rEdv1bvn/i0n7GEZ9ns+v7ZHJrUj8//HT3F8S1+CXMTeHxXFLHE+xVQvqrf1GIVW9j1o8R31npxDJY800r7nnQmRtviGd17R6OwLEXx+5Tg9LqV7lHaCEJ2quV9XAWuuQaMXvSvfqpyqQTizoaLf09jKELYnPvl32QZhvCjwIWHqzU5LO195+2VZBsmsOJYVaX/QhxUf3/CwqlhebtLt/rYDLPNuRkkp52d0QwP76dHlJJKeb5vdtBI+1LM0M8lqTMZpF7T10igf0uFDx2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:54 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:54 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:35 +0000
Subject: [PATCH v3 5/9] iio: adc: ad7793: enable the AVDD and DVDD supplies
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-5-e1f7fe5e40b4@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=1293;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=oNp3JiFNjKWfc5F9QXYUfnVFk4EvBjOU2gUXbp/DKKg=;
 b=OFbZgXnie+05HZU5rT6kpdPzN4GJTCegKdn4AklXJLXijQpBT1BmxUjRaWi0veAL18+jk9whM
 7JxCgDTQxQbAAQ+Gf65gFrbSYxHh8L3vosFCsQBTICEU86OX6pPN/rs
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0209.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:56::9) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cd013e5-b0f1-4b4f-82de-08df5b66eddb
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|56012099006|22082099003|18002099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 MvPvAxWSOPB4rcjjuxifdnMu+qXOtE+N/B04KzMOMn9jZrizCIBewY04KJpsvlusCPu5at9taXpVY1ZO9KYvrGaiqGN0mVaw4zCysqbqkeknnuXrbG6ks96p3PTRRkdxMymQkvz0owdBOWta6VRCk+M/kMHDAmwhFhBGrHrGPVWQPoSoKDBkJh2spqv3ZYLfLVU4aMlk9J6zT2SggbOj0DeSBbd6HB73kXVY2l9l2bmjpFpQos8kkK5fWmKoDZT0BBayxxT48UY2/ynP9HrYwf8PIifN6nPJAk3Z9edSqDHworGdQK7wYKkcajcJFvhFOoijzjSseRrw3x6Spmdcku/8AhhaSsNpbxD/+Am3o5SjVD3cSxcecsEaLNtOe+jW8SoDsjQzWvi8I/A88R7KxThl5Ww+A4K668TlmfwB7dLNHjOsqTaNqXgm6S8MYVLF2H2zna0wn2wsSDwvjtntIUJ0cx8AI0YxA2VOu1pnUQNyJFP8rcOsvtG0Z/eew5yuUk3805SovTQ6soWw4KeM1o4GsoLJ74vlQBwgDEau6TGOCjBT6tJ3LyWzQU5wT6/AB/4v1Vp6mJG8APXDWKtyCR+OjqbfqB6s5cKOlGTyw+hMfEUee3EV1D57QMYfpVoa6WyIk2O/h7yVKheXNH/vBWJ27mA7rDyAU55O1E2h/6o=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?d1pwemtoeUh1MDhxSG1qajBpdGxxVlhBbitudm1vOUNPWERldlc0Nm9taXhE?=
 =?utf-8?B?ak1sbmUyZytnS1NBUE5JZnVkc0VyTUF1YmNxeFo2NS9jakFkdmVUQ3o4eEV6?=
 =?utf-8?B?WHYvdjlLbCtobHM1dER0elh0VGZGZVIwczJvNCtpSzNkTTFwdHRLQld2YkFq?=
 =?utf-8?B?K0hWOVpBWk9Rclp0ZWs3amtSZVRxSkVKKzh2cWNPUmlPOWNZSVlYQWNDM3hG?=
 =?utf-8?B?VGdIcDZNSWxVQ2JDYi9tZzZiakxNVjFlMWk1b1h0QmpkbjhMRVFvTnVNdWtS?=
 =?utf-8?B?M0VHOXRGU3FJVmVVdzZxRjUwbnFvRm91OGxpZVdzM1Z4RGlSUmJDbGJMMW1H?=
 =?utf-8?B?WW1ydnF0VFBtYlAxenhyTTVNMTVTZTNMWjZpOGxPZ2poT01iK1lqWk9jL3B6?=
 =?utf-8?B?MkF1WkVJaGRkK1BON0xHZVc3clVVS01nei9KZ2NVN3JhRkhUMmpqdThIcU9m?=
 =?utf-8?B?cVpZMU4wTm11WmM0UWVzcnhrUnVtUDlNNHJGNnNxNHdKQTRjQThaWjk5NGVm?=
 =?utf-8?B?MC8rZVpvMU5WTHRhQnZxb1NJU3hSRHdTeHNTa2tuMnFQekJndVJ5b0RMYlZu?=
 =?utf-8?B?NUdqWUFlZG1jT0xvbTZveEFqditSWTF3b2V2c3hEdGRRYm5acEU4Rkt5TTFW?=
 =?utf-8?B?QU9lYUVENGErZHB3U1ZpM1RuektsMHBhVkpSTUd0UGVlUCthWXRuTDg1Yy80?=
 =?utf-8?B?Ry9UQzBxWEY1cXB2enpZQzh0Y0tWQlBuV1B2N1huMmd3TTVsa1B5cEppWmVU?=
 =?utf-8?B?QTNVc3ZNRVZtanYyR0wybmQwdTB6U1lTM2hrRGhwMmtYYSthejJFU2hJZWY3?=
 =?utf-8?B?am90OGNPS3dZdWtTN1BzL2duYzNyN3F4SVlKUnk4L0FseHQzOEZlUDFKYW9I?=
 =?utf-8?B?bE1sQXNINzc2OFI2RGpPbkY2YWpmSUE0dXl6ZkdtTlluRVE4clB4OUx5dGNV?=
 =?utf-8?B?V3FyMzVBaGpUNmI2aURHL2JlekdYY05Fb2JmTlpEbkhkc2VQak1BTWZXdFBT?=
 =?utf-8?B?enNEaXNVdS9OQVJLSlByc3hqMWZXb3I2ZDBKeEFhRkgzRURoUGhXT2FGMGlB?=
 =?utf-8?B?MXlSZkVTUVYvTlI3RXZBckcrcWZXV2QzVmU1MTNtWkZqL1FPYjkrKzNHYzE5?=
 =?utf-8?B?U0Q5RFV2RnU1MTBDZDdQRVVZbkttVkk3Zm5kVVdnQUhlSDNPbW5iRElWVFQ3?=
 =?utf-8?B?VDJieFBocDZ4MzkzbTcwQm5MVmdkYVkvVVBYeTBjeGFMc0NHSWg1N0ZhNmN6?=
 =?utf-8?B?bFRCOW5XU0QrRHplS0s4VnNXdDZjYjVjeUtMUkF4Yi91TVl6SUQzc0lTcjlF?=
 =?utf-8?B?UHp0OE1EL3ZqeEVkeG1ldWZYdUJ6RDNlYnpVRVpEYUhlRHlaM3dEV25TR2l0?=
 =?utf-8?B?V0lJSUZwMTBqSVkzUy9YWlRWQ1puYTF3ZFN2MG9wUUlxUUcvbzNSN0hKcllh?=
 =?utf-8?B?Nlo2ZDY2OVlJdG5qME1xWXNVbHIyZmQ1RU1WakM5U1ZJQXlYV0d1S242aVZE?=
 =?utf-8?B?b0piaHNBMmhqNU9vcEk0VXlTcVFIaUxwQ3BzM2NGUFRRcGdMUlhDZE9jMW5j?=
 =?utf-8?B?N29GczQweUcyZXV0YW92Mm83OFcyOGhDOXJqaE9JNXU0YlVlbks0R01sdVQy?=
 =?utf-8?B?QzhXVDF2aWtZeDVXOHFTeDRqcGhGR1VpZGRzNTl3c1lEQjdXV0NSY1lscmhW?=
 =?utf-8?B?czd6YW5PNXZEOHJPVmhKYTZrbG9xQnpaRFZ3WnZFYmZYRVk4enNtaEpwd01C?=
 =?utf-8?B?M0ozZVI2UzlSOEg2MnU1Rm1jV2xYTlVqVElJenl5eFZLWm1ia1dkZWlyVWFj?=
 =?utf-8?B?WGV1SExpeWxhK3BreUtSQmpsS3Vmc0NTZnk2aTNNZFYvWXQzSzlPaU05bVlH?=
 =?utf-8?B?U1lROXVJeTgrS3lQdjRaa0QyUTNQNnRUdklqNVdDMkhoVXBPaG5Ta3lYbVBZ?=
 =?utf-8?B?NnV6dnNhU2FOUi9xa2FKdFdtSm5XQ2ZaRkwzVG93SkY4RjlzdE1pUDQySmxW?=
 =?utf-8?B?OHhWcGRjcHlWWks3RUpVb0RDcDlxRTZQb29tWTRwTThYUXVQcWhNN1l2cUsx?=
 =?utf-8?B?aU5EY0k1SVNHUlpMSmVYY1AyVUlYYUhtMEptYXExb2xldWxxNVM1YjlKblRp?=
 =?utf-8?B?LzRFZHhQS25pcVNZUEkvNDN3R3VIWFZvamx1OWFVb25WaktLUTZJeElnVHZX?=
 =?utf-8?B?VWpmMDNjZ2hUS3phczk4aHVDajU3U2M4MXJLaHRLMTBNMldIcVBFdHI4T1Ey?=
 =?utf-8?B?TmJqQkxWQU1HeThpOUVJZ2w4TXl2SHFKUU1LTVBhNEpUWjZ1clJCb2VQMFR1?=
 =?utf-8?B?ZnZTZzM4Q25WUDBBaEVuZXl6QWRVTWtIMUxPcXFTYkFFVVdBZlhGdz09?=
X-Exchange-RoutingPolicyChecked:
	fMM4XUeH6sUMgjSd8gEPNEq3tXVypOs05KdlRlaW5FQsl72z2wMcW0UMIxXAWiQpXg0NruPeqUrW4V+O908CmgBlEtTrJbkhYAjHs9v/QLHUyvQ9Nta75Eqtm7UdRrEX729GI6io917bffsB/eleur/7y2Dnbqs/grgGVfsMeKIyLZxDjgbVid3NhE+66oNsI6Tj6tAr2Ezx+4Ln7Jik/yuh4Dp3IM4bdnzS/0prRyXvsFezeblqOX5fQTJCEzWO/Q1FgHptLtQh1q1UOi49qmtJiVzo21AaTJxTQPybahAiJWimF6gEJaOiVCTShPERGfpbUz675BL8O/UiDYPVew==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cd013e5-b0f1-4b4f-82de-08df5b66eddb
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:54.6597
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6+ZUsFGYWeX42x9mv0BjQMKjtzzBHVUIlVWKervQbc0TYkQdqEvx6aancFdVjyqjTPN6EdWkEGsrKMoLGaCugQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b227491 cx=c_pps
 a=qO1H+kaF9sbjJIkK6g+tnw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=jlfY4aDYhqhz4zrbOzcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: lDta7WqxveHA3FzFgcJzl_p_J-Fr6mCb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXynHoAEShBV5G
 UsALNDhZj5DAf7J82fnSpqrx67Y84g6rIAZPsk6DSXPb4WNz2Ly46OjLGhNphSgHwEt/zpHUoRe
 d5C/MT2ZvyA3kqwo+L7rJiZlwgqEcogfFYV4wz8rVwjwPlvV4DvTjXwjdgiWIhGA0ISzQvAcleN
 FU/GuOfpTd5YfkC0gsYTWleBC6dKWLbwOUXTpYYT/K7x/PmlbSlOS+Jik0UrE3ySIvBLIjOSa05
 STPw9j6+schB0piIuR42XfYUalaWR4YLP0gIf61XOJqgfDZrtr4XRo6TtL46Inoyt96sJuyCyYV
 dcr9JplHOmdaBUqpY0xHWixQObinp7RQEJPyFv7N8zthVg4EZNfh6nQuG/i/s7eRMGyljtM2UHh
 +wqGIPdDyO7bb1v1sks266oA6OOXIvfHJ6gK1a+7zEmbQN8D/HiS2cLRyVPAhEwGEcpwcFhq0BR
 WglZk57DQwigppLJXIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5ZTDg1S++VIc
 No24sXTFtE4tyKsQIciwYNYsPVsNlTIklHYKoiTzRuvDgvyTMy0w6ImBxfarGVEZhBx25AvdfoC
 8rtEliloPTf/6ijkGSjgub4r0NYlx888ToLEklk0GUqjexE0xvLd
X-Proofpoint-GUID: lDta7WqxveHA3FzFgcJzl_p_J-Fr6mCb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

The driver never enables the AVDD and DVDD supplies, so the device only
works if something else keeps them on. Get and enable both of them at
probe.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 3d81ee4e1347..169db693f98c 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -787,6 +787,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 
 static int ad7793_probe(struct spi_device *spi)
 {
+	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
 	const struct ad7793_platform_data *pdata = dev_get_platdata(dev);
 	struct ad7793_state *st;
@@ -809,6 +810,10 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies), supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
+
 	if (pdata->refsel != AD7793_REFSEL_INTERNAL) {
 		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
 		if (ret < 0)

-- 
2.56.1

