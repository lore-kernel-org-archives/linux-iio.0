Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384690;
	b=geOXwJnxpkflSAdmiKykTpO1nbGq57gWi3xCv2UG1hGRZe15H8jfKQtQ9uovGUIBPpVj
	 UuKgoYSHe6kOcZCqDJKT/Y9p9WTuFCIC+0636B7QTyc1QuX0m10YDeU6f3JFysFmW0WgW
	 FMFAoWqkt5ROCnHZI/ccrW4xGZHpZmz7gOCaY6j5VzaI+j2iFrZLuonipxHNaOq52Agg5
	 Is19L3LvYdnbvBRMVnqeidkp55qVzqLzAfJAqE3x/VyxXk87tHagQrgvM00dw5Y0a3ArI
	 6G8m0MRDza+0cs8FvlADT9KFa7ZURftaPD3qNikPydMNZH7kfMfQQ9MJp/5rbM2U1ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384690;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D95pSoeQ9c+A9Al5f5J2BzY+aUwgAmgLm58Oosc5FoM=;
	b=34SYCs/cGQEy5z1laOwraLYy0PGPNCBagU4DZgux8w3JXWAf7ytwiRqZ/iHDoQ3Wbtpc
	 THtFK6y2CcN5VwsJ4OYsmOE/I0dahVkqU2G0JXv2S6bm3m0hFxlmXQ80V+qpsMaWr5BiQ
	 H+4zrc+ohRuZ1arRiEsxP8QJMzbY8Cf4p3JI9xFLuB2KIF0I0m4P26bplX/npuS86QRg4
	 vrrePFddKwB+S7CYgGUt3DGegoEm99o9NhXqrNV6Oo7vMti6eRV7AarkQQqdDALwwh+3e
	 UR2SvfXhJHsiagmnjYFEgR38cR025q7aypghMuYrtN3Vn0Q/BwvbX48kb9dAv9lYVBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XdFgDYuX;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DkgBj92M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55152606A322;
	Fri,  4 Dec 2026 11:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55152606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XdFgDYuX;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DkgBj92M
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BL4wK2603183;
	Fri, 4 Dec 2026 06:44:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=D95pSoeQ9c+A9Al5f5J2BzY+aUwgAmgLm58Oosc5FoM=; b=XdFgDYu
	XRN3aqCiYY4x8NJ+1eTCx+xAWGcSoU0I6+Gc16tS7Fi1RsbnRywzKklJ1QXGJT1V
	Tq5XsHrjqJR+hlOsxo+1QW6S+0nDX8sgOllrEqhPAlYC7CjtlygGffEB2oloVaY0
	MmqHwtvvMbdwmk06uTKMwkCSO028lcKdZg1V3DVDdyVcUjGlS5eiSOHuytsNPm6R
	sJYM7urQ/O2lbf2MLsyQNcP9aRHz1/4qr0oTXqLsnI4+e9lV7WYRHvRGRp83037Y
	pu3m1CuVi8iYrUw5jg3xJnPVC9fPR70+xy6HmYSqWSIj+ps8CbjT4/UJbWaoa6oo
	pDOr1xOqraX1Hjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=D95pS
	oeQ9c+A9Al5f5J2BzY+aUwgAmgLm58Oosc5FoM=; b=DkgBj92MNwUAFZCX9nKZB
	RTXmsU0af3DmiA12rtqebKOPnPP5Gs1z1CpvAY1UknMcKz3s3dNRDUTYTIy6qFnv
	f6QtccJl8Afght2tVp8uRA6YBo1g6SyEyuziCG5cd7vai+msJdBvCywwxkXEtodo
	ffVUx0EfqXY9aZj7aMOg/47rjHUPEwWcqWKSY8mcJk8Y+QmlxqWplb98GsZhR8Mw
	3m53298ZwtEcetYFBK2FXSwZ4MNSMVqte+EYTB+jh61lcRA/SMzuSCPL8KineRG+
	42rUqvuRFoW8t+D+VTzQqrqlghFRDHUXFBG8xhk/yJyz21cUHe/8O2HI9Hn+f2Qz
	A==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013056.outbound.protection.outlook.com [40.93.196.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jbq97sgbb-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 06:44:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sNdDbvfYo1rajQ1gw/woqAX2RLiH81BT9bZtB3OugoPvAdNPkGKKW9iCmptWqrGHvIuvzKrQ65X8ALr4/KHY01QdV1rzeEpkYtJTsUh4JsGVtEhNeqIIUkLteNnOvIbX/c0ZUOBiQ5415W3GCnTNFFiWt2XbnVdKO9mNvCC7g8gK9Q5PvihQaXgOfVFjpjvJrK51zVOxnHE4L08itj1tkpHNyEtocmvpY/DmPjSMcicXiGpArpRG5lR/Is1kjj7f9b1CamRmqLjjdRVwKy7m3Y76bxY0kIAxJKH7s1tmT15ZHdRVetdesryOhP2ABhS6i1h2TaQNR6D/ktHoAMdBZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D95pSoeQ9c+A9Al5f5J2BzY+aUwgAmgLm58Oosc5FoM=;
 b=MHnF+NmeF60aYOj1+f2W4mzFWEZvk2O06uRCqVs5il+Zj+79md+Slbtw3/UP3hkB3JTuFnYLO7MoC+gxeUEbwoqqddgj2NFiE85DB34e9NpwJKAHXuIBjMeNvGTHXJr6ukHU5dECIQMB+LQcZQdkf6KYV/HFgIfrYYSUjDNb+B5LJhzrzf+qsyzIETLHZ386865MbxgsFIrFqfgxXDO9oGtrdjg6Dj7GCYCvd9d2aXoFDaVgkarA9wCqBBGDWsvUxqiPIqn9XGhulLwf6b/uyiZXmpofIDau6mt1sf0FFAfrMyKSy5pQTpWgOZzLpvbR8YowrY8yp5mQh0sVsacb4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB6334.namprd03.prod.outlook.com (2603:10b6:510:ab::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:44:33 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:44:33 +0000
Date: Fri, 4 Dec 2026 11:44:22 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux@analog.com,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 06/11] iio: adc: ad7793: use
 spi_get_device_match_data()
Message-ID: <axKncgviiXU9ls2M@nsa>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-6-0fd64abe73f4@analog.com>
 <axGazhTj9v0QZTgo@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axGazhTj9v0QZTgo@ashevche-desk.local>
X-ClientProxiedBy: MR1P264CA0027.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::14) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB6334:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a827c2d-29c8-43ef-3d87-08df51fbf708
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|4143699003|11063799006|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
 fhxV8rh9ViE2kH9MoidLO618tAc/hoYfVVlj+9tts4uUxBf4H8c8gQ0oGhMaqqeCBGIlwArCWLb9hf4k/yAj+QxD0rQYZzw2Mh/x4bL6KDcsZuezFcCLcd+o7XfwoL/llqFcwrA2d2ZPJ1Xh5B8mbhFrXAXnYG4I4DbQqZnOC4UWrZQBMD3sjHjQO/P4T3EjMeYirNH86YSXWx9ZL+QqKk9cYfNH9pCrndM5ucU2YGPe5VcxdsePCFpu2TF78uF3hXripxh+T+YilEfNnOU1ewvdl9fgo9OoIN8Z+9YfrBzzNEzHYzNSj8X87rosuRZXJ/czS7zdqEviKoV4Ei4W+MYBRBhOdr1HswqnSPIDwSDqL4iU3Qx4dmaLw1KjrM7PK8tU3yRweLrriJ1XWiQlzR6nSNyMQ8uuAPkktuhYE+ac51daZkj1WhZ7CPo6z63DSi87SXW3htbRM0OJlk3hsN/B1vnveaS02+Pcm06jXw6voleuAA15D9GgpS046BmThU6N4iPjpBJ0iRCr+0aHFkQ/O9HI98WtmZUnhM20vEaB3T7FvBc1QwKxSX68Z2LI7wlJ1uVpJkeGYua1jcw1JXHT9zHpcT+R5dHEFVJ/dAfDgMoX+kCDMutNwFNaMoKdVOEpFLdNR05NEFC5B9u45xQgEAPXXmD+gndVv3G7PfU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dWFTRWREWGJ3aU5wYWRGTExXcENhQm1LUk03NTVOaTNIdmw3MDU2QU1TVTJ5?=
 =?utf-8?B?OGhrOGZGeERsWEJVV1prQUJDWTl6ZmI1aTMrTjJqait3cEdSQldLUkw2OG1J?=
 =?utf-8?B?MWtxM0EyclNEbHRSQ1VMR3R5NXVITHJhcTBxTGI1VGZvbnhvWHRwTFBlMlhx?=
 =?utf-8?B?Yk9vQkliV01maU1TaVFGUnRSYlJ1N0kxNTBCTlRicEhBa0twei9OazRrMEN2?=
 =?utf-8?B?YlQrTXNOcU5EZE9EYXBxbDhpZk5MRzRYQ1pVdHFhcGpVTVBIWVdyODlETThL?=
 =?utf-8?B?eUVmYWVKMU0xZDR3WitVUUVmekkxdjRqWUM4MkFQVHhGUHdmR0hTWGRQbE5R?=
 =?utf-8?B?VFRpYTRsdHdzeG1YN3RWa1dmTjNkSVUzaWhOKzFuL0J0cEM0ZDMrajY2dGp0?=
 =?utf-8?B?L05HTTVGSG9FMU5hcFM1SGozakNKRjgxRG1TOFpXYS82VmppUFA3WDFSYVpm?=
 =?utf-8?B?WUppZVBUNjd0Vm1McG5BY1BIWk9jeUhYRHQxWDliYkdQNXEvOXJXZERwcEZC?=
 =?utf-8?B?Wm1vK3J2TzFUTVlpVDc1V2tSRXo1c0ZGSkEwVDI1UWFOaXk5UmRDRkhXNmU0?=
 =?utf-8?B?QlRjSEpBWGkzQ1lHWWJITDRlcGhKaitCWTJ1OEYycS9RQkY3V01vSG1DeW81?=
 =?utf-8?B?WDdYTUdmaTNPYytjT3dKRmdKTVh3ckNremRaSnVNLzEvdEN3NlZWOVAxMTVZ?=
 =?utf-8?B?NTUvaTdBZDdYK2psMUZIQ00vQnhpRXdwZFlhTVhmM1J4aTJEMkxhYkdsdGts?=
 =?utf-8?B?NWpGaGlaVGZ4Uk1NdGROR1hma1BrTlNmQUFoT2xzbzBRUFpNUG9SMUFSZWVv?=
 =?utf-8?B?MzNUekxqb3FhUTAwSktmUkF6UDZpWFhMVEhUR01mYVlKL3Q5bW1Dd2VZLzd6?=
 =?utf-8?B?ZUxlVFNnbUI4S2tkeTYySUIvVG45YVB0T054K1hKN1M2d3poS0V4YUFqNTZk?=
 =?utf-8?B?aURxd3gxMkVDR2Y5VThWbjdLMTkzYjY3SDFrVElzZFJBaE9MSjRPTjZJdmk2?=
 =?utf-8?B?T2tBSi9sOXVKS01OUHlBU3JuN2ZHNkFFK0JJeGs1VnlxM2YzaUdvQlRpUEc5?=
 =?utf-8?B?VVFVVDFtaWpsQmZxWHE0dXFRTXdBQzBwdXRITG1qT2RvMVZpeHJOWTJjWElu?=
 =?utf-8?B?ditJYVE5MUhFSjZ2dzBITDBhelN5MEhZU0pDeHpLbHJrUnd6Q3VhSlJRUktz?=
 =?utf-8?B?OXgrUVkweEpaaDFQZlNlMG9EOWN0WDBBQUtrUnJNclJLcHZyTXR6NUpxMFdy?=
 =?utf-8?B?Q0N6WHB4d1NYbE5IdWszcm8zejdtWTJ3dVlDVmZYWXNnZU5wVDVrWkxZWDRI?=
 =?utf-8?B?NDlCMUpCcUFTRlVJZUNOZXFHUWtyNjl2NHZMWWdWUkxFSHBJR3I5bTluRUVr?=
 =?utf-8?B?VE1KaGlMSWw1dXZia1dmRTB5VFV2ODlqNUw0OEttOTl0WXZEaHVhWWhXRWRY?=
 =?utf-8?B?QndBZ3A2ZFdYRHBGNURiYVR2SGFPQW9rOVp6WWR4VEJDT3Bxd1hWMWtSNEdH?=
 =?utf-8?B?TVpSUkJic3JLYnI4OTBEODBzK2RhSDNFOER0dWthMTdNNFlLVnVwYUFmYUg2?=
 =?utf-8?B?U1BFM3ZDMkpxbkQ2bjgrWkhRV3BQazVSZmRvcXN6UUVYZ0lCWk1taU5MdzVB?=
 =?utf-8?B?TEYvUXBsZWJaZ1ZKK2RRZmZabkk5bjBuemJvWDBSUHpPMVVNQWtKVXYvNXh6?=
 =?utf-8?B?bUFEODlWZlBWckhpSFM0dURCTlc5c3BRYXBCUGtXTlJtL0JnZVdnRUkvSXc5?=
 =?utf-8?B?ZXVTUW14YTY5VTlBYU9sVjBSdWFnVnVrOVNWSHpZeDA2TXRsWnNsNUJWQVNR?=
 =?utf-8?B?a0VZNGZlOFQ1SXByT2FCT29RMjdReDU4dEtOKzFBcmRsMHFrSU9FWWpST3Zi?=
 =?utf-8?B?S0l4dTN5QUoyRWNlRlJiQ2xxN2JjNzBtRnZ0Vk5ubGtWZUtqNERhSHNDeW45?=
 =?utf-8?B?SFpZeFo0amxXQmJiZk1iRXRDTHVaTmFtUUh6YVI1OGJidCtlRE1NQmFmZGFn?=
 =?utf-8?B?TWRFWVNWdUd0Syt1N3NzTHNIQXFPQjdmV3lJOGNCdGxsL204Z0Q4YjliaFRu?=
 =?utf-8?B?THNwbGZneHlPV0UvaDFjc0NTSUVQYUVzcFVoS1hSWjNZeW1DU0pBTGhXZ3hF?=
 =?utf-8?B?NE9rNHRuaWE3ZC9xT043bm80b3ZUMEJ6UVlVUTh3cTJsUkx0RkNQc3lyRUg4?=
 =?utf-8?B?VTNSa0RCKzhZWGJHTk1Xa041RnhSWlFaL2crK0NCYXFJTzF4NXE5UC9CdEdv?=
 =?utf-8?B?aDRPSDlwVFdPak95cHNsZzE3b1hMZHRvNHI1VU92VUJ5K2hwSDJhRXhUOGJa?=
 =?utf-8?B?eXp0Uy9PSnVkOUZITlFiZnBBLzUwYVNUQ1krQ1pvamVFSWplMytIZz09?=
X-Exchange-RoutingPolicyChecked:
	idmAi8jc4BAl3OywUM0TF1o2LqtqLqG3kNCmw9gAlA29ywSwaD00z12t1pnYoDVPzKaN3dsk4K9HpUBIvmoRWlgkgrTqxH9wJ1Z5Cx1Fqc8Nk3rto/FDba2Em7xeCn+aRH4zFkFNTGiGVGsgC8MnWaENzwjenqRVduT7GFRz9NDnJH/PNBSX1tO8SAizNgly4QqAqB+Wxu45eWBQDEbWbrw+kOt16twf96PaZt/qf6VX2qWtxRBqbGYUWhUpLSGHTvUvvjalTR5ViXXbPpAMeaUfLoxPSd9qbmTWHuoWUjl7/vLJkiNeJ6v3z3UUfyyo0DVIkjfJ7K4iWBD0Qx4NdQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a827c2d-29c8-43ef-3d87-08df51fbf708
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:44:33.4646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2z9xMwnhM498Tbc7Rm0PfyG7x31uUDNiNr3mrpYe4+k96h1xAJzea4KF5Ap4DmAZLKY6PndU2ADL6ri0sp4ZiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6334
X-Proofpoint-ORIG-GUID: uYNxkttsosE2exmudGioL6qY3ncGrKxg
X-Proofpoint-GUID: uYNxkttsosE2exmudGioL6qY3ncGrKxg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX9p9TSHPyQMxS
 n9qNQMf0Ukf6uocNtSA0OGLT2LKpzShpecYipCpDIvPY49aswX0y1klwMUhGH85kh0inBJZ4qt5
 h9TRQOszCT30X6quDrGmnf8hgdKP8XDFRcdYT/+z5bJI3iHZ892X
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b12a7a5 cx=c_pps
 a=4JO5m9ekTMKpZDxQk7dxtA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=QyXUC8HyAAAA:8 a=Pcbd9CCH39zeTXtsvFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX/YmRvyhGgVJF
 uzRaY7Rlwv7WX0v4Q0XATCbCJfBhPNP8EbvmgL2SxhtZCiuRlzr3U6wYImZSIIyJSsy1qt4uX+G
 s8GkKcQeW9Nwa+/IPqM/mC7CnrvYp6OeBZ18nvLENz1Nzv0Oy3ayb93FHIamlETaI75IsemC8rx
 E6WLAOXqvsOXPm/N/AdhfYvIDLgj3M55aqUc0BP61JzvRJc7WVErkjWczO2sVZBOqfD6ZjVH/Js
 g+0ASAi2t08y3WSqFSLY3+xSJu8z4Asb/qF9f4Q5XilzIvxCT8PJ4vVIY4ILzQuFPYRB+RT9qnV
 swGSzOifj2SXzXRwIBiLz3yfLnCidKU7qqqnuAuOLFrDsBRJhi7yMp9WbmmZokkk5QNUjAR+YVq
 pGvBka2BlaNZ+4VZKVu6j14keBp1wHsy2mgsHw0HlVz2Z9CUTqEUr4CFuGsKoqQ6yLXXGnPi3RJ
 lsu3wcO9dQ5Pczk7Lww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040046

On Thu, Dec 03, 2026 at 06:37:34PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 02, 2026 at 05:05:38PM +0000, Nuno Sá wrote:
> > The chip info is looked up by indexing the chip info table with the
> > driver data of the matched SPI device id, assuming spi_get_device_id()
> > always finds a match. That is not guaranteed, e.g. when the device is
> > bound through driver_override.
> > 
> > Store the part name in struct ad7793_chip_info, point the SPI device id
> > table entries to the chip info and get it with
> > spi_get_device_match_data(). This also prepares for the upcoming
> > firmware support, as the same chip info can then be provided by an OF
> > match table.
> 
> ...
> 
> > -	st->chip_info =
> > -		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
> > +	st->chip_info = spi_get_device_match_data(spi);
> > +	if (!st->chip_info)
> > +		return -ENODEV;
> 
> -ENODATA

Oh, is this now the agreed code for the above?

- Nuno Sá

> 
> ...
> 
> With the above being addressed,
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
