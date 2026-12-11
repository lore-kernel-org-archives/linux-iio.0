Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007250;
	b=rWXRjBz5CFT2b3WAJUses7eubfzHgissHY4zZLvBjQbhWNjKnVyUqkR4cwKlUxU+oASN
	 M3MmfLsF/nujQ41q/2TZNl0xxRMZ5G/On6ujJ5YhF+8znYx+INwOHXZHFqfCfbcDrZEkM
	 kcX+TcayVmCJe75AMrHW0yT5ufM7oIpaeITTnJ34Ze/BK16zsFMTz5Eju/Ugpqw7Rk9f2
	 9ipsXxmPtNF2hoLpfuen6n6QpBIA7/G5/TpIJ+GQo9c4AVagAojpxPBXCT9xKiawlBaRK
	 QTOBq7+V/eZg4aFFO88zBpf0kPonfaL5LakZE8i9L5IYRiY7Ml/pnxjTR5rgftpNOeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007250;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hgkoh3i+JCOQoWpa3aCdI3u/AMIc2dyNwcROb/EJmEQ=;
	b=acDJSSdqOv06UxljRNofJjUvlwMO8QkVLAvg6X1kpliRx2S+cu4yYxzNmWZ6GwJFuzZX
	 cN7IXDj+TOke34nCUl++/LgiMRr34LhZCUtJeifzE58Mhb8tdN7DS5fnoNvUZgWa0uzIr
	 FBnRbOtrkss66xPZzWTXw+uPwyKBULOOlyynai9SUY2nSD0ojtemaXsZOAWn7xgDadsrh
	 Izw3mkHjMIV4eQx1tESo0GUuQNJrLhqfvZlSZs+Wi8uWZ3Pp30Gig4yAuTDNMpD4GWUyt
	 22T/iOm7EkWM8g8eVVDXAG7doBZgjYBAARHxXXyIQTlFX6AaRd4rUIwNOfH/ucJel5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="Koln/lk2";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OqbUjW5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2BC606A325;
	Fri, 11 Dec 2026 16:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Koln/lk2;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OqbUjW5c
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBExLjo1390810;
	Fri, 11 Dec 2026 11:40:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Hgkoh3i+JCOQoWpa3aCdI3u/AMIc2dyNwcROb/EJmEQ=; b=Koln/lk
	2/uy7MDq0/43I52b22aVH1TZ+U8dOeQiq5F2ORPOAnniXEydAczDAZvvwfe7EBBS
	anK107inHy7z7Yeb1maCqVOIFGj8Q1HKzC704CXj89Te/Yh+zkEb/Cvao5kLp23U
	b4kTRzc9mDYshaUPNc2fJNfab+o4VSaINHW6C51pDApVGjB2Di8+jzG9uXXz3dXd
	kpCH3ghpwnckxbUOAgHECto3jgwDYFb3v4KJaiypHmdblNeTIlyEWEx+3ZQaH0UQ
	g17O4nWOndn6uaiQAhoo4l67sJQoiD1EJnmPgwaSmD+4pIVvLwY61V37uqWRan9x
	ACvF7+7pAC2VKmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Hgkoh
	3i+JCOQoWpa3aCdI3u/AMIc2dyNwcROb/EJmEQ=; b=OqbUjW5cxSuBJV10H2ReV
	N98drDPnWMKtnNuFlhfTZaAXqPDohUtNCQPVvRqWafHif3quT3AydnrLryV3XBby
	5ZySP1mbwna9ys6EZmcIPUmE5NL3c2ZHTbxyq5NpItDknH3zfxIWLrlI4J8pc4RY
	F6q0IIsgy8Gq37aiUAPWeErkqgbtvkjmE1mtyQQchzpV2+tTtLZTpJ5uJEWhRnGO
	9hsxIFB1QL+A49uUL0B5FFSxL7M/PADnnAi5gVpwt9M4eZBg30VM5a5awdKtLcn3
	hu9Ut6NQ2co4iuh2oj3iBX1l0LipgWY3pdWwioXevK2JGbUmijY0j9AWgY54YJ0a
	g==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011041.outbound.protection.outlook.com [40.107.208.41])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jgb3faaqn-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:40:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jwnvmRMC4v8WoK5rbluVQbi9Qc3Yh1StUezDJUfFanSacY+flJTd+2n6wPWzE88SwILZpGOs7NWRx0tmJUFmWRdt4STJnLikYqCyUCjIkWJkyGJpPksNi9N4xuYzKcYF6045bUK8QwekFcoka07/8qGf57+HTiPhXrUrJq6sNVSxXShpGy/rVQFOriZIkS5d+USVuySMYgoEzfdQyxRdhw+FZTBVGPBSSugjTM0fqMoLyAtlfkmPSiMsHi9DzbxoeeNqLvkkB2Z1IAtrb95atBbaagHBwCkPEtl36wKCX3ZWoxFGPsL6kWXjj4z345sp0EStWO1RA5cODTQWnYKtFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hgkoh3i+JCOQoWpa3aCdI3u/AMIc2dyNwcROb/EJmEQ=;
 b=bI070L3SsU6PzLyvQTMlooHhGnHMI15i1bog0DCJv4waaLFmadFniMyfJZAUCAKMEWZWj2FRV4YiAz1KdD9O0AxGZD2m2Km9gVk2mU1pt6rjbu4QGF8LxBxtzPOCWB8bHaY9aCmdI5LUYe6jcTDzI77MxFopF8E/CUpA/AXegXy+rhdhdxP03W+riVZP7OlTB5hHo1g7EiS7DjkgSttGWSL22kY8kIfyG/bdmAivCPwYoKZfRfrzGuewEs/cLwYEmPCO63XeKAgto45+gumZb0ZZnxzmdv/P10C5Cm3wIb7TWCRbPAdUGpKeux8XcRHmLUqM8Ffw3LHBJDGFwdxKsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by CO1PR03MB5907.namprd03.prod.outlook.com (2603:10b6:303:6e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:40:28 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:40:28 +0000
Date: Fri, 11 Dec 2026 16:40:23 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Adrian Fluturel <fluturel.adrian@gmail.com>,
        Carlos Song <carlos.song@nxp.com>, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 06/12] iio: magnetometer: mmc5633: Use DMA-safe buffers for I3C transfers
Message-ID: <20261211164023.ab4da6beea8a353d@analog.com>
In-Reply-To: <20261211153035.4095032-7-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-7-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0180.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|CO1PR03MB5907:EE_
X-MS-Office365-Filtering-Correlation-Id: f2e08ec9-9856-4d0d-9431-08df57a5766e
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|261028144727099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261022115727099003|261021123027099003|261009223027099003|10067099003|261021121427099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
 Fez1wV3nVVv49gYzg04E7rFd0RLNACIflXDbPQF2wPEJ3ZqgMZnXlID7XXfaLWzcrAsC2lOLTYnEIiYHPFf7Mw0W6BPJ1bwvx0cmOwBW85K3dRPiZOOJ1+gqKMqyoueUWoQ5dIjLH3VykteXWM7+iZDhjsVDps1DdA6aGE2EM9zF/rshxfm03+lFiSRJ4PevbSjqskatz80Oxzp0/0duVWO+W0HYHUGDOve201Czopk7JCdY4BTtalgaMA7KTJoyezZXwwVppbpKGS7mhMnXZYg/LwmSPqGLv/1NtLjI7Ag2LCNQTRUKL2ZXlt4lpirE51UqUyhn2wUQot2xLNAc4lv/lHvxOSRt9St85Aj1TWCJkDDpRg/LZtmIDNE+JsKBPA737sReV3RLAylXZrCGUc/NHbmZ0fuT029gkz5D8q1/Cd15QA0xwsqQA97/hWaK79nMnHchKuU/zzGhFg8lRGVXN6vQ1ghye4Uxh1ZFQU9WN6XmnzVoNONhdv76qW1JRfx6WZaTXu5Cyoc38tykvZx8uenoISNubqVKeMo/ZOzph3dU8rRaOd+Z+b/thOz8IZBsdySg5gnJMLPJ6Vf+/fxarXFPiN05wYtBYNq1yNs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(261028144727099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261022115727099003)(261021123027099003)(261009223027099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?M1VtbklQNVJqNE9teGpuTEdKWlhGOWZsbDFKRWhPZnRBZ3YwR042VjRiYmhI?=
 =?utf-8?B?QjFuYUtNeG1oSzFoazkzemhSaktjQjFTbGRqa3Z5SGJRUzJJblI0WlQ2SEZa?=
 =?utf-8?B?dU1SZmY3ak1RaG5OZ2pWOVE1djh1UGFuZEI4cjRIRjdIOHpGVXQySkVrblR4?=
 =?utf-8?B?czRKNWd4Q3JwV1UvWmF4RGlackMycFhUdnhXVjk0SENtbENyZWtlcFhPMUdT?=
 =?utf-8?B?OG1hYUJoQkhDQWFrUzJ1QlRRWDFLQWFRU0o4L3hkcElOYTMwVE1DNm5QaTk0?=
 =?utf-8?B?QlhnbEZZaC9QMUJkN0dWWWJLanFPZThRZndpOFRUbVpzNEhHdlE1T3B2eTRO?=
 =?utf-8?B?TkpLVlRKRC9sWnErSGtwNGJ2aHJpTFNtYnVkOHVOS3UzbUx5YzFoWm9udGUv?=
 =?utf-8?B?SFRoaWh2c2hhd3FqRFRFMjNvODBXUUZ4SVloMEgxcDNRcUJuMFM3MTBud0dG?=
 =?utf-8?B?V2FBVXlocWZYWG1kQTlSM2MyaFFWRHpLb2cxbnFqUGZTSVpyL2IvYkpOdUs4?=
 =?utf-8?B?Z1FYcDZmdTJSWGx0ZXFGdW96N21HQWNvcXlzWC9DeFJSeDRCd295R0V5Nkc2?=
 =?utf-8?B?V0IrY0dPYUo0aVNDMDZJY1hZSlJOWlAwdjNtUTNMaU9PWEhNZFd6OHR2VE54?=
 =?utf-8?B?dGs1S3gvM3dsSVRSOEdWaWFmYkNGRWVMZTZaMkVlblRWbmswWFRYL2VPemNG?=
 =?utf-8?B?QWYycGNqbVpHRkJOaTUrQlRGZ0pZRXZBVFB6aHRpckpwUDN3OFBub1FqSzFT?=
 =?utf-8?B?ZnlXU3UwTmpWL0Ywb0FYdUwySmhpSW1yc1FzRy9GU1RwenZPVk1nRW1UeE1J?=
 =?utf-8?B?TTZ1dElidGtsVy8wcXVHck1Pc0RKU1pick1hTXZwOHYxUHMwNlNpNnJXRXl5?=
 =?utf-8?B?VUNnWCs5ZXdyQUI0NWRFL2Q5ci9WQUtBZzBHSEMrTVdXQkdINU5CcytMWXVr?=
 =?utf-8?B?Rk5EZVVWSVBic1liNUJXRkFBbWRuQ2Z1eHFhUlpJVHErYXJsVW1zTGVySHla?=
 =?utf-8?B?bk03SmtySGd1R1dSOTdsR0dQc2VTdVNSN2d0NTl6UU94OVllVmxNS1FlNXBx?=
 =?utf-8?B?ZkpyR0E3V0VBN1FmUDkyOENxNDBJcU5xd2hTbk9SQ21NcVVCYmZsekdHczNw?=
 =?utf-8?B?NGg5Szc0MUFaMlBtcmNWK1NqMmE0Z1JDZENRbFo4d1p1Y3E4TjhZK3NxbkN5?=
 =?utf-8?B?OXdjSHMrTXJGajE2SUhLU1pjbGs4dytYMUU3KzNpU3hwSXdSaDFZbHVJNEd1?=
 =?utf-8?B?TXBjY3dsSkxzVHRzY0tIdmtrakN6SmU2UXVpanVHbDU4M3BlQWRDK2F3TW1x?=
 =?utf-8?B?ZWFGeWwycEhuek1EcmJKU3phWk9NMEhTY0Z0NUd3b0VNZ2NJUmo1TytEK09y?=
 =?utf-8?B?Sy8rVURwWkROL3UzS0NQNkNTYmlTQ3VGalZyNEFWV3JGVHd6ODVEb3FNcjcz?=
 =?utf-8?B?N0ZtSXdNQ0hHbXBLMUd2c285UXEwcVZmRmUvdTI1TUpjZVgzR0R3TWhtNnk1?=
 =?utf-8?B?Q0FBcTBmUW96TW1sdjNuVHJxaVVCKzRYZk0vMVNRb2RxN29xZktFdVNhamRm?=
 =?utf-8?B?bHNGMm1ValVQbjV2dXFCMnRJT2hTSno5WXhiQzdvY1pickF2ZTRTM1hmR2pI?=
 =?utf-8?B?SnhIakNPamw2UC9nMW0yUWtaL1JNdGNmTnRMdWJmVTkrNlY1VExyT0Z0di9n?=
 =?utf-8?B?N0Qxa0lGOFdNNUdYYStCTVQ5WFhDUnFOMjVzWjloSFRWN2NNaEt0S0dxY01B?=
 =?utf-8?B?RS9oNTNRNy91UFBsUUNTRDhobEFPZXRVVEVaVm81SEpVUGtNVEZmOW92ajlH?=
 =?utf-8?B?YjBqcHNTWjJnMVRxeFVkSzhBQkF6U1REc2JNV2lqc3FRcm5Jd0RURWRhY3ZV?=
 =?utf-8?B?aEZmdEZINWpjMmZWWlYvMkpFL0tFWGhFbC9rOEdwc3Y4Y1NvY1lKd21oMTBn?=
 =?utf-8?B?aURaSmNTRnFFcUI2UzJQbDhnMitPWGRPOFJUVGt0d1VNbkVHTWhzYzRmVVl0?=
 =?utf-8?B?TkJheUhiNFdiOVRpazZiOUJmZjhjVzRFTmMzbVZ5YzE2VTAvUi93NFlaUklK?=
 =?utf-8?B?QWZybHMwV2d5dlZ3MktHSGhsQnVQOVVDWjhSZFdYVnZIVzF6eHRjb3c1azlk?=
 =?utf-8?B?bkxxOFBWbFNHbytHUm9QRXppQytyT1d4SnhJcTVYS3RKZTgzeVpFK0Y2dHE5?=
 =?utf-8?B?Tm1OZU8rTzVSeHJHOFkreFRka1U1cWc0UU9PNHdxalVNUVRlb203NzNzeHI5?=
 =?utf-8?B?ZHFkeWRMaGl1WVpibldjZVAzYzF2R1NBc2xjNWhiUkdmVkw5dmdtZnBOdzVE?=
 =?utf-8?B?NFdWY0ZPTHg3K2E2dXdVMkZ5R3R3cU93RHR5dksyZk40M1RMOUJMUT09?=
X-Exchange-RoutingPolicyChecked:
	goypWgOZhlbV7p3XDmHatdOJRADNpVFu1UJhw597slFY0ld3A4gdDfWeXs/VWz54agNLmD6izwPfxu1KD27XvbAARlCLllSraZ7ZKvRuUx/0y4fgIDqaW3yWQN/nE2j4rRXqlpBmbp/LJFg9PK0oIVBgK1H8fyK/FKzjozvRA74O+fhLxsSReN6bwXsqNzlIkXcTjYPZxpOFLVveAmA35uL0aVkQE1eSLyuzz563Y2CgHQ72Pu+RilW+HfQ0rZP9EGPS8cg7kDWRnmG8TucQIM/r8vHNa4tnM64C8VQAm3cMvL8S3A3o/Mq4GYqYNRiwARkXmuW15ej22tOrBPm+pw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2e08ec9-9856-4d0d-9431-08df57a5766e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:40:27.9601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HaUudw7dFNOLjGJAT6hhECFDgS650gokNc8HqxqX70T4S9439SgAFJjXVa48EaMI11MxcFtNHnjS13gAme3IGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5907
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfX/XqvYIEjZ09M
 8xsr5K4hUtGiCnCe/LVxq8DsOJ2rgg6riHJHhhHlFoTNsUf4SjN77zN3sLyqjLdNxOCoHOVqo5r
 cyhWqU7Srw6oU2HfE+kwac09nOGd/vJ4b0yq+mR6kNcGkDzuDqV4
X-Proofpoint-ORIG-GUID: HQCI_Ju7ox080PagsRqNY_u1IOTzUtdy
X-Proofpoint-GUID: HQCI_Ju7ox080PagsRqNY_u1IOTzUtdy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfX85C7wAe8yOGy
 xek0MUaZSWEB96f6E1bevw7tsWtL0mfSrwqVeQD0M5P1vWX+apjiTsQNp1Kk7WhDw97Q+k0JyGn
 IJj67AyORCOe8HtVNQVksN0i9sLVBCuAWeKk8TOP96v8X4JUMYInPgwph0zBVw2Kklh3dVfRBDD
 0q7NT4g/V6G9/JsbacEaKVT3zRCO/sysavQqG9StM/7B2Eqx9tUbkE4R5T+kwIpHzM5kUnfrZ7l
 l+OeAIdQUyqzoTXQe33SKxyKcBoF+urdRwAWUTV9rb1oq6jAfJhlf6lkt0GUy++M5/mTRo+1Qz1
 ZLlGzVAN7qQYko5mJzS+mU2C6Wgj6LsbxZb/kpb58/dH+dMZcjkA4/cQcx0PqnTxgrpdSs5OFe9
 m1eMa4QBdfo7GYZ+AH0mKZcUh3QVvAzNNOHldsxJjhl1ipcZg57HDVgNcZ3yR7/8YlT5a5b9RKy
 53xWx26+2Qj0fd/NkJg==
X-Authority-Analysis: v=2.4 cv=Uor2pOwB c=1 sm=1 tr=0 ts=6b1c277e cx=c_pps
 a=+KlkUUL6BOGgxGViHu3/Fg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=d9i1VUlQlQREbT_4lEQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 adultscore=0 clxscore=1011
 lowpriorityscore=0 impostorscore=0 suspectscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110066

On Fri, 11 Dec 2026 15:29:20 +0000, Lee Jones wrote:
> mmc5633_read_measurement() and mmc5633_read_raw() pass stack-allocated
> buffers (data_cmd, status, and buf) to i3c_device_do_xfers(), which
> violates DMA mapping requirements for I3C controllers that use DMA.
>
> Move all three transfer buffers into struct mmc5633_data aligned to
> IIO_DMA_MINALIGN, and read the measurement result out of data->buf
> while still holding data->mutex.
>
> Fixes: 6e5f6bf2e3f0 ("iio: magnetometer: Add mmc5633 sensor")
> Closes: https://sashiko.dev/#/bug/linux-c8f21f05-b7b1-45d3-a70e-7b667715e085
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/iio/magnetometer/mmc5633.c | 37 +++++++++++++++++-------------
>  1 file changed, 21 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
> index 26c99db1a13a..be980cb90bc2 100644
> --- a/drivers/iio/magnetometer/mmc5633.c
> +++ b/drivers/iio/magnetometer/mmc5633.c
> @@ -91,11 +91,17 @@ enum mmc5633_axis {
>  	MMC5633_TEMPERATURE,
>  };
>  
> +/* X,Y,Z 3 channels, each channel has 3 byte and TEMP */
> +#define MMC5633_ALL_SIZE (3 * 3 + 1)
> +
>  struct mmc5633_data {
>  	struct regmap *regmap;
>  	struct i3c_device *i3cdev;
>  	struct mutex mutex; /* protect to finish one whole measurement */
>  	struct iio_mount_matrix orientation;
> +	u8 data_cmd[2] __aligned(IIO_DMA_MINALIGN);
> +	u8 status[2] __aligned(IIO_DMA_MINALIGN);
> +	u8 buf[MMC5633_ALL_SIZE] __aligned(IIO_DMA_MINALIGN);

Typically we only need that the first buffer (data_cmd) is DMA safe. The
important is that all three buffers are in their own cacheline and don't
share it with any other data. AFAICT, none of the buffers is used
concurrently so it should be safe to do what we normally do.

- Nuno Sá

>  };
>  
>  static int mmc5633_samp_freq[][2] = {
> @@ -221,7 +227,6 @@ static bool mmc5633_is_support_hdr(struct mmc5633_data *data)
>  static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void *buf, size_t sz)
>  {
>  	struct device *dev = regmap_get_device(data->regmap);
> -	u8 data_cmd[2], status[2];
>  	unsigned int val, ready;
>  	int ret;
>  
> @@ -230,14 +235,14 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
>  			{
>  				.cmd = 0x3b,
>  				.len = 2,
> -				.data.out = data_cmd,
> +				.data.out = data->data_cmd,
>  			}
>  		};
>  		struct i3c_xfer xfers_rd_sta_cmd[] = {
>  			{
>  				.cmd = 0x23 | BIT(7), /* RDSTA CMD */
>  				.len = 2,
> -				.data.in = status,
> +				.data.in = data->status,
>  			},
>  		};
>  		struct i3c_xfer xfers_rd_data_cmd[] = {
> @@ -248,9 +253,10 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
>  			},
>  		};
>  
> -		data_cmd[0] = 0;
> -		data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
> -			      MMC5633_HDR_CTRL0_MEAS_T : MMC5633_HDR_CTRL0_MEAS_M;
> +		data->data_cmd[0] = 0;
> +		data->data_cmd[1] = (address == MMC5633_TEMPERATURE) ?
> +				    MMC5633_HDR_CTRL0_MEAS_T :
> +				    MMC5633_HDR_CTRL0_MEAS_M;
>  
>  		ret = i3c_device_do_xfers(data->i3cdev, xfers_wr_cmd,
>  					  ARRAY_SIZE(xfers_wr_cmd), I3C_HDR_DDR);
> @@ -260,7 +266,7 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
>  		ready = (address == MMC5633_TEMPERATURE) ?
>  			MMC5633_STATUS1_MEAS_T_DONE_BIT : MMC5633_STATUS1_MEAS_M_DONE_BIT;
>  		ret = read_poll_timeout(i3c_device_do_xfers, val,
> -					val || (status[0] & ready),
> +					val || (data->status[0] & ready),
>  					10 * USEC_PER_MSEC,
>  					100 * 10 * USEC_PER_MSEC, 0,
>  					data->i3cdev, xfers_rd_sta_cmd,
> @@ -293,9 +299,6 @@ static int mmc5633_read_measurement(struct mmc5633_data *data, int address, void
>  	return regmap_bulk_read(data->regmap, MMC5633_REG_XOUT0, buf, sz);
>  }
>  
> -/* X,Y,Z 3 channels, each channel has 3 byte and TEMP */
> -#define MMC5633_ALL_SIZE (3 * 3 + 1)
> -
>  static int mmc5633_get_raw(struct mmc5633_data *data, int index, unsigned char *buf, int *val)
>  {
>  	if (index == MMC5633_TEMPERATURE) {
> @@ -316,21 +319,23 @@ static int mmc5633_read_raw(struct iio_dev *indio_dev,
>  			    int *val2, long mask)
>  {
>  	struct mmc5633_data *data = iio_priv(indio_dev);
> -	char buf[MMC5633_ALL_SIZE];
>  	unsigned int reg, i;
>  	int ret;
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
>  		scoped_guard(mutex, &data->mutex) {
> -			ret = mmc5633_read_measurement(data, chan->address, buf, MMC5633_ALL_SIZE);
> +			ret = mmc5633_read_measurement(data, chan->address,
> +						       data->buf,
> +						       sizeof(data->buf));
>  			if (ret < 0)
>  				return ret;
> -		}
>  
> -		ret = mmc5633_get_raw(data, chan->address, buf, val);
> -		if (ret < 0)
> -			return ret;
> +			ret = mmc5633_get_raw(data, chan->address, data->buf,
> +					      val);
> +			if (ret < 0)
> +				return ret;
> +		}
>  		return IIO_VAL_INT;
>  	case IIO_CHAN_INFO_SCALE:
>  		if (chan->type == IIO_MAGN) {
> -- 
> 2.56.1.987.g2ec0ab4260-goog

