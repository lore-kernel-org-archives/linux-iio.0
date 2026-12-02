Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231213;
	b=KSKtyNIyv4zj67Ic5TZtf1maUC3o1S8/qh/JHKloeujTLPFMsj2XTtj0FN5ztnUT2SvE
	 c05VxmGMJ5doOxTVAcdlCdLKlp+PDN8Z7f5l3MFf9tY0V4JOpHV5NVjCS9Sl5PmsdYLVQ
	 sLU7C5EvUmHXxgM8zjq7RluLmYHnb1K3lMvhHhvrA9LEDr051IbhjfDuBglCCacNe3ozO
	 YUj77Xh+mf2jkwSanv7IgjlXEj0XWwFLWBu3UeWw3Mg4rZhXRr9cPy5zPEZ6takszyswm
	 8SBdBC9JxtRGoS38NJuCWU7pR1/DFO+BsafyuRmY2JqkV6nquLGLmri0eBMXkNibOqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231213;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0ppbbGzr2vVB0bqSPNtPwUg8j/XMsmkvIL/pHhKEIio=;
	b=IBrCjLtfDR4Ow9zQEFBA/vE2lzJIc5zfsnTwE+SlrfIDllIF1d3jiDfF05aVKLBKbQfX
	 HlNdLsI3pG5OCioA4EfJkbQEqOmtS5/ggKhAa/DLoCwLE/pcicMr93miLyFdrIqTQOb7j
	 vy6dMuKTxcYE06JpqJb/PpGtlBbGoJMaaQNul7hSu61rWarsK/bd8uvHL4Iz9vvp7NZ9m
	 atPKYMOlqeXA0jpx1dG2p5O684szeWDEHsS5B/84DQXYTbVADsJtZd0M9xDRlwagKqEfm
	 1pt1j6XEs3fN9QJyuNAfU2N9zZt+nbtGqIvzxzNqMomIXpujYcONn8LDIvwRfwlc8lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZWzPSzCT;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="V7f/ovxi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED10606A32D;
	Wed,  2 Dec 2026 17:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED10606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZWzPSzCT;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=V7f/ovxi
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H1QhU1680113;
	Wed, 2 Dec 2026 12:06:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=0ppbbGzr2vVB0bqSPNtPwUg8j/XMsmkvIL/pHhKEIio=; b=ZWzPSzC
	Tr2FLk4wN+sUYPM6WHzPuF03BEvk31dlJAQjVguLIFJuRUNvH9PzRS5JZunG/g62
	Qgh7Zfmf4q8vFF2q5teS59DIbz34Rq9caCUKGgcThaJ4mFc88D6DaMrHS0hAad65
	ROizchtwc20MmNjT0KXUfV9UZzVXUKS+8BPQ5zjfVmAcJ/b2lgesE73G4aJlNiFQ
	TuDO9zxdAUWK21O3NX5GpZAnVqVsE4c9SXNhBTpUrFexNN8J0VXlJKrLM0syvByY
	J/7fMGMyBOMX/LSTC502lFRuqAsrLujjEbZCqUe0MzQ6iI5rtCn9welB5wTyZOLU
	dhgYsMFeHU7xKnw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=0ppbb
	Gzr2vVB0bqSPNtPwUg8j/XMsmkvIL/pHhKEIio=; b=V7f/ovxiDxRMB9LqyAZEn
	YCwzHEJeeNOAfjSIjSn3KnIn31uPeHNlU74/c67XJ2kh5t/HHfAQgemJ0iwXLhTd
	LkiKz1+YJfdJsRXIehVgZ6Ua20vYQKsf9UtlSc2gOmjuN0mSLnQjqdk2ARXNzRg0
	SP5kD9qneHLyeiC4JQIa8wCsxRW01ZmC4C2AY1RkGt1WG8S1C0uKEeqIvSqhMh3h
	4mtj44YPNwNSsex0mGuz+NRtOQCoUt7eFkoFIxtH1p7WX+JV2mR+/47FeXbIW2Ac
	iFD2yroIwGCqEB+i1u0wA4RKCmYqZC/uhWQYWrXFVXnbfrpW9VYmnJcsoJdHfteM
	Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010068.outbound.protection.outlook.com [52.101.201.68])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyjtw77-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iqrpYERebkottGNn+uK4RWm/X18cWzET98OTEsxxzQuAMRu5AjPuK6eh+FtJx0CSUHmp7YIKIHqrnfY12OaUlTzOm2hw3qsMERGi7ifBqcUDOL398nQl6LZ/GbX3TH18qhF1N9y6gvnDvG/UIApxLx7JzstCVxAe2KEw9x+USHyHiuRa6OOj1Z3elfosnCIw0RjP2DZgQ/lGmP0YZgLVtf7V1mgocr+nrKAMMFxw5UyPBJ3OUTvr4e1nxUiPkgDrK9LVVsbtmnLGuV0PeiIpAmOxgT8wH9EUmXRFcIGCaw4zaUaqGyjjJVjFX9eqx4Q4/PNbbtuPCgBNbTQyEU4nWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ppbbGzr2vVB0bqSPNtPwUg8j/XMsmkvIL/pHhKEIio=;
 b=MV/3RP7T3zxr1JX5CLILGNlmshKqM7UKX+Ue+KuSywdRilg6FxWbI+QHbVMCr/7+VhJYeEIlwHhpHrKIxqntNZxU1DXRXLmhsMpFR9xiRRs8psTYQ7qXSMyDsdbMrPq75ipEA/LR1nCEYc12fncLNEkahPQQO4JLKfSqnRqqwijbF6mkZLy9dogpwhQkGD3ZD16Jus4I3asHWIGnOfS6TqtL+lQ3sLZP1Sea8QuriapUx5jwxz7X0pEEEvAZdu6EDO+77PZweuxBuDdHoCUaN2Nbs4FKWH/EUTuvV3yYcfhsHGS5NBH90hA55lTBjwACzmSeOwxKxpYNdmUII7mFDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PR03MB7280.namprd03.prod.outlook.com (2603:10b6:8:12c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:06:31 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:28 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:43 +0000
Subject: [PATCH v2 11/11] iio: adc: ad7793: add firmware support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-11-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=7959;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=2eFfdAb7g0QFwxWy4KA+vD23xck1h/XtVXPc3FuUkjU=;
 b=m6X09+/dVBG3JmncNkoITdD0XstSEthnDjYNq9m2LJYzVn7sLAbTzt5LF77z6CSWMF7cP/lX4
 0eVTkHDpkBbCtOtNI2ZUNJqM40lT5Jod00DaIbSFByoJ5Qylbl0Tqdg
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0041.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS0PR03MB7280:EE_
X-MS-Office365-Filtering-Correlation-Id: 608fcf12-4ec7-40fd-fff3-08df50969b14
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 ADkvG/wnSD2yD89l8JN5EpSMjKNR319VpnYXhwA7ZrgbfL7kDGRAE4W1ZkgeVY87v1MOwB5ART6h9lnPpF3ljtnZqRN5GJNQ7vx7QOa9EBJwohjhpvt9HBNKzJIvamwLYmxFqjbdqAJVQusPT4vQsxeIA/NtlJY88zZkcDS9e2J+z/m8NhaiHcgQ8Rqi7pm1fNxtZBsDZe/BmS/RwdYU4h4A2vRIokHsw4T4fkW6AL7qafKf/c0FpDVJ7j6DQPuzk3pkGB2DBAn5cHHJdZP37PjKuKtJUrvzaaVAf+iFr/vppFrOZsELG7/7HRHAolJjdFQI6d3fUPeXr43FnB97wHEdg7qFXnz7u4iLeLbi/bA++bFruTbKMl3NGS5P+QMpXyduOnFuMBtIO9ruLCsj5eKsqbccvjAcPdIohJvsPba/P8nKnHDZd9Q7UtcWDlyfsI7EdQ8kSbKEU8MalYPvI4TZxMPpnGNCZYl4YN5zAfN8lNao5WPwUCjos+tAJeKmYxr8lcTErBAFbfZVYKv+3nlyuRl5opovj04NIwUaVLXro5/fmN7QEG6D2Rr2okxMzRf7e3bKL9iyfacpPvu3gClCRrAwFkmDafXjyy6FcS2s3PeqJa95tOUZ0taGxZlWJEGVUlsmmvvPURCqhf8KS4qR0P/Yq+XopNN64kgu5gI=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?M3o0eWdnZ0xtaTBFOWZwTFVNZ0dqazJOWEUyc3IybjFiL3lGbjErMSt1WVNa?=
 =?utf-8?B?VkZoci84eWsxTEVDdE5LaUJjb25vWDRQTVNpYzh5UW02RENUL2xjL2xHajdi?=
 =?utf-8?B?elpVRkYybmkxM3hTblRXVkdQR2liQ01zTE8rTE4ydG1jZGpZVk02NzVFenpt?=
 =?utf-8?B?aFl4ejRlUzN1bHBXcDZ0ck5NMlp5Z1BQQ0N3WFRlWnVrOEdtMkpSQVR6ODNZ?=
 =?utf-8?B?QXZ5REpWNVlsQ2cyb0pnTmZnWmFkdlFjSFJPaDRUdFNIeGN3ZU9QTGRmK3Jo?=
 =?utf-8?B?QzF3Rm5UazBXbWZwWmtueEU5UVFOUUhERDdtUHRvZzQ4VFc1dHFVSXdXdzMw?=
 =?utf-8?B?ZXR0NHg3cGVTS1luY2tMZ1B4dnZtOXRyWUZNSkNmSTY4NkFrWmxFUCtZUWpU?=
 =?utf-8?B?aDlUb0hiWCtkWXlwalhYanRURGFRVTR5Yzd6NVlsUmptMXliMGFpRzlaRFI1?=
 =?utf-8?B?bnlCbHJITDZ5L0pvQS8yVlByNHdUR0krVFVkZnFmTmxoRXovbko4Qnh0VThj?=
 =?utf-8?B?dWc3MHBQaG1SczV0dURZNWYzR1FRSzg4bkV2NXVvd2RyNUVxTDJKU0gzbFM0?=
 =?utf-8?B?K3JMYmtMUXc3MTBwNitJK3c3aFNlb1RVRlVOaHJIOGVqREpIbitkQTVPWS9O?=
 =?utf-8?B?TC9lOVd3eGt4ZHl5N3NLMC8vZWlpTkcrWTdCYjZzWXg0Z3Iyd1Rzd21sVzZx?=
 =?utf-8?B?RWFmamJScGJibVEycDdRdG9hZ1BWSytwaCt1QmttR3pDSnpwUFBBSkhxWWFN?=
 =?utf-8?B?czcvTldJNnFQUjNZbzhCYlJyQU1DVW9WMXBQWXZKYUFEbVUrNlNOQ2h2UlVo?=
 =?utf-8?B?YURKTE1TbVZVeWdRNHhiNFFJZkg5ZHQ5RUcyazZQRE9heFFpYjgyV1ptdHBv?=
 =?utf-8?B?NUZDMm0rdWxhVk5QU2liY1BuU1Y5RHR1Q2g1TGJBT0g0bW1uWEVjSitCY3ho?=
 =?utf-8?B?cDRKN0ZRSlRuZjhncTA3bmpiL1pyaVZjN3l0Mzl0TXhLZUhZQ2tmZmh6bWFP?=
 =?utf-8?B?VUJxemR6SElOV1dKWWlrNUN2anZoUXhoQWRyWDZBMnQyZ2hKQ3dzS0JqT1FF?=
 =?utf-8?B?OWJ4T2wyRVlaL0lHVE5RVjBYMjdwZzBoMTNCbit3ZEoyeitOblc5UUtncU92?=
 =?utf-8?B?UnpoN1crMGtPR1JEbmFSOThhbjRtRHQ2OXR1alh6V1E1L0xDTFhCcmp6c2lM?=
 =?utf-8?B?eGYyYTRKa1JnWU50ZWx1SmFZRkpkRk5HMlBlMnRlZC9XSk9ib200RG1ZdVF2?=
 =?utf-8?B?TGZjMlQySmZQOEhtTzd3em5xUDVUeG5BSTFZYXdwTCtvZThqTm0zSHk0ZGg3?=
 =?utf-8?B?aEtBVG1HU0xyaldQYVBMVXhnQ0RuUk5UMU1OUzlGTlRrcWVFamdSaDlTcW9Q?=
 =?utf-8?B?MHFSTkoyRFVBS1A2NnMyYW9UZTJIRGhHcHpEMjlZdW04T0EyanJCZGpTVU1C?=
 =?utf-8?B?R1VmQ2JKc0RrTHBUdktuWVU3K1pOd1NtbHFNcmQzWFdCTmdVekhMTGhWcllm?=
 =?utf-8?B?RWxuOHNZY3A3L1lGMU0zYWJ6Tm4xOUlxNjczZEd3WlJYYXp4Q0JQVGdLK3Z6?=
 =?utf-8?B?N2NOSnZjRnFydFRVQ1BrL1B0Vkl1dDBJQWsrMlBOY0pacVZrdm5ESFFvazMy?=
 =?utf-8?B?Z09WNU1uTGwyaW0zVFpHYjJWaDU0dzVja2lVRmc0RVpGWGZvY3E2cWY5a2FC?=
 =?utf-8?B?WHhGTEpENjh0UjFjeWVmalYxOXhiOFlFMWl3YTBabDAvcUVxVzJsUUVLMHcx?=
 =?utf-8?B?Z0poS0h3QzBlTExsbWlkOEJIS0g1anVkcEdrNkdRWUZPSDgyWUZ6Qk9IT1N3?=
 =?utf-8?B?WU1VL1JaaU0ydEtyNVlqZkFFNEc1eThONGsxRFF0NUZlemVsaGZodkVJeEly?=
 =?utf-8?B?eEVqS0p5eWtqamtqYW5wNElYZk9ETUJYSE16ajY0UXo4WlhEMWJoeGN2Vml6?=
 =?utf-8?B?SnJFZlVqZkYxU0dOQkVzTllNcU01UjBRV0h4QVdWc2U4aTFLN1Z3cnFjaGhx?=
 =?utf-8?B?b0JJVGprK2dWbVNVUlVDRE56alE2VEZQNlFYT2hNdGplQUp6VzM4dUxUcTRY?=
 =?utf-8?B?QVNkWFJyMzc1RlFnZ0V5djZsMDk4bmNNNXUvcVdEU3NVNWloTllnUUtxMlcw?=
 =?utf-8?B?NGZxa1lTZ3hQQTZJYk1PVkNkUFd0VThVaGMzV1dLUjlreU42SUhhOE9VWTM0?=
 =?utf-8?B?UXNGUXQ0Zjh5Vi8zTUJFT0poWVpZZ2JFSkVONW1vOVVFanFTRWRCNldsZjFu?=
 =?utf-8?B?NzlPK1p5eGVDVis1NXROYWFhamxxU1o4b05PcEZkL2ptYlpiTTlKdTJmZTJI?=
 =?utf-8?B?UjdxL1ozS1RqcFExM2lOT2pJMmloemNvWXZBZ2ZOZDRkWG1zamlaZz09?=
X-Exchange-RoutingPolicyChecked:
	ETnsyOcuX8aPGd4lK602JOLlD/f1kHBH7b4S07fIJQS/d2hUYDn+UVbuRcnB2QWkhqszOMZnj6Uokx2gZJ3o+PHUAioejNSh7FPnDWfttP44E3VouHuiyn3YKabX7xrdQiZR0pwtezpjX7q1HkjRL8fej4ssq2IILA+pj2zXLjE18AHx0pQAq/jSrcjAJxzuLBwkc7jOEQx2pfNvXguRdE45pV/0zqIy29gTe6wjScF0F1HQXQ+ZEQ19eRAdJ+C4qtpahHH04sJvUmlf54ini7AVqt8KSE57W7J0VrUqohqUplZIAdhdW81EjNUxUOZDNEiXB3KuF8DvUeukbse7fw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 608fcf12-4ec7-40fd-fff3-08df50969b14
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:28.8427
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4HGaVTOK+1LrHEXTV+p3WovBD3GMQUz0IgkRrxlr2zEpQpKEBQzKUUsuG9Na72WzFMMwoIz54D9ai9Sg0CUTjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7280
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX+U6YJJvmZYgN
 xRuBxXOKIXO5z7Qtj39KSiRmrYv775221X6pqWbEgcxw5OApod8gFTEN4wFf3Hy5FldvNPKZ3D5
 fhoAFyp4TmJpj6t2pQ6jXv0tzlfzcHnBIr03cJleDTcNtHal8/is
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX0mhtc+oncehA
 rPMNLxGReDoWzJ9hB+y160S7y758O4mITUztIU19YvqhT7mDvY2f5r//sVLJIjAbpgvHEp/k0bt
 K+tMJ7dACs4z1e6+lAbYSm3pLBrT770wcNh//BDlaq43uVYmaNufkoQqCAD7RQjLEbaGXRMJusC
 s3+gRD5rnAJawsFrrDAjpEMZJkWTVp0n3RcwdwJEJAujs+59VvQXFVo9wWDtI9Jby5YPvZjeEhT
 nv5p6xd7KgVZ8eZULyQI7IhZ7lXKrCPtdcGDVV1f87NdPp8CaU6UErrms5qq1/QJXPBQsv1KYcN
 Ou9n4F1a8R8d1QDpD3QKUEi0xbNnI7NN3LesBdTFiGwwiULp0oIE+5jtgJHgF+Wky34G4tATuHm
 sssA9Vf0fl6bPE43brfGo3th4KOcabXG4DxibbFp86HWDag8oXKWFDjPfK2HB2jkIUH6OlL77Az
 oCIbdPsUnV35LWwmU/g==
X-Proofpoint-GUID: zohzYQbjJR3WC60sft1sf7a2MFTP-fTA
X-Proofpoint-ORIG-GUID: zohzYQbjJR3WC60sft1sf7a2MFTP-fTA
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b10501d cx=c_pps
 a=mDGR2lWCdzQo6q5c8Yz5oA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=VqxIczFQH1wxf9buxfgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

The driver refuses to probe without platform data, which no one can
provide anymore. That means the driver can not be used at all on a
modern system.

Get the configuration from firmware properties instead, following the
binding:

- The reference is REFIN (REFIN1) if refin-supply is present, REFIN2 if
  refin2-supply is present, and the internal 1.17 V reference otherwise.
  Parts without an internal reference need refin-supply.
- An external clock on the CLK pin is used if given. A 128 kHz clock
  is divided by 2 internally.
- The input buffer stays enabled (as it is at power-up) unless
  adi,low-source-impedance is set, and unipolar coding is used unless
  bipolar is set.
- The bias voltage generator and the excitation current sources get
  their own properties.

Also add an OF match table.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 159 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 144 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index eeeb12bddd8b..a5e5eb17ca95 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -5,10 +5,13 @@
  * Copyright 2011-2012 Analog Devices Inc.
  */
 
+#include <linux/clk.h>
 #include <linux/interrupt.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/property.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/spi/spi.h>
 #include <linux/regulator/consumer.h>
@@ -16,6 +19,7 @@
 #include <linux/sched.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/units.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
@@ -882,17 +886,133 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 	},
 };
 
+static int ad7793_parse_excitation(struct device *dev,
+				   struct ad7793_config *cfg)
+{
+	static const char * const iout_pins[] = { "iout1", "iout2" };
+	u32 pins[] = { 1, 2 };
+	const char *names[2];
+	u32 val;
+	int ret;
+
+	ret = device_property_read_u32(dev, "adi,excitation-current-microamp", &val);
+	/* Excitation pins only matter if the excitation current is enabled */
+	if (ret)
+		return 0;
+
+	switch (val) {
+	case 10:
+		cfg->exitation_current = AD7793_IX_10uA;
+		break;
+	case 210:
+		cfg->exitation_current = AD7793_IX_210uA;
+		break;
+	case 1000:
+		cfg->exitation_current = AD7793_IX_1mA;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid excitation current: %u\n", val);
+	}
+
+	if (device_property_present(dev, "adi,excitation-pins")) {
+		ret = device_property_read_string_array(dev, "adi,excitation-pins",
+							names, ARRAY_SIZE(names));
+		if (ret != ARRAY_SIZE(names))
+			return dev_err_probe(dev, ret < 0 ? ret : -EINVAL,
+					     "Invalid adi,excitation-pins\n");
+
+		/* IOUT pin number for IEXC1 and IEXC2 */
+		for (unsigned int i = 0; i < ARRAY_SIZE(names); i++) {
+			ret = match_string(iout_pins, ARRAY_SIZE(iout_pins),
+					   names[i]);
+			if (ret < 0)
+				return dev_err_probe(dev, ret,
+						     "Invalid adi,excitation-pins\n");
+
+			pins[i] = ret + 1;
+		}
+	}
+
+	if (pins[0] == 1 && pins[1] == 2)
+		cfg->current_source_direction = AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2;
+	else if (pins[0] == 2 && pins[1] == 1)
+		cfg->current_source_direction = AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1;
+	else if (pins[0] == 1)
+		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT1;
+	else
+		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT2;
+
+	return 0;
+}
+
+static int ad7793_parse_fw(struct device *dev, struct ad7793_config *cfg,
+			   unsigned int *vref_mv)
+{
+	static const char * const vbias_pins[] = { "ain1", "ain2", "ain3" };
+	static const char * const refin_names[] = { "refin", "refin2" };
+	unsigned long rate;
+	struct clk *clk;
+	int ret;
+
+	cfg->refsel = AD7793_REFSEL_INTERNAL;
+	for (unsigned int i = 0; i < ARRAY_SIZE(refin_names); i++) {
+		ret = devm_regulator_get_enable_read_voltage(dev, refin_names[i]);
+		if (ret < 0 && ret != -ENODEV)
+			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
+					     refin_names[i]);
+		if (ret == -ENODEV)
+			continue;
+
+		cfg->refsel = i;
+		*vref_mv = ret / 1000;
+		break;
+	}
+
+	if (cfg->refsel == AD7793_REFSEL_INTERNAL)
+		*vref_mv = 1170;
+
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get clock\n");
+
+	if (clk) {
+		rate = clk_get_rate(clk);
+		if (rate == 64 * HZ_PER_KHZ)
+			cfg->clock_src = AD7793_CLK_SRC_EXT;
+		else if (rate == 128 * HZ_PER_KHZ)
+			cfg->clock_src = AD7793_CLK_SRC_EXT_DIV2;
+		else
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid clock rate: %lu Hz\n", rate);
+	}
+
+	if (device_property_present(dev, "adi,vbias-pin")) {
+		ret = device_property_match_property_string(dev, "adi,vbias-pin",
+							    vbias_pins,
+							    ARRAY_SIZE(vbias_pins));
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "Invalid adi,vbias-pin\n");
+
+		cfg->bias_voltage = AD7793_BIAS_VOLTAGE_AIN1 + ret;
+		cfg->boost_enable = device_property_read_bool(dev, "adi,vbias-boost-enable");
+	}
+
+	cfg->buffered = !device_property_read_bool(dev, "adi,low-source-impedance");
+	cfg->unipolar = !device_property_read_bool(dev, "bipolar");
+
+	return ad7793_parse_excitation(dev, cfg);
+}
+
 static int ad7793_probe(struct spi_device *spi)
 {
 	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
-	const struct ad7793_config *cfg = dev_get_platdata(dev);
+	struct ad7793_config cfg = { };
 	struct ad7793_state *st;
 	struct iio_dev *indio_dev;
-	int ret, vref_mv = 0;
-
-	if (!cfg)
-		return dev_err_probe(dev, -ENODEV, "no platform data?\n");
+	unsigned int vref_mv;
+	int ret;
 
 	if (!spi->irq)
 		return dev_err_probe(dev, -ENODEV, "no IRQ?\n");
@@ -911,15 +1031,9 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
 
-	if (cfg->refsel != AD7793_REFSEL_INTERNAL) {
-		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
-		if (ret < 0)
-			return ret;
-
-		vref_mv = ret / 1000;
-	} else {
-		vref_mv = 1170; /* Built-in ref */
-	}
+	ret = ad7793_parse_fw(dev, &cfg, &vref_mv);
+	if (ret)
+		return ret;
 
 	st->chip_info = spi_get_device_match_data(spi);
 	if (!st->chip_info)
@@ -935,7 +1049,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	ret = ad7793_setup(indio_dev, cfg, vref_mv);
+	ret = ad7793_setup(indio_dev, &cfg, vref_mv);
 	if (ret)
 		return ret;
 
@@ -956,9 +1070,24 @@ static const struct spi_device_id ad7793_id[] = {
 };
 MODULE_DEVICE_TABLE(spi, ad7793_id);
 
+static const struct of_device_id ad7793_of_match[] = {
+	{ .compatible = "adi,ad7785", .data = &ad7793_chip_info_tbl[ID_AD7785] },
+	{ .compatible = "adi,ad7792", .data = &ad7793_chip_info_tbl[ID_AD7792] },
+	{ .compatible = "adi,ad7793", .data = &ad7793_chip_info_tbl[ID_AD7793] },
+	{ .compatible = "adi,ad7794", .data = &ad7793_chip_info_tbl[ID_AD7794] },
+	{ .compatible = "adi,ad7795", .data = &ad7793_chip_info_tbl[ID_AD7795] },
+	{ .compatible = "adi,ad7796", .data = &ad7793_chip_info_tbl[ID_AD7796] },
+	{ .compatible = "adi,ad7797", .data = &ad7793_chip_info_tbl[ID_AD7797] },
+	{ .compatible = "adi,ad7798", .data = &ad7793_chip_info_tbl[ID_AD7798] },
+	{ .compatible = "adi,ad7799", .data = &ad7793_chip_info_tbl[ID_AD7799] },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ad7793_of_match);
+
 static struct spi_driver ad7793_driver = {
 	.driver = {
 		.name	= "ad7793",
+		.of_match_table = ad7793_of_match,
 	},
 	.probe		= ad7793_probe,
 	.id_table	= ad7793_id,

-- 
2.56.0

