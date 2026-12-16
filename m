Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422555;
	b=VcuoXq6kAfPg/lwWhPedI6dcCPwF+Jy8SkFWR8QYoXXoiCAmKTWd9jAC6yftzYZD7wHB
	 JCF1tlkxx08TkxnV0P3eVKsyLAewBwNTNxsl0OSriLN7mYU1wqmBnjXT/CRDBa++4JEHR
	 9+vDTI+gHbDVNuvkwwHLDiUm/KqVeEmHpWmCSk3NML2TqPzRtv9g0XBKOb35YO/TLum2P
	 wlKX1RSp0mJcNxCQJS/z0oQBaU/FXUC3GPymnKXOTXRJwPSsnGQZn2zoEZ82fX0agkwUT
	 toM9V2D9C297fXOFexF6KPy/pvkM8HmJjBM9V88zPunyGtyttJCK86rdlCxcy/kpYCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422555;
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
	b=2mytpFNrns7IOGVdb+RF56hbWr4zGWKBO5wuGxEfy12UlGIJWsvuURPW71hQAl25X5LN
	 rpGmKJrtiOMWEePmY7bulNf+8NqT4qUyrdKzW6t4RpZd6tdwIPpHdHbU9c8R5U7D7g/z3
	 oWTKrb3/r7otBdjGW0yiqoeoaxNP/3lnVoLA19D6cD7joRM8tb8NgOcfBA8bWq+8TQ+mx
	 J6UwPH438VGThmDr1+f8Ss5ychvuhwUyH8GHDLnhWqSbBX6eugqirTqZP9il72P5P29TA
	 Sjb9tPg9oqxim8i/NvYpzjnRikVKCuq8sGQ5u7R+KRjgAfoXBcWrUXpiZXsDFoDD0rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ghMk3PVA;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=u5fMCvox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77779606A326;
	Wed, 16 Dec 2026 12:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77779606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ghMk3PVA;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=u5fMCvox
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBencE1240909;
	Wed, 16 Dec 2026 07:02:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=5lLG/EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=; b=ghMk3PV
	A0V1ZZX4d7A7LF4AXDPx5g2/1ilYG8YBvTic3a5HIWsEiicQFW0zbzAJzXHX/aag
	Y+dUNOqj+sO655AhAzpo6ZMegTlqv0XcGzwrbAKKlPwrDSWuVKntHS1v85dhsYhe
	+Ybnm7FF2e0AxvhrFVK4EPN8XQ39yJ9p9hcvzc612A3UqOcxdVXhSu6MR9ZQmcE4
	3aVFk47k3rNdZjj6eLI3y6sy1ZvbALx8B5D98WY4AdPukHSO6s9KE2pxou2JQLzH
	2I5T5Xddl4rR+edtF+niCkSLm4R/MTRRZx8YwHZde2AzS4rU2D4XEMAdJ3G7YqF+
	v87p+f7aOdZKYqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=5lLG/
	EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=; b=u5fMCvoxUj4k/h5iEpjEs
	wn4z0O+jIqf1rGPNp/xwHhdNPNis8cYeVnsV8ZzuMR5FqtibLFucsuG3Mc6RNZLU
	jojB8D/KcHIJerI+Duw4uxP+TIZNCsgjM+5wjzeuqRKidEsmkKnEd0XEePKmxl7C
	JxdSQagAjf1iB28yDr+4J2hJqqssAmz90Lf3hCVFpaInP/IDYrgDyH9R7mkYdCl+
	50hn0LJwXN0jfWTrD3KC4HGPWs4IM5rugyXcuxuVu0PuFlsY5natLszSg0WoQTeN
	36YZk37uRIc/428UwvYGXm2tJ6F9rQIy8/GE0JqDKXIoiOmjtK+T+rPPYLxH7jo+
	Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vhx7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:27 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LL+e34otKio0p8nzjVW3UNMkWNpwbumflYp1+5xiA/YQsVDFDmbhnCmslukA36S7N49Bg+wLs/1zmT65q1An/K2frwFrvdYLk20AhkrM9d1yX+fpYXj15teyJ+j3dN1yRyUlNdN1YLW8Vv/OkhEb/HYSlf53GhYavD5vYll3sLWnwUMd/4VwgSqWOetqUIG89Uu40dfLvANLqW8PiRm5Knpv2uQgo+pHyp0lfaT0Iig7YXe7uEY5Y1QGohbsKVC6i7UK7WbeMtgJH4metzw73zxEJCUWF684bgxMQpYWWl7EctpaT24qPi6OSdJLlf2HhWoXigTYs7p9sZBpjk7jsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lLG/EXQrM1awt1oM9WPGA8J89K+NM87pn9GmEbh1YQ=;
 b=el4Vh9JlE/h9g++PZVemznB8veguw6r1+jv6Llzo7lYtCO42yx4R4b0LK3xtgupUQ7bWphqy+Th+ykCQevHUBkhMnD+TiBVihYz+Tn526eTd0I4eK+vh8ZxWrczMzGQ1gZ06JVQKCi2ERqDOXKtlnugcUCPS247MeMIlZKHqZAOaHnCvBUVEkfZ/vYk0SFIC06I6apchyIIqApkaQZw6Sb6QSsPyOHfKmuurhHZ2SN6qZeaWCt5FmjgKE5iF2NJ4b243BKyOqgKBaACYxAg6kqnxcLOuf2Ja24nCxrcQJ/i7hZS+swHUi2VWw9Z3q6t2IUzVMAk6qx0XfgXjQHX2Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:15 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:14 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:48 +0000
Subject: [PATCH v3 5/9] iio: adc: ad7793: enable the AVDD and DVDD supplies
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-5-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=1293;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=oNp3JiFNjKWfc5F9QXYUfnVFk4EvBjOU2gUXbp/DKKg=;
 b=tQ87pX0anKy1wbVIP+jVY/mA6IZT/++gC2JtwTZFg2T3z0qV4ZvQa2ItyZw52job6/xWw8nVm
 p5or6rwvnydCkJRW5zGatX563zDeaAkupb6nIE7nxG9PY10vJkFAJm2
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0022.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV0PR03MB603233:EE_
X-MS-Office365-Filtering-Correlation-Id: 421b0b4a-c4e3-411c-8753-08df5b6c6ca9
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 1cLSi+th3dmglm2UfC+4I1W1JHeZXvED1wwonfO6JlEte97Vlss3Ju23FjeBAfWBlQtJ0HP8szgZEcrdzsWPx9Z9sTjlxEP57V7LF3L/yQ1HeiWxFCfM1K+bpPIWcOlAO8m0hGgSG4hVHM4OHPPoTVM/DP+FkneGxdD5LkF8CWBvNzZFg2kPjgVEw2i+D57EaKdcGUjxIX8wKL0oBtBYJFtr4/l73QV6hYLnm/jKkwsY6ZEJsEqRQFOiZITjMcQ5vNDOL2WP1aYx/aantcYsKXcing6lcZ7Mm62hfQYtARzenw/9hUd1woay0ihVhEWYSj8w2D4rAXoMZ4XWy6HUFKMyQwiQqcSpHyhLxKkvWtFVuzx+M/aCNe0c+gMxAXkORL7/JL9EBs66a83viOU8d9sYQkyK1v62hVtBs1+WZgiGa7OwnPdjHyROR0ZEuemeQvRJAa6Q9OhN5aDqV2W9EybNifeIVsBekzEg2FG6hJmd+30aT9Mp6f1nAw5IjZfLCx3GgTIL7CjZiuT/ocVXEBeInVRcE3Uw3qYlumBMjmWwP2uXWGMsEK2/ySQZoVIWCtfZBjppnIqYVfxxqkni7L5ijwKWdSTAaoNyiIsTiLLoRdt44PkUQBBzNZVP235pXs7G+ooB9xwPMV1ZgwMI6bV0/i/TsFmv3laDkRftJDA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?blU0L0xhVjhid2xwN0xGK0lIR1JPLzJUT0lSWlA5R2MyREM3N2NMUUhyZW5s?=
 =?utf-8?B?cjdUNjZZSTMyYitBRUVaWW9BRXBVWC9FMmpQZThBbEdZTHlMaDRxcTBTSDN3?=
 =?utf-8?B?ekdnRFU1U3hYdEtkRUhPRm8vdWt5aDk4TldwK0UrNmxPQlFTbThqaDFpVjg1?=
 =?utf-8?B?amlSZmZkUVpOelFEZjRwT3VqeEZOcGltb2toOGxaanJ5YmlxallEZHN3d0w5?=
 =?utf-8?B?Vml0RUFGVWZmSzZiNlpwQmtidktUamgveWhVL2VsdVRna3BpUkoxc1Y2NjRh?=
 =?utf-8?B?T1E0ckVydG82SnZQdk01K3puYVdXT0tBSE9FZG9DMC9BVjEyRmM1dXNybDIr?=
 =?utf-8?B?QnArY2pjTXVjbzJ5TXJhNEJiZDBkNisvREk3T2VmZFlkZGZYcTZ6UlhMUzZy?=
 =?utf-8?B?STdaTlRjU1RNdjhKWm9JNUhZenFYZUZlZGJSSUhReTYvVHB6MGUvSGRCV1Bj?=
 =?utf-8?B?ZzAzTmRVZ3owcTFic2tMZjF6OGxjdGxEd2JzQ1h3VmtwcTJQNjV0TldRTzVU?=
 =?utf-8?B?dDkza3cySmpVTXZzeU8zNG9kVGhJd3dMT2dwbTVKNVA3NTlvaTA1YUFkcmV5?=
 =?utf-8?B?RWMvdUtVWG03UDQ2SGRXTHJTbnRPRWZPM2FicjdaeFB4UGFPVXZkV2hmVW1s?=
 =?utf-8?B?bzlmTlArbkdra3UvVWxrSkRaalJJRXB3SGVlekFZSjcxenlRdTV5Z1VjMW9Z?=
 =?utf-8?B?QW8vUjBPWXZ3ejZOUW9PbnN3VjlkTkExZjh2dGhwVXAwVGV6b0JxMU0vUXBs?=
 =?utf-8?B?R3RhWGZuZytJVkxtVkVCSkxGa290M2dhWTB4UEo1SHZWNjdGTDlteVVqR25k?=
 =?utf-8?B?dlRod0hkWVhKOE1TL2ZJcUFUUzNUQjlvZlNoTWY1VmxZZVFwQWNQUHhxQ1V0?=
 =?utf-8?B?R2RhWE45MmFyOVMxVjNxWExpZ1RVeFBjUUtneXV3RTR0WTkyVmdyRFZBaTJ1?=
 =?utf-8?B?L254YTZCVWpSZ0Z1Zmo5YWlMeE90WDB4RzVOUm9DQU1SQzR2SjhmaURJYUpn?=
 =?utf-8?B?TFQxRmpjR0F3MDJLL2ZQaUFsZ2MzZGFiSTlKaFplL1ZWVGFySktNSE04UDZ6?=
 =?utf-8?B?TzFTMmM3bzhrT1FNcTRad28wU09mc2dMOVBCSFNPcDZ6KzQzcE9FNzVhSmFv?=
 =?utf-8?B?clltck83bk5LWXRNVG9nTTV5SlIyQmhadEVUcEMwK3F3ZnU5MjFvN3dsaTdq?=
 =?utf-8?B?SmVLMU1xR2MrZVpQZkw4MVpDcVp6Ni9lSitaQkNJMllza0VYcis1RVViMjRL?=
 =?utf-8?B?Z3NvQzdZcFpsaWdtSXBMbHhFNDdxZWxsRkg2akZBYlQ0Uk5CQlJ6Zzc0T2Rz?=
 =?utf-8?B?djhyUkxFZHljVFRIRThoSVcrNEk1Vm1rbytWa0RTRlB5VWEvREhHOElOeHBq?=
 =?utf-8?B?ZzlHMkx4NksySHp4TmJkelBwUlZIelZ3cHBUcTNEQkxjMGRVbVpvRDc3U25y?=
 =?utf-8?B?TzFRRFFDRDZwMVlCT2x6OGxpYWo5aW5QZUxFTGgrL2RXdXRnVXo0bnRQemtQ?=
 =?utf-8?B?S2hEZE5vcjgwYmwrZkdJQnB2S3NYSXBISjJUbTI2dWt2RVRFU09Gb2YrM0Nn?=
 =?utf-8?B?MlBtaTY5QVk1cmQ0WC9qUnRxQmZtTUFGdGlZakJZeHpXcSsrTGtqcTZuaG1P?=
 =?utf-8?B?SzdOcTZxd0FOY3hGK2VmSTFOVEJNdVg0bHovUk9qcjcwejYzWndYcXE1RG45?=
 =?utf-8?B?V2crRXlITGRFb0xMVmgreXhvOGxFQmhXTnFYbnNWZUQrNEdnU2kxRG9wSWJ2?=
 =?utf-8?B?bkxya0xVWXdrNW1ybHRUUUpaUWF6THM0WEdlb1dJRzFINmp6K0g5SnloMCt0?=
 =?utf-8?B?N1B0VlN0VkRVZndaTEtnbVhBYTl1WDlhMVU1dWQwTWppVi8xN3JxQTlYN052?=
 =?utf-8?B?U2ZRbEZBR090d1NaZEwvUEdId0hJYzhNOUlBQUt0SCt5dkJrZHNZTWNoZVdn?=
 =?utf-8?B?M2NzQzdKSlJpMmdXemxCYTZ4KzVielF4L3lSNWVZUzNtdWhXeHN3WHU4QytC?=
 =?utf-8?B?RU1sbTRYWmk2N0d0UWhpM0h2YWhWNCtKMnpzOURkUStQdEVvYzBudlVmTkNF?=
 =?utf-8?B?MEdoaVY2NWVYUWNkbmIxbmgwci9UaDIvKzl6bGtyN2VJTzM5cjh4SFUvT05t?=
 =?utf-8?B?ZUV2UlBSQnNubGYxUkFLWEM3NFV0QTRPelE5RVI4VEtpWDVYYTFvakw5ejFy?=
 =?utf-8?B?MDB3dDhlWFVNUVd3dGl6ZU1GVVArZnFLSlEzdGlGbWZMa0MwK3JMeUkrUk55?=
 =?utf-8?B?RFNPUlFMS2kwU0tqbzJUck5vM29aM1kyNVd4NTkwblpXRnlPTVRjcXREQlhZ?=
 =?utf-8?B?N0wrQjV0TjVBZmJyMjVYaWdTNGRZNFpoK0J6bXpGRVVkUkFHUjNkZz09?=
X-Exchange-RoutingPolicyChecked:
	eACUmOMtmSu7SWSNCcL2k1SmhDouQDRrPZvRPuoPcuA4Z37otajsFQx+UY6Rcn7WKfMTH9XM/S7arV1va+/P0HTgPdTeAPTEq93kxcOVgp8WCGwL4MwotFNEg71M6PUQvMNK3yNl83egp0Iy3QU0VjQn4sRrAHaZ5KRUX892/zHz8DjzkjZYcwF6bPIZzSox/QpQV3IWFMKpu9K9NN9mrnvMQddQcgeB7AfiSbwQ1fJXmZNMwa/eubnhLh6bBl+EBDLNhRzvX364Gw2gZkEAzENVcg/0KpSIqZmVVJhYWHJl+EtoBL9oZ+wEbG0s6oQy8TdH5A4dEZkroPjRjjqVQg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 421b0b4a-c4e3-411c-8753-08df5b6c6ca9
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:14.8553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SoGmUoIQsLy4Dtv7Po8AM33vULk3YGmvywcela/QDmTkzhIWxK0iCIHxOb/ZeNZ5fOs4OMwImru+G1BIlZZmTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b227dd3 cx=c_pps
 a=0xEX3eBh0rLUWVDLTvkg2g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=jlfY4aDYhqhz4zrbOzcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: RfBaLQpRuTaIuiWvc36IFnZ4pFTyGTiW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX2aHMx4iS/ciV
 hA7HoL9bJ7t0JsUvwvPi4lfZpaBXun6YP/O74WLyTqYVVV8jAZ2PNIUS/t/Hb8iNVt++PdhxErV
 +CiBDtiJj32ZU0XqJnIlkHJtkXQGuvfoQv53Ae52YkcCJZ+8984j6UByRXWBNKADxBpfHxH76zd
 LDevclzmiCp0zXRKfNYMBiErcdq+4xAg6cWm8MoGxpEvF+OnQw+3VQtWiaXDVjhTH/v8JnFWfYv
 snzfPEoaSLzQ+txwcxh0B8uUOJfAe+TtSOOQ6W9liF8ifpiyVXIiwUegbI7M6PAj5J3Dqf5mUqD
 e5QS+ZUIcJ+HZwz5EI8aa98YPPjxIaS2M+iaxTB7aC50qBexfy9MV1Doy/ZFMPIANXSy9FJS8dm
 wBlxq4hLn9inYDJPsl9a099F7stE0dMkVP6687SovwN0DRwaCN361m2hu20V1VYCZ6hL2ysh36V
 tPJZTEems0GWqHPXvBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX845lK+EjobtF
 kIhqtnHrfmU5+mDOf4QJjmjYEtgrJUdCLryj4z2x2zgvFrTgmB2bWowKCwPdHtAXqRghBwMKB/6
 ys9rEDcmP9jMOxRhCk0oPEr+t1I2PvlYpJEC4suTzWn2CShyUkha
X-Proofpoint-GUID: RfBaLQpRuTaIuiWvc36IFnZ4pFTyGTiW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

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

