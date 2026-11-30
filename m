Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060281;
	b=dOztavA0qNyzcASkUQLqBQA5YwwrWQyF/RFSKaQDoAfNVRQK1x+pbts/3+qS3nvrctub
	 LQu3Q4HnOVUZXwMmFghzwbK3FG/SVLchKM+W0TldmuWTtx505WOVTI1Wl/pZt0Cxupe3A
	 VGvRXt70SjJ08fMEoGM+TbTbnhj/6Dmavj1vZUskurT77l8EDOAIkOB7drfpsY4MyNUs1
	 OzCjbAOQm45jJPI41x36h/wTq0DtnJrpdtdMj1GRkeoKA1RUFeMJp8KEDAIQEyJA2xN59
	 3b56nEJSZnPk1Hz/pO+6UswjROD62F8ohB8Qx4uToeV/VpWnTs9SBZpUDbC2o2Z3f0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060281;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZCGzf35bEf9foAwylFb/PTyv8jRUPNlwCaFRDi7XkAw=;
	b=INU5YNQG5hLMcL9N8ZmkcPaDTEpB2HEDwlLRBdhYuRWrat6M1yo4DaSvDjMy3mrxbEp8
	 E7vpM0On1hB4PRXOZWnlMEwZX4akwXZW8SKn0tXkCqnMn8IuVlxdpc6qcQTk3atEpRh7h
	 p76NmHuMORWaKT/IBBXWSUr3iEYrBt2pjdb7n0T2jMqYUK9OaRyMYtjp5Yyxl56bTyTqD
	 mvEHOX7z4SUuo/WvKEzfr/gVkfavyovGnsNKQiICZVUT8CII7m4Z8x5wVDipYKAcHe4/a
	 HYv/tJ0l0pX8qIx+KArGJDcUuyr9KsAZaobKOyIf+Y21itp9hA/vilqDjRH3MpCNdcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BUCVDhqc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SDAFsVDw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF5A606A329;
	Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF5A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BUCVDhqc;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SDAFsVDw
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkbZo1969602;
	Mon, 30 Nov 2026 12:37:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ZCGzf35bEf9foAwylFb/PTyv8jRUPNlwCaFRDi7XkAw=; b=BUCVDhq
	ccDrFbfGaZ4ESIFndrKOk7s2Xtnm61bzEVdHvHDfOAFqjnCaDKv51tDWio555Tls
	ykiF7+EL1NXvIpN+7DhTB78XnNTvyr5ESacZGloi2DK/iLsZnccVxRfUWLKIb+Bx
	Cy1Bu0ksnffKWzKe1JQ8yLCAKf6PfThUd+yekIWZDNZR+cCMsbHcH4yLPTLDA+vD
	MDqZeOwD4qVddqHMumAjRNuBcfEV44kaZ2Ug/BEQbNeWo+4PzuCKIIieEUjYRslp
	krLyi6azwU4ynwP3tVJ1T2NaPXSUz+pDxXApnRkNUp0KW+fDrPoy2CBX7TmA/Olt
	tTee55XGhYh/d6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ZCGzf
	35bEf9foAwylFb/PTyv8jRUPNlwCaFRDi7XkAw=; b=SDAFsVDwWzls/unFswyaS
	cPBGVl60Eg/uFqi+IMS77Smx9XJX5UwRqmZjs26GgozzkHy49AOdDFDa/ce1A5tM
	UHjjl9iZvVJZJA14Lq8yGBZ9VnzyoMqZm0pIsB+vSlVzYQcEaS4HN0PJ4/k74l6G
	vy3k9IsMJhkgklhkPlIkVxmB1K+T5OrPzBAbh9c79tyP7QUrsTT0iXN2algBEsHq
	qbTICJPJkw9YOOnEHjzxvQda2makYVwy7XsqNB6HnJTUDE/5UogXIa9tGlruQTdE
	A5uNozKcZVhizR5FUw8TZenK1ttjWmarc9wbmisWsc0j3PMCGFzvwvCqxcF+UgFT
	g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010022.outbound.protection.outlook.com [52.101.201.22])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72j0g-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:45 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HToO40JgWcH7vTG3CLlLpjfjbC7qzJnLWJDpWrStkHpIUsJAJOPGxgfgyHdMuuqOg8SoonLBstdz2zEe9Pcryx2LnHt0x2XuhRCUP4Hv3xIGfcXyQBGEuPm4Gz2YPKXqqWkJl/0Ktw1bKOu928bnGCgiB3eR1a/3ri3k9zultxuQPR0vBm8vBCYhAlh38h1HRxU564uqxWxIS2BGgq7DxNh2m9vBQpD0j9klCvN+uksCECdP7mxWynrMDwkTMNrbVV2W6VWpRE+k0jx/MIkAKUrnJA5xPo5HHLHvXI41hDENBeCav9kwcG6xUrpvft4kQM5x9eQm+FaYyDUqEtLYdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZCGzf35bEf9foAwylFb/PTyv8jRUPNlwCaFRDi7XkAw=;
 b=VbbyXxBfK2RKGKup4TMNeA6NlQm4ZHMR0t6BiCLLztBgJEeGEfkIBShW8DMIVDo8/mfTeI6Z+n91QKAP2vH3s9n04Rg94KihRnPPFq8VObgIMG++/gaDDMSZiC0Sy1QIwfvoOfg4382cabj7Wthu4DCQTsmw/GQlIW8iZjKU5sojQ4SUBi/WuY/BbwLWQHloQaySNu/hyiF1z0TwdDpND5g2bU9yHljGcVJS1eO/MgWzPebF8XLxyygiy04pT8i0EvMVwCOifBb1zNDUpo273AIHveEJVDNd/lDuK1c36pXulnB45AuDPmor1MSIBKis0Qyqw+rNeCAvY4T+apaYRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:37:41 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:40 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:05 +0000
Subject: [PATCH 07/16] iio: frequency: ad9523: move the platform data into
 the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-7-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=13334;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=0DHJ7Z6obIRBZYs6Qp+tiFt1ch2PkJ4dMQgKyv0nACY=;
 b=0wpBaEh+tSQtaNitZBM/dQoJZVHMQRsNsNi9sFVk4HeYEoo4lluzSgYAMcIMIP58UsMCcVuxY
 uWdevzzhkGjBylqXBUkiCabjVG3eOK7gH+ClndsxC9A2R/omjMtUQe8
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0041.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::33) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1a9ffa37-6546-43a8-f885-08df4f08a1f7
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261022115727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 RY4pRseYUHukfbok+G2/gLsyV3B4TFZpK5Nn4I8TYEm9AE8LmNKGF5sE5+0gyff+mxwzZUOEZfZLfPxRRx4pBfV4Zvh9nTld6+zr+LOYoUKYDXVStR203dAP58m/oZwcsdEwInPbkdYGHSXCNQSDxdiGr2vgBvvNuo6VC624dqAGbGTABoTVq14pyED8nG+HIw9xeWja0axTwA1TjvBy2AHsSemj9HjtnX7qmZpmXSZ5sWRPY6aE90ZCGOjo5s7sOyZYSZmLOwCu8xRdLasGFZfR6+WTSrSHSE11X6SWawJsiTPGadfz67iaBja0wZF0gBejDPjs9s0zZ780NoiWTu9ZmyCb++CSjtkIZai2LuXCXh/+7wgRmXlIzoTsZapTv/rSbCqWLX+m7WniRHw9+mahXyAa3VmqdfThCq3axV+aAosLOFRuVaB1ISkYPnbVMWcAiymeHPphYKthC01tH0fK7K9GlMRzwDtV/aylTbxZEIh5gU6iUe59PREEqukl5nzjFIYbZquJYTVxK559wvCSedmL1FlKqRij7/YqkvILb7zMqwHXsQxlwZXq3I2J6+PgzUHjpuRis7vU2QA2UZaotblSj5s1nyojqvN/XraRNHRKbJbNj3tk5YGhLVHW
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022115727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WmRvWXJSY1p3ekR5MmtEQXZyMVN2ZjJad21qMHYzSTNDS2g3ZGM0dHpMeVQ1?=
 =?utf-8?B?bWZaV3FyZWdUekNKQmNBdXNua3VBNGVPaEhzRGNqRTF1SHpWd1RnV1JjNmVn?=
 =?utf-8?B?V3VXck9OamVyenpMbVd0WFNyUTBsanBPeUJtQTFZZFRoMElndi9tRmtQdVpM?=
 =?utf-8?B?bExhNllaMjJhSG82VWdIL0xtcjBWTW4xSFRCZi9PbStLQ280b3gwZmlJQzdX?=
 =?utf-8?B?NXBnUTdlRlZVbVFsc3E4VERoWDlCY3hKOUM0dzYxRmRmZncxMjRYc1A5Q0RO?=
 =?utf-8?B?dDFwNktxSUp4SGIrTmVGOXJtbGh6MDFQeXU3RFI1azRyN2h3MmY3YTF0QmRr?=
 =?utf-8?B?UzhtTFlQTjczVkc3dUJqRW1GMm5KMUx5YmFiZ0xFYXhzQVQ2SW1PK2xqdXlF?=
 =?utf-8?B?VW1GdXhZcS90U2ZMSTJHcmI4QmtBZXpQbkFYK2tYMDNtc1JJaEFEVVQ1bk9w?=
 =?utf-8?B?aHh5b2lHYUJCdFVEUGxJUlUxYk5BNGJGbytHZUhiQ2JEZW03MmtnYWo0RmRT?=
 =?utf-8?B?M1VyRU1LYnBZSnc3VGNmQUcveXBRMWNFZlU4S1hZMHF1S05UdHZIMmRMdkl0?=
 =?utf-8?B?NEFqZktWanpnWUFhM0trR2ZQbHdBVUQvQm1TZW43elNDZ1p1YVptZ25lNnFv?=
 =?utf-8?B?VUJLZnYwazBoc3NWbDVDZ29lZ3VldTFDanpMSXBJY1RzR1VTUFJQYmw0UVIv?=
 =?utf-8?B?WFNJWkgvSzkxR01rZmRxd0Mzanh5TEp4S3d6alJ0Zm9LTEo3dW9uTTkxcG5P?=
 =?utf-8?B?Mk14aDhIajR4bUFyM3M0NStEVjBHR3AremZtQ3pzQ0ZpejZpUWVwYU9xSDZ4?=
 =?utf-8?B?dC81M25xRmt0cFRaS2VwUHRzSmtEb1hLbjFWODhCalNRM0tqSjJITTJxOFgr?=
 =?utf-8?B?YmR5N1ptcC9Jc21JTWo5VXN5V0I1ZE9Ha0doNkRyYm9aU1N6T3FXTElhamM2?=
 =?utf-8?B?R2pEdXVCZEpoOXFmanduYlltcDk5dTFIU2VwTkRGelVncDVOeHJsam9vU2VM?=
 =?utf-8?B?UEVRTVdjazh4QkVNQzFGazJMSWRobkFZcGh3bDZKcUh6d2ViOXU0aEQ5dTYv?=
 =?utf-8?B?SThzMXEvTWt4RlJwQWtNcE9zOGJYcm9zSGRQUGU3dEZodTZuSzJyZnJIZys1?=
 =?utf-8?B?aTBkM3NCR21TRXE5blBCdGNLbW5JaVcyMG05dC9nY1NGZVBNZVhpVG5hK1ps?=
 =?utf-8?B?S0tXd2hsNlBTOWp2YWNjTzRHMXh3Q0s4NUYyVUdSMmk3M2N2cVZJbmVKR0tt?=
 =?utf-8?B?VGpYQ0JzbFEyNDVhVFNEWGJhaEF0SnVWUGZyS1IzcW1Mbm5rR2dobXFiT1hL?=
 =?utf-8?B?cFIyRVhIWnluTWhEZHAwTTdvNHVVSjNnNys0S2E1Q1hpblB5U1JhSHlhd3o4?=
 =?utf-8?B?eFNtVnB0Y3pXZnpwdnVPRnR4UEFrQWtkdnRHUjkyNDB6YWJlK1crdmF5OXRh?=
 =?utf-8?B?UTJZaGw3eStHMHJ5dXR2NXY4ZE45ZmQzNG90SDhaeGFpYmZUcHJ1WUM1eWc2?=
 =?utf-8?B?d1hEeWVndTN0Rlp6dVdnNzB2RVF2WDU2S0tDSGs1M2E1QnJWTEJxQ1NGYnRE?=
 =?utf-8?B?WDZnRzVGdzV1NmxhVjZ0VExkdVpqaHlINHBPby9aRnZZdEhIRGJZZEtZMXhN?=
 =?utf-8?B?elNSQlJpQmdoZ2pPZ2ZUZVNLdUNZaU4vbFo2a1ZHQi9FMENqZ2V3S2RWSWZE?=
 =?utf-8?B?MDJuaEFHNkdZWXNlL2ZsbE9iTGQ3cFJoNlc5TDdDRWlMa0k3NnRTYW9WdVdS?=
 =?utf-8?B?bVBjUU1zaW5hY2c5bFIrdVFmQjBrVThsalh1RlVmUWZIT0NsNDBzZElMaUgw?=
 =?utf-8?B?QUtvQVkwVkxVMFd4YVRZSFJBTVhNSWJWTTl3L0xLTHEyMUZNVmpXVnZVWkQ0?=
 =?utf-8?B?T1p1L0F6UmhYR1NiSjBoN2U2V0h5b2w4b2c3anVsT0ljV3dIUTFSSEZUNmJn?=
 =?utf-8?B?cG9mQnBmTFFMUFlnVEhpaU11bzlUeXBjNVl6RmpmYkpTSEZuYUMweTA5QjZt?=
 =?utf-8?B?RndnVHpxdlFuYnJsdi9BcWFhZ0pYVWs0QnZXbmcyUENPSytuRUJHT3NSeTYv?=
 =?utf-8?B?K0l5WFFFdU9YVEtEZUllYVdaMzk5K3c3SDNkSTlYT3c0Y0JyY0gvTmVWQUVO?=
 =?utf-8?B?d1pRc2ZERldTcmVvMUJYdVF1azlXMWZhS0NOd1VaZHJSaU05WFJhRlZkc0lR?=
 =?utf-8?B?SEYyZGtNUXk5dDBSZ3BocEVIN2VKc3RMS2tndmUwUWtXcGM4Y1BKbnBQZ29E?=
 =?utf-8?B?RlhNb0E1SDd4aWdJME1WZ01HaitiUjRXNEttQWRTVkFDaUp0WW51bjdkSGJU?=
 =?utf-8?B?M1NhMjdkUHJ3SE5WVkFVNFR4d3c5N2tobFdIYVU1M3JnekQ2UnNRdz09?=
X-Exchange-RoutingPolicyChecked:
	Ie4jRrPQn0DnvuLEvk/xrijpWDeUim6b8mJZIdt4imCmIHJ6JAg2TAXoI8WxviyGJ/mL4K/GRvNMY+lz4dwzccMP/XUvDioPhyAIQlk4fQDnBAZZ0Dw/XNhG4wAYxZgSOXf7kg3d4ikoEZxEap3Xx7P9mSo/TC/D2mDdhBPJ8Vewhad4rOoFscF+ITMHgjvBHHgLW3NVUn/oxHcUT40E02KYkLoB4PH8jZNstPiEoE8CiMpcM9PPv6m2f5RRaBaeQqwy5qfXzaaj+0IsnrPHGuJCcc6rzhEtxfK63MnJIGxvJQ8c0BwUh+DG4beAvvRGdnSz9XvaRb0M0pykfnsdqQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a9ffa37-6546-43a8-f885-08df4f08a1f7
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:40.7407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Czf+4hgymuAI4r8Qf7nk2XVOWBjkMGIeCra3H3ccVAkFJ6dIrdxT8s1QPpMoZ1n1SFWdDSSeFaT1S3NvEZ3/gw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: dinj_m_TgKC0_eTRpGd6KGzOWSthst-p
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db469 cx=c_pps
 a=e6472ZuTPXVkOcUbIheXHA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=N65B3h7NPnNvawLvXR4A:9
 a=LtmQdXgD5CV22QCe:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX06KKlB/Cp5p0
 aZwSHoCUN1pJnj0zzvqeX/8r07t6qz6y1S7EbG+gj0phlLXNrfpG18ODIxVYg7YTtdMvYmH0GwN
 RCkTor7+c0Z/w0PhzRWmL2JFfinmESUQlbA3XZJAFwe0j42MBc0RyVmgAr42G5lOVHR49FNIyyI
 5t+D2bHIT7BCivunypHdZr9vxGhRj0UCPrxm+NyjaqrMhRUTqvvWu1gGI1pK5XCYGVcRqGOQeNs
 VZMMronJfhH6r6LPe8akZM764UUWhlF32UnHOVx7oBPjGb+Mz9KEVfc8g/IBlveSVVzaJyHAhf4
 0nwD/kE7E6I/eP2o8c5SrE5rjSwn84GagYoLgb4lbWN3TpiPX+TVr5vZ939cymXtCVtjscyA6UB
 LgGGYL7D1RHX6QrzGUWBx14t2ZqlijBYYcSJD/g4f44z8mZu2I9VwUjwsnBbX+yTLwr76jgm++v
 zGGaXo15OOB79/+MwKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0zQ4LZCWIUGm
 Vm+zYWgBI9dUQ4gSLmP8e28c6W71lKzV4dCXDe28aP+jj2Ufr1q0MMNMGud89cbZ5vtqvNMFFZK
 YWK0M/nS+GzKfmVWd85Ur+kznaYvlG/mIOfKCmOu2ecrdvezVEbC
X-Proofpoint-ORIG-GUID: dinj_m_TgKC0_eTRpGd6KGzOWSthst-p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

There are no in-tree users of struct ad9523_platform_data, and the
driver is going to get its configuration from firmware instead. Move
the platform data definitions from the header into the driver, so that
the switch to firmware properties can be done on top of them, and drop
the header.

Only 'unsigned' is turned into 'unsigned int' and the structure
members are no longer tab aligned, the rest is moved as is.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 MAINTAINERS                          |   1 -
 drivers/iio/frequency/ad9523.c       | 184 ++++++++++++++++++++++++++++++++-
 include/linux/iio/frequency/ad9523.h | 194 -----------------------------------
 3 files changed, 183 insertions(+), 196 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8e18a68379e6..d747e10ef125 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1766,7 +1766,6 @@ L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	drivers/iio/frequency/ad9523.c
-F:	include/linux/iio/frequency/ad9523.h
 
 ANALOG DEVICES INC AD9739a DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 44774577b4bf..4fca7e36072c 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -18,7 +18,6 @@
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/frequency/ad9523.h>
 
 #define AD9523_READ	(1 << 15)
 #define AD9523_WRITE	(0 << 15)
@@ -242,6 +241,189 @@
 #define AD_IFE(_pde, _a, _b) ((pdata->_pde) ? _a : _b)
 #define AD_IF(_pde, _a) AD_IFE(_pde, _a, 0)
 
+enum outp_drv_mode {
+	TRISTATE,
+	LVPECL_8mA,
+	LVDS_4mA,
+	LVDS_7mA,
+	HSTL0_16mA,
+	HSTL1_8mA,
+	CMOS_CONF1,
+	CMOS_CONF2,
+	CMOS_CONF3,
+	CMOS_CONF4,
+	CMOS_CONF5,
+	CMOS_CONF6,
+	CMOS_CONF7,
+	CMOS_CONF8,
+	CMOS_CONF9
+};
+
+enum ref_sel_mode {
+	NONEREVERTIVE_STAY_ON_REFB,
+	REVERT_TO_REFA,
+	SELECT_REFA,
+	SELECT_REFB,
+	EXT_REF_SEL
+};
+
+/**
+ * struct ad9523_channel_spec - Output channel configuration
+ *
+ * @channel_num: Output channel number.
+ * @divider_output_invert_en: Invert the polarity of the output clock.
+ * @sync_ignore_en: Ignore chip-level SYNC signal.
+ * @low_power_mode_en: Reduce power used in the differential output modes.
+ * @use_alt_clock_src: Channel divider uses alternative clk source.
+ * @output_dis: Disables, powers down the entire channel.
+ * @driver_mode: Output driver mode (logic level family).
+ * @divider_phase: Divider initial phase after a SYNC. Range 0..63
+ *		   LSB = 1/2 of a period of the divider input clock.
+ * @channel_divider: 10-bit channel divider.
+ * @extended_name: Optional descriptive channel name.
+ */
+
+struct ad9523_channel_spec {
+	unsigned int channel_num;
+	bool divider_output_invert_en;
+	bool sync_ignore_en;
+	bool low_power_mode_en;
+	/* CH0..CH3 VCXO, CH4..CH9 VCO2 */
+	bool use_alt_clock_src;
+	bool output_dis;
+	enum outp_drv_mode driver_mode;
+	unsigned char divider_phase;
+	unsigned short channel_divider;
+	char extended_name[16];
+};
+
+enum pll1_rzero_resistor {
+	RZERO_883_OHM,
+	RZERO_677_OHM,
+	RZERO_341_OHM,
+	RZERO_135_OHM,
+	RZERO_10_OHM,
+	RZERO_USE_EXT_RES = 8,
+};
+
+enum rpole2_resistor {
+	RPOLE2_900_OHM,
+	RPOLE2_450_OHM,
+	RPOLE2_300_OHM,
+	RPOLE2_225_OHM,
+};
+
+enum rzero_resistor {
+	RZERO_3250_OHM,
+	RZERO_2750_OHM,
+	RZERO_2250_OHM,
+	RZERO_2100_OHM,
+	RZERO_3000_OHM,
+	RZERO_2500_OHM,
+	RZERO_2000_OHM,
+	RZERO_1850_OHM,
+};
+
+enum cpole1_capacitor {
+	CPOLE1_0_PF,
+	CPOLE1_8_PF,
+	CPOLE1_16_PF,
+	CPOLE1_24_PF,
+	_CPOLE1_24_PF, /* place holder */
+	CPOLE1_32_PF,
+	CPOLE1_40_PF,
+	CPOLE1_48_PF,
+};
+
+/**
+ * struct ad9523_platform_data - platform specific information
+ *
+ * @vcxo_freq: External VCXO frequency in Hz
+ * @refa_diff_rcv_en: REFA differential/single-ended input selection.
+ * @refb_diff_rcv_en: REFB differential/single-ended input selection.
+ * @zd_in_diff_en: Zero Delay differential/single-ended input selection.
+ * @osc_in_diff_en: OSC differential/ single-ended input selection.
+ * @refa_cmos_neg_inp_en: REFA single-ended neg./pos. input enable.
+ * @refb_cmos_neg_inp_en: REFB single-ended neg./pos. input enable.
+ * @zd_in_cmos_neg_inp_en: Zero Delay single-ended neg./pos. input enable.
+ * @osc_in_cmos_neg_inp_en: OSC single-ended neg./pos. input enable.
+ * @refa_r_div: PLL1 10-bit REFA R divider.
+ * @refb_r_div: PLL1 10-bit REFB R divider.
+ * @pll1_feedback_div: PLL1 10-bit Feedback N divider.
+ * @pll1_charge_pump_current_nA: Magnitude of PLL1 charge pump current (nA).
+ * @zero_delay_mode_internal_en: Internal, external Zero Delay mode selection.
+ * @osc_in_feedback_en: PLL1 feedback path, local feedback from
+ *			the OSC_IN receiver or zero delay mode
+ * @pll1_loop_filter_rzero: PLL1 Loop Filter Zero Resistor selection.
+ * @ref_mode: Reference selection mode.
+ * @pll2_charge_pump_current_nA: Magnitude of PLL2 charge pump current (nA).
+ * @pll2_ndiv_a_cnt: PLL2 Feedback N-divider, A Counter, range 0..4.
+ * @pll2_ndiv_b_cnt: PLL2 Feedback N-divider, B Counter, range 0..63.
+ * @pll2_freq_doubler_en: PLL2 frequency doubler enable.
+ * @pll2_r2_div: PLL2 R2 divider, range 0..31.
+ * @pll2_vco_div_m1: VCO1 divider, range 3..5.
+ * @pll2_vco_div_m2: VCO2 divider, range 3..5.
+ * @rpole2: PLL2 loop filter Rpole resistor value.
+ * @rzero: PLL2 loop filter Rzero resistor value.
+ * @cpole1: PLL2 loop filter Cpole capacitor value.
+ * @rzero_bypass_en: PLL2 loop filter Rzero bypass enable.
+ * @num_channels: Array size of struct ad9523_channel_spec.
+ * @channels: Pointer to channel array.
+ * @name: Optional alternative iio device name.
+ */
+
+struct ad9523_platform_data {
+	unsigned long vcxo_freq;
+
+	/* Differential/ Single-Ended Input Configuration */
+	bool refa_diff_rcv_en;
+	bool refb_diff_rcv_en;
+	bool zd_in_diff_en;
+	bool osc_in_diff_en;
+
+	/*
+	 * Valid if differential input disabled
+	 * if false defaults to pos input
+	 */
+	bool refa_cmos_neg_inp_en;
+	bool refb_cmos_neg_inp_en;
+	bool zd_in_cmos_neg_inp_en;
+	bool osc_in_cmos_neg_inp_en;
+
+	/* PLL1 Setting */
+	unsigned short refa_r_div;
+	unsigned short refb_r_div;
+	unsigned short pll1_feedback_div;
+	unsigned short pll1_charge_pump_current_nA;
+	bool zero_delay_mode_internal_en;
+	bool osc_in_feedback_en;
+	enum pll1_rzero_resistor pll1_loop_filter_rzero;
+
+	/* Reference */
+	enum ref_sel_mode ref_mode;
+
+	/* PLL2 Setting */
+	unsigned int pll2_charge_pump_current_nA;
+	unsigned char pll2_ndiv_a_cnt;
+	unsigned char pll2_ndiv_b_cnt;
+	bool pll2_freq_doubler_en;
+	unsigned char pll2_r2_div;
+	unsigned char pll2_vco_div_m1; /* 3..5 */
+	unsigned char pll2_vco_div_m2; /* 3..5 */
+
+	/* Loop Filter PLL2 */
+	enum rpole2_resistor rpole2;
+	enum rzero_resistor rzero;
+	enum cpole1_capacitor cpole1;
+	bool rzero_bypass_en;
+
+	/* Output Channel Configuration */
+	int num_channels;
+	struct ad9523_channel_spec *channels;
+
+	char name[SPI_NAME_SIZE];
+};
+
 enum {
 	AD9523_STAT_PLL1_LD,
 	AD9523_STAT_PLL2_LD,
diff --git a/include/linux/iio/frequency/ad9523.h b/include/linux/iio/frequency/ad9523.h
deleted file mode 100644
index 236437a226b2..000000000000
--- a/include/linux/iio/frequency/ad9523.h
+++ /dev/null
@@ -1,194 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * AD9523 SPI Low Jitter Clock Generator
- *
- * Copyright 2012 Analog Devices Inc.
- */
-
-#ifndef IIO_FREQUENCY_AD9523_H_
-#define IIO_FREQUENCY_AD9523_H_
-
-enum outp_drv_mode {
-	TRISTATE,
-	LVPECL_8mA,
-	LVDS_4mA,
-	LVDS_7mA,
-	HSTL0_16mA,
-	HSTL1_8mA,
-	CMOS_CONF1,
-	CMOS_CONF2,
-	CMOS_CONF3,
-	CMOS_CONF4,
-	CMOS_CONF5,
-	CMOS_CONF6,
-	CMOS_CONF7,
-	CMOS_CONF8,
-	CMOS_CONF9
-};
-
-enum ref_sel_mode {
-	NONEREVERTIVE_STAY_ON_REFB,
-	REVERT_TO_REFA,
-	SELECT_REFA,
-	SELECT_REFB,
-	EXT_REF_SEL
-};
-
-/**
- * struct ad9523_channel_spec - Output channel configuration
- *
- * @channel_num: Output channel number.
- * @divider_output_invert_en: Invert the polarity of the output clock.
- * @sync_ignore_en: Ignore chip-level SYNC signal.
- * @low_power_mode_en: Reduce power used in the differential output modes.
- * @use_alt_clock_src: Channel divider uses alternative clk source.
- * @output_dis: Disables, powers down the entire channel.
- * @driver_mode: Output driver mode (logic level family).
- * @divider_phase: Divider initial phase after a SYNC. Range 0..63
- *		   LSB = 1/2 of a period of the divider input clock.
- * @channel_divider: 10-bit channel divider.
- * @extended_name: Optional descriptive channel name.
- */
-
-struct ad9523_channel_spec {
-	unsigned		channel_num;
-	bool			divider_output_invert_en;
-	bool			sync_ignore_en;
-	bool			low_power_mode_en;
-				 /* CH0..CH3 VCXO, CH4..CH9 VCO2 */
-	bool			use_alt_clock_src;
-	bool			output_dis;
-	enum outp_drv_mode	driver_mode;
-	unsigned char		divider_phase;
-	unsigned short		channel_divider;
-	char			extended_name[16];
-};
-
-enum pll1_rzero_resistor {
-	RZERO_883_OHM,
-	RZERO_677_OHM,
-	RZERO_341_OHM,
-	RZERO_135_OHM,
-	RZERO_10_OHM,
-	RZERO_USE_EXT_RES = 8,
-};
-
-enum rpole2_resistor {
-	RPOLE2_900_OHM,
-	RPOLE2_450_OHM,
-	RPOLE2_300_OHM,
-	RPOLE2_225_OHM,
-};
-
-enum rzero_resistor {
-	RZERO_3250_OHM,
-	RZERO_2750_OHM,
-	RZERO_2250_OHM,
-	RZERO_2100_OHM,
-	RZERO_3000_OHM,
-	RZERO_2500_OHM,
-	RZERO_2000_OHM,
-	RZERO_1850_OHM,
-};
-
-enum cpole1_capacitor {
-	CPOLE1_0_PF,
-	CPOLE1_8_PF,
-	CPOLE1_16_PF,
-	CPOLE1_24_PF,
-	_CPOLE1_24_PF, /* place holder */
-	CPOLE1_32_PF,
-	CPOLE1_40_PF,
-	CPOLE1_48_PF,
-};
-
-/**
- * struct ad9523_platform_data - platform specific information
- *
- * @vcxo_freq: External VCXO frequency in Hz
- * @refa_diff_rcv_en: REFA differential/single-ended input selection.
- * @refb_diff_rcv_en: REFB differential/single-ended input selection.
- * @zd_in_diff_en: Zero Delay differential/single-ended input selection.
- * @osc_in_diff_en: OSC differential/ single-ended input selection.
- * @refa_cmos_neg_inp_en: REFA single-ended neg./pos. input enable.
- * @refb_cmos_neg_inp_en: REFB single-ended neg./pos. input enable.
- * @zd_in_cmos_neg_inp_en: Zero Delay single-ended neg./pos. input enable.
- * @osc_in_cmos_neg_inp_en: OSC single-ended neg./pos. input enable.
- * @refa_r_div: PLL1 10-bit REFA R divider.
- * @refb_r_div: PLL1 10-bit REFB R divider.
- * @pll1_feedback_div: PLL1 10-bit Feedback N divider.
- * @pll1_charge_pump_current_nA: Magnitude of PLL1 charge pump current (nA).
- * @zero_delay_mode_internal_en: Internal, external Zero Delay mode selection.
- * @osc_in_feedback_en: PLL1 feedback path, local feedback from
- *			the OSC_IN receiver or zero delay mode
- * @pll1_loop_filter_rzero: PLL1 Loop Filter Zero Resistor selection.
- * @ref_mode: Reference selection mode.
- * @pll2_charge_pump_current_nA: Magnitude of PLL2 charge pump current (nA).
- * @pll2_ndiv_a_cnt: PLL2 Feedback N-divider, A Counter, range 0..4.
- * @pll2_ndiv_b_cnt: PLL2 Feedback N-divider, B Counter, range 0..63.
- * @pll2_freq_doubler_en: PLL2 frequency doubler enable.
- * @pll2_r2_div: PLL2 R2 divider, range 0..31.
- * @pll2_vco_div_m1: VCO1 divider, range 3..5.
- * @pll2_vco_div_m2: VCO2 divider, range 3..5.
- * @rpole2: PLL2 loop filter Rpole resistor value.
- * @rzero: PLL2 loop filter Rzero resistor value.
- * @cpole1: PLL2 loop filter Cpole capacitor value.
- * @rzero_bypass_en: PLL2 loop filter Rzero bypass enable.
- * @num_channels: Array size of struct ad9523_channel_spec.
- * @channels: Pointer to channel array.
- * @name: Optional alternative iio device name.
- */
-
-struct ad9523_platform_data {
-	unsigned long vcxo_freq;
-
-	/* Differential/ Single-Ended Input Configuration */
-	bool				refa_diff_rcv_en;
-	bool				refb_diff_rcv_en;
-	bool				zd_in_diff_en;
-	bool				osc_in_diff_en;
-
-	/*
-	 * Valid if differential input disabled
-	 * if false defaults to pos input
-	 */
-	bool				refa_cmos_neg_inp_en;
-	bool				refb_cmos_neg_inp_en;
-	bool				zd_in_cmos_neg_inp_en;
-	bool				osc_in_cmos_neg_inp_en;
-
-	/* PLL1 Setting */
-	unsigned short			refa_r_div;
-	unsigned short			refb_r_div;
-	unsigned short			pll1_feedback_div;
-	unsigned short			pll1_charge_pump_current_nA;
-	bool				zero_delay_mode_internal_en;
-	bool				osc_in_feedback_en;
-	enum pll1_rzero_resistor	pll1_loop_filter_rzero;
-
-	/* Reference */
-	enum ref_sel_mode		ref_mode;
-
-	/* PLL2 Setting */
-	unsigned int			pll2_charge_pump_current_nA;
-	unsigned char			pll2_ndiv_a_cnt;
-	unsigned char			pll2_ndiv_b_cnt;
-	bool				pll2_freq_doubler_en;
-	unsigned char			pll2_r2_div;
-	unsigned char			pll2_vco_div_m1; /* 3..5 */
-	unsigned char			pll2_vco_div_m2; /* 3..5 */
-
-	/* Loop Filter PLL2 */
-	enum rpole2_resistor		rpole2;
-	enum rzero_resistor		rzero;
-	enum cpole1_capacitor		cpole1;
-	bool				rzero_bypass_en;
-
-	/* Output Channel Configuration */
-	int				num_channels;
-	struct ad9523_channel_spec	*channels;
-
-	char				name[SPI_NAME_SIZE];
-};
-
-#endif /* IIO_FREQUENCY_AD9523_H_ */

-- 
2.56.0

