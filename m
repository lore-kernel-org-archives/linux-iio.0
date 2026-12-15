Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351427;
	b=Pff3JqedKvdrQqEtlGkWsyWkkOwckE5p+0MbaMUU77SIXfLhKzCzOxNq18tdrA3kW/9+
	 9yF8BcdWDJz/KUInjzmeq8UhmH2FJW4X0C4I8QrXQ34MONwPKn9y9/zs9cHeSly6gRd5M
	 UvP2GFHc8MO79DCH03zTNdszNrK67AzavsqU++CpKtpJqteIEtRjDZ2UIMAoiQ0Xe2hpB
	 Ms//K5OFl0XfsILSoNdkxjqLyEQ5PPJoGx22sK0ogmpHn4HzTy7PQoUN4IYOXTWLjXsl7
	 tT8vdCB0aAS2+WHhCIqxwAdLcrhgN2ZDQCAgZ4jRF1T8OuAVg3czojKX3W8keKZ3s/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351427;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hm/xfCm64NfpYINJwvDPWDhVkrtI3U3r9UBvsbQqD3E=;
	b=mfbHKZvTUTVYB8VirtKQSgGMmaz5GBY88oCSy+9D0UyHkyJOqtCsaUuf5Mxrg1QWuutk
	 a9w04yvj4GJgDWP/WLNgqjDJcq2GSCD6eanR5xRRg4xIeHUL1p82aqB2ytYFLf45faMER
	 bNQszBWr3Vhohfx7JObz9vQ+FCw/7pNNvctg0comrz3kLnvP1GIWxbNKoD05a1eIYVUsk
	 Vo7ynW+CMNyJBzV53PLv3dybViZ+jXYLMl5wNbLP14gGL4POEsDJPqlGc3EZtbZgh2407
	 GBcvC0GcS0U1txKfMUeWNDYcER4woG41mEJShRD0LCBOa01Ih70fvQE9MouTzIJb5fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hjrjDHyj;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KxwTrbsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C3E606A31F;
	Tue, 15 Dec 2026 16:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hjrjDHyj;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KxwTrbsF
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD02233684220;
	Tue, 15 Dec 2026 11:16:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=hm/xfCm64NfpYINJwvDPWDhVkrtI3U3r9UBvsbQqD3E=; b=hjrjDHy
	j2IAGznG9ZjkH5qP1qAPcleV/cRpZ+Th0bE/elmV+fHAYV1+ekhnqDbKMxgiPwQc
	l8XF6lKwX4i1tkzbOBxIW/zboH2XuyWII8rtt8ihMcDAqTyggFJG2G2fE4Ut3qdW
	1Um4ObUkvtxfihxIahjjLnL4nb49sIiKFDyMIEZj78PWPzSiN5x6cqW99ZEqKcb6
	6TJ75pjndeeE1B5ruQFzrPunZLu6Y4UU1UI4kZV2XS28v3leE57O+I8X4a6T/gWW
	5L/Bv/xXyZC9dQzQk1l6MQApBHHp1aTl1d4SzhIQaSVvvHUkuxSOvPI+ZFOSywMN
	0ghSk2EzYWPDZLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=hm/xf
	Cm64NfpYINJwvDPWDhVkrtI3U3r9UBvsbQqD3E=; b=KxwTrbsFOwAF+HKiXHzMX
	VAOWgL+9jh8boS+m+KiBbuS8JumlZYkzcLKRBgZJfMmO6jggkABdZYct67UqmV+h
	7keZXWB9+nvEBRkg6Z1m4MmKPFZJWgehiV1F04EHwUkvEEtEesWWhyJWz1e3Ltyc
	Hza1nq3CHl1HMoz5phw2AToxC0Scp3x1kx7UzC3TiOWSNtz3qx4uvjqgYde70zpf
	2CtX93SNOlr922210DFLB7w7hpchhWvXVjggRbccq6cu3MwrNv2PvrdLYpJJiNbi
	zCUSvv8N7m25SK9MLz+ts54JSNhJSf1VI0NdzWeg1o/Yujf3WRWPOtsJILGVTCNg
	A==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jh3s8nfx5-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:16:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UalZiJIpHKk31FYpzm4UuMrXuS3kvlBe+Jm4qQiqmniLaIyM5nU+/vyzAJ2P4/oKVXTwOer6jvySX/If09thfLJl9+sbaHHnceACiB9YXrRyrZUYAL+lKgCHpVwDt5du/iO8x7zdO2wMOjBzksMIbWensEOS4Hx4jpn5LRvCGV9H4daZCYUlnKItBZI7vMa7ik/QYkneNuSTbHoX/sVjoiqvVSQ4Ivg9ofD4yE5cwPARF6Tmyg2eltx6QZSsUb2GAMleuyU8tyjV1eaJhsX3qjCdoOhdi34QYJPR/VDtgZ8wRT7XrFp1Ev7R1u2IHQklNEXADGC/AAKmVP2Rx5U3lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hm/xfCm64NfpYINJwvDPWDhVkrtI3U3r9UBvsbQqD3E=;
 b=TzxiIAHemII+qP5I2JFWDtYO7qb7DemPW55s0SvZ93TBR7/9xzpUWqgzTgxP4BvNp6kw9qWSrWkWU9kC9uMzpPzwzknrCspdnsh0ZnrLBLSSistL2AVoAXbB6ygQrGNGGWjSLOYUqjZ1H9v/wW3FWOCQVEB0UjE3ICu7HvYlywHuQpApuku+4UilQMuiBIysNrX6zbhn/F/o+rBSzp+THqXHxu+wdeoIILiR+rG9Caty2hf5cTiyAUxiDcJj57vLGhgGjULqm+8gas2OCNmqpB/j1W6ulDGicKN8dQauTOU40RQjqLYXiFTu/U4M2W8j4ojUjWk52l/jxtETe5joHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA1PR03MB181021.namprd03.prod.outlook.com (2603:10b6:806:5a1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 16:16:54 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:16:54 +0000
Date: Tue, 15 Dec 2026 16:16:49 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 09/16] iio: frequency: ad9523: always bypass PLL1
Message-ID: <20261215161649.07b8a69e837c8b29@analog.com>
In-Reply-To: <axFe2gdOy2HhH5s3@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-9-9aee15b7a7a2@analog.com>
 <axFe2gdOy2HhH5s3@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0068.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA1PR03MB181021:EE_
X-MS-Office365-Filtering-Correlation-Id: 22eb70bd-b0be-41bc-ea85-08df5ac6d4f7
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
 wDUQF0ojNsP4Ihw3lQEbCjObL7q23ygAtcnwL2CEqXeXOelsF58u49STL0rHNLLSoAJHHfiL+kdmbbuEWheGaMAdOFpeyv7BFeLlAbp6kuZsFVQMTLnv/LkdV4RWc2DrW/6Z+7QGM8gG19sW5bigJwZ9UZ/SYm+bahbupedgn1pgMsQDWXRcNmAxn9uyGmJS94Xf3nk1eGzHHyTjHqi/Qr0q9byWbbj0M0p9ggVtKuf7By1Z2BWtc9TWDcBtu1b3gwGqlXQD4fZbUzAuGZfDM9PY7iHrYh9gJjtQ8bx4JxaFRkZnliJ3V/rkz0d0UGa/C43VKrzCBCn6hhaFVSNIBfMMaLHlmk9gf1Zhjb9pGb7zRFUU8ip4OIdtud3QF1Z14LDmyohNihIuBIjAxI5vfBCswcYOvICtuP6byh550Cq9X7ay5sKVBdcS9l6EEOMTLiKD+7zILkeOgQGoFZrI0CvYx+ksk1y9KDo8S+mTyTAhi7JfGT08ViAIT/yjQAh9KKlzrXvvY8leeNTuAaA8pizW/klzFM3akEZSnPzXtInRvpTylTEZzBiVhUGN0IAEqMHpHFYS5y1XfzKk2YAv9qhGcT1nqVy0Jv1mP+y+EqIVcj5QI0geaWl/e1g9JqMteS6bUPJrswmM5binsKSbG5WI463w1tnh36RJD1kNGnk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Tm1yK0U3d1VNYWM0L2VFUXRtbm4vYjZjaFlibzgrd1UrRzZTcGh0MVFDa3JF?=
 =?utf-8?B?VmgwQnhFR2dVT1Vla21IaEFtZXQrb2RoUktBSUtMRXcxdEorQlpJbTgyaXFP?=
 =?utf-8?B?cGdrc2tMSWl0UTNDNGc1YWxZaGVIT2thZXh5R21WTzc5MVd0UEhDd2EySnRw?=
 =?utf-8?B?V2wrS0I2SGUxNUJyUXhCbmVuZ2t6VXF5ODMxUDBsa05oU3FNRDhNTm9vSHdk?=
 =?utf-8?B?MUdoV2Q3VEVjVDF5aWh3VzgxVmt6ZVFzcTlYenJlV3c2MzFtWWg5QldoUDZZ?=
 =?utf-8?B?dUFBVExnMjZGNW5TTzZoVStINFd1WUFmd2VMY3NnMm5LUk9RbUIvZEUwN3Yx?=
 =?utf-8?B?aVk1SU9yRmN4NFJNTHY1cG0vNmI5UVRoblQ1dXYrTUkybTQ0ZXhMODFGV1lx?=
 =?utf-8?B?blJWUzgvSXpZeHhOSndsRTRFd1RjRTRjZXVGS25zc1VVd2pkdFhZQTk0YVV0?=
 =?utf-8?B?YWFQLzB2U3A1Q2xQUkFlb21lby93VjA2TWVqOU9rd0ZMK09FUEhYdkVkSC94?=
 =?utf-8?B?SVAvMVNFSlFpRDVBbnlSdDZDdjMxVFVxZm5EdEwvb2NKazdaUElMb2U3ZmE2?=
 =?utf-8?B?ZmtXVkNXQWpKQmp2SmFrYUhNSkNkTVlsNnkwYzUrWDlOWmpEUmxEK2Zyakc1?=
 =?utf-8?B?SFEyaGFXSkdjQ2piUDZLVGhPUmQ3b3pzczgxWUZCR1NoNE16UzZCS0dDZzVi?=
 =?utf-8?B?STl5bTNzMitUdVZDQjcxM1ZRenVTaklzTGdWQ3NKWm85VTY4Q1Y4Zi9vdjNn?=
 =?utf-8?B?TlgreHRFNGh5V0tSTkVuNDZRY05DM1VTU2Rqd1FQcUs3U3ZnaTZPTUF6a2o0?=
 =?utf-8?B?d3ZOWWRqMjNlZTRjL3Nub0MrTmtpSTRrVFVwdE9GZ21BSW1ON2ZHNVRYb0ZT?=
 =?utf-8?B?b1h1eEszYWRLWnZmU2x6dHU0YTl0WlUyR3M3V0ppRGgvRW14N09YNERrd0ZH?=
 =?utf-8?B?WkVPcXVnekNucUxsZHczQ293b0Y3OTFvMFdSNDYrcHJnZkpnelJwTXFiV2ZH?=
 =?utf-8?B?WmN1aFQ4WEo0VGU1T0ZIem1kVmR4TFhlaHNoWUJpYWRxUStvMmF3VXc5M1E1?=
 =?utf-8?B?SkZPTis1eVRFMWhHYkR3Mk9qSGJXTEg0YktxZDVnSEZpb0FjMi8wa2NDbllx?=
 =?utf-8?B?ZEhENzNiQkNEQjlrSE40MENpekNNYmFCc1JEbHFOR1VUc05MbE1MaWJ1Yml2?=
 =?utf-8?B?ZTk1TTZ2WlNaTWhkT3NsZU5DTHo5TlNPeUJTRXJPM2h1WkhEbHdab05UcVRR?=
 =?utf-8?B?aGVvbFpWU1ZtTW9BMFp2a0RiSVZrUFNrV3dDZldPRGVXS2ljOHJhcitaR0wy?=
 =?utf-8?B?N3Z4R1NDZE1HNTh3YzlidkhJZzhCeStxZTlobXB4NDNSOGpseWZFeFBZQ3Ju?=
 =?utf-8?B?WVdsWS9QcU56YUJzOVdFUExyVUc5Y050YlpMcitxU1VhUkhjQ2d6VXRENks4?=
 =?utf-8?B?Mi9LQTdZOTYvZUNQRk5reG82UjN3YzNDbkdJczFobElYaFM5clNBVGF0YTg1?=
 =?utf-8?B?a0QyZVdNZ3ExUzJaNm1UU0JCUVV0dktqN1dNRzd1aWQ2aUt2U0J1ci9QZ0RG?=
 =?utf-8?B?QWJXbzRsemQyaGRnTk9uU250U3B0K0NJREU2NENQUklmMnhSaE5UWGErT2Q0?=
 =?utf-8?B?TGF0cFZFZ3U4NU9GTnhXVmpZVW1hVmVGNjJFTmt5THVINVAvamdNV1ZrOGV3?=
 =?utf-8?B?eERJaXlaRk9NQ3VOdGV6d0owcG1oSTduREE5ZTdOc1hkSjcrK1ZtVmV6anNG?=
 =?utf-8?B?ekJZREQvTk9KVGtBVXBCZ0RjdmNDTWhsbDlXb3ltRk53YmVoNmZjV0ZNZVR0?=
 =?utf-8?B?RytPdUd4VTJVMjBWQ2d2eC9tNFAvTjdSSVF1YUI1NkpYeEhFdXNzS0dqVTFR?=
 =?utf-8?B?RHdZSDZNR1hjcnRJYWQrWlhtSmd0K1kyUkpyZCtjekNiamRFNzJKQm4rUzVZ?=
 =?utf-8?B?SUh1d3VKbDFXTjVhRnZ5R0Zxa0lSczhxQWUwWmphS1l0NUtQdVZERm95d3pF?=
 =?utf-8?B?VXdIV0szb0Z2QjJBclZxMlBMWkRvVDNNSk4vODVTS0tMSXJHb2VKZEtlYXNI?=
 =?utf-8?B?UFpaYkdMMDhyNE51cFB0UW5sZDEzUyszVi90Q3h1V1llb25WdlVldWl2N2hp?=
 =?utf-8?B?Z0wzSzN1ai9YRURBR3F6TDl4Vy8vS3RHWWtscytweExBcWczR0xpYVl2eGRu?=
 =?utf-8?B?ZzNHZTg5a2svL3R5UnFKN0lJMmV2SE12SlhSRW9maEQ1NmZkRndmY1hoamNZ?=
 =?utf-8?B?NEVDbDFVWjRNbEVxemJEcWJWUHhkVjBML0RXS25nSzlWZHdOb3piMFNxSFIr?=
 =?utf-8?B?a1BCRzJia3Q4bGxCSHF2bEpHdVVkYkhuZUpuR2l0NExXalExMi8zQT09?=
X-Exchange-RoutingPolicyChecked:
	akx2T3318wnKG2umbZ+ajw5+UD5CVLB91t7t9neAIaohIAuxS15iGX65aLd8vgkH2+6LFU2WaANwPmRt15MpvyPFBkaYCJ2fmWvx62oPWAkU/dl3KzisXarcd20to+dUhzyJ65i/QoNaKEMnkFxLBeAo5AS+77KF6ctFJk0YBelF82DoseQPSJ/tb2ByfE2E0epF5zX4CpUFbe5XadbArW++tlTiFQqM+3+ZmXx2vsS1ROZh135d+9UZCd4aW1d7uWJbMvwgxH9X/l0uCPHQf0mcZNv+wQWr+eDOLKUKaldSrPVpFqynIcizKR6096oVk9aHzKjH+xadr2Wz440Fmw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22eb70bd-b0be-41bc-ea85-08df5ac6d4f7
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:16:53.5169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pjDm697H5+4wWc0Hx8tDdjQT5M+CGjatvRYFO4hsx5Sta8x847j1tF+mv4j64j1raSKKJ7Ypos0IdLfcp0TlUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB181021
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX6xjOPECMZV+A
 pZPp8HAmE8AV7sYu7d2vbOlgThjHJZ0nMqsnXj2H1p+VDzgAJLOoiY5oy7Kr2yctFJ75Psmo8c3
 96wWGZ52yhCOxUkRiP//i6sEPAoxzeRFEUh1dDDV72U9jBvwPACkk01ein+IGOAk5xbhrgLYW3U
 MC4YHuCdBmDuzr0rTxsD/XrP0zTcuV2KQmnTPdadD5eU3MT3eFf7N5RwxvcF6rGn+7+EJAGoLFX
 NGmkK9aWlEEs6V3EeLVZIRxQPxanwV6TROLIlbLrlHZzU4ArLSA8Ftd9eL0TQkAFRrHHsyzl1VC
 hPCzy+G/vaEDvJ2Mi4sspCzJyAt2mCSzwTGseKvfBpBQnguExGylXlAuZyu3oCG5S+3OjL3g6jT
 lBaOYsDG63mBwZPAGRhmol9uu1XHtNkJKphSZT98cHsRdXMzaKJSvApRrDAlcPiOH2V5xblaRlb
 smaH6Fk7a7bayZro/xA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX0LMEK7HFO1GI
 hrNQKRpTt4Y5FEp0F6u8kxyBksbaEfhneOzrD8+1i1EuiHndBGz50MWMbDJlBMGOSFdiUTTBDHK
 yya2w1lPWDL10Tvpy19I73L/1/QPmUO4wmEJVfAPDzELfCssDy4S
X-Proofpoint-ORIG-GUID: 3RHABKo95EoYEstpViPOE_oWzHzUYUkt
X-Authority-Analysis: v=2.4 cv=KZpHIgYD c=1 sm=1 tr=0 ts=6b2167fa cx=c_pps
 a=tGbvjRCxuxMasaU8K2d5rg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=gCqHtCoFrbnVdkC0DHMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 3RHABKo95EoYEstpViPOE_oWzHzUYUkt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 adultscore=0 spamscore=0
 bulkscore=0 impostorscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

On Thu, 3 Dec 2026 14:21:46 +0200, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 05:37:07PM +0000, Nuno Sá wrote:
> > As far as we know, downstream users of this driver only run the device
> > in single loop mode, with PLL1 bypassed and the VCXO on OSC_IN directly
> > feeding PLL2. Dual loop operation is only available through platform
> > data, which has no users.
> > 
> > So enforce single loop mode and always bypass PLL1: tristate its charge
> > pump, power down the REFA and REFB receivers and bypass the feedback
> > divider. The remaining PLL1 registers are left at their reset values,
> > so drop the PLL1 configuration options.
>
> Sounds to me that this should go before touching platform data.

Yeps, can do that even though it does not matter much!

- Nuno Sá

>
> -- 
> With Best Regards,
> Andy Shevchenko

