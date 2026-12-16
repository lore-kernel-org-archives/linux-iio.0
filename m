Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426817;
	b=OA61hbFGejVpCTD0i43MTosOBHKQj0MPaGl5AzHXZvYogBqOP3LloXuyEhsW9aN1MO3C
	 W8AMBnI0AWbjFjw9nhVJ4qAHEKdxbgHQNjl02fxLG7gCrBESTL+GlKpkqS5lxi1EY2aRf
	 zXKLr74Y0HMqNpL/c+Z6JoKQA2EEoL/Zj60eqKmyarWi7UpUE9beMXCMgXYF6/lRmpxK5
	 iFYSk+WzoKgModQlIHNfy517xbu7Ees0/b5bnw1pqUOrWEA1wyfMEf61+O/f+a30uhP0x
	 sJQrtq8/zO/B2BEUUc2U0HGlLyHezNN5URObd/pm+uNSsqXkvhIAObep7I5YlgIzHnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426817;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ThSvf0Jgy0o4HygPOHtKRK1859Ak07yViGOz5uNy8s=;
	b=usv8vH3Bbc+Dj5nKwzWiCFUnw4e3s8fKw8GkmMABYaWOgzLjeuIuwdtbA5tMd5C1f8GO
	 OuyGYdtnJS7Oi/S3zdfwqvm7wgY8ZDOzJtue5wO6Hy1TKOvvwPLysAV8RcKEUT6zycNmP
	 5nB+9/wAymEn20ibz8EJU0JCVlgS/fJ4siWhXCcUgUYnJJr2sRd9OC4foX3w/pp+Ytfth
	 0Ze4wa8ScW+H/cbuZ3Ncm6U7UI+pcE7pUrz8R0MiZaleLUGgTVRxR0pe4lc6/QPzSEmyq
	 62iqnRIA1np3tqgil7rhOrdQiOUfvFpEd/Ea+FodUfsHq5yNnWl5qBcNWKaVwhrvMbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ROY8A9op;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lzcfe41d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17271606A31D;
	Wed, 16 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17271606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ROY8A9op;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lzcfe41d
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd7p52415063;
	Wed, 16 Dec 2026 08:13:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=9ThSvf0Jgy0o4HygPOHtKRK1859Ak07yViGOz5uNy8s=; b=ROY8A9o
	pMxbYFnaIufNMt4/YPFDToIB9YwK47q3Dt0PLUVWPdUBhP5mUjPA6cjnZ2rEg5NY
	zzRxew8RuMkt4xtRsijrHdsxQnew5M9HbsmOk7hMYu/kGUYTB84ZHfK6PBClLkur
	toY6Ig96z7mQH3F5eycG2i08jAAvAbhgZ+IckoOTmBCRXi1T1qsJ9+TKSNYguOHb
	joGbK8RGdIRx7vewMvm/yLLRk6WtA6pXpfgNzW/47FJBGYecMBlu10nxKmzN14kz
	vRMM0VfHuumxwSkI4+xguaZlh2XSFhlK1IJ265qfWPCdUyeq/iCfkHwFTt0ETw4K
	15OtwrqydGNFdMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=9ThSv
	f0Jgy0o4HygPOHtKRK1859Ak07yViGOz5uNy8s=; b=lzcfe41dGrQkCr6/RAdFH
	rTwf+txv0oWVDhx50+IhL0jbW8QpmR9p7MNDp+Kf+0dCn7EGpU4XwIV/9PKdr083
	t7YV3XKLNVLwJIyR1qdcjJ4kAjqJshMvobWcrZRFvl6QR+NKqPu5+JjBKLeK5H4u
	gqFz91q0PAWHzfaveADjzBLRhFmKiHsU1bRMIu+9Oi91D4nOeWoKoUAf1TeYxOdQ
	ipHSvXuC682vUEOzcNSyICPfkGD8gYG5W7tRpeHQWRZw16hd4OxgaEw6dCckDxgL
	4usVPmPJ+T05J2YvIZXRj7x0ZnU27cvwobxqFY82adq6jtv1Ne6k5f15vAEy1KAK
	w==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011041.outbound.protection.outlook.com [40.107.208.41])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaktm6rf-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:13:28 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SyQMV/kklqm9+nHh91P0H9InP5ZNR2QJ09Rb8HhR8MJMuHNPx7+0a2aZ618JSye+ETJsc2iXuJfFIDyzZSed1pBnwmiMGPyOt5wiyOZoNpM8YBrAlDRPH5FJUmWgW5nDZ0BAlHC3PN72ip6YMU8PFwq9fnYaHBHEmwAceKYREhQMlK2s7kiD/hMKpzXDsPw1QGcnYsT0cpFHPOOdZyy8x1hm5QpsccoHKGXswHA17XXS2idtfDyJG3JyxwYY9t/ey/YVcU255aZXB82ekMBa2z/VSX+fzm+cDGKZRQwr50DIp7r/F3jQQWhYHmMY6FlcvyuZV1tp9Z1K63LWExZtqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ThSvf0Jgy0o4HygPOHtKRK1859Ak07yViGOz5uNy8s=;
 b=YzP84vWwHhjuf7e+GBIcJPWbtIZlRMfXo1+bEP6Jkd7DdIxEtP0mh4aKd5N5OgmbGH+fpoCKq5ld6StdO37Ehr28hwJunb8M4d2B099LnKbWxiNqV26oIWmV0a4PhK8ZuRRtxn/Ssd1wU/Cn2nzFKVm7dgiM2RZqDosNWo5+EEaqlp5aJIbDTXGNmvb7oajHMHFs4rycGJrYWDgmrhr2GsM5mYLf4cX20MRdhfVoeMREGSRUn0VBzwaB0ItnnS07rw7CoSeQrvlRbE8xcYb5RCaXifWIHh7rwX4lIDwE1SR/C38TfahacvCKtG5+8Gy0o0jFgI6IpRnFX4VJO0oCKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ0PR03MB998628.namprd03.prod.outlook.com (2603:10b6:a03:40f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:13:25 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:13:25 +0000
Date: Wed, 16 Dec 2026 13:13:21 +0000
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
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add firmware support
Message-ID: <20261216131321.131d79df4b82c9b4@analog.com>
In-Reply-To: <ayKDEUYenMyJFyMD@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <ayKCc4tuDE_2JWjg@ashevche-desk.local>
 <ayKDEUYenMyJFyMD@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA2P292CA0010.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:1::9)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ0PR03MB998628:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bc82d5a-cbac-4803-2400-08df5b765e0c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|376014|56012099006|5023799004|4143699003|11063799006|6133799003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 rIWZT5TDyWUJdIm753brAQhTalLQdXHYzz6oM7q5ghaafqM8CYybHzKmKoEkMApBx1h/OCS0q8iJ8jrdcqOBA8yy9SXqwH4ouWQCZdoJ5fQZ4ieuUeLgUeMEFcyZM+ERBszONTUF+3eqvM2Z3MKo95HXEznpFrLjNnzanjAPzeZSxa+plHLj18u+Ax/1TCvz4J6giTsxJklrlQUws+fooGFI1nR/c/iRGQ9yuWRigiKczxvJ+CFJhbjnVavns6asmcPtd7qbB9lcmnl/ZRO5E6MUKXP9SocEt3g2V0mscV41CeUPsAeakvZB7q1692Cke+5FcjTqPRiBypaQojsXQifU247p/DuM7tRgYgAsq3IWm2ysNWDc9sQbIIjtn9utFaUiFTpnkcu19/FD9V0ge6mJ2Q+YTWxvNIWUD/g8B1CghBp6/I5/VhXCgxfIjF0r7ADgwJqxDHHSh5HM3fLrz9ECEVdC362lRzW8BfQBz4pW9ke9Pe49cPyqXi1t2VIp+Oc914GqOdt2kOtospQKD1fC0C56MSl9HGQ/2HClNq84mW4/rr9UytAQAZYwAz6BAF46lJ5OBYIFkh0mOKfnmU0QciVgTqfX1C1Yp8ASn45Zdr/j8Y/GOvNUNd+aFZkW
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?enh6YUNGR0NGNUhORkw2TXJ2ODhaOHM0eGxTREJPemMxNnJib1FhRUl1QnZU?=
 =?utf-8?B?RUI1TWQxSG90MjBKRXZuWURPZFBuQm1WbzJ3NmlOQXBqY2dtaWJZN050ZFRs?=
 =?utf-8?B?aHdDQjBETkxuWXdNa1gyN0hsSlA3UTZjWW84WktHSFdHZTgveVRyVDVDcENO?=
 =?utf-8?B?YjBzdlRYNHVDcFdYUjhxWkpqMlZ0bkJ1NFdYMXRpNFNLaXBvdSs3b1BRdnBG?=
 =?utf-8?B?Nkpqc3BiT001QTBtYm4zL0hWdHk0ejh4aVRHRWpVU01rajNOMGIxY0pQdnA0?=
 =?utf-8?B?dmtZTDFxNEpYaG9nZ1NUUmxnV3NmYjRZR2NJMlBQT2N1NjFPWGdkYmplVS9I?=
 =?utf-8?B?QnV0NGJ1QnV6eXZ1dFJVNlhPWnV4S0lmTUZDQy9zcGtPVDFwUTNXN2VjYVdQ?=
 =?utf-8?B?THV4eUdwRzR2SUJJckRXS3RDeTZldmMvK3hTdTBSQ0hXRjdsM0REUkVRcmpM?=
 =?utf-8?B?czY1WWg4dzJyb3Q3WFhIZ0N5WGhHSlVUd1NoemNZcllBK1djNnc3UHV6eFFY?=
 =?utf-8?B?Z01GdFpJV2lEOWlWdU9NS2p3R3RiM1psTUh2cm5mVkoyc0hRM040cWduWmRq?=
 =?utf-8?B?ZmxQa1MxT3I5Rkx5eXMyUzZ0UGJhajlYbUxVTFJKK3JrM0hBWU5sWXppVWxa?=
 =?utf-8?B?ZWJxcU5HQ3FOWm5LSy9uMmZXL3o5Qm5mUk5HMTZXQ3dGV29qQklzNkdKT01D?=
 =?utf-8?B?ZElGSEVEQlgyLy9ERUwxV3puOTlXKzN4WDZqT09FUXM2TElVT1hpSjY4Z016?=
 =?utf-8?B?WjNHVE1tRXNtK3pSM055MzlmMVJVUGc4MmZSTG1LM2IzTDlGZlpHOVFCTHgv?=
 =?utf-8?B?Qno3SXFKNUp5WG9rT0puWjZ5SEMyK1J6SWhXc1RkWEt4dEtPbm1lQVQ0RU1w?=
 =?utf-8?B?ODhKUUwwYXc2UlM0YkZiZnI5OUUvVFJqMmZNRlcvV1RWRS84VjR5ZkYyQndy?=
 =?utf-8?B?TS9pNTlFRWdJZkNYclFoL1V5MzVheSthTElPNGpFQWV6bDJGc2drYjZEK0Jn?=
 =?utf-8?B?ZVhFRUJuWE10c1ZyWGtwTkt2THF2VEtqdDl4cjFGS2lmbnpBKzR1THZsbzJB?=
 =?utf-8?B?bkU2U1U1eW1SM2RxclhhMkttN0dXbVU0MEd3L3F4OWVaMFZMcDAyNkcvTFBF?=
 =?utf-8?B?WnM1WnNzOWR1WmE4VkcrWU1vRS9QT3VmRzQvOEUxOTBoeG1BaUdlRnJIZTdF?=
 =?utf-8?B?citWTzloalAwcGxST2I4alN4WlZtRlY2cUNkdCtDSml4UUZTVVFOejlTUG1T?=
 =?utf-8?B?VGZLYm1YM21HRmpLcEJvNEcrRlNHRHNscjFkYTg5OVc3RFdFV04zdHFuVTV2?=
 =?utf-8?B?eWNaWG1DVWN3c0hqZHZHdGlGVWw0MnlQV3NUY1FxNE5YRWY4bnFRMWhvbGRs?=
 =?utf-8?B?ZUhTWCttTXNGaG5zRkYyenovRkswbXdEY1dOWi9PYlRtQ3BURkt6SnhNajB0?=
 =?utf-8?B?ZnlTMUc4UmNCWEp6WVU4TUpIS094R1JyTXBpT2pLOXdOb3hDSGNESHN3eURt?=
 =?utf-8?B?ajMvYW1seGlhdytsbWh3MHBWUEd3cjltM2ZhMTZzMWlQYnZMNllOMy9TRmF3?=
 =?utf-8?B?aHRsNDhhRUF3anR0WlVZR1NUYyt2ZkZjOU8rWnRxRFlzcm0yMmJBZzdxb3VW?=
 =?utf-8?B?bS9aUjA0MjFFUDJmcDMwaVlGcDd2dHBHM2hxWDhqbkdkY0pFS212VU52TGI0?=
 =?utf-8?B?cnNuN1BzNzhVOXl5OVpDVjNHZk45NTVON2dzeXBpeVpyaXl6enRvQnc5amdY?=
 =?utf-8?B?QkY5TjJpQnB3SThRajZ1ampRSmlwYVlnYWNzcVdxRXlOdVdscFRPNHc0ZGE5?=
 =?utf-8?B?d2RMdjN3djFpb1k1d3lodWFTT01qa3lrT1hsdU15YzBwQk5tZlpyTDFmK2Ni?=
 =?utf-8?B?SW44bUxDZzd2VnhycU5yYWdMdHRaVzQ5Z1JWc2NDQXNrSFFJTjBGUm1uM1JF?=
 =?utf-8?B?SUR4bC9WcUowTzJZVERlZDR2NXlpbmNNL3FiUGNVMERoellqbjc4dTRRc1po?=
 =?utf-8?B?VTVFYVptNEpGTHBoaEpxYi9mQ0EvNmprenNLRVIyZlE2NStXZU93Y3dJTkpm?=
 =?utf-8?B?NUN4azlzc2RNN1A1Smc5K2JVQjNKQ0F5c0FoMEwvSXN0ekJkcTVrV0swdDdJ?=
 =?utf-8?B?YVA1Q3ROU29yTVNGOWdOZXgrYTBWV2xJR0dqZjE0MmtGMjlQdTc0RjNTK3I1?=
 =?utf-8?B?aEhUcm1FdzJ0eWtjQmJDRTkvNHVFaGtqc0NLNFl6b09Ea2JjVk54SHpIekhh?=
 =?utf-8?B?em1zV1NCSEdBcTU1UGFhd3F0N3NoM1VncTFrcmY3eTd4VHNmNHZTaG9KQlZl?=
 =?utf-8?B?WitBRHNCVjJHZkpRVWNONlBiZDNDZnVjdXk5R0wzN2pCNk9GWGJRdz09?=
X-Exchange-RoutingPolicyChecked:
	BNBzgU7wuMD4bVVvU7K37BLxvqT6faspayAgnW8+o3xzX2sX4gkQ+QEovBNBjedG42K0fETVSSNomgpcJOqdsQnqFsX8JsbiH3Y6hPnpeenLJsiC4DY9oDx1Y/ApNOikGpwcfPTArdosFZJ8S6oNho+LU7u+j3KLuNcnE/nWOKquPyx0Wew4cUv08d4F+fsloXFHRNZl402CuZOnvSmMBC/OrWFexIwwkOqjQVwIf6ETE0QRZBZTh+h9NK3DODO9qHLjwszCxJB00jpc1XA7JM5s4gUvDgGmQR273FjpYOnpm97xFDof+jKR5pMQXuZ7GBgtiFKo+PYtKBd9fplngg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bc82d5a-cbac-4803-2400-08df5b765e0c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:13:25.2975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQzGlqpTAqnGW1RioGKKakmgYPaQyCqFtvJbGhBIkikg8ytbs+pg9Y/Kv4QnZzCgs559t17nNjsvgvgNiZFfZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB998628
X-Authority-Analysis: v=2.4 cv=I/Xw19gg c=1 sm=1 tr=0 ts=6b228e78 cx=c_pps
 a=+KlkUUL6BOGgxGViHu3/Fg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=kpu-88qkeDicHVWLuykA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX9kqLgnLl6cVK
 c/G5g4Dio7AY8tjsTTC5sdEq7WVI2t0c4UFExHycuuQTGExNXJEvGxjlYTVV4MuXcKERzg1ah3R
 5rP/nUa5mJp/7eyIVoPkXxhAlXzIT6Q5A8gCWw4r51gLWafFVdl0OSwM9qLRPG6+NU/73iWSMTd
 iGNuFs+Nq48FFm0GjMZ8ax9wj2iTd07+Ll7JsZf4mIQ+xA7CWo5Ip2RlfQrYuyQEkqiFUzvmU61
 1642SCL4HW95guqBAuNOR1dd8+9r5g9Hfu48SDCxiknWWLdpfGSvUK6hdWOfpw50hxWIYAj94WN
 TppiXGuEAM7dw+FtLYRjiVcF0wPcEctrshf6TW81vBgYQeTorroEoE2zZrdolXy0v4Z1eoTfo1M
 ZUNQZHlJwx+idjlRBkmNKe1GAQjbDdsggUtYYaA4HOCisRCwJlXrM2tohYviISw2+Uo8owT7PEN
 sTr4UDtfbfamBzkXUmQ==
X-Proofpoint-GUID: 7TFlfIpC5plFijFR49FdkApM4WzIf50T
X-Proofpoint-ORIG-GUID: 7TFlfIpC5plFijFR49FdkApM4WzIf50T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXyBhPuaky23Xr
 AKOdEIBiDRElKHF+Jp/EOZSfEzcaa+1wLMGWObXgn4zxB68pSbdmzW1adxSX0+NnpO8/MZMj3GL
 PST/sQXVLKC4z4e4iihO+k3XHU6xcUM3dp4plXQiG9q71f4DvXyN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, 16 Dec 2026 14:24:49 +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 02:22:17PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 16, 2026 at 12:01:43PM +0000, Nuno Sá wrote:
> > > The ad7793 driver can still only be configured through platform data,
> > > which nothing in tree provides anymore, and it refuses to probe without
> > > it. That leaves the driver unusable on any modern system. This series
> > > drops the platform data and adds a binding and firmware properties
> > > instead.
> > > 
> > > The ad7266, ad7887 and ad7791 patches from previous revisions were
> > > already applied, so only the ad7793 ones are left.
> > > 
> > > I want to keep the changes to a minimum and not end up with a big
> > > refactor.
> > > 
> > > This series was also prepared with the help of AI tools.
> > 
> > Wait a bit, really. This series has same issues in the first patch I just
> > pointed in the previous round a twenty minutes or so ago.
>
> Ah, it's even worse, it looks like a dup of
> https://lore.kernel.org/linux-iio/20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com/
> But there is no nothing to explain why it was sent!

I replied on the cover of the other one to disregard it. Connection lost
and did not send all the patches.

- Nuno Sá

>
> -- 
> With Best Regards,
> Andy Shevchenko

