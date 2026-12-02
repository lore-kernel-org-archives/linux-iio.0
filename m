Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231193;
	b=qPlqvanTpHPQfBacIefJysu6ZEJG2ao5G+r/DOqxPi9w8rCD3OB4pGM0jt0RYw5WHLRw
	 ZWg0RAR7GQRPb9S7h6r87bHAu/CnxcQ9yL3DnggNCOBa7mL2picIA/1yZJfmD1WlqYOB7
	 bLXitUlFDxcrE/b/qjrCBSd5kYGnd+Nud9aYUHbDmnkh8LjafDWC26JTTvVRhj4IM8ZhL
	 /PYc2sxTtcCDicTL8zVR+BAt7OlDIKR7QKBWzWe1jhuklzSesE3nfnJeyXbZ05kFckkEF
	 hh7qc12pspqy/A9SDouG1VvKKNPNAkjulitQEcoxD1GBJ/puDd+b4gZXddvgXcQtIUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231193;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TvPZiN4KU8iqxUIYJP53HKhiEmyrZSjgPaxrhcV7J68=;
	b=hdgian/2YlP/dbOGWdk9VLJ13ilo0KTCF/2Tw5j6StqaiUB/DDelH/PTQcBTAI0HqSKY
	 UbUBfVNEm26VudcLX2KR0fCN13QXk6rcEHAMqiEeUhflJSPpG2L7PG09tZIYvh6CNZ2Xx
	 Ynz9g0KAQka8OQS7Q6/4eQI0idJVER1L9NGO/S6yPnbu57kupWhDZ49kHdx86tX5ByDBK
	 LpcSW+TpEAXNPbXs7Kd48KGVCO+d5eBoVx0U6kx0u8iPNaDHLcfocbAj7SyvfuQHGCWWP
	 9GWmVQVQ7UbLAR6r1XBNJAh4KaaYcJfVveQdNfVVg4P1qW03k/MuZ8qVLJywC2tC5DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=eoTImthz;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FB2AOJ6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AE2606A32F;
	Wed,  2 Dec 2026 17:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=eoTImthz;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FB2AOJ6j
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxnRA1554833;
	Wed, 2 Dec 2026 12:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=TvPZiN4KU8iqxUIYJP53HKhiEmyrZSjgPaxrhcV7J68=; b=eoTImth
	zIZrMnaU5BKS1wylwtOVR3VtTK6Qf6DaOas5SszljlwokrcAm0bOQBHveyQb9zOX
	IdBqhsBr5B0SX5lrU5CEQsFp+9b5zinMTj8LQKl/wnrZ/4QimgvmhFt/zvHGtVaK
	o/9GF8uwDmvO4ukvNIz4ktm5+g0fi3G9d5bKTaYgUNNgl8vNAdRYnFJ5SDpLbb8Q
	0FDbqu8NpZ8NRpI3V8KDxgZvlIXUeBsSPDX3YhnXp5TdPdqBlrvSzJWCtGWrgyz6
	1TNDtOsxUWQPlx4LsfNWSpZWb2DYGIXrc08wiscz+83zfQ5YL0y1pE5x8xWz6aRl
	hgrvAl9s/coLs/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=TvPZi
	N4KU8iqxUIYJP53HKhiEmyrZSjgPaxrhcV7J68=; b=FB2AOJ6joZlPOchmRMbnI
	KPDphNS+NvuanGfk22bOJjBAN2wi/lo7jmkSIwFScHYRAjKTYKyrOime3VIAhcu1
	7Kd7pfvC/wwbLQoO15yzgRgFiTJA4Ohgiy05H7CXApU3ki9lHXRu6HCOCdx2kwRm
	mkLhIE6SRPe2GSC3fOUThfSXu8DH93qTP5RM0BjhwFXaKsDWRNaWdpR8fI+nVfoX
	Geuzpq9KuNGIzFTQUbDLkB8NLXCD2RqgG7fsiO08kR7RL4ZLdhWkZoj5ZTwgoMn2
	W/t54s88FCO3Zj+2/g+NfmDQV1ZNrhSzoYcwCL0e3ZlUhbZRLLas3lq0lExEywhI
	A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011006.outbound.protection.outlook.com [40.93.194.6])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a3c8g-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:18 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmGwcVNjn9A/SJoUkAMbOT19i04z+/mw/id+fqXlscHTDnF+JcZx9yPg5jUmb22cE6zZiziARa0mcgZaWwrsQ4DK7wdpQuJxQQPXdGId+iAidlghtivFRFFhVVlqT/pn6bGwHOKepctOQWSOyuAhCkW2xYWH0HjWny96CKIybD0JdMaGoiD7k97cQLdlbQHb3uaFBy0huBBX4ZlxxaV5OS6LL3zSqqeGGK9nLsHkvytcJoAC0xU+aQ5bhcJiMssTN8/u67Y62PCDziQL+Xcq3U9kAwJytYknu7ULLr2UMyQcu0WmrNH9sIHaLZLh0mB2EGvvwfQjGNxkV2XA0Bkslg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TvPZiN4KU8iqxUIYJP53HKhiEmyrZSjgPaxrhcV7J68=;
 b=QIejcFG1MadewQzi4jATC+Agq8V9jRcGBxJX0nIyXxYDArgQETFaNI9bFtt8fEyUC4hoe03BrIyWzpqQb7dAn6vS8ihw5HRogQtrAv7SZOOUNAWOq+wMttPaxkMzgpMZWJRyAigbmG1Gv/8D5BQQ6LyzCglM+AHcyIgTKaIupYIecQSLF9J9uMMuRvrcvA+elSSua1rw/eEfEZ0qALwsxbYKfMx1B3A6XKN1aUssfIzaDaR6FOfZmT4odnKRSt1ZiAluhU19tl+msDUoZiJf+Up1Z1YbMx3H9NRcYkMW+OgWDGBfOI0SNMy63mKjPETmD5LoQul0Dmm28jSocUAbGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PR03MB7280.namprd03.prod.outlook.com (2603:10b6:8:12c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:06:10 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:09 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:38 +0000
Subject: [PATCH v2 06/11] iio: adc: ad7793: use spi_get_device_match_data()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-6-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=5484;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=rfLLOtdPwUpehwRXRUMbj3K6y84MPXW5l3pXsCTtbw4=;
 b=KwyCv/blsSBHEzSfZVAP9f/5j5SWCpQHnoTy98Xr+ddVApq4O3+k76BUjcksITp6INgP8pnpM
 KPH7jU/svWUBCcV+bNpVtYal4DGVIrGNDD+TXWRzW4l7+xy2zw4ear+
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: ZR1PEPF000077A1.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::433) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS0PR03MB7280:EE_
X-MS-Office365-Filtering-Correlation-Id: 15ce453d-1942-418f-e5bd-08df50968fcc
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 4kZf1FkRu9yU9vye9p6IU+HB1zxNeXNHzYt/rkac4LH78fHE98mZplK7hR8JGWlcth53moJs/DWiAwUMTuURbmFIWZyjO8179fSzsjURtW9OAwBYSkNX8YqehUYUkCKUJln/8TTbCoNMxKJd2qrTaeHc+7yHZXLsbuV1BGu4FDlI9BTSYsSdYYVa2yFpdQhRydWtETGeYO7nQE0lUI3i5TxJyl9u05SyewT7ME/LbfsGVPFGoo6t2FLEKiDoWO8iVujyq2dNUXiQpj2rvI91/HgAW7+HqLDN5DvbiajByR/hX+oQEN4AcbJiL5vv4vsNRD1Jg++O2bx4SMkYG/VP34TmRYE/myfeDi2fKi6dy+zEnyxsvDgMex5+tZw0lHm+mBQuEU+34OMIVJGeZQCBiyqmhlirMcRw65vSP86lGt/Q4+39wmlkTx6moJm+jJ/NTkk2LLp+0UrFvJ794n2gcVOrD6lG+d/pIlmyV9tZ9thv6vQ1p26jrviedM3RigRTV0GJRSNzwxAwJ/tjAVl255Id55roG7IiOa2wzGPk1qgbDTxc2SmcIzjY1fnwqqbUqeP4VH9M9XDY6A8d2LUPQ3198W7NeXMTl7IV0VP4OQav/KN1No1BchOlpo6hS24EqF9nQmvp3gCDJumJFgEunPjrOWe+orobEF5DmqtSQSE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Q09xSFBNeGNSeGRZTUFhd0ZuRmswZHorUEZ1MDJmaXpVK0R1cUhSblZEd052?=
 =?utf-8?B?Z0ptQkhldjc3elV6TnMySHZuUnNmc0tWSjFHMzBtVmYvSzVlaGU5R1lPaEF3?=
 =?utf-8?B?aHQxNXFQcTBmVTRhRWVTeENPazkwM3hyZUdNVC91OVJNUUhWYVAzc1hja2h0?=
 =?utf-8?B?bGhwQXFiaVFpeE0rdzg5a2ozYTI5QjkyU1duamhJOW1KVjlLcTc3UFRDNU1l?=
 =?utf-8?B?cytEL2FsVVpaRkhVMWtnTmhZaXpvVnJzRmRjT2w1U1NObGdGS3Y3Z1JaTVgw?=
 =?utf-8?B?cEtHOHJKSE5qMGxjS2htaWUxaitITFhFL0FMRlBKSU9qNzl0UTdJakE0L3Fl?=
 =?utf-8?B?T1J1aXBQRzlQRHBoeGpPamRwRFNOSVc5Q3dGWU53dHFiaWIyUHZZTE9VSDQr?=
 =?utf-8?B?YnlQdmVuZ1NvNFV3c0ptZmg5MURBSFNJZk0zb1h4UllpVUl3ZlFwd0RCWVgv?=
 =?utf-8?B?M2l1L29TTDFxd2c5Q1RnWmJPNlNHTXNBUE45OFRGU084VHg0QmhsZmRRMGIx?=
 =?utf-8?B?Qy82S1JZQWtlSzRyVHppTmV4dGcxWk9EQ1Y5T0s0TXZkS3dsNTE2THJOVTc5?=
 =?utf-8?B?TC9DbVNYZnQwaFBMRWNrUVEveHpqQnRxWE5aNVFxMkViRFQ0YWlaak10RHo2?=
 =?utf-8?B?RXhpMFBZby9EQ2JXNHJSMFdkVXp5N011aURPenByNWR5dkVvVnhkek5nUXRN?=
 =?utf-8?B?akxDZkM5VEZqbUdhMjl4OWNlVzlKNzlYQUwwME13alJGQ3hxWWZKT0ZkSnFt?=
 =?utf-8?B?REk2YXVmZjJiVjR5Tm1LaUNqNXFHbFA3YnRYazk4NXZUMU9DZ1kvWDRuYThy?=
 =?utf-8?B?RkZtV0NIYjZiWVpMRUpNV1dibUppZ1p6Y1V5Y2NnbTVwZjNiN0ljT2FnRm1G?=
 =?utf-8?B?MDVmSmZzYWhsQlJFa1A4b0VUU3ZkSjM1eUZVS2JQZ1VFaXNtM01tNkl3V2Ux?=
 =?utf-8?B?TmNNUVdaalFucE90aXF2L25jK1B1OFRzc2RDcHVOSU1xWitoazU3ZHg2SFk2?=
 =?utf-8?B?cG1SVzAvY3h6ZHFwYm53bFN6TFo1QVlVTUNTYVFiUTJNSktLQjdGN3VVeHEw?=
 =?utf-8?B?S2RpKzZQRE9ucXo3eWJsM1JnQU04SkRMRXhZYlkxUVo1ZTBCQldBSkRaWjZV?=
 =?utf-8?B?VTBPaExuQ2tzcDZHV01uSnFtTFFSWnF1eHpySXZIdWRIY3E4a3Z4WDh2Mmg1?=
 =?utf-8?B?VWN4VGtabmt2WUFIbUJVUmVqd3lsa2xpZGUvZnJnVmNOM2RDa3MzdVkrQmRp?=
 =?utf-8?B?VWsyOTNrbDA4OElBK3owMWtKdXVUQkl4RmNjN25qMFNXMkRROGdxeDUwM0Rl?=
 =?utf-8?B?UUkwNUpnRE5zSmlJTmpQYTd5WkxwVWxrQVFPUktrM2ZGa283b21VbFUwUFQ1?=
 =?utf-8?B?d2VRdHVJUGZBVko3WUd3a1dQbVlIaWZ1c2lKN2VWb0kzQ2hoR3Nsa2c5QXht?=
 =?utf-8?B?bERrbWkxSHA5RjR1YUJFMzEwbEQ3b1BYa1NSTnkwbHNaUmhvZTdxTkhDN0lz?=
 =?utf-8?B?N3JOQk5RYXJ3TGhzZm91QzNBUGdTdjB2SWFKZU5EQkUyYXZmSnZJRXd4NU1F?=
 =?utf-8?B?UlM1Qlp2Q0VYcVI2RHZrbnNvSGxzdWkyY3JDaHJtd212NkdCNXNGWTNXR0p2?=
 =?utf-8?B?SWFvUU5aTE1KREprdHVoWjExaGtTcjFQdktGVXRrQ2NHRm1IcHdrVk50U3M5?=
 =?utf-8?B?Nk1yQ09VeWoxbU0yOGZFNTFuU0pjam5YMnhiSkFnZjRDcUJOdlJma0QxMTM1?=
 =?utf-8?B?NlFnUGUrUGV1Tng2Q0xoa1l0UGZwQnRYVnhUalJYZUVuYWJJMmtZUUNNQmda?=
 =?utf-8?B?MzRrQjh5UE56Q2pET01oRno2RUptTlFMdlNTMDc0cWhhYlpRaytBMGJTSCt4?=
 =?utf-8?B?M21OTXh1UmkrOEdPZWxwVzJsRmRUa04ydFFrQklPTHN3blFDTWxXZXZ1bWln?=
 =?utf-8?B?SWRJaHNFQ2Z5UU94SGd1ZEIyOGVlSUYvRHNaUWxQQXNXZ2wrTEdvYndyci9r?=
 =?utf-8?B?blFZOTRFSDNiZ0xrclNKSUxXVVFZb2QzM2dQUzZvdjc0TUQvNWVpemhydzRn?=
 =?utf-8?B?L3NTWURpMHVNb0NIM0pVR0t6SlhmTlg5U1VIVU9QRjJHNkNmOGZxOHgxTm40?=
 =?utf-8?B?SDdKcWpWQ3h4OU5ESjJSNy9MQ1JSY3dUWkRObUNjY0VkMTc1MlFlSW5ITjRv?=
 =?utf-8?B?cWtCODl2TTRDd2JJZ2o3bEduc2REZzZwQnZqRC9XMU9uRjBFSEFzNWpydlNl?=
 =?utf-8?B?a3VBRTBZOUFud0ZCQ0J4em9BTHA1TjNRWTBuRXpBMnFrV0djNmhVbU40S3ha?=
 =?utf-8?B?cEhiWGNSbWhpT1FwOTVhSE9GdHpnbm9oZlNXcU1UU1ErVzhBd3d4UT09?=
X-Exchange-RoutingPolicyChecked:
	JTlMn5t63mW0YZbAPkBrX9WQEwm+Ziny8mbfUdPKvSsqYOfA7sE5g41AL8Gj657XQQp0jopCbeEjOa9M6LsFzYsNYB8wJEA8wuJQ0E6W6CjwIKG7CHxxEMVGcLQDF+8Xszj50wBCUsIrFcRbmAtqjNQnd5d/fpBQJts56lJydPCAhs7ryRDprHkwLp9EB+MQs8/BuQakhXx7pcjjMl2Chrvsvi0HGLPHW+iKIr+7uQztJlHXqZ5ocgBmKZ97dCHmn/kYsFuOalPLC1emFFjlyOcdOTV8Hy1jXWUSccB0r1m24xISsyYvtVtmY7QvwnXm/LRejzTzlGgG65yCtc8D2Q==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15ce453d-1942-418f-e5bd-08df50968fcc
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:09.8958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QQaoVkWi1Nh3062vhaalyQ9fUU/E1uAL9vc9Alzz1VbT0rpmYq4l2rMgs6x3IsfLGXevBfQIf4zWM44Kh7AHZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7280
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b10500a cx=c_pps
 a=rfO4B3dVWuFwsna5lJbweg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=gAnH3GRIAAAA:8 a=AwgszGiu4DUZJxtr1TQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX6mM2f9/V1I9a
 ReXIEfSMfETV0K6LtMXKwjCwT/HBfvu4VA2xqIdZhkWYB7zDGnGG+glfO3CjhHN8W5bGAQAI1Ik
 k8AQIJ4h0LXKbQsJY5mAZjcUqBXu1q+KEGv0H0/840ifhAa+qsrhNHhjXEPLtHvtyIo/BPcKUct
 6qcsotetDfW/LPyaM7/wfQH8MQIScmMJCNak7yaih19Fg1aOR7FsnjbOaOHDvay4+luW5dF1rUJ
 rhUMXMs2Q6exNYX8A0yj4WW2a+asH+skbJMTuP0ITDzGMjmp+xzGFUvcnmE9Qd984LDXrykEi1C
 wcnwIBnatiBKPy576Zy7mejnzPWqzTsul3PxAudoq1mrUmqAdnubk9baFeynAhz9Cau59K+HVB0
 85f/KV9Dnqp04wH/wDdLGb4ulOKB1JGuUA/iev4l/h6x+EuuNo97NYOicrbVNSgBPNHvLfFOVDE
 E1i/X2ddk5gyyIlsy2g==
X-Proofpoint-ORIG-GUID: ZdGXl9HHr7kDzQ0jdwNcVA-UN_l3a0gt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXzxgkTMLyenkM
 9R+174JpQzdtPbp141sD1ZPV4HYWtcyhNqu3JO0J92asGT+8DbmH58MyrNSXdXjz+rLOjL6cXmv
 kBeiQ0rjcRrf78FWVMa8W1sMGR/l/wJnxBMYlqPJ4a+e3OsK0fZn
X-Proofpoint-GUID: ZdGXl9HHr7kDzQ0jdwNcVA-UN_l3a0gt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020068

The chip info is looked up by indexing the chip info table with the
driver data of the matched SPI device id, assuming spi_get_device_id()
always finds a match. That is not guaranteed, e.g. when the device is
bound through driver_override.

Store the part name in struct ad7793_chip_info, point the SPI device id
table entries to the chip info and get it with
spi_get_device_match_data(). This also prepares for the upcoming
firmware support, as the same chip info can then be provided by an OF
match table.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 937c8b09ad45..6a8f7212b6fd 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -141,6 +141,7 @@
 #define AD7793_FLAG_HAS_BUFFER		BIT(5)
 
 struct ad7793_chip_info {
+	const char *name;
 	unsigned int id;
 	const struct iio_chan_spec *channels;
 	unsigned int num_channels;
@@ -676,6 +677,7 @@ static DECLARE_AD7799_CHANNELS(ad7799, 24, 32);
 
 static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 	[ID_AD7785] = {
+		.name = "ad7785",
 		.id = AD7785_ID,
 		.channels = ad7785_channels,
 		.num_channels = ARRAY_SIZE(ad7785_channels),
@@ -689,6 +691,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7792] = {
+		.name = "ad7792",
 		.id = AD7792_ID,
 		.channels = ad7792_channels,
 		.num_channels = ARRAY_SIZE(ad7792_channels),
@@ -702,6 +705,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7793] = {
+		.name = "ad7793",
 		.id = AD7793_ID,
 		.channels = ad7793_channels,
 		.num_channels = ARRAY_SIZE(ad7793_channels),
@@ -715,6 +719,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7794] = {
+		.name = "ad7794",
 		.id = AD7794_ID,
 		.channels = ad7794_channels,
 		.num_channels = ARRAY_SIZE(ad7794_channels),
@@ -728,6 +733,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7795] = {
+		.name = "ad7795",
 		.id = AD7795_ID,
 		.channels = ad7795_channels,
 		.num_channels = ARRAY_SIZE(ad7795_channels),
@@ -741,6 +747,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7796] = {
+		.name = "ad7796",
 		.id = AD7796_ID,
 		.channels = ad7796_channels,
 		.num_channels = ARRAY_SIZE(ad7796_channels),
@@ -749,6 +756,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7797] = {
+		.name = "ad7797",
 		.id = AD7797_ID,
 		.channels = ad7797_channels,
 		.num_channels = ARRAY_SIZE(ad7797_channels),
@@ -757,6 +765,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7798] = {
+		.name = "ad7798",
 		.id = AD7798_ID,
 		.channels = ad7798_channels,
 		.num_channels = ARRAY_SIZE(ad7798_channels),
@@ -766,6 +775,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7799] = {
+		.name = "ad7799",
 		.id = AD7799_ID,
 		.channels = ad7799_channels,
 		.num_channels = ARRAY_SIZE(ad7799_channels),
@@ -810,10 +820,11 @@ static int ad7793_probe(struct spi_device *spi)
 		vref_mv = 1170; /* Built-in ref */
 	}
 
-	st->chip_info =
-		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
+	st->chip_info = spi_get_device_match_data(spi);
+	if (!st->chip_info)
+		return -ENODEV;
 
-	indio_dev->name = spi_get_device_id(spi)->name;
+	indio_dev->name = st->chip_info->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->chip_info->channels;
 	indio_dev->num_channels = st->chip_info->num_channels;
@@ -831,15 +842,15 @@ static int ad7793_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ad7793_id[] = {
-	{ .name = "ad7785", .driver_data = ID_AD7785 },
-	{ .name = "ad7792", .driver_data = ID_AD7792 },
-	{ .name = "ad7793", .driver_data = ID_AD7793 },
-	{ .name = "ad7794", .driver_data = ID_AD7794 },
-	{ .name = "ad7795", .driver_data = ID_AD7795 },
-	{ .name = "ad7796", .driver_data = ID_AD7796 },
-	{ .name = "ad7797", .driver_data = ID_AD7797 },
-	{ .name = "ad7798", .driver_data = ID_AD7798 },
-	{ .name = "ad7799", .driver_data = ID_AD7799 },
+	{ .name = "ad7785", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7785] },
+	{ .name = "ad7792", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7792] },
+	{ .name = "ad7793", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7793] },
+	{ .name = "ad7794", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7794] },
+	{ .name = "ad7795", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7795] },
+	{ .name = "ad7796", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7796] },
+	{ .name = "ad7797", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7797] },
+	{ .name = "ad7798", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7798] },
+	{ .name = "ad7799", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7799] },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad7793_id);

-- 
2.56.0

