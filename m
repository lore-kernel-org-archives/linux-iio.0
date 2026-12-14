Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273138;
	b=Dz1l/q3BynDcFlZo8fWjKOaMVof8VAS9E12l84SnzV49tgdWitPqKlSsPU0NTkoOZKm7
	 eYem1rprefM5riP7tFjyRIUd0aT0zUWeav75awk2AQFbqnOcJysAgtp75cVpmzUqyPAE7
	 HYc2DcHQTpeMdDvg/AlIUUPVqAEA0fxW3sa5NI1O00DlXOg8KUK6RIVjWHPBrOQR4d8po
	 L0vySYxga/Cs7/fVHklzHKAi2HqR+piJtT+6cBsodaZwVmWZ3X77BkNdTGDPHuwtVph3y
	 HnTTUH3w74zBvRw6dlnZBuQz4KfPxkE8L3dzG06ky/MttoIy+ZJDQdM8SZRV7eiomuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273138;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0oitnAAWxNhEvEwUq8iHcIkhA5kW8b0HjmyGUU/Glt4=;
	b=bDdUwNkMuyjmbDz9Zf7i6fSPwhrqQvRT9kkYWPE0L2+xzUqq9v37yc96Gd2jd3OOaTBX
	 8/4v9kAznIgo/L3sVKvHb4ghk/F+Bq/pP42MSpzt13iYmOMPQ92Sj8qHUmae4Q0LWYR2D
	 re45n89C8MikeJfyx34s+7CTQRHvsRNiJgNMj5ICkXJ/bZ745w8/As1lYUjCyiaWcRppW
	 JvyJ24JyhNg8gwTzo88Btf6IbhyBepPFlB9COaqOmVcacCDSwjY4vvkWZnJuHqpTfalCI
	 sju7tVxcrlguCqnjbosmCrR4Ccw9XPgSF3Vt6b3qMg1Mba837mMmPWs1SKhXrtqTMfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tTVN4+sC;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TyjeFucC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D1D606A31D;
	Mon, 14 Dec 2026 18:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tTVN4+sC;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TyjeFucC
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEIOZfs1369834;
	Mon, 14 Dec 2026 13:32:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=0oitnAAWxNhEvEwUq8iHcIkhA5kW8b0HjmyGUU/Glt4=; b=tTVN4+s
	CSj5S0kF6QO+xRY8jo/hLUpeY7Pes4jwFeOvhHq3YOc3NJ5hem1p+PTgolUi+uHU
	8Q9xv6leRDPjiiVyEJx9dlLtEAmUHLHxoQybCp1VR/yBLHa0skeS+rShcbfUJ5XD
	sFflSBDsOTJdRkBsEKxIelnlf8cUrn84Esu92ngCZvrcm3NkZ2UiTZ2Zt85EEMh4
	udf39Nrr4smUmmiF397NcO9K0BOziURQNezD7lTkUSUnZOoUQSYsro1oBAv2xqH1
	yhSU9inh3kx9TtwBS+jIUPZbd3RBjfHoQJSJYlRW9NRNOW6QD+DjxH1pFoyZqSfl
	xX97TwiruUhoMtA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=0oitn
	AAWxNhEvEwUq8iHcIkhA5kW8b0HjmyGUU/Glt4=; b=TyjeFucCjBrefSF5UB9RB
	o8KOtzUbSC6LpFonJLUkVA/tSGIOrdBjneunkmjgY8m2o8e5pDYO8rENOweL94t1
	vkqFuU5FQoDj1xctfRFwQj5deT7T9PuU8YaLgdpPnFuLIaAHyO17RqtxRFiM6Elu
	pbBSql6fT96RR1gGRnXwBqnVJBgIi/IWYNSSZWLjRIQrrpHBgz6RJeSkbq27Ld3D
	aXSr79NxjXDkRJeRRb2SVtjtb/LFbceTqSyVonP4PprwnxPUGAUnmVdywongmEh7
	15vjOhQBW2C0/kbhQx7G6B/4sSMcZsTi4in9+wLn1zxvKwpW/TGXR5OaE/DKpP5K
	w==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq880u2-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:32:03 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOYSx1qMgEkPch8pUDHBcE6ZkigZDbmj9k6JB7zMyxvK8ydyaZeglqABBVObiuZkpTW4kiCamTuOFlLlNOQnDTIuNmesbIdo7HyGYesTWtxwgO8AIJvH15AIT5ogsDm5ySt63pNxC0ouYr2phmyphehvEqHfOKPOJDg+i333B2h3q2lCtESY/VGKz48AoX9aJyoMJwfxNw9t4/zbHvaEn8iCTu2cZ+s7HzR0sRvSVH10EjvV0l43YozgLezZqauzIB9vvhcajxbAkkNBfVNuckJrCdUJ1j+YkdBZ2eG+rp4+skMbWNP3PsInpsOJrh91TppWl8k4PtOLfQbfy6FF7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0oitnAAWxNhEvEwUq8iHcIkhA5kW8b0HjmyGUU/Glt4=;
 b=NJ9217vLZo7GHnbDmiGhJ2uhCZE03ut8YOA3nKs0jvyhvrkCUVRAZrv/Ggc/P1fH7gylEZg5NNBKvtKFSdSacAgTUE5GRPBDuEmkp9EFJ3MEpTGs8TXrZM7JbEIoDsSmZNsCR6/a7UO6GhugHKMnZWtAMhffBcRz+fCAYpNMCFFOSAuC0qgINDjr0YivwIDwLrdHtlEUczwlcDVfNtNzn4Lepv3FjaMM5LO2t8doWiSJ8X9o8gi0zxmRTGoQI2B/GeZzaaIQdVJVwFXzvMTgWWryaWRXStAcg5KUB2SmMvN2CTwM+340LWhtJXku0Bjaqk9KC1OTBIRRIkPzWHeOHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by CH4PR03MB7651.namprd03.prod.outlook.com (2603:10b6:610:244::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 18:31:55 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 18:31:53 +0000
Date: Mon, 14 Dec 2026 18:31:26 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: rodrigo.alencar@analog.com
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
        linux@analog.com, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261214183126.d5b222dc3a747a44@analog.com>
In-Reply-To: <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0178.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::11) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|CH4PR03MB7651:EE_
X-MS-Office365-Filtering-Correlation-Id: 88b6801f-9f58-4bd7-701f-08df5a108632
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|7416014|18002099003|22082099003|261021135927099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
 o/GRe+hnAgCXQDdCOo29JR8tA3zusK/t7N9+wNjCaOtqcdOgh8PKQNCfu02MCz3b+FkuwD+24ed20JUTSF/YRDatIF7ZiFspwjhI32Eu/e2NP59eDezmbjQWApFcsToI5vYCcQ0o/PmN0BAGVEeW4SDRNv0769G+/30YH10xIWZGKluYbLfPYNXzhdAWKvsxFdZWN/8f+RXdHESOJ9dEFaVktiNw7G48KPF15HdDzkiAn8SA9Fwl/5N/4mx1danAo8zMjqROv4o5qsZ5xw9zwozSApMmO8amBLJM+ZMFuy7lYdfaatIEt2KbZB9gPYtRmwIT/A7dVnxs/4Vt6qKRjgS2V8TwxdM1lL0e3c9K1ljLuFbLIplI2f28UVqaRmmnqmqY6c/EZUD5OgS2ImqpfRQ/clo9qS1+js0qmoF0FcepjCp0371wkCm0WlwG1q3t4U6ShA6rKxTWuvspNS2bKu9laEguWEgS4cZ47xF2JgMwC0eOrTnUHrHuqowLE4Kt2ssRZ7sS8T1/ASFlfFyHIpsxZetxXJFfpLQPYz5Eo3d6ENwqRPQ0ZAqpcU4OlKsGYavWdXztMT9yOdYobdnptTngygGb9lAlEIrQ5wUmEma308dPaX5qMUZKlw/fvy3Bsi/PSq8SAxoQR3lI57fBF8Q29y3Y9Z1HT/eTqzdse9o=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(7416014)(18002099003)(22082099003)(261021135927099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?QVNGNWZVWUErdDc5UXlobFJFNnFzdnJQU2NlcVlORkhRTjU4ZC9QaW5WMXph?=
 =?utf-8?B?QXhLUU4zbnU3YWFzcHlhVkN4MXZlclNMeG1BSFNRMUJDRGl0ZzBVeE44UG80?=
 =?utf-8?B?bm1IS3hEbmxhSlRJN1U2Qno0OStWeDUwbklOdHFjUWZzeVVYbmRuS3YwcUdj?=
 =?utf-8?B?NzVIQzhyUnJMZE5lVjZlOFJ6SFozbG9TOXY2ZHc4eHJ0M0tjZVdpcndIcE9V?=
 =?utf-8?B?bTlOZUlnbnRPTkJlSUlSTjUzdVBGMXVhU21ZZVVxVm1xRERHV2hWczduSFc4?=
 =?utf-8?B?RmRTUHdQNldWVkV5Z3Y1UnJac2s3T3I0cFdoY1psR2RDcWpueFZnSlRIYlFx?=
 =?utf-8?B?LzVrTkZwaWtpNmVSSGZnRDJMTTdtSFZnK2RmSXdOcEtnM2dnSkVWTXhlTzVo?=
 =?utf-8?B?QVhRVjR2dmtjekY4K2EyblZrU1dxek9LSXZjd0p2ZDBVV0dEUVpVb1BwZ0RQ?=
 =?utf-8?B?YlVDZHlGTi9Wb2lMM2N4b3dHUjMvSjh1OWtKd3ZJWkIxcyt6RGNnQlE5TlZl?=
 =?utf-8?B?ay9Bd0FkL3hCWU0zZlZDYnFmWUdoY1pqTHZjTUdaODduSlkwLzVDSkRMOFM2?=
 =?utf-8?B?cWpBU2dqQjRhZkFiTkkxZk5lRGZmdGs1NUM2V21sTVI1YlpMV1liSE51Nkhh?=
 =?utf-8?B?dEt1QWF0ZHRQaHkvOFNTK3FWK0tkd1VQcVREd0ZNelk0WEVycGhKVWlRQ2tX?=
 =?utf-8?B?bURTbXppbmM2TXJiVVZTVk0xbXhxRzJnWlVodkdFR3ZzZWE1MzBDNU1kdDg5?=
 =?utf-8?B?QjNQalBzQXBRdVJ1Y1c1Z0l2Z2xaVzVGMGlycGFBd1djb3BBVVVpNGMxRXRw?=
 =?utf-8?B?MWZBUDVzUG1WaHFSMXIrajNxQ0hSUjRUT3dnRjh3MlFKRzlXSU5SQ1NYc1BM?=
 =?utf-8?B?VXJkd3U0OGZ5UTdFd1VVQ1FTKzN2WjVBSGl5QjcwWVZlSFgwcVgxQTZuSU5w?=
 =?utf-8?B?ZWI5OGRCM1VCaEVWbG9ndGRSVnJDc2NZQlpHSHNlRTFkWGIydDA3OEVnWVNm?=
 =?utf-8?B?NkphVnB4TTc5bVBsSUUxemR4c0tJdWsyZnFISnVmMzh2Y2ZGL3kvSGNJYWVY?=
 =?utf-8?B?MWtaMWl2NWM4eXNiVGgvbmRmNGgvQUJuR21PSnRXUTN4QXZUSm9ITldBdlVi?=
 =?utf-8?B?OFJZV3BzM0g3ekJ6bmk5QzFCUlZjcGlQSHhxK1hkVkFZMnNmc0o5WWJnWU05?=
 =?utf-8?B?TGdRTHJ0SHJGandIM1p4UjFWUWFnbi9SR3dWellCcFBrK1krTjBmOVdxamVM?=
 =?utf-8?B?aTRNREhJaFpDWTd0UjJkbThNWjFzckxTeTBscjRDdzR3U2FXQ2xualkxTGV3?=
 =?utf-8?B?K1ZsL2ZLZlkxVndnMExhd1M4eWpuUm1lZWlLM2RQd2V5cVkzMnFuM3hVTURs?=
 =?utf-8?B?djAvZGszVXRMaXFnZGI0Y0J1cVFtWGZGdjJ3L2VHQkF3dnRJMmRjdm4wemN2?=
 =?utf-8?B?dGU4WDgzemlEY3dNeEt6WDZkbDg2WWVVMTlDL0VuOFRlaUNWemhpS0w0V0Z6?=
 =?utf-8?B?bGZiMFpDck9SbDdQUE4yMitqUVQ3QTB6RDcya1JYS0FKT1RpY1pTME5PQjEz?=
 =?utf-8?B?ZFZYWGxEaU5JZXB0OEowSExYdWZmR01VMHRCWndXWUNkY2Y2bGtsb21tK052?=
 =?utf-8?B?QlNOM0FRQUhsRlRqRHYvTEkzaFAwSTE3YkJuQzQvVXE0NlVrU0FxcDJ3a0VI?=
 =?utf-8?B?TGFvZWNPUVZMSUhGSWZVT0VzcDBOUldoVHN4VkFJMmMwUkxmTW9zOXlLSE56?=
 =?utf-8?B?MjNWQlA4S0RHNjU2MVRYRlhDYkhpa29Td25tZ0I3RGVnQlhiaVZOQ1BrOWww?=
 =?utf-8?B?TDhibWZyWHBCa25GQnhudHJSSWpJL2dtQUQ3UUxOVkwveFYzdnhFZTZqaXBl?=
 =?utf-8?B?QzRERW1yZ3pEZ1M5YVpmUmdzZDBmM2gxdDN4U2hXN1VRUytYeGZyUkN4V1ZN?=
 =?utf-8?B?SnYvb1BJUGZUVmlWd0w2T1NnSkFhZTEzYm1NM1dvUWpXbk1KeGErT3YyNUFW?=
 =?utf-8?B?R1lvYlh3d1lzYy9La3hxMk1MYVEremlWMDFvaEtzUHdtdjJ1aVVFV3VYSXA0?=
 =?utf-8?B?ZFBIUi9neGR1ZjdQQ1lVNjB5UWlGRlZ1K043eFpUVVJDQ0pMNlpPcFoweVVN?=
 =?utf-8?B?SnMyQTJmSDBFRGlIWnZVRzgvSXVYdTByRklSN2o0MEJBcFhaK3N4by9uSGJU?=
 =?utf-8?B?WHF4cEpkeHFZL1kwWE5QSnk3dUtNTUd0V0tlYkIzVEFEbHdOUmwybmxMNVFV?=
 =?utf-8?B?Zm8wc3RXalBBNUdTeVFyTTlkS2VwTmo4THhmMnlsWWV2bVh0Y1BNbnFlaTBW?=
 =?utf-8?B?Q2EyNEpLWWd5UGVXUXZnMElvK2FPdHJ0Mzk3Yk9KMnNkTzNpVGtLY25DcVdQ?=
 =?utf-8?Q?wkvb3IumZOeFRYLcHOm4YhZ0nk3lcyfdu97su9J143aa5?=
X-MS-Exchange-AntiSpam-MessageData-1: LXY8Z3kgbBXa5g==
X-Exchange-RoutingPolicyChecked:
	LBZYuCekEplFzAHbuJNsquWdM0TgQ0AP5fse04o1CgB7vBNMgY/HTp19SuX+TUchCgyl2v+9F5GPO/BsDoaA9HJlusUeYk/vFmoqKx5uvG7YH/RVDTjPN1gs9RKQQtz6PvFbAm/R4DExFhyYgtYCl3KiDGcAxn15DmjPoBoB7cfoTomlISKxJDzL1uzCK0i6LVAZZfVuivySyv3Gfv3Y3/4lXEcMjFZ8wjYx6JrgO9cZaaAOqr2mSRSFIeIcRXbJVnFnLmPkx2Ikg9X9S3XPc1Yz7hsqcMPXdZgeMW1Z0eiNZC0YqICAfdN+PInzOeVDsjwl0MT2MI6frfTjdOAepA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88b6801f-9f58-4bd7-701f-08df5a108632
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:31:53.0106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PyL8w4Y241PgqaBBQ32c4jCImf/bChaLTO9/twEns4yDuZrpRBFedBFaMgtJEgUHm+PfkUgF8cUhwUOHjKQ95w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR03MB7651
X-Proofpoint-ORIG-GUID: v41VzU7o1mmOj_7OCevGUCDczgPsfroH
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b203623 cx=c_pps
 a=YKnEkNs9mh/nosOxSBBx4Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=b2D545GmcqACC-BcvhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX0OwYjywORRT9
 dkfUzM9BebuzN2Kdzc7sKnfJRVPyrS0BCyE2nedA9fgohHtHcU8QooSOd0PPkUrZ3dQHiw1cIL8
 DiAqVELLQ6zhmB6K6Q/WTfWHRwnrU22TL+oNQ05L1KO+ooVs2Fvpk8vKLZFk2LBv2V8dBXIms+a
 MhwcFCR2SoX83hm1WYKh9KOXvxSd2Obt708yl3ZOtgrFUxVIYDfJgCaBruqqjw8NV95HQcewW8A
 /RiUgghw83dOPVzAIpj+TA3r7WLExo3OH0GjgHKHc1aYtKi7PyDGNaVDMrY6mj75zFe7j0dJwBk
 zwSWCYPwdI1QvFtGSM8x7n/aPM/KRRkCAbaytAiMRptHTl4YlX4b5+FAznUBUAbTXEmf35O8n5k
 kHFawIPxNONCzplGc5CakCFIwG4XCVMQ5fmKcLEA/83D/Tuq+W5ZafeH9ZOEFl+HpcMCE4oeY5o
 pjlxix75ODvucpEyBKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfXwW6L8xgD2fRS
 pE/CGLNsqU3nC3CsPdaWq0TJUi4FQ0w1h2noZkiYVS3ow/uhEB/4V9LWF5r2WBISd2Z7zdCtDoE
 3UU7M+dCYRx3oCtRa7ou1Cu2bRqzNwyXAOsK0dH8OVz+VTzCM0PT
X-Proofpoint-GUID: v41VzU7o1mmOj_7OCevGUCDczgPsfroH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140073

On Mon, 07 Dec 2026 20:07:14 -0600, Rodrigo Alencar via B4 Relay wrote:
> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
>
> Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> wideband microwave upconverter.

...

> +
> +/*
> + * A register access is a 24-bit frame: a 16-bit header followed by 8 bits of
> + * data. Full-duplex links clock the read data in on the last byte of a single
> + * transfer. Half-duplex links (e.g. 3-wire) need a separate receive transfer.
> + */
> +static int admv1355_reg_read(void *context, unsigned int reg, unsigned int *val)
> +{
> +	struct admv1355_state *st = context;
> +	struct spi_transfer xfers[] = {
> +		{
> +			.tx_buf = st->buf,
> +			.len = 2,
> +		}, {
> +			.rx_buf = &st->buf[2],
> +			.len = 1,
> +		},
> +	};
> +	struct spi_transfer fd_xfer = {
> +		.tx_buf = st->buf,
> +		.rx_buf = st->buf,
> +		.len = sizeof(st->buf),
> +	};
> +	int ret;
> +
> +	put_unaligned_be16(ADMV1355_SPI_READ |
> +			   FIELD_PREP(ADMV1355_SPI_CHIP_ADDR_MSK, st->chip_addr) |
> +			   FIELD_PREP(ADMV1355_SPI_ADDR_MSK, reg), st->buf);
> +	st->buf[2] = 0;

I would expect that if spi works the above to be always set.

> +
> +	if (st->half_duplex)
> +		ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
> +	else
> +		ret = spi_sync_transfer(st->spi, &fd_xfer, 1);
> +	if (ret)
> +		return ret;
> +
> +	*val = st->buf[2];
> +
> +	return 0;
> +}
> +
> +static int admv1355_reg_write(void *context, unsigned int reg, unsigned int val)
> +{
> +	struct admv1355_state *st = context;
> +
> +	put_unaligned_be16(FIELD_PREP(ADMV1355_SPI_CHIP_ADDR_MSK, st->chip_addr) |
> +			   FIELD_PREP(ADMV1355_SPI_ADDR_MSK, reg), st->buf);
> +	st->buf[2] = val;

With some unions and unnamed structs you could likely have be16  and
avoid the unaligned access. But fine either way tbh.

> +
> +	return spi_write(st->spi, st->buf, sizeof(st->buf));
> +}
> +
> +static const struct regmap_config admv1355_regmap_config = {
> +	.reg_bits = 16,
> +	.val_bits = 8,
> +	.max_register = 0xE85,
> +	.reg_read = admv1355_reg_read,
> +	.reg_write = admv1355_reg_write,

I personally prefer the bus implementations as the above is an almost
complete bypass. IIRC, you end loosing some regmap things. But if you
dont miss them, fine by me.

...

> +/* The complex IF input has a signal path per band, only one is enabled */
> +static int admv1355_get_if_band(struct iio_dev *indio_dev,
> +				const struct iio_chan_spec *chan)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +	unsigned int val;
> +	int ret;
> +
> +	if (st->input_mode != ADMV1355_INPUT_IF_COMPLEX)
> +		return -EOPNOTSUPP;
> +
> +	ret = regmap_read(st->regmap, ADMV1355_REG_IF_ENABLE, &val);
> +	if (ret)
> +		return ret;
> +
> +	return val & ADMV1355_IF_HIGH_FREQ_EN_MSK ? ADMV1355_BAND_HIGH :
> +						    ADMV1355_BAND_LOW;
> +}
> +
> +static int admv1355_set_if_band(struct iio_dev *indio_dev,
> +				const struct iio_chan_spec *chan,
> +				unsigned int band)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +
> +	if (st->input_mode != ADMV1355_INPUT_IF_COMPLEX)
> +		return -EOPNOTSUPP;
> +
> +	return regmap_update_bits(st->regmap, ADMV1355_REG_IF_ENABLE,
> +				  ADMV1355_IF_COMPLEX_EN_MSK,
> +				  band == ADMV1355_BAND_HIGH ?
> +				  ADMV1355_IF_HIGH_FREQ_EN_MSK :
> +				  ADMV1355_IF_LOW_FREQ_EN_MSK);
> +}
> +
> +static const struct iio_enum admv1355_if_band_enum = {
> +	.items = admv1355_bands,
> +	.num_items = ARRAY_SIZE(admv1355_bands),
> +	.get = admv1355_get_if_band,
> +	.set = admv1355_set_if_band,
> +};

I think Jonathan already mentioned this. IIUC, input mode is DT. So
maybe lets not expose an interface if we can't handle it.

> +
> +static const char * const admv1355_sidebands[] = {
> +	"lower",
> +	"upper",
> +};
> +
> +static int admv1355_get_sideband(struct iio_dev *indio_dev,
> +				 const struct iio_chan_spec *chan)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +	unsigned int val;
> +	int ret;
> +
> +	ret = admv1355_filter_readback(st, ADMV1355_REG_LO_BAND_PHASE_I, &val);
> +	if (ret)
> +		return ret;
> +
> +	return FIELD_GET(ADMV1355_LO_SIDEBAND_MSK, val);
> +}
> +
> +static int admv1355_set_sideband(struct iio_dev *indio_dev,
> +				 const struct iio_chan_spec *chan,
> +				 unsigned int sideband)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +
> +	guard(mutex)(&st->lock);

The above lock might need some more explanation/comments. Why is the
internal regmap lock not enough?

> +
> +	return regmap_assign_bits(st->regmap, ADMV1355_REG_LO_BAND_PHASE_I,
> +				  ADMV1355_LO_SIDEBAND_MSK, sideband);
> +}
> +
> +static const struct iio_enum admv1355_sideband_enum = {
> +	.items = admv1355_sidebands,
> +	.num_items = ARRAY_SIZE(admv1355_sidebands),
> +	.get = admv1355_get_sideband,
> +	.set = admv1355_set_sideband,
> +};
> +
> +static int admv1355_calibphase_field(const struct iio_chan_spec *chan,
> +				     unsigned int *reg, unsigned int *mask)
> +{
> +	switch (chan->address) {
> +	case ADMV1355_CHAN_LO_I:
> +		*reg = ADMV1355_REG_LO_BAND_PHASE_I;
> +		*mask = ADMV1355_LO_PHASE_I_MSK;
> +		return 0;
> +	case ADMV1355_CHAN_LO_Q:
> +		*reg = ADMV1355_REG_RF_BAND_PHASE_Q;
> +		*mask = ADMV1355_LO_PHASE_Q_MSK;
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static ssize_t admv1355_read_calibphase(struct iio_dev *indio_dev,
> +					uintptr_t private,
> +					const struct iio_chan_spec *chan,
> +					char *buf)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +	unsigned int reg, mask, val;
> +	int ret;
> +
> +	ret = admv1355_calibphase_field(chan, &reg, &mask);
> +	if (ret)
> +		return ret;
> +
> +	ret = admv1355_filter_readback(st, reg, &val);
> +	if (ret)
> +		return ret;
> +
> +	return sysfs_emit(buf, "%u\n", field_get(mask, val));
> +}
> +
> +static ssize_t admv1355_write_calibphase(struct iio_dev *indio_dev,
> +					 uintptr_t private,
> +					 const struct iio_chan_spec *chan,
> +					 const char *buf, size_t len)
> +{
> +	struct admv1355_state *st = iio_priv(indio_dev);
> +	unsigned int reg, mask, val;
> +	int ret;
> +
> +	ret = admv1355_calibphase_field(chan, &reg, &mask);
> +	if (ret)
> +		return ret;
> +
> +	ret = kstrtouint(buf, 10, &val);
> +	if (ret)
> +		return ret;
> +
> +	if (val > field_get(mask, mask))
> +		return -EINVAL;
> +
> +	guard(mutex)(&st->lock);

ditto.

> +
> +	ret = regmap_update_bits(st->regmap, reg, mask, field_prep(mask, val));
> +	if (ret)
> +		return ret;
> +
> +	return len;
> +}
> +
> +static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
> +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> +	{ }
> +};
> +
> +static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
> +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_if_band_enum),
> +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_if_band_enum),
> +	{ }
> +};
> +
> +static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
> +	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> +	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> +	{ }
> +};
> +
> +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> +	{
> +		.name = "calibphase",

We already have calibbias and caliboffset so maybe this can be supported
though the "usual" mechanics? I can see Jonathan wanting at least a
second user of it though...

> +		.shared = IIO_SEPARATE,
> +		.read = admv1355_read_calibphase,
> +		.write = admv1355_write_calibphase,
> +	},
> +	{ }
> +};
> +
> +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> +	.type = IIO_ALTVOLTAGE,						\
> +	.indexed = 1,							\
> +	.modified = 1,							\
> +	.channel = 0,							\
> +	.channel2 = _mod,						\
> +	.address = _idx,						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> +	.ext_info = admv1355_lo_iq_ext_info,				\
> +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> +}

So with this parent relationship we have:

in_altvoltage0 and in_altvoltage0_i|q? If so what does the .parent adds
when compared to just defining the channels to be on the same index
(being one modified and the others not). Genuine question as I still
need to get myself up to speed on the parent work you did and what I
mention (yes, it's an hack) is what I have been doing to express the
same ABI 

> +
> +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> +	.type = IIO_ALTVOLTAGE,						\
> +	.indexed = 1,							\
> +	.modified = 1,							\
> +	.channel = 1,							\
> +	.channel2 = _mod,						\
> +	.address = _idx,						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> +}
> +
> +static const struct iio_chan_spec admv1355_channels[] = {
> +	[ADMV1355_CHAN_RF] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.output = 1,
> +		.channel = 0,
> +		.address = ADMV1355_CHAN_RF,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> +		.ext_info = admv1355_rf_ext_info,
> +	},
> +	[ADMV1355_CHAN_LO] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.channel = 0,
> +		.address = ADMV1355_CHAN_LO,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> +		.ext_info = admv1355_lo_ext_info,
> +	},
> +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> +	[ADMV1355_CHAN_IF_COMPLEX] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.channel = 1,
> +		.address = ADMV1355_CHAN_IF_COMPLEX,
> +		.ext_info = admv1355_if_complex_ext_info,
> +	},
> +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> +};
> +
> +static int admv1355_if_gain_field(const struct iio_chan_spec *chan,
> +				  unsigned int *reg, unsigned int *mask)
> +{
> +	switch (chan->address) {
> +	case ADMV1355_CHAN_IF_I:
> +		*reg = ADMV1355_REG_IF_DSA;
> +		*mask = ADMV1355_DSAI_MSK;
> +		return 0;
> +	case ADMV1355_CHAN_IF_Q:
> +		*reg = ADMV1355_REG_IF_DSA;
> +		*mask = ADMV1355_DSAQ_MSK;
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +/* Attenuation in micro dB, from a gain in dB between -max_db and 0 */
> +static int admv1355_gain_to_atten(int val, int val2, int max_db,
> +				  int *atten_udb)
> +{
> +	/* Reject values far outside of the range before scaling */
> +	if (val > 0 || val < -max_db)
> +		return -EINVAL;
> +
> +	if (val < 0)
> +		*atten_udb = -val * (int)MICRO + abs(val2);
> +	else
> +		*atten_udb = -val2;
> +
> +	if (*atten_udb < 0)
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +/*
> + * The RF attenuators DSA1 and DSA2, in this order in the RF signal path, are
> + * set as a single gain, following the datasheet RF gain policy: attenuate with
> + * DSA1 first, then DSA2, to optimize the output P1dB and IP3.
> + */
> +static int admv1355_read_rf_gain(struct admv1355_state *st, int *val,
> +				 int *val2)
> +{
> +	unsigned int data;
> +	int ret;
> +
> +	ret = regmap_read(st->regmap, ADMV1355_REG_GAIN_READBACK, &data);
> +	if (ret)
> +		return ret;
> +
> +	*val = -(int)(FIELD_GET(ADMV1355_DSA1_MSK, data) +
> +		      FIELD_GET(ADMV1355_DSA2_MSK, data));
> +	*val2 = 0;
> +
> +	return IIO_VAL_INT_PLUS_MICRO_DB;
> +}
> +
> +static int admv1355_write_rf_gain(struct admv1355_state *st, int val,
> +				  int val2)
> +{
> +	unsigned int atten, dsa1;
> +	int ret, atten_udb;
> +
> +	ret = admv1355_gain_to_atten(val, val2, ADMV1355_RF_ATTEN_MAX_DB,
> +				     &atten_udb);
> +	if (ret)
> +		return ret;
> +
> +	atten = DIV_ROUND_CLOSEST(atten_udb, ADMV1355_DSA_STEP_UDB);
> +	if (atten > ADMV1355_RF_ATTEN_MAX_DB)
> +		return -EINVAL;
> +
> +	dsa1 = min_t(unsigned int, atten, FIELD_MAX(ADMV1355_DSA1_MSK));
> +

Have you tried min()?

> +	guard(mutex)(&st->lock);
> +
> +	return regmap_update_bits(st->regmap, ADMV1355_REG_DSA_BYPASS,
> +				  ADMV1355_DSA1_MSK | ADMV1355_DSA2_MSK,
> +				  FIELD_PREP(ADMV1355_DSA1_MSK, dsa1) |
> +				  FIELD_PREP(ADMV1355_DSA2_MSK, atten - dsa1));
> +}
> +

...

> +
> +static int admv1355_write_lo_rate(struct admv1355_state *st, s64 rate)
> +{
> +	int ret;
> +
> +	if (rate < 0 || !admv1355_lo_rate_valid(rate))
> +		return -EINVAL;
> +
> +	guard(mutex)(&st->lock);
> +
> +	/* With an LO input clock, the frequency follows its rate */
> +	if (st->lo_clk)
> +		return -EBUSY;

Is this also something we know during probe no? So maybe we can just
tweak the mask and don't expose it at all.

> +
> +	ret = admv1355_set_lo_filters(st, rate);
> +	if (ret)
> +		return ret;
> +
> +	st->lo_rate = rate;
> +
> +	return 0;
> +}

...

> +
> +static int admv1355_probe(struct spi_device *spi)
> +{
> +	struct device *dev = &spi->dev;
> +	struct admv1355_state *st;
> +	struct iio_dev *indio_dev;
> +	unsigned long rate;
> +	struct clk *clk;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st = iio_priv(indio_dev);
> +	st->spi = spi;
> +	st->half_duplex = spi->mode & SPI_3WIRE ||
> +			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
> +
> +	ret = admv1355_get_chip_addr(st);
> +	if (ret)
> +		return ret;
> +
> +	ret = admv1355_get_input_mode(st);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_mutex_init(dev, &st->lock);
> +	if (ret)
> +		return ret;
> +
> +	st->regmap = devm_regmap_init(dev, NULL, st, &admv1355_regmap_config);
> +	if (IS_ERR(st->regmap))
> +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> +				     "failed to init regmap\n");
> +
> +	/* All logic inputs must stay low until the supplies are stable */
> +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> +	if (IS_ERR(st->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> +				     "failed to get reset GPIO\n");
> +

If nothing changed, reset has been the preferred way for the above.

> +	st->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> +	if (IS_ERR(st->enable_gpio))
> +		return dev_err_probe(dev, PTR_ERR(st->enable_gpio),
> +				     "failed to get enable GPIO\n");
> +
> +	ret = devm_regulator_bulk_get_enable(dev,
> +					     ARRAY_SIZE(admv1355_supply_names),
> +					     admv1355_supply_names);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable regulators\n");
> +
> +	ret = devm_add_action_or_reset(dev, admv1355_power_off, st);
> +	if (ret)
> +		return ret;
> +
> +	clk = devm_clk_get_optional_enabled(dev, "lo-input");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk),
> +				     "failed to get LO input clock\n");
> +
> +	if (clk) {
> +		/* The LO input rates do not fit in an unsigned long */
> +		if (!IS_ENABLED(CONFIG_64BIT))
> +			return dev_err_probe(dev, -EOPNOTSUPP,
> +					     "LO input clock not supported on 32-bit platforms\n");

The above is really annoying. Not sure if the clock folks have any
intention of having it fixed (We already proposed options in the past
with no feedback). Anyways, we could just make it config dependency. I
understand 64bit is only needed if the above clock is used but the above
is also not neat.

Bah, up to you.

- Nuno Sá

> +
> +		rate = clk_get_rate(clk);
> +		if (!admv1355_lo_rate_valid(rate))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "LO input rate %lu Hz out of range\n",
> +					     rate);
> +
> +		st->lo_rate = rate;
> +		st->lo_clk = true;
> +	}
> +
> +	/* Release reset, then wait for the digital logic to settle (t3) */
> +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> +	fsleep(1);
> +
> +	ret = admv1355_setup(st);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to set up device\n");
> +
> +	/* The RF circuits are enabled only after the initialization (t16) */
> +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> +
> +	if (clk) {
> +		st->nb.notifier_call = admv1355_lo_clk_notifier;
> +		ret = devm_clk_notifier_register(dev, clk, &st->nb);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register clock notifier\n");
> +	}
> +
> +	indio_dev->name = "admv1355";
> +	indio_dev->info = &admv1355_info;
> +	indio_dev->channels = admv1355_channels;
> +	/* The baseband input bypasses the IF signal chain */
> +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;
> +	else
> +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static const struct spi_device_id admv1355_id[] = {
> +	{ "admv1355" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(spi, admv1355_id);
> +
> +static const struct of_device_id admv1355_of_match[] = {
> +	{ .compatible = "adi,admv1355" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, admv1355_of_match);
> +
> +static struct spi_driver admv1355_driver = {
> +	.driver = {
> +		.name = "admv1355",
> +		.of_match_table = admv1355_of_match,
> +	},
> +	.probe = admv1355_probe,
> +	.id_table = admv1355_id,
> +};
> +module_spi_driver(admv1355_driver);
> +
> +MODULE_AUTHOR("George Mois <george.mois@analog.com>");
> +MODULE_DESCRIPTION("Analog Devices ADMV1355 Microwave Upconverter");
> +MODULE_LICENSE("GPL");
>
> -- 
> 2.43.0

