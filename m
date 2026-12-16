Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428999;
	b=1swWvtKwyH0U0GA3vrRoIHj5TZzYOPDg8QpjKerLqR82rGC5tTkx1lQgmybPMl5hRvYy
	 x5ty60fQO69uV/HqJlB2N8UYGQmNjY37c5fqSalyXBCC/MN5m1fH+o19Bxrf3jw1LEup+
	 hDy1E1vrw4ZpPgt+VCzZAfHLIEVdv8OYzAMkkOKrl4BhGf2bagIBtQD/V8Z3/ZK5QzP0T
	 b7iozS0+5wuuaAHSPUmDY2ORHQad7MHTnI+Y9mBB9nCFmefkBBSI4lnPRAl5Yr5PZc+1g
	 Mutjaa+aq2jiVMfALQDJpnu539jAMbtBPUrHmnX6yGxs3R8AEojo4y0lLitHr0TCjkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428999;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j6HcWvULr+ALfx3nb75/dVd7xCIPSajSsdDucPLQVvA=;
	b=Y8v/awZ4uhKClDzZN9UXRAvVgf5x4KYmNjHMZfLwBkeKIiaRc1QTal4lmNoXMpR4lzel
	 7KqiFmPLr1wimxlSG3F/sK+RYgeSfBtF1RGC1B7kZQLZRH7Zlt85Bbz/dn1rZUBq2Lx95
	 X8cKrd4W8q7ldRdzC2atbwXhBfLMxYizO3xAH53QUc487sT2BVw2SOHMWKwneSwwqfoVE
	 b7d1cIieU7goKwPnikhZ2exU4TORFtz5XgPAK+6V88PVwyPTxRygia3mX+mXXAH3uaIxu
	 lqEb6NLCmcudK325uTPlUeECiCmz2QX1wo5b0S87CJRQQQdrTOTC7WE1fuoJC78XLiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="WYUdbb/e";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Kvfuvav7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6489F606A31D;
	Wed, 16 Dec 2026 13:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6489F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WYUdbb/e;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Kvfuvav7
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBe8dU425746;
	Wed, 16 Dec 2026 08:48:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=j6HcWvULr+ALfx3nb75/dVd7xCIPSajSsdDucPLQVvA=; b=WYUdbb/
	eeqW4O4s9MksF2I/WY+BrmINXW7pFmMS0rdgFMuEd+1yMVks9K//eK49GZA5jEVE
	lgFsIJdIzC9SsKPcYU7eueY0T/rzAUMeIdjGE65ja3fmEbr7SKVZtPpIynZgshRW
	r+dZjOkjh6ULV3NYWPPp7fB7KhP/+buCHxTTNhI/A4MIaRKTaC5VvLvDZK83J9LZ
	EnUkmA90tM9Bjk3rAsWu8106TWvYUK2fjHcWlmPVA0y6hUbnG7rHzLyH/J6JAJtS
	F3ficoHPlhKYHCBuVRYxx6HL2wDiTgp1076itTpPNbtNJW4HumR0r2Cw5iIoYcGN
	E6VRaoJ9U0rDrdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=j6HcW
	vULr+ALfx3nb75/dVd7xCIPSajSsdDucPLQVvA=; b=Kvfuvav7QQezPvVBwFrAK
	5IFcPaaB4yQA2iTNgXxyXBJu4LHiiVGEONMsxV2q8A4B93WoDqZy9s0COIq+L12a
	v4T2TV9WS4zuFIsdT/wzlytnBOtRrn1pcT+PhT7tar9bTQhe805iJqdEMPGaHxoX
	meHha6otC76DutU8sL9vklunQrFjE0Lqkn0xR0nxntnTdq9ipaeBXO57LEL0D3DY
	BIVHvZtSE9L1Y8aQfkMQH8zmeeV6nvNsTj5wA69tbIPUHgvNIhpCx4/4by9qECZq
	K2930uUXGzZPBxy15ibZ5yJJb6UyEQ+c4Vp6tZoZIY+9UZexIjuKT814tKL8ga7d
	Q==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012065.outbound.protection.outlook.com [40.107.209.65])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfqpxj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:48:24 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sGkPV92g46PHQmeAdvGEfQfiiyQ+/IJKpH8YvC1Ta77Z37xqJnM4GOwkUMPwlqq/5s1IfZZFfcDV8fwMpnSsEtk+tRa/a1zVEF5DAUpB8C7ZcGnCojyk8E3LgIPPAK+f1MYZXTHzMfbf9zBU9sM7C00v5vRz0tSsMjHOe7FjwsHF+0fk10wtZM8OfMIlnmnLGobe6xjeU5LFzWikebHVV69ERaOjZ5vLXZGDOpItf+cOT+vJ9YGvVCHPEt9P6wbbY9doNkjxkzeGmZ7/dQ+Yvc0vT5DXsQs+i60Cf/0Ou4LRmntFueEbRs5dZoY54T7P5HMqRfa5U1TDyMar08b8zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j6HcWvULr+ALfx3nb75/dVd7xCIPSajSsdDucPLQVvA=;
 b=eY3vzrrMchc+/Ot1RMk+SaFvY1QrLIXOT2UwpmlJmZtFLmycoVADwbQfZcR8gy5VmKzwGtNn+l+FN/frYRigxd7lyNE72ImutH5We0hjAWck4PZwNng5chcX55XxhU2/W8ps1DjddNsxSIMR2a6gclrEHeU/7LifRpb7UhuvkcGAFfBXXxZLISc66X149fC2phxoak0ncu2HM0sk7wRZSoe3flRQCl5eHRMlUF7BrdIZOou+H6m5EJZiJ7GsZGzN1cMC82Up8+iZZiIN/S5lSAe2uYESFrvIWQr0gpzSMbYOxUkSH8hrd9/90X89JB2578Ww9nLOSJSvGKoEK0/5zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS3PR03MB989170.namprd03.prod.outlook.com (2603:10b6:8:39b::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 13:48:19 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:48:19 +0000
Date: Wed, 16 Dec 2026 13:48:14 +0000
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
Message-ID: <20261216134814.48df5f564e1c8178@analog.com>
In-Reply-To: <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0005.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS3PR03MB989170:EE_
X-MS-Office365-Filtering-Correlation-Id: acb53552-967e-4763-e1b7-08df5b7b3de9
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|5023799004|11063799006|4143699003|261009223027099003|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 VIjFAe54DgNcrzDgGBXpH9IFZPSKCZYvlEvVhunvYcc6DUeRVx/AGsyV+0M8GcQzZ0P5ZNNcIMUWrYWEJX9SCz2NGj4CdYCbQo7nTBtLpBXcTJv5qc7IJVWf8Cd8BbixloXzriRhzhpXAWmTC33hi7Hve7X4ThgCBgBADECgOvEe7i/LM0W9IIvx8qAgmpRAG05OyTCQ/hbQDYuj2rp8FrxMp6SPVnfDMVqlArCjJODKtY8c2i+AFKyIh3zwQyzTgjua2KSiap+MkrGLo1cyiM32PtjwpSeR/XxytmtlR/McM/fpb0gpGdSFRQDW+QUerGGHTVOR3fPrib1Rt+GrYi37GbL+wGiuigjPgoTncm/8cCbWMkGVfAf8zkcR+C95koZ2HLQ3qZZ2DuyNIoAdax5uVVjIjd2sCIvXAUeShSpUGuQIpWkT2vtju4dRiDwKKitepvwy76NBBPD62JsC5iHJ8s8WEtFrf5N6+ag12MDFy9t0B+DuKt8pv/iStcXIIhqHvIc8fswJ+rkhzWjBX/J12Fatsg3OWzseaturdr3KhVA+HbLOgE04R1Re+JtiD6kFCPA9aphsXCva1yT7wwMQ9Avz6gc6QIO4thGojJJGHOp7IdXbwNgZTUiYY5TiEGnvt/OFXrRC4mdHzvPYVrCYYdefEEVoEE4Wq9uP8L0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WlNqcXlWT3dpUnQvUVgxcjFMTmRRRHZtZkZIUk9jV3NSK1I5dHlDQzNKTG1K?=
 =?utf-8?B?YUxpdXNrM1BpQ1pQSWpVTk9aN3RCN0x6Y0ZEek1adi9XSXROSGdXRm1DMFBr?=
 =?utf-8?B?bXRsb3E1MEd3WUFPOGkyV2kwRUZXTkxSSUxaa29rb1Btb01oOUprQURxM2Jy?=
 =?utf-8?B?T05CQ3BJK2NFRXlmRVlha2pGK2hiUi9TNTc3TVM4M3Y1Qjl5VUUrek5EL2ZP?=
 =?utf-8?B?NHliSlZaeGNYbjVlcXdxVUxyN3hSRVBZL2U4U3czZ05LdWc5UkhHck5yZGl3?=
 =?utf-8?B?N1JKVkwyeVhhb3NlSTNmT1RDT01neitEdTByZVFnVFo3bWYxcUpyNE9Kd3cr?=
 =?utf-8?B?aEZTeDQ2N1hxeDlBdThEK0lTYWI3bXlYQ1gzUG9aMzJ3Y0xtKy9SUWY1Y01P?=
 =?utf-8?B?UTArZUlEWUh6SE5VMUQyVFZYeWdXWjdGdlRicHQwWVpuQ0pNNDl1ZG9BSTU1?=
 =?utf-8?B?MC92KzNWVFRXMHdoL1dzZUNIREI0U2t3cTd2UzcrUmc4ejFsRWVLOStDbkJq?=
 =?utf-8?B?Z1ZzUXd1NmF2a01CYzhEcy9WZjdxT2ZSQkc4aDZYYnVGdlU0T0U4dGF4TFVB?=
 =?utf-8?B?bDFTdzJPQitMcFVpTjZkbDNZVnlHUWFJSGw0S1ptaU1GZ3NNS2ZHK3lNa1lP?=
 =?utf-8?B?YVdZK1J0ZlI1UzQwaUliTXlMWU9YU1pPMGlrbXNOU0hxSTJPM1Y4bGM3SGpu?=
 =?utf-8?B?ak56eWpxVVRNQmF4T1QzKzM5NHRiWjNndXNGSDBrZ1BEZUZmZU9Ea2FvWmU1?=
 =?utf-8?B?NmdWbTgzNlFsZ2pCYXVzM1RTenFqT09EcFE2K0Z1b2FyZ2VzWnRUV0Jqd1Zj?=
 =?utf-8?B?LzNXaWRVMTlzRUdjZUloQzJmOGlqR1U4c3IxbUxFT1pheWFWRTlkRFMxWmt5?=
 =?utf-8?B?NWhQV3ptTmJoYkN6WDBaSnZYYyt0Rm1WWlp5eVVlZld0cnBxNlRMRUlaYThN?=
 =?utf-8?B?WUsyaW9mRURpMTA3K3M4cXdDR0dSSkl5WUpBMThHQjJGMlJwYUxhVFE3NzN0?=
 =?utf-8?B?T0pmTVpFZGpSaXREdVkxR09DaWVoMzVPMkFmakk5TmdnaG9pa21qUFNXdGlm?=
 =?utf-8?B?MWVuR1pRTEt2cUE4dnpPQTdKeHF2M005UkdUUmR5YkZRdlhqTjcrZFZ3akNy?=
 =?utf-8?B?YWFkOG9jeWN6bytOTlgvSU5KWU5XNmh1OHlCb2d4Wm9GT2hLWnNSY1p2eGZ6?=
 =?utf-8?B?ODdYMGhjL2pUR2RpcnNEZkJvcDhuR2tMNkJCc2paV0FIUkpGYnFUanhOZTQ0?=
 =?utf-8?B?YVdMKzdsUUxSRFpQOEkyMHQvNjNWMkpCNk5XRlozbVVveDZudFRTL2p5eUN4?=
 =?utf-8?B?WnpJOTh4QTltMjkvNVJ6c2IrRXEzZnJrZktyUE9OZnVER1QyTFRmTzVoV0V5?=
 =?utf-8?B?WGlFekYyby9ieHBGZllSUU8rTjBWTWxRc2tIbTFLTmJMNTQ0M1YrRkNjU2hT?=
 =?utf-8?B?NmowSm1mbEFFbjc4aXNKQmZMWHBsSGZtR2FOYkZmQjJlUW5lUFFXU2thRWlk?=
 =?utf-8?B?UjdtSGpUc2FuMS9pWERhWEdma1pBdVlMdWlDcHlVYzI5UklQZUxBQ0t2Qjds?=
 =?utf-8?B?d3FIMURxVlRBRzI1TW9rK3VLTEJ5NnhZUDhESm10YWlsMXBrRDk0MUFuZS85?=
 =?utf-8?B?M0doOThWb0VJVmVhQWg3dWJmcjhkWlBicm45SWRzTytqNHhEQ0Rxemd6R3BE?=
 =?utf-8?B?NGQvenltbGNIcHJKM0NYMmZFeHR3dzcvenl2a1kzZmt2SC9iNGpKWStqeEUv?=
 =?utf-8?B?MVpuQkdRT0lycWNLSEVJTjRzb3dCeXJDYlZPTjM0dGlwYlBFMzg3aExjQ2Fi?=
 =?utf-8?B?Y2hDdmdnTmNoK080ampNVXlqT0R0NXJaN2FuMlRUenJrREEwcFVLZU5ESklL?=
 =?utf-8?B?TU44dE9VSXJndktPL3pnR1dJUUhwV05hR0VBbWx5eEtrbXZMbUg4WGhmbloy?=
 =?utf-8?B?ZGk4cnExZnZHYjlKNkozQnhFQ3lMZVR3ZUYzVHBnQlg1Q0UxQVUrZEJGdzU4?=
 =?utf-8?B?NUlFcG5DNTcyYWxrYTQ2VXAvUjQ3K1diUUErN3NOSVR3TldmQS9Sd2FGc1Qz?=
 =?utf-8?B?Z3IzMzRROTEvaVJlejJlcEhUd1M4OGNKd1N0ZUJPZ1I3MXlCcThZT2loSFhJ?=
 =?utf-8?B?NmJZcThZdVIwOFkxY1lycTJJVFo5MlowSEtMQm1oZXFvQjZxM3g5YWdrbjNy?=
 =?utf-8?B?bUJkUG5ES2ZjYW45SkJKcXFKTHJlbGo3Q0pDNTdOTHFTbVFESzMvTVhGNE51?=
 =?utf-8?B?aU1pbWRaK0VpMVNmVlN2MkRDanNYWW4zV1Qva1RPVlpiOERYTEhVVFd0aS9V?=
 =?utf-8?B?SkY4cjgybUFPcEdQc1BnTHhwQ2F6VmMva0c4ZFRLSTN2OWtJK09sUT09?=
X-Exchange-RoutingPolicyChecked:
	hdJ9cD5i8pUYkip+/Pr6GQejEtDRtZY9TyYb5g4gG9plwG2y8bEu9WF93s4s+8uahWA7B+RHAGcCuvkQe2rm7ghOl4xdfYLh4xjSCSdfkDaQXfh0Xt3J4vcFu+cB71+Jeypwd2uxWlO02jkbtEmFSF0ypn+MCDEcbFroO/kWTtv8Ws97apQRHV5Ds8gVvWtEzb01ysBjwKrPnicWes0FRx1Pa1IoVY1RaoIpRNUNeICPchVRFsMfPSfwBXzgcKt6lXwnB58g/1DwC+Aqgsyre3V3zJqEGiHtedehMAMhfwQLG4YNHE2x5fuXOmGAn2l6sMvxdvCzwMpLzTxytJLPUg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acb53552-967e-4763-e1b7-08df5b7b3de9
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:48:19.0033
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iKYZcMnXKz4RML0okqd5CoCe+eG0rnUAvvlk7YTTXXeZstBq8zw03bq1j9PAkAlOQbKxoik/+FH/o0eHP1e12w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR03MB989170
X-Proofpoint-GUID: Plqn2crh-2W1YXs0ZtpVFypR_QYus57g
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b2296a8 cx=c_pps
 a=uEqrJT4jjddHaitOG1ym6g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=RJYC3i2ahsg3iXdtwv4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Plqn2crh-2W1YXs0ZtpVFypR_QYus57g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXxt4OIzEch/A7
 zDu4vCXs7Xkc+59GdUWOUGkuVheh93TpM/HR2K3XCejS8ZdYjTOlfP1CIQcXXCyxSlClTYYm3bd
 ezr6zG3BILg2RDl+E9OZALEGmYbLPxMFOKsXGYB/I06ZgTFjMlXwh18NzBokZj/3rrs5oh2a9d6
 lpviSyJPyP7j5GxyTfSyHnwn1y+0sQysrwoUqYWpnLVBmHqDSkUfVS65ayVJRGqhToPq8RiP2Nk
 5arUAi/hQRfqIjXIwkOF6cLLv+QvsSDoFxUK3CCA+r77nRdDNVwyjplrSYxW8o6tIOYob6Sv1uc
 TCyOQ4zJTl8FOHTRPXsTc9fPs20Fpuyj92/M8hEq+Z2TkNmA6tq9PyDrCIUi0XN9l799xmknnN0
 MBLZGh2QNmk7742NfGoHQ/84SZXNjiBDzoj13psrg5s9MvlJ+EB8xG/3pJJ1B3934Nok2goRr3V
 mligmMJumD84lzIjNuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX2sBYV3zVnuSy
 zCRXZkqyNuWi/73m8cIKv73IeVYOUds1AI+CUEeOSC0CFFhh1ImhR36t9dmu5PDSgaRmbvhrp0/
 p7/CxPKC+fxrapaZyP0ylyPda3UjXSQAZssJqnx+piw/js9fNC9u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160054

On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> On 16/12/26 09:51, Rodrigo Alencar wrote:
> > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > 
> > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > +	{
> > > > > > > +		.name = "calibphase",  
> > > > > > 
> > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > second user of it though...  
> > > > >
> > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > Then, maybe I could have it documented under:
> > > > >
> > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > 
> > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > mask. Up to Jonathan though.
> > > 
> > > This one is 'natural' enough that I think that is a good idea.
> > > However I think we just ran out of space.
> > > So we'd need to add a new set of info_mask_* and the available
> > > counter parts.
> > > 
> > > I don't have a particularly clean solution for that.
> > > 
> > > Can either go u64 for each of them and have to bounce
> > > them through bitmap_from_u64() to use the iterators or
> > > add more unsigned longs.  I guess the first 32 lasted us
> > > quite a while so another 32 bits should take us through
> > > a few years.  After that we'll have to just add additional
> > > elements and have some.  So my preference is use u64 and
> > > have slightly more complex core code and set with BIT_ULL()
> > > for the upper bits.
> > > 
> > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > no impact on 64 bit systems.
> > > 
> > > Whilst I have been assuming we'd need to do that sooner or later
> > > it feels a bit mean to make it Rodrigo's problem.
> > 
> > I would not bother. However, read_raw() and write_raw() callbacks use:
> > 
> > 	long mask
> > 
> > as parameter. That would be a massive refactoring, unless new callbacks
> > are introduced and the old ones deprecated. Maybe that would require a
> > separate patch series. And I suppose it would need to be done carefully,
> > for instance, instead of using val and val2, I would have an "union iio_val"
> > to cover multiple formats in a single type, rather than having this integer
> > breakdown.
> > 
> > With all the above, that might be too much for now.
>
> You can ignore my overthinking.

Which led to my own overthinking in the previous reply :). long info is
not really an issue

>
> I could not help but give it a thought. I suppose that the following scales
> better:
>
> /*
>  * struct that covers both standard and extended attrs
>  * (we dont need read/write func pointers for each attr)
>  */
> struct iio_chan_attr_info {
> 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value

If I'm not missing nothing the above could be a bit tricky. We would
need to make sure ext_info private value to not clash with typical INFO
stuff. Or do you mean having combined_attr_info making the distinction?
If so, not sure it's much better than the dedicated callbacks for
ext_info attrs.


> 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> 	enum iio_shared_by shared;
> 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> };
>
> struct iio_chan_spec {
> 	/* ... */
> 	union {
> 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> 	        const struct iio_chan_spec_ext_info *ext_info;
> 	}
> 	/* ... */
> 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> };
>
> union iio_val {
> 	s64 integer64;
> 	s64 decimal64;
> 	struct {
> 		s32 integer;
> 		s32 fract;
> 	};
> 	struct {
> 		s32 numerator;
> 		s32 denominator;
> 	} fractional;
> 	struct {
> 		s32 numerator;
> 		s32 exponent;
> 	} fractional_log2;
> 	char character;
> };

I do like the above union. But this is kind of a big refactor that is
not strictly needed for having >= 32 masks so not sure if it should
depend on it.

- Nuno Sá

>
> struct iio_info {
> 	/* ... */
> 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> 			      struct iio_chan_spec const *chan,
> 			      struct iio_chan_attr_info const *info,
> 			      union iio_val *val);
>         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> 				    struct iio_chan_spec const *chan,
> 				    struct iio_chan_attr_info const *info,
> 				    const union iio_val **vals,
> 				    size_t *length);
> 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> 			       struct iio_chan_spec const *chan,
> 			       struct iio_chan_attr_info const *info,
> 			       union iio_val const *val);
> 	/* ... */
> };
>
> There are trade-offs involved, but all of that should cover every attribute
> we may have at the moment, plus, it works as an extension without driver
> refactoring.
>
> -- 
> Kind regards,
>
> Rodrigo Alencar

