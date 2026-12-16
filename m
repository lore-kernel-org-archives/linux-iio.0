Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431645;
	b=ZQMT9buY0zA2jHh4PPMRppvAjziH/Bx9IpiK54IsHS8AfLcQlybda/aKMZ6u+BcMAlNV
	 +nX0T+/xEX2x4zjwFXmRcLH9dt73zZe7R9gnLdzpj7KQcrFn4eGQvRxKSys11w4oBevST
	 S0LfcFdiwf7BMATSnCs3kyrWbaD8Ajfqv69wUMYTLqroPYYpTOn2kBA7xHIts4qHLKCRN
	 mWV5Zu3fu2gXFlPTzgTpup/51byQSlGfVgDRrR4198U063P9R7DRB8MDHlJBxs2J644aA
	 C1JjB8AFPOBVUvDaLXiYweDLN3wLAn1WR6hMu6AHxvBQ+QhgSBVFnyOFjavbTujFqEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431645;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLXYb76FNTptbJnnEmohJZ7XURO53iQniyNSlibrkfE=;
	b=VI45m3Wnig6IY3RyzC7oswkSYNaLEYmQVuxkr1oZshJiOx+dp7BlknZRhTu8mkIe8CYm
	 TV7MtriUK/fr2SdMb/CBSW6e5kDS6flIyUuLdsrc8gP7WCHx+ca+VbrmLpXHfUVX9pk7d
	 rMLzItU+un5Dfndcx6kKv/iUtXllLGj9e/yOONYJx6JKWqMqXVduoW8U3mSw8GjCSAg+W
	 GCipBpQge+fWiN2YEx4j+JtMfnLe4xVwI9KCYe4V+7o5IhRmkHGx4GsWrIThWIMhiRiY6
	 KBcDcfrE2s+U/8bAWWBUaHUYd76JFW6pD5eQstx29Maevx+aBV+ktdbAsfDF3TyBNIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ekomiMbL;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=yDCIuJws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADBB606A327;
	Wed, 16 Dec 2026 14:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADBB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ekomiMbL;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=yDCIuJws
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBf4mV1241661;
	Wed, 16 Dec 2026 09:33:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=cLXYb76FNTptbJnnEmohJZ7XURO53iQniyNSlibrkfE=; b=ekomiMb
	Lyk+LtxUBoCa6x4VW3QoXs+tZIr7AozsBWnw6dqpZEu2i8M9S9lPlwOqulIY33Fu
	oT8eL+2PvXT6y/bk3FAhRgNnQKOV5qsSd8T7mLmbA0w5aRqdUQjtcxRk6OyK41Ff
	OmYuSPxmfaUlQ3/qA7RQcX8RzKrs2IrdQDfLoUsP4l9JB3Idv/OzjMyDgaRIgaaT
	zFVEonSdR2AFBVAOj4k0hltiJ0j0dMp4JKI7U/jbCRIyvTrWcSZFf7lBk4/0T2Cg
	moZrTRH2AaRxC4p4K2MLY0WQAd4NqmV88bbkYtWx5tb0hbxGR4VFGbjwHTJCgFhJ
	OQP/Iwd6m/apsRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=cLXYb
	76FNTptbJnnEmohJZ7XURO53iQniyNSlibrkfE=; b=yDCIuJws/uYdqswWtz+yn
	plRVKgw1JSRK6j3U46RpMQkEo7Xj5hvwp84RwHKHSmi8Ve+uyUWWfR46QEp6NdKA
	W7jrt+z4MqPEX7X7YWH1LCv7sckKOy3jmUXGjvVzRvYiaT+t0oYrHpC9Avhy31mz
	i+vpl3xQ/2mWBuX+Nt05iTwk2SClMfV/ZtGaQ+fhE7vXINmW0M5ktPPIgu2XJWlZ
	x0gVOwtL7/l5lxaSxkHYrEdJULTjq19gMmerqoSQiuMZheHAGcoi7GzmKgz3s1jU
	nVEvGETKp3HdCqYRpqAVviviqujkIuJGZO/zGGeOhJgEUUIJsXxC8Xr1cwgxrQMR
	w==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012061.outbound.protection.outlook.com [52.101.43.61])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5w7tk-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:33:52 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ka2MP8oq343UD9ptr+0Y6DhRJYoWZWj3RskvpznPA3Bl22E6wFm/e/UFdS1WqGbu/VplU1YIZvOcUNaYzQ9k7e5ewUPHz1yMGTrDzNQUSpuJnWvnWtaA+LdXBRTmCSHseG22w77ZHH5sMS1xzrw7J3Q9XjXUhHIoJBD/+vs9BM1OW/KJT4m3TasCtNCLQu75gJ+j6hLGDXuhY0HIZDuSx5MWy5jRjyh1z7GhIHH9FhTo6y0VNfD53udES5x1IoIz0UtEUlC5cQNugYXNvzf7c7lyysM3yuKEJgsHlI5oFfX8wwEWFNhkwomXqWz2YMEumrXeXV2yRjVJEhlfc1UqrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cLXYb76FNTptbJnnEmohJZ7XURO53iQniyNSlibrkfE=;
 b=sSBFyMmFRZfedofbG6/7RK9Q7xE5D1+pVBxcr8tZwcBJqsAze0ARJ1hgRA6J5IHM47MPrwWC0H753A7DKSB4plmLtpkKiXQR9njX0sz5cqxfn2jy2E9Qs+gFyGy0sI2OmRQDv3N9KTaqi8XEr3frrbF1UHg3PdGF7EvlhwlEIrI+/oMbTqu/H1xs4EzZ7mNq0aXvnpRF3cOCUpAsr2Srd973GS8HXrDNFY2eTpzQtBSOhSegS5XrSozB5GKcBCsJU9tf1HbAV5Mf/AWA9fFB+SPL9tx7HDIjwDd30YAz4MIAgKoJlr3/BaFTcwcFyL8VAP9ABEbfQClbNfAx0Vva7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH6PR03MB955247.namprd03.prod.outlook.com (2603:10b6:510:3dd::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 14:33:50 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:33:50 +0000
Date: Wed, 16 Dec 2026 14:33:46 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Joscha Loos <j.loos@posteo.net>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: buffer-dma: reset next_dequeue when buffer is enabled
Message-ID: <20261216143346.f960468d65d8c272@analog.com>
In-Reply-To: <20261216091838.1713731-1-j.loos@posteo.net>
References: <20261216091838.1713731-1-j.loos@posteo.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0014.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2e::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH6PR03MB955247:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ac0ec62-874f-4212-60f5-08df5b819a18
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|261009221227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
 6Ai1+hC44yY48t/n1MQMm1H5ek/TaKo1wej+PeGNMGY1TcmYRavfmK4NObJ1EfeqgkoIPzVN76eVVsJGGBADNj6LtgZ3Mav6raNkTOjNpFeJYK2j8rsb+RHM8xHgme/bnfye7vWxk0QwEYckOVUgTwB6pGvAhj7sDAoPyBe9psHLleUwcgRrMDE3U7utJaL/UXWc4YqJpbLDGyPeBPECXY0GlttaExBU8YIfjUIb6SEWUk29u28LPnidRxHCxBJN3cIkZoTCk15zxnA70qRCg6GmlqzuyXIJ5GJf1Qu0zihV0cUwqCrFJ7Ubm/XWOyLcn0SMizLc0uukeCBD7Wkr02FR8Wi5D3dhQswDHnrruUPapo9GOj1nY3lZS/glu1bPlBWq3L5V+p8JCmZw42FdwHgfdmBaWb8sCO4CdaLBTW0h4gM3GtuE/G8HzXQovaGwodz0Sh2TrRRKROH9OgIxJ4CL5hT3V8jtOCtRaKJsil6m/R1RgHp0yklCH1wbfiYAUNE49tV/xvJ4miqeYAD6btTlQLDamF1pNUBwqLykEB2Yc/93NnBlPOUZL2Y8WnQ3YyZjvzw1GFgPbi5Tl5o7bv10C0wL7zk7wS7yfp+PNWWyaWbsPMcG2CuXFMZQFinM
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261009221227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?RmRTT1FndHhraUFjZzRiL0lxRlRuNDd1N0ZXK09uNG9MQ0hUaWxYaEg5am5Y?=
 =?utf-8?B?Zk44V3dZc0U4cnFXSitFVWFRVmZTQWxHTDZzeTV2ZndxZlZDSHlGNnVlZWJi?=
 =?utf-8?B?UDY3ZndtQUZad2NQSUVOMGZFdlZBQkU0MXFtclJNcFpuY285a3ZPOWlUV2hJ?=
 =?utf-8?B?ZXNjRVRRM3RnZjBrcXRRaktack9BTWNGekk2MEs4UE1DdGpqSFkwaTRiTFcw?=
 =?utf-8?B?MW9LRnl4bXE4Yk8xSEhJV3Y3VGlCV1JwdmxIOGNIQUYrMGtlUFpmbG04WVdQ?=
 =?utf-8?B?cjdZVmNEbWRNVGs1akNzYlhSemVuOGxjMlBMc0xLSUxQUDhYdXNsQ0NJRVVP?=
 =?utf-8?B?Wk15bVdlOTFGbFQzVDlDOWg2dmM5SDU3RzBaK2MyZUVWUFYyL1Bad2pGWVda?=
 =?utf-8?B?aThvcmcrRElyaWw0bjhuaWwzc0lQb2dJMHhoejJiMkNLMHdaYkovTVk1SjM0?=
 =?utf-8?B?TXRKZmZqdThZZjNRSUJoMWRQaExkRGJmNmZDcnFoV2VtQWFic3NaeW5FdVBF?=
 =?utf-8?B?Y21uNE5kTS9NLzRrdTUwb0kwQ0RheU5JaWtkVzFoT0VvZzlEd0tiVzNLNE9r?=
 =?utf-8?B?RitNRS92Rk10T3hwUVd3R29zMU1CRXl0REhhQm5JU0lnb05HWjlmM3FqREZX?=
 =?utf-8?B?RjJZNE1aNnRoc2poV1l2aEJQZ0MrQ3B4U0tEUmllZ3VnTE5ydFJCcWErd1Ur?=
 =?utf-8?B?aW9yQnpFTElRZXZHLzFXb1NrSnVBczBzeEdGUi81dnA4eks4QkhkMmNkd1Ni?=
 =?utf-8?B?Mi9Fcm9WOWh4SmZ4SFhOR1lWc2ErNU04ZmdINjR0eXZrNlMwVWpKN0Nhdklj?=
 =?utf-8?B?Sk1IVytvZTZCb29TNEhXOFVSVVdIUzRCWFpkR0JoTkNrQzg2SDQzek12ZTE3?=
 =?utf-8?B?eFRORzJTWjdyUExpajRPV0xvNWxBcDhxQ01ZSkd5VnRhZnhWT2RNZzJHeVJB?=
 =?utf-8?B?RDJMTlFHZ2RJTXRLZHN6eDNnTmx0eVF3YmJ6bnUzdmNSZTEwV0dyQzJTaHhE?=
 =?utf-8?B?RGNxUjBwSEZPMy9WYk1peUQ5bFo0Q0VKN2RhNDA2bXBZMEhaN1IrL3FqRWJy?=
 =?utf-8?B?QVU4QTBVYnpiOEt5dEZWQ3BSOGlQUTZUbWZWRExYbWNqYmE1YWJ6cUN2V3J4?=
 =?utf-8?B?YWt1NUFTWlE0NmIyeGlxT1JReUgxQkJYVDRjYVM4bHo0YnZqZlJkazFXbUdZ?=
 =?utf-8?B?c0FXTDJnaFRxSWE3RWZmbHRMV2luV1JkUXJXRjZYbVFsNlVxTGcwS1dhU3FH?=
 =?utf-8?B?V0FQcUl0RDN3bTc4ZDBETmZ4WkluclRSTzV2bFVqcmI3TzRkZmtPdVdTK3VI?=
 =?utf-8?B?TWdDbEdwU3lxM3RRYjRobUt1MUphZTFnWmVPa2lEUlYvclJKeEF5ME54a2dZ?=
 =?utf-8?B?OGpnUE8xellvUUh3UXpqeE52dlJ0LzYvd0FOZlBaMUs5bVVEbmU1N2o0bnNK?=
 =?utf-8?B?YlVCc0k3MVdhL3VMVHQ2dEI3TE9ndjBnY1hJOHhhc0plRjVQMzlObWg3enlL?=
 =?utf-8?B?VG9sZE9FSmcyUDZvZFBpbklyYjVRZ3c0Smc4b2ZpQ3hkTDBwb214Qm9ndEU5?=
 =?utf-8?B?NGduZ2ZiU0RRVWpSRDBLekFkNjM5bnhQQ010S3NhR0JmcmI2OW56OS9jVlpU?=
 =?utf-8?B?ZGVUakliSnBsSjNrVUtadGd1bFBPbFloQWdzeVZDeTBBZmhxc3pCYjdjblEw?=
 =?utf-8?B?Z2FMbDd2aFRSVzAzWUh1REtWYjVqVE9ES2d0a0RQYWdHV2F5NDE2VGtZMTVp?=
 =?utf-8?B?T2VaTEczN2V0WEM0Ri9UMnVvd2FLYy9zb01LNjJ3aU1mK3BOck9COEV4dVVV?=
 =?utf-8?B?azRCV01wSTUxMUZ6akg3QkxWUTNrMVFWMVIyb3ZleEo4cFlybGxUZWpTOHJk?=
 =?utf-8?B?blpMbGwwWmdTU2hHOEFUTlFxaWFmSm9ML21laGJsOU1UbWZLNGt4MFRwUFAz?=
 =?utf-8?B?OFNQQk12NWhZeFMvTzNDMGF0Q1Zmc2VkZTMzMitPNU1SSWJJd3luVVo1RGRz?=
 =?utf-8?B?RTV3aVlJekJOMlBMZVZ2OEgyc3VrVlhlZG55TjVlTmp4ekNUdjFQQ0JoWDlp?=
 =?utf-8?B?S1VQdE1zWVVBRjM2cW85MGZQYit3d1lpMW8rRTZiV3RvTVNJTVFYUmdxSEhp?=
 =?utf-8?B?SmVTT2NWUVZ0Y2NoWG5xMENreGVBeTlUSDN4RlVIdUdrVDgwMncrT3hEK0tH?=
 =?utf-8?B?NFVBcmlzQUIyZFJ2RHBUd0oyU3AxbjZKeHprSVhybWo2ZVM0TlpSU2FkRnJi?=
 =?utf-8?B?aEhlcmhzZWRSL25VMmh4NXJML1BFaFJuNVdLNEpjMDhBWmdIMU0vU0NBUXhK?=
 =?utf-8?B?TXFYTGZ1cW1aenVyOGk5K1p3bExXU2dJSXBVdVMwZHc4eFpHMDNlUT09?=
X-Exchange-RoutingPolicyChecked:
	YKuigfr4BtgUOSDxHf1BKwJfH+RqQyTCCG0BPazkZ1JR/77/yC2C9sUHiEmae//6H9IwUeqoxpTq14NYa67Y/EDocZA25/axiVZEFSe5K/LX2zH5/QNTe0RFj7YZHGbTnQ38YxjVeVadK1X6KASc6rUFR3Nn+IcemRgHx7RNT9kGkUpaEC0kvaOEvBAmBAximNIwkA9c8d4iaWK2cdRPkbAZN6OTYlir8KpQM29ev2p+IF+2TNNkwvBzv78pWAtwAqIimEHdsxIW0xC2hnTCvvTS59CPrapTg1/s5X3AVbDhSjDWPffwdUFbr3vqNyTupUhbPhdF+eMPQocLccEesw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ac0ec62-874f-4212-60f5-08df5b819a18
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:33:50.6818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2MAMAq1tCldG/F2VyPZ5ZwJDSuU9Kfu7Aja0MNZxexCTk1FoHleW6Qz13gcTDdXUbq+5GODRkPbqtxR2EU01/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR03MB955247
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b22a150 cx=c_pps
 a=O2ROGSCZJc1UeeGV/dUHAw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=P-IC7800AAAA:8 a=uChsZFC9AAAA:8 a=AjXKxcN9uvw96A2UvTIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22 a=ULtXvzFHYWHLyBAuiDia:22
X-Proofpoint-ORIG-GUID: CLASqy55Gg4GCf-d9civHb9a8S5KvwBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX8LAZiP9dKyMI
 aq4ofpQdggXMdQ61LAtJWW7p2zJMQJWCKCh11Wmw6Ga1m06kdP8BwowL6e4qpv4wxckmDqzV7TR
 1TPVWicHHP25JaSnVVg/oKgR8F4+qSXDHKVIqja79EroGz7ZOuMcQtYGvlJeSH23/e4u1pIqStG
 D0F5pGErm0RxsR23r7lYp4STPVKWcV6zln/ZKkFQPdajkdaen5VGZcZRvb8lPgY6BplJL90RGbm
 hJrVke4sbXyIe0mlnMXDlQHPLzqB6PC8yVgOj3KbdfJnXwcsL5ncgQiLAUm+/cwgnMmlR3CEdao
 P0PVNqEPiZMwwIojP10J1qUoQ94AhxoI981deG4XuWddi9NHO+8faQ7123SjFO4yFbpw9K0rl6H
 tOBtY7XMmUsFiijmJtdeVRMwNU7BeoCRBvQYx17SzUEtiTSYQ8MwBy4/zCn0W3Zg9kZ7yprUcdc
 oXUMwaLt5A4SX5VltRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX5us//jXxlZCk
 AKdJ0jyXVt+4aLN5KJ37SWYQ0ouaOCb5A1l1LmR8e6NJdibebmtjLXJFEOgIaMA2+RyNV1zav2x
 eG48yRCoOYyPzqdytUQR/7f6k+hrYV8Cz/GTP636vVU6ghWUfXwc
X-Proofpoint-GUID: CLASqy55Gg4GCf-d9civHb9a8S5KvwBa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1011
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On Wed, 16 Dec 2026 09:18:43 +0000, Joscha Loos wrote:
> When a DMA buffer is enabled, queue->fileio.next_dequeue indicates
> which of the fileio blocks will be read next. The DMA controller on
> the other side (e.g. an FPGA DMAC), however, always (re-)starts
> writing into the first allocated block whenever it is reinitialized.
>
> If userspace has previously done an odd number of refill() calls on
> the buffer, queue->fileio.next_dequeue is left pointing at the second
> block. If the IIO buffer is then destroyed and recreated -- which
> reinitializes the DMA controller but not queue->fileio, since the
> queue itself persists -- fileio ends up reading starting from the
> second block while the DMA controller starts writing into the first
> one. Userspace then reads stale/incorrect samples with no indication
> anything went wrong.
>
> Reproduce:
>  1. Open an IIO buffer, call refill() an odd number of times
>     (e.g. 5), then close the buffer without an even-numbered refill.
>  2. Recreate the IIO buffer. This reinitializes the DMA controller,
>     which starts writing to block 0 again, but queue->fileio.next_dequeue
>     is still 1 from the previous session.
>  3. Read from the buffer: fileio returns block 1 first, which the DMA
>     controller has not yet written for this session -- buffers are
>     effectively swapped.
>
> Fix this by resetting queue->fileio.next_dequeue to 0 in
> iio_dma_buffer_enable(), matching the DMA controller's own behavior
> of always starting at the first block.
>
> Fixes: ee9ec4904695 ("iio: buffer-dma: Get rid of outgoing queue")
> Signed-off-by: Joscha Loos <j.loos@posteo.net>
> ---
>  drivers/iio/buffer/industrialio-buffer-dma.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
> index 1daac23087a7..d634251268bd 100644
> --- a/drivers/iio/buffer/industrialio-buffer-dma.c
> +++ b/drivers/iio/buffer/industrialio-buffer-dma.c
> @@ -486,6 +486,14 @@ int iio_dma_buffer_enable(struct iio_buffer *buffer, struct iio_dev *indio_dev)
>  
>  	guard(mutex)(&queue->lock);
>  	queue->active = true;
> +
> +	/*
> +	 * The DMA controller always (re-)starts writing into the first
> +	 * block, so make sure fileio starts reading from there as well,
> +	 * even if it was left pointing elsewhere by a previous session.
> +	 */
> +	queue->fileio.next_dequeue = 0;

It makes sense but the comment and the commit message need some thought.
This has nothing to do with anything specific on the DMA controller.
It's just how the framework enqueues things!

In iio_dma_buffer_request_update() we loop over of the blocks and enqueue
them in order so block 0 will be the first given to dmaengine. So the
right place for the above is really in [1].

Note that .next_dequeue is only meaningful for fileio and so should be
set in a more dedicated path.

[1]: https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/iio/buffer/industrialio-buffer-dma.c#L349

- Nuno Sá

>  	list_for_each_entry_safe(block, _block, &queue->incoming, head) {
>  		list_del(&block->head);
>  		iio_dma_buffer_submit_block(queue, block);
> -- 
> 2.54.0

