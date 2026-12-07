Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657736;
	b=tm+dScoAh1scOAjEOMe3CHigmuNnmXaGzRr2FO5QUsJk6io9URQKFC6PT2ErT4lH/6Pu
	 XBvxvNokrrsac7E9t539b1JknQxVD+iP/GZeAEzbp1wiBTC39I5bmn1nEdkWRiN0a2Kmp
	 GZABDkXvZiYxHlly+XSKaajm68wHnk8TF1k5FgMTMu4YnAJ9JuRFKIHcWsa8tN20DqDwb
	 nB17JeL9XTfROhRpONlEwPB4Sq1LQmWEdDwyfWIFbaMiaS4L/MZgdLMzh+pXVv1wjWqQL
	 6rYDwoz7QSMyKs4WbMFBBWfapVO/chMj528htQC18mLA98dzQDQQbS8VKeAMuvRKQQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657736;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bqlgFEAb28DFXnyh5CVCsrUgkNirnLPrVOK0OCop/Dw=;
	b=IrUXxfBZBeyrNJqPV9bUZblv42EwwlnzAFNfXiFijgBCchKlz6FzHejeZ5JVEpYjpfaY
	 r4OKwsYPgvI3ZdNxlljMMSpDZJtWTJ9kVENuvBA7o7p7bGUZ5SJMs/UlRr6OXtd/2rMxi
	 VKJs9CxJswcSLZ87pum5Z3mWA9ejDo0BaKqMvvLjR1/1/20px2gfjLDJFWG6+Fss+l2K3
	 qpx54CC8ADCg2GS3kN61Pxrj0LZ4du4XbS/c590JIZda8WhSbcwORHVVS/ZxYdnMFQfPO
	 +kTYWwSgGsUeooN2EwLz1Ux6b9IBVoDAcVJNdR0qJqhwLgDgvMKVqHDSwnDA60vdMwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=i7FUPAB1;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cy6eUxJH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E912606A339;
	Mon,  7 Dec 2026 15:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E912606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=i7FUPAB1;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cy6eUxJH
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FU3s42518858;
	Mon, 7 Dec 2026 10:35:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=bqlgFEAb28DFXnyh5CVCsrUgkNirnLPrVOK0OCop/Dw=; b=i7FUPAB
	1zSO1bYZXAj2wPhK9YOq40UzQrI7L5ocnTn1e6SZr3qloRGn1x+HwlTN17dc2sA7
	fM1cixg7o4YF/zh3hSlNyTeUAKHC43sNsCpczjEbpjnuObutTGXi74H8aDQe3R4A
	uGEFdL8jrn8Wyp6FIM5zpTMrOluK0YZyVCZJWQ9mRQoI8VBtUAmIWajcZdwtOXPr
	EwvH2z5NcQ1pmwxSPK3wSBDfK154YreTlq7ke3jZWOoA4wP53o9DEFeHD8/eDWio
	p3Z3j59lE/6/gfVk4o9Jknv9tlIRQAuLJv+MY/QPFWn+DaLaFUEpvLpsPJfTPcCI
	g7+Jx7U30spwaBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=bqlgF
	EAb28DFXnyh5CVCsrUgkNirnLPrVOK0OCop/Dw=; b=cy6eUxJHr4l3lcD33kpLV
	KY4v4xhbrOoSTNmQqBcHbffJQLfRNe1UuQHZ51kCYFg/IHnvkGrqMtTTpTC96Lue
	v8GzzcehoMem9Cllgl+lQeO8wbgzz4bhPknyWechltCB43d83+kt3QmOKzXvF2CS
	g4Y0Hz9vKH41NcffXiXJZylZG4wuUV/bJmRbhLJJ+4DKWWfqU3GVfIJHVr/3g+75
	RHBNs6fI/LWkQcH1qkbanKepHPmQd516LleZmdWB9Y9vYJhkx1zwxyYyqGYFKyfC
	uC2YmzRcUXlUwELAL0wXf2fFZn2v+rwygarpM+Vy10l9cDKMjEg4PIQnxP3Uj9Cj
	A==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010015.outbound.protection.outlook.com [52.101.56.15])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jcg48ry6e-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:35:27 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QrUUqI97rF2hdUegmsOALI6ArPM2kKP7Lojpurr/Pn1ABdP5lyNjRXEAp1CBEOd7E+pL1Q9dgd33B/7wbura/Fxtj8ZVSxjxMraPYqIQmXgIDwVDsxcvDDY7AgN9w9XUsVV3BGxpuZzoaz6MPXwyt6j/L7UeaeIVIAxIquMChlNyPM5rNllekAwCZN2pkF/tREQyiWT7vfVR74f/rE22mSKjqrJ+klW/WR9nn5u6XIOaiG7N+T92VQClgmJNfY7qJGOd2yZ85nKt4uUAd8URseU7bIZJ6yeiQYmBbj3QxuFh6Y1GaejZiZ7DtCkYQjzGaGFrC7i4j9vf/kOn8K09NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bqlgFEAb28DFXnyh5CVCsrUgkNirnLPrVOK0OCop/Dw=;
 b=QenaJr688UNUfvPnHNlQFe6ZIpJZKrap1JqLKcvdHhuV4dCCur2j4ZHDaoXcIaGMNPNMJPriyH0QWjEcC7OAPP2hhIUy2Mh8Ggo9kKMDkRSRGZa3APTBTgvRAO8x6CpoMCnAViOhCLEIyr2q3lLitzoZNGBe163QUbE2qSHPj7vkf38TtfV+Y1zZxUuQKwNrujUf1/jBChW6S5PCS5lzxiE5XLB6BzebhhjKWlB1e94+hV3vli/T4uNMRI+ap9p6t5XQiqTFC2FCqfqTOh7+JVuDUTpFiJpbb+yIUqEgfdTQ89CjOv0mhTwgjHe12g1lHoc71/quK5H1tYDEIJ/mBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA5PR03MB8477.namprd03.prod.outlook.com (2603:10b6:806:47a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:35:22 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:35:21 +0000
Date: Mon, 7 Dec 2026 15:35:18 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 14/16] iio: frequency: ad9523: sync the dividers at the end of probe
Message-ID: <20261207153518.0af2511d784f1038@analog.com>
In-Reply-To: <20261205231024.2b25d2e3@jic23-hlaptop>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-14-9aee15b7a7a2@analog.com>
 <20261205231024.2b25d2e3@jic23-hlaptop>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA5PR03MB8477:EE_
X-MS-Office365-Filtering-Correlation-Id: ce0b16c5-f301-4a9b-5bcb-08df5477b462
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 h/tPn9vKQWniuwaqqc/7UlP92fpY3l333EJo9VztLi0qnFsjKDmr3g9pk0fLCLzd0hgCj2UjK7B1/r0Iy24qF58dpdnn6wfHsnbGdzWC4mX+Gfd2FqMz6StG9Pt3Br+O/O2U2a9qvwqLqRYay6q8OjT+CBWKvjIE4H3wVP18Y8wOdtMKlJxUV0E44aMSPmpcbca9fp262ZmuUkhATnGrE+c1sc6h2/OSys3yfGC7d9aqeYDjfxsL6kTTUaMtDFVOTUuPmFRAtUhBB9NIuNx6LbOwOt/tOruSqAOIq+2tcnvZyk4Oq4EC7mJGV+zLevmJZU17qGqSxlP5ZvRKGSDhQ7VlG7mcfOVMBABgCq14l54ilZG34NhdvYAeSK70tBgNaf4SLLTgBo77UNM4dknELCqg5CK7pQTQI7EAtCTFJA8nh2Dws4kL9HOXVPb6F0ZdG0Z3Z5B5S3Kw6WhKQUdoBEKlBIGurvlpfUCkEPdmjcIrc2Rvo9tEKK4vOhVnXvqHu6bK/CWpmtVfuh+x1MzDOtZfz0tXT9D4Q6cPGEJr6qsFSRWor38nmsDBpqtVhlM9wTDTxSTTX4OE45i2npHBCQBL2YrlW1hv+/HNLtFA7lc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dFdnQzVYN2ZyVWJJUk5NRERxNnFoRk1uQ2NWcUs1VTVoNVVxVE01d1JJWlBm?=
 =?utf-8?B?MVdUSzdFaEVGVWg1Y2tUQXBvblNxTFF4MlppYTRVSDlGSFN5d05yTHZqVURU?=
 =?utf-8?B?ZGl6RkJmZjhCcm9nY0NVNHdwcW9XNmg5SUtaVXE4S0FNUGs5U1UrRENBRG4w?=
 =?utf-8?B?VWtVQm1teGNnTDBXanZvQlYycytaWXRYNWZQS2RacEdPaTIrK00zblZIRlRn?=
 =?utf-8?B?K3FUeWVqL0JHeWVLQ2tyeVUza1BRR0MxTENjQkJaaysyUmlnVHdBK3hrK1VP?=
 =?utf-8?B?bkZxRVNwTWt2QzZNenR1WllIY3FOd1I3VmRWb2c2VnEvS3pQZWtoVVYrNVlt?=
 =?utf-8?B?ejFRWHVxcGFNc09tNHp2YnFQVHYwSENIM1czS0FEZUN2OHJGWEFiMzlWQTVB?=
 =?utf-8?B?Q2RhT1RTbnVZOHUxUFRMSTB2L1FBRUFrcHI2SDJXOFYxbWlpT29iUmdvOG5B?=
 =?utf-8?B?U3RNUjlXUjBrb0RqZm1PTEFrSVJIeW9QR3dCS002WThXK1JpVWNDa2FvWmY5?=
 =?utf-8?B?WkxKd3R1Z21JSkVZdGxnKzFKMW8xKzFyZTFtd1ozS0t6VFRoMFEzSXUyTHNz?=
 =?utf-8?B?Y3hSbURPVC9qa3B2b3ExMjRzWXoyKzdSZ0VtWVhWU01hRWVTTWpIckZEVDJv?=
 =?utf-8?B?NlB0eFdHVm1EUGJtZkxJSjUrTC80dkRzV3pZWEJoZDZrd1Q2THkzRUFNcnVx?=
 =?utf-8?B?Z2FxZHh1eHNzdU5GdGVEeWNnbW1KZG9FalZMMWlISzN2Slg1Uy81K2JVaXRw?=
 =?utf-8?B?OTZrQlhGYWRJZzNRUHhxSUdsc0Y4bmJWbVFhSXQxS3Flc0dDQ3JvUDFtUVNI?=
 =?utf-8?B?N3prUWVHNXRsTGRHdDQrM0JUR0thcDZmejBBc2tGTmRMYmVUakRMVEJqWnN4?=
 =?utf-8?B?YXNzcDJuMnJzOFd3UU4vMHJFNDBZYUE0eTFxNkFpUUxCLzVVTHhKSk8yMjJT?=
 =?utf-8?B?SW1LaFZvenpCYlRyZ3lIWVZtQ0t0RDBsV2kyMVRqbGsycGZRWWlpU0FxYTBh?=
 =?utf-8?B?NGJseGZtcHZOQzh1aTJWV3kvd3pNQUdLVGJPeWVsZjNvNnJEbVo5bHJQMkdP?=
 =?utf-8?B?RDM3MHBTbFE1WWVVa2Q0RTRCdFhKZ2w5NzE3aDUxSU44aks1VW1xTlZwVThr?=
 =?utf-8?B?SmJ3bm1iT1YxNEhwM3pocTBaNk01eXdGeGU4L1ZhR3ZWMkp2SURoY29qcGVE?=
 =?utf-8?B?aGF2UkVKdEVycnhmM3pTZ1VWSklJcDR0KzY0UEhIWmFmbUQrdGVmd1VzZFFK?=
 =?utf-8?B?V0dqUG5Ccml6VUYzelM4Wks0UElkVklTN1F4YzZBbXgwQlRtTkszYWZSUGdW?=
 =?utf-8?B?bXRsTERTeU00eDNMRFd2SXVPamN0N0NqV2pVUEU0bnFaV2ZvMGNKVFhUNHgy?=
 =?utf-8?B?b2pXYTZ1YWZ5MUlCckROOTB6a3FKamVRMmQ5bFlVNHpkMm1JRXh5dlpCcEZ2?=
 =?utf-8?B?QXNpeEF6UU5KMDNtVnl2M1luK1N2RGdQUXNyL0xTWXQra1liMjM1WWRGMWJy?=
 =?utf-8?B?NEQ5Tm8vdGU1WUdnc21Kd3VEOVFPRGtKams4L2oxYVBONXVzaElweHJCU1BK?=
 =?utf-8?B?cEFQQnM3WWlUWFFaYXhrUHRLQU5TdDIvWDJJM0NETGt2R25mTzdxWldtOXIr?=
 =?utf-8?B?bVFjUEEvYWJHNlRtc1BwbDFaUjRqcHEwZElSMHZSWFEzWVBQdm5UT3RPS3Zq?=
 =?utf-8?B?S3FIRkRXaTArTVAyVGZTaHU1bTc4THNOOTgyeVh6aU5pKzkyT3lBUTJIQ0li?=
 =?utf-8?B?M0VBNTVldXF3S3NJVDJveHIyZ2UzWThPTTJiVFJ4TUJGekJGRnloeHo0dld3?=
 =?utf-8?B?RTRxWmYya0xUR2ozaGZZWjMvR2htSFVORVBZVFNUdjE1MXhZSkVRT0J3QjVz?=
 =?utf-8?B?ZllBNTkrVk0wRE9WNm9vQUdoZEJ4NXpnYzFnWVRBbnlrMk1yU3pudGkzeldh?=
 =?utf-8?B?bm1VNzVtak1uVmtMMkt4ejZkSjVPMHp6ZG5jT2g5MWdBaXVPOVF1SWRRN1Z2?=
 =?utf-8?B?Wmk5N0RGcnEzVS9LYXRLTTZRejFrZEkwZjN2VUU5dXdwV05ZTjlCVU84UzNR?=
 =?utf-8?B?bzFKZmx2MlRXT3I2RllnUHBRQnF1SndodzVPWXorc1QzYVFEWVAzNUlTUUlB?=
 =?utf-8?B?MmszMXBHdDRQbzJHVzdLdkMzcWNsLzNKSWFUbFplQ3pzbHZ4SU85TzlmZ3lV?=
 =?utf-8?B?UUpWOU9qVm1qbHl5dU9ManBhWVY5ZXMrRjR1Rnd4QXpkU1YxVFQxY3NrRndQ?=
 =?utf-8?B?czViMGtUaElRNEMwVk11Rm4zZVZlRCtTd1JlcmZOdHZKM2p3OE5wTGE0NWRY?=
 =?utf-8?B?WFFobG9WY3ovMERCRDRtUGpZbWM4ekJDenJoNWdqaFN4NG9jTjRnQT09?=
X-Exchange-RoutingPolicyChecked:
	TYyGG9FfMN6u8u8e/AyGUWpfdtyIZIkM88E9Ng0frbBT2j5/ckPy1j22gJZfUkmWrwsY/IMadwAynfBAXtD71WaJifL8s9aYJAzlSLBqMkOQP+vPypEoti+kKt3NwfI6DrPFMbNyoalZ5SnM/+zDqs2+Jb3kRW0d0JJXxqAuv4j4zXTXfausZO3zYl5f44SfmqCIZSH+KYHozTM+dKEPDo/80MwDc7amHLUGGPu59oEPuBAuwN97pSO7puxKgX4aU3R5EbNNEea9f68DqazMI+vVNoOGCH5HWgWtVDcXb0Vh6xMCta1D7Kqve513LWxWLDkQYGBPAYRsrtkdtoniRw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce0b16c5-f301-4a9b-5bcb-08df5477b462
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:35:21.7692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XucT+FHockl04ZV9Rh4o1LCVgSI+sMmiBpvytBgVgRbGFgOHPNuFEPhGgmMzX0ibPam3HMaquc0Uivn/S0X6Sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR03MB8477
X-Authority-Analysis: v=2.4 cv=KpjYSmWN c=1 sm=1 tr=0 ts=6b16d23f cx=c_pps
 a=TcXP/BJ3gOSVg56PH7Z4Eg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=c92rfblmAAAA:8 a=gAnH3GRIAAAA:8 a=2I79ERF3Q5kveeZbdqwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 058d3aGdmFfemLj84Vov7klIY9LWAy15
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MiBTYWx0ZWRfX5YZ0u3ahST+Q
 5hCGozWnBNzriclUMbT8l5CixokcNGqBP9uJTN0umwPc3SLHPQURRdzwgsJniW5hszYfJZsgSbh
 O8DteE6Ti9u3NuXTZw2wvbrPLWpvtsd+HkPiB57+nByBcLNIeRO1PSyJlGKKPZBjKMI1snM5Cqi
 aVIEcGjDRjl7TZPhsulitsQGtYiH+E9kD3Uu6kvgN0xnLiOdjF4dxY5ThZFVJ4pttWeKxly8xQD
 f9bS8vT7vn9jM0isnevVFEtwzxpi+Jekyyn1J9t5O8GGl9tnKV11+2GWkTItusKrgzx8UGI9bc6
 t203Fc+BujgCczTElsl7nBdY5mCBfJ2fUqRLU+ilImD51gKR+oTWvc5zRnQd8iV0UHmPP7NnvPI
 qW4xAuZmTsQREJ48oQ1LybBXlZQi3GzjafnXjHfGpbq8WXJMFyF533XnLVLYKWgp+AUrhX4jrSM
 Nzqi63cFE2DxAgkdZoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MiBTYWx0ZWRfXxojhNp9IwcTa
 xGpd/dtcK4lUOJFqVB8rtNSxsp8yd+RTfbtEcVq7d/Xa/ob6u06NdoCjdumpZ/1fWQMbBoWHFN8
 fv1JxQEFl11S3dRx/cgeR/nIOfsAu1VGuYNSwJGmFeDpE+hanbuS
X-Proofpoint-ORIG-GUID: 058d3aGdmFfemLj84Vov7klIY9LWAy15
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 priorityscore=1501 adultscore=0 phishscore=0
 spamscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070052

On Sat, 5 Dec 2026 23:10:24 +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:37:12 +0000
> Nuno Sá <nuno.sa@analog.com> wrote:
>
> > The datasheet recommends initiating a distribution sync after the VCO
> > calibration, so that the outputs get the deterministic phase
> > relationship given by the programmed divider phases. The driver never
> > does this on its own, leaving it up to userspace through the
> > sync_dividers attribute.
> > 
> > Sync the dividers once everything is set up during probe.
> > 
> > Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> Sashiko has some views on this one.
> https://sashiko.dev/#/patchset/20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2%40analog.com

Yeah, I'll double check it's polling claims! One hidden thing (that
relates to the second point) that I should have mentioned in the commit
is that the sync is mostly useful when CCF is being used AFAICT. Some of
the outputs go to HW that is not managed by linux at all so we need
things like assigned-clock-rates in DT. So this change should either
come on the CCF patch or after it.

- Nuno Sá

> > ---
> >  drivers/iio/frequency/ad9523.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
> > index f0caaae4d39a..216b1a92ce1a 100644
> > --- a/drivers/iio/frequency/ad9523.c
> > +++ b/drivers/iio/frequency/ad9523.c
> > @@ -1409,6 +1409,10 @@ static int ad9523_probe(struct spi_device *spi)
> >  	if (ret < 0)
> >  		return ret;
> >  
> > +	ret = ad9523_sync(indio_dev);
> > +	if (ret < 0)
> > +		return ret;
> > +
> >  	return devm_iio_device_register(dev, indio_dev);
> >  }
> >  
> > 

