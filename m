Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008264;
	b=S9rKd/s4hRceQ5sg35lt9YdQmhdtxWYN6l1cCYES67FR77hv299aOPiCyT07Zg6EUp5p
	 1NdZGm9iuSXdlasZZxwN/SfQp7N+hxPIp7XprwPg1ouf0gH9QQ8C/mdzvt3L0eCXTNH/P
	 sUHLlPsedgChPB4k+zMv2s8aXMW+bc9gUVGxive46QsPM6yKb+AVPT+GBZYdinddecEKU
	 OvTYQ21BMAKhCKIEQ824eSplo1/1YnHWt8lvlevD+dJTmFAzwh8H23ZIKTDfq5d5lBrLj
	 yEHv5tgql+Y6cbdMynQRof14YATXSc1pU5aG0lIXH2/8W1V9BFY8lO2d9B0sGrx7KzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008264;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n3lJzYC0zUk57Fkqqz3C8xql4yf58g+6j6+/bX2bmU4=;
	b=XwaQfpSRqPlvt8Oh/gLXo9Txt6LTJBS19RJ34hc2ApKfYu/tGaOvZI3Amq0rT1NS34Bf
	 ZbgFjGVB94BrnkIbiulwuIFIj040XLa2KmkhE0wAJ9KXX8/8vceuWffaA+KXGEmLYmtN1
	 BxN0fhThxqkCVcYlldA4futAcgHkiZZZiWTy5cjXuLkf3EpglYd+tWaUNHy2mac8WFpSR
	 JkT99BJ9N+sM3erFrXV2/ZXsLRg1Si29fqI0J5uy0BYYjLFZy8dYV58CWVOZJxbHQHrLa
	 GCRpdz9vsZ8czK91NFbrjprVyHr1FDphiiBpdmF4fooU2TPD/VRe9iAQ4y1kVG/OzCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gBXGlbp+;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w4HvKO8n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CA0606A329;
	Fri, 11 Dec 2026 16:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CA0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=gBXGlbp+;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w4HvKO8n
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuioL1358349;
	Fri, 11 Dec 2026 11:57:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=n3lJzYC0zUk57Fkqqz3C8xql4yf58g+6j6+/bX2bmU4=; b=gBXGlbp
	++SBHIt2gYZXoB0e84SmQBfUdRrAc9eHdod4rPsPPNqq/tT5y4l8xc6QstThIKyF
	3lXsgck4lEB2YzxSiJrnNqE3qumb1bgAkV7K0Rx8qL+PERw0nbr/tVtECTFDV+97
	boTkeyUYauWve8K1j3GiJMOFOUB7c8mRNBUhrTeIToOZbUMgsGXwW3aKbw93cnzj
	MUS513ge+pqyn9wvtvF9xqb29Q0OPn19Xq7h8kdjO+v/WqRhNm5/sEgs2Aj+kb9m
	Inu9VUJ4n8GmRMe0hTchSPF0klGeQLohgZRr80cQ1NarPXnKZ6rIeDY8q8hlEd1B
	N7BusmhAdt3fVlg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=n3lJz
	YC0zUk57Fkqqz3C8xql4yf58g+6j6+/bX2bmU4=; b=w4HvKO8njOsVlMbp0yyzK
	hxy03cLXY8uKZoUENbDauOBqxaWU36jW47WmpeNGAYR+yvvqTFVrNXs58XIDrCQm
	nFPilmTjFLVPQU0BLdQgaKcQ2F5T78ZKAOfWQo5t/4DQPpC5znJ9dRqP9sAfVJEE
	PyJ5Z731lgnMMP3IAJlvmvZ7/SKOvMOyGx7s2fyOl/BZSZOb+3pz3eeUGCEJ7flE
	UbGjdJOsOES4A4frkimiTZ2RgzJ/R0s3xY4xyWJc8XoVM8omlmed7fwGIObChWcr
	a7NQ6/SlJg9gXXJGG5RqCqNBzrUIS+V01laSXnyan7DtgsnETzIJM6GRMiPWWXyP
	Q==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012061.outbound.protection.outlook.com [40.107.209.61])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg91qju3g-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:57:40 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDOSiK3KjQ5qWIg6WFKWC7djqKCLOOUueIbZj3aAsasU6+UaFEiGl1M2JNUTFOxntJax6SwrB4TaFlgfWf4h9rB8TOqWUNKlCl/9YoQHG/FRpVALTNxoGYqEP4lv0PYg/Z50t2y3BWBgtihb6MyB7tS4enAT9wcyYSjNf09wwa1ll7V9PT6jIT8qkxSZh2RW4jjfEgy06qctQ6uJ4gQAwGMxlFoLztHQycylp1CUoZRDb8kl6OSgaIv9Bi2/qj/gMOrN8/jfQgWv+Me7cfQuDmvGKuDPaR5eojtPEugLkWdp0qbUugd6Tv0Xl5yz6ylJE3GQ+bAzT4U4St07kvGfyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n3lJzYC0zUk57Fkqqz3C8xql4yf58g+6j6+/bX2bmU4=;
 b=IxjgB0h0YFDbQJAJ0GUJRb5XRNqXpf0oDih69VOl4Dv9j6bII7zMLKA0D4G8mi3DqoaGj4vEd3ZV8GNXbaEfSzJaLn0hK1W0f6eUBs4MnKyFlqdptvK9PB3+CjWTDJemO0+bbZSVAQVaNKUB1iJIKpCqKKwlYRuXgv+w81BKKk0G4zSx5obfDqbUu+dc7ysr7+ZuZF0K/5Z8DwbWNpOvPPkyVky74s/shxtQ2Fz7TbjqvzpQLPTHpONZDzQzpLEbhD2ziPjD4UV9zdMOCnie/CaMRccrGD9akbcHeXvgrQFxSrE7GF8GuvZqkTo8hq074IAA/1UXLKaBhEpgzq8fBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA6PR03MB7805.namprd03.prod.outlook.com (2603:10b6:806:42f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:57:38 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:57:37 +0000
Date: Fri, 11 Dec 2026 16:57:33 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Anshul Dalal <anshulusr@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Nikhil Gautam <nikhilgtr@gmail.com>,
        linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 07/12] iio: dac: mcp4821: Use spi_write_then_read() for DMA-safe SPI writes
Message-ID: <20261211165733.5eb4b974d0c8327c@analog.com>
In-Reply-To: <20261211153035.4095032-8-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-8-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA2P292CA0013.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:1::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA6PR03MB7805:EE_
X-MS-Office365-Filtering-Correlation-Id: 8840cd0f-b25f-4614-bf8a-08df57a7dc36
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261022113327099003|261021133027099003|261022075727099003|261022115727099003|261026121527099003|261026135527099003|261102123227099003|261021130227099003|261021135927099003|261026130827099003|261022105027099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
 z8rBizIJdOxUIAXx4+QOZ5Up9RRIXHRmD/4FiZOLkMQ6ynghAB1sGboIR8bxebFz4mWPs2blTiGlZR/R7X7TpDoQxdcXM1kyUY9aEz9EI8f9te7k1mNDySt/ZbuRamsa1il6jP8AVsER3CNx6DjMQy6vv/2jcIkLl0AEmmyUwgs144rmB8Qm8mDej1bxmwXB4iE7YSN6RPbQW3rziGfFZiGIbcg6Wh4FDHf8SRcLgPKoqtZ9M0mrgu7X8Aew/cmZj8Ht7aiU05lchKo7ZqmPcEk4c7JNEqfzRhwopAf2QxGW1R0dWmD7YRkTinL4IEezpjVKjAdhuekaET7Y2/gwPPdE79c4vxeoROLTvAdQ3kgbIWKY3PBq5ztkqFMGv637nVK8yQZbT6sTPRZFEy8fhpNefah29Fc7TD27yT36Qj0bRVFDZJtv0ru4tC/+gJo5wW2/le+WiBLODR+BtTLI7qujwhoZVlirNdHn9+TIjPpmmg3hADCRNET/nvxOjHh6fVDRp1GoCbyeCB5Xgk4EAUKHTMMZP4meLM8l8XOvGfrUssXE/YbQdMHVJERj4qlPqBE/yY4+SwmYuoRoGTSpS3hC2ojZCH9spZm25yDLr28=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022113327099003)(261021133027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026135527099003)(261102123227099003)(261021130227099003)(261021135927099003)(261026130827099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Ui8yVlNyZyttbXJHbHdCRkRieUVPSnQ1T2FvUXY3c1FRcENkYnN5d3pWZnZO?=
 =?utf-8?B?eUNYeVVwNDFFc2NTUXpyQVZIRlZRUzZVQ3dINlBObDh4UlBQYnFpNkM0UG5m?=
 =?utf-8?B?dmxNMnVsYStWR1VVdTNqeW8yMTBjVGRvZmhmdkdxTGFheWZmVmxNZmlOc1RF?=
 =?utf-8?B?NUtPQndXZmgyNmVadWVWZmpGcmw3Z3VlSytkSUd2citJNFNkMHZmazZ6ZkZm?=
 =?utf-8?B?V214dVVtNGdEK3NxcHFxNlZYd2wzUTZmN2dlWVJyNHI4S2RPNnZJVlB1SzNk?=
 =?utf-8?B?NVR5N3plRkhyYk5BeUJ4bFY2UnpwRWRZZTJKNk8xOXNhWGY0S0tjZlEyYU53?=
 =?utf-8?B?UHB0VWxhQnBraC92L05QSmEvM1J6elRyeDUycFJ3bVFBdEEwS0ZEeDd3QWw0?=
 =?utf-8?B?dXhiMFpneHdBMkhrUnh1Um5CbkJ5T0pKaStoUGJVcWQzeTFuU2JNVGRCSklP?=
 =?utf-8?B?a0p6SzVERkNQKzdUTEZSQ1hteXhzMjd0OURtSEMzUElGeGtad29VR0srd0N1?=
 =?utf-8?B?M0hHMzZ1bmpCZkJ0dkpSMGhNQkt5NUthZFExaVkvV1RoREFYeVkvdmk3cHVF?=
 =?utf-8?B?NzhuOStrS0JUNmlNUDhGYndaYUZUWmlaRmNuUGdZU2kzU1BUeVQrc3VjZlN5?=
 =?utf-8?B?UW9JN2VkNzZlYitDbTBaVWE5QmFpZGZTN2tGSDQyT2luQzlEbVBjVlI3cWth?=
 =?utf-8?B?SU1zRk5uS3ZVRkVyNmhhNEpyUXB0UG1kVUlUaktQVVVEYTFsb1I4alNVYll6?=
 =?utf-8?B?a0pZdmprVlpIc3RCSSs1Z0hJM3VtemQ0SWwvTHVnVzA1eVN2Z1k3b3R4R2hH?=
 =?utf-8?B?TUtUYU1iM0xmdUJtVkNBOHRkOTJmcEtKeFpJT1lxd0hNY2FwZEdvR2VlYVJL?=
 =?utf-8?B?SWZHMWNWbXdSTGJFb21VWDRHR2VYQzd0R2E1TDQycGpKMDd0MzB2RU1uTUo2?=
 =?utf-8?B?bVYvQlcrNUNLUVBGckNaTHBOU0ZlZ2haZE9MV2phcHFLS3VpZEo4YmxIQUYv?=
 =?utf-8?B?ZDN3WUhDQmN3SjdWdUpKdWJtUFlrV3R6Q2haWjk3Zk15NWtZZUlHRDU3OHB6?=
 =?utf-8?B?RUJTajVETXV1d0k3dU1PYWdmbzBkRTlJeURERnZrZGV0cC92bTlHMFhtTVlj?=
 =?utf-8?B?ajM1T0xqQnZmNlBOa09IRnNIVjZVMEExTTlLSzI3ZU9oNVB5SCttaDI3cS9D?=
 =?utf-8?B?T0NPdFlrS2xQTGg3RnNVQk02c1dnQ3IwL1ZFOTdBYWlWMmU1eTcxdDd2Yy9p?=
 =?utf-8?B?c0FMUTlXenBzYWUrbmNBWEFFcEJuR1ZsMnpvb1lKNGpwVGxwa1h4SXNRUnY1?=
 =?utf-8?B?bktjR2phL1hOZFZFVFB1OEUrSWF3cnY4MWFHZGVJWjVkWFRueWtteEpFWWM4?=
 =?utf-8?B?TEZZOE4raUVMa0gzbVgxckwzWEljd2VJTStaakRHUFZaTVFuN0dKakl1SXpP?=
 =?utf-8?B?eTBKeXhZMUwwcDFUL2hsTGh2M1hNam9jTFAxa0pkZEhYRGordGpIS2VzMEpj?=
 =?utf-8?B?K0Z2bm1ROEJDWEg1NVQrbFZqc0pBanozWE85MXlQaklIN1E4UVFscE1oRm0z?=
 =?utf-8?B?V3p0ZVkxaUJnTnh2dXYyZndvRWhWdzcyYzhVVEdYL0srR3FaQVg3bHhSK08y?=
 =?utf-8?B?OVJKRWIrVFdVQks2dkJ0ZHNRVmx1N2tGaVJRT09UVTRUTmtjRWJEdWlqM0N3?=
 =?utf-8?B?WmdpQWI2SXMvZnJRNGRxOHFVK2l3OENNTWlkR09zU3Y1aFhPNjhxc2RJTlZu?=
 =?utf-8?B?VHlteWx4aWlNVUUyREZTMXNPV1FJdGNEU1I4Mm4wNEY0akNHRk9nZ21pK05w?=
 =?utf-8?B?Ny8zUkxoUU9xMW50ZG11UVJjOVdxTC9EMEM4bTNaTlBlL3hIdjJWcy8zTUtn?=
 =?utf-8?B?c2tIakM1aE5tNVhlZVhJaU42aHJJVDAvWk5NL05SM3VCaG5tdVZqNTBJK2Vx?=
 =?utf-8?B?WEVPN2JVczhYMG4rNDN4aGhtdTc3Z3o5QVdWRDZEWGpEMmt4ejZ2VVhxK0FC?=
 =?utf-8?B?dUxJTEQ3d3ZIc3hYdXlQWmN0L3RXaEkyb3Q2MW04ZGFsdzJNbkVZVXhXV0tR?=
 =?utf-8?B?WHp5bTVLTnlzL3Z2bkpRcWJyNmx1b0xJeGVLVzZJbnBUSmFoRFoyUlIxeUw5?=
 =?utf-8?B?bGdrMzJyclBNOVlBYW54RHBRV0JPMU5jSjJXWlZ0Nmg5eG04ellIU3drYXRq?=
 =?utf-8?B?MWIrK3NUTm1WUUZtb0tvWWtpR0FBckU4eG55UGtSajUxL2plK0h3WWw2SWdD?=
 =?utf-8?B?ZmkwdDFHeU85YWdGV3dQTHY4TmhsejdCU2tHTnhPNlcvYmxZcjBEWkkyOUhl?=
 =?utf-8?B?YXc4U0xiUmRzNGIrb2llRVhtZjF6NlI5VWlFdEVCSEU2UDRVcDJQdz09?=
X-Exchange-RoutingPolicyChecked:
	bVyIfvwu9yn4EAz54mUQWa05LMOH4MaBJeaCn3rALiu0GhfJxFbioQuj480T9gZPmPYZm2ELvj7TUmV9Z1UY7SZqES1Sto9r1TE0NV4FA0mfDg/jYbkQqtFg6+3D94sUM1QTzY9KF0praKQOB3kf6wTY9XO3EbGdfloIe5xgSXg8xOLz/HnrZDyBq1aSvH0br/dxbdvknlZieH6vA/VeFhyeJoRDA7gH/bSBZ/bO0wH6Co5BY7GM7ZHTXCF8/qqaI/z55nvaTqXgrbwmfM+RIYwhyDTHVcHZiZgvgdxsq2eW+Pjqqxt9O/b5ptjL4zSiWgdinY96g4VpBXRlXarf3w==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8840cd0f-b25f-4614-bf8a-08df57a7dc36
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:57:37.6502
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: baRJX52ngHu85/YUfCIeT8vul9LXJinzoIbpMXRX2JCozfX+Pw8sTjx4vtsWNpPu1HrQcE27FFc3f65zYmNO8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7805
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX/jNdR/sDVjOr
 OTECV2Q8JFsxEVzt2TiKMVH84t4VOUdlcpbm4PS1ZqpnK8PaUnmDkfpldTniUjau6woqkpkamRV
 Bita9xMFf+FRYDNL0R/SHvBldn9lPJzSMIi+UzUCtX86HJbSUCEh5iqs/SmRhWbUkwmlOWAJDPh
 eMr+thjsAQfpUVI88PxeEkQTg4M/fgvwDqOm6g00g5M+CD47rHoXNzIVg8zsVr5+15+78d6m+kT
 Ley6xgc2fE5Ur1q2WqnUKoFlBZGv5eRzQzDlqHp8YJupA6Rgm+utwJ1uKFlDiNRdUeMHqUfW57w
 ECGpUFVUX6EGajiRXj78049329Dy65eKt4eky4zJvMpbLizEZyt5jefqzf9n9eRl0OSZtZ1PzEm
 BmHz1TgfONj6n2VAvUVmPaZeFdbrRTFTbqA1Cx/CDht5wwZS1NEq0TGVE3Y900RbMg/CPktvq6g
 //E76OeTbB9BJLUrBnQ==
X-Authority-Analysis: v=2.4 cv=HIxWhYtv c=1 sm=1 tr=0 ts=6b1c2b84 cx=c_pps
 a=RA+XJ41QLaSqwPGKFjpXOA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=6CSYij_lUqP65pDnNRYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX1aO4wIbd+Sfz
 30ejHB4wdEUskikCceZI8L5BubfIZrmVV5t08T3lJXnollIbKfayesS4t/gQsNz0lJmtbmN7OVy
 tjgIo66j7XoY4uJVBLSQarJIFtZMjZxGuSWfquQP0hel0jPfZeAL
X-Proofpoint-GUID: n95Ep_Mqv26vFUe5EOLFVpPDW8xq34i8
X-Proofpoint-ORIG-GUID: n95Ep_Mqv26vFUe5EOLFVpPDW8xq34i8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:21 +0000, Lee Jones wrote:
> mcp4821_write_raw() passes a stack-allocated __be16 buffer directly to
> spi_write(), which requires a DMA-safe buffer.
>
> Use spi_write_then_read() with a zero-length read instead so the SPI
> core copies the 2-byte transfer through its DMA-safe bounce buffer.
>
> Fixes: cdf3ecb0d8d0 ("iio: dac: driver for MCP4821")
> Closes: https://sashiko.dev/#/bug/linux-a9e53594-83cd-4fd0-9d21-f7f058cbec66
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/dac/mcp4821.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/iio/dac/mcp4821.c b/drivers/iio/dac/mcp4821.c
> index 59defb1b5e62..300f574e18c0 100644
> --- a/drivers/iio/dac/mcp4821.c
> +++ b/drivers/iio/dac/mcp4821.c
> @@ -192,7 +192,8 @@ static int mcp4821_write_raw(struct iio_dev *indio_dev,
>  			write_val |= MCP4821_GAIN_ENABLE;
>  
>  		write_buffer = cpu_to_be16(write_val);
> -		ret = spi_write(state->spi, &write_buffer, sizeof(write_buffer));
> +		ret = spi_write_then_read(state->spi, &write_buffer,
> +					  sizeof(write_buffer), NULL, 0);
>  		if (ret) {
>  			dev_err(&state->spi->dev, "Failed to write to device: %d", ret);
>  			return ret;
> -- 
> 2.56.1.987.g2ec0ab4260-goog

