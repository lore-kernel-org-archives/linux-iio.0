Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420164;
	b=ZHwTe8ADmDBKIib5fFPyYiYQRDzKDyF7cA4ObrW4qVKQRNZEYteeK0/zdSsWXEAIWoE7
	 1eeI+KQpVRQDY0xXO143Ue4Tmn/mUAU50xHvtt9oHlgEBczxBH2rl/r8AlmJBo6hPRLH5
	 UR2rAR1nSyK0FUFnaYcRoPeuf4wW5r6PgUpoAVeXb2LSfMar9PbXCwaNg68y/y3Jmlhzs
	 dAJQjyjWRGh7NlYr36dSQUA9EwHe1kY9FInmjEWGc1kMgmvusaAWNXRxoGx1EHEuhvhtZ
	 UbwwcM3gg21WEfefwtVtXMh7IywHsVBP0RLdymVXmPsMX/EuTNv7K7S76vj9T1y7Uzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420164;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=;
	b=KIZzSn1Llm9BSx205H5Jrd90s/aEDnPMx64mJX5PjNUiDmcKMhzZsFiCwhPN1gLHkwsb
	 nGiXjdC+1RLjEVpCpu231eSjNm1UB6Zh1xJmnjSVVTXrJwIgeyoP2ZBLzX7LS6ueqeCJd
	 wFkVZTQw8mr4iRGBTkjSmfetIO1uwOpZNLUwPRjq+ra9lX0nGRd5BVX0NCyJ22fjP+Xx9
	 VTEA8egIYC/90P62Nqxv3UFI3xmM7oeWCzf1e+NScTQmxOAoCvuUy7ynk8IcDQKDE85XJ
	 WKUqVM7C2vLxRPT9BsYBzbc8/RfJ8yRUPHqpIbjP+vwH0uXRisrdL2mgkQdznPKW9NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=noNvb9PA;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=VVKpwJ5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6951606A326;
	Wed, 16 Dec 2026 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6951606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=noNvb9PA;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=VVKpwJ5F
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AhFw003638;
	Wed, 16 Dec 2026 06:22:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=; b=noNvb9P
	Ao5v3TjpyUU1aSMQQ1xJ7JsPWiMb/shSA9L60010qLWwvFNO0Q2rPen2rWE/vlPo
	TR1Y8857e08nvRY5SRhhT9v4YZDcYCRIghVVNTFUYOqWGo8nhEJ8s+wps2TGZLXy
	qTHjob4Rvh/SrVArfYKBAl2WXGVVozAb+5K0dgpv9tCujOzSotHYnxaZoD3KspMX
	t5C7UbhBr7Xj1R6i4icbkWGE/L3iIsLg+q4rmZwStnNNp8gvz1TYBOiKMljlE0Yb
	cmgBcqtYyVXE6/BAbWjo5PCkklvy6M5PcV44eqfOe9ChMOGb7E8Yzlr5vcf7MBNt
	NEDX8287IwanuZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=rpifk
	JPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=; b=VVKpwJ5FGn/sOXAIo4Jcn
	4h/PpKCLi4rmWJ/56WJJ5Sjh0nH4+1RCMuDf1A+jtaKbrzZ5ocuGKHokbaATKzb5
	gLA4iafdML11Ye0yRFn0XWeGuwU5OgKlec93LeRQsOaBpcYo8mrKuAuGwMn+Vm5q
	PpvMrXXz8D3/WfiTC3kTTOwWabJIrte/eaJQ3oSTpG5DvoI6QEXTKnAieuDd/kmi
	R9j5a7flTJ4rRZVfFHztdvAyiTwGIM2C7S1UXLJryp/cMvZLG3tNR42cVSWZcAO7
	K+IrhyTdcKFS9Sj07UYBS9T/nt72yfK2ec9498gS+PybGEgoOE/3kHu1W6yhFjR/
	w==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013004.outbound.protection.outlook.com [40.93.201.4])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfq34g-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:38 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sC+PqTusQyuKbyklYfu5SbyhAPMdG5/v6R9Fqa7ThhZu4VF830/4N/T9/wzIWRlOuR7uYPvB2jNwtJ8EnO1tvgyyNRvaHTkyu5LNchl80J8Tza1qVDhNS32awcwo8tW7XGFjsvROwyEBGIaUO5f2UzvmN9uQazpVoT2ApaB+Lv96kDR/sPzt4JZcsdFo+cWedNx6WARpej8K40x3AnKGRKOTKhpInCeC8YRlM2iU/FhtUoT2tez86EKY3diPrxZVhiTCVs3wOXXRQE+MC8dPdSkiIeAIKdckwbWALtiqXmRJgr1pANYtN6EfkwWOINXoePQ+Mgxq2QpcVGheKgRvMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=;
 b=L/4vH9c8QaZCUYLtkzCppSo48JrFuJ5rt5sHu4X1AB4pGiNJyNYkz18sQOIOoTIaxfrBS+Ntqgr14Vw4mmn0n1p2i93zUFQbU3/H9VxNsKx9xD3Z85AmvFbo/8CEnnD5MB+czsyEI09s5Rk5c5fyC31h4pX1dMNMT8CUAyMPTXFB479au7rzU6Q7/VIcj7Kb7hlslmluC8Sf8ylBHEdjnX+ysZcGA3egp2i5UNmVj1yKQnY4kMStlxEagxJXkDAL2ssI+4ByLDBWBDkSaoBphWtfAxR9ffoeO1ZxAGYMpXu1RwjG/s1wIe1uKTPwlLLvfQjAIKnjChb2GVWlZsTKpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:35 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:35 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:32 +0000
Subject: [PATCH v3 2/9] iio: adc: ad7793: sort includes alphabetically
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-2-e1f7fe5e40b4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=1531;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=xKsv7lKE9ii8b76R8D9Dd1Q5v4k3yZnQqDiFhxzoHk0=;
 b=apGlmGNjwe07KseIFUyXYFIoQBPpxB/709vpfbPtDLRTbyhB70LIIygtY6PKcDK9LABoPhk1u
 NsZFmZm5ZXaA1gjWgXxfAcL11tIi4/URgWeNNmGkW7UnhbDMGKbCrrV
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0021.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::14) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 56bf43c5-0f96-4c11-93e7-08df5b66e273
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 RHztbG0Cjn6BUdmHEjmcs9tqPgMHEXcrCBGDsFqbkBvyd4n4u+gQOSlVMxBSOzceYC2+IeXIMj+RDFeGsR01IYN5QXIontG681/RaMPXG3XzaW2OwxI74qulAqLs5zmaVl4O0XRpWAXkjPA0bDPw0tSwme/tk1eeT+E4i+l8k49FG3I/ncxbqCuCls9xWQFQAqglpzHB6ptVTsJexGnhUQZKbQwFSu78lYOAV3+UC9/270uS8qpE2aaQO7vpVXqFMxGyYYh2VlBfZjuMnmBS5SjX3JAx8rcZoGZAgASFRx9bLdIr+GsrsxLWZvOcQWVzQJo9ZvF3wJSch+4F8SF3mEng07GJdBhnRu7iRuqyAUY2LMvTtchlAjkBlcZLqcDzlSdpIGmowAz5ReVR2SyPO64bvE3LXtho3Y6X1Y4UXDNd3YF7/BZHmcVm4AhDQMrHu0dX+J6mrjzKVbtt5BJZa6KmWYljzLsDRrxNa780s9iji6Vl+i70DtLExa8yO9W6N6BH8PCGpAyyGyD2ve/fzf7pg+KLeuet9lv2KvKMC+f6CLE1B+4BDrSxeLImXdyq+cVsAyV7kCYIrTuiXrgeUyt7o4csvCjIt3CGHye2XrUMtXxs/eWneiit9vZwVKcl/kxvKNNwvucEMM3GmzIB05izu3uF2HyMNuUg3bYPDOA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?czdTdE92L0VtazR6MHZkK25tODF4c2FVeSthTVNxNktkRjN3dldFT0UyVThz?=
 =?utf-8?B?dllQdm1weWZJRFIrbmlkaVgrZzRYREVoK1UzSjd5MnByVHZKYWdGRVdub281?=
 =?utf-8?B?RDZQeVBWY016eURCSlpKbFFaWFg3Lys4azFrbWxablJNQ012TEx4OWhtbTFr?=
 =?utf-8?B?WGt6OHNKMVpmVHM0eHk3Qmp5VG11VHRtS2RmbmdLb1VSS29vMit4NG1uL0lF?=
 =?utf-8?B?V0x2bThzRVowdyswL21rVkJjUzR3cC9icWx4SnY5SFBzczlrQlFWbll4SnIr?=
 =?utf-8?B?b1N3dUxzS0NqczlERm5Vd3g1NWVvUmdDOC96TEJrc1Q4QVJXTEk5UEF0Tis2?=
 =?utf-8?B?YTh2NFlLZEQ2eEJoWkNFVUFYN2JjeHV2K05NNXd5Z1hDckVQM0YwQzRsWldN?=
 =?utf-8?B?YlVkZkRlNm5qeHMyVjNBYVRISlhjS29SVng5QStrbkRsN1YzeDR4TG5CYUFa?=
 =?utf-8?B?S1Vxcnh6dkpRR250R3R1VStmRVluTkRzVzRaRUxzcjB4cWtRWnJkVGpUbDUr?=
 =?utf-8?B?LzdLVHRLcDM0L2p6bkFERXdEYXlmck1NQTBjUUcyYS9ZdHlZQ2Q1UlF1QTF3?=
 =?utf-8?B?cDFWcEZMNjgyMWVYQ3AxRm1hS2F1bDVTMHdpdkVmbnN3cXcxTzZQOXVXVWxO?=
 =?utf-8?B?NHVDbGNLOXV4Qldtd2cvUzF5SCtiWkV6ZGZGZ0hNMkc4ejIwa2pTcCtHRE1y?=
 =?utf-8?B?RzZMWlBuSmFEMmUvRkNvdnlQSWVwMmtudkdGQUhsSUJ1LzN6SGs1VkQwQUh5?=
 =?utf-8?B?ZkdjeXZXNGZYcTF3SjVNb2haREtqWi9YSGNNQk43MlF2ZzZDYkh3YUduRzkv?=
 =?utf-8?B?dXg0cTJuQzcyMEVobGRGTGxvbFJ2UWFNeTZOS2hYeXJaWHdUU0syalZyRlZi?=
 =?utf-8?B?cjNOd3B6SS82YUQrY2NnRWRIaGt6b29GcHU3c2prdDBERHRkbkVjcHZ5QlQ0?=
 =?utf-8?B?U1JoeUN6SHpPbHkzQTR4RTFVSlB5N2Jza3lHUWljckF4MHZkSkhJc09Ic2hh?=
 =?utf-8?B?TUhVNm5BVUFzOFhmWkxJWDJhOHYxUHNCemNVMmVJT3RoSEsvcnM0cHQ2WXZ3?=
 =?utf-8?B?Q2kyQ1FmR1hQNHc3NlNFNlpISEh3VThZd1h3dlJzcGtsM0VCWVBDbkpIOHp1?=
 =?utf-8?B?a2hoeVZsbEpuZURBWW5CUFFuTWo1eE9kME9FaEJTM1d6THFncWtuMnVxRW1L?=
 =?utf-8?B?SXdVaGV0N1FxTjQ3MUVzbDZUNmxmaUFtSGZ1T1pSbGd3QzRGT0h2UWw5S1Zm?=
 =?utf-8?B?MXlhU3Vua0piR2tIVFoyOERIenBNdXorL0hBWEhRY3hvVHA3bS9NSHZQcm5M?=
 =?utf-8?B?Q2kxSnJyS3lsdDRDL2I5NHFianpueDF4L2RZNEFuenBXNDJaYWwrUGFyTzZG?=
 =?utf-8?B?WnhETGwrS2dGMWZpbTcrc2lydk1FYXdYNzh2bEFmSlAyYVMybU5sY3JxaHpy?=
 =?utf-8?B?dDJRbE5VcjRiUkppNWdIeUdXR3hqREV6bHB1VmRuOEJ0TlVMN1lFZFJVejda?=
 =?utf-8?B?Tjl4dVZleHRGZlE0VE5tYWJYVHgxRTd6b3VwOVJsUnVmTG1LK2NEdWI4Z01B?=
 =?utf-8?B?MFpaTWsvdTNhV3pQS3RJRHpIQ3Q0dlJHYk9lM1EvK3YyYnlrLzN4T09aeG1I?=
 =?utf-8?B?V0x6dmJlcnhhYUh1SUxBYVJvMXdHSXB0Z2J5aDgxRE84d0hkWmxoaEVDWmRq?=
 =?utf-8?B?SzliUXNwc0Fmc3NnNldIOTF6NVhBRmN3QXZFVmVFWUdpMEZYNGM0cDNEMUV0?=
 =?utf-8?B?Rml2Ylp2UU1EK3FlVTFLQUIzNytObHVZa2YyazJaS3Q3WjlZdVdBOGF6VzJU?=
 =?utf-8?B?NjhTRUp4OFlESlBudzZrdE1zQnBYOVF6azFjR0RNK1BqYmVINjJlQ28vaFdR?=
 =?utf-8?B?djBwSWo0S0FPS01YOE9WVnhZcmRxZ2ZwMk42THNSckM0TnhPNGFwK1pYUUtM?=
 =?utf-8?B?RnZNQ21FVkVEZnNuSlFTdktVOTRyR24vUkJxVU1MODR1R29mZUZNUTVjM1o2?=
 =?utf-8?B?SEg3eWgrRGI3aURJYnovTFkweDdpRElpakdDZFBNd3UvaW5ZZnRsVjUvUEZN?=
 =?utf-8?B?R3ZvSlc4K01BQUk0WldjWmRTcEY0YWt4RmV2V1VJdWxGdkdIY0ZLa2pwcDAx?=
 =?utf-8?B?Wk9vNkxYL1pBOUlNVG1tbzRMTU5pUDNBaEtOZVpiY09jd3BlNWJiZGM2K3N0?=
 =?utf-8?B?a0pDUXpQRlVPRFFBUERzcWt1cjZUMUhXL0UrTENmeUF6SkZJTkJHS0JaSTBj?=
 =?utf-8?B?aW5mSGtjNWRaT1Y3a3BoR0JoQ3doamVPeWRpcEYwWXcwMFNMcEd5VmVLTzRl?=
 =?utf-8?B?dzBLd0J3MnJPWjRhdTFlekpmeXRLMFZpcms4WHBXSnRvdzE5T2JrZz09?=
X-Exchange-RoutingPolicyChecked:
	VgEacxHJ9p2tx2gSf6T9g5Xhy3ze+/Ll3mytt20l4mde4hri/aylJbTIgKtZSc5NCd6YSo4uZgizvwAHvG9SRQEICaTGg1GtAzBJHMDJ/o3bkdj+G8rrji7L5YctIO+SIkc/6NxFVv4RN5PufTwbv1cXlDjhnNhOmSDPBWPyhS11khbLL6huG/3IRzoycKWgdg56V9axseDwxLQxP+Xghu1d3CJMFGusxvj4FEOAns6J6Cskp4PBzlL4MU5TA9ydRXUwTY5IpHPVUlMendx3vMM3Er6PFdeb9lavphocWcbt2riTBLLMet5PQAapj0emR1c3bCvrSUi/Y1fozTtveg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56bf43c5-0f96-4c11-93e7-08df5b66e273
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:35.5330
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sLb2Dg6TOTGLO+GtZ8BFFsKX05YKjnkn9iacFvvMHEC/vJw+ymlKbk4iRJVEyI+MTLlwcD7dKSRlXZF43pjipg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-GUID: vqPSO8bTq4G3o14Z56cy2Qk79IvWGNMT
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b22747e cx=c_pps
 a=WUa4KgmVXsEXRBJPWwSZ8Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=WNtqVvB3b03T1ZqFEhkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: vqPSO8bTq4G3o14Z56cy2Qk79IvWGNMT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4579i1Tiinoz
 MxNaY1bP1KQnyagO1dHackFZz3RZMdwtNfuvVBz8PRxfexSX2Jor9lSGOso1J/OErY0ZaNfqWZL
 Bryd4H5/vFtS8Vq5dtV3oTwfw7holxz+zXJQaw15ZzDQ/QiU2I/3rAXDVamMLU6T8K47sSJEruC
 cjkaMUwurUgydFE01YtkTgHNpY1XwG0KQEfRo2+EE/tkVPo7rlb4W9OW2FOabBY8pTYbJ/DF0RB
 fTMsMtA4P2WqMqVXmD8u+9Tv70+KN1tzoOMj0uVrE/Ac96IdGQhiTqXV9KqsxsUTd5LBxn7ChJ1
 kycKJrQ/RBbEPN7Mn3+wC2RxGlxFIihU++kJ7dw2thyTQL4p4liZvWUNFv/rLcnA7vBoFEC9M4W
 CbmHwBtLxINU2Uuh37gixFyWXrVFUiNUMPbStqBSybodZBUhbsqJYuv9tymTV0+e+uDam1VgdKz
 l96XhRmuGVAQM8Icz+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4LCaiJERW+NB
 Hs4XtHfyjPiGm1qbZx6wK2MAPGVHN7iFySdYFjSHSAbZWZjXyQjM7+Mu0pIWTpCy8he6bGr1HWx
 XBz7UpHEyGH+KwCqCsmeLl2iLNy2wIyLNTOH6ukmMO0xWPxD2Wgv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

Sort each group of includes alphabetically, so that the following
changes can add new ones in the right place.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 937c8b09ad45..14514489ca3e 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -5,25 +5,25 @@
  * Copyright 2011-2012 Analog Devices Inc.
  */
 
-#include <linux/interrupt.h>
-#include <linux/device.h>
-#include <linux/kernel.h>
-#include <linux/slab.h>
-#include <linux/sysfs.h>
-#include <linux/spi/spi.h>
-#include <linux/regulator/consumer.h>
-#include <linux/err.h>
-#include <linux/sched.h>
 #include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/spi/spi.h>
+#include <linux/sysfs.h>
 
+#include <linux/iio/adc/ad_sigma_delta.h>
+#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/buffer.h>
 #include <linux/iio/trigger.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
-#include <linux/iio/adc/ad_sigma_delta.h>
 #include <linux/platform_data/ad7793.h>
 
 /* Registers */

-- 
2.56.1

