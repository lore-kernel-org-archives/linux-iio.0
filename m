Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060318;
	b=nYUwLye/vmLZDjHzitZE1ujBvrvwBIDxx6883Wmmhf/nl2d4BXHE4b4FEVQivGakHkWb
	 OsYxBt+Q10IujCmBrI5Qwpzk+2Y3RUrJ0ptDCCh8i1APiZTHie0BRUm75wtw0qFBUQnTt
	 R1su+bJv/TCF9UlukIxarqSvznJu0D7igYkkhLtdtIumOIV58uyWn5eK5qlL0SKuLHJfi
	 ONJjvejJp6C5Uhql1ghofEqpffKMyROG50wOtzLWYX0J9qysm7uquGMQ/nkr2SSmpwfaQ
	 xky9zV0pohUfftR1RvapUirOxYqop7G0D7iews8D0XgUARzORMrjxPbSWHm4YqMGI3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060318;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j65QvCLRNaQJVq1flvJw0PKOtK0bAviWbxXHj9DM0+E=;
	b=UDfi+gE49lb1WClmyjEmjuVoopxvQ6HwG7+YGakl1Ey+Cct9iyBwnOeUq9TUnQyFlRU4
	 MN60klrVnKvRBkvpRpdw5zu2+gTjL0RWrn8Qoc3sCM6GxPQHqDMFclqB6HrVNKvnXy1OA
	 AXlsccqgnCiQTfrLFMcSroTjAj26smcM/70cF9aD91HUwBCgwxoKSEBqYt40NGk5U0N9j
	 /yoeLaHFcKXMXYjGyopMmANEvWZo269NBIrQzG9DYvWQrtqKJN8SeNJq45/0uTZ7SmBkG
	 xfNqpazDv/9KSG6ocxtTfFh45aKCAlbYguIQOSe/qM0LWo6WKhUnC+MfCVyztpJMV0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QwNu63eZ;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=eFZNrcjf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE15606A329;
	Mon, 30 Nov 2026 17:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE15606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QwNu63eZ;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=eFZNrcjf
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFj3623730925;
	Mon, 30 Nov 2026 12:38:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=j65QvCLRNaQJVq1flvJw0PKOtK0bAviWbxXHj9DM0+E=; b=QwNu63e
	ZJmUuYNyLZynyp+0F1YQoLNeZxFpDoiHgK/9urYBmjnStXDVmmSobPg+DUmWAkhV
	fGBuzlvJIg5XzXpMWDktQ1fbE6ly3w2PngzIU9knfxckJazJyxr5jZS6gNcsBEQk
	7ZlEc8jwausjdB9KPfpa7zJXt7Z2U30gcc/dP5Xk9C8ZmLUV56jxvZSyFZmeyzVy
	OsLLj9HXWj4+bjNULMxhrTWkASzjbWzGFE9ag557xURuQ2o8nd8LlgWHD3lT+/WZ
	TupIXbzibs/YYMhAmMYiG3IT9f0xyvSaz+OxbJeupwPZwTQyKX6p0RzlGl2+lDwn
	OaRdmOzeQQgz+Mg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=j65Qv
	CLRNaQJVq1flvJw0PKOtK0bAviWbxXHj9DM0+E=; b=eFZNrcjfF1cbpxByGx8X1
	2Npq2VZf3eNu31OvMfsI53MIFSSGtL58WsrithTjEMnwVzpoHtnNXzMY4SbJQZ0d
	accAoqTIDxoe3lqsZsp/9S/uPRpicz8VsF6JiiwlH5u2Z0e/UpPQyQRn7pKUjPVr
	5sWXEQ8hb4ZDaUuTzIrKQ5JLa09/y6m4IWCpNPSJoIba3/k7moC7L5pNt364ZNaH
	zWe/43iOl73i4oQsLyonycdZmc+SUgVx6lrKJ7u0zzPatEaSIz2gYZ9ov3P+Gn9i
	PyFbSubJ8imUZXCOyBKIEsfoY8+iwAWpCGOc1yeB3DTpSFsSNg05XllMF8ETGcpr
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011012.outbound.protection.outlook.com [52.101.57.12])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j7skdsqct-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:21 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agMkEcPCXWoDmQA1cncVni+g73uGWyvqXJhoaKj/Oz/pXAjOtcNWbPm9zaCzkaTrer41aFJOQWVYWwDWsRxbKNWKy22gDTMu+DS1K01txuNyvcA9r1AQuY5QJQZbDZICDkRa6I9s4dlnQqRi2mOAQJevJsX2O5mh5RAK1bhp0EomIYGlU+YA399aHeJvtru8a337q7FvxTg0HQmKMSpBBE2FPjp5ciuT0LjskAD2oARwkIPeJZxKHnnyW8iIHUtJTLjR9725gZHZB+Ub4i9/nQiUTB6KXOQQ035KF6LGvksDkj5k048BICb/RzvktvF0e4tA752JqKBLqu/b9fZ9ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j65QvCLRNaQJVq1flvJw0PKOtK0bAviWbxXHj9DM0+E=;
 b=Y5KSiqsH+ZzqRjZRHAgGyEFbsgXFUuhUDHFh7Z8RjpJlTm55ZjMCQxp+DO7qkO0wAUFY5AAMvtXiSG3v4O2h6M/E2hfCjZcoKrUs/FMGi/3/TTAjnxvj83ckh83dmZviC2WkDWaitfyfear72uMkKDqP+bmNDoOlY2PhhIe/dECjVU4HCxz0uPG01S3VKOvsmnu5XFRLdxgec8Rbbsu/SGGCpdKUR4LYHH0qCO0vqEVwKNJD6vnwD4Q0W9XT73ZcAWTr9ZH0i9/WfOhHeo/Y6jVGM3yFWn1mGXee78ihvUdUynQ2VSQ1Je6YhXGvA5kzmqSD5fjGtehWkpYSU3n/lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:38:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:38:18 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:14 +0000
Subject: [PATCH 16/16] iio: frequency: ad9523: add clock provider support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-16-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=7835;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=Awgn0/dNhcC+F2i5Q6/aw//yZgrPvZIuosSBSxFVK0o=;
 b=qp+fNYBfoVwHZPEWRV9clHGsreoN7ZqMCNHOLnLNib6hR7DFDRTXGfjSmjLHoYk6YZs8hThfT
 SOfLIyoamwMB6D9cXhXdGjVYq8PJ2sGKXSiGXjota8cUCIHWdtYLdC/
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0087.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::25) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|FT1PR03MB055788:EE_
X-MS-Office365-Filtering-Correlation-Id: 576be36e-84a8-4a6a-8d6f-08df4f08b8a5
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 25vftsw5RnGPz/WAo4syX3eTKBNZ+6Ab7QHI2Q/tNNGlCZ6UZdbuRn5anobZz16mEOoSzbCPkvRMaGR7vZq9DF9Zww9N0PnAJorxRiHfNI5F3JS22IkDvVYP4dKVhZA6P/gp7VxO2uJCJZNNQAQO5awO6KEq8N2y5THmrWIT1C1h+p2cCwsLnvmNYyjgzg1hj8nN+Pl54uwyrkYDAfpvH2pKP5WFfpW+1dQeDKfUpEt0b8axhd5X7R7MonlCgeDSqEdQs8PZ5HUId9OIKV2gt3dv/2KwPAGLrNWOHlhXY6Vts3X+iGnYq38iXlYkrnFRrsq0aCF6UmFYxZrWQe85yr6j+glM1O38hsULDYJD7RqapioLiUrzI+3mqz1HEVthNI0+61LMnctuZT2pM11ahudS9YD+IkZE6bvzmz4cXtTlTcjB+LMOCO90Ei+7SdY9z7PDZUbVCmQjZMItMXQGCogQ0Xh7QaUf37fr5or0fwjkuxZ424X73YVb+ZNdEOFeEDWGcbMt5R5X0u67wNR8jjoAomlQPncAPh0a5NMYmnqjBDb8rsZOabogjLszSf8bkbbTmJ9hzFEC8YZklQHv/rhDYqIWV/YRwH+4DSc6tYwBzbiYzlMqosYKHNgUWJmC10wfZWIOBtmXuEBke6HB/cUGfz36PZCRmaoMRwGXz+k=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?N2IrYkY5dU1DV0ZLaWZycUlXUXoyZ2FuOG5uU2dnQlhFWS9DTFZmOWxndEhL?=
 =?utf-8?B?Mkw2a0swRVRzWXNFSHZoTTdUM3Y3ZWRpbjRGa1BmbjJubnRDcTV0UXMyMTlt?=
 =?utf-8?B?NXBRd3FjSkloeWlCRytxbHpvZkR4ejRycWlya2dDazkrYTZIMmpnYkdweWdN?=
 =?utf-8?B?UlNENW9ycmhmYU9oQjQ3Z1lhdUZGNG9BOG1kNjBRZDNIWFZPUTBBbzJVa3lP?=
 =?utf-8?B?RzRLMTJpNmEraDJRaDFmc0kxNklwZlhvcE9ZWkJFek9WaWVVMi9kb1R1eWc5?=
 =?utf-8?B?L2JUd2Vhbm1iWnBZYVBDSFdsZCsyM2RDMkltdzZIdnBuU2xLY2REOHNxTE5W?=
 =?utf-8?B?UkxvMUlpVVZsVjVZK2dGcnB4SkVaQVhraUE0cXA2RTZQdGNEck1UcEJYamph?=
 =?utf-8?B?RDBKdjFsZ2pNQUZPYWpaV05zZk5ydUxFMThnUVc4NWRPa1FxN3RpZzRMQ0Jp?=
 =?utf-8?B?V2VpNHFpYXprOFlnZFdSUG1CSHNlYmpsaVZ2cWVGaTVBajM0UExzSWhlekdk?=
 =?utf-8?B?MWgreU1oOXJzaVVUOFUzbTVFaVlUeHZReEp6d3ZUeXRyMlE1ek1KNmozS3dO?=
 =?utf-8?B?RmRQc2ZrbVBRVWZrbVNHcGRMaWFQVGpRVlRrWEp0aWs1R0xkM0VVckZGTytn?=
 =?utf-8?B?OU1hNnVtSUlwRlRlZlAycC9nbkRrZHUzanBJVzhEQlE1bktsQncvWFNINUtQ?=
 =?utf-8?B?KzQ1QnRMemtmc29JRDM5MHFCeDNKS1pwMTJ1eFIxRFhWMVhBVHgzbkM1WDdF?=
 =?utf-8?B?R2p6emtVczBDOEJaRFhhcFpSZzBraWs4TDEyZ1ZGVVRQUDltaTJtcGtZOWlN?=
 =?utf-8?B?K2lVc3pEWGtYZmx1cW9wOWtwNWhEVlBZV1htQ092K3hvSWwxME9TYk5tNzFC?=
 =?utf-8?B?L2RpQWYrV1UzM3E1bmR2bUJrV2lEOEdsU3U4UWFzUDVsU3YxYXVuRGxMbUVE?=
 =?utf-8?B?bUNPUmlrWTMwZkl6dlNnU3RYaDFzRlBtQ3NMcURoVjVsc084akdUR0YzK1dT?=
 =?utf-8?B?VkRZek5IWnZqaWp4ajZIQkYyZE1rT3BCSFRRQytpLzZ3ODQwR3JRejZQVEx3?=
 =?utf-8?B?anppYWY5Z3lPa3ZUbUZyeWJHOEFSMXdsSTFkS0sxbmxHbFRXQUl2M291QVVa?=
 =?utf-8?B?ZnVTbzB0RTZQU05DVERuWkx0N2ZsajhuWUM2NmduZytRSSszSGZZTmxwaVNU?=
 =?utf-8?B?NjZIaU1JbWlacUkxeXlaOU10QjN0THU0bmV5ajFSdTFkcGU0Zk96aGgzZ2dv?=
 =?utf-8?B?OFc4ZG9Pa2F3bTJPbStpOFRLbitRUVQvZWRiOVpkQnRYSGRoK1lOOXRneXJU?=
 =?utf-8?B?dUV6Y2JBblRvY2czbEdvL0FPV2hJTzR4K29jdWN0TEE2VHdZRk5zZzQ5VzdG?=
 =?utf-8?B?YWkzaE54b3NwRG9HR3lnOEl2dHVZWCsxblNlUXF5SGx4QmQ2TDhrN3FNMXll?=
 =?utf-8?B?bGx1ZUl5blNsNzgwL0JISUx6TWRldFBRZGtLVFlNNzYrb003Y3phS2J5d0tk?=
 =?utf-8?B?MU1NRVFHNnRMOWRjNEFsYTMrblJYRXQ5cXRNYmR1dDljUHFoNHR4dHZheHVl?=
 =?utf-8?B?aHJQcWphK0gvd2lKRVRycjV0OHloZGJ6cXkwUWU2TkM2bzJLR1JVSGZRcFlC?=
 =?utf-8?B?UmVQQmNYcytQQmZqRzBXdm42L0ZIdm1FbkIwSzFKT293K3RCZGxnWEx5Y0RG?=
 =?utf-8?B?amE0cmI3VkNCTk9wckpMbFU0V2xBUDl6Y0cyYmVEWHJkRnRWMGxLTmRNaEV3?=
 =?utf-8?B?SUh0V3pUelUwQ3R1N3JnTkh5Y3A2Z3QwTE1yY2ZpZHo3RzNvQUZpWTV5d01a?=
 =?utf-8?B?YWZFWXhGVzJZOWZBUUxyUS9hVWZYVi85RlJVYVAzdVlzR3N1T3R1Z0RONHlJ?=
 =?utf-8?B?VGJGSHhUdncybGttLzV0K3BDcW1uYzJnbFg2UUlnNDE1L1B4T1k3cUVHU0xX?=
 =?utf-8?B?UG94ODNyYVh5YWxEUXVmYS9rVnlkODY5R3ZhNjYxUWxUNk45NVhIVm94R1JR?=
 =?utf-8?B?cmR6OXJpeGV2SUtEaCtEMDVSVUg3Sis4VCthazl0ZjIwdWJSejJ4LzZITXdj?=
 =?utf-8?B?dms2dUg3Sy9zVHNLU1dBNy9ucWJHaHZmV1hKSUVVZnVBSWNZSTVYaWxnb092?=
 =?utf-8?B?NWZpZVNXSnNMT1dxRHJORzFncjR4NXJKemE0eDNwYTlzMmt5eUlZdEExemJ5?=
 =?utf-8?B?eWxZSTFFTjY3SmVEU0JjdGs2cnlxRytHMVdibnNSZExYekJsR2FaL0VQVVNV?=
 =?utf-8?B?R29nbTFFNzNodDZqZDJyUGhGdWhZYm5ZUGltOExiSTdnTHRxMXRERnJsMjl2?=
 =?utf-8?B?UEg4Y3k4WHJ1YVh3Nzh5T3I4cFJNNnljczFsUmlIUGdmempuT2gxQT09?=
X-Exchange-RoutingPolicyChecked:
	nQRlLIL8lML9lG/3nJlTSC3JWMcjuF0ZSeXnnAOAd2q6wvcQ04j1QGP7LKQvkEYQH65B65lZj7RsazzW9B6RUt1b7kHZ/Wqd5MOiYvCOQCfbcnTmYglu2OK6qiMDpRbzjGAKL44f7i/isf+IdG2X4N8ZAcd5m7yRfmMqoEGTToL6f7ELb9ixAsdDMK3UtjRSOIylLsE/8dxirsb7T2NHlb1RQ3kwYYNT+t/ILRgdQDHIf9sJ4zpVXujCCw7iSV3dAmGmfcFbDEyVTXhnEitOvUqK8j8ykCfk5XITDtlb001SmOq7kR0x3Fl8QUBPXVy2EKE/tkKPCQeRIYyPraU94Q==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 576be36e-84a8-4a6a-8d6f-08df4f08b8a5
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:38:18.7482
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1evoVYJzT2W1wMLtVQVYLx3RUMsQuRbhznGSXf/yICabV+WPreQLYOzEvPS/VvfkPcB816dqWAiq2LWikC4EcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: VXzfFXfWsQkY3PzJoxON4JutidJXkcuk
X-Authority-Analysis: v=2.4 cv=c9U+0h9l c=1 sm=1 tr=0 ts=6b0db48d cx=c_pps
 a=6brTJxCCefizds7ERwDNzw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=6ZweQ1ieLQ3T5db89dEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX/HU6mY8LUr3T
 1wDUEtpVyH9OhJZoxeMQQGA7b2QSKDM1hr77YD1FV5cVvBHfO87DJ3UfB3oc7oV7GC0KNdGz1mC
 z6U0ECmgej3N7pZCj0luIivyeestpXTwc76ASuQnkLoTj8vhkBgt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4J76rA0JV6mt
 mVjRqvxV+uWvRzxtMSFkWT0qEWwCuNkX1mR19892rY8e9FVxwODPRWdGHCpifIiKjm10ubyewOt
 XTlcRHJLb/elDD7eETKS3bPah6U29HUxJ1CJ4gyykPqSrTReqQX5NwB2A2QNAD5eXiSs3EHGp4c
 gpQzwoyrDd64Ou1dai0RtQqoNSbiQUujadFm/6h1n381AGluX+5I0pZd3IbQCjHnViFnl+iYWIy
 WHpjD9RfHZMS1ImyO2jFzF/6zkVLNu25owvr7xGjgDHJ+o/MF1QWVSp8Wvp4/9GAcfLicgIHm91
 4b6YdlmdmOuyqyJ6oQ/Csph6xS+3pKE+ybYPvPHjroHIALCeRYgCp23aCxb4PBuYhir2kgo0ss+
 wgSo5ET3bnyHvFXX2f0y/oFcZtIL7JIgdYGcT8hLCVG3QUSwLchFv8ls7LQ9O6B30cKcqL+c4NF
 vQ3rMqAq8kUyKwY0wIQ==
X-Proofpoint-ORIG-GUID: VXzfFXfWsQkY3PzJoxON4JutidJXkcuk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015 adultscore=0
 spamscore=0 phishscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

The AD9523-1 is a clock generator, and the devices it clocks can only
get their clocks through the clock framework.

If #clock-cells is present, register a clock for each output channel
described in firmware. Like other IIO frequency drivers, the channels
are then controlled only through the clock framework and are not
exposed as IIO channels. The IIO device stays around for the PLL status
and the other device attributes.

As clock providers need the common clock framework, make the driver
depend on COMMON_CLK.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/Kconfig  |   2 +-
 drivers/iio/frequency/ad9523.c | 150 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 150 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/frequency/Kconfig b/drivers/iio/frequency/Kconfig
index 994d199080eb..65d7740183bd 100644
--- a/drivers/iio/frequency/Kconfig
+++ b/drivers/iio/frequency/Kconfig
@@ -13,7 +13,7 @@ menu "Clock Generator/Distribution"
 
 config AD9523
 	tristate "Analog Devices AD9523 Low Jitter Clock Generator"
-	depends on SPI
+	depends on SPI && COMMON_CLK
 	help
 	  Say yes here to build support for Analog Devices AD9523 Low Jitter
 	  Clock Generator. The driver provides direct access via sysfs.
diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index d226ab897b14..7968d8b60e58 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -7,6 +7,7 @@
 
 #include <linux/bitops.h>
 #include <linux/clk.h>
+#include <linux/clk-provider.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
@@ -277,6 +278,7 @@ enum outp_drv_mode {
  * @divider_output_invert_en: Invert the polarity of the output clock.
  * @driver_mode: Output driver mode (logic level family).
  * @label: Optional channel label.
+ * @always_on: Keep the output running without consumers (clock provider).
  */
 
 struct ad9523_channel_spec {
@@ -284,6 +286,7 @@ struct ad9523_channel_spec {
 	bool divider_output_invert_en;
 	enum outp_drv_mode driver_mode;
 	const char *label;
+	bool always_on;
 };
 
 enum rpole2_resistor {
@@ -388,10 +391,19 @@ enum {
 	AD9523_NUM_CLK_SRC,
 };
 
+struct ad9523_clk {
+	struct clk_hw hw;
+	struct iio_dev *indio_dev;
+	const struct iio_chan_spec *chan;
+};
+
+#define to_ad9523_clk(_hw)	container_of(_hw, struct ad9523_clk, hw)
+
 struct ad9523_state {
 	struct spi_device		*spi;
 	struct ad9523_config		cfg;
 	struct iio_chan_spec		ad9523_channels[AD9523_NUM_CHAN];
+	struct ad9523_clk		clks[AD9523_NUM_CHAN];
 	struct gpio_desc		*pwrdown_gpio;
 	struct gpio_desc		*reset_gpio;
 	struct gpio_desc		*sync_gpio;
@@ -892,6 +904,127 @@ static const struct iio_info ad9523_info = {
 	.attrs = &ad9523_attribute_group,
 };
 
+static int ad9523_clk_prepare(struct clk_hw *hw)
+{
+	struct ad9523_clk *clk = to_ad9523_clk(hw);
+
+	return ad9523_write_raw(clk->indio_dev, clk->chan, 1, 0,
+				IIO_CHAN_INFO_RAW);
+}
+
+static void ad9523_clk_unprepare(struct clk_hw *hw)
+{
+	struct ad9523_clk *clk = to_ad9523_clk(hw);
+
+	ad9523_write_raw(clk->indio_dev, clk->chan, 0, 0, IIO_CHAN_INFO_RAW);
+}
+
+static unsigned long ad9523_clk_recalc_rate(struct clk_hw *hw,
+					    unsigned long parent_rate)
+{
+	struct ad9523_clk *clk = to_ad9523_clk(hw);
+	int ret, val;
+
+	ret = ad9523_read_raw(clk->indio_dev, clk->chan, &val, NULL,
+			      IIO_CHAN_INFO_FREQUENCY);
+	if (ret < 0)
+		return 0;
+
+	return val;
+}
+
+static int ad9523_clk_determine_rate(struct clk_hw *hw,
+				     struct clk_rate_request *req)
+{
+	struct ad9523_clk *clk = to_ad9523_clk(hw);
+	struct ad9523_state *st = iio_priv(clk->indio_dev);
+	unsigned int ch = clk->chan->channel;
+	unsigned int src;
+
+	if (!req->rate)
+		return -EINVAL;
+
+	src = AD9523_VCO1;
+	if (ad9523_use_alt_clk_src(st, ch, req->rate))
+		src = ch < 4 ? AD9523_VCXO : AD9523_VCO2;
+
+	req->rate = ad9523_chan_freq(st, src, req->rate);
+
+	return 0;
+}
+
+static int ad9523_clk_set_rate(struct clk_hw *hw, unsigned long rate,
+			       unsigned long parent_rate)
+{
+	struct ad9523_clk *clk = to_ad9523_clk(hw);
+
+	return ad9523_write_raw(clk->indio_dev, clk->chan, rate, 0,
+				IIO_CHAN_INFO_FREQUENCY);
+}
+
+static const struct clk_ops ad9523_clk_ops = {
+	.prepare = ad9523_clk_prepare,
+	.unprepare = ad9523_clk_unprepare,
+	.recalc_rate = ad9523_clk_recalc_rate,
+	.determine_rate = ad9523_clk_determine_rate,
+	.set_rate = ad9523_clk_set_rate,
+};
+
+static int ad9523_clk_register(struct iio_dev *indio_dev)
+{
+	struct ad9523_state *st = iio_priv(indio_dev);
+	const char *names[AD9523_NUM_CHAN] = { };
+	struct clk_hw_onecell_data *clk_data;
+	struct ad9523_config *cfg = &st->cfg;
+	struct device *dev = &st->spi->dev;
+	int ret;
+
+	clk_data = devm_kzalloc(dev, struct_size(clk_data, hws, AD9523_NUM_CHAN),
+				GFP_KERNEL);
+	if (!clk_data)
+		return -ENOMEM;
+
+	clk_data->num = AD9523_NUM_CHAN;
+	for (unsigned int i = 0; i < AD9523_NUM_CHAN; i++)
+		clk_data->hws[i] = ERR_PTR(-ENOENT);
+
+	device_property_read_string_array(dev, "clock-output-names", names,
+					  ARRAY_SIZE(names));
+
+	for (unsigned int i = 0; i < cfg->num_channels; i++) {
+		struct ad9523_channel_spec *chan = &cfg->channels[i];
+		unsigned int num = chan->channel_num;
+		struct ad9523_clk *clk = &st->clks[num];
+		struct clk_init_data init = { };
+
+		init.name = names[num];
+		if (!init.name) {
+			init.name = devm_kasprintf(dev, GFP_KERNEL, "%s_out%u",
+						   dev_name(dev), num);
+			if (!init.name)
+				return -ENOMEM;
+		}
+
+		init.ops = &ad9523_clk_ops;
+		if (chan->always_on)
+			init.flags = CLK_IS_CRITICAL;
+
+		clk->indio_dev = indio_dev;
+		clk->chan = &st->ad9523_channels[i];
+		clk->hw.init = &init;
+
+		ret = devm_clk_hw_register(dev, &clk->hw);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to register output %u clock\n",
+					     num);
+
+		clk_data->hws[num] = &clk->hw;
+	}
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, clk_data);
+}
+
 static int ad9523_setup(struct iio_dev *indio_dev)
 {
 	struct ad9523_state *st = iio_priv(indio_dev);
@@ -1296,6 +1429,7 @@ static int ad9523_parse_channels(struct device *dev, struct ad9523_config *cfg)
 			chan->divider_output_invert_en = true;
 
 		fwnode_property_read_string(child, "label", &chan->label);
+		chan->always_on = fwnode_property_read_bool(child, "always-on");
 	}
 
 	return 0;
@@ -1362,6 +1496,7 @@ static int ad9523_probe(struct spi_device *spi)
 	struct device *dev = &spi->dev;
 	struct iio_dev *indio_dev;
 	struct ad9523_state *st;
+	bool clk_provider;
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
@@ -1377,6 +1512,8 @@ static int ad9523_probe(struct spi_device *spi)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
 
+	clk_provider = device_property_present(dev, "#clock-cells");
+
 	ret = ad9523_parse_fw(dev, st);
 	if (ret)
 		return ret;
@@ -1407,12 +1544,23 @@ static int ad9523_probe(struct spi_device *spi)
 	indio_dev->info = &ad9523_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->ad9523_channels;
-	indio_dev->num_channels = st->cfg.num_channels;
+	/*
+	 * When used as a clock provider, the outputs are controlled through
+	 * the clock framework only.
+	 */
+	if (!clk_provider)
+		indio_dev->num_channels = st->cfg.num_channels;
 
 	ret = ad9523_setup(indio_dev);
 	if (ret < 0)
 		return ret;
 
+	if (clk_provider) {
+		ret = ad9523_clk_register(indio_dev);
+		if (ret)
+			return ret;
+	}
+
 	ret = ad9523_sync(indio_dev);
 	if (ret < 0)
 		return ret;

-- 
2.56.0

