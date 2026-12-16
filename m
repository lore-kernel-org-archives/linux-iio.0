Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420160;
	b=OBeWMws9Vo/BimViVPLCaIbyP1QbDhqtQTHxU9xH+nYzdQqfnzIWee+vlaHnub18nKfk
	 y5cClnFmH2Ki7drDfAyuN2wMerLQZnkp0/0Y1iy1DQM55zZ5jB1glHZcnmflt/MEGVTMj
	 ICJkAi+9xvFNJbpNzyrs0QzR48TA4YOSirMr+SnCAlaZvg3FWLbNcubiLRrsmW0iWxqGV
	 JN1SNwlb4/OlAOPWCyKLL3ZLrQy1oyYtS3DTUgN5DC7kliWI5vhk0r//KsoG8+YJAiZge
	 ByJwlKCZVPU4R274TFvtb67UoA5ecxbxaLQiOQYAFXQH3siE/bBTKdV5MifpkZl7Dcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420160;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ySJaZJyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=;
	b=Z2JtYmxWyK1qi5bHlKBAQZEuH0hzcbst0WXeZHiXT8F1C5qqgvfjAPgnLMF7QPyoaB50
	 OMp5jnfQvhJP7HN4FJjeIYz0sD0NA4gWGhsR0TQN5Ij3AZatgYQOXpwA8A9qa0y4nkxSR
	 5bvCd7IA0OY2I8eyi/EGUQNB9oVmregLzgzAxr8whIexbCLWJyf+k5TFAFUZco+NOknEC
	 vi22Tn3gfCKNGfUNwhM0DDckX2z9ZbhouWT8TP9wrFFbs7PE3tlJNX+2erfCNPpY9UacB
	 CL9Ksyv0CdjZSezHwntVfU2BN8qr5V3G3rml3Yk0lZYOjmhXzvLEj3hMX9HEzaN8U8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Bxcb1Y8R;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=omfXpCif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F703606A327;
	Wed, 16 Dec 2026 11:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F703606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Bxcb1Y8R;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=omfXpCif
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG89Ks41658481;
	Wed, 16 Dec 2026 06:22:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ySJaZJyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=; b=Bxcb1Y8
	R9OSAezlEKNB2MjI1hjFher34kc/CtYyvNzOdA02EjQu2OPro3nXLs82JM2sz9r6
	vnIJN6zJ2xrfGkGlCrt40EdzPTGf0TBA6oVgF6G47F6q0jt/9PdxyDKyoC62DyxC
	Up4c/hjWMGJP4/ElRpLNrYPFlUVy+m4BYPn/4Wv8ycrllnfq+/Ifttr7Dd0izImE
	VU5Ng/zpHW4ABwdhdMiu4BRYvtKv8BCIe+TnDmuzfAI5EjpPvmeeHgrwFrk4hMhL
	fDVH9PMB5gaBrinoaZR/9Bcwoej/1c3pY+Q7lxYk7CbjJrzr7t9rzC+mSmTSE2Hg
	DmYrgHs3NFA9Klw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ySJaZ
	JyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=; b=omfXpCifRkCaVGyUmf+It
	dzsvghSvYoFvzof6wqv+z2KTLfdnzZvsefZuozTJgn/LkHrid5UceqfWkFwuh7Z+
	m/KjABl3PqJvaJZBtBCLaBG9Xxoqbo5QxQCwpQ+97oA9DvaoHt6x0oVBhu9U0sQE
	FIgYf0snFDlM10lIsAGLOkUz6WmGmIYBcvbbUsyKMpCFSsLPxwtiI/WIbYi/r+pf
	PQHSDZcpynJ32+Cqr8Zf+3wx9fFxo5OcPhYQk8+tWhyvUg0//d1HOCsgZ5mKNB8t
	d9TDPgeO+5adH74p7MMvYvexiWYx40RUG3sYxS90x2WxQtoLVAhjl5+qB+MSun4L
	Q==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013049.outbound.protection.outlook.com [40.107.201.49])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8gv5n-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:34 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QXBTxPD+KcTUHNSJIcTkbpMlL9wH+zmmv0dSrw55FXH97M7dV34wywgkM9XWy7gIawUUWEccB5j61TB14Ln7Ku0cDgSN+xm2HAQopVBuRtTB6JngmBZER1sk9ZgHX2WE0RBPvHBmujGLQDIbELtEvOZssRKNWe8dXU+7tAGY3Eb/oHd8DIOKwG/eeCa8en0Qjp0YnF/lALzzfzkWXmuUwXIGj35dM/PIw7G6vqQaAcxL/fkuQVTYfqGRHUhwkF2hNX0xxHqAsIKz2xWCyEUr3YhnBpvtsaIl66Y6MqNMciQDiUB6mXlGUXCFtUMfltFSAnVz82jM+9ckApnehClMgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ySJaZJyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=;
 b=IMV7y5qaeLwRB7BKdeTSJHQrJRXjLfdsYtBmji9xzhAR0Qtu+Sht6Sddkm7SNGeuoeu4EECzlE7YWZZQYLW0LaDYYUpig1e5g/xq7aSCzrdBDxedy9aovb/6NbzVDKvRsP48tkfzZa7uM5LZIvZ0+JjI/pQ6wVWobdrFe4ruVS7OqJTu/ffziCWLDBqHb89GqQ+ZkMYOa0UjOtqHDP9lAJSRRPsAY5LxsvVvEYuKj8FgCp0lVWdyjeBE1XtKV5bcfESwwCy6SlFID55r7a7w350/2UGWax1dUyWLjGRneagM8j/NhFhcxyUdfV7LpbPaxO1f+eYOXWHrQY85KJssaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:31 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:31 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:31 +0000
Subject: [PATCH v3 1/9] dt-bindings: iio: adc: add AD7793 and similar ADCs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-1-e1f7fe5e40b4@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=8895;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=bLDQRQd+kpIkw99kQ63UynAEeFLdRjRSP0ZunNBAQ4c=;
 b=6qlLQnk30F6L+TBYp8xhdYsu2qA31J6uoFvzgpxIInAb314F2VuVeDYFcOHQYDiu0afrfww+Z
 MZ/xdRquVOrA3FcYmluDOzh2CNv0z4qyPzV29larfDJ/e24swfxq5IF
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0029.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: ebea3ce5-6b45-4342-07e3-08df5b66e00a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|5023799004|56012099006|6133799003|3023799007|13003099007|22082099003|18002099003|261026140227099003|261021135927099003|261022075727099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 tz7BJJRfmsIbej/OFgLE+g5vlLJyZ1grTEarSd7MD4/uKa879/CWDIp4TMOreib48/WXBhAYRyTnv81V3AdIaGgp+CCAKdpy9t/A8ut16KI7UBq67qbkxMhIP0Nep2KQAQYTtYayFHLIrR3dWjQzlQnPvkB4bKm+LmyAzRNDiDMUPeEnQ5yRrAzuIWYG0MuKasoqWViHrPgmOhn08D1jSCs23se4FPUB38A91bFvCzkFRTiXa2mzouWPrFaoF3HW+IBsL2hmLbp8IO0c9otDBcmMEvU00rBpoNf8OE4e6tMYfSi+GsE6gzHHyFyOkL1WLAC3CveUQfJnHdkhQUVtE1rhcpXr1+xdHxzOuZD/Lt7eoRiW1OBPRxYvIIl7mryXIVEKm/bJiBO7xXlz/mFTBFMcOCVx5hoOdgey6J5mgyjY7XWPRtrcBKNtJm59VIp0lrukN7aODgnAyT4dlBtmyDRmeAofcAyJ3R1NkjRbOS8cjqQgLarVTSHlsqxs/OUhPEMSpBLS5ZPy0KRPTAbT56gVR6o5LqhDmJnwwL0NOJ9vF/QU1XaImUWvwjR4dhMGwGex94KaASGs2V/kM4OV3y+zLD2JKn2J/jksZ611Dss=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(261026140227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?V1F0VjJTWUJaNDhZS292STU0MmxOTUNybVo1WHZsZE5GQ3prbXd0bnVEQ1dX?=
 =?utf-8?B?b0dGMGxwTGlab29pakZBRDZ0OXE5MUwvVjNNU1JMTWtWVDZKN0pHSkVOTUJI?=
 =?utf-8?B?NHRKY2R5dCtmNTdmTTBqeGdyYjByQnFnMXRlMGVFdHBUZ25qK1BIRitFdS8w?=
 =?utf-8?B?ZWxCNUcyUjBVRjdMK0g5Rm9iL3dmcGVtVFBqeUF3bHlJQ3NGR0VIc0t5UDBQ?=
 =?utf-8?B?RmJiQVZKMEc4eXRLeHY1b3U4Vm1XWHNpZENHSGJVYzFRZEVIb0JnZ0lPSWUv?=
 =?utf-8?B?SEJOSmV3YXE1U2dsanMxWWxvNmhIUzJhcFhZeHRoWFQxdWlvWXM3cG4wQnl3?=
 =?utf-8?B?M2FkRS9GaWVVVm11bHdGTFpvUmpCUUtYUm9MVTQwZm1NQkpmU1dTbkYxNVU3?=
 =?utf-8?B?Qzc1YmdrVGk1TkJJYWd2aVdqakFSU0RSRjZUN2xSbFdWNjlObXZIYVdkR0pD?=
 =?utf-8?B?MXk2Z25scnZPVzRyUldpSUhsN2hiNW5VY0NiNFMreDVRNStVNHNjU0RFTjl1?=
 =?utf-8?B?Z3J4cXd3dXoyUnpicG9jZisxN2pDbkpQbHl6NjZHdEp0WVovSzdEQWREY2Ja?=
 =?utf-8?B?ZHJoc2grTnRPS2tONEpqTVVxTFVuUkhGRHpraVJuaml2SmMvMjA1M2lZeHZ1?=
 =?utf-8?B?NG1UdmFqOHRQMFpKMHR3OW5IM2x1d1FSdllKRmRaVTk0MGIxUUVaUXlPUGVr?=
 =?utf-8?B?MWRRTXhlRlVWSGpteE5DTUZMYmt1Y25LdmwwY20yOUZoamxGeW5NRE1Jek5D?=
 =?utf-8?B?ZjZ1TExnTzkvOUhZSStpSHppUkFDWEwySXd6dldKZ0s1bUJaMU10bUJJSGk5?=
 =?utf-8?B?K0xHY2F1T0VjSlBWbmN1NDhtOFhpZnEvMDhzWHprdnlwMUF1enRVbWNacU5V?=
 =?utf-8?B?b05BV1ltdGN3emtFbTNDM2xNbGpXYitta1N0TWVxOVNLZi9LNExWTmcxdlpz?=
 =?utf-8?B?TW81MkVuT0ZtazRnWkpaK1VCbWtDRC9Sc0FybEZEZHo3R21tcWtsS3pnTHFS?=
 =?utf-8?B?WVgvb0EyZVJ6RkZteFZaUlBMNnl6VkxjZE9sb0FLZ3U2ckEvQW9ha0tZeFVq?=
 =?utf-8?B?V0Nmc1VscU9kM2ZDT0cwN3gxZTBVN1Zod3FjMzNYbE5GbndhUThOWUxqMlRC?=
 =?utf-8?B?cG94c0kvMlV1QTBFeWRiZHFlN2hnR01pZ1FMZ1JTd2ZQVU5oQmxKUjJmbmhN?=
 =?utf-8?B?dXFMSllCNld4anI0WFl5S1dERHdzRm9oc20xQzk1T2pndVR2UWRZSlllN05T?=
 =?utf-8?B?bG9hU21xRFNOUnMwZ2liTFdFWnpSUmhqcjBuSWhSNDdnOFFtdktLSTQyMDZJ?=
 =?utf-8?B?eHd4TzM4Uk42Skk5YWVra1FXVVdvOUlXNGhQUTdwcVJwalpUQWlBOE9wSHl5?=
 =?utf-8?B?OE5JZjA5NGZXUHJQT0dDZG9MME1hSnJwUEJqTHVCZUxlWC9VYXMvcXVacU1h?=
 =?utf-8?B?MkR4M2R4TUJUbVpRY1hjTmZzZXlSVUp2MzV5aG5MV3A4eFlFUUIvU0pHQlMw?=
 =?utf-8?B?cHo5YkdLanp2RmFZVk1Kdjk0WmVKQU9kZCtvOXo4NE1ialhjbC9nRHJ5NnQr?=
 =?utf-8?B?WTc3YnRDdHZ6Sis3N2VqY3ZyS09BR3c0N1orYWoyZ2o2N3RTQm45VTl1eFBN?=
 =?utf-8?B?Y1grTmVmK3FhSkFPMVErLzRuRnY1REZYSHRvYW5hdTlBYnQvMmRhNEZ0MG1R?=
 =?utf-8?B?bnJBTHBydnlBTkdCdlI0Y0JaZ1BuV01xZkdjbzUyZDJaQ1FwdG0vMFZvNWd6?=
 =?utf-8?B?Qll4TDI0b2libDJlL0VRTDA0dktFYnMyUVR5UmtHMHl2elplMDZ6VUZtRjl6?=
 =?utf-8?B?cFppd3orR3dBTVRxek9jdkxnQUg4RVo1L2hmV1ZyNWpmbGxxOUEvWWQ2YnBs?=
 =?utf-8?B?bWNGMW5zbTNnVGhoTElyTUordFovcUJCOUxJREJHdnFiemNhU0hqeUppM0g5?=
 =?utf-8?B?anduS2pJdVBieWdxaTcxbHl0S2hYSFZxMnF1Ym1jL3c0VzlWeHZCOUpaV05E?=
 =?utf-8?B?QWg3Rm9FaTVOT05sUzFFSnRmQVQwVis0R0JLanVPcGZ3SXA5WDFYQzY0U1Ny?=
 =?utf-8?B?L2M2Y2k1SnRFUUxnSG9BYnMwVE1WNGVDL0dIR20wUC9mQ0dRRUQ3djN5L0gy?=
 =?utf-8?B?R1JVZCtsUW16d2ora1BSQWdCRGx4Yi9ma2xaMk5weDV6aTBuUmRUWEJqeEIz?=
 =?utf-8?B?SGNMMm04OEVoWllWZGpBNmR6OE1Ca1BXQXk1RVNOdk9ZTFd1dEt5Z1hkVHIw?=
 =?utf-8?B?MmFsOGxncjdMSkEzUE1HUFdPeTBOejRJMS9qUmM3S2pTYXlsQ2lmZ3l1V0RG?=
 =?utf-8?B?OENuRjM2NTNLZG8wWjlCV21ndmRKWHFlcHY4aU5TWERSZCt5MnpOUT09?=
X-Exchange-RoutingPolicyChecked:
	m3D/ZDOywhsyMsdnuaFZvjzgYLg8jJmX2xbVbBfGwwOukOCe2sY9okCZFpi8CUK9zxgRVQqLJP0041vDSBL6to7BjAL85zW98HZ848ugvv7timI5VHqgY7Tsx9NS9ydYfQn43+lVRcvnEiV119/ogu4mGlPja/UjsiwPxiyEY/667yRnBCUOMb7FeEiv7/nvpbkADT0e3AY1Fjs4y5s09e6SlwpASxo/fha8WkAJEj+aaaBS+f2XIZYbyxwXHpgkHxdMJQIpTO+BuHP1DGD21x9j8k1N9GGMJmtlrmRxZ+XLUbzzxuCWNryWeia4IZuesdjgxyYeN2LMwganDYyVkg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebea3ce5-6b45-4342-07e3-08df5b66e00a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:31.5651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1dwoHL6Acwvar1/nSGJ7miHGbM/LZfzt5klwPkwqBKlu26jyF+HPJOI5i4J4w+VfFL1xzd/tYUYUwoSZJ7B3/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-ORIG-GUID: MCxf50Zqh_NpbD2_2ND_7QXXNreV-Hcx
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b22747a cx=c_pps
 a=Yfwwr8Yczqb7c+94X7Exug==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=iRHHsuLH0UZ76JoTv14A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXz+W0G6/Eedkq
 zx3FJKq8eyFzCFEiC3Ns+DuTgz0/orSyk3EML3meGKhesjOFcDnfy3woCR2l4/3srI+CICIBLBe
 op+DjSgh+ZH/SAl////BekNB7bhmHLTFrNNZZB6MdYsAZaSjRs3EQMjwuTu6l+8eDxxTsM5Tr6a
 LwsNmSNIB4Sx9tvQ1orVjtkGv7xMXSoyjnpvk23Fq9JHM8t5+LQsrnaMPkd1DiGzqBboFXAuTk3
 ktJucXgkPbQwsvR+d1FpR59zMgSOvT8JF8KWpZTX549PMp9+O5sOPMSZDPArC/9dr+a+avprIhe
 KCMUU3jY5GWWlfli9Nw8drzNVxt9NPAnzLDACgwB2u0Zrzcl0fstEPR6Gvm8KSk0EA19mJxgPhv
 36Mc7GJ2wjERrNTm6JfSvO8h2UnkYAQ+yITPupJ0o/Chu5YfJtvVuR5Ot14cKRaAyRcZXxNan40
 BbNdk7n5HcxtPjviOgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX3I/Fiyg1f+ui
 Cm66rmttj5aZLgSHDj13mvUgrrzL1NJP5AuEVER5HgPTjOy9nl17tmoLxxyzbfLaDsMbMmJvrcO
 rKLSqyF+papCNp7hXkKuT/c1kO0Rms30wJwr95P30zGJDs3fRzyJ
X-Proofpoint-GUID: MCxf50Zqh_NpbD2_2ND_7QXXNreV-Hcx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

Add a binding for the AD7785, AD7792, AD7793, AD7794, AD7795, AD7796,
AD7797, AD7798 and AD7799 low power sigma-delta ADCs. The driver has
supported these parts for a long time, but only through platform data.

The ADC reference is described by which supplies are present: REFIN
(REFIN1 on the AD7794/AD7795), then REFIN2, and otherwise the internal
1.17 V reference. In the same way, an external clock on the CLK pin is
used if one is given, and the internal 64 kHz clock otherwise.

The remaining properties describe how the analog front end is wired:
whether the source impedance is low enough for the inputs to be used
unbuffered, unipolar or bipolar coding, the bias voltage generator and
the excitation current sources.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++++++++++
 MAINTAINERS                                        |  10 +
 2 files changed, 238 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
new file mode 100644
index 000000000000..c5388e95030d
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
@@ -0,0 +1,228 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/adi,ad7793.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices AD7793 and similar sigma-delta ADCs
+
+maintainers:
+  - Michael Hennerich <michael.hennerich@analog.com>
+  - Nuno Sá <nuno.sa@analog.com>
+
+description:
+  Low power, low noise sigma-delta ADCs with an SPI interface.
+
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7785.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7792_7793.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7794_7795.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7796_7797.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7798_7799.pdf
+
+properties:
+  compatible:
+    enum:
+      - adi,ad7785
+      - adi,ad7792
+      - adi,ad7793
+      - adi,ad7794
+      - adi,ad7795
+      - adi,ad7796
+      - adi,ad7797
+      - adi,ad7798
+      - adi,ad7799
+
+  reg:
+    maxItems: 1
+
+  spi-cpol: true
+
+  spi-cpha: true
+
+  clocks:
+    description:
+      External clock connected to the CLK pin. Either 64 kHz, or 128 kHz in
+      which case it gets divided by 2 internally. If not present, the internal
+      64 kHz clock is used.
+    maxItems: 1
+
+  interrupts:
+    description: Interrupt connected to the DOUT/RDY pin.
+    maxItems: 1
+
+  rdy-gpios:
+    description:
+      GPIO reading the DOUT/RDY line. DOUT/RDY also toggles during SPI
+      transfers, which usually triggers spurious interrupts. Reading this GPIO
+      allows to tell those apart from real conversion done events.
+    maxItems: 1
+
+  avdd-supply: true
+
+  dvdd-supply: true
+
+  refin-supply:
+    description:
+      External reference applied between REFIN(+) and REFIN(-), or between
+      REFIN1(+) and REFIN1(-) on the AD7794 and AD7795. If present, it is used
+      as the ADC reference. If neither refin-supply nor refin2-supply are
+      present, the internal 1.17 V reference is used.
+
+  refin2-supply:
+    description:
+      External reference applied between REFIN2(+) and REFIN2(-). Used as the
+      ADC reference if refin-supply is not present.
+
+  bipolar:
+    $ref: /schemas/iio/adc/adc.yaml#/properties/bipolar
+
+  adi,low-source-impedance:
+    description:
+      The source impedance in front of the analog inputs is low enough for
+      them to be operated in unbuffered mode. Unbuffered mode reduces the power
+      consumption and allows the inputs to go from 30 mV below GND to 30 mV
+      above AVDD, while buffered mode needs 100 mV of headroom to the supply
+      rails but tolerates higher source impedances.
+    type: boolean
+
+  adi,vbias-pin:
+    description:
+      Negative analog input (AINx(-)) to bias to AVDD / 2 with the bias voltage
+      generator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ain1, ain2, ain3]
+
+  adi,vbias-boost-enable:
+    description:
+      Increase the current of the bias voltage generator, reducing its power-up
+      time.
+    type: boolean
+
+  adi,excitation-current-microamp:
+    description:
+      Enables the excitation current sources IEXC1 and IEXC2. Both are always
+      enabled together and set to this same value. Where each one is connected
+      is given by adi,excitation-pins.
+    enum: [10, 210, 1000]
+
+  adi,excitation-pins:
+    description:
+      Output pins the excitation current sources IEXC1 and IEXC2 are routed
+      to, in that order. The default routes IEXC1 to IOUT1 and IEXC2 to IOUT2.
+      Both sources can be routed to the same pin, which then outputs twice the
+      configured current. This is not allowed when
+      adi,excitation-current-microamp is 1000.
+    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
+    minItems: 2
+    maxItems: 2
+    items:
+      enum: [iout1, iout2]
+    default: [iout1, iout2]
+
+dependencies:
+  adi,vbias-boost-enable: [ 'adi,vbias-pin' ]
+  adi,excitation-pins: [ 'adi,excitation-current-microamp' ]
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - avdd-supply
+  - dvdd-supply
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      properties:
+        adi,excitation-current-microamp:
+          const: 1000
+      required:
+        - adi,excitation-current-microamp
+    then:
+      properties:
+        adi,excitation-pins:
+          oneOf:
+            - items:
+                - const: iout1
+                - const: iout2
+            - items:
+                - const: iout2
+                - const: iout1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7785
+              - adi,ad7792
+              - adi,ad7793
+    then:
+      properties:
+        refin2-supply: false
+        adi,vbias-pin:
+          enum: [ain1, ain2]
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7796
+              - adi,ad7797
+              - adi,ad7798
+              - adi,ad7799
+    then:
+      properties:
+        refin2-supply: false
+        adi,vbias-pin: false
+        adi,vbias-boost-enable: false
+        adi,excitation-current-microamp: false
+        adi,excitation-pins: false
+      required:
+        - refin-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7796
+              - adi,ad7797
+    then:
+      properties:
+        adi,low-source-impedance: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7798
+              - adi,ad7799
+    then:
+      properties:
+        clocks: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@0 {
+            compatible = "adi,ad7793";
+            reg = <0>;
+            spi-max-frequency = <5000000>;
+            spi-cpol;
+            spi-cpha;
+            interrupts = <25 IRQ_TYPE_EDGE_FALLING>;
+            interrupt-parent = <&gpio>;
+            avdd-supply = <&avdd>;
+            dvdd-supply = <&dvdd>;
+            refin-supply = <&vref>;
+            adi,vbias-pin = "ain2";
+            adi,excitation-current-microamp = <210>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 857422d8fd65..5c24890b2f4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1730,6 +1730,16 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7780.yaml
 F:	drivers/iio/adc/ad7780.c
 
+ANALOG DEVICES INC AD7793 DRIVER
+M:	Michael Hennerich <Michael.Hennerich@analog.com>
+M:	Nuno Sá <nuno.sa@analog.com>
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
+F:	drivers/iio/adc/ad7793.c
+F:	include/linux/platform_data/ad7793.h
+
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>

-- 
2.56.1

