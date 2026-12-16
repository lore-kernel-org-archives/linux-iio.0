Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422663;
	b=tgwd95tXxtW1aLPHdOAUClGF/MkGZEYzDbQ39BzyBiovUHNH5CycRi8YRidm/5k9r560
	 MwhUPElrNw94mDrvMMnBsJhVYvEjuzRB4B3X45eCOIP3boZSFCXylFzaCtmjIaFp0N2f1
	 HJ/m+09jeC2VRD0zSaixALj3sdpeRkTVCdSeugg2k3hk9qfGlnnwjsGMRzVeOzHFggbyZ
	 nZI58pQp+hhG8IdeWQDNlRuIHnNuAIWmP0j8yGmULC3XZyO+tF+oqwUeSW5SsualPPeJE
	 sOA/vV+npvwbL+Fsxhu2JFf2KpNP1/BiBqeLVO44qHx+ttskC+dWdRyCK1D99ypnfAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422663;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oXRGm+vBXCkzqJf0EYVhUXmMUBvl6Jd2R2tt/9I+mlc=;
	b=qr+QE3rDPrnMeossugGnrmRQW0T1wI9irSb6ScFTvrY6ME6KAv/gVeLL36+MmMdxwB9b
	 NRuLYnh1uSgJRC0anIHc33AomtxwkGxe7QXzhlxUOJyV8W4Y1qfU2J/+NOrS4rewgYj6R
	 yabYkf2UuZL/xSTGqF5dVnMTV4EQXEIMOlmILsLdz6o40JvB88i0mVnhbdSfLih54sTFf
	 dRCRXYcutUETJwPiz2jA14qZzra0Lud7R19dar/coxxhkpyH9oncZYzLQHUsNVKgPpR2m
	 zoj7tkPxu7t2SOghDX8Qikv03isvoQIesgPtJAIq3a6IaQBheBEZ5wxTk22kuEmn06w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=suXqRC3t;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ocNWegDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C0F606A31D;
	Wed, 16 Dec 2026 12:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=suXqRC3t;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ocNWegDi
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd6xN2415052;
	Wed, 16 Dec 2026 07:04:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=oXRGm+vBXCkzqJf0EYVhUXmMUBvl6Jd2R2tt/9I+mlc=; b=suXqRC3
	tHcG51CNgR/O4DW5rIjK3gf3WGnH6W9XfffH+ukS/QeGQvtd7IuIjsQ954DzCuBP
	kzRHa5uzJ4XRfbzJ2y4nbjpwWbLnU+S82D7KMPSNP8Ix1A9K4Ql3yOJGPc/8isu5
	4QRMfKmV9+sgt3pA5etdlI7yH6l7f4DhemjwSRxpPJ9QZTiqWbUPf+DdOmETxPrO
	Q63kheOmk37zKryz0row24kTtUt8d2E1Lmqc2Eb2k2D0sujYbIKL88WR66IDgCLt
	QEFmdvnt2Ho+aPijOP0hKHsyiwu6p05d9FxxJ6WkI6ghsGal2mw7MQYnDkoRROWT
	7z+XvStSBEFeIqg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=oXRGm
	+vBXCkzqJf0EYVhUXmMUBvl6Jd2R2tt/9I+mlc=; b=ocNWegDioky7uCvBMGBn0
	dW95+DgNbohNgSGW+DZdJwzJWW2N9pxQwYiuSKdSef6mj3NTJUmIgT8JnXQfb4NT
	VAViFw8XSltkrY/xyZUpemAS4FIz4GRAJ+zFNoCH0Nub8O/kYIvyXjmSve7UIz2v
	nYSvPoWgpEs2rB7ByT+uon34iQLHDLDKxyqATP++zje0mlaDFUV/HbaOZGoIx0Pe
	g/yHtET+2gu/W2DZPvpciCs7oJohAo/GTSBg+yy54zNWZCgXltEoLOPa2bLmfW7s
	YlSuvPYh6oDChhCYYEb48r2e6Jz8oLSBbe8QrEt30iplA1d0DNyKyW26BHqPz3//
	Q==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaktky9f-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:04:15 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mxvKALXoKML1XISI82Ks7J+WL9d3ydiEdUHDGbrjCqb6hsmVNmCdU29A3rdpZylXAjZWcN4MkPVpP3/9dcUJQq2+VaqyTrIqBLsvq+kLmgI8gAi6o/BH2QcndBEOw7lS2mZV0Ioe9mrGM4Op0IOuQKFbUKSi2hNBNpLZp15GfI4EwuW/gmXw+7F2HukeQ2b8ZEY4yt44btrzDvC2dQz4YT0s+VgZHLL1jQb6aDVEJbRK5Tj7k4iQu2k0AIrEVLSsKjm4lkNXRojaRwNvYgL1IljFSWI9Vhq4CMsQ3H1rxotY+d0nFKrugsLm4qOCpFY5J1bJpodorHd71Iz+3+B02g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oXRGm+vBXCkzqJf0EYVhUXmMUBvl6Jd2R2tt/9I+mlc=;
 b=aLO1wTqaqpNHPjw4a9wEwEAgP8EdWeZuW++o992A8dZ6jaasu5bvtJG9nWFyMkkY/F7cAl3Q1TmVmAGu+ley84uwZZr2BNnt9INAzvZQaodd8tzFHsho2eaMTUIqLl4uiruYOq295uJkreFiiUXu+PZvELh1me1+xG/h7P1Qj27Pkk5pzaB6rJP3m1/PJOXXLLsVw4D6E1798x4Am+C9X0IOZSeGawA642Wrl3Za6C8u+x2PGmTslRX7BDvSLlGaLo5V3UotuiLIRxLN7NMQz4Im+OnHj9f8lnymPCfGFLO+UCHXxEMylehY5FEKsU81pwW8Z8ZRyexzgODCyfFucw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:04:12 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:04:12 +0000
Date: Wed, 16 Dec 2026 12:04:08 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add firmware support
Message-ID: <20261216120408.7827f12b052ac435@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0148.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV0PR03MB603233:EE_
X-MS-Office365-Filtering-Correlation-Id: c12c0426-b238-4808-71bb-08df5b6cb2d5
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
 Z8p9EkmhIg6gKNGGHeNV7a0uzobMr6fuQgDGo9ngXj/sBpznIN+KimX5Pkw2yvEpcG7RgfM5OYvtEvBFTpJ+feyZ47f/ZIjiknqj+RQtxxKF0mktBHroiWhabngBeGUeabWq1CMN4ca/1idTSR3uFCiTSYaCIVcEhxUkgLy+J1BryWlmANKFuQhRgJUgJ5C2ODlP3SGw/08LSJB3ixwiMRyUvxsqCaOISRwI5u4ZsyIEVDXzF5iT+xbyJjqXquYiEvpEFnzOK2a+CY8f/SlwAoil1C0/QWwPWs4hGSsOLW97iota7b4wr1nb0v4iIXCukzfmdLYqB++hNZdo8h055fjjTB7XHhwj2gMYMTu264jWe3gXRD6wzdYBJt8DkcaMdXafPwFyrlvHphgt0BOelVtxHhDrLaUbTI3pwc5fM6lR9NoO+vKluK3ajAdbHtb/junKmOQuChoVcv31tFXXez1kRsGMqk1trkLc9SEPqY3L9sQnUFylqxaekDRqj4BPJRYL9EbWRzvl8KSq2tRagKbecci382RJ2uA8Z8L+A1jz0aWRlf/85r+4y0WybR1ZSzZ3WhLYjkkDKqNA5p0e1hvdf4E373bAvD1ljATABgQuUDtrromYmfo/lOg9mCUA
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?bkkzNndBYkUwajhNamhjalR3RUZUYzRIQ1FUaSs5MXpJUUg2WGdXZzBQRjlm?=
 =?utf-8?B?NG1WUTcwKyswcWJiQkFQWHFFaVo4MVFTUUR1UStQRHpQMGUwU3IzNEtjS01t?=
 =?utf-8?B?djZEdStEK0hFNGhNeUFmb2c3TXBVcXZidVF3YTBvYnhKRG9ZMkdQU3Nkek1E?=
 =?utf-8?B?bm5zaCtXdGVUREVMeUNFRzRKMmFNQkljSVNuMkp0alF6NENXdkozQ3RkTGN0?=
 =?utf-8?B?Q3lLNVJNTGpucWFsSzNubk9tc3diSTNwcXhMQTNVTEtwM2t3T1FuUjk4QzR1?=
 =?utf-8?B?N2MwMDdXa09RcDBqWmlUUzNEaUVmNW8vQWttUHBMYmdiUjJSVXNGRXdHWGps?=
 =?utf-8?B?SjNJRjI2d2lYTUZMQTJkdlRqbHhNVFo2L0tTMVk4U2hvWVBUSmlWSmVtdVp4?=
 =?utf-8?B?NlFpRFpPTTJIdzJYMUdBZlFydlZBQldKTkZwSi9yZmJNWWVaaFB6YjVidGlR?=
 =?utf-8?B?eEJyaHhXVDdHN2FrMXhwOHJ3NUZFL0ZySVU4WEpKek15a0kyZ1NBSVBuMS9q?=
 =?utf-8?B?UVlIaU1LYm5RaHhSK1hMb3YrVDBuRTlRVGNpL2tCMG1hZDhQa0FxMlZpV0lT?=
 =?utf-8?B?RUxJWUVZMUY4TWE4MTJJS3VSWmpSMlg4TFpicWhJUndOSW8wOFJjOTN4aWNn?=
 =?utf-8?B?c0FTNy9TSUNyUzk1eS95QWN0SzdHVENMU0FRdUZpSzRWQ2o5Wkd2UTNYQ29m?=
 =?utf-8?B?U0hCcm12WE5YZnk3RFNyYTRLUDh0c1NGMExQcktCSy9UUHRSQVlrSytwS3Nn?=
 =?utf-8?B?L3pEbVJyNFhEWWZMQlRKdzV1YXNwMWVKNm1LZzJ4NjcvUm0zMEJOV2pYOCtN?=
 =?utf-8?B?cXUwODE0SE94MWEyTVMwVUpoNlFBVFVmV1FGZmZzeTA3SnhwTmlDVVhQWm4w?=
 =?utf-8?B?eFFab1h5VmxFdlNKNERKdlJiT1ZtOUw5RTlJMnAzcnNId1J5bVR2NHJqUUhy?=
 =?utf-8?B?S0tERDVLRXNjS0NEaWpiSHBqSE5tZGhDQzMyeWVNdk91VXo4aHB6TXdJTzZk?=
 =?utf-8?B?aGg0UjByWnJpRzdxamF2aHViMG11N1JCQ1h3bXJiZHAwWWNieFV4YXpzTE85?=
 =?utf-8?B?WHU0QXNxZ1Vvcks5M21oTk1LZE1MT0dYbkdNUmJvaXE4bFV5SHhYeXpIU09F?=
 =?utf-8?B?Yndiai9LODA5ajNlQnBJQWZudk9UY3h0K2Z6K1A3dEZlWFI1TzQ1K2p5MG9n?=
 =?utf-8?B?Wk8vOUZnRmNkbW5aeG9WUW9DY2VvKzVrNi9tRThZbitSMllPMGUrYU1Rb1M5?=
 =?utf-8?B?UEo5c1o5WkpDVWhPMVJaOUk5djVGdzdOMUV0M1EvZzg1SmwwQ1cvU0UzN0ZD?=
 =?utf-8?B?akJjVnkxcCt4SE1CbTh3YTF3ZkZTVWlIWmRmME1jNHNBSncvQUJFYVNobUk3?=
 =?utf-8?B?alVQOGtYUkhOb0VObjBOS24vRjhoalpueUQ5eGs5R3d6Y0djdHYwbzA3anRq?=
 =?utf-8?B?a05vRVpONTRKTWtyUWpqdzhBemprc21sK0tRQ0Vib0p0ZlJpV1VoZDhYVjVK?=
 =?utf-8?B?VFZJVlNhYkhrcjRLeWc3Z2dRVTVaY1JwanEwMGVrcnJOS09oOU85cVhDTlVD?=
 =?utf-8?B?RUgwRCtHYXNsVk1hNWtUU0xvcSsvV3RvVENmZWphd2JkUGoyRkR2aTc2VWk3?=
 =?utf-8?B?bHcxTVQzejBWMXg1UHNzUEllVFBtSmkwcHZ6MkU5RFBKM20vNWZMTTFWYkJR?=
 =?utf-8?B?RnVoaCtveWt3WUx0U0gzRFBMY01pNmxWbEEyR0RkRkhWNWdIbCtUZ3hoTHlV?=
 =?utf-8?B?SGJocWdRZFd2OTNyVktiN1VyWlNtdHRUZFllZmx0NzBlK1pLN2lXM3JDZU81?=
 =?utf-8?B?TWttdFdVTlIxSDd6UFZEQnFIMEp4cnhnUWV2SUdla0Y0S2FmZU91VGxwbFMv?=
 =?utf-8?B?WWxzbUFIR1JYSHU2cmRySllZRXFNaFo1QUlDanlpK2ZWYmhMcVVhZTY2YjJi?=
 =?utf-8?B?eUVFaDhwUlAzVnh1MHp5dUluVE1ReGZsZUt3Ymd0cG40aVZGOUF5b0N3WUVz?=
 =?utf-8?B?M000NnZQQy9RMzNIWXFXcHJUeTJiRXk5cHVTZnp5anlnWnFDcTY2ckR3dGw4?=
 =?utf-8?B?SS9oTXJOUUlJbDM0dDQ2eEUxSWZLR1U3V0RhNUhxTU9aaEMxM09qUzRHVVk0?=
 =?utf-8?B?RkJEdjkwWW9RQmpVby9nZkcxWmpZaGZJUEZtWHFZVllpSUVXd0xiUXAxUld0?=
 =?utf-8?B?U2JWeldOVFNuUlhnVmtlbGxSaU43Qm9Vck9kU2N0QmFRNHRyc2dMVmZBN2V4?=
 =?utf-8?B?VHh0NkhKS21CVVAzcXZwdFZTRFB2REpVMFJpSzNyS1FYemxMbDJFSTBFRzdw?=
 =?utf-8?B?Rm51WEVvK2xwRjVQWG9tNUZZdExkL29BK2lTclhLbU9DZVViWDN0UT09?=
X-Exchange-RoutingPolicyChecked:
	dTgpFywjN7sXp5d+jahoyOtY5puH/0+imhiWf9bM9QUCFIIUvFznqrj8z02++GljjVW9CDN7LCoYfUnN/+IhSUIgoTP9wSikZOixHYECA4+pbWPNm7Q9CQRGvWpe8yqvJQ6/GpUH/2jtYy3Vf9FeYAmEypD4zO0zIw8JNLYxu1Wjf1ZGi/Hkj06LrDSbZR+pElUCtvL6tCZEB81pTCS9SueloA8TTN09tC1jPbZ16nX0oCPgPh0GCDX4UQ/LpIzAEMl8qfXRqahHkaHh9EB0xpfpoy+1PbnEgyGbVPlk/9d1CnkqvoiMg2k3am1Q94PynAK0/kKFeH2d/6qAyXpbKQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c12c0426-b238-4808-71bb-08df5b6cb2d5
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:04:12.6172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aX7RJTsRmGfSY+lQIjb3ySXvobUVsa2Dv090t/aUtPZzsASIGyJvNi3ZyxzoGG7pOcTZhKNFvEK+filQN2Mgdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Authority-Analysis: v=2.4 cv=I/Xw19gg c=1 sm=1 tr=0 ts=6b227e3f cx=c_pps
 a=DEJEzXtY41/hIaqkAZCRpw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=bC-a23v3AAAA:8 a=gAnH3GRIAAAA:8 a=EEQn2ZE7zwy7oLC7ZB4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXx/DQaKWetW8a
 IxHqjpczD8/LlAJ4Gxh9oYAp2VeDp2suEL3OdbAGXio4Krv+a0f7n3Qq12zpehUO3uO3LEAn7RL
 iZ6rhnUIYG5Qq+VjYuQlWzje54z/HxfIjmC4npqtksx1TGQPRNTBX9YNRDsoWF1AdqTZEYS10uW
 t8UsPGI6FxljoCmcBDmyScOCkksbff8/6Y05ITPCKcgicfs1roqybjAQltdrR41/BEaJbVJmo0Q
 FRI7reTF0tzcgJXEEH3kdakdHoUyjSdr8y6L/y45npO78kLZjOrzzxW8kNF9X2+m7de5hKUjEIZ
 G/X8NQy/nNduJBETX4yKR5UCAwLDZn0qSB0A6UOEUEvCRuzbF4vLkV1jRCvHxoH12G4iMIBEx5M
 Sosk+CYtrPj+WNpWMbtUkDJFMMwszzwCM6BT6C4mEy1zkztyk+K35JnN9A9+B1EMf/Hhkycohr0
 ejiGK7wEAO+d7XiyUqw==
X-Proofpoint-GUID: T4_4de8G6CW4VZcitpv25H7CJpnCi9Go
X-Proofpoint-ORIG-GUID: T4_4de8G6CW4VZcitpv25H7CJpnCi9Go
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX0Ovz4VcbQRNl
 UPXOMwVmflFlcJfTAM3ntUpBNGGyJVFZm5B9HMlfDOLwuB0zl5WrAIRK45alKX7EKHOmC6LYS7W
 lwT2dhs91v9rn5R2OTmV+YMz/wTJcXdjguLb8VkcGPrshCDWe1DO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, 16 Dec 2026 11:12:30 +0000, Nuno Sá wrote:
> The ad7793 driver can still only be configured through platform data,
> which nothing in tree provides anymore, and it refuses to probe without
> it. That leaves the driver unusable on any modern system. This series
> drops the platform data and adds a binding and firmware properties
> instead.
>
> The ad7266, ad7887 and ad7791 patches from previous revisions were
> already applied, so only the ad7793 ones are left.
>
> I want to keep the changes to a minimum and not end up with a big
> refactor.
>
> This series was also prepared with the help of AI tools.
>
> Changes in v3:
> - Drop the ad7887, ad7266 and ad7791 patches (applied).
> - Collect Reviewed-by tags from Rob and Andy.
> - Patches 2-3 (new):
>   - Sort the includes alphabetically and follow IWYU, as requested by
>     Andy, before the firmware support adds more of them.
> - Patch 4:
>   - Return -ENODATA instead of -ENODEV if there's no match data.
> - Patch 9:
>   - Check for adi,excitation-current-microamp presence first, so that
>     errors reading a present property are no longer ignored.
>   - Split the adi,excitation-pins error handling so that a read error
>     and a wrong number of entries are reported separately.
>   - Add a comment explaining why device_property_match_string() can
>     not be used for adi,excitation-pins.
>   - Use _mV for the new reference voltage variables.
>   - Put the ad7793_parse_excitation() prototype on a single line.
> - Link to v2: https://patch.msgid.link/20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com
>
> ---

Please disregard this! msmtp lost connection and failed to send the
complete series!

- Nuno Sá

> Nuno Sá (9):
>       dt-bindings: iio: adc: add AD7793 and similar ADCs
>       iio: adc: ad7793: sort includes alphabetically
>       iio: adc: ad7793: follow IWYU principle for includes
>       iio: adc: ad7793: use spi_get_device_match_data()
>       iio: adc: ad7793: enable the AVDD and DVDD supplies
>       iio: adc: ad7793: move platform data definitions into the driver
>       iio: adc: ad7793: rename platform data to config
>       iio: adc: ad7793: drop burnout current support
>       iio: adc: ad7793: add firmware support
>
>  .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++
>  MAINTAINERS                                        |   9 +
>  drivers/iio/adc/ad7793.c                           | 378 +++++++++++++++++----
>  include/linux/platform_data/ad7793.h               | 111 ------
>  4 files changed, 551 insertions(+), 175 deletions(-)
> ---
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> change-id: 20261111-iio-adi-legacy-platdata-63eaa0e33063
> --
>
> Thanks!
> - Nuno Sá

