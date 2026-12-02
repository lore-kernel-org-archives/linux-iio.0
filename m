Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211040;
	b=PEuPfbDQJwd2ilEFIhdlEygu9+8X0oK8grkTxmXPV/l4k+A+B47zW4Nb2Ld634tQhO/U
	 F6U8+DRWa6PLDQ8b1Xz5YsVBdyAdDVYdIa2Xu6QF0S6eYBcyDdLmDuRBlSnOpUV+1xa60
	 G1cJFBwmUJjEg9kGRkr0nGU0RtPGlhwaZcYrtlbZMQox8hKMiKJEh33XonCJhkSQZEB6z
	 ewtesQ4PNlyuIB96Lb2iR90knndgEbn7DLSNkQhNqO+PUL6Eyeff5oCZ3hEoaabnVS58E
	 tJ1w4cW2dm+BPQAYZWBQGwajabvsegK4OMb/B9yyT4CqW765BWTTOB5eTwNB1WN6aWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211040;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YFrs74VeYOs+1lYMia1VKr6fnnYPcvlOyU7GPlvo1N0=;
	b=VcCVOIwfyTA2aTA7rYd+gcatQIa8mdPOUDvp2VwctDhHJs4JpkvTaX+bler7gXUCRhG7
	 /tKoMZCgBRTvygDQVZbgYjZLaDpOULAOp6n5ZNI6zWY+3baV/wLFrlxZLOOmlQr/0Nt43
	 DiXm/M/tCouhUCmHFt3d6Av+1eGXQtxaJTvm6TFPJZx87QjHMz3eNWPJeZYJfZUdZf0Tg
	 YYtKNQVJwREWo0p0o3Sxnc4oG3cTi7N0nY3AzI3Pw81SL7FHSZcXsRayk/dyj2a9hRbkq
	 fhnHV+e+FmEtKwbzimIZC4GbM1XL7WB8d6VwoX7pLBKll+iPdKf4G5ExE2VJX0PnP7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=t9rayHuO;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lgk59Eyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27BD606A31A;
	Wed,  2 Dec 2026 11:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=t9rayHuO;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lgk59Eyq
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27lbFO2646423;
	Wed, 2 Dec 2026 06:30:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YFrs74VeYOs+1lYMia1VKr6fnnYPcvlOyU7GPlvo1N0=; b=t9rayHu
	OA+M0z90VX57/5CXuY7uRnzPyjQPDA7Jo/uSzcKpi46NHwaFC2zN0zZCk+AHGA7a
	lDw3BwMkK2g8u1hvG3BSqZwV/DweAeWZaPprbFEvg58jHqyyFQRDqwt39HmSqOKd
	Q1Cog4dcV1P8TBgP32tUxQ4/cbz7ddd5ky+E2rN7GXlTGU7anm0vbfKcwm/VcOc6
	Tzix1xON334loiLc0ooHjxDfdGw8tTMIURbXkifhKeqgR03S3xAAWMCWp8+gBIHp
	iO14FBeMVKAYu52J/FUy9mAstg4gQqQtsUkCwgzfOpZ8FzflDnZGn9LCNC6SY2YV
	VxYS0Ym0m7IL0WA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YFrs7
	4VeYOs+1lYMia1VKr6fnnYPcvlOyU7GPlvo1N0=; b=lgk59EyqP3aVl9oQMXbaO
	09j8gGeXDmQ0v1uxWA/BROuGrJKr8i0Tw38Ow4RyuYtsvNxAmhpWaGTHp88Gi97k
	sT0ri61Arn0LBt7oB3JdF8cdOrQ00Jdrs1IXtDJXGIMrVmjbCrkqg7ygsYTry8PM
	47BFUgm8Xbc3YK20+IJB4+9r6xG6Dcu41VH2EEPRHoXDcZLV4Osb1HDz06keNWNC
	rLHE06VGEm6cvhnFkQb+vTd0h3u/BbhPWf+pac8qT96ZXZ7xGEeptyg2AT6mKTKT
	0ja+pl2IUg+mezs15ICy7bSAOUqfidcR8TyKziLXwnC/fNSy71Xh4+iGCOh6AuOF
	A==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010025.outbound.protection.outlook.com [52.101.56.25])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j9mga9bhh-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:30:22 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pH4Qosy6tvCD133EXYv9FsY5WV1QDE0HL6Js7+/qyjP8rqJXC1cjWyV3TDosKXRG47n5/Vq3RnRN6nnb8c4sGTOmuxAu9tgYlxUssG9nuZnBIR0Ijp8WnO7baVPDvyTNUxjaV55/VsKoVlPxWlf9bGUe5F6zOWaU2PptSyvwbTCeWZU4eROqTYaIbzeQCyWFKSFLkF/9cB4BIjv+1T/iDZhlKQsTuNS4AVEhgZmJI74aSlK3Kgqv07njaPxKXk7J8qazbgAGlYzfRCEBod0XzttIbpfOI9wjztk0y4nlGQw9OaeNU3TE4R+Y2oQh6j3/sDA1JF35LquNArQdkr4Rzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YFrs74VeYOs+1lYMia1VKr6fnnYPcvlOyU7GPlvo1N0=;
 b=T2veRszBOoXRAdeL8OvjN/J6OFKuR97vHqBI09y0lKiFxTm6TX6LALKJx0vO0izsUoOABukk3jA4bUARAJZ7FfGviI80PuALbbaR/WWQKWz6UEMtxUwmWLEHVDPyAQBbfx2ajR7K1w5o/s7/KXqyltaNsVOTo+yuIH5lmY3DM9GdGEOMLXGyn+b/dVjO+GT1uvLdF8T+1dlEyU4X2Tc1OjOvfAfRR1qzItKcN0Y7KM1P/rOYXsbx+DJZm20JMwz5RCVAcOZb6ZVkAKWXKoIglJ0Kob7kU3ws5LgLO3FtzyYwZ7kPAsi1c6k21mNlJ9w8UTvatV13LVKGelfgok1OBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ2PR03MB7404.namprd03.prod.outlook.com (2603:10b6:a03:559::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:30:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:30:18 +0000
Date: Wed, 2 Dec 2026 11:29:57 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 12/16] dt-bindings: iio: frequency: Add AD9523-1
Message-ID: <aw_wbiQ2qDMBuqHx@nsa>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-12-9aee15b7a7a2@analog.com>
 <20261130-vindicate-sitter-469f8822d728@spud>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-vindicate-sitter-469f8822d728@spud>
X-ClientProxiedBy: MA3P292CA0035.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::14) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ2PR03MB7404:EE_
X-MS-Office365-Filtering-Correlation-Id: 573abc32-84d2-4f4b-a1f9-08df5067a4ab
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|5023799004|4143699003|18002099003|6133799003|261009223027099003|3023799007|22082099003|260925021911599003|260925022911599003|10067099003|56012099006|260925021311599003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
 IiP4ByQRsZW7K4sHEY67/n8wChzDhzPaarQl1ps64d8Rjjj8D5S+j/8J37WrhTSEH6OaC0GAloyA/pqGAoLVtCIFPcJ9C1SqW0v3ixtEc+MvewfrNKYOKsWMUIiHvbNjtfX8MmhrudKlN+7A5sAHym/oHUeY9GwArvAEekoW3ZZ68xPBJjRCxAArEAPQk2GhXdn1DWhyPH2mjbZoJch0RlRv/VtyOKKW6xfXodubYL2norELZeyiK1vONuWfvexzpT7txPT/dP6nO3WZvbDas+rbv9n6XSNwAB8UeaPpcJapFpPbhPXW4oKdoyOjLgI3r4Ouu57EjItG7t35gOW9rqfDwmocVaUQZyRw7ArXF4E+kGIM8uSv5WJPKQ7f534LHzbCvcelYbcAyj3dz1NSKE3EQhEzcQM8eX7VcjbTzhav+3rrLKdnqYFbINplvIhK0yUr9y4jGbE4LE2RroGLqSBxsUnWGYMJJppqvC1cp+PiQ6jmTt0+CCMTEQ7MaovJsT04qtmPAyChM3V/368QzlKbIc9ARwtqSB4TNOIdJsWHK14Hn8te1K99YmxBoZyiqXz7d97Vo3pgX4LJ2a82zjXXzegdzffhgBJ9rNgDqLc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(5023799004)(4143699003)(18002099003)(6133799003)(261009223027099003)(3023799007)(22082099003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(260925021311599003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?MmVsVVpERFlxS0g0Wm5ZTUNuRDBLMk50NWIyWEJQVm1RT0lLd0hwTjBlcGpX?=
 =?utf-8?B?N1hLVGhxQ251QWJ0aVFNMk9FNWhmQ1lsdWVzaVk5dEF2UG9XWU5QQlhaRCs3?=
 =?utf-8?B?MVh2d0VZTmFHSzZVRDQ4cnFtak5WVXBxRDVaeWJhRzlPc28zTTd2NzdHYlRk?=
 =?utf-8?B?ekJJTTM5dUNYWVdsNVdXOUlKWWdRR09nNmQzWm00M2poeXkxcEhheTN1RWY1?=
 =?utf-8?B?NWpiRzRnT1lodXNBZ2E5MHhyUkx5YVowOG9adDBZM1g5aDFQVlZ1Rk5veE11?=
 =?utf-8?B?WjVSKzVWelQ5anJoL2xHeklCdGhOaldENWJzb0w2REFwN1FHQUF5L25uSSt2?=
 =?utf-8?B?K3pEUUhKYzJ6bmFteTJGWDRBa2M2aHR4OHpucHhLeHR3UlBiZ0VpbUVmZC80?=
 =?utf-8?B?SXpEUDRST3o4QzFEcVJVMUdXbWE5UlNyaVFkbHI5STVSMk1SMURsNXk2Q0Fu?=
 =?utf-8?B?eCttWVdBSVZKeUwrcWt2aXZ4MCtYSjU4RXdrWDVYU3FDRmthdS81bDV0MFBX?=
 =?utf-8?B?MERFSHYwYzIzakNkbG1WWkZxMVFhRStwV3ExY0xoNld4TDlRMGUrWFhVbUla?=
 =?utf-8?B?aXhlQ1ZnbUZ4VnFwYk50VnkydUlqUWVsZWN1bDhBUFFCZmN3MkxiWUVKdWZE?=
 =?utf-8?B?d2dTTHlSQ2hja0tJT1NLUldoVGtBdWd3M29GdW5zdlVnczIxMTEzNWdadkRS?=
 =?utf-8?B?VnduZEhFTko4ZURrVTJGVFZKVTlFWnpYcGZYQ0dnbmc2Zis3a0lub2g3RHdv?=
 =?utf-8?B?K3BIQzg1VmduTzNpRU9yVnRxYlZxa3hzVnZpWllEZ1A4d2hwY2YxVVlaNG9s?=
 =?utf-8?B?Wk50SlcxbFREQTVEcEZMYXhibThqcVRQaFNhZVBJc3d5VzVVRzVGSjNPLzJo?=
 =?utf-8?B?RUExMTZzS216L1A5cVZTUElZTEdEaG9MSk9TODAxZTgwaXF5SEdwSzFpL3U4?=
 =?utf-8?B?S3d0OTUvWUttbXhEblJyZmNoSlBleFJFZEp2d2JseitmcHArU2NlZ1hycXJM?=
 =?utf-8?B?T2RLTGgzV0tGUHdrSGFZeG1vQWZPUEZsbFlXcHZyWnZqZy8xdmp4Um1HNUxi?=
 =?utf-8?B?L0dnS1hXOW9DS0Qxb0oxbE0rLzNob3JoR29iZ04rU0dGUUFYRnVqdUYxcGxQ?=
 =?utf-8?B?VTV6MGVXOXV3TUZGbmZORlhuRjg2YlJ0N1BLSWJhWWxjVnp2YnlhMU83ZlZr?=
 =?utf-8?B?K3RZZ1hoTGtXSzhFUW5HMm5xS2I2THluVDJvbVJTdDFLS2t2dnQ5bm9FV1Mx?=
 =?utf-8?B?UDRMV3YwVUpKWHV2SDZCYVU3bGZZRSszSXU3OEMxcHowZUpTVURUMXBFTnhu?=
 =?utf-8?B?RDlrbGh3S083MzUwVEF3WGJUVTNtR2xZMktOTzVBaVkvRXl0VE9qSktuL2dM?=
 =?utf-8?B?ZHFBYS83MGw0MWo2ci9QVVBDWVFTWm5PMlloMWpINnNOdmdHUHd3VjY3Nk1L?=
 =?utf-8?B?L3IzbWIvWE5hYzBrMWNaM1hLdGpud2ZUejYvcis5TTRGWWJ5dVRnUHE2K1VK?=
 =?utf-8?B?ZVl2WnBBNk9QeStnb29hR2FBQXJDOG5oK0ZaWmRVTkJieHJLN2RxREhadEdF?=
 =?utf-8?B?VzhVekNYR0Y1MFRqL3NlRUtQOFFMYVpCdm1JYjAyeDJLb0s4enExd01TV0dj?=
 =?utf-8?B?ai84a0pZcERzQ2dIcDJEVFNUN0JZam51WWhwNWxKb2hBUUM0Z1hKcGFBQlJn?=
 =?utf-8?B?bDIwTTNBMGVoSGlmazlTcGdzZXlxZ1UrLzZUYzFKUUM4MmxPTzdFNHBmeGtG?=
 =?utf-8?B?U3NqaTFFQ3A2bHM0Q3lNLzV6N3JpMzh0MUxzcDJxMlY4OWlQUXZxUTNjVjZT?=
 =?utf-8?B?V1JzRjlUTnFaYVRWcmhVRDNXUGFaQllvakZZOFNncjRMVXFDRHlFcENVWEdJ?=
 =?utf-8?B?N3hjcS9SdzNWZzNJYzJvWUhObDdzYWUveUZuaEp6OUJzWk1EbmhTdTlxVHQ1?=
 =?utf-8?B?L08zSUdIbmxMSnBWek5xTXlnZ0ZxeUpzZzk0T2ZUUlM0YTZkU3ZFT29qajd1?=
 =?utf-8?B?Tzh4emRIY1g1MTZvNEZJUGpMcTNCWXIyVzFmVkNlWkl4UFVuVnN1Q0dLNWhO?=
 =?utf-8?B?MVdDRW1QL0hCUlZpd1FjTlJjaHVZdWhYck0xTWUxcktXSXlQOXJvbVU4NGRp?=
 =?utf-8?B?NTlvckE1cmxkOEF3NjRvRkR0UlhuTytVdWY5SEJzRTdCcXphclNTM3F5OHRM?=
 =?utf-8?B?eUU3UWJqY1N6aVZHNEhEQ3V6UVZSUTdYMXY2VU05NS96VlJqRkt2a0w4ODB3?=
 =?utf-8?B?WEwzTkl4ekFOT05oOTNrMDI2UERFeFdrdHoxMis3WjZ3Y1kzOUNTcGtucFZj?=
 =?utf-8?B?WkNMSTdPZ1NyV01iKzBvZERBS3Y1UjVLcFJFMHdoUVoxVjdXZFlwZz09?=
X-Exchange-RoutingPolicyChecked:
	RnCsKXKx1av1NfJpd0hIOGZyOpKQNvkh4TptU734omkolHrBGgLDIRvWp63McwZjeAYmeavRfeCL4XodvATaclex0mWSwklm1qxLXmkP5I+tSIKkYy3ab5mfvwbYOUTma3ABe7vSRtcnbM7HSqcrrEXS0cZXzZ86Cuws5habbaxkLs2Xwg3y6PLxt3QOn7X+YqfGfI/bgy0sMxTPaZjAPZgccUG44YAzSTDiY/2X8c6ICZ9UjmH2YAcdcDfctWeanguZCRRoqBRFgYCg/deDDcnxga7YVqM1BwLxmd0tlsTJCli0FrG99UxTG2CiApWnMGXZ3KoASqfb5/XkNlvSHA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 573abc32-84d2-4f4b-a1f9-08df5067a4ab
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:30:18.7183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: beK/SdHNHt4zhTTb64nWMm6bXvd9icyfBj+0b2RsgkOSa11MrMdaZHpyUQEsMksdfoVLhfvqyAIkpSsZd6s0cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR03MB7404
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXyZXBdW7nbENv
 EQW9CjMdwrg2fEODEbQShd+gBKX2uuPLhBOx3G4F2gGeK7wX7Ipxa+syhBkaZULLOpbOqDFCJm2
 KTcVZC8Bdv34uJ9bZheqsmiRgjZzJnKxRVGMk+pJwWfK6TXxUeGH4S0hiFExDZqi5PbC5/DtOQE
 onjo9THeoIr1xnBLBYRpd/LKdp42bj1i+xHYWyjR/tX51NtSk7WiK20jFPbepNCcVuEGIWFif1G
 L9O0o96notszuS0dycu3+lfuZ2tdt3bZKEyqQZBgIfsIvD9Vfo0hct6DlWOcbTWpXDccNE4wjDF
 YQXVw0+BqoYjWdRTB64XCD2uiIB+rRdXArdlLumQCsi7XmyLmQN0jJqs7J1zxm2LV1bYeq7RItw
 GQhZwhAQZt9H7P2aN5d1tKugHdXTHGs8g2xLtOtrAwb2LP5aMhPuV6Sa5RteuHxzU3r2cZAaPKv
 ck+OcS6WfKaTGDy8EEw==
X-Proofpoint-GUID: o9I9HhOioi0Jm8AMBigx270Z86TVag9r
X-Proofpoint-ORIG-GUID: o9I9HhOioi0Jm8AMBigx270Z86TVag9r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX7ppaRJXNUAgH
 YwRdEAuS8td3ezDW+7OnSyDtko1pLrQo550biZrJdTMJCko6afBVX7jQ4rqHkqZVCNdRgmtQjQf
 P+YGU0Y2PReCAgCi0g4YCg7dGfoCgsZkc0V+TnbvSUW61boFAXoQ
X-Authority-Analysis: v=2.4 cv=Yoya1IYX c=1 sm=1 tr=0 ts=6b10014e cx=c_pps
 a=I+0PaAUBL5uRonxG4DgGUw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=P-IC7800AAAA:8 a=VwQbUJbxAAAA:8
 a=Uzvgic1rLapMucp3XrcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=sptkURWiP4Gy88Gu7hUp:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 malwarescore=0 bulkscore=0 spamscore=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020045

On Mon, Nov 30, 2026 at 06:50:55PM +0000, Conor Dooley wrote:
> On Mon, Nov 30, 2026 at 05:37:10PM +0000, Nuno Sá wrote:
> > Document the Analog Devices AD9523-1 jitter cleaner and clock generator.
> > 
> > Only single loop operation is described for now, with PLL1 bypassed and
> > the VCXO on OSC_IN directly feeding PLL2. This is how the known boards
> > use it. REFA/REFB and the PLL1 properties can be added later without
> > breaking anything, as a missing reference clock keeps meaning that PLL1
> > is bypassed.
> > 
> > The PLL2 frequency plan is described by the M1 (and optionally M2)
> > output frequency, which also sets the VCO frequency. Like for other
> > PLLs, the reference divider and doubler can be given as they affect the
> > PFD frequency, and with it the loop filter design. The charge pump
> > current and the loop filter components are given in physical units.
> > 
> > Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> > ---
> >  .../bindings/iio/frequency/adi,ad9523-1.yaml       | 289 +++++++++++++++++++++
> >  MAINTAINERS                                        |   1 +
> >  2 files changed, 290 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
> > new file mode 100644
> > index 000000000000..e0f328866859
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
> > @@ -0,0 +1,289 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/iio/frequency/adi,ad9523-1.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Analog Devices AD9523-1 low jitter clock generator
> > +
> > +maintainers:
> > +  - Michael Hennerich <michael.hennerich@analog.com>
> > +  - Nuno Sá <nuno.sa@analog.com>
> > +
> > +description:
> > +  Jitter cleaner and clock generator with 14 differential (or up to 29 LVCMOS)
> > +  outputs. It has two cascaded PLLs. PLL1 cleans up a reference on REFA/REFB
> > +  using an external VCXO on OSC_IN, and PLL2 multiplies the OSC_IN clock up to
> > +  the VCO frequency. The VCO output goes through the M1 and M2 dividers to the
> > +  output channels, each with its own divider.
> > +
> > +  Only single loop operation is described for now, with PLL1 bypassed and the
> > +  VCXO on OSC_IN directly feeding PLL2.
> > +
> > +  https://www.analog.com/media/en/technical-documentation/data-sheets/AD9523-1.pdf
> > +
> > +properties:
> > +  compatible:
> > +    const: adi,ad9523-1
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  spi-max-frequency:
> > +    maximum: 25000000
> > +
> > +  "#address-cells":
> > +    const: 1
> > +
> > +  "#size-cells":
> > +    const: 0
> > +
> > +  clocks:
> > +    items:
> > +      - description: VCXO connected to OSC_IN.
> > +
> > +  clock-names:
> > +    items:
> > +      - const: oscin
> > +
> > +  "#clock-cells":
> > +    const: 1
> > +
> > +  clock-output-names:
> > +    minItems: 1
> > +    maxItems: 14
> > +
> > +  vdd3-pll-supply:
> > +    description: 3.3 V supply for PLL1 and PLL2 (VDD3_PLL).
> > +
> > +  vdd3-vco-supply:
> > +    description: 3.3 V supply for the VCO and VCO divider M1 (VDD3_VCO).
> > +
> > +  vdd3-ref-supply:
> > +    description:
> > +      3.3 V supply for the output drivers reference and VCO divider M2
> > +      (VDD3_REF).
> > +
> > +  vdd3-out-supply:
> > +    description: 3.3 V supply for the output drivers (VDD3_OUT[x:y]).
> > +
> > +  vdd18-out-supply:
> > +    description: 1.8 V supply for the output dividers (VDD1.8_OUT[x:y]).
> > +
> > +  powerdown-gpios:
> > +    description: GPIO connected to the active low PD pin.
> > +    maxItems: 1
> > +
> > +  reset-gpios:
> > +    description: GPIO connected to the active low RESET pin.
> > +    maxItems: 1
> > +
> > +  sync-gpios:
> > +    description: GPIO connected to the active low SYNC pin.
> > +    maxItems: 1
> > +
> > +  adi,oscin-mode:
> > +    description:
> > +      How the OSC_IN receiver is used. In single-ended mode, either the
> > +      positive (OSC_IN) or the negative (OSC_IN complement) pin is used.
> > +    enum: [single-ended-positive, single-ended-negative, differential]
> > +    default: single-ended-positive
> > +
> > +  adi,pll2-charge-pump-current-nanoamp:
> > +    description:
> > +      PLL2 charge pump current, in steps of 3.5 uA. This value depends on the
> > +      PLL2 loop filter design.
> > +    minimum: 3500
> > +    maximum: 892500
> > +
> 
> > +  adi,pll2-m1-frequency-hz:
> > +    description:
> > +      Output frequency of the VCO divider M1, which feeds all output channels.
> > +      M1 divides the VCO frequency (2940 MHz to 3100 MHz) by 3, 4 or 5, so the
> > +      valid ranges are 588 MHz to 620 MHz, 735 MHz to 775 MHz and 980 MHz to
> > +      1033.33 MHz. It sets the frequencies the outputs can provide and,
> > +      together with the PFD frequency, the PLL2 feedback divider the loop
> > +      filter is designed for.
> > +    minimum: 588000000
> > +    maximum: 1033333333
> > +
> > +  adi,pll2-m2-frequency-hz:
> > +    description:
> > +      Output frequency of the VCO divider M2, which can feed output channels 4
> > +      to 9. The VCO frequency divided by this value must be 3, 4 or 5. If not
> > +      present, the M2 divider is powered down.
> > +    minimum: 588000000
> > +    maximum: 1033333333
> 
> I note that these properties are exceptional in that they don't have a
> comment noting that they depend on hardware characteristics of the
> board.
> Why are these not computable?

So the above is a bit like (a bit more complex though:

https://elixir.bootlin.com/linux/v7.4-rc2/source/Documentation/devicetree/bindings/clock/fsl,plldig.yaml#L30

M1 and M2 are the VCO output dividers, and the M1 frequency is what fixes
the VCO frequency. Changing the VCO requires recalibrating it, and both
the VCO and the M dividers are shared by all outputs, so they can only be
set at startup. Every output is then M1 (or M2) divided by an integer, so
these properties define which output frequencies the board can provide,
depending on whatever is consuming these clocks. Depending on M, that's
one of three frequency ranges.

Basically, the internal dividers are fixed and not exposed, so the
frequency plan has to come from somewhere else. On SoCs it often comes
from u-boot (and linux just dumps in the clk_summary), which is not the case
here.

I know we could model pll2-m1 and pll2-m2 (and maybe the VCO) as clocks,
but I'm not sure that would make things simpler: we would need
assigned-clock-rates to fix these dividers at startup, and there's still
the IIO case, where the device is not a clock provider.

Anyways, I agree these properties are a bit on the limit of what makes
sense for DT, but I believe there's still a case (and precedent, which
does not make it right of course) for them.

- Nuno Sá

> 
> Cheers,
> Conor.
> 
> > +
> > +  adi,pll2-reference-div-factor:
> > +    description:
> > +      PLL2 reference divider (R2). Together with the reference doubler, it
> > +      sets the PLL2 PFD frequency, which must not exceed 259 MHz. The VCO
> > +      frequency must be an integer multiple N of the PFD frequency, where the
> > +      feedback divider supports N = 12, 16 to 17, 20 to 22, 24 to 26 and 28 to
> > +      255. As it affects the PFD frequency, this value depends on the PLL2
> > +      loop filter design.
> > +    $ref: /schemas/types.yaml#/definitions/uint32
> > +    minimum: 1
> > +    maximum: 31
> > +    default: 1
> > +
> > +  adi,pll2-reference-doubler-enable:
> > +    description:
> > +      Enable the frequency doubler at the PLL2 input. As it affects the PFD
> > +      frequency, this value depends on the PLL2 loop filter design.
> > +    type: boolean
> > +
> > +  adi,pll2-loop-filter-rzero-ohms:
> > +    description:
> > +      Internal PLL2 loop filter zero resistor (RZERO). The PLL2 loop filter is
> > +      made of these internal components and an external capacitor on the
> > +      board, and together with the charge pump current they set the loop
> > +      bandwidth and phase margin. So their values come from the loop filter
> > +      design of the board. 0 bypasses the internal resistor, which requires an
> > +      external series zero resistor.
> > +    enum: [0, 1850, 2000, 2100, 2250, 2500, 2750, 3000, 3250]
> > +    default: 3250
> > +
> > +  adi,pll2-loop-filter-rpole2-ohms:
> > +    description:
> > +      Internal PLL2 loop filter pole 2 resistor (RPOLE2). Like the other loop
> > +      filter components, its value depends on the loop filter design.
> > +    enum: [225, 300, 450, 900]
> > +    default: 900
> > +
> > +  adi,pll2-loop-filter-cpole1-picofarads:
> > +    description:
> > +      Internal PLL2 loop filter pole 1 capacitor (CPOLE1). Like the other loop
> > +      filter components, its value depends on the loop filter design.
> > +    enum: [0, 8, 16, 24, 32, 40, 48]
> > +    default: 0
> > +
> > +patternProperties:
> > +  "^channel@([0-9]|1[0-3])$":
> > +    type: object
> > +    description: Output channel.
> > +
> > +    properties:
> > +      reg:
> > +        description: Output channel number.
> > +        maximum: 13
> > +
> > +      label: true
> > +
> > +      adi,driver-mode:
> > +        description:
> > +          Output driver mode. The CMOS modes are named cmos-<pos>-<neg>, where
> > +          each pin is either true or complement phase relative to the divider
> > +          output, or high-Z.
> > +        enum:
> > +          - lvpecl-8ma
> > +          - lvds-3.5ma
> > +          - lvds-7ma
> > +          - hstl0-16ma
> > +          - hstl1-8ma
> > +          - cmos-true-true
> > +          - cmos-true-complement
> > +          - cmos-true-hiz
> > +          - cmos-hiz-true
> > +          - cmos-hiz-hiz
> > +          - cmos-complement-complement
> > +          - cmos-complement-true
> > +          - cmos-complement-hiz
> > +          - cmos-hiz-complement
> > +
> > +      adi,divider-output-invert-enable:
> > +        description: Invert the polarity of the channel output.
> > +        type: boolean
> > +
> > +      always-on:
> > +        description: Keep the output running even if no consumer uses it.
> > +        type: boolean
> > +
> > +    required:
> > +      - reg
> > +      - adi,driver-mode
> > +
> > +    additionalProperties: false
> > +
> > +dependencies:
> > +  clock-output-names: [ "#clock-cells" ]
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - vdd3-pll-supply
> > +  - vdd3-vco-supply
> > +  - vdd3-ref-supply
> > +  - vdd3-out-supply
> > +  - vdd18-out-supply
> > +  - adi,pll2-charge-pump-current-nanoamp
> > +  - adi,pll2-m1-frequency-hz
> > +
> > +allOf:
> > +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> > +  - if:
> > +      not:
> > +        required:
> > +          - "#clock-cells"
> > +    then:
> > +      patternProperties:
> > +        "^channel@([0-9]|1[0-3])$":
> > +          properties:
> > +            always-on: false
> > +
> > +unevaluatedProperties: false
> > +
> > +examples:
> > +  - |
> > +    #include <dt-bindings/gpio/gpio.h>
> > +
> > +    spi {
> > +        #address-cells = <1>;
> > +        #size-cells = <0>;
> > +
> > +        clock-controller@0 {
> > +            compatible = "adi,ad9523-1";
> > +            reg = <0>;
> > +            spi-max-frequency = <10000000>;
> > +            #address-cells = <1>;
> > +            #size-cells = <0>;
> > +            #clock-cells = <1>;
> > +
> > +            clocks = <&vcxo>;
> > +            clock-names = "oscin";
> > +
> > +            vdd3-pll-supply = <&vdd3>;
> > +            vdd3-vco-supply = <&vdd3>;
> > +            vdd3-ref-supply = <&vdd3>;
> > +            vdd3-out-supply = <&vdd3>;
> > +            vdd18-out-supply = <&vdd18>;
> > +
> > +            powerdown-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
> > +            reset-gpios = <&gpio 91 GPIO_ACTIVE_LOW>;
> > +            sync-gpios = <&gpio 92 GPIO_ACTIVE_LOW>;
> > +
> > +            adi,oscin-mode = "differential";
> > +            adi,pll2-charge-pump-current-nanoamp = <413000>;
> > +            adi,pll2-m1-frequency-hz = <1000000000>;
> > +            adi,pll2-loop-filter-rzero-ohms = <1850>;
> > +            adi,pll2-loop-filter-rpole2-ohms = <900>;
> > +            adi,pll2-loop-filter-cpole1-picofarads = <16>;
> > +
> > +            channel@1 {
> > +                reg = <1>;
> > +                label = "dac-clk";
> > +                adi,driver-mode = "lvds-7ma";
> > +            };
> > +
> > +            channel@5 {
> > +                reg = <5>;
> > +                label = "fpga-clk";
> > +                adi,driver-mode = "lvds-7ma";
> > +                always-on;
> > +            };
> > +        };
> > +    };
> > +...
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index d747e10ef125..3edb552c50ea 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -1765,6 +1765,7 @@ L:	linux@analog.com
> >  L:	linux-iio@vger.kernel.org
> >  S:	Supported
> >  W:	https://ez.analog.com/linux-software-drivers
> > +F:	Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
> >  F:	drivers/iio/frequency/ad9523.c
> >  
> >  ANALOG DEVICES INC AD9739a DRIVER
> > 
> > -- 
> > 2.56.0
> > 


