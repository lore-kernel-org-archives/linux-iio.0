Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351532;
	b=1aZ3V2EvHfX6Won6nNRe00Q2lCOGEXJcbyHD85J0X2XjZtddn+Dee6WzOxZ5EtHtnZN8
	 V5sSwnEWUop6TBaWnMJ2sWZF6EMEV9S3CGeFTbBT5isVDaBYCopvbJEpFSKhrzoivXOAg
	 2yhT5Mzqe9GuoHPjvaXh6L2LHbrYxXjQJ6Mi7WY8ykrofmSUclBppQybJ70Rf6N7OeZJe
	 BzWQEZHJYqOljLSTiCC4lzpLCjjFuTyptKEaoGF0Nz0bB06WnrOKsNmYrDfPWjMGRb0vY
	 wZgMzSRtWTyJkDczy5iA3aIIreLOstldJh7iKEXIKdkz/GW8txHLQhpWaHXWK10w3xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351532;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/EZLQP6o3E0WNX6ae7QtfFteo/pLtngrE4cN9M2B8/8=;
	b=lUCvr6lAORT4lc11T6T3W3YimhjkiMww11Zqv0gs++ZEZOsLV9LqLubE+3aQnbQg45cp
	 vdzxYt+rDcq6XFPr3m8Ys6+cdy3XvqeVmC7m066AkTpSx5PiPjT2EuvXOthfn/TcPQ2YG
	 9UhHhn+0IBWZjMIlMocBZyLIslO+g0yGVYgo7pQJjX38IIZ5iPgiAmWVStJqhn3tcIr9S
	 4xhQKR6xptJgy9Kbx2HSp4dVG1rChjTcKMR9/Ln9GMfaSCzLUvxX03NrtSkhgHEZXa2G2
	 LfJ3afoS2vidLXnB7daFyX5nyBGnEUfUTPvEBefmNUklrWYHnDPTjIkdF+voQHb+DQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CgEX3ZD9;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=04vSLTgB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE28606A31F;
	Tue, 15 Dec 2026 16:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CgEX3ZD9;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=04vSLTgB
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCxaR03683475;
	Tue, 15 Dec 2026 11:18:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=/EZLQP6o3E0WNX6ae7QtfFteo/pLtngrE4cN9M2B8/8=; b=CgEX3ZD
	9Uwd3CbSknztIHtAUnJtaSZAXPGumasOXV+oabw4GYnJfZXzBsAb/TcIQL67UkoS
	Q6Iz4U45Vqt5ScvYXmZitlDgg4tZsn06Ofgx3MeKy44DICjd8SQtw6bXLXH08sMU
	ALQ5qD8eGeS4BiZ+KEI0MCkSuiAVgsxnNu84mwdfGXO44r+RwsvD8UrnCZ/YlkxP
	LIUIfA7hN6vtc1rTnoW9sC+4vsVP9AnXhqmYrTwGV7nMsKQOmeAJ5VHTKhY4EyEO
	3mvlQWsS6S110mFGIzdoDHWhdNlDSh3GpAKvO61XDluHFoq08OeFtvs6sx9JHXJf
	iTxWmydl0ojpdnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=/EZLQ
	P6o3E0WNX6ae7QtfFteo/pLtngrE4cN9M2B8/8=; b=04vSLTgBmgxNkwJ57Z+5R
	hQIEC6DIspBsTmuSgOrjDH1DaWNWuGkU84njEK4FrjVkuaVSjMtf8zmmDXVb+ak0
	AcLghK/GZi47w/aiKUWVv0AXL9IwW+7hLAKGi4Q8jcb4336vEIBl1n3tnJ6tF0+c
	MC7KeW2uJi8xnNyn2I2BSpY5jlYZV8pXU86PdboB239yS6UIGj8qjV3Tw4fpwrDI
	Z3p6WI6GvCgJO5F18aVxCE15dKryIxynNkokmhy9EskzSakU0PytNAvd5ehh6FcY
	mCahgtTagxJH1JKVqbObvvmsa7Tbr4aUS2yB0cOB09ptWHbSWSUiYoHSnTMjNMBq
	A==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jh3s8ng4h-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:18:44 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KSGUgTYiRJhbyIJuE9r7Meqvj4+yeT8RqVkMwe/BexvI9S+UCKJsjnXT8/NsaATlGm/JLLngickT3JprX4mG3eivJv9Lc7MuLEfOeFcmURhe/w9Z+95fjqrzh9jo7GD22MdRjYSwDeWvKQTW+yBXK/PbfMtU96sy/NDFGL9E0nKjSH7A83QqVfFG82b0eGS1z3D6fG8YsbtqvizGUarWo8xH1mh8CQ6cA9uxY+yYtaMqj7jF5THH/s/gaGr54eQWu/4RcLLpZ1gMaWdHSAWm4+o0grexkFnYxsWXvtrxvtqBbV1utdSB6pN2wRWQEP2LTte3MYMmmt8VN/vKrN53oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/EZLQP6o3E0WNX6ae7QtfFteo/pLtngrE4cN9M2B8/8=;
 b=Gx7LutYp0VXEvnBdWQZxHq2gN4t9REXE6BtD1RhuchhmbGqXYS7NcJRmoXvEo75Euw8JxDEjmAD0eU24yOlXZwY3mt50tt3ngFCLUES0fWgUD9GngRJNF/itXEBeOGRm9yn5IA5W/sCU5hlaIEDyS+ic/GLq52C7gqZ0qyCvCuKnYCZMdWMz3sDZMmGx83Et9jdKMfZo2gyuUtoWvFkxCUQnMC52d3EecAY1vfLgI+HQ7OaiBcAm9F7GfVCTqixYRtNmDqaqTu+J85h5g68EzHc3y5MP/pzUWckGF7tp7FSUHgBbixGL6nNtLnG1wqfyLBHNi4c8hvjPyP8YsHySkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA1PR03MB181021.namprd03.prod.outlook.com (2603:10b6:806:5a1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 16:18:41 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:18:41 +0000
Date: Tue, 15 Dec 2026 16:18:37 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 03/16] iio: frequency: ad9523: fix the M2 divider selection
Message-ID: <20261215161837.7ffd7b4001923964@analog.com>
In-Reply-To: <axFdqUHLsMNY6IAo@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-3-9aee15b7a7a2@analog.com>
 <axFdqUHLsMNY6IAo@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0146.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::7) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA1PR03MB181021:EE_
X-MS-Office365-Filtering-Correlation-Id: 0caf647d-f7c2-448b-b2ad-08df5ac71559
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021121427099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 WGJGHViBdVjfvh3Jw8McE2eLU4NYX1g/h9ICjUzkkSch2s6JKxld99jfUv6mgcEIKNsNC/FQ+A3SyftR9MIaljZdbP8K0MPwT8ClL55cxEUUtsaLSneGLojoHe1cYAc9mA27WDHuonrTY954yhVX9mVsa1ZeNf5nxnimjESIYcvNwnjTV1PqGpIoFO4W7TtRvt3Ax6i6zJoZOhlXE/iss7lJSzQfb/P0PKkxYJmbmgNk6uKz2smSP1MtKanOxDDRLV/ywJ1nLxpGYHzC8vLr5tTp+TOY7kYihLxSsZvwfkA5JnQ385DI3UCjmHLDC78ewzDdEGOsWVi8tbALvfb+gc1u5jDm+ugP5PDbMR3oLDk5kVsjXnT9h+mPXeQ2fZTxwZGiwlSH1ocj4DNwphayUddoGNpmdJEhxVOUUgRMGdmqpCjf1KccQ8ZN29xUOEROoOe1Wt2XnbQZSaq80DdwShFFRinuUJ0XYqa5DP9L9igYC47dk5h0kZzrnN9sLkOKPeYYhttpiOCHBE7M2g6L8PUWPWH9VP/CQu33Oka9jsxPdbFmoNqJkkO4l7XDTuP6iVFaDxyqGIMaW/qHpEegjVM4f5fdh4pHT+AKBXECZPNpZQAXR89or4cBTBPysT1CGU2cPw4Wt8wJiRwWnL3SWM7plyaOW8QQBLdm37l7Nzs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?aDErVU1nbW9MT0RhZmtJRzh6VUNXTFMzK1NDaXU2dmtPN05ha1NKM2wxSHZ5?=
 =?utf-8?B?STlqSjQwYUN6OTFkOGhmdEw5L0FFeWxkei9wczNMeDdIUDVqZmV0RmlyZ3Ra?=
 =?utf-8?B?QnNBaUswY0hDMldwdXBoNzJGMTBMaW1vc3R2S0pCRVBqL25kMGwzSjFHb3Js?=
 =?utf-8?B?RUVINW9xQ3VLY1k1b0JPNGdEV1FhVzhPeVVPZHlOUXlwODEwY1pVdUtmYUhk?=
 =?utf-8?B?TlE0RWlwTmxMVEpxWW9Sd2dtd1ZWamU3UGZ0VmlUMExFMG9jL1AvQXNUMTdl?=
 =?utf-8?B?cksybjl5NjY4K2dGL1A1L2tvNkYyWHNSRFlYVk0yRC9BSllTTCs3YnFFWThU?=
 =?utf-8?B?bk4xMGlBYzZqNEphYXBJbVZ1TFRXMzZ6b2kyWlZ2UXRlbTV1QWg0RmVhRERz?=
 =?utf-8?B?TWIvY3R1RUlBUW9nNnZma3c0QzJ6aUcrZk9vZnAzK25HR2VzaUNNUHl5dGRC?=
 =?utf-8?B?eDdUdVFaRi81V1ZBL1hDS2RPenoydkJnWVV6WGRsdU4vc3krZFZCVmE4Ym81?=
 =?utf-8?B?VG4xRkFWZmxGQ05xcXd6UnZUYm9tcmFpS1lJR092aFJnL0JxQ1V4dE5JM25W?=
 =?utf-8?B?eEVDUzBxV1FKbnUwUGRwdENKQURxazVTMjg1bytTaTMxMkxuQ1hxR1JSWVVM?=
 =?utf-8?B?Q216M2FYT1ZRbnlVd3ZHeWZsVm0vR2VLZlZUREU0RWVTTGk1RHpIRXB1U1JY?=
 =?utf-8?B?c2xxSG1XU3hYb21iRWhxWVRPNjhSZWpSWlp2T1paVWlPZmcyYkxUekhldTlL?=
 =?utf-8?B?Qzl1RlRBMU5zQXo4cllGZEtEdi9aVk95eHF4ZEN0dnVzWTc1a3pzMTFsdHJ5?=
 =?utf-8?B?QXBZTVhYTlpReWhPYnVseDhTY1RnQWl2UDRoZlNhNU5VNG96RkNJNTk4VzVm?=
 =?utf-8?B?YU5Za0ZTeWhxbUo1SGtBRHovWExOcTZkWlB0Z3FSUmNGWGVTRExKUE9QcWZz?=
 =?utf-8?B?RHEvd0xCQjByLzI4NEdmdTBQcERwZnpnbHg0S0l3RFlmNWNKaTQ1QW5CSkhk?=
 =?utf-8?B?MXg5blJnaThvQVJsNGZ1QnJBQXE1MEVZVk04U1BBcXVrYzFqUExHRUM1WmFi?=
 =?utf-8?B?UWhucnA0SW0rUTJVeTM5ay85b0xMMXN0RHlsa1hnSUpJUzRTR3hRd2c1SS84?=
 =?utf-8?B?YllRU0dCdC9nbUNJUk5iSENWd1lLbDVUQllDSytJZ0F6Wlc1SWdibGNGWVVT?=
 =?utf-8?B?cGg4Z3F3ZGhRQ1ltVitiZFRmZUE5VEliaWpQNlJlTFVJSDM2Tms0aS95K3BU?=
 =?utf-8?B?d214bEVJVW1Xa1Y1UkVEdmRIWlR1OHhrd244c1dBNTI3Zm1HOFZOMnExWERJ?=
 =?utf-8?B?VS9pWHA5TmEyZjFFQWR5OVFUa0hlb0h5cFVyeGw4Z2xLOHhwWEF0Tm83RXIw?=
 =?utf-8?B?RHl0bWFBVkg0aTljNzd1SlJWWGV3NWFmc2owTzNYSzRXOUo2VHBCOWtqUDJv?=
 =?utf-8?B?djBnbldiWWs0WmRWOTAvcEpqUkxJTVRDcmJQTWtiWHZxajUzeDIyOHVVK1JJ?=
 =?utf-8?B?aGNkVEx3eGtmUWR2RW11cmZpaUhWYU1QMVhXdWxwcXNYVFpKZ3pvV0g5VjBX?=
 =?utf-8?B?QVFBNjJPdWlsLytjMUlzekNsdlA3Y014aEl5bVBGcmhqbStpK1FmTnB5emJn?=
 =?utf-8?B?N2ZqcDdTa3NCTFFWM1lvT3lKZEFZekpvSk4vVlIwelFPekxyK1NsWGo3c0t0?=
 =?utf-8?B?ZnhvUjh0MWZqQ2NFcVpwOTR0NmJDaU1ja01JcEZrV1hwaTRaZm5POHhwTjZW?=
 =?utf-8?B?TDhwWG9vTUgwYWt5VnZDWlVJQlo3UmJpTG5WN0lFUDVWUVlKNTRSclBOZmlK?=
 =?utf-8?B?NW5CVG9YT3RkVnBWNG5MQjE4MWVieHBLaXA5ZUYreXFBMFRZN1pZbm5XTG9q?=
 =?utf-8?B?alRvQ2pFYmNKRlZHd0QrVGVIdllkK2FZN1I1UlZucjkzelYxbGdXQjZGaUM4?=
 =?utf-8?B?V2xvYU9idkFNNm16TG5jUFZUSENFRmZVSjlkNDFuNVNqNzRRdzRHQXBEUDF3?=
 =?utf-8?B?dFRkdHBIVDc2TGdURGxZbytvbHZ3dVlpVVJKZWFnaWVkWSt4ME1pT3J2U284?=
 =?utf-8?B?cE40Zm5FMVVwZjBCUkFhOXMyT1cvQlg1cE5TUE00cmFkTVN4WVpjeklURGxN?=
 =?utf-8?B?NURycjdUQW1NbDdWVDd0Qi9wdUM5Q2VFbXNkZlhDbzFHZEVXV1hiOHJFc1h2?=
 =?utf-8?B?M2FRV0pYZmo5ZXlGbmxibW4zbUp0K2UyWVp1TTN0SWtzZTlWbHNlS3dGVnFX?=
 =?utf-8?B?OGZhMzR0T0lsdHI2QVRvR1hkTVRhejI5YitCallaMXhiZU5CcVRQQ1p2dVEv?=
 =?utf-8?B?dHIzZ1N2b0dFeEVieGk2SzhydVRjWkN6dkVZMmY5Q1pBU3lyV3FRUT09?=
X-Exchange-RoutingPolicyChecked:
	YgsZfj0kY/RGvTOwhwjJ3Qo/FeqHR73xbA4aBJ2xoxx+yV2/MWvh/Oph9fK/rp7cdEX/76lORSgBY8Xm0HGw4YQIAqXsoKUS3bNzbVy80DTFTqUCwg8Mh7iZ8Zjt17FSDf0vwwDmN8THkgFNqH7/of6i8Vc7EezLLrylTV1Q/fbDzrgDHicobKHnk1nbOC0GUP16siyN2+PMINx8rINIEjfIKOhdLi69Ub6wsqqerpd+8qm16NS7MlLD1ku9gHuBLqIDx5v+/zp2rRRUXlY3VNtYXajxImCIOT5pd4X8+ACHXrLeVjvHXog/3v6MvhxTnho3P0UnPxZTAOLPaPwQPg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0caf647d-f7c2-448b-b2ad-08df5ac71559
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:18:41.4932
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qgcRrO1Vmo4cxsB+U3lU9sk7fjcYZX2u/cH/er2ojqafDpgz2Dq0UFngmC8nY5Thg/PceIQe7ZPi2uxj/oCkyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB181021
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX8Ug+HUtnPbod
 dvDpHdVSVMDl6kKZfCbOoC/OCV423q2vuNDBc/z/d29GfEZBes6yxNY8FABZ2Cbd2izRGNrm9J3
 8wg0rgYo+hZjaU6V5AroQdQ7Oj9SPzRZWvVzKqKKGuldtCYH8IVsHs89VDOeJwBlLDVxujVrBgN
 HJAynicq6I3oYvgaT3Vi4Gquw7tyhJJr+3Mmw3exVGFNp1J7ahdjVuwSYWXZUo+zSTCMTkIf4Jk
 Iy2pea2pu3iXqpCq1yd7/YsdtEzS4yU2Df9LFdPYGRm90NXLj38HtxlCyK2jPeMlM7iEWGRRJP7
 QM0hUuRlS3Mpsicqw84KV/MvY0n5NN0OBfimi5qa4wHeIfxsG1+OrGZBXMNTpF5XQFKY3/l2Q6l
 j6KwMrFml+Ug49T0rcmMAFsRA5d7BAHzruywg881xtpx8Z7tylYglIxxwj8QQG1JpLtVTJnA1Ea
 ir9TV1YrSWqbPBqP+Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX02FotGjTzWXk
 3R5h5HHfQA6ewTTX9y4U4mPKZRU+NF+Rvbg0+WGIZPTCgODb5G/dWTr4+2mNUrkvL9v1RBaNYro
 YJg95anaAOwQFdiAjAn7AqROm6KY9SDdVjmGF8i1DpSb/wJTF+59
X-Proofpoint-ORIG-GUID: HKI3L1sRHLWzhHej32v9dj1bMieSAgsf
X-Authority-Analysis: v=2.4 cv=KZpHIgYD c=1 sm=1 tr=0 ts=6b216864 cx=c_pps
 a=2KosHvP3s5kmPOqSYQ0Nog==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=4o2bifbImb7V4ErStbUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: HKI3L1sRHLWzhHej32v9dj1bMieSAgsf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 adultscore=0 spamscore=0
 bulkscore=0 impostorscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

On Thu, 3 Dec 2026 14:16:41 +0200, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 05:37:01PM +0000, Nuno Sá wrote:
> > For channels 4 to 9, the M2 divider is used if it looks closer to the
> > requested frequency than M1. However, the comparison is done on the
> > largest multiple of the requested frequency below each source, which
> > does not tell how close the resulting output is. For example, with a
> > 3000 MHz VCO, M1 = 3 and M2 = 4, asking for 500 MHz selects M2 and gives
> > 750 MHz, while asking for 375 MHz selects M1 and gives 500 MHz.
> > 
> > Compare the output frequencies each source actually gives instead, and
> > only use M2 if it gets closer to the requested frequency.
>
> ...
>
> > +static unsigned long ad9523_chan_freq(struct ad9523_state *st, unsigned int src,
> > +				      unsigned long freq)
> > +{
> > +	return st->vco_out_freq[src] /
> > +	       clamp(st->vco_out_freq[src] / freq, 1, 1024);
>
> Better to have a temporary variable for clamped value.
>
> Also are 1 and 1024 because of the width of bit field? Maybe BIT(0), BIT(10)?

Likely but don't remember from top of my head. Anyways, fine to do as
suggested.

- Nuno Sá

>
> > +}
>
> -- 
> With Best Regards,
> Andy Shevchenko

