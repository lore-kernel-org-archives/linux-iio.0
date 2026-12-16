Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429184;
	b=hVGp0hoP8uIGOHEyyA8bBBypjXyn97iZOvHrE94ShHQbJsdDiaaFOVZJ6U6yc1/AzcEB
	 GT41qmEYmp9aAD20rTZq1PoDdw/YJroHQMilYVqq6Uw5vv2CCUI0PEiaZ8nano14Lj3S7
	 jEID3aLeRnHFzdxcelFFcYbMsMQDCx36e/+fibeXdIst9+wksqNjCjm58j2dncrx+f3hW
	 CUl41/+4dC0xa1CriRHLfk3dKvnvrrzHkcapZQiRNuvGuXppWk61FyQlMoKDyaPbKRVfL
	 tfiryT+OP3xdgtGEeyF2n1OdUvT4cWrmP1IQKsDY5ML7iVcmdLTmpw26/YCaxNqXNpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429184;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wu0KwKGhOhM+ZR2fiKaBbxnRBuubaKOny0R3PfmIlGM=;
	b=KIuNQzaG7H6417GRNlKXsFi3avM+Cjb0tlHn1agLoJ/qlM84A3IudMo1iKwlKb8o6bWC
	 GpU69FKKLKplDmlOgre0kRL57rOj+aUsGbMInewQaVDqsbaS5F6PFugE1hYI8W8V2qG8I
	 NXsJjafRarkloM4/bgLQeYk1nLee7tRx0oLvYd/b3rmFE0KKDgm+rEyt9WdiYY71cc1bD
	 YdmCnZbQLlf7VRCXTAx0d5J7nW6bC3rhF8aDQX77N00cRHqXsm6GLyXI7p1LgouSypi9V
	 6fYkHuFKF8fXZjzKWRbvBLBV0uin+fk4RyQ1vNa/JeDRMZbGAbYg2x3iLbJJYpcpLUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CW9v6lTb;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cRx8pndi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47458606A31D;
	Wed, 16 Dec 2026 13:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47458606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CW9v6lTb;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cRx8pndi
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBeBKd425795;
	Wed, 16 Dec 2026 08:52:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=wu0KwKGhOhM+ZR2fiKaBbxnRBuubaKOny0R3PfmIlGM=; b=CW9v6lT
	bJKs6wqwL/qV1oW9duUaqbGaudQcnAf5Bud/UCTAMkHlCbhMFsThRJKcFF7Xv+wc
	sCGH87f1UumiLT80zxn17C5AB+WCcERBSFF23VvHU56noQ+ht/L0Pqfx5ZQ6NbEr
	nvudGj0jhT27Opd9NEDUomhkI5lwd4QmfWeQV9sEol05pPVt8k3KV/zWOOJt85Be
	RWkDmvftuqkgt9wAZb8XCgPLCvfBr/jIYjaZHUNU0+HCLqmtXUxdVCULXY+672nt
	fwdMZBWzbieMscJp1Ola7eyrpO/iFHo/qo5gzjGMwKh1ChjQRQM4nWqjkH1mZCGG
	WL4vf0mw4201qkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=wu0Kw
	KGhOhM+ZR2fiKaBbxnRBuubaKOny0R3PfmIlGM=; b=cRx8pndibNwyb1QxZHs3Y
	XpV4FqhblTa2pa/8f7NP4SnsRp19QJKM5jU+cD+GgxpsGk+XGbggquOe4ZGWzOz2
	jiguV3siyikOgeqruTxD9ipMadk6MQHDfSANCiUkgsw4Ex1vgK43/7RM6MpfiDAO
	XrUY+XpsLup4qrT2fcN8/g1IUCItbTuEBkuQPORzifcLwgiSpcqgPPCspKAbFvjr
	j84xfRjmAdnHujx4B61wcvstT0hYwtU+/3IV4XxuzZAJFykhCXNIAum+YGYEEw6i
	CMLwv2jnTFglaOB2mwk5drHSsULgwhKOod5QYovTnsUzDJpyijVsaZwgQralu8VL
	Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010042.outbound.protection.outlook.com [52.101.46.42])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfqqj6-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:52:55 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZibwiNQ08Nt7t5kBUBSgrVIYCKNhJoGxwtRRMjkCPu02olhM2YwUFLblHx/D3bIpHA0gywYHSvRJ/8yC5G9h+8gqwWQE7ZLIZ8CIOniv991WhvMxw3MNRdqODfVVbLb4oXINHs/8shPIAg1aDaDtwuKf+WOhGuSsV4pFI3f3ptSn7I5047rR5K6V5+2Z0SLkWrQvqT4EFPlBMPnsgMz08n4Lk7eaBTPWRCN59agrZDIjDdkDWbmwmSNdW2WbCVhfQz/98H1i5BZHNXbN5l9rDI4TxNSIh7ZjZX+glFl5BVBrVkyQS+AuYnWfGTXBRUG2OAOvct4ClhiAdbBGcwRH3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wu0KwKGhOhM+ZR2fiKaBbxnRBuubaKOny0R3PfmIlGM=;
 b=ibQo8FYQRq48tTxiYUTXyXBbm4d/w//rQmTg9Q2KJoFD88PMa50FvMovutfBim0yZ4cyEFtPfetU/f+RNjZi1qgAOxqOJiYWZysvBoJ7lzrxRNkOu8l7DttOVjBegZhcoaZ9rbgCI0FLkxxVJtauig3U0HlTBEjicEEb+8tMHgZY6z5f0kiCf99YU6OMk4+2/cNRBAL6o8dABMGe9zBISctluqjue0C18xP38PCdt7WGoCokBv7p2M2Pt/GAwThbu5FhusP0nGoW6x/5+WKdOAsiDCAp9tBqTl4U2OA0z53VwjWh0oaQRY0RsrA/MHTDU4+YpwNVq/9AOfKEIsBMqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ0PR03MB6549.namprd03.prod.outlook.com (2603:10b6:a03:386::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:52:52 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:52:52 +0000
Date: Wed, 16 Dec 2026 13:52:48 +0000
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
Message-ID: <20261216135248.4eb6b42b6b3b4902@analog.com>
In-Reply-To: <20261216131125.5121c628170d304f@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <20261216131125.5121c628170d304f@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0013.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ0PR03MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e9acb88-b533-47ae-d8e5-08df5b7be0cd
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|56012099006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261021135927099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 ZdnSOJk5ee2YjlHGCS+FP6+Caj04RMOukjtuWcVR934hBOvlq+S3IGUOW93auFSlv52IGJ3DBKBK0x+XJW5Za48r669CEFwLXMAWTGkZPK+1Kvr4LzNFietuwMvzM+CGMQO3WYxrPmR9xMFJ6XnL9n8bn5mJC7WW2hqkIIrUulvY+c/XJyB6q5jl01Ge4tzupKGq8ATZ6XeDl0BuXNpceTeRCtVlTZhQXPHh76k87/Cx8XtJbcCwqdRP6leBarn8B+JU/Fh+UU59wVj/h+1zy9cmpef1BWEmbEDuqjYk4nZpZ9DH+v7JGn7PswuPgvw0JmTAxayl8Nonf6PIjPIXQApLWFqeASXDZG8sIBLSgbYSM9DlW70HNMJ3i0fh1/wFaI19DtK7O9NA8v1WX1fQOdw+Eux4CGxeF5DMmK5SOtzAdScnaNcCLdNk/2Zvpr0/+KRstkflxocK7q/kkPoTEAoCPTE1lsrGadmq06VUMv7VqmLIJUvj2GCDEdhx45pQBewKVLsgd8XckGFMXKyFitQcozwF1zTuVX18hGeo73JyVYdWXTTmluTGWGxoZh4FGRNjOVTfwLFO8mD/xwkZ+K8z/HdcxE/0QI2+Kiy+iQLzfSBqbAlU1CF1lFc5x278nt2BthWvMjC9sOZBfEFrPim85ooMYHABehQIQEXOi3o=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261021135927099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dHFhMERSc3o5MHNSdGdmN2xyQTFlTVJzMWk2Z1FtaHF0aHduSkpvNEtxMFZ1?=
 =?utf-8?B?OEU1SSs2KzBhVjdoOC80L01zZGtXM3o3OW50KzBENHFGMEJhUy8vR1pOMVNn?=
 =?utf-8?B?VFVMbW84V1M1TjVtcFZGRTlBQ2t3S1IvRDV3aGdvM3pweWlrZ29ZWm43ZWx1?=
 =?utf-8?B?N2I4WEY4TmxoM1RuK1l4UHpLMnJVTGR1cUIwMUVQRENaaTNIdUwrWjJEZUwv?=
 =?utf-8?B?QXplNkYrSzYydW9EQnNLdU8wcm1oK21OSjU1RDQ0OEtzUlV6NnNZUjJmRmVI?=
 =?utf-8?B?TlNYWGVVV1pzSnQvQUZFNCs1Mk96cGlyeXBmQnEwKzJwUmxOOE1Ja2FmWXl0?=
 =?utf-8?B?dlB5WEpLdzdOWnd0ZmZ5MFQ0eU9NM2JVc3hqRi85dy8xcHdSM3R0aGNwK043?=
 =?utf-8?B?TE9vN0xjK2VRckVUM0RVN1FEdGRXdHJ4TDdSTldNYlRWT05UMGUxdXlxOTFy?=
 =?utf-8?B?Sm8wTFBoUWViUytpcWU4a2JaUFVZQjZhOW9SSW56dVo3M3oybFJvRUpIcStn?=
 =?utf-8?B?bDVqamI5RlVMY1Z4UDkrV2RPTjMxUVhFSXFucTVIcS9EWVhmbW1Fd0pxSlRL?=
 =?utf-8?B?MjFQaFZyQmYyY1ovZi8yUGtVQ2dwN3FFWHIwbzBPU01MaE8wbkpKZzNlZUdh?=
 =?utf-8?B?eGI0elpSR2Y5YkcxZ3U1aGhiUHVlY1JDL0FJSVo1aHVMeTdxdmJ4OXV3Rjcr?=
 =?utf-8?B?Mm0rYTdMQ1ZOekY3ckh3TlF5eVZ0elVKSTNBRkZZbzM4ZXFSWVR2S2xtcENH?=
 =?utf-8?B?SEZpU2NhaG10SUIxRW1CQXpOVVlaVWdoWVpuVTk5dzBaSzgyblIzNlNEWnln?=
 =?utf-8?B?bWN1NTdzaHUxdno1R1JibVNnR1hYZ29kYW03RkdaUlVaV0lGTkJqRXYxWmV3?=
 =?utf-8?B?ekh1Nkwrb1JmUklKbU5KU3Z6ZXJpTllLTmo4K2pEbVJ4SUEvSlhtTG9SVmM3?=
 =?utf-8?B?SEVBcnIrQ2hxNUVlNHJLMTRRUUFVenJiN1p3ZVJtNDBhVC9WNE91ZGpJWmla?=
 =?utf-8?B?cHlHU0hRQjg4TzNrMW9uTk9SRkZXTU5UeVBaVThqTlFvSHM3cHdXQ2lLc1Qw?=
 =?utf-8?B?N3g4RHBLY3BNbzBGQ3BnYi8wVlhVYVIramZ6YWlxWjkzTzV2REtwdEpxYWI2?=
 =?utf-8?B?ZlNsZ2FXS3YwcDlhTTVYRWNmM24ydXFSdXEzbXN6bGI3MCtSSFgrZ1FqOURG?=
 =?utf-8?B?eElYL01nQ3l4RmFtVDNUWllLSE92aUlEYk1tMFNzWFpUQlZIMFptZ0hpYVFs?=
 =?utf-8?B?NVpFc1BQdy9haGtNNm9PNmRISVZ0Yjhjc2NUZHFBemV4ZXlMVjdJcDJqUXdX?=
 =?utf-8?B?L25jNFc3T0ZXTFlydVViVS92L2Nxd1c3Nm85Qis2QlBvK2ZKeWp5YlBUMDda?=
 =?utf-8?B?YXVQWXdRZmd5Q2lRWDcwWFVMR2xodGhjakI3aWtBanpWOW9weXN0Wko3ekxs?=
 =?utf-8?B?R3lZTkp6WE5hai9uU21jYVBCeW1tcEwvYXJCRVRRQXpaV1pIZEQ1SVg1UGNW?=
 =?utf-8?B?VUI2S3lKWi91TUVveUxGTUlCRDY0bEhxVklTaHRycDBoQWVVcVM4QzdXVTJy?=
 =?utf-8?B?Q0hhRFRRck92U1lLSzZhWDI5aFlWSlBHNFhzcWhrWnJpZlY1bHJBNnAwUG0y?=
 =?utf-8?B?R1ZpcVRHKytOaEZOWm11RUtOaXNHWTUvb01Sd3dnUk51NERuakVQT1FpSHRJ?=
 =?utf-8?B?WnhOWC83c2xSaGx1T2hob0MyUW1JQzVBcmg1ckpCWFBBZDhhVmRHS3Y5cEFo?=
 =?utf-8?B?a1hhK1RGaTR1aWF1V1RQc0VqYkpBUXNUSElOeUp6THYwR2tDbHRpL3I2RGoz?=
 =?utf-8?B?WlFLMTYzdE1KbVlPYjVyT3JubGJZN056TVp4bFlldWVEUElTdzlkUlljWlY0?=
 =?utf-8?B?RXBYRUhLbHFsQzVYMUpQd0llT2MxN1FKZDc1YnBXbTlHcFNTR1IxL3BSNzlG?=
 =?utf-8?B?RXJpQ2l1NkZuRE5pcVNjTlhqTUMxWGxLK2Nydk1nL0VaREVudWo0aU00OEIy?=
 =?utf-8?B?d21PNE1XY29HK3ZiM0VweEFSb29KaEx5cDRRczJFV21kdWZ5OCtUWE1rNFRE?=
 =?utf-8?B?WmlJNFpEREtNR1FDQXlqSURGamFOWjJ0d2JxR05OR1FyaTVUNzJCRlJQQ09i?=
 =?utf-8?B?ZWxSWlpHL0xEYVhyODQwTzlRRk5uRnJlME5LNHdOb3laVDlCdy9nNmZ4NklQ?=
 =?utf-8?B?WjZYc1FweHE5R0pIaXBtZEh1MmdHemhJZUJqNEtjU1NVZ0p6U292UFBKU3Fh?=
 =?utf-8?B?ZUlNRUVGYzhQWHozQlA2ZEt1TE9mYzJMSUJKTlpDUkhmb0h5YVhNV1lwelNG?=
 =?utf-8?B?TDNlT2JOVkxua3pha0I3T0JvQzEzcEJ1RlJOcnlYU09yZTF1bnhNUT09?=
X-Exchange-RoutingPolicyChecked:
	OnrWzGj2OhL6ldm7K3/qj3W63auuwOTDyFSo7WLBK+gOXl01y/5hgaHuteUqCqczJd+1u26J5ITqDeZbS91hAmmdgebION0KqvYKIluk6RU26F3soABxyDX+M8Z0bkFtrxl2bpussiOogkyGIZy8iDiLH1N7rCUKVD7UknXY5bpdCorjpte8JkoOCBHcV2WOvYyDgMLQm9iUIjlZ18af9BN/+mL/sJid1K+WHwwStVQGW5Ub4gm3L7ZK7A3QwPEjLmpIV1fr9ZNp8zWMkX/w+JcGGibGTGMtW1hoAmiMisij4K6ewYkNgkkcoiCM+oDq3Lvyarxiqsg4dhMu/kp3rA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e9acb88-b533-47ae-d8e5-08df5b7be0cd
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:52:52.1850
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bHzVHLg8Mb4YT5RTpOP9AvKYWg4/luvpP3egmCrXq1C0m+r9a//XFVWgK/K7P5sOieK+LHN8YHlPr2qofXQo9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6549
X-Proofpoint-GUID: Fco-xi3Z9AUVt8VJzrNm7xzAOLvZ5yCk
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b2297b7 cx=c_pps
 a=kAM6CeFpMxeFc5AoNv8A9w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=E891vtAaVg4glKrAhVIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Fco-xi3Z9AUVt8VJzrNm7xzAOLvZ5yCk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX5+6lTixl8Mg5
 BS7j0dNZW4Ve160EBtDlQuwmvP5hSWLlDxqny4HoQa1xS0hbuKRrSAks1P5sijkAtFvn6Lo2iAZ
 WJ2VmgHnKeXf+MpdigOt8nEmdUNmtIPvjGlKNAbofM9hhH58W8thgHjMG6m+heNBz9pXsjTA2G+
 0p6TI3s9NgR1dWFpd1gV1G0SG8oWEboBbAp5C/mbY8vAaB5rE6lgEG0+5PPgZivT7B7W7ccYKHx
 uQzZU/G4j9euzQjPRtQ1EWUTqIyvmykPvQmVghPsFBMiRKhmZZIckp8QJRnV6kDGsU3pnIvoL5q
 saRKEQwI1h1uNER41nfzmNVJGN6op/DGSvSHW9N1bG0UXYrSfpGz6+RH8XvWKrcWhd8bIh9QWzE
 9JU4ktJPDIOpmJzjtOa/UG47GV8HqdOPISlq1ngA6jPGOCftVcPoovep3Hm6zWRH3pr9yJmwdk5
 lLdw6ZOxmFHj91VlZBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX+OJ8cZcduC0C
 QcZSTd3+KuPs4km8+Re6Ci876QM2GgQATrhiWt9oErvXv5z2w1Fjrkoo5eEnUSh/tjquj1SAD7s
 1DlIYa6WtU3ufIIfu4NFBspcBS9Tm60xWhDK9ujOVDpj2N+KGSVL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160055

On Wed, 16 Dec 2026 13:11:25 +0000, Nuno Sá wrote:
> On Wed, 16 Dec 2026 09:51:25 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > 
> > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > +	{
> > > > > > > +		.name = "calibphase",  
> > > > > > 
> > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > second user of it though...  
> > > > >
> > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > Then, maybe I could have it documented under:
> > > > >
> > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > 
> > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > mask. Up to Jonathan though.
> > > 
> > > This one is 'natural' enough that I think that is a good idea.
> > > However I think we just ran out of space.
> > > So we'd need to add a new set of info_mask_* and the available
> > > counter parts.
> > > 
> > > I don't have a particularly clean solution for that.
> > > 
> > > Can either go u64 for each of them and have to bounce
> > > them through bitmap_from_u64() to use the iterators or
> > > add more unsigned longs.  I guess the first 32 lasted us
> > > quite a while so another 32 bits should take us through
> > > a few years.  After that we'll have to just add additional
> > > elements and have some.  So my preference is use u64 and
> > > have slightly more complex core code and set with BIT_ULL()
> > > for the upper bits.
> > > 
> > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > no impact on 64 bit systems.
> > > 
> > > Whilst I have been assuming we'd need to do that sooner or later
> > > it feels a bit mean to make it Rodrigo's problem.
> >
> > I would not bother. However, read_raw() and write_raw() callbacks use:
> >
> > 	long mask
>
> Indeed that's a problem. Not the first time we get hit by something like
> this. I know it's not very encouraged (new typedefs) but for things like
> this I really think having a specific type would make sense. Then we
> could change this one place.

Ok, not the same problem in here! long mask is not BIT(mask) :). Still having our
own type and helpers to handle masks could still make sense.

>
> Since your series also touches this, It is the same story with clock rates. If
> we had it like
>
> typedef unsigned_long clkrate_hz (name does not matter much)
>
> Moving unsigned long to long long would be much easier without having to
> care with all the providers callbacks.
>
> Something that would be future proof would be:
>
> typedef struct {
> 	DECLARE_BITMAP(bits, IIO_CHAN_INFO_MAX);
> } iio_info_mask_t;
>
> But bitmap would not go well with how we normally statically define our masks
> (I think it could be done with some nasty/tricky helper macros though).
>
> But,
>
> typedef u64 iio_info_mask_t
>
> could still be reasonable, even more if with time we have
> helpers/accessors in core so drivers don't directly mess with it. That
> way, it would give us more freedom to change things again if we need
> (without having to care with a ton of users - assuming we do things
> right of course :)). 
>
> >
> > as parameter. That would be a massive refactoring, unless new callbacks
> > are introduced and the old ones deprecated. Maybe that would require a
> > separate patch series. And I suppose it would need to be done carefully,
> > for instance, instead of using val and val2, I would have an "union iio_val"
> > to cover multiple formats in a single type, rather than having this integer
> > breakdown.
>
> I mean, I don't see any other way right? Either we do something
> incremental with new callbacks for a new info type (even if "raw" u64)
> or just one massive patch converting all users to u64 followed by
> Jonathan's suggestion.
>
> What seems to be clear is that this is something we'll have to handle
> sooner or later.
>
> And FWIW, if we end up in the "big conversion" train, I can help with
> some of them.
>
> - Nuno Sá
>
> > With all the above, that might be too much for now.
> >
> > > 
> > > Of course, maybe I can't count and we aren't there yet.
> > > 
> > > Jonathan
> > > 
> >
> > -- 
> > Kind regards,
> >
> > Rodrigo Alencar

