Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657751;
	b=u3HMdFwzBZZJj9kZ0Y53aXw8taaVEMEAEdR0rq0IJkG/DXLhXyDmEVt9VYn0FjenlGAA
	 8PIQq7TXSsSR/wE80tcwDjrZMLZLr3CpYG737/E+A31ZuaboIcHfaK2kR+CljcCs7okaj
	 oh5wgCOOnLcdkPbogFtHMOlWacN/FBGhDPciilYPJmSMvml0aykPUozx21EEvixvAH6FT
	 wY6dygO7bqYm4A6dvIDALsUl9SJswqmcQVPlrBx1bgOxfbWGbaQxHg/RLzoIFH3XCU2Do
	 50ZzhDoHNq3g9MIIK123W4VGSfXbSg34uNaj8VhtLLaTACafdvDirdLLIkGH4sZm0yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657751;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NXUNRuRD9MSUxXJQbC8paOlJcTVyDQjAoU9cpWbRr94=;
	b=fhFNvhAxG5Nl4rIWJkbfzemEcesNYOddTcLYWDlR+hGpZf5CipgXVFvAjbptKU/HoI9X
	 CIY1opHw+OpDRTVcgKa4Bx1UWJL3jNR8qyK3EtaiSDVydZYj0/Bzdy52HQL5jV0Li4lll
	 /51qGlUCbhwkR3bvrZCAxSis71PNJoGmfb9bed8/VapHs6Df+MNHflaVnwATwbPDBugJu
	 n8R8BLWUL9GdtIjOAZtqYHdhGtZxwVxX4Rv1ATNU6Z/6bMbgyEt7t4SRVVmutGeO+9a91
	 3/v4sopPBCvvfnwsRpaf3j+XMAUpng++fY6fiuQS6vefxvX8sXrLtGNAw6RrtZYSLLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="XYccJ4H/";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RYhBN91g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7060606A33B;
	Mon,  7 Dec 2026 15:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7060606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XYccJ4H/;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RYhBN91g
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FU0eO2603370;
	Mon, 7 Dec 2026 10:35:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NXUNRuRD9MSUxXJQbC8paOlJcTVyDQjAoU9cpWbRr94=; b=XYccJ4H
	/9A4BHlCNow9msase6utJIwx374mGFkPAAHGYsqEN5ZVi5GMt4Q40ybC1EV8vHPt
	go98t2cyjbgHx7EvdsX6XEmva9KRqZ7X28Ry81DtnPrvcYxB28dzvnwimWKZKLKn
	XXWRysBUj5o4+ar/JPXZ3bA7c4GpjWPYkZzWKQvzcBAgtLOVpFOUzSy0oNg0hpC7
	tBZj0jqBsc50SGQF8E8xskZGspFDnRZxeMqL148Q36XT1SIqJl3hpteoYeZtwzPM
	Msf97XBAlO+rOoTkuBSuZDmQ/ehJUYDRHxWik/BQHawdO31rqmCP1nAlXNnhqMoE
	7+hlnymL/3/RWlA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NXUNR
	uRD9MSUxXJQbC8paOlJcTVyDQjAoU9cpWbRr94=; b=RYhBN91gkFvk6sRcwszIQ
	0YWOYBmba/f/iAoyALkT13Wcb01u1Ni4cxuhm6KsUEYkJOY/Hi4rWbK4+S03l/d9
	7PnsCSw5R4VOhOMNdeogk8FdflDUR3XjqRPuaF+P0ExxPkCBzjBp5vLyXf06H7cW
	Llkz8fi2SCeJfd9XG0gR2768QvqDswDV7R9KAWiQ+DObmonXptLroo0+Mv6dOnOF
	GbNLpnafy+zX6dNtiuzbkHm4e42YKE0sBBY3+AG6Y9mPsKXQh0+jF/4feL0z6X4U
	+YPaw5CfMUbAFchVCuQrLl6AXZyGq79hgoQ61k4fZb2bLusDnlKQCBX0Cbffybkt
	w==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012064.outbound.protection.outlook.com [52.101.43.64])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jd43mwnwn-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:35:45 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=No5rzNkkLLk4vdUY13xh39q2zSAJbWzOqiB4JNwlpL/4f2sHL+YBzHbKBL7SVerfjjrKFrk8AX5pfpjVNJBAeo6nLYELyrSYpf/KymDe6PiuvInQjcX/i52ien0Fmb151vLSSylVh5HIR4cNWphhRe0mY5GaB82YZta2iF/l+EUS2XJksF+uLUlguEDxLbzs3vXIb5533mkynjOt4AIf8cf/ZCPw8YqybeRH7I/NqnZPdCxxDyKxz9CND9Ih1re7QCNsa7GzYWnHB1QFmgFV0EVY6Vdo7++rZbMmRERVIi9nQlqyfbN+JSYVxZhAUpn9Vf9nvebByP8drOh+V95/Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NXUNRuRD9MSUxXJQbC8paOlJcTVyDQjAoU9cpWbRr94=;
 b=nHmP56Q6LHpcIjcxQ20uGcoe/l/Zc+pgCa5nZmSJerDrBZdYFMEE4I02qTCLu4YtnuN2+RLzYuKpCc7w3bKsFUaC/qvFZuFP0NtekhDz2W7pEk4spuDvKMbL02kZznUne8QSplCHuM35HcDy6EsqGWhulOogJXSyiCqczUlvl76I786TFfVziVDye/1WXl1Lkj1gQhUWvhxoLiUdi/q4u5P6/h0xg9ZNb7s5x0u3pgoGx8eL/FZVLbNX5zM1zP9XHrrnsiPNGhATSH+ywsAg0YzL8GQIpLwoKaMfv/afmibG5gHeeadmTLFjOJzQiIehXQgzbX0UvrT4olnSnYd0Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA5PR03MB8477.namprd03.prod.outlook.com (2603:10b6:806:47a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:35:38 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:35:37 +0000
Date: Mon, 7 Dec 2026 15:35:32 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 04/16] iio: frequency: ad9523: fix GPIO polarity handling
Message-ID: <20261207153532.81efbc661e2381ab@analog.com>
In-Reply-To: <20261205225014.4b5a210a@jic23-hlaptop>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
 <20261205225014.4b5a210a@jic23-hlaptop>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR2P278CA0039.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA5PR03MB8477:EE_
X-MS-Office365-Filtering-Correlation-Id: ac46662b-886b-4b7d-eee5-08df5477bdba
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 bxbMCIhzoM0q79KWCJnpIGeyXYr3mOQ/hjG48D8gahATAobwj2j/h7Qtj7Y+vH9SM1/2zMb69D3m8cH09CW9b2e7H1wpPK7VGpD2IsULTb5iMvicNY3zlSQt4XQf5pIDNiAJntFNuNLuVTe9U1vNfiuH34l/Otdtes9VSz7njjz7V+ibcZ5gl18ehL30/xEHv+BO5Q1xmKx3YmZJqSQlPEH70KfHEAQqH16cRnm4wGCNO55Cx6lpgM3g7cUPFmcZYjmsYEJc233yxKUjgqYsUg/Ml4uUYwUpN99rLatLEvZywA2TUnV840XR5x0ROPDzMZ/E0yBFebUwP6gSbpHXO2YzndEV1U1XFmh8CdDIMzZcmWfPhtvwAZBGmpfL7uwBBwRYAaYqVVof4kJKTvqo/9emJ5Y6AMoVoY/qWcf+NXaNEsZnmbSnMqdRGAbr2aNkeMc1g5vpVltNMk8UVjJfCdP/fB0tro5/cuwcUUAUmzIzDhIDcfETCfXnxIqsBaUShOP28aBx3IrxOrbLrhsk3iQtiO3wBNnXZELR6pMu3cghvwp981922BMYjF46JfixNKzI5bWmPlmEsSZTwvSHILsUT8Tpt7AGjda0uH0kuiFzkkpXuhoNlZyddwFHz9fZ+gKxqOFK5JuBKE6ssEScMlc4c92PeK8S+2plLcrJCws=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?N3NwZ3JLaXBMSUZJVUNGQjh2em53YVZpVEpGQ2dOS3FVWEtWdEhWWEVBS2kv?=
 =?utf-8?B?YVZxNWtVbW9tNkNJcytiL0RwZkpsSE1QeVpYTFlGWE9VSUczc0ovaTZCYk1k?=
 =?utf-8?B?Zm5vWHExRExLS0luUXlVdWxlcTcrMG9LNGg3NklrOHJSZzFzUElSYnRDTXEw?=
 =?utf-8?B?SHp0VHlwZ2dxaDI1WmNKR2xOczBhYmNIYzRpK0k4ZVFRWVh6ZlJzNXVvMXNV?=
 =?utf-8?B?YjVlNXZ2SnRNYlQ3eXA4VEN3N3JDU0R0UVhzT0RIUVhYbVY0RVpmUnNYZ3Nq?=
 =?utf-8?B?UkhEM2pSZ1ZxUmIyejN6QzRlSU9tSmhhT3pJZXFqZnRmcFl5eHJxbkdPcWYv?=
 =?utf-8?B?NVhZNzhFWjJOajU3SnJORkMwR0RpVklSS3NhUmg2eWZZREhLYXU3ZDhrbUNE?=
 =?utf-8?B?QlFGMzE1aXN0czZabUs0c21ZODlNT1NOWU91cmQ5VzhibWZMMm02ODhwTjV5?=
 =?utf-8?B?TkYxc2NlVGk1ZmZYalBMa256NmtCemJ4QVBTVGJKNlRRcFJ2K1NXc2pnYmlV?=
 =?utf-8?B?NnVNaXZtWXRDUlVPdjlxdmlRemt0c0ZqNEZ0WnNTTGE4OVloemNwaFJkMURy?=
 =?utf-8?B?bG5xbDVEdFRsU0hmaW5jdXVQazhaZ1hyL29TdmxPS3VYeVpabHErenFJRGNk?=
 =?utf-8?B?MUZZSUNMR1V2QXlkcHpNcEFkTEd6VXk5a0dGaC95RmVmb2JsTlhwbWtHRWRI?=
 =?utf-8?B?Q1R6R0Q1WDMwbUZ6RHF4NzJmRmdhTGk2dUNuRDNiaFR3ekFFdjJkQkxsbERi?=
 =?utf-8?B?VVdQaDJZblpkYlhTU2lOaFRlb05KVy9OQXFiaG14R25BRlYvNVpSTTVVaC9a?=
 =?utf-8?B?Q3NNd25RaWFOYm1zUW5BaGpMaThKTFpiQ1NnM1ZkRS8wSHIveFh0SWxkNG0r?=
 =?utf-8?B?V1ZueDgxVk4xTzZ5enhzdThRZXowWnRtcGxjVWpPZXdYYllnaTd4c0NMQk9H?=
 =?utf-8?B?MDFoWFQzckI4TFljR3lpejE5bUdDdVdLT3V5K0l0MG50c3hnRFdiRXp4RnhM?=
 =?utf-8?B?bXQ4bFkrSDVYTGsvYXBuODFJNVpndWxiMUs0ZXJrYzkya1JPcThsK3YyQXp4?=
 =?utf-8?B?UHVWb25VblcwSkNxb1Zma2dJUnFQeEVJSmpEdTQrVm1JNjNNOEdlbDhUWkl5?=
 =?utf-8?B?NEhhSXpsOWQ3MG1ZNWR5c0w1TkZpa3FTSDRsOXZRRkp1b2gvc0FoOUNlbXVa?=
 =?utf-8?B?Und6cXYrMS80YWRxNThZN3U5eUhMLzlvMTdJeU5BK2FuWmhudDJnZkxvdEp3?=
 =?utf-8?B?TlUxODExODZ3MUFRY0RlbnAzYkpyUmNTbXNySXN3OEI1QkI0MVNOckIwZmpD?=
 =?utf-8?B?TitpMEZPcTBqMC9DSzJ4dEtEZDR6R2dkaWN6UHVEanJ0ZFAwcjlacHBYMC94?=
 =?utf-8?B?ZkhoeXdlV2w1WU5ReWRDM01acWNDdFRoVzIvdS9PVlNmU0E2WVBYTmE2Lytt?=
 =?utf-8?B?TkNPYVNZT0I5R3M1SEMrQ2JKVXZUSUZFMTZhOVFaRUdaV3JaYVp2aFpvYysx?=
 =?utf-8?B?cENmUEFjYU5ya1pBUlN1T3lOdTJ0aUlQV09IYjRaTjFWNVJvSnFNNW9zbzBM?=
 =?utf-8?B?S092SjA5MWRlcG5xd0JBOGRvTTdjUmd6cEZNbWNNcHRseDJiNUxQcW03bHdM?=
 =?utf-8?B?YWthT1l5OFcvUTRrTDNtWlVucmNyVzBNWXRLSDFvWmJ1TitOM2lWMHNZZkRl?=
 =?utf-8?B?ejNCYmxxdXcySzJOMWV2Y3IzemlzQjVwNjRYVk8vT1FCdXJQa1ZFUFNzYjVJ?=
 =?utf-8?B?OXJNTTB5MmZWTkphWklpT2NWK2lnSE9SREJXYUxuWGxJS0FSbEhnVElrZkNM?=
 =?utf-8?B?WjNsb1pVWlRJUzUyWU9qaUJ6QnI0dkY5bGx6OEJaYVlYMktTbi9lalErNURU?=
 =?utf-8?B?Y2puL0p0bHFlUFJnVHdpM05EQlg3dUFsOHVOSjBuYit2QW9NYXFIMDk5RVBp?=
 =?utf-8?B?K1gvQXFhU21weFZoSnZqMVhma0JUelR5UFR3MVpZb1dhUG9hWmxEQ2sxdlBC?=
 =?utf-8?B?Q3dHa3BvK3Z0VVUxNTN6b0FXaXZ2MDg1b2ZBZWhZM3NNL1Rzbk4ybUFjTHYv?=
 =?utf-8?B?K0R3dEdiYW82YmVyYXY0MkFOQWZRQjEzVC9Lbkc1K3RjV0JWdk9wK3lDQm5C?=
 =?utf-8?B?cDdMVjFxWEUzYkhUdDhKdEVZeCs1a0dNcG1QWmNnNW9tSk9kamttWDhVZ1ZR?=
 =?utf-8?B?Mm45MXd1czE3VGVrbm91Q3EzT1FlTFlITHMzdEo4RjBPeTRYUWpxYjlXZFZV?=
 =?utf-8?B?TnhISDNPUWlOY0VTWUVPeEc0TkhmYjFnQUltNitiNytVaE91UjVndXhpOXZh?=
 =?utf-8?B?TlpCc05OOEFMbXB4bmJnZFF6YWt6VUsrNHAvZFYvUUppSVpRL1Uvdz09?=
X-Exchange-RoutingPolicyChecked:
	HiSsOqvQtVB4B9HCbM0Aht0qo6IWDTx9N4Ov7bFAG3S5i8PEWlW36ciYGtF1E4v1TzQmhVmyL1ZymSo+Af9R700gjrnfVTVi0YVBPy3kHMR0KrfLbXDPb+4XMjrr3fyjgxlJuk5mlKHoHdLZrmiUrK3uo5hvJDEUDzbHXM48Cife9aaWJh2oT065rO3/yzt2DJaWzD07z5GXDLddauKZAR095gEuDBP21pmg9uRGPV9CS+uIOzxeBVAq973ffngMTpjC7sKyzwy6ifRaigIGEUEOJLVFee0DNOvmDi0rLUCKjZQWXu3rpFwnaOmgwMPNt9G0MiXq6kfko7bwugJsZA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac46662b-886b-4b7d-eee5-08df5477bdba
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:35:37.2584
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /+6FBWg8CwQumOTY5oU97hgiyk9XkxiJ7Gh6voKrmtLGWsFeJ55hlBWpzeviuauUMYen8/aGssIMaWWhOBJzSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR03MB8477
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MiBTYWx0ZWRfX/NNlYNaEzSG5
 ub12uy0FXZliXtSTlCqgK0mLVq6m6F585LAd3pbLOwlAg06vY3Xp8iXNClYgwTuiQmSqngEa5P5
 XUJj6xvmGlcAogJ2/uh1veX+GSAM2mK9s8r21SzNLKyHlaI/kjso
X-Authority-Analysis: v=2.4 cv=fcE4WEQF c=1 sm=1 tr=0 ts=6b16d251 cx=c_pps
 a=vzG6OqJaKuDO37FI3iuMvQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=01oCOvEbrvRZBE8EBNwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: _BJ6bLCdzpqEUY5s5F9WMBu8_LjzjL_P
X-Proofpoint-GUID: _BJ6bLCdzpqEUY5s5F9WMBu8_LjzjL_P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MiBTYWx0ZWRfXzFcLSVKC2aw5
 2O2JWwqBs8wysKZwSEEZ3tYtshRpXLudWHyg26yxBvkGIVXlMZ+fb0k/SE9svYv8Wdo8SXZWUzH
 FU+C7VjzeaPQny3PA4THJMUEhewt9WXBU81r7LRkSMBJe08sai6AgE028EKay937wETivMY7Wmb
 Heoq9m1fAmDgLZC54K/4Fvcwmjo0/y4iaopt08t/cTctHVcwTUJmbaCKdBOR0glMqi5ho51WEsa
 KGK5SHuqwZYJhDwgTxttGadwovALQRUxcdMCMrWwRSv4Ea1vvIgzSn+5J3KktYcEsc4mQ2LB4uJ
 aM8xK5rAUAk1w8ERSFhkMshMEpBZadsd5Ssf3gcraL5u7kGTiJ/Db5C/thKge5bWmPB6dXTwUWE
 AxqAT0bJAyKE7Glxk77q2aKSFWzk/+pOGPPl2DlaA3oIWA5X/xCrhpX9jDrsb7MU7f48T9aX2bX
 py0jSBVdWI55FzRKrrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0 spamscore=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070052

On Sat, 5 Dec 2026 22:50:14 +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:37:02 +0000
> Nuno Sá <nuno.sa@analog.com> wrote:
>
> > The PD, RESET and SYNC pins are all active low, but the driver handles
> > the GPIOs as if they were active high: it drives powerdown and sync
> > high to keep the device running, and drives reset low and then high to
> > reset it. This only works if the GPIOs are described as active high,
> > which is the opposite of what the hardware does.
> > 
> > Use logical values instead, so that the GPIOs can be described with
> > their real polarity: keep powerdown and sync de-asserted, and assert
> > reset before de-asserting it again.
> > 
> > There are no in-tree users of this driver, so nothing relies on the
> > inverted logic. Out of tree users need to flag the GPIOs as active low.
> > 
> > Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> Hi Nuno,
>
> This is a slightly odd one.  You've called it 'fix' but then not
> added a fixes tag.  I'd add a tiny bit to the patch description to say why.
> + if you really don't want it backported, remove the word fix from the patch
> title.

No big reason. Mostly because of:

"There are no in-tree users of this driver, so nothing relies on the
inverted logic..."

But I can add a tag for the sake of consistency.

- Nuno Sá

>
> Thanks
>
> Jonathan
>
> > ---
> >  drivers/iio/frequency/ad9523.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
> > index e6913ef36fb0..92bbe4d196b5 100644
> > --- a/drivers/iio/frequency/ad9523.c
> > +++ b/drivers/iio/frequency/ad9523.c
> > @@ -982,22 +982,22 @@ static int ad9523_probe(struct spi_device *spi)
> >  		return ret;
> >  
> >  	st->pwrdown_gpio = devm_gpiod_get_optional(dev, "powerdown",
> > -		GPIOD_OUT_HIGH);
> > +						   GPIOD_OUT_LOW);
> >  	if (IS_ERR(st->pwrdown_gpio))
> >  		return PTR_ERR(st->pwrdown_gpio);
> >  
> >  	st->reset_gpio = devm_gpiod_get_optional(dev, "reset",
> > -		GPIOD_OUT_LOW);
> > +						 GPIOD_OUT_HIGH);
> >  	if (IS_ERR(st->reset_gpio))
> >  		return PTR_ERR(st->reset_gpio);
> >  
> >  	if (st->reset_gpio) {
> >  		udelay(1);
> > -		gpiod_direction_output(st->reset_gpio, 1);
> > +		gpiod_set_value_cansleep(st->reset_gpio, 0);
> >  	}
> >  
> >  	st->sync_gpio = devm_gpiod_get_optional(dev, "sync",
> > -		GPIOD_OUT_HIGH);
> > +						GPIOD_OUT_LOW);
> >  	if (IS_ERR(st->sync_gpio))
> >  		return PTR_ERR(st->sync_gpio);
> >  
> > 

