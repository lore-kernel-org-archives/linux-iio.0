Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060270;
	b=Y5EqNsjFb/JjJyOgNEwL8PXECbaUY4shxnsNU5uenbehjYmyGQCGipZcMwqHXwKkYSD3
	 DnibrSY0G/FRtOJAI3A5P85q9zdW989EQS0zQUIciDKKOr/KRuoxFUMTg+TejOSEfqgXT
	 cveBgGjrjXnyEAkrmo+vjfCAYOtqnu81zNL/Mr3sLhMOJD8ChjmQs38MY1UgnPg6pMqYJ
	 xcCnbDtOIRyUzzZtLYLET7YUC5bfEielWWJIcdqDkvbsrBWsNRuWQs+ZBMEBN8BagsKKL
	 oqgYPyIeNgzb3O7MlKFjbMisiN/cTPEB02qrZHHDiBqEkwXijyXNBfpsZHvVkmbRdkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060270;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6IydozKHtfa7Npf0tmr6EklCjSvnYmogtn+Iz7ZYH10=;
	b=Jx6CTbKEz5/TiYOZrKP4pZgmMt27WcdUxdKD8ygYGrV0Tu+9xUEhanelRBJvj4fskAy9
	 27nyo9qQIidSfSHk6heaoSkbLNtdho53xltXWNkdt+DwThbPoMIycfpetqzSlUSOslcfT
	 rVXvX7l1hDtRQvIKlGyUAsuuhgM3ekhBkW5SdlfArTSm4CJRv4zWS+W/Ps+dZ6kUiel7R
	 Uj22IUcttJU36/5JBFLou6q7S+WjI1p0oIoCdjUSVmm8iaTC2PIZUUHlf42S53VHbo8OU
	 JUmDtKQTWlSRRDf6CcaKlakwwvuw8+V95Ob81ZodDvBtnxRwqOmA5TnDOdV/gQZHkiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="uT7/IBGX";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=hC7IOz60;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75204606A320;
	Mon, 30 Nov 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75204606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uT7/IBGX;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=hC7IOz60
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFlBS64019762;
	Mon, 30 Nov 2026 12:37:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=6IydozKHtfa7Npf0tmr6EklCjSvnYmogtn+Iz7ZYH10=; b=uT7/IBG
	X2wNtO8t/zjW3+f9Z/W1/pzn0P7/OiOURlvWN1jSrOr31ABs07B98E3i/G+kWGoZ
	QEcBeU252w1Mw1OkyPFDvKwYnkwgb3ngPi/2XZgqZ0/tnFsOBVmzA798Lk9VjNfq
	YdUo7Rm2SNFkiZs1EFoNip8SA+P4IoClCTg/YGpwfzjn7Nx25rIxemV+kECEKPkR
	0ftRNf9cf0FZzhziQqjebKiib2SDOYgldxdpQw+WDdRlOzz69fMv7WingVoPu5Zm
	zI5WbiKLH9aemE8QvAe4/+x0HbdvTZi6pTWm/Eat+WRQ7zISUSZo1dolta9AyKxo
	0moU6oIwbTgi9kQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=6Iydo
	zKHtfa7Npf0tmr6EklCjSvnYmogtn+Iz7ZYH10=; b=hC7IOz60p/50G3bj2h7Mv
	U4WgnyuYdfq+eNqv/Sfyap3HzEEcsCyu66iHVs9fv6fdBsojJzo48kvpan5vPKnz
	ijBC8Tnlurgx/66rwB4Njac6ibtWDhBYssXW4ylNWjVvwsw/27jA+xrW1C5CD6S2
	c1+qv40IPbEgFBGKcrSITRd2AdzcaVx4eCOVIbxwfG+qkEotGbPZZ/PgMysIY4Cn
	HMTIddPjQrShXbfb5oO5BhxqLfR2y/vNBsFnPgmYEQKHcDuc5ncb+VhHJYZ6GnNV
	LTVs8OTFcP2d4XdOSR/rjHInZJuAfDbFlzOXjhd1xSRa+PoQrbOSstneUUHyzgae
	g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j8h5m6v02-5
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:33 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=klbqGCwYvMWTAcjhoZE/IT7YLvXLWqEX4jLWX7vFbR5JyzlVvnpzvl9JesFN/deBXYzy1+JgS7TwN7sLMSyiFWypByl4g3DI26iU6cUY2R5BabRae4oCwgHS9zu+vPaF1x68Gfsx5QttF+XV3V/GGSYgfzNdPuiKKCXpZZ4MkivWVibbwRrcrs3tXFz4N6u7Qs5T7OmlmEOw+sLhHm3Ejpk8DKYqBPB7iWFoCn5er+eTElb5IZNgQ0AXH+ilVANIShSkRKQo4npxdcb6btrrbEc12JgiwImOFvZczsbPQ4g4RAfTxDPXTtHESJT/WXerUblxh3zn6E89YAF1UXpSjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6IydozKHtfa7Npf0tmr6EklCjSvnYmogtn+Iz7ZYH10=;
 b=rYmuABdDar0au7QJmA1aTlR/VmDIZbc7UzN2J8jXU73xWE3J7MyDBfGvdsUHaWHIFI+Op7/XK8Vna25OzZpA8euWuJJ4K93UPspGpz2V/z7v7PPFriAlkB79LmcwIbZliA6xE6uOTinVznfuXxAA1wY6MFS6mUbBNmiq7/+wdhYsTZC+LphARzVvaE423EO9hjKMxyB5cgfzmRyv4Bbn2r05KZVz/ftEy1u99ThBxahlX94pYwktJGYvCNBXmOIR0Vq+uaFb4hJnVbwvZWbGvJ8mowUovYIBjmjoM+L2RNE1Rymt+rSlxoj5uqd3/uQ7Q8IjD6PuQVAnXXa8cp+pDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:26 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:25 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:02 +0000
Subject: [PATCH 04/16] iio: frequency: ad9523: fix GPIO polarity handling
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-4-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
In-Reply-To: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=1779;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=5084seXTt0hYjVpLP9vYHHDifSGxVxQGkIXJJ3nYdLY=;
 b=V+7i840AH2gpLUeMTc2YLwnZIVKtAIJXCwCg3h6WgONb8gHaMXUW6F6+XEKc8RbFcZeGX6ZXI
 m2l5DIJvuClDQbcan9O6vD6v7JW1KmWZagNac55O248UwQXmlA8Mqx8
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA4P292CA0011.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BN9PR03MB6138:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de108c3-4aa4-4ae6-6a76-08df4f089929
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|5023799004|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 zAXficQE4MBqEOPV6IvFkY8d2wAe7ty+y02e3ELBc4dxwLFkhaMLupuf3twpR+w7hFiBBVv2MBBqsZPwNrE0fo21HXsdfqer7MfelXTqxmsjjUfH3oKfuZym5fseda5wquQVGdgJrR0GDlzSFAmn8SamhcsBGxFppgkdu1S6mZz6cNvsuiziaXhLYTTljrzKURE0xygXk1g4ZaHYhWCXnKLJoFnNIFq1sjhc9vCK9tPuX9Dng9q6O48KY53ucuNY1qHYXsM6blLT3GIS834cRI9/lhjgWVJOZ2St4Hk2C4s/apUMny7I0zTe4gvy77en6TCrgl5SFG3oSqux2pFdTngPwbgtMygZOT8yjWDsWgIqaWWCIsmIWgk91SZRR/SyaokXH5n3Snh4zwqfKJHS3l7/I7GwMHbIwOLXJvWd8sqxXH+mvYcDVo/T5+N7Sj+1WETOsloMWS1rS4tRDOltQsP6Q00sFEOyXusUhQHoxT41SN7fCJnbnEP1oCrrAocSuyZfG9Mt1cTS9Di/H5gGpR1bqKNuj5nx7qNQgN7whlk8C1J+QaCDkPRVeREkJOW2mbN0buraNeNLf+IXNi8eyG8pKe8GrYoWB4B5kiqrEV/J2zaTOAnxhSofRNlj5Bi0W2JwqED/dYMkjpwKsk+WL+J/bEOYsB6N+CBUo9ey36o=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?R1U0TGlPdHAwQlJRVWJ5cWh1bU81cC9lZEo2ODV1MmlWamFtMmsvanBGc0JG?=
 =?utf-8?B?TmFnUkw3NUpsakM2bkJOcVlzTFQyL0NOU2FTalZyNTE5UTNGWkVqeFg2WklH?=
 =?utf-8?B?NHV6QXJTOHFLWnc3aFBQWWdUbEtPK3dXQ0tDVVU1QW1KLzRrTlhjc2FnajUr?=
 =?utf-8?B?UkFPTjRBQlNzT201akg5bjV1ZlVQZm9kWm9zRzR2QUVoQldYZVhzbmR1YTJO?=
 =?utf-8?B?bmtRTkI1a3J2S3Q3UFBxYTZZL0g1TSs2Tzh3Si9WcDdhdXNlVW5USVViSTl1?=
 =?utf-8?B?aFpNTzM1ZUY3REh6K29iK3pUT1BwMEM1UU95clNOcXowRnRYQVFoVUpnWk10?=
 =?utf-8?B?WEp2S2NZUXJ3U0J6cTRNRk5IWHZ2RHFBOW94VC9nZ1YrcjdRbWJaWkEwQjdV?=
 =?utf-8?B?Y1gvZmQ1c1FxSDhqMVlxdXcxSjVEbU52c2szVXhHRWthM1dmOWtocWJLLytM?=
 =?utf-8?B?MWRVTWluRGlVbTJsaHZmWGQ4THFtd3FSMnR3ZkI3aWdWQzd2ZzU3eStMR3BK?=
 =?utf-8?B?a3hWalBoMnlOUWk5ZVY4ek05QmFacUR1eHFDYTBXS2xSdkdBVmt0RFNWZ2J2?=
 =?utf-8?B?aXR6eU96U3h1NXlvdU1KWFlaWkV2NmUzbndkbGd1b2ZSN0c3aVNvek14d1l6?=
 =?utf-8?B?aFZsNlRYU2FTdlBsUklRWXo0Z3FTM2wwL0pIbUdkNENUOXNkYUFtbXUyZm5P?=
 =?utf-8?B?bjNtSmZhSkEzVzBFOTM4dkFXQlk1WUFEMHovc2h4eGpPbjBRUXZDSmF3SW0z?=
 =?utf-8?B?czBoc3lDY1JxeDN6aUR5eE1uV29NQS96TjdsWkdTMVQzbExSRUhEUFlzOW1s?=
 =?utf-8?B?ckFudDhhUDY4THY2TXJXdjNVVWQ2V0JvODdRZ3R3OGhDckFYM2EzVGltWGlI?=
 =?utf-8?B?ejIwTFlESEpML095c1RJOTVJR0Z2N0tTY1Y0WDdBRGhJLzlDT0xKaXFFMXhI?=
 =?utf-8?B?S0E1UVQvbFhDcWdZaVR0ZzNpcTJFTldaSFJLR3ZsaS81TVdvTS81ZmlmaWJw?=
 =?utf-8?B?VXRKQlJBZnYraE4zbTdJVndqZGszMG9GbjV4bGQ0WjVxOHdJMnJ3b0pmQ1Ay?=
 =?utf-8?B?Um5SakNtOENYMjg2THdVcjRGSVprWXFBMWV6Zm1uUW1WbmIxSlEwK1lHdWJh?=
 =?utf-8?B?VlVRQ1Bnd0t4UHdma2I5cXE4RXhkRWk1ako3TjlERWY3b1FDaXc3eHRVaWtS?=
 =?utf-8?B?VEVzY1VGM2lsYXQzQWNMKzJDVHUrY0t2eDFPQkZoZ0sxVG4vYVM2dHZ3WGV0?=
 =?utf-8?B?NWpxQnQrODZmYmFpaHRsNzdaNEhZT28ydmFoaWdRUG84MEQxb2tEWVpRcjA1?=
 =?utf-8?B?cFhZZDdFWThsc29XaEpVeThjOTF2SGNzb0UyVzQwa1lYZ2oxUENybVVpeGQw?=
 =?utf-8?B?QU51c0FtVVMvUU1Ma0g3MXJYQ3dnSkpDODdxYTdSdWRxZVFOUjMvNTN1MktB?=
 =?utf-8?B?Wkd5cjV1UWxua3Z0dkFtZGJPK0ZTaFdyVzl5MEd4MFFzMExMS2Nma2pJUGJ2?=
 =?utf-8?B?Qk1vbkdvcS9ObUZLaC9abHpTSGo4TDB4ZHp2eXZDem9lNmNsZVlNSUhQQi9P?=
 =?utf-8?B?YTdBbnIydWIzaEtpR2ZydmhtT3ptMEM5cnQzRStNTGNQWUJOSmh5a2hPaDZ1?=
 =?utf-8?B?NlBaZmhOOFdVQi9ka3FNZk9LM2NMeHl4aFRXTFRmaE9JRnBXSmM2T1p1ZjRt?=
 =?utf-8?B?a3g3dnNPU05CcnFHV1ZXK1dSblpRcSszWUtPYVBxUkRlRjBFM25MdTJoRnRX?=
 =?utf-8?B?V1dzN05ta28yOHNhZ1FBREJGUnZDSE10S2xpV2RiQW5NcFpSSzdKbkdSWGkw?=
 =?utf-8?B?eUl0ZHNYMkVTa082c09pNy80Y3hSbnB3dXM2THFjYkJLQXRWM0tXMXlweEdO?=
 =?utf-8?B?YXk3clJTTkxsdlVJNUs5UjV6bTVDdEJkYWdsM01zSDY2SHNEMk9VQnpaZHVl?=
 =?utf-8?B?MFVSNi9zM1FTKzhkN2ozRVpDYmYwWDJzVEFFVkdGREF1NjhCYWIxbm1qSU9v?=
 =?utf-8?B?cUwrM2JIZzNUVW43Qm1Iakk5enlDajdnVWw2a29GMURwMmt3QjRZMnJaT2c0?=
 =?utf-8?B?aTgwNEtTRS8yK3lvZ2ZsNjhxWng0TXdPRXo0ME80eG1lejBJQVB3WTd5RENs?=
 =?utf-8?B?b3ZIMEg3TUo1WXl5d1Y3NG9EUFMwNWpKRjVTOG1oR1VBUVJkOHVzNGVxU3Nj?=
 =?utf-8?B?Y25qekNHS01GWkR5ODRZVWRJbG5hRjZRd25YWTVhSjhTdTFvd2VKWkhaTnJk?=
 =?utf-8?B?Z21SeFBDVkFQWUVYREpwckZGd3NtWmRXcGVSSmdlYW1HbGw2WExzT2U0dXFR?=
 =?utf-8?B?cHpKdE00ams4d0JCRDcyK2RtaHJST3dhcUtkc0llbzJreDBGR1lBdz09?=
X-Exchange-RoutingPolicyChecked:
	eDoreCKV45+NitWDOYNaMzF/2ThNRSPa1Jvvh1EspOko2BQTpLwngqT+LtLJHaH5AbMp6gisTf0HPNqjPq2tDJDf5yeEpFQY2YVADrfebn2TMP2MiMho90FGMMdjgEMWWiwKvv11TUkIei+Rud95OlT01KCghO3Cl0JqKZgT6PqaqdhsJ2Osberq3cfY8TwFPzG7LRbyc3QFDGhW0KvMdmABq2JVFj81gyo3VNwaw9WGLrqEOKkwE/3KhdAiU9sYvmR6ZWrniKnXgeblDcO/wdlCxsGJgYHFn5cQlRb3A9g8wRxFwmGaKYPKOZYJ6JUsaWG0ckkHB56kCkhD+AeJAQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de108c3-4aa4-4ae6-6a76-08df4f089929
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:25.8980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tcQUB0yKv+VMeFipTcfgRy9KZr3y58keL15ICkWxvZHqd3026ZGe0ob4G//ZA7vYWwAGGgayByCJ1oWc1yGhCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Proofpoint-ORIG-GUID: JR_l4mMxpQmaMMHVoeO8g2GqIkga1XnI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXwiwuW2NEuqST
 gmRP3qfhjilkpVSfN/SA1COK29bL72ZcEengu0y2t4olJ2ewSaOwzv3VYfePqPpyhR5XGjVglRD
 fL8oj0FBf8cgun+F18a4jo769VHO++KqrjfnCRIDc2okEgXsYGWm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX5L20sCIOFMHM
 Us87tcWIdo23cGDupCxtWZW6Hqf9eIPh/MnJ2ty8dTqaCfHq4BwtNwFK22sENXMBOCTowgKu2xv
 8ev7BEfp8StU7Q24AG+LYYciOGcsYjDRGAkgvrtCPgGUfhb/IyA1GnLgKKQn6Wv0h/QDKgrXCKt
 3F9L2alMOHn9T8E0MfBlYXAkr2ZtweRAg5TvydxxjPmaN5EjY7ZY0XgolDcA8ULKWFxwF9Qh+zB
 Gf2I7aR2Vkw2hVOxjr/5mALooirHybUbue+RUK/CKQzoQDRZuRDav0ads5DdQwbGZ788gld42Ty
 q+HKl66uG21h1lUG3tZlPCYlbjURYEuNYeAsXF9WiG+NJfGyusZuxUyrAqwi++jNhmMRZXaYOV9
 GdREju1FMyDene3XYOYkh2ZrW2ISyJ4Som5FlbLFiychjkOzK+ieq/wY066d5Or0fXs//raUhiH
 hyNOXf47BZDKOsqBg3Q==
X-Proofpoint-GUID: JR_l4mMxpQmaMMHVoeO8g2GqIkga1XnI
X-Authority-Analysis: v=2.4 cv=HJ9WhYtv c=1 sm=1 tr=0 ts=6b0db45d cx=c_pps
 a=miuBlqXM8bFb40OTON37XA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=e07P149O00ETlHJBeyYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

The PD, RESET and SYNC pins are all active low, but the driver handles
the GPIOs as if they were active high: it drives powerdown and sync
high to keep the device running, and drives reset low and then high to
reset it. This only works if the GPIOs are described as active high,
which is the opposite of what the hardware does.

Use logical values instead, so that the GPIOs can be described with
their real polarity: keep powerdown and sync de-asserted, and assert
reset before de-asserting it again.

There are no in-tree users of this driver, so nothing relies on the
inverted logic. Out of tree users need to flag the GPIOs as active low.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index e6913ef36fb0..92bbe4d196b5 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -982,22 +982,22 @@ static int ad9523_probe(struct spi_device *spi)
 		return ret;
 
 	st->pwrdown_gpio = devm_gpiod_get_optional(dev, "powerdown",
-		GPIOD_OUT_HIGH);
+						   GPIOD_OUT_LOW);
 	if (IS_ERR(st->pwrdown_gpio))
 		return PTR_ERR(st->pwrdown_gpio);
 
 	st->reset_gpio = devm_gpiod_get_optional(dev, "reset",
-		GPIOD_OUT_LOW);
+						 GPIOD_OUT_HIGH);
 	if (IS_ERR(st->reset_gpio))
 		return PTR_ERR(st->reset_gpio);
 
 	if (st->reset_gpio) {
 		udelay(1);
-		gpiod_direction_output(st->reset_gpio, 1);
+		gpiod_set_value_cansleep(st->reset_gpio, 0);
 	}
 
 	st->sync_gpio = devm_gpiod_get_optional(dev, "sync",
-		GPIOD_OUT_HIGH);
+						GPIOD_OUT_LOW);
 	if (IS_ERR(st->sync_gpio))
 		return PTR_ERR(st->sync_gpio);
 

-- 
2.56.0

