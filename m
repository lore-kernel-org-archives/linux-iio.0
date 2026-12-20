Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797767310;
	b=BXz29pZpxuGbPW0IFGPt54pGyi9Q06INphQsgkFNYoUX1JR+KTlj3C4tB1Nr1TKdXtYw
	 R9YzeExCyeYpr/kUA8b4gK86CUBxhfMju1V2Be1Mk9BG6w638t9A9QFxd4eXFPVyFGd7l
	 FLpytlABT8DSTmM6iqP62cnoxlRdezAfeKeRrSYfSu6W8dieMdkFkAFcshXb8mCvB0svz
	 b0M0OYQ2KrBcIq10Gd7Z1Riqc4uq4y1gJqAzsEVAOAUZ0eEUri7inIZJBGdlTxVAatPz0
	 qwMZMjzKPHpVQukM9HBSgDeB9dxqZ9LBL30E76UDORXQG4PZMz0eKnL3yMK8ovFoAPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767310;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NaT+xN1bUWSlCIOMhwWMRKbdgYMS3Yf71Fhb38FcQ20=;
	b=48j32qriWarSt8q+deazlFY4WX/dJ0ND+qiEYram6ht1FC1LE8Uy1Z0EWTguyLUKvZy8
	 eaEwwdHWitPMNFau+1VQbkjoJOLfy5MuPmHKTL+twN13DGhl8xcHDlHiIlHBxXCMfjpyY
	 qXM8OPtVoWVBtCVqccsXUl/B4BTtJZnGooaTC1N+w32P6jxRM/r3GsLYt4AJ2TVdCRdLS
	 6qkERJT1CqZ+wXqMh5CQkoriSozWECI/XQdn6Nrf13CyKtKzdrbf77YztFpJ4z4MqCgTv
	 qyo1leqhZvBwj2uNym4Nx+5as63b6kTYrphxkhMxTvqCdtpzpeepiT6x2bddA5GPZeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Rr5vlhta;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=T6CkYs0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A02C606A31A;
	Sun, 20 Dec 2026 11:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A02C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Rr5vlhta;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=T6CkYs0o
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9nKNa3287097;
	Sun, 20 Dec 2026 06:48:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NaT+xN1bUWSlCIOMhwWMRKbdgYMS3Yf71Fhb38FcQ20=; b=Rr5vlht
	aohqnKqRtu/Wd5mADSF5uoncMvKJaDRlvKF5FpidjKJr0FyAVTmgPLT0I3RNPeDn
	HC0FOnPQ/Uoud720F2mprrLJ7U13kEREwmyMzRydNyv9qLMkcjbCbBdFRa9P0Syh
	n+o0JEy4zwC+IXooHPs8z0t6oqmlwmPMoLyH4MHBxd4TJKSGdkgN071QsukoWZot
	CEFbH5sZJ4z6tIKbjce9ULK+Ms+tTdtMBGRzCsGZR+ASAnb2sjanOkupMTzq2oCl
	9eTu+v8roxoB2L9r+k93DM+WEEdyfEppo7kB7uWpI1PhkGMGbBwGjQRwe5x/YqAZ
	GDG9j9KnE0O6TVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NaT+x
	N1bUWSlCIOMhwWMRKbdgYMS3Yf71Fhb38FcQ20=; b=T6CkYs0oje5BxL58MmThh
	LggPH+TWMzU/SjY+NCjX+STnGMAulJRsXetk029CTnS+ULeaw2b1q07v7r3C8M5x
	EeOUmGYQrWlWP7qlPoMBSVXStVuN9QhhAAtzf/L58VntTJco71F+BUSHI2Svu/yE
	ewxmaZkEQwr2nMLJW82N4d8v9qrxCh6qMGI+E9VB9PPlDNYbfbmwS0eyCSXHGTUp
	x6L4rRcdLiugyN25a7XjJN7obBqNuKVVyeXSHPBrjTAOfsKC49nsM0PNrWHYfuOT
	DhUQ4heZU1gHEwAJwBUo/F2P58dXVJC9Kc3G/FgW9KwbD594AcS7U6QajpfOEhWm
	Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010064.outbound.protection.outlook.com [52.101.61.64])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94j8rga-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 06:48:02 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUawgXILlDyspghcc2zOC4iVyOcLYRrdpBBUO35Osb8tD33xbyeDNjhAKbNRR0f4Nn+OjbhUImvIaHz3fzOH8HycLGr472O5E80sNwEOnYHHBHPQOqxi1mub/GSMMx/aduw2XW4fd4GAmSqV2cZLR3mGWezZc+GzVSkrsqu3N42XjGC/ZAHo86JQLLksgphPuIGSHyld/BRZw+y382BOo9KomgDLSSfkjJiLp8z/aOY7SuY43YeA9Fal7/Z6leb4ubuM/ArJiIlbLRUEMBOLWAqhp/N411Jp5uogEnQXEXG6fwZYQahozjsBuC2nhNYGhKvfNM9UPx1EBGPBH+uwAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NaT+xN1bUWSlCIOMhwWMRKbdgYMS3Yf71Fhb38FcQ20=;
 b=HKfQO9xwHVoaj4auDbqMwlfU5yUS/qeK6GajAYCDcl3UCCXU2mCkk2Kf7NKoSH8ysYJu1stEF7ax0VhYztajSNxb95F5OGin3aPXRZx22VZ5skjxdcj1CrU9AEx6KhRjM5iDuTP2eOKD3AGlwxdZ4n+hhmNKKfIcOz+UqYjvTUS2lK36w/3M69tSLzaZg1HFwEP1G3yrQC3NUnnP6Rv+Y6OVCv549oyTQBHoWWjXIDDw2Xy8VEAWxAoEZ4IkyUzBrq6kAioCxHpkFYu2hki2/0EEkroplhKyDjj+W+cOVEvRDE3HwSuQnxHPBrotaCk6pwHhtVDUu/HuL5ssou6+TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SAAPR03MB661511.namprd03.prod.outlook.com (2603:10b6:802:300::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 11:47:58 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.010; Sun, 20 Dec 2026
 11:47:58 +0000
Date: Sun, 20 Dec 2026 11:47:35 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>,
        George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
        linux@analog.com, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261220114735.64aeefe9d8a0fb0d@analog.com>
In-Reply-To: <20261218181433.2bfbbe6f@jic23-hlaptop>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
 <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
 <20261216145551.c850f5dea4cb83e6@analog.com>
 <20261218181433.2bfbbe6f@jic23-hlaptop>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0028.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::15) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SAAPR03MB661511:EE_
X-MS-Office365-Filtering-Correlation-Id: 63899977-5950-4a60-d0dd-08df5e8f1747
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|10067099003|261028144727099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|56012099006|11063799006|5023799004|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
 Q/n2uFnEixQ7FCjpCfzEWk/8BJNmwwSs74qFTOJcV+JrnrUb9s5ERRs/k4KiL/Jhpn/XW5n6yjltzAfIjUGiXBv9ozazAjzXqKfmtFS9ZCN9U9SwNpB+b7WE6LA0IfjiVqG/xkMp2BM10ie5ciAunIWFX8CIxB5gt0rXEf+a1F5C2VVqey60eMnjNs1MGxdqulEGzLaqzpxJBFVCSJWDiFP0mWIOoOSGCMQmQ5zr3vWZLEZTqXLXmpyEEZt5iIGm5pwjtk+vxc+d9yS58KKSWW6zheBRI7VLTphAv27XocroY4+7AASX5hnc+nwz4s145WUwbhDXJsgkmi/edgjicp+LqSGgY56VPhmpt2X42UZ3mFgkXKoukcLG+RI69H4srz14JZr/CqOw+8qUfyBchFlA5IRWWMQlESiLT4v0T0VZmtt8yTt4earA8b8SIBLogKJIRsh27jt2gOsnON1uAvi7puwMtIS4N5P0IbK8bD3DEdCn32GySyv+kc3g5CW1zHZSQ/hXPzFKI8gElxKxkNR9YDMzA/iigj7Svd56Kp47Oky5Put343G6/bgRMLT4BYiRPjoI0B2oSKYNPSZWTAMmN08fxyphF/ixU9se5NVsH6ZqjsGXZ2DLV6OKBw3Tw7gA57B+0DPUACoQ/lpzEahbz0IB+QuGwGnJQGZl/Q8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(10067099003)(261028144727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZEltQURiQTVxVEZUeWl2MC9yRFpaSzZHTVk0S1JNQlJrRm8ySEQzbTZIMWpC?=
 =?utf-8?B?UHFWdUlrWlFudnlQbTBYTU5rKzlaMkN1Qk9RWEI0d29ENGxSWmp2QjJLUGpt?=
 =?utf-8?B?ZWhpcGQ5Rk9veHdzU280enhtamN2aW0zOWQwdVJ6cjVGdmRXTmUxUXAvaVFu?=
 =?utf-8?B?aVJnNlUrNmtRM0RuVEo2d0cwOFhxRUxmMkVrT3BIZkphV3RrdHIwU1FkYU4x?=
 =?utf-8?B?WHYrT01HNG1WYVRTZFQzekNvMEhWeHhZaHk5eWdURjF1aHBwNTNyeUlDQVNp?=
 =?utf-8?B?SXR5SDhvOGs2WmtsMlJXWlQxWjU0bVFpMS94T2FxQTNmS2FOVzBVU1oxb0Z4?=
 =?utf-8?B?dzE1YStzTFBpSjJNNFZIZzAzTnZPcjFFRGgvbk0xS0tzSWZubGtQTUFKTDR1?=
 =?utf-8?B?bC82YmtLS1lKamErMGpNWitzWExkUlkzajVDejczUU1hRDFoelM1SVNTQ2Rq?=
 =?utf-8?B?YjV3R1NnMDE4K2FjdzJlak1oQ3l5R0svVjBHck8rYjRsZDVIZWNRb0dGUjhB?=
 =?utf-8?B?ZUtDQ1dXZEFNTDlrM0hibTUxaDEzaFpIQTJPZEgvWFRGWjJjbnk4ZC9MaFdz?=
 =?utf-8?B?UzNQMDJnN1dhTjZGVU5JQ1VOSjJVQkFOTTVBZU5rNVpLaXpoNHhpcnBzMzBp?=
 =?utf-8?B?bWxiUEtRK2h3ZDJkdFpldklMa2FUL1RkY1NYZjBDalEvQUh6VjcwSXRyVjB4?=
 =?utf-8?B?WE1YZHhJSmYxdXZaZkVXUHdJaEVHYkZ1ZmhuMHpCU294Vnl5K0xxZ3Vnelh6?=
 =?utf-8?B?SXRuWE5SS0dhQ3FZZEZmRHFNZW5CUzcyN1JkZi9xZDQySVVzM1RCUFFISmdQ?=
 =?utf-8?B?Rkl3ejhaQzVaWnltNm5NWVBxTmVsa211WEVobFJPaUw0aytjVk92Y1N3YVpD?=
 =?utf-8?B?WklxVVY1RnF0WndxNmwxaTFkbU8yT0VBWExQRXlUWm8zdWUzNDBzZGVCZlBF?=
 =?utf-8?B?OTlXK0JrSE0vcmM0dTRnamZzUVZpbDdxcXhSTzF6M04yWnI0djRZVlgzbzla?=
 =?utf-8?B?ZFp2NElNeTgzaVliL0I2SEJ6T25rbDVRVEFtUlhKYmtjUW9oQXlLU1QweEM5?=
 =?utf-8?B?SURzNWtRQVUzNGhacXVPbjI0djZtN1NadGM0WEsvbkt5aHowSzFENytOUExY?=
 =?utf-8?B?VC9UM1lhaEx1QTQ4Smo2T01seUhkbWltY3d4L1czREdPSTBjWHkza3FjWjlk?=
 =?utf-8?B?bXZlUjd6cjN2L0J6ZngzREFzT3l5NHFWaGJTUFJ6aG5makxJUnNHU1pVWWYx?=
 =?utf-8?B?YkFQTUN6MFQyUDN3dkcwZG1yR0tUZE53SDhlK0YvMUIyS3lVNEhQU0w1VEZr?=
 =?utf-8?B?VVQrSkpTSkRscTJCUi96bVdXOWhMQmp4alpsOUNLY0dJVDBhMUpSWVVvYzFa?=
 =?utf-8?B?ZXl1ZStldWZLVU8wQ3lxQkZYQzVCd2ZHRWxBaXE4ZXRCWUFMQ3FGU2lYOW5i?=
 =?utf-8?B?Z2Z1RklJSGdtZ29oV21nWkg4cVQxWlRGU3p1Y0I3UHBXSFNrNzRLb2FFaUl1?=
 =?utf-8?B?VTlPVkxIN1AyWGttQ2RhdjdsZW1qTTBGQUlRWStqVzh2NE9ZNVhUWlVXeDJt?=
 =?utf-8?B?V2tsLzBsRmJ0LzBDQTg3NWxiSW1YQWRYQ2JkVEV5VFNwaWU0Y1pkVy9NemtD?=
 =?utf-8?B?Q3dNRk1XZDY0LzRONGxDa3FtS2RnU2wwVXJjOW1pTVB5VGpZL21XUDlNNnRr?=
 =?utf-8?B?VHZMaEdFbXhvSy9YUFNBQ3NrQmpsa1VYQUI3UlVCQ0hRMXp0QStmWkFMT2dx?=
 =?utf-8?B?TkVtK1lqZlc3SXhINWdKWEp1dmVxcEVZdWRPaFZLR1pzOHc4dVpyZ3cwWlpM?=
 =?utf-8?B?VlI1bCtIS0NSZHZJbWxuU0Rldk8yTXRNb3FyOHl1QjdwMWVsR3pJdzY5NCsy?=
 =?utf-8?B?UjhoMGswRlNaVGFNVEdNUmFNbDdpRWZqOU1hMTF5QUxkRjIwSEJKdGdFUFR3?=
 =?utf-8?B?RW1QZC9nM050RTJvcm1va0JCMjgrVHQva1F3bmFESHhXeEN3RitxRDJDTXVq?=
 =?utf-8?B?OGVFY2ttd2xkc1dLMmpxa0dGbzdjMmYrWHM4UDk2MWdjSHoyd3BsM0V4K0Fi?=
 =?utf-8?B?bFE3aTRodFlHZ3Q4MTAzTFk4L1dxVWdZQ01vaittL3dITDZnT2Q3YnlSWWVS?=
 =?utf-8?B?WmtsNS9XMmVULzVBcjZSd0dHd1ZWOEtiZlBYY3Y1Y3lnalB3YXlZRHVWYTZ3?=
 =?utf-8?B?TFJPVmkrSGZTd0ZPVUVaV0tmRXhQL3RmWVo0UHcyYVJLYk1BUVZac1ZEbGlq?=
 =?utf-8?B?KzhmOVBudVRUUGdZZ1hSNWtiNWdRcy9FdytHbldpK0FtSjBvamdxRmZRVXpn?=
 =?utf-8?B?T3dYQU5IQ3RHZXRONlRoS3kzYW1VRExlZWJkcmtCd0tXVTlXNHNkZGV6TTBk?=
 =?utf-8?Q?bQ16CTu6FD/QveTaeRq0ld32QkOEgML6AszY1aiL/LLpK?=
X-MS-Exchange-AntiSpam-MessageData-1: hjQuLEid5usIGg==
X-Exchange-RoutingPolicyChecked:
	maEf/7Kf+7yrMoaBbA7/Qk+O/nvO0jo4r3ZLLNPkoRbLprooxBqV+vaXdP4ZwLjn8quifOw+m2bliW5Bou0rtbG/j/wG+E7RkICiZ1rvsFUV21uX0UIWEsxaQxPU1w3ucJQ2jvTMWUq9Bev7YzOxUAuqHZnqLqSgObFSjloltfHsPWWcwXM0p9jSgn33XsCLtB3NNRtD1fpnbJX7Ycjaw6OQJdR1LHYktFrVvU/9r+F2/2g7hDwJd7WUKp2WQRT7JplOJY8tBihVeS02eUGk59xVQ2zFowtAFWQiqVuOuGSYNkSjt51rdNaWTt7Tyoljvj5YGqpeEOyGmZ1E4VWycQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63899977-5950-4a60-d0dd-08df5e8f1747
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 11:47:57.9612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FeKkRUNktq3ut6yvVuCJWZXahoY9tRw7lvb/iMirqMkpgjsRzCC0wXh9hlZcfLI59CvG52PZtn5TqpD9MTvb9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR03MB661511
X-Proofpoint-GUID: gWSRRpGsqo92YwOjjJjY2cGtW73AV8_Y
X-Proofpoint-ORIG-GUID: gWSRRpGsqo92YwOjjJjY2cGtW73AV8_Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzMyBTYWx0ZWRfX4L/gYA3dW/mQ
 r9zq3SAcLOKxOo3nPdDY5pblIPmNTA2HKNMJig64hKLy0QFONBRnFitelYYrRnBjYX97EG/xddd
 82wduhjuUvdRWoLEo1OAjUm4WL313Ur9RHTESgsDn7SNtSZwA78m5RF5MfQW5reaTNXEXh6aFUn
 L8xkPrtyVe6fRphT/X90HGHmpni3hNGLPRgNDdv9mxW0jeRhdoETP7c+UofBC4ZoNGOQvyNYrc6
 dBaSDT82wLrmajjRh4CObrY/sAHdV8YASTxWA8HsJo+89zdlnNJ1vkaigBP/Dff4sFfNiAwSG19
 bMnQ1gwXwXHxsvb0+NF4U4HO1eAWtM7agCPxEHWKidOxz8ffdBWqLem3xyUPSliSU5Zby/+T5Wx
 d7NSw1KHrjPMIX7NmoJCV7eFkKe6HggiFZWn944j3F2JW9BHNFMq1IVG6Yu5nUhcJb+3LFrpIW9
 pix0rE/gwsjwlmV8HLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzMyBTYWx0ZWRfXw3c5vZipBFPR
 TIK3H7mN4N3uRPLD0HQl1ADVeQ1ryBekKR2nBMnazWBXuYDodSsMMJuBYQH4VYvJKPjFB4Sjsbv
 OmeK1fWoaC0j0d3SPC6B9KKv64hxR3GBjJGcGMtO8pE97bknVt01
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b27c072 cx=c_pps
 a=0b+utHCzfji0ILmZHHcyhA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=qwhOZw6_6jiih6NIgEAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200033

On Fri, 18 Dec 2026 18:14:33 +0000, Jonathan Cameron wrote:
> On Wed, 16 Dec 2026 14:55:51 +0000
> Nuno Sá <nuno.sa@analog.com> wrote:
>
> > On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote:
> > > On 16/12/26 13:48, Nuno Sá wrote:  
> > > > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:  
> > > > > On 16/12/26 09:51, Rodrigo Alencar wrote:  
> > > > > > On 16/12/26 00:47, Jonathan Cameron wrote:  
> > > > > > >   
> > > > > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > > > > +	{
> > > > > > > > > > > +		.name = "calibphase",    
> > > > > > > > > > 
> > > > > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > > > > second user of it though...    
> > > > > > > > >
> > > > > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > > > > Then, maybe I could have it documented under:
> > > > > > > > >
> > > > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency    
> > > > > > > > 
> > > > > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > > > > mask. Up to Jonathan though.  
> > > > > > > 
> > > > > > > This one is 'natural' enough that I think that is a good idea.
> > > > > > > However I think we just ran out of space.
> > > > > > > So we'd need to add a new set of info_mask_* and the available
> > > > > > > counter parts.
> > > > > > > 
> > > > > > > I don't have a particularly clean solution for that.
> > > > > > > 
> > > > > > > Can either go u64 for each of them and have to bounce
> > > > > > > them through bitmap_from_u64() to use the iterators or
> > > > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > > > quite a while so another 32 bits should take us through
> > > > > > > a few years.  After that we'll have to just add additional
> > > > > > > elements and have some.  So my preference is use u64 and
> > > > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > > > for the upper bits.
> > > > > > > 
> > > > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > > > no impact on 64 bit systems.
> > > > > > > 
> > > > > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > > > > it feels a bit mean to make it Rodrigo's problem.  
> > > > > > 
> > > > > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > > > > 
> > > > > > 	long mask
> > > > > > 
> > > > > > as parameter. That would be a massive refactoring, unless new callbacks
> > > > > > are introduced and the old ones deprecated. Maybe that would require a
> > > > > > separate patch series. And I suppose it would need to be done carefully,
> > > > > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > > > > to cover multiple formats in a single type, rather than having this integer
> > > > > > breakdown.
> > > > > > 
> > > > > > With all the above, that might be too much for now.  
> > > > >
> > > > > You can ignore my overthinking.  
> > > > 
> > > > Which led to my own overthinking in the previous reply :). long info is
> > > > not really an issue  
> > >
> > > That’s true; I led you into an error, just as I myself was led into error
> > > by the parameter name.  
> > 
> > Yeah, I know :)
>
> Maybe given it lead you both astray and I wince everytime I see that in a driver
> it is time to rename it to element or something like that?  We can do it for
> the callback definitions with a comment to explain to anyone confused that it
> was named mask previously then start by having new drivers use the new name.
> Doing that would be less painful than flipping to an enum (we can wait for c23
> to become standard in kernel to do that as it brings enum x : long)
>
>
> It's in there with all the things called masks that are really bitmaps as
> they aren't being used to mask anything.
> Naming is hard, but sometimes I made some really silly decisions!
>
>
> > 
> > >  
> > > >   
> > > > >
> > > > > I could not help but give it a thought. I suppose that the following scales
> > > > > better:
> > > > >
> > > > > /*
> > > > >  * struct that covers both standard and extended attrs
> > > > >  * (we dont need read/write func pointers for each attr)
> > > > >  */
> > > > > struct iio_chan_attr_info {
> > > > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > > > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value  
> > > > 
> > > > If I'm not missing nothing the above could be a bit tricky. We would
> > > > need to make sure ext_info private value to not clash with typical INFO
> > > > stuff. Or do you mean having combined_attr_info making the distinction?
> > > > If so, not sure it's much better than the dedicated callbacks for
> > > > ext_info attrs.  
> > >
> > > In fact, 'name' would indicate if it is an extend attr or not.
> > > That might not look nice indeed.
> > >  
> > > > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > > > 	enum iio_shared_by shared;
> > > > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > > > > };
> > > > >
> > > > > struct iio_chan_spec {
> > > > > 	/* ... */
> > > > > 	union {
> > > > > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > > > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > > > 	}
> > > > > 	/* ... */
> > > > > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > > > > };
> > > > >
> > > > > union iio_val {
> > > > > 	s64 integer64;
> > > > > 	s64 decimal64;
> > > > > 	struct {
> > > > > 		s32 integer;
> > > > > 		s32 fract;
> > > > > 	};
> > > > > 	struct {
> > > > > 		s32 numerator;
> > > > > 		s32 denominator;
> > > > > 	} fractional;
> > > > > 	struct {
> > > > > 		s32 numerator;
> > > > > 		s32 exponent;
> > > > > 	} fractional_log2;
> > > > > 	char character;
> > > > > };  
> > > > 
> > > > I do like the above union. But this is kind of a big refactor that is
> > > > not strictly needed for having >= 32 masks so not sure if it should
> > > > depend on it.  
> > >
> > > You're right, I only went into it because I told myself new read/write
> > > callbacks were needed. =(  
> > 
> > FWIW I'm not that convinced on the struct iio_chan_attr_info stuff but the
> > above representation of an iio val seems interesting to me. Naturally
> > that sill means a conversion of the existing callbacks which can
> > definitely be done progressively. But it does require someone with the
> > will (and time) to do it :)
>
> The problem wouldn't be doing it (llm and a few dolars) but the review
> that there wasn't something subtle going on + the folk who would moan
> at conferences for the pain it is causing them for backports!
>
> + the pain it would cause those with out of tree drivers.

True! And I would be one of those suffering with all ADI out of tree
stuff :)

- Nuno Sá

