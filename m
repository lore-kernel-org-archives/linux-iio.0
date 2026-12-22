Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939192;
	b=OQMxNoSyD2FxdAwJVauPcJtgYa23129aYGHBnwgvmRsc8WJBy8LeC/tyIyYrCL5dDmew
	 IWFSeJ+4SWOLpD+j27C5bBBj2L2rmD5iUIllNV7PKgM9ZcgRlYJXlcuc1FHOecFWnkDvH
	 2BXEPITj+fo6RYD67Jn6uyGsUTwi9TnbH46iwSayzTyG34C3CGGZiRJCOVPLQPRmIIFJ+
	 XPPgAbXK4O/gnRFgJYPX+KSwUbVggSCZg6BWdS6TKWEmlN9/jIzY1Lk5KfFh8gbCFo2OR
	 8NMU5uG8f8o5R8cd5M2Bd99j8PcvbpeURSd++lxDO6oLSlLUtxFw+3okMLxJhrUhHtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939192;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kgCpJzpLfm0FII9GyBP32yVC3960uZwz/TZl/9awwCA=;
	b=1eRmikltNXKa7lX8/aR2gREXSuD212Pu0k7EUIF0cjgi+KxUgumaFv7eTNOmqt9mREuM
	 DBwQHNVQR27FGIQtbaes2bSUVFdGCClRD0FPMDy6wtyEqzLSIagGllWaTbvCjIrhZctgn
	 aqFAew5sf8kGh9GdY0CiT/L1BvixQ/r8mACXyEvmJSmoWqqeUCizsZO4KuOanLliMaFvb
	 XFHAAa4L4A5okzvItvRxEHue7Qtoo9zsZ8TvMPiswPfL8fXZ5D++e5InpvpPiJuV/uRwb
	 vtLyWizECZpUanSWyDo0u6cfXZK397qWlNNvBrrwIzyT+mg2RZM8lk+NjfvkFkymjfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="dg/+xLlH";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KBo+onBh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C766606A31A;
	Tue, 22 Dec 2026 11:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C766606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dg/+xLlH;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KBo+onBh
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM99bK5767518;
	Tue, 22 Dec 2026 06:32:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=kgCpJzpLfm0FII9GyBP32yVC3960uZwz/TZl/9awwCA=; b=dg/+xLl
	H/R9GGgPwsMh5AxLJMsHVc5x7wIi4DTCyHvtTuFeZl7PBvr5s5dWDhtIdOzyjnl/
	KsSd8kK7AfYpIAjq/xkfcXTIA36UMB3gIrc94AAMfwpt+CmgtAuw6wSoTAkZw3wi
	qNFHLnQ313RFMPpCQbgSITA2etFtUNeWLDS39aYKYtCGax2aPhvYhHnbTmWInXG5
	UEcYcr3fkoRB6S3fecRi7iKqm1PL41oir3arJz9bp5iHILQ5kgQhvOs70DNZwmbk
	b/N9IfTBtGSSJxJDsL2Y8pPV8MTMHwHkLPbDKbELbUPQ1+S7Yu2mIRJ8W+kufs7J
	ee4PqFDMsuv5eoQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=kgCpJ
	zpLfm0FII9GyBP32yVC3960uZwz/TZl/9awwCA=; b=KBo+onBhYnjAIbDvHF2El
	l/Pk0AobKHyGd74SMTN27A4UGQtCpts5rM3nysnlQDiifeAGefuGfdZxj1HcN+uh
	1KjN8IMrgXPUi+DdKh8+n7d1Ufaqu8QjoOzOH9ezfpZ4L7G1ofjcUGQJzXnZ54vf
	J6riqrX7JOW5xLTFeHcM5V2qKLHbWbPvJeuqpHlwRhrqHQoTeotBb9D+7RBbPmzg
	DiAtdQyNVNWyvK0Tiquhr2mQelb7fJoVlvuZWW7sKmTy5OH2zAnYhN9avV/JW4gx
	d/cB6j7Og7gFABVd6w6ZGnoQ08ft+3DdTCDMagyBCHzt7VZkGDgVWmSQwaUepxf9
	g==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012020.outbound.protection.outlook.com [52.101.53.20])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jqk8sh4fn-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 06:32:57 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vj3pb7W8i/0YEwYgDVim9gHIjHpwchxBMWcbo2S5dIvL8OIu7g3dfzrjQ7tm57gz9joTQqH6BP2xRPYLP9WVcIUskTuL/qdH7h+pOTdZidFCiahWUWBek6rcAiygdx2i1QQGr1pV7XJKcQTWudoGmy0F2QPCMIe2f+PB9ynZOpewkEgX4GmGPMMQhTICydEnS0YYM98oeHQCgfUB4qpccEEVzZGj8JC3vAVnP+hjjo8H/27h1UXKLM+gOOM/0tb1QrWn144RBa+xA8nxTGzsBsBakrVZWdO1CT6EyQZL3/CpcNiI72xuzsBP5s7pj3ou72utF7f6UnxrVbX8gwPR2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgCpJzpLfm0FII9GyBP32yVC3960uZwz/TZl/9awwCA=;
 b=g1uSq0419QQm+Fk9wyrUVoGljrMmWLk4ofvvZyM2yxk7hegGGcfweRtdsl48fbxZwJfyRBQVTi0ytQJSuB90X8nq4H5ftbM6reRsSGUH1k19mvvq08nV2pEoUjGbjh4CNuNJpkALZ/vaRRAHBjSgPMJ3ZIHnc3bonIRgIEh955Mmpp6bnHSbafi0hbqZGQsC3KebzXm2p9rylI5w8frsB0D3JGGnnwQq26Ng+CjYelIHeO+qCxuiHdBNF/ttZoGK59XFEmQHG7RXtrg4PgsijVd2JeHbl01Hqcedtr1OqALPwEgs2C4ASsFaFAZDIOzn0J7ExPWE6/8TAuq2ouCzHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS6PR03MB989139.namprd03.prod.outlook.com (2603:10b6:8:368::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:32:54 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:32:54 +0000
Date: Tue, 22 Dec 2026 11:32:50 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, George Mois <george.mois@analog.com>,
        linux-iio@vger.kernel.org, linux@analog.com,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261222113250.c933a51ba9882a42@analog.com>
In-Reply-To: <64cxbpvyhdut567p4cpkatvyp2ofr5xk4pxlce7tj476ydgbnx@sftp3kb4yhah>
References: <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
 <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
 <20261216145551.c850f5dea4cb83e6@analog.com>
 <20261218181433.2bfbbe6f@jic23-hlaptop>
 <20261220114735.64aeefe9d8a0fb0d@analog.com>
 <20261220124656.111803f2@jic23-hlaptop>
 <64cxbpvyhdut567p4cpkatvyp2ofr5xk4pxlce7tj476ydgbnx@sftp3kb4yhah>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0072.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS6PR03MB989139:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cac9215-81d8-4eee-1318-08df601f519e
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|23010399003|7416014|376014|366016|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003|10067099003|261021135927099003|261026121527099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 VSsGXWgF6gcvmdkTHe1NqnOr6YH1inkc/Ji1xbo+fm88zRJT0dp3dT7YKr2Qzw7a/92aBBRqX/z3JZaZjtatJUGqO+3Fmjp+F0wg+CEQsAyVfswpjJDcdd4HjQTvBj1BkM6o21MFOb0Ol80aMmjMwAEzj49/FTNamUvJwwCmlcUYChYLtzoxdSgfaaKkpKbEj7rewOXisgh+ZHyb8rnLBQdGdaDgqHrjnsFnh3Ja/uO1acip9+1YEBCLxH5y2eK7ABjlurUzoYIfd8Rx2Ps7WGlHQ7c9nyfxVTHI/tOc4z5emz74nAm3ZFaIZnjBS+rxHxLhKYuh3DGSGQGfPU187GuJvoEe8ykGygdVwp2pa9qCin0tK2G/vO/XOdY9Z0xEVwXhmLKlXgxtWMeFE5FrYByf6efbQ+wIK35GjAcYV9yxQLNaruGWy1NJy9u+AiTeRrgat41W7MAvR1rdMWRBW7ozK1A+gvTn461Q7SWq475ObAWxwzaVcQHonPoBw8wWKT+MDSihiyiOPlNCj9D0oBWydfYeCresllHAx7nLZdL3txbaCPa5bd9tkFQFFsHWxSvoqBEETUq14Dj+hE4M73PEKHgXDLB/1tKJvrvguXS0xJ9C31r0hwnJLpM4dB73Z82kG3o3jHfBhUXeEhDf0wsH4CInwNNSu/nA6wQ2Etg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(23010399003)(7416014)(376014)(366016)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(10067099003)(261021135927099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?blFBNGFLODBtUW9taFhmSGFlUmw2cVpCbmRoOXpoWStPNlFqTXdvQVU3YkRB?=
 =?utf-8?B?Z2pvaCt2ZkJBU2JYMjNEZFFWdlZ2YXNEWXVsSGs3RHl5U011bGhzaHdCcHlW?=
 =?utf-8?B?OGJkbmd5UG56TTRwNmpaU1dBcTNZR1M5TVMyL3ZLRVBKWS9JMGtjKzlGREJt?=
 =?utf-8?B?N1B0SFovcmNLNjBVTHMxUysvQlMrQ3JQYzNjemhqRDVMZnBGMmJEd25wRU40?=
 =?utf-8?B?M0pIRU1xUXBRZjdxTU1mRFpxbklVVEZRSnFBUFc1Ymx2U0hrZTZLeDJ5VjVa?=
 =?utf-8?B?QlpTUk5SZlFhRlhwT0pQaXliRGcwcVhnZ3RyVExWRW9JakswVmhrbDRPT3Jl?=
 =?utf-8?B?dDB2VUhVb2V3T1dBNlF6OTY2SG16c0dLVWdLbWp1TEdFeEJWalZrN2pHZ2RN?=
 =?utf-8?B?bUF2VWhza1ZZV0ZFS3ZWMUR4MStmcVpMS29MdHY5b1A1OUdydzJwbFZ5a1Qr?=
 =?utf-8?B?Z0wrTUhIalgvK1JNYy9Tc3YxaC9WdC85NTBsTlNoSnpCMGJ2dXJWMFZNK3NK?=
 =?utf-8?B?M01ZcnZHajZDWm9FczZPVGhSdmMzemllLzFvKy82TzB1MWxnU0ZBaTFqdGR6?=
 =?utf-8?B?em1xWEJGYlF5M1JhWjladUk5V1oyNTJSM0w0cVhxdGJrTlVhdEtWRzRick1w?=
 =?utf-8?B?bFBrRHA1MnJHajNMVGE2MHRKM1h2alJWZE5DZWxkL09IM2gzRml4SEtlOFdz?=
 =?utf-8?B?VGJ6MnNFazdpcWVPTzJCejNQaTU2TXp4SVFPcXErMG0yOGVtT21CZUFCMUJW?=
 =?utf-8?B?YkQwK2Q3bE9WUVJpaTEzWlpISzM3VlFCdWJuOUp5N1ZJZmMxWWNIU2MxOHJY?=
 =?utf-8?B?Q29uaHA3TXF1SmZqT01sM0p4bll4c3VDaVdaZlZ3cVlvL1I5MUwzZFZBMFFv?=
 =?utf-8?B?OXhwTFk2YWhITUk4ZDZQV0s3SU1OREF1RmlIUmxlUUlPeGNsVmphTVNKVExy?=
 =?utf-8?B?T1BmZkloTTBVV2FQU0xzNnBsSWgyWklVeEJBSUUxKzJiSWZJa2ptTVRZV0Q4?=
 =?utf-8?B?Q2pwa3JZT01IbkhkblNPTlpQYkxKYklnb0tQNk4xL0J1djljT0JqTmRxS1I4?=
 =?utf-8?B?SnhmbU9Nc2tPeXEwMWZNdUNsRlRia1ZHMGJhRG5XWVExQXJOOEVuRWFtd2xy?=
 =?utf-8?B?bFRUc1Z2d3BPTkxNaE1QLzFSTFdMRjhQZUN2NUJMNnV1QXZHcitWTUVQTE1r?=
 =?utf-8?B?U090UFNHOUgzM25JMGR6M05PZHZ3QW5zOUNvWWlTMHNLaUxVYnNJY1NwUTIz?=
 =?utf-8?B?QmFuYm4rZjdVRUR1VUVKNFFYUjJ1SEZNanduM3gxLzFmbU9OQzY2L3haZDhY?=
 =?utf-8?B?MU9rOVd6RU9FaDI4Tkdvb05IajJZYUZOSktuZHJNSUFJOWRWUGxYbGR1aFJy?=
 =?utf-8?B?N1ZtZ200Wkt6QUlBQXNldTliWk1WT2taOU45SEZDTTFKV3l4ZXhLcWJWUmlP?=
 =?utf-8?B?WVQrbElPM0lLZFhBZGNHa3hPVGxmWjhpQ2ZWaEZ5emIxWElVTXVKQ1R3VEJE?=
 =?utf-8?B?d2NLT3U0REt2dkdkblVGZ3hQL0FWK0puL3p2NHZtbWpGTTZOR2o1a01Ec3Qv?=
 =?utf-8?B?cmRuQnJOSmp6OFBhMFgwWlMxL1hLUTROcFoyVXcxL1JJZ2dlN1VuV2FFWjAr?=
 =?utf-8?B?bmFaWnIrdkgrN0xyc2xrSTFyZ0h5SUZnNUJVcDZuK3Z3ejYvc2Zaa1RrMDBV?=
 =?utf-8?B?V0h6QmhPcEJhTXB1OS9IYms0NEg1d05uTmZWRlEzWnRWWktHYXE2L01hOHJZ?=
 =?utf-8?B?bkZ5ZVRuZkJaRHErMVRHNFpWOEtJNmtaaDlEZ0k3SkhjcXBMZ1UvNVJraHkx?=
 =?utf-8?B?RUdxRkVaT1pDVjJ5Y2o4aG5oN2pIajB3UGo2VVlWVGhIRndLMzAvMVoyWWJY?=
 =?utf-8?B?TEszM0YxUkVTZ3A0NnZIcDdDQk55di9qaFJWem9jKzhtRzFKa0pMTnord3NS?=
 =?utf-8?B?emVKWjNkelRtaUJhZ09HU2ZiL3hxTUx4WUc5SkJzUjE0YmlNSWpzUEVPeEdR?=
 =?utf-8?B?dHdRM2ZsemFuRzE5d0VmVzRaVjNvazZ6bkpFRFdaY0I5ekhIRjQ2R3ZvNlR5?=
 =?utf-8?B?QUx2ZkNobllRenY3Q2V5MXpiOUxMazlydmsxcWVoWUJNdXNEdG5hMnI0NmIx?=
 =?utf-8?B?dStUNXQxSERTYzBlWXA2L3BrOWhXU2xBM1ZYai9sQm1nNWlDajh0d2VCVEsr?=
 =?utf-8?B?RWJyaGR2Q2JWZ1F4alQ0SEtNRGlWb3FSTnc4QzBFU0F1aU9tWi96aHA4Uk92?=
 =?utf-8?B?NUhSenhyZS9hTHhYZzlWd05IcEtzN0dBOUZrb2xUK2FLdE9YREdvQXdtbVJq?=
 =?utf-8?B?UzVoc1dCVWowbFpSRUhVTzM0YjlGdjBNMnlIUzRyeDdPZUZkbUJUaXlSZTlj?=
 =?utf-8?Q?TRcx+fqXacw60dAHn2Ffkf1EqMgluugVkqx/TL6AJnIjM?=
X-MS-Exchange-AntiSpam-MessageData-1: evhhJMpS8hiNrg==
X-Exchange-RoutingPolicyChecked:
	KcqIB8g9QjoXS+ya0HXN5QTywfQBAHkJs0gYY7Bzn3dVu+yP+PfZfAZ/PlPp9FqZ9xIrA1SRdLb9PEkmvn8ugLMIBSpAxvPrMfl3Ku89/CYBFtBbayEB4aQn+upiIjP60K9/bddgDm03Ur3gFAp08dHR67/At+NN4789NQyvUiru1GiU403YSnQ/70/bq0cEOsZMwszvi4QsS+434JXwBHVa7q9wXaT0j95bKi32EEN74GZWSf5lnCJfSNGX4mWKG54X4zZG/h8ehbPKTp2SO/VO6UHUqkRM+sow7zePP/dU816W00/QLexo2IxmdggLqxhB/+sCQKbcO9Al3Bajsw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cac9215-81d8-4eee-1318-08df601f519e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:32:54.2633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J/RenjDrX4nspdnZhLTnn41L7Ow2XakFm79SVH88M+qcFjFOCR7kwrGRGIu/falE6NHCP8muyUq4P/o+bDaOjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR03MB989139
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX6+6YyEGuAysk
 rWEY3GhPlQrctQ7Efhr9Tu7BrT2b97Z/w1Af3ywdweMIe7nQv7n+Q7hRofVG7YfCfkKk+TV9EjX
 kUd/vvKhEjViWd28cpY5phTcZDYe1PXatG9n531R7yOe6WnhLPUT
X-Proofpoint-GUID: v_CNezxYwcBQ0f2DAT2MnCKZwWSPNPse
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyOSBTYWx0ZWRfX+228IVmFfQu3
 IDazLbnj8N+7gsL1oXrKSjiClz6d58fL8MnIx7xPm2tnS4C2k9i/ph/Kxxt5fxI39RiuxDNg7sQ
 OSZaqAsjVit4KLTHACAFuGw1t4RmmX89dglWmZsEr8sNdU9KwCjdwyp0xy7g1cM/Il3Jby8U+LI
 ztYZ/BxMesRTb64KdbhFQxhnj+A9cn3PQkDgF/VBiRT4mGFyJYeni9NyG6E7DF3Lf1B0KV/lz1l
 un03G4NUR50WSQvd0Q8SVQL6xe2lftkEik9I/siP+tzcW7Tzau7ZIf3jKdJt8gsXPxJj8NjhuFS
 x+RRYzPEpLp01Hh9QM/swezWKIvA8slE/e9BeuI20Ie5CV+YFNaQMNyqPCQhpBq3HGbXOCbM8xz
 B69XaUgOlJJPPK0PchgwetMU1CuuHHKzMnRZ+8bDJEco18U+uWeyN8AYcmJd+Cl3Pv03WE/kgtu
 KaP0ncWIZrJecoTIEXg==
X-Authority-Analysis: v=2.4 cv=FoyQbGrq c=1 sm=1 tr=0 ts=6b2a5fe9 cx=c_pps
 a=3tfckwpITFtzIurveUQz+Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=4UgHw9h3LZBjc_PmdZYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: v_CNezxYwcBQ0f2DAT2MnCKZwWSPNPse
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 adultscore=0 suspectscore=0 clxscore=1015
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220029

On Tue, 22 Dec 2026 09:17:28 +0000, Rodrigo Alencar wrote:
> On 20/12/26 12:46, Jonathan Cameron wrote:
> > On Sun, 20 Dec 2026 11:47:35 +0000
> > Nuno Sá <nuno.sa@analog.com> wrote:
> > 
> > > On Fri, 18 Dec 2026 18:14:33 +0000, Jonathan Cameron wrote:
> > > > On Wed, 16 Dec 2026 14:55:51 +0000
> > > > Nuno Sá <nuno.sa@analog.com> wrote:
> > > >  
> > > > > On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote:  
> > > > > > On 16/12/26 13:48, Nuno Sá wrote:    
> > > > > > > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:    
> > > > > > > > On 16/12/26 09:51, Rodrigo Alencar wrote:    
> > > > > > > > > On 16/12/26 00:47, Jonathan Cameron wrote:    
> > > > > > > > > >     
> > > > > > > > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > > > > > > > +	{
> > > > > > > > > > > > > > +		.name = "calibphase",      
> > > > > > > > > > > > > 
> > > > > > > > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > > > > > > > second user of it though...      
> > > > > > > > > > > >
> > > > > > > > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > > > > > > > Then, maybe I could have it documented under:
> > > > > > > > > > > >
> > > > > > > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency      
> > > > > > > > > > > 
> > > > > > > > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > > > > > > > mask. Up to Jonathan though.    
> > > > > > > > > > 
> > > > > > > > > > This one is 'natural' enough that I think that is a good idea.
> > > > > > > > > > However I think we just ran out of space.
> > > > > > > > > > So we'd need to add a new set of info_mask_* and the available
> > > > > > > > > > counter parts.
> > > > > > > > > > 
> > > > > > > > > > I don't have a particularly clean solution for that.
> > > > > > > > > > 
> > > > > > > > > > Can either go u64 for each of them and have to bounce
> > > > > > > > > > them through bitmap_from_u64() to use the iterators or
> > > > > > > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > > > > > > quite a while so another 32 bits should take us through
> > > > > > > > > > a few years.  After that we'll have to just add additional
> > > > > > > > > > elements and have some.  So my preference is use u64 and
> > > > > > > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > > > > > > for the upper bits.
> > > > > > > > > > 
> > > > > > > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > > > > > > no impact on 64 bit systems.
> > > > > > > > > > 
> > > > > > > > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > > > > > > > it feels a bit mean to make it Rodrigo's problem.    
> > > > > > > > > 
> > > > > > > > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > > > > > > > 
> > > > > > > > > 	long mask
> > > > > > > > > 
> > > > > > > > > as parameter. That would be a massive refactoring, unless new callbacks
> > > > > > > > > are introduced and the old ones deprecated. Maybe that would require a
> > > > > > > > > separate patch series. And I suppose it would need to be done carefully,
> > > > > > > > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > > > > > > > to cover multiple formats in a single type, rather than having this integer
> > > > > > > > > breakdown.
> > > > > > > > > 
> > > > > > > > > With all the above, that might be too much for now.    
> > > > > > > >
> > > > > > > > You can ignore my overthinking.    
> > > > > > > 
> > > > > > > Which led to my own overthinking in the previous reply :). long info is
> > > > > > > not really an issue    
> > > > > >
> > > > > > That’s true; I led you into an error, just as I myself was led into error
> > > > > > by the parameter name.    
> > > > > 
> > > > > Yeah, I know :)  
> > > >
> > > > Maybe given it lead you both astray and I wince everytime I see that in a driver
> > > > it is time to rename it to element or something like that?  We can do it for
> > > > the callback definitions with a comment to explain to anyone confused that it
> > > > was named mask previously then start by having new drivers use the new name.
> > > > Doing that would be less painful than flipping to an enum (we can wait for c23
> > > > to become standard in kernel to do that as it brings enum x : long)
> > > >
> > > >
> > > > It's in there with all the things called masks that are really bitmaps as
> > > > they aren't being used to mask anything.
> > > > Naming is hard, but sometimes I made some really silly decisions!
> > > >
> > > >  
> > > > >   
> > > > > >    
> > > > > > >     
> > > > > > > >
> > > > > > > > I could not help but give it a thought. I suppose that the following scales
> > > > > > > > better:
> > > > > > > >
> > > > > > > > /*
> > > > > > > >  * struct that covers both standard and extended attrs
> > > > > > > >  * (we dont need read/write func pointers for each attr)
> > > > > > > >  */
> > > > > > > > struct iio_chan_attr_info {
> > > > > > > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > > > > > > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value    
> > > > > > > 
> > > > > > > If I'm not missing nothing the above could be a bit tricky. We would
> > > > > > > need to make sure ext_info private value to not clash with typical INFO
> > > > > > > stuff. Or do you mean having combined_attr_info making the distinction?
> > > > > > > If so, not sure it's much better than the dedicated callbacks for
> > > > > > > ext_info attrs.    
> > > > > >
> > > > > > In fact, 'name' would indicate if it is an extend attr or not.
> > > > > > That might not look nice indeed.
> > > > > >    
> > > > > > > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > > > > > > 	enum iio_shared_by shared;
> > > > > > > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > > > > > > > };
> > > > > > > >
> > > > > > > > struct iio_chan_spec {
> > > > > > > > 	/* ... */
> > > > > > > > 	union {
> > > > > > > > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > > > > > > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > > > > > > 	}
> > > > > > > > 	/* ... */
> > > > > > > > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > > > > > > > };
> > > > > > > >
> > > > > > > > union iio_val {
> > > > > > > > 	s64 integer64;
> > > > > > > > 	s64 decimal64;
> > > > > > > > 	struct {
> > > > > > > > 		s32 integer;
> > > > > > > > 		s32 fract;
> > > > > > > > 	};
> > > > > > > > 	struct {
> > > > > > > > 		s32 numerator;
> > > > > > > > 		s32 denominator;
> > > > > > > > 	} fractional;
> > > > > > > > 	struct {
> > > > > > > > 		s32 numerator;
> > > > > > > > 		s32 exponent;
> > > > > > > > 	} fractional_log2;
> > > > > > > > 	char character;
> > > > > > > > };    
> > > > > > > 
> > > > > > > I do like the above union. But this is kind of a big refactor that is
> > > > > > > not strictly needed for having >= 32 masks so not sure if it should
> > > > > > > depend on it.    
> > > > > >
> > > > > > You're right, I only went into it because I told myself new read/write
> > > > > > callbacks were needed. =(    
> > > > > 
> > > > > FWIW I'm not that convinced on the struct iio_chan_attr_info stuff but the
> > > > > above representation of an iio val seems interesting to me. Naturally
> > > > > that sill means a conversion of the existing callbacks which can
> > > > > definitely be done progressively. But it does require someone with the
> > > > > will (and time) to do it :)  
> > > >
> > > > The problem wouldn't be doing it (llm and a few dolars) but the review
> > > > that there wasn't something subtle going on + the folk who would moan
> > > > at conferences for the pain it is causing them for backports!
> > > >
> > > > + the pain it would cause those with out of tree drivers.  
> > > 
> > > True! And I would be one of those suffering with all ADI out of tree
> > > stuff :)
> > 
> > Thinking a bit more on this, we could do it the slow way.
> > So new callbacks that we slowly transition drivers over to. Then deprecate
> > and remove the old interface maybe a year later (it'll take us about that
> > long to review all the per driver patches).
>
> It turns out that LLM agents are pretty good in backports too. I'll see
> if I can put together an RFC proposing this slow transition to new callbacks.

One way that was used before is to do like the i2c .probe_new()
transition.

And yes, most of the transition should be fairly mechanical which is a
great job for the agent :)

- Nuno Sá

>
> In the meantime, I have sent a v2 for this one. Sashiko still has lots of
> feedback, so I would appreciate a review that would focus on the ABI.
>
> > 
> > Jonathan
> > 
> > > 
> > > - Nuno Sá
> > > 
> > 
>
> -- 
> Kind regards,
>
> Rodrigo Alencar

