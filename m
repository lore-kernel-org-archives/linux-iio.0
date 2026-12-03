Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290649;
	b=S6u1VMuFrMq4X7mbtAd3vvfx/kobmac31HM1z/bcNyjxNfy6VLxkz15EeFoQ7oHJyYMs
	 jhZwFoWIs18fm3IZpGyINC4Tqt9dqhyom07f8p5pS2Gh2x/r51VQETJxQmliTk0jG/taj
	 XP5JNQNukFdZCA7DLIqDqskmBWgiyIjfCNifaSXhBnz3v6+Wj7ihzwWlrq+MfNX6gm1Sf
	 ++9l7sUVLKvPxju3hDFmzgFurlsNxZRRMzEY7KYtEe50K2o1ktE/ibyjoO+giscuGIsDb
	 rH475eNsJ0BKM0Sqz/mKb+YexKJGGF7kOoH3VbO3Vrj1yD4Oe/2T7ia+hrcMS+JHivQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290649;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TKjfCA73gs5JVLl1vMS7WOMYmuIB6o8ZNDoSnVdJbyw=;
	b=VMUOJsfVZxdI72kASsXsa8Fby0GfB5/+8fi/sSCGZ1VoEJHtUGaYVjS4L+Gd2oCYDvCb
	 qf9odxgb8T33OpfXZjBP2DS6tNbtMSuGrRCjfMxEjQhpbBIr8i7bHiFcmu+XY6Ji61LMG
	 DtFub0Lqkqa9Wj3MFv6Hl7Rd8QWLe4WEyZn1Sq8CcY/PDu4PIwv/8gQSIQSYMKd4RQZfP
	 PUQT3ST14dw59cstWFWPXUNWyaCik5odcUbYET4IbczDQW7qBo3PbrDps/58UhEaYtkxV
	 gTtFEaEO0NhgAiiaKH1gpLy65wtnE+wSvd/u9eLDGjYiZCyEbVXWGvSPih6lecvMoJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fFkXsKUx;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cENnQ6DT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A40B606A322;
	Thu,  3 Dec 2026 09:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A40B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fFkXsKUx;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cENnQ6DT
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B381vGj3172411;
	Thu, 3 Dec 2026 04:37:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=TKjfCA73gs5JVLl1vMS7WOMYmuIB6o8ZNDoSnVdJbyw=; b=fFkXsKU
	xtGnb42bkBSXcgHseL8EmmKPayJIho98eqLfK/XgWu2nBq4BhffAX2KIWK64Hqay
	hbrmO4EDWyM0i+rxJMv9Gsu71uUA9a8S7igAahs4Y3U65D6tVZtT/g8+znTt6rLo
	5l3cOwj+vSSySVoJD4YDPe06pwHwPygNaQD9uqAZQtj+m2I1+y2kUfwmf5nX2zD9
	dEtfKGZVT8G41ElCZtYuiA8pHygG9IQo9g4ub5aBhhLr/RkvGuL5qm2DQV9vQ4Dj
	aK1AzEujAU0xsIjIbpWgAC2pJU5O/meGfY0m35XWeMGtI0vjtZ79N1/b5MB1dZ1f
	LF2eyYMMY0SYkrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=TKjfC
	A73gs5JVLl1vMS7WOMYmuIB6o8ZNDoSnVdJbyw=; b=cENnQ6DTbzI2yPsrTmF5Q
	0pPB+56bvs8vlGzoLY+61/jnQ8QKK2Jn3mr9QJIX79qwAI+zxGtMoqHF3fjV8QUx
	Z/rQXcNV7HcRnoUD2hvOKWqWsxon5Di11YGmx/32XkGWH4WGAQN/y/GvFd1gisaa
	72wP3uGD2+RVuih6gLPq2xgua+gtMPGHcHgsJIM2EWRRSDQsYbKuM8bRsa0N9XqY
	5TCbeGADECInIyxdHHX8H7viFBCAgHVjz0xUYP/jHynsDvy7ODtVhGLKRSh5fCwD
	aDGTAHKfvtdyauuaIGCF3ZyD8ncKSWbhYx2ys+9UCZAXHw8pVCIB0GGc+2M6lErH
	g==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011043.outbound.protection.outlook.com [52.101.52.43])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jb4jd0bg0-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 04:37:22 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CyYM+TFYVy88FAiRsptVKlSol7/9JNou98NFgZu8L//r4dv8/la8uVdVvhs+5lBlXWaEWPvwnu+AokFvXLUtSh8kJHRrFG+sex2DHa6SeuAGHjHcomOElVJ5BKFMOOJ+T/Yp5sBsPWoa++fmeYwoyWidkHSx3Z3XBJbwHIvCLcDlMZCz9DGZfNH4ZBskLAEi5GAzp1JimmoyFNMWScxfxDHFjvdzJGGC13SEfJBs6S1ykoo1DOfy8/rHSl4aVuFqo0bTGyxBK/WahcC14Pn5Yxc9b3fgE4UEhwggS+Yzf2ISiUVkeqvhhfu0jhHv/jMmQnMBhiygjEJUXxxP3s10vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TKjfCA73gs5JVLl1vMS7WOMYmuIB6o8ZNDoSnVdJbyw=;
 b=mdrOo5L/tG9OGkoHrJAvRiOwY+AVVGfpCDay3Q5Xn0YArftY+WCdDJte48dlFysto4KVt7AyVjYmbd9VkrQVNb+3dDtMX4+tv46nwg8fBuf42BCs48KXFO0FAMwgkzOlw7/hSB45oMRHgmRFqDCqlukaLruwypmYEOtmUNi4DCbr56DDh4vgmekM9YtlW+giIjsMCG4obKdpXnIJFP0F5295Pi9NlCpsJ1g66XtDo45YIBZdRHhL1cNcJT/fv9zp7kM+3tcBTlYA0DSlTylBRWQxgEuYtfbDCJir73SyrjvupP+oOdwQA5J9uXME86GxGAqqw0TK17WZacRN6LOhTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PPF5D095AF6B.namprd03.prod.outlook.com (2603:10b6:f:fc02::390) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:37:20 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:37:19 +0000
Date: Thu, 3 Dec 2026 09:37:06 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 12/16] dt-bindings: iio: frequency: Add AD9523-1
Message-ID: <axE4NYKy0kYAc3_x@nsa>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-12-9aee15b7a7a2@analog.com>
 <20261130-vindicate-sitter-469f8822d728@spud>
 <aw_wbiQ2qDMBuqHx@nsa>
 <20261202-hardwired-cabdriver-797a7d18a61b@spud>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202-hardwired-cabdriver-797a7d18a61b@spud>
X-ClientProxiedBy: MA3P292CA0016.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::10) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS0PPF5D095AF6B:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cc6ebf7-010f-40f5-cebd-08df51210654
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|6133799003|4143699003|18002099003|22082099003|3023799007|56012099006|5023799004|261022105027099003|11063799006|260925021311599003|260925021911599003|10067099003|260925022911599003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
 LiafYpiRZiYUWvlzE+CTUQUp0kuwqMihC2WHHSMtq0RR9wzF/DlcHZYKrefqWAygB2vdk8VAH8R5TgKYzsxRFKxqoHbDNAXz4ocY9IWMcrO6o/q4uuKRUUjGENdbEX8oWq16PE57nDW8EBIJVGKn2ziVK4GP8+W0mrSl6JRtfeoSJPl3h+lRsehq4mKNaHoBdGSsgbMp0iaRC1De5QVOUqChEnsFn2nnzXPVbr8JagQhzJz/zgpkSqgV4zBzRVHcbL1/PO9pSHjVFn7j0l0cPT6GGZtsG/78q8+xa9hW5Bpe7/PWlNLAFUe4NNGNHx1uIPCnWdAjrz0smjCQ3CKnZG5748VmrR/Tdqm+7hTZlY36lW43kanOmlKnRjWe1yhIKFIaH3N+msUuGVbCBIbXHUN3H+QiCM8BPxKqif60WzWD5wY9Ps8nUeab5riECsMI6oT5tAAc7pG4sQsLpOvV0pofZ/6760BG8nPVYP65Elhrvh8KyBthu98M11NkGaDZbmNKT8ctmU+yKW0ev6gGyOe3inb+5lh8JmYbp0ycT8/YPLv2xLrRT9l0AZoezLxlJEWLxBAjx7JF128H8s10nwvEm+cANLvgdwbsPPfBN/NttQPgXZDzcWWQHhg4mb9D
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(6133799003)(4143699003)(18002099003)(22082099003)(3023799007)(56012099006)(5023799004)(261022105027099003)(11063799006)(260925021311599003)(260925021911599003)(10067099003)(260925022911599003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?VFIwTnd2MUJOeTlLTGFOL1dSbitnT3hwR1Fad3FqdlFJci9zL0JoY3ErYTA5?=
 =?utf-8?B?MFkwTEo2bnoyTmZWY2dFcEEzVUhLLy9rOXdzTjJTZW85cE9JVGtZTllhR1Vo?=
 =?utf-8?B?cjBhMXVHVjd0WkN6bjhMaE5WdnNsM1MzaGllZGl5Uk5iUGVoVFkxTlRDSEs2?=
 =?utf-8?B?VXZwc0xIZXNmUzZNd3JtU0tnRFpnTDZ6aXRmY2d4MlJUaTdNVGE5NWQzNHQx?=
 =?utf-8?B?akE1cDVSa1c3YWVpZEFXT01hQ1ZuQ0REUUd5aHVKQUs0Y2hGZmJvdCszMzVu?=
 =?utf-8?B?ZS9uNHViRlpOMm1KTXNDblg1bjZ3T3VJWkkyS2gwMkJaZzd3d3hiNGo3WmNR?=
 =?utf-8?B?SzZsdy9rNG1MQ1lLR3pIcXpSQXBZbWZ1Vk84SDFyQ0xia0V2VVlCRDlvVnNC?=
 =?utf-8?B?aUdJVVFnWmtPL0ZOT0JxU3c0c2JEMTZQWGNrQnMwS2kxRmtIL2k2WFNpdmlX?=
 =?utf-8?B?L1BXMGMwbndoSmMxVkNDS3hGb3FNendNWUVoblYxZm1CVXpMU2o0V3dMWHBk?=
 =?utf-8?B?YnVhcmVZdEtIb2t2UVRxQmV0aUhQcG9QL2dUYy9SYzE5aGQ3Z3ozQ2tBc3J5?=
 =?utf-8?B?YUlZczhQR1F2OCtTNXBpQWpxR2x2dmprMS91TzBycXQzVHBqc1puNDV4UDJO?=
 =?utf-8?B?ZWNNTXpMV01ia0ZZSzVIbzBFejJNbWdXUGFVZkZST3ZUdnIvTVBzcGZYMlRN?=
 =?utf-8?B?SE9Pbkg5NWN2RDFBeitaZDZib0Z3LzJ5SXM2UllQOC91MzZYcmxkMVZpNkVl?=
 =?utf-8?B?WE94dWxEVXY4OVJOUVNoZFMrYzVNVUdzMG5QeXEwS1R6S3ZxQ1JSNThRdS9p?=
 =?utf-8?B?VUpsWW42bnl3NjdHeml0TXI1K2JNSXkrbTh6YytENFcvUUJpVkFuVmdpYmMv?=
 =?utf-8?B?WGdjbG8zTWhWOXhTazBVWGMyTE9ERWNOSWFFSWYvRFBKcUMwUnFCeGxTV0V3?=
 =?utf-8?B?VUNhaFFkeDJ5Rm1NeUdZcFgvOGlLaVp4Q0pnd2ovV2NUMGxBeWFQOEZEUTBE?=
 =?utf-8?B?My9WUjVuRHU4KzkrTW80aEI2ZVRVUm5FN3NyZWczVFFBRCtpRE9UV0psOEJ3?=
 =?utf-8?B?VGxHSXRDRzF0RGhyNlRTWjBITGtDaGVYcWtqZHBQb2Jab04vT3JJbHdHV0hj?=
 =?utf-8?B?cU94YWdlckFpcDVJQTFmZHNHdWF6TkZoSGhJQWJtS2Y5WUV0SWlObWRZT05R?=
 =?utf-8?B?a3NxaHM5a3JjdFp6MUFRcHJoL1lnOHljRkpUcThXN3A1RUxkaDlvTERTZjRW?=
 =?utf-8?B?R0NlYm1rK1BRY3B3UnM0bzF6TWN5VEU4eEZhb0Z6MTlkVXpDQ1NCclZSY2t0?=
 =?utf-8?B?TmN4Q1o5dXN1NGRIcjRVK09hcFhXeVFveERhRjU0UWFhbVZKdU8wVjM2Yjlo?=
 =?utf-8?B?dTAvZTJqc1lXUHVURUNKeUJSYkl1Z3Zta3doLzg1N3hQL29Va2VjWXBlbW5p?=
 =?utf-8?B?aUpTQ3EzbXpwZm1KRkx6bEhaNkQ2OTZvTUhYOVV1c0IrT3JoM2NQd2VXUjRZ?=
 =?utf-8?B?bHJHbGgxVmh2cm12K3ZoMUU4dFNoUHRyNGZjdUZvRGVrK1UvbE5Yd2JNMXJG?=
 =?utf-8?B?QnJvaFZPS2FjYThZcnEwbjZPY3kwWDB1Q2MwaitqZlM3R1BwclBxWm4yWW5K?=
 =?utf-8?B?ZlVnNmI4cUpLK3BDeksyVDhWbHMveFFkYmZjdUJyMHNwWjU4WUo3RWh3WlRT?=
 =?utf-8?B?T0NEV0NRVjRkeVlaYmFmbWtHZDZJWmdUam50R1dLZCtnRWdzTm0zWThWR3B2?=
 =?utf-8?B?U3F2YnU2clpZbEFWVi9MQ1pjRExKaHhaUjVubjZnaVhpS1pKNFcveXJGU2Rs?=
 =?utf-8?B?U0pkTTNTYlFIR3dWUDArY2RJanpXNU4vME1DVEU0TndjcnRyRTMySWptcTlR?=
 =?utf-8?B?OXczRkZFVnhPZXJmdmNxYlQwZnp1Q3NRN054K2FNVjlsT0FpQWFLOFhlYUo2?=
 =?utf-8?B?MXgyazY1Y3NUSEtvY2F1QVdYWWY4Tng5OGxOdEJMS2N6V29SUVFSRk5DRXg2?=
 =?utf-8?B?TFg4dlBKK2pLbUIwRkhiYTNjeHFOcTVjZk5Id28wZ3V6N0NVaVlJcDVrbE4x?=
 =?utf-8?B?amF1TTZuN2lrSXBVcUV2eVdsSGFCREpRL3RHUlRROVVHMDh5ekhnYldWeG56?=
 =?utf-8?B?RTdGN0pIL0tIU3lUTTlLZC9CWDNPdjRZVmdqWWxGTFFxaS9RZ21TTmdMVlhM?=
 =?utf-8?B?U1VwMUVieW9yek1ZVDMrbG13ZEg5QVJpa2ZDQkpSSnFSSzBkT21lWUlMdUkw?=
 =?utf-8?B?NWlXWXhnN2EwR3ZNVUp6TVNNYWNuL1Y2eGZ3ZWJoNnJQWktoUk5xaHZ4OWNP?=
 =?utf-8?B?NkhJb1gvM2MxbDgvL0tXSDI4RnMzRm1JTERlN0pqaEdpWUtJdHhPUT09?=
X-Exchange-RoutingPolicyChecked:
	fEe55uaKPaBaQjt9wQdXgy0fJTtBi+SCLr+T8SM483lVwygeM539fBgTlQZ0/A5GE3pGD2GBkFI5XqZbDpjnKK6mf1qNSOs687e5FlPzjUapEW267X5YIKyQzIny2rlWDkPsWOUmTHkV42a8ErgJuL0ZQzR8sCcfvxeNrVkipY8ubOkIaa/UkY64y9DInEh/PyCi9OIyuConjKHumY9K+MaeUNa4NSR6OQjHGKFisOF0NJE0AapQ9aE6wlxPr6r67HVX9gh7IzT9toOngNFpozrYWtYKLkgP2N9f3X/4F6/d7P7Wv4jsf0kAAqiG2v5pKCWn3JHDfsNSULL/THWG6g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cc6ebf7-010f-40f5-cebd-08df51210654
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:37:19.5145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dLh3C4NiW9evzqKXa2WiKASY37Y1zAFEXuM63w+3jmevFZNje98Po6vEHvbCXibERs6ulO4AXBL90NuHOt1ftA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF5D095AF6B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX9raM49VRM6e6
 X2cYS66cD8CzHw6xP6bmm9ey7SHRNKqrJrUzCmYk0Y4Em+I9HRjRbO7+F1OLrX6t6ftAB5ZKTmb
 IzkQ2BQXV7PyNo5KawI516KFuv2DwpWJL5aTGbpzXS21amlBhdTg
X-Proofpoint-GUID: O8E7IlOi8EodX1GV2Yl5yyGxtk6JrZVU
X-Authority-Analysis: v=2.4 cv=Ws2+otfv c=1 sm=1 tr=0 ts=6b113852 cx=c_pps
 a=8tq6Qs2DEm6oQ1m+I15oQA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=P-IC7800AAAA:8 a=Yac3w9edQj09VKXfWiUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: O8E7IlOi8EodX1GV2Yl5yyGxtk6JrZVU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXzANFCJJhogTd
 EyjcUBblttnEDqLmPZ6a4/s0vESQHsK1FdwV5191EFz0GaUiky7rN71L82THfaDxaAKMDKinCr8
 Ptgid2URUg5lkoBZYdpS3K5QoV1QGiF4UsnZimwe88YVTcFM97W5fb3XpmUa3N5Pxitjb1u/2JI
 TVfa3J/MEE2WwDbHRiFhnWBOxy4sfQmBs6G3JWyUUA9VzrrbLjMxHEU1tDyVMWnv5nSOzX7EqQK
 89meHZENnXKDkn+J0sjgko6lDFt2gSiES1/VNBoPJJHZJIQBLKl40d+GfHx98loHUidQ/05dqoB
 fBQnoA4QKpaMVPfTSh/V+SipH8QAQuMMryNCIBT4E+bDAvAm+hmDoo/7cQK2tSVpiUQQgjoR8xQ
 6m6bxXmhrJOlh3wWY04eDOs6nLZmj2zWJr3m5c+1VTdS26ic3G0Nb0p07NB9cnSg8U7cmljjGLO
 Qv/FdfjDPTzPFtCiayg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 spamscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030038

On Wed, Dec 02, 2026 at 06:17:51PM +0000, Conor Dooley wrote:
> On Wed, Dec 02, 2026 at 11:29:57AM +0000, Nuno Sá wrote:
> 
> > > 
> > > > +  adi,pll2-m1-frequency-hz:
> > > > +    description:
> > > > +      Output frequency of the VCO divider M1, which feeds all output channels.
> > > > +      M1 divides the VCO frequency (2940 MHz to 3100 MHz) by 3, 4 or 5, so the
> > > > +      valid ranges are 588 MHz to 620 MHz, 735 MHz to 775 MHz and 980 MHz to
> > > > +      1033.33 MHz. It sets the frequencies the outputs can provide and,
> > > > +      together with the PFD frequency, the PLL2 feedback divider the loop
> > > > +      filter is designed for.
> > > > +    minimum: 588000000
> > > > +    maximum: 1033333333
> > > > +
> > > > +  adi,pll2-m2-frequency-hz:
> > > > +    description:
> > > > +      Output frequency of the VCO divider M2, which can feed output channels 4
> > > > +      to 9. The VCO frequency divided by this value must be 3, 4 or 5. If not
> > > > +      present, the M2 divider is powered down.
> > > > +    minimum: 588000000
> > > > +    maximum: 1033333333
> > > 
> > > I note that these properties are exceptional in that they don't have a
> > > comment noting that they depend on hardware characteristics of the
> > > board.
> > > Why are these not computable?
> > 
> > So the above is a bit like (a bit more complex though:
> > 
> > https://elixir.bootlin.com/linux/v7.4-rc2/source/Documentation/devicetree/bindings/clock/fsl,plldig.yaml#L30
> > 
> > M1 and M2 are the VCO output dividers, and the M1 frequency is what fixes
> > the VCO frequency. Changing the VCO requires recalibrating it, and both
> > the VCO and the M dividers are shared by all outputs, so they can only be
> > set at startup. Every output is then M1 (or M2) divided by an integer, so
> > these properties define which output frequencies the board can provide,
> > depending on whatever is consuming these clocks. Depending on M, that's
> > one of three frequency ranges.
> > 
> > Basically, the internal dividers are fixed and not exposed, so the
> > frequency plan has to come from somewhere else. On SoCs it often comes
> > from u-boot (and linux just dumps in the clk_summary), which is not the case
> > here.
> > 
> > I know we could model pll2-m1 and pll2-m2 (and maybe the VCO) as clocks,
> > but I'm not sure that would make things simpler: we would need
> > assigned-clock-rates to fix these dividers at startup, and there's still
> > the IIO case, where the device is not a clock provider.
> > 
> > Anyways, I agree these properties are a bit on the limit of what makes
> > sense for DT, but I believe there's still a case (and precedent, which
> > does not make it right of course) for them.
> 
> I find the problem here isn't so much the property itself, it's the lack
> of a comment noting what it depends on or why it should be used. You've
> provided a lot of that info here in this mail that I think needs to move
> into the binding.

Alright! Fair enough

- Nuno Sá

