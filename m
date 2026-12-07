Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653317;
	b=WBhM8Q811UZlFJUbfIdwneUmMAUs138hK0JL4+yl2oPkVlctAqOSmDnS/2MxhzUIqYaV
	 D5HHvbPO9y72MjjyXplFke2m01t8/2b4wXjIeRKymLQpGpkCC6Pn2dEB/p34YjXHwWErp
	 OEwYRALYdqjVf7ud0J7wNJfkcunTJA3hTKs6twLSmw4fH8l58yXIwh+4K7cVX42nPj6ok
	 vb3iIQ7DhJtjy0thv8rFCbUexsmkrSK/OailQJa59ekoFXnH8XlvY8HRYihSGxNSN1PYR
	 alFiuRmqtzFqqkSGUajXp5UgoG7Nd4DIHWkBxpfCtOd671lWmV14NtLRzh5smNjoufQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653317;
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
	bh=Af6WhkewiIl5N8Lmnna9s/G/mq3LBdT13Xy6CeczJv0=;
	b=Mdhc9KqQutHBV7NWAnvV1c1TcDAp/k/x8H8xAISWDqnxcT2qPoVeh9R+6uxa5C/+Io7g
	 w9Cv6unVPBVnyZo/fKLgHgDKaifjGBO8Rry5AUExQ1G2yqr8hr48rw9N9pzW6cmR1kZnt
	 w759KJmmBoXKJQxvSlXurqqVWpQ7OJvCPBaQ/sBWIxLxHOO4aLYKzOAZfdc7lnEvv6FVU
	 pumG7fAriTc2b4BWM4VbxfGaagU0XlXST7RcCX1Dn2g1mL72FgdJ2Zfs/eTbxuO5CFxvd
	 0tDp0fBvnkB/R2vzdtr5Da7AqCHKlvzsR5oo8SYE1VSD129qWjRkNKMRFnPYf8292Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oBHBeXuF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sNCACZSe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E01606A31D;
	Mon,  7 Dec 2026 14:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oBHBeXuF;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sNCACZSe
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APLVK908376;
	Mon, 7 Dec 2026 09:21:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Af6WhkewiIl5N8Lmnna9s/G/mq3LBdT13Xy6CeczJv0=; b=oBHBeXu
	FO4XYOrZ2BQs5XqLwOKilTDroKqAoNxNrf2/XXN0qYz55KoZHKGNw0CsDXEZUEVV
	yqL3D1n+6HveRGD4rUi1qtIhIaEbDvPgSK8EgQGXf0zAyYwliugPq8kWTlrkBhVg
	VQm1zAMbJb17PxXsroFCK6pQFGhJ5C81KQKnNq+ZYHA2c48jrN7QGZCHWIgksWWi
	2ahXASZOIHynfqQTEmUF5lWT9cczX8eP4f8RJ2wurj0ftU6nWFt32Jtj3jqGj5d+
	0FAVPV8dKGFNpwh9IWd9mLvI16iG2bp+NimAFYso+Dj4QkaS2AUvFVzwk4FF03kC
	Kbx2CNJ8+96W0sw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Af6Wh
	kewiIl5N8Lmnna9s/G/mq3LBdT13Xy6CeczJv0=; b=sNCACZSe9BhTTKRzd3+AE
	RHLCFJYZma2XhNvggI98kVN63UaoEUpVnDunIss/SUpnX4tgWWcDgGhxNtAMh2UE
	Ds82TiX3d3sGPKXAWrkXLZb5QmBx3MHz6bdt+rSQRlOeB8w2RO4wyHjufPQ2+VTs
	c+0CooVcRjh+V+94Xzoj/PizPPfDV8TzrDp4+m/0UC2+3SpdhxaOE3F1tONZoL/s
	BzjVGBgxA0PSJbQoIIhi+c7HN6sD1ccHJrBMbKqjFnw5iXxMft3ACDrXz5SGrxJY
	+6JeYESiG+XCa+n5ev0xQSMkhn/jbZMxybFnHTdMbypSMD4+1qFeorZzZ5WllBSe
	Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012034.outbound.protection.outlook.com [52.101.53.34])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jd5hkn29a-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:21:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xrDpkVH8fgtY78ap/dNEylsdiCssAkn20KY0xveYkU547Vnv2IkUJNEeTSGTgjGsvlUxJTf/4yA3pWLUE7n1zGCigAUAP587C9XF/4Lhxfyqe4SThhFuICE6LBWxiEd79HeqpJCiIGpfou2nljlJQZNiGMr+qvrCEggARZnGclhUc9rFch8nvM2j8ZlGQf1gEjzpMLFnhmnNlVBJwchJlabCdibUsXJ9AIyr2SMalw9ooUziSFYZDavycqABTi7rg8docBn9auBnsGmU308xK0nnTOxYig3DvC9qpJo/JGQeu5u5uanth+z57fTxooPKZkgqmwCkG8uQVPIMyx4fHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Af6WhkewiIl5N8Lmnna9s/G/mq3LBdT13Xy6CeczJv0=;
 b=X6JwXSRNiArumghKDpc9f0Fyxa5XVDj/Fw9/OXEprRoDedzXxxiTvq3TK/d+9ZM+r91V3gXtGKOu51CZEKuAjNbLJkpFo1nUB1FGQfPwllHsWyMnqXN3SgDBFx7q+G2PdGGfy6IWxDxV/tKAYG15qjHvZA/oG4bG3X/Cahu3LYd15lxjf6YLlzijAdREuUAGJf1eLavtorkZzoXOiWF9HLjWTpZ+4zQlLZZOd1gMKffXfev+L0QCyDRJSgEy6aZ+D2GIums3+SsNAw6jpdA8hsc2cHMcUXrjx5CN+FLBhLWMfTAsIwST9cogjj5VQMG4EZNLv7Rc+wpPi6oyrqujXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DM6PR03MB5100.namprd03.prod.outlook.com (2603:10b6:5:1e1::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:21:34 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:21:34 +0000
Date: Mon, 7 Dec 2026 14:21:29 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux@analog.com,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 11/11] iio: adc: ad7793: add firmware support
Message-ID: <20261207142129.4a743524a987353c@analog.com>
In-Reply-To: <axKuGWDVqze8JLqq@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-11-0fd64abe73f4@analog.com>
 <axKuGWDVqze8JLqq@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0013.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2e::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DM6PR03MB5100:EE_
X-MS-Office365-Filtering-Correlation-Id: 957711e3-8107-4abd-de7a-08df546d6569
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|261021135927099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 OWSnk8vVX+fa9+AfjG7tvVqOAr/uRpzUrItcPgNmAdD3WtVAflAsLXKDJ+8wB8d5ordjCycrRADSkjugcXUSt3QZ6/WspJasImAZiCiO5m+EScqpDXwf3ZyBhTyjCX+4/D+qLKC+/WZ6MgWVeHSdr5KBijVMhDY2fcyYDLW9frvYSt0F/+iug3omkKh/ifnVd1/+CWVSSCeV920whEc77fXmkj9Q42CpxeRivKsfSpyxbrp93mi3KN9rGoK5PG1VNVAkuyCFrEFCRHy4SMp3vODMGa7T47erszusr2U0Thp17ExvXrqsG6wdoCj0BqGkYAteFYEUw/LtFMbAKmn4OQiq4IlzLeCBOOoqQVD+NLF34P73BrTed/FzkHBK7caDKLeCyXMoo+hYDe/l+2aEA8LpJgDAEOE5/oNP3Y5LfrqEaYy7AF9KMNWPFcXURHgwB1FIdj4x5guAWAz/02JhAYKTQXBDMj2dvVyBvMQf6VLjt5bk5jiXl9J+dAT7OUWZnXqE2ryw2X6DQLvs8/efcAIRFEW65Nz43aEZz8IiG7M56Zt9b78o9ug/pf7OkFqlILM1rUu0bt1k5cL83CBGOfIwnX5n+4tqDglqn4tTDY6YjVx1qvYp7FZnuv/Jy1zxAsR3uoHqCuODbN7TRZZiSdmnRYOXvdMjxBVBBFIq7cM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(261021135927099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?a1ExbUVlUEtxb0NYaW1Ja1J4UmpvbkdzSzF6Ri9LR1ZBTThvdExLU2Mza210?=
 =?utf-8?B?S3M5LzRXelFBK1laTTVYeXV2NGdHSHNoODM2WEU3WHBJUGdhTDB1YUlFSDhi?=
 =?utf-8?B?d296K2xHUUVpbm9JSVBxNzltWk9JZTR5TFFTK1BycEROcVc1bmhneWE0VTFX?=
 =?utf-8?B?VWl1MExXNng1S0tJK0JmejdPeGNQK25PSlExcHg2MG1iYnFmcEJSTmdjRmda?=
 =?utf-8?B?Ym5VWUllL0V0RjBqbGpTTlAxbjQ0ekZaMkJlbzJERlpWZ1lSUUxoVUdsS0tV?=
 =?utf-8?B?WG5Ib0NYSzVKc0NpSG1wdy9Xbmc5WE5FcE1xL09qQ0w1clRMVlZxekN2c0RZ?=
 =?utf-8?B?RnBWSk1wSVYvdmh0RFBMQ001WFVETFdmMWJDYjEyNWhjMk5oNVZSS2ZRSTRN?=
 =?utf-8?B?aWl5UGVRSHIrYWxXOStsWk84VGcxZEZzU3VzZmRIbU9Gd2x2aUpxbVMwUVdK?=
 =?utf-8?B?aG1YTkMycnpnUGNZTnN1NGVpaS9OeTZ3MXI2SG8zakh0d0UzcHZIelFhZklS?=
 =?utf-8?B?ak1OUXpzM1hzNTJYb3U1emV2eXA5TjdQOC9abmhmK3ZYYTZEUDA1eCsxczFD?=
 =?utf-8?B?UU1RRExjMTNmNDY5ZGdNamxTQmcyWVdFQmx2VTllOUI4Q2RmZVpmQVNpRnJ6?=
 =?utf-8?B?Zzc5Q0Q1bTRhck1uOUZ5MEtBcXFHL3lVQ0RhTHpYRndyWkZLN0R4endrV1Ar?=
 =?utf-8?B?Z3ZmUGJ0dVZWd3dsVVdFc3NOTTlsdzFZbHBKc2JEYUpqQUtEcDNVa0hEb1hL?=
 =?utf-8?B?V0V2NkNGejAvVnJOS1ZObTBZcmRqVzFSbVFsZnJYdWk5NlB0dXUvUGhXTlpB?=
 =?utf-8?B?TFovbnIzMVFSTGNYR3paa3JwMkZia1VDTWxpbnl6R3grUVI1eld3T3grUnRI?=
 =?utf-8?B?VVdlRDBLc3JkMStZUXFpOFBKNnBPbjRXS1lnQzVzQ3g3Z1IzNVAyNUNRTCtW?=
 =?utf-8?B?WFJlYWlSRVBFaVExbGJJMkpiWXR5NldIT1Vqb2tBZldGS1ZZZ05DV0Rlelky?=
 =?utf-8?B?QzVyVitKT2NSeHlZU2RsbCtRR2V0eWxhMHdiUERxd1lCRDdsRm9abzA3OTJV?=
 =?utf-8?B?MS9DNDl0RHBJKzl2RDVzdFNGL2twR3BQWkRHNWlwY2lQc28zSHZBZkUzcEhS?=
 =?utf-8?B?SEdKd01Nc0hPUVFRNjZWMnpCN3YxK3JVY2hYUlRwQWttZzRiT2JFZVA1Vnhv?=
 =?utf-8?B?My92Yi9ycDFkT2NtN3ppZ3BqTExxWHlwSVBPQ2tjT0tjb0xOV1hmcURONUEy?=
 =?utf-8?B?dnh4L1ZjNGJ6RndGT213UXA4MlJjOWRvR2kvOWUxUEs2eXFraHJoeTRoY09u?=
 =?utf-8?B?QkQ4amFQTm5TcTVBTFZKUGVTMzQ3Z1M3Mm9WblJlbHVOQWUydTk2eExvd1JT?=
 =?utf-8?B?dTVld2hacEJKWU1OZDlLSUxySGpmaDdPWVZ1dHNZczI2NVVLTzl0RE5OR0FQ?=
 =?utf-8?B?SnlkbzNQb1pxUFNPWExtOUlGNFMwM0pURW5KN1k1WVpTMWkxS0htK2tuOCtS?=
 =?utf-8?B?ZGtBSFpLMXNOREFOVThSY0hhM0hzRXl2eUhwUElPZVFMMXVaM1hqOG13dEpY?=
 =?utf-8?B?NFRyUXh2NTRlRmRHWTQ4L2UzUTVVRy92MzZJNTZOYlRKbWpka3hpczRoUTJX?=
 =?utf-8?B?TldvN2xrL040WjI3ZFM5d0VQM1RJQnBEa0VWeXZaSDBEajc4WkpJbnZBNmps?=
 =?utf-8?B?eFNEY0tnU2lPZmVYbWNuUFdQZStSam1kKzRUSndQdm1mMHlzd216T2tKYjAw?=
 =?utf-8?B?YWtacWpuaHEvb1NHMWNHM3MxWkFLNVl0djB0dGVuOHlGQ2kycWpqTW5lazJL?=
 =?utf-8?B?cFBtU0ZkQ0lUb3hjMTZyTzFBdzRIN2NCcUREaElmdWp4c1BHcWtxQlhWM1VC?=
 =?utf-8?B?d2FVMG53SFF6YzNLM1FEMVdTaXJUdkw2cU9lYzNHQmdJTkp4UGFFWEtudFRO?=
 =?utf-8?B?Y3I4RS85Z0lKSGlJQVg4eEtBaFZEdzFPLzdHS2Z0MlBiOURJMFVUTnRucng0?=
 =?utf-8?B?ZWg0QkhVdUh3NENVejQzS1Q5Z1VWSFh6R0NaUmdHM216L3ltdFZROFZsUjdL?=
 =?utf-8?B?UkRDbFd0eklZWFZGby9qSEJMTmNuVnpzMmNZS1lvYzUwT3pmZjlpVHZDYmxS?=
 =?utf-8?B?NE5RUXhpaUV4eFUvbzlSR20xN0txSEJMaWVPdXdlTDZRTE55TFc4UDl6OHRw?=
 =?utf-8?B?cFU3OS9MOEcxajRVQ2w0MEZqbE13WW9hL3krWmk5VFFPK1lyRW9YSU1GZ0dU?=
 =?utf-8?B?TnNxbC9FREl3UDRnK05JYzI5WXNjM1ludEJpZXZONk96bFNaZ1ZNWm5tOFZI?=
 =?utf-8?B?eXpTWFArZC9VTUp1VkZmREFJSSttZmNvUDdsbGFZN0JCMkZaU3ZxZz09?=
X-Exchange-RoutingPolicyChecked:
	Qlj1U8m0RcbSxnUFMbNgaj8xQMVId4xafpGMxevl2l2+gIkQWwGsa6o/pgmVqbp8x6MUEgHcglDx8QkJusWwOIqLo/cyYSBAkTGRnTbwXpCi63dhjgnIJ61RDRA+MYqcEWgZk/hfmIk0TFEq2lsw/4pqrOOqjJqdIyOEwEgiwvy9KoQ6kP/QGtmQoRK3VmHX8ILTsdrZV47fRDV3Fybl4oU5FeIvquF4jMGxA67BBonxVjxCy8gGV4Jnr5+Jm3LgL0pYm+M2YBrFpxl6a3rZ3ueLZWQ/7mnzok/3U+LCNTtM6AsTqyHSTBn6649oMdT13ET0WRQfAEERaxnm7LJpcQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 957711e3-8107-4abd-de7a-08df546d6569
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:21:34.1984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LcZ/tXp+OgfUNTtfAeEXIaTaUjIsVq4+gauLn/PPtLf8MpQONAHg+fvSDSZu5DA+YkSw9sLNwNWR9IvbJKuAGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5100
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfX0nYkxpLi0FG+
 AOfypeTbXSzCv4AG/IRRpSXNSSJ8SQJ3OoRkqQ+Bv+x4iYvJx5vCy3WykVxSeWj/3k2b7GPp4+b
 189X34GE0fXXYk6b4JivS1PEbnYF4xZEKSAKbKN8sU6dagQmuM5z
X-Proofpoint-ORIG-GUID: -SA1DGBQZhSEwIce7ydD_R1oKFOzNZLP
X-Proofpoint-GUID: -SA1DGBQZhSEwIce7ydD_R1oKFOzNZLP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfX7bwVSsUpbvFd
 yKdV5XYRypAchn5gDYCo3pVEGCX6lBxc4hXmREEFQaUC8OJaLylcr+BgfHLlcm+uv4hNU9UlcEM
 Nbiglu0w9VQ4CrE2xqvo0x/ZLYgVH84rIF8NIHqwwr8zDfsNVv27kcckkq6le4Dx9q4aHFbDkOK
 MkMPpQU3Usl0MjmXm7uvGSYQwPo7lfcfq9krvtk5lthbhmwypAt+IkJP0ZDWPuz+R/EJXa727GJ
 Z8WOYmUQUOsHb7JJA0I/hA+6AR4XT/DVxb6jAV2eh0CBSSn8KolkldJGIfwG5ygku2AWjTArtnF
 b4KIhd8Be9LSt7PyBmPZ8w0rtexVEZG27GCO0daA0LoINkCGG6v7KFLnOu3JB6nRNW3/uu151Mb
 jSEGZqjidLANr7GxWgwYk0jyrz4IypeQMn7J5gUIvI/rsg8n53/8Qi6cQo2glsgnSPGJ0Wf6iLS
 Jg/P9VkoR1bjySlv9Vg==
X-Authority-Analysis: v=2.4 cv=T6cZ3PKQ c=1 sm=1 tr=0 ts=6b16c0f1 cx=c_pps
 a=bMPlUhRHxnpMMWJsejB1Eg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=_XDbGgAHvGMl4dcDf2YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070047

On Fri, 4 Dec 2026 14:12:09 +0200, Andy Shevchenko wrote:
> On Wed, Dec 02, 2026 at 05:05:43PM +0000, Nuno Sá wrote:
> > The driver refuses to probe without platform data, which no one can
> > provide anymore. That means the driver can not be used at all on a
> > modern system.
> > 
> > Get the configuration from firmware properties instead, following the
> > binding:
> > 
> > - The reference is REFIN (REFIN1) if refin-supply is present, REFIN2 if
> >   refin2-supply is present, and the internal 1.17 V reference otherwise.
> >   Parts without an internal reference need refin-supply.
> > - An external clock on the CLK pin is used if given. A 128 kHz clock
> >   is divided by 2 internally.
> > - The input buffer stays enabled (as it is at power-up) unless
> >   adi,low-source-impedance is set, and unipolar coding is used unless
> >   bipolar is set.
> > - The bias voltage generator and the excitation current sources get
> >   their own properties.
> > 
> > Also add an OF match table.
>
> ...
>
> > +#include <linux/clk.h>
> >  #include <linux/interrupt.h>
> >  #include <linux/device.h>
> >  #include <linux/kernel.h>
> > +#include <linux/property.h>
> >  #include <linux/slab.h>
> > +#include <linux/string.h>
> >  #include <linux/sysfs.h>
> >  #include <linux/spi/spi.h>
> >  #include <linux/regulator/consumer.h>
>
> >  #include <linux/sched.h>
> >  #include <linux/delay.h>
> >  #include <linux/module.h>
> > +#include <linux/units.h>
>
> No. With so many additions, please cleanup the mess first with two additional
> patches:
> - sort each group alphabetically
> - rework in accordance with IWYU

Well, I explicitly mentioned in the cover that I do not want for this to
become a complete refactor and keep adding patches to the series. I'll
do the above but I really don't intend to do more unrelated work on this
one.

>
> >  #include <linux/iio/iio.h>
> >  #include <linux/iio/sysfs.h>
>
> ...
>
> > +static int ad7793_parse_excitation(struct device *dev,
> > +				   struct ad7793_config *cfg)
>
> I would use a single line.
>
> > +{
> > +	static const char * const iout_pins[] = { "iout1", "iout2" };
> > +	u32 pins[] = { 1, 2 };
> > +	const char *names[2];
> > +	u32 val;
> > +	int ret;
>
> > +	ret = device_property_read_u32(dev, "adi,excitation-current-microamp", &val);
> > +	/* Excitation pins only matter if the excitation current is enabled */
> > +	if (ret)
> > +		return 0;
>
> All corner case errors (when property *is* there) are ignored. Instead, check for
> property presence.

I know.

>
> 	/* Excitation pins only matter if the excitation current is enabled */
> 	if (!device_property_present(dev, propname))
> 		return 0;
>
> 	ret = device_property_read_u32(dev, "adi,excitation-current-microamp", &val);
> 	if (ret)
> 		return ret;

But alright, in this case it's self contained in the function and just
one extra check so I'll do like you suggest. At some point would be nice
to have some kind of *_optional device property API readers (I don't
like much of always have to explicitly look for presence - surely
annoying when there are tons of optional properties).

>
>
> > +	switch (val) {
> > +	case 10:
> > +		cfg->exitation_current = AD7793_IX_10uA;
> > +		break;
> > +	case 210:
> > +		cfg->exitation_current = AD7793_IX_210uA;
> > +		break;
> > +	case 1000:
> > +		cfg->exitation_current = AD7793_IX_1mA;
> > +		break;
> > +	default:
> > +		return dev_err_probe(dev, -EINVAL,
> > +				     "Invalid excitation current: %u\n", val);
> > +	}
> > +
> > +	if (device_property_present(dev, "adi,excitation-pins")) {
> > +		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> > +							names, ARRAY_SIZE(names));
> > +		if (ret != ARRAY_SIZE(names))
>
> > +			return dev_err_probe(dev, ret < 0 ? ret : -EINVAL,
> > +					     "Invalid adi,excitation-pins\n");
>
> Unroll this mess.
>
> 		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> 							names, ARRAY_SIZE(names));
> 		if (ret < 0)
> 			return ret;

So I assume you mean:

ret = device_property_read_string_array(...);
if (ret < 0)
	return ret;
if (ret != ARRAY_SIZE(names))
	return dev_err_probe(...)

FWIW, I do find the above fairly readable (yes, I also don't love
ternary that much) that I went for the less LOC. I can agree with the not
so nice "catch all" error condition though.

>
> > +		/* IOUT pin number for IEXC1 and IEXC2 */
> > +		for (unsigned int i = 0; i < ARRAY_SIZE(names); i++) {
> > +			ret = match_string(iout_pins, ARRAY_SIZE(iout_pins),
> > +					   names[i]);
> > +			if (ret < 0)
> > +				return dev_err_probe(dev, ret,
> > +						     "Invalid adi,excitation-pins\n");
> > +
> > +			pins[i] = ret + 1;
> > +		}
>
> Hmm... Can device_property_match_property_string() be helpful here?
> Or maybe device_property_match_string() in a loop?

Not really. We can have the same string in the both entries of the
property.

>
> > +	}
> > +
> > +	if (pins[0] == 1 && pins[1] == 2)
> > +		cfg->current_source_direction = AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2;
> > +	else if (pins[0] == 2 && pins[1] == 1)
> > +		cfg->current_source_direction = AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1;
> > +	else if (pins[0] == 1)
> > +		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT1;
> > +	else
> > +		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT2;
> > +
> > +	return 0;
> > +}
>
> ...
>
> > +static int ad7793_parse_fw(struct device *dev, struct ad7793_config *cfg,
> > +			   unsigned int *vref_mv)
>
> _mV
>
> > +{
> > +	static const char * const vbias_pins[] = { "ain1", "ain2", "ain3" };
> > +	static const char * const refin_names[] = { "refin", "refin2" };
> > +	unsigned long rate;
> > +	struct clk *clk;
> > +	int ret;
> > +
> > +	cfg->refsel = AD7793_REFSEL_INTERNAL;
> > +	for (unsigned int i = 0; i < ARRAY_SIZE(refin_names); i++) {
> > +		ret = devm_regulator_get_enable_read_voltage(dev, refin_names[i]);
> > +		if (ret < 0 && ret != -ENODEV)
> > +			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
> > +					     refin_names[i]);
> > +		if (ret == -ENODEV)
> > +			continue;
>
> Deduplicate ENODEV check, we do this with if-else-if chain.

If you mean:

if (ret == -ENODEV)
	continue;
else if (ret < 0)
	return dev_err_probe();

I really feel it's just style preference. You don't want the duplicated
ENODEV while I prefer to check for errors first. So I'll prefer not to
change the above unless Jonathan steps in and asks for it :)

>
> > +		cfg->refsel = i;
> > +		*vref_mv = ret / 1000;
>
> Introduce MICROVOLT_PER_MILLIVOLT in units.h eventually and use it here.

Not in this series ;)

> > +		break;
> > +	}
> > +
> > +	if (cfg->refsel == AD7793_REFSEL_INTERNAL)
> > +		*vref_mv = 1170;
> > +
> > +	clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(clk))
> > +		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get clock\n");
> > +
> > +	if (clk) {
> > +		rate = clk_get_rate(clk);
> > +		if (rate == 64 * HZ_PER_KHZ)
> > +			cfg->clock_src = AD7793_CLK_SRC_EXT;
> > +		else if (rate == 128 * HZ_PER_KHZ)
> > +			cfg->clock_src = AD7793_CLK_SRC_EXT_DIV2;
> > +		else
> > +			return dev_err_probe(dev, -EINVAL,
> > +					     "Invalid clock rate: %lu Hz\n", rate);
> > +	}
> > +
> > +	if (device_property_present(dev, "adi,vbias-pin")) {
> > +		ret = device_property_match_property_string(dev, "adi,vbias-pin",
> > +							    vbias_pins,
> > +							    ARRAY_SIZE(vbias_pins));
> > +		if (ret < 0)
> > +			return dev_err_probe(dev, ret, "Invalid adi,vbias-pin\n");
> > +
> > +		cfg->bias_voltage = AD7793_BIAS_VOLTAGE_AIN1 + ret;
> > +		cfg->boost_enable = device_property_read_bool(dev, "adi,vbias-boost-enable");
> > +	}
> > +
> > +	cfg->buffered = !device_property_read_bool(dev, "adi,low-source-impedance");
> > +	cfg->unipolar = !device_property_read_bool(dev, "bipolar");
> > +
> > +	return ad7793_parse_excitation(dev, cfg);
> > +}
>
> ...
>
> >  static int ad7793_probe(struct spi_device *spi)
> >  {
> >  	static const char * const supplies[] = { "avdd", "dvdd" };
> >  	struct device *dev = &spi->dev;
> > -	const struct ad7793_config *cfg = dev_get_platdata(dev);
> > +	struct ad7793_config cfg = { };
> >  	struct ad7793_state *st;
> >  	struct iio_dev *indio_dev;
> > -	int ret, vref_mv = 0;
> > -
> > -	if (!cfg)
> > -		return dev_err_probe(dev, -ENODEV, "no platform data?\n");
> > +	unsigned int vref_mv;
>
> _mV
>
> > +	int ret;
>
> ...
>
> > +static const struct of_device_id ad7793_of_match[] = {
> > +	{ .compatible = "adi,ad7785", .data = &ad7793_chip_info_tbl[ID_AD7785] },
> > +	{ .compatible = "adi,ad7792", .data = &ad7793_chip_info_tbl[ID_AD7792] },
> > +	{ .compatible = "adi,ad7793", .data = &ad7793_chip_info_tbl[ID_AD7793] },
> > +	{ .compatible = "adi,ad7794", .data = &ad7793_chip_info_tbl[ID_AD7794] },
> > +	{ .compatible = "adi,ad7795", .data = &ad7793_chip_info_tbl[ID_AD7795] },
> > +	{ .compatible = "adi,ad7796", .data = &ad7793_chip_info_tbl[ID_AD7796] },
> > +	{ .compatible = "adi,ad7797", .data = &ad7793_chip_info_tbl[ID_AD7797] },
> > +	{ .compatible = "adi,ad7798", .data = &ad7793_chip_info_tbl[ID_AD7798] },
> > +	{ .compatible = "adi,ad7799", .data = &ad7793_chip_info_tbl[ID_AD7799] },
> > +	{ }
> > +};
>
> I have a feeling that this patch may be split to more.

Apart from the new patches you asked for not really sure how. This is
now mostly about parsing FW properties.

- Nuno Sá
>
> -- 
> With Best Regards,
> Andy Shevchenko

