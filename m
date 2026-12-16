Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432971;
	b=ccO392Vlm3AjK2s5MbHof6+DoLLWjwzaZ7dDDgusnbrrBhTexMWHOU09auZrJF2T1kyL
	 wN1F5/0kChppTWSOJlBziP0yQcRhhhK+Q+csij0n9CP7BCtqMYVAcq7LRU9C4SAc7+29q
	 Oh+nGBwfvAq3VE8t/xFYgShhoOVlDJKonExThfwqy9HKSSSIZt8mdTXs5KU5XpagtwXEw
	 FWsL7u/5TK1kfR5Tzg+YcmrGR59U5TmvF+x6kdElscYrQGGIso9HLX4JlxPx87beTYMEG
	 IImNH/exo/4tDXB6zCQDdtxof3BeX8Trxc3CpkWLH4z6WjBLbMlZo23yzJWSIPPtaeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432971;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wpv6xGawIvw3YaasZRw5qOSHafg2NQIW3qrODhi0zv4=;
	b=LkVKojNGIOGMiHTnmu8Tv5hdmOHKmWmc7viboSwnFn00AOg/3EHBasPJsgoAUyJIIHd+
	 nnkZOFtvHHqk5zzfz11yTVvme8dVgYJ18rEvDGae6Tj9wWiqZw6Q7/fx+o/P+ORHOYIHz
	 WSHTmope2qngEgrLlZuEozJCMgxmy7B1lu31X+P93X7eFx5IKzNau9bYxsdWxWfFOWsFP
	 +wPYMUFRvyuraqCkE+5OCtqIlUigZN3+ZSu0Oz67MzUVu+GYoAot0YFQyBzLb9BwwNsNg
	 ZBRpNPsvv7OrDs4uCTh5LZx0k2cyDeX6gXi1VePnMKEmR/Y2MEY6OdirdaK96RkxOZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="bI/Tu5/R";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JlNfjIH7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAE4606A31D;
	Wed, 16 Dec 2026 14:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bI/Tu5/R;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JlNfjIH7
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcxJr2214771;
	Wed, 16 Dec 2026 09:55:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Wpv6xGawIvw3YaasZRw5qOSHafg2NQIW3qrODhi0zv4=; b=bI/Tu5/
	RzMPJKWI+9WfuKyYNz5ehb/8iBquqrsxBS8QD9SLa/ToFftLDTBfcyQBhgZvBgPW
	FOqaO0W/yOvCbk1JJjcvXieKRj54mrtIBaK7Wp0NiPjNJRu+QnCs1aBy07kly5Q4
	7w938qDlMLZSk0BU5O60DZdTvb+V7iJMaSvazESkCKVp1PoViDUxX3lkxs4wGvqX
	/nERHMgHsQM5SSHWuIx+LaGk3QDnlWxHoMHNsLEN393lsXzKP4cI5aYLT9h5QhjL
	eDKupXX0m0v20nKZOTzPs47TjTozBNIIbxgApewFkmNWZhAZ0bqxxPFUm7AuOR8e
	OF1ETDjYs4hsXzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Wpv6x
	GawIvw3YaasZRw5qOSHafg2NQIW3qrODhi0zv4=; b=JlNfjIH7PJUNKTJRtecVe
	U8RatIv3Ku2tI3OAHyfuOlsnUM1SNWvbfmktwnZvIP2RtTuZrdgspBMctEDVNBd5
	s3E92uOj0JAGyJI1xWPn1Iv7WXFHxWGO1dQwkBI7HuD7hVjQbh89LUgmYyWVVVul
	0YdLdP5zKgEgzqiaf3w44cV8u+YJ6W/R4nmsbsx948ce+1V/4mP8XEBSNTHZ0KZk
	Y+DTsjcEZ2XFl+fAGn6JOm5y/eFkZf0ZscHK8bWSUnk/vcVkWkVZQ3cRT3js5Zf2
	03j2gCH58yijpjOZQruZYiyiWfVblrBAnonB0WjdFAxGZ/Z3QtuL5cINBrBBt78C
	w==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012053.outbound.protection.outlook.com [40.107.209.53])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvus7w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:55:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kIV78yz/m365KpRNuGfSlQfPJXUjtDaKmV6pYlXiq23G1S0IFa2Bp08UMwfQtiBmRCDG+/XZkq3dz4wQ8QJOjyU8ucdrf80zGR7Hxd1mQ9mdNjGF0rlSbu0DdarfJzHFO/7yQPxW0A6T6yM5DlZ1Uz1S+3KQsSvvOhGAQKYcvRWXoxbJruHQrCC7hi4Hvnyimnu1IMoFYRyv+GGhxthyp+bSx473hsMBRW2/Ga+SwpQ8F1do/Sa5RMVv8gm/nU4zF/57iOkZo2jTw5a+9+KxjIrVm26pdDcLXK7oTA3mhJ94yeVj2Nor1W8EHarkaNnig4csvzZAsw2/bTrtvC98Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wpv6xGawIvw3YaasZRw5qOSHafg2NQIW3qrODhi0zv4=;
 b=O+584n/uqeW9BGWvQnVw91LmJCL16RJLaVWA8sWZAgV7sJMxGDHJZe7CBUWnNS9sD7bVL5wFck0NQJ+ZCnHlPmCd+IwxPKWYMkUmSJP5Nvs1lKZrYYN6s9k6gtJ+Lxw8AYllzJ5aV3aek1iQco7R0K3Oo6ODLG5UwAA34xUnIBJjasgScybYxamzDAw9PhYQNX8oYhnNPr9fKQEFrlBw7/dl/cTE3CFV7FPuYM3fHL37SnsAaP1mKipfKi2soKDWFxXlhRsU09GcwBQDRWbji3mncT8kTmT06mIy3AN9bALX0ANwU2GAnwnDtRRq6q1g3WUSnW5wLlpoIaKidME6pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH8PR03MB989579.namprd03.prod.outlook.com (2603:10b6:510:40c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 14:55:54 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:55:54 +0000
Date: Wed, 16 Dec 2026 14:55:51 +0000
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
Message-ID: <20261216145551.c850f5dea4cb83e6@analog.com>
In-Reply-To: <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MAD0EPF000008EC.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::314) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH8PR03MB989579:EE_
X-MS-Office365-Filtering-Correlation-Id: 295a2282-9ffc-41e5-a990-08df5b84af5c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|4143699003|56012099006|11063799006|5023799004|22082099003|18002099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 /CjURqP96L5/EnlMjufNXaz4W/AKS+TnY3c0+4ipeUiE1W8/IEYs4g1G3IfJaGi+GFCEZvfFiNyMh9tgK257fQEiAUB6rCjBwMZRtl83aijuRtv/jU0nwflU+k56rqcFCPTdCuALywnV0jL4LuE6YsuVkTf7/Wz0cDYrmAX703zBRBbPpT3dzjTo+UeBHcy3jf7wZoQyJQgn5j1wvYlnvs35GWN4/8KfFtX6zb5YA3AQ6raPV7EFwlbId/qYS3HBe9sVHUpOBCXDpagvsNMTgoyihmo/rJZtmZPaFm+jM7fm0axzyUS42Tm9EErM5NSOhwqIuhmx7ooyc0jH+Nraj+Btc6+va+OHKVDCgYSW0A6Vi9kTyUMERz835BhnnVaqivwextPFlpbq31v3V8XrMMNA99xKmGeqbp1FMeLtKovLXehZC7Jf5u9IAnLq/3pt5Lsel/jfR/yjNIr2le5EFpy75h92Nmj2P4OETV+OUfzBP+P1k2cf+/lH0XilYgkaBxanxDhxFszMpnj/3VhvVjJYX76IwvziIdAjPtnlk4dn6uFlwMPt5VqBPji3IZIOMrQDnk2ycmnB8lKmnfa6jKTIMcn2EvQWMEOfU6lhxN9fuJkfGrsAU44dGPQQMGjzFe4E/JX+dvETMskByOxTgpiBFNpujVGGDvlYJItnNTU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(5023799004)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?b3lCSFZIMEV6NkpZa3FzUnNlcElGQVVDNFBNUWpJQ2Fya3duQ01aT1lPcDg3?=
 =?utf-8?B?Q01xSXBhbjcyMzBEK01xTE5NbTZaanRIRW9icmlZeTZwcmFRWENreHRxL0lR?=
 =?utf-8?B?SmR3RVh1M1F0Qi9meWpoSHVHMHlmZlZ1d2FsdGFpL3g3QUJMLzNvKzhkME11?=
 =?utf-8?B?dnUxa05jcE1LMWN3VmNmMEZHbW5OTTBhb2VYcURRMmFhcjVDc3VkT2hFOXd2?=
 =?utf-8?B?cHhFYnBOTm5laDJ5eHRtVXREV1ZGOGttNUt6NHlQd3Q1NDJhak1iMXBDV1RW?=
 =?utf-8?B?YlVLcFpuYjE3K0xFM2hjN3JnS2ducUxJckVzN0YxRERDVnZBQllibFI2dWVY?=
 =?utf-8?B?c1owczJzdWlIelZlUTh0b2Z0NlVGS3AwQ0lrMnA0bG9abnFtZktXWmx2VW9M?=
 =?utf-8?B?b2tmY09nQ0hpVjdHRVhGK3NYVktKZWNtRzZKTXhBem1Id1kzWWZjejhJQ1lv?=
 =?utf-8?B?aFZUenArVVdJWnVlVU9KczZoUThsYVg4clcxeTJTRTVlYTFrQjJpTzFLSnNZ?=
 =?utf-8?B?ZDdjb0YvRkc2Ynd0cjdHZm1YQjVNRkdORnByaEhiUXRZT0gwT3B5ZzN4eDg5?=
 =?utf-8?B?TXhabHpHSnZRcVhTZUkyUHV2U2RqZlVEeU1VclBLSytsc1pmNWlaT0pjOXZs?=
 =?utf-8?B?cWR1ZW94dnRmZEJsU3JOU2w2clY3YzYwQTdFdXpCMjFUN3NpcnB5SU53T1BD?=
 =?utf-8?B?WjhUMDNSLzFLK09WV2Y3MktQMXA0UVBaMklMREhhc0JqNlFXK1Z0WThuRDdR?=
 =?utf-8?B?TklQclVFbENSV2lITkVPbE8xR1UvQVpmOThYS0tpaUY0VWhCWThYeTNtS1hK?=
 =?utf-8?B?MUJaK1JYZlZJZGZmdlovVjFZWVMxKzVBcFJOT21oMXNrTkQxOE43eU9QeFdC?=
 =?utf-8?B?SHQvcXR4dDR2d01YQXgyeGxoaGQ3MmNZa2NFMkNrTXcxcnJtcE85U1cwSUQy?=
 =?utf-8?B?M3VPRWVpTEdjeE1MM3lHaUZtcjAxYitWTmN3OU5JVXcyQUM3R1ZCdnIvUGI5?=
 =?utf-8?B?S0JOSWdtejY1d2RmL2dJOTNOQ2YvOVRQeW5QZ1NPNlowN3B6emhITmhFWmpK?=
 =?utf-8?B?RjE2Z0FQNGdXeTI3TjNmMEEvTUtCRUR4bGUxWldibmZ5ZDhyOXB2MmVkS3dx?=
 =?utf-8?B?cnpjMEhkb05wWlptRElYcEY3MzUvZUc0TTRKZ1hhMVA1RW1yZTFNdjNTZXBS?=
 =?utf-8?B?VHFoRk10MFNWOE1oYWg5bUFYUjhzTG9qdFExeHhyaHdYN0FRWXJHQUtYUW9t?=
 =?utf-8?B?R2wxeWlmMGx6RkVBUmd3a3NFYnVFUkc3ZjdHMEludDdtQzdIQWRNaEhFdUxq?=
 =?utf-8?B?cTEyMTBlc2paWEJoaHc4cHVGcWV2QjQ4VG9wOE9yK0hpU0toL01raFJkNmw2?=
 =?utf-8?B?TDdFRXRncE1OeFRIVXZQUW53K2FXMk5NMUVidHNpOFVaTG4yVmRXVmN1VmQv?=
 =?utf-8?B?Vzh4VFBicXUxMnIyMFI0bjhUR3NVUytnQ1JHWjZzbzdxNEtVLzdKd0prZ1Fs?=
 =?utf-8?B?TlB6VDRFT2dVM2llajRERUgvbkdOOVdnWmJ5clZaWVlwb0dSY0dOejQ4dGpN?=
 =?utf-8?B?WUd5TVFFV0xBZXk0c1d6akdscVBZZEJRRlB3S25POU5YZXBxL1R1L1pHQkZJ?=
 =?utf-8?B?NjRDUVhCUlRnL0VBalZaY1VsbUZTRXNTMzhYa200blpSTE9vNjlXZUFoZHZJ?=
 =?utf-8?B?RDd0VHYyRnRFa3ZZdkJPVzVtb2psNlpRVllNcW5IL09TZU1MaXRKT2RQMGZY?=
 =?utf-8?B?RXpWMCtBb3MwTHBhY0V5VExNL0F5aFhzV0paQkJuUUlBRzNwazFZVUlYSmdu?=
 =?utf-8?B?RW5oMTB1OTRGbXpEVUgwUzRKS1NEazlUNWZSMjkvYTlPK2lqbEh2bzR1end3?=
 =?utf-8?B?MXcrc1BTTUFkb20rVG1DZnAvVVJ0VlVPR3JnOWRYckhyOGhSTW5UeHFvWmhE?=
 =?utf-8?B?dHc4WEI1NkhxdHJSS3NmdktEVkxqYVhZSm4wZmdMUXV0N0R3c1VNbnM5Njh6?=
 =?utf-8?B?bURubHVaRGlmUXM4S1BTL21LbFM3clZzclVzRWgvTGJXQ0F0ZDlVZU1vMVhh?=
 =?utf-8?B?UXovWXVJQW4wclNYc3hiWDMvemlPYUpOVExONFREblIvSEhVN0hWdWp2MW90?=
 =?utf-8?B?Z0hmRkkzMjJrenVBVjBJUkJpRTBTRk80bmthc3AvSTMySnpaczVBMG5LamQ5?=
 =?utf-8?B?bUMzcmU5WXpUdExCanZMZkRob3VHaDQrYnA3OFltMGZ0QVdMN3YwcXU3Q29W?=
 =?utf-8?B?aDB4cmZweHUwVTRhWE15UXpuaERTQld4WEdnT1NHUklGL2lNTk9xTlhqdXhZ?=
 =?utf-8?B?RExqakxzL1FzUGQrbEtlMVMwMGdLOVRLeGNQL2tPcXA5b2FNZjladz09?=
X-Exchange-RoutingPolicyChecked:
	jh7Vg1R1+OSxHDFY9qHfyU+pi5hugoztigfdpv9Pjy2mvtqwp2JNvtX5APVMNZrULDBiSmGjmyp1tFz+kMDaD5E+/8y8BKa9LBYv2ITYc6/zys4fYdvaLP76x6w8WqctDNGCANSk2bFV679+JI5q+3bJqZ2/EizW9z/w2xTZXo0NYSNxjtMNc6cAXVYpofbL4X9Lb8CEWfp8+NfJcwfjGU+H1TAdiRyBixgaw6nKcro3j6e7D8cLDs1d8zCWrZWUCTBFLfQMrz8MACMBsMzbKiEr4y7knwQ/BotJGMvQpf21cgfBCJiuoZRGXpngObB9AEUGk+O6foVOk7dt1nHtdA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 295a2282-9ffc-41e5-a990-08df5b84af5c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:55:54.7756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vu6BePAun14TpZSS1OzBQQKfLg4QMHN5gKeJkdFpTslKXAD8NXyJ/WwM6fK+QPUyaYMfc1Txbxw7OQffYPfHEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR03MB989579
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX6qLr5vuix4Zf
 dyYTaji2XRwnsgqjGWq6Oxn8NsFmWftCNAiu7AP2HNJ2Wo9L99f520d228U7pitM197OrgLCgMA
 tVRP4RMosKzocaL3IYbT2mlWCx+9POSd/5fJ5/JuCIR+ACbW8pob
X-Proofpoint-GUID: gT58m62fCllcUbSBsmU3tyfE4hKfGz4e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX2KZfDMujRiYv
 WyhKMMAbj9sRkz/AN0014zJLrOUvf5ccIMq7lEFdqsDeNQUfyTJOFt6m7rudx+gSD83S9Cxkxj4
 1SuPHNAg3HTQeo7iUCQszGPtntVy10DmqupxZKqAq347C9obnWloqldkIbvsZEOmXlzpNb0Zg51
 NEGEjDZ/ymr6KAJWG2n30G+sEIVg44hKobmi5E3qQlHc/nMIrgDfCK9DTpGE6aTEsMsRv8FNn0R
 wzHNZXjRAzFWabVRW4tDeGA0JFsufCmGJ3IEr7bhcdnyTpEHpjM8bMjmtUkq9bYEqLIR/LLjYSN
 bl1KYCe2p06rjTjcGvrQ4nB7ighFP1l7uGrF0ez+fQpxGfRGSLKyu3qYjn8/0qbzftwTN7OZv44
 IdQc9nR/BY+54GnlqXOqCD65i/waKJJMaiBvGPDEq2BMDFruQWzHprtoQ0OqDq1j0v5etFJKKb/
 qenNbIeiDKY9N2Xuu1g==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b22a67e cx=c_pps
 a=5XdDR3/zV2dQAmk0xmzXVw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=ZB7Kdxx8M9q-UFtmdjEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: gT58m62fCllcUbSBsmU3tyfE4hKfGz4e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059

On Wed, 16 Dec 2026 14:11:05 +0000, Rodrigo Alencar wrote:
> On 16/12/26 13:48, Nuno Sá wrote:
> > On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> > > On 16/12/26 09:51, Rodrigo Alencar wrote:
> > > > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > > > 
> > > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > > +	{
> > > > > > > > > +		.name = "calibphase",  
> > > > > > > > 
> > > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > > second user of it though...  
> > > > > > >
> > > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > > Then, maybe I could have it documented under:
> > > > > > >
> > > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > > > 
> > > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > > mask. Up to Jonathan though.
> > > > > 
> > > > > This one is 'natural' enough that I think that is a good idea.
> > > > > However I think we just ran out of space.
> > > > > So we'd need to add a new set of info_mask_* and the available
> > > > > counter parts.
> > > > > 
> > > > > I don't have a particularly clean solution for that.
> > > > > 
> > > > > Can either go u64 for each of them and have to bounce
> > > > > them through bitmap_from_u64() to use the iterators or
> > > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > > quite a while so another 32 bits should take us through
> > > > > a few years.  After that we'll have to just add additional
> > > > > elements and have some.  So my preference is use u64 and
> > > > > have slightly more complex core code and set with BIT_ULL()
> > > > > for the upper bits.
> > > > > 
> > > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > > no impact on 64 bit systems.
> > > > > 
> > > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > > it feels a bit mean to make it Rodrigo's problem.
> > > > 
> > > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > > 
> > > > 	long mask
> > > > 
> > > > as parameter. That would be a massive refactoring, unless new callbacks
> > > > are introduced and the old ones deprecated. Maybe that would require a
> > > > separate patch series. And I suppose it would need to be done carefully,
> > > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > > to cover multiple formats in a single type, rather than having this integer
> > > > breakdown.
> > > > 
> > > > With all the above, that might be too much for now.
> > >
> > > You can ignore my overthinking.
> > 
> > Which led to my own overthinking in the previous reply :). long info is
> > not really an issue
>
> That’s true; I led you into an error, just as I myself was led into error
> by the parameter name.

Yeah, I know :)

>
> > 
> > >
> > > I could not help but give it a thought. I suppose that the following scales
> > > better:
> > >
> > > /*
> > >  * struct that covers both standard and extended attrs
> > >  * (we dont need read/write func pointers for each attr)
> > >  */
> > > struct iio_chan_attr_info {
> > > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
> > 
> > If I'm not missing nothing the above could be a bit tricky. We would
> > need to make sure ext_info private value to not clash with typical INFO
> > stuff. Or do you mean having combined_attr_info making the distinction?
> > If so, not sure it's much better than the dedicated callbacks for
> > ext_info attrs.
>
> In fact, 'name' would indicate if it is an extend attr or not.
> That might not look nice indeed.
>
> > > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > > 	enum iio_shared_by shared;
> > > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > > };
> > >
> > > struct iio_chan_spec {
> > > 	/* ... */
> > > 	union {
> > > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > > 	        const struct iio_chan_spec_ext_info *ext_info;
> > > 	}
> > > 	/* ... */
> > > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > > };
> > >
> > > union iio_val {
> > > 	s64 integer64;
> > > 	s64 decimal64;
> > > 	struct {
> > > 		s32 integer;
> > > 		s32 fract;
> > > 	};
> > > 	struct {
> > > 		s32 numerator;
> > > 		s32 denominator;
> > > 	} fractional;
> > > 	struct {
> > > 		s32 numerator;
> > > 		s32 exponent;
> > > 	} fractional_log2;
> > > 	char character;
> > > };
> > 
> > I do like the above union. But this is kind of a big refactor that is
> > not strictly needed for having >= 32 masks so not sure if it should
> > depend on it.
>
> You're right, I only went into it because I told myself new read/write
> callbacks were needed. =(

FWIW I'm not that convinced on the struct iio_chan_attr_info stuff but the
above representation of an iio val seems interesting to me. Naturally
that sill means a conversion of the existing callbacks which can
definitely be done progressively. But it does require someone with the
will (and time) to do it :)

- Nuno Sá

>
> That makes Jonathan's proposal the easiest option forward to support
> >= 32 masks.
>
> > - Nuno Sá
> > 
> > >
> > > struct iio_info {
> > > 	/* ... */
> > > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > > 			      struct iio_chan_spec const *chan,
> > > 			      struct iio_chan_attr_info const *info,
> > > 			      union iio_val *val);
> > >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > > 				    struct iio_chan_spec const *chan,
> > > 				    struct iio_chan_attr_info const *info,
> > > 				    const union iio_val **vals,
> > > 				    size_t *length);
> > > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > > 			       struct iio_chan_spec const *chan,
> > > 			       struct iio_chan_attr_info const *info,
> > > 			       union iio_val const *val);
> > > 	/* ... */
> > > };
> > >
> > > There are trade-offs involved, but all of that should cover every attribute
> > > we may have at the moment, plus, it works as an extension without driver
> > > refactoring.
>
> -- 
> Kind regards,
>
> Rodrigo Alencar

