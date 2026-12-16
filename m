Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422529;
	b=vqmjHfsU5IoPiJcJjswaGSmzKEQsK2jh7AAOZApSj+qNe4vdA50FOzJiwsaV9/vJOeU4
	 woWgLTvH1ezx9wvUXDoXxcgCgOD+yetBoaXzp4LSLI3HGC7RjOLLcu9HJHq5ZeRqsoq6M
	 nFX33KUg/3/IqA0np5ylm49j4bdm217NIZUXrDo1N9zSF1txgTJKVaJzu58Pj5mW/0qh/
	 thtMzbXSVk6yWoCvUAjJqeLmE8PBcck6wTmIM9CBRr2L3bbhNedRDyhTqgc4rZykcThmG
	 WJiWi0C6AxumqF/6ogCPCiUB9sSjSmM+a9mSNi2eLvSDIFsEakU5bsAApIIMd0x0Uhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422529;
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
	b=5g6MOJjYDqMckJMmFb0WNBqiqMS4zX53bFCmW4+P9EDqk4nHPrN9w912SLDmdH5E8fyz
	 C0u7yi77D27wHV68Tf5t+MsJg0d7DSuDc31iQm5XJh99dD6Iah0H1IIxMvc5xtMvQOTnC
	 oRVhu1fDiAckyV4/rXWuYtXmP3OJUxbsQNfzIkoHEA9ijmY3SuhdUaG8DQbjsrPM/s14r
	 woEV+tBkEdvgMPLMkA5pIXu0EHTrvnheVx6S9S87sKRd1974lGeHvisM8xzpTk4M+ivan
	 VhLdDiYKYzZhGLjaFrf5PPLZlkfwGLBGZYmsiox7UKN0QRvzO+SNyJSCkyO6DBCOk2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TIh7jmgv;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XBBnzW7m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBF1606A331;
	Wed, 16 Dec 2026 12:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBF1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TIh7jmgv;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=XBBnzW7m
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdNxO2069937;
	Wed, 16 Dec 2026 07:02:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ySJaZJyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=; b=TIh7jmg
	vBGt6yFhIlK+WAGo09m9i3WXA5k581UuJM6oABmalpO6lSBKFjSR434iLibIXTNK
	PUIcRmj5e5V91PUvuKxCQDXibj5AwTPZb0m1JqUvNnBXBDlzh9QAC827eYQBt0/A
	HTczygyTJ3WTve8GIRgWnGSdzifUMO1AjqQUeYapUAzrNYvD8mV179TnaTIYERVW
	Z87dZDdmT921qnc/arUR5y36Pla6xdHjbqH/Goya5ENS/J4gRrDSVZF1p4HNZX6a
	F8ygjxWDXQRuhG3jy9xxIUttHUDGdrK2zYDW/HgMrZLXxU0GGXXSERC6vPDriHIF
	sOQoMeYyPIQovrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ySJaZ
	JyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=; b=XBBnzW7mIDCl7R3zVdRfI
	0L6va+EfK54mvaORHCfcFQOXxRXj2hNtyBaCVLSVSA/CwGmchEPkvdFRzWej+vf+
	lGTPnfRcKd8oeWoQFoQSFUXBSXAmvkrEMiis9nGg+383uj9oa8S7cU/cKpns1e3Y
	9mSDEOCLuJM5q/DuPg4IJNgDAWRUdnoa3aGXMGfMDRja0KtwEVFKSOxvu04LbIDq
	zYZCbdE3i3HoRcOkxEuowYsXfin3fegVq1svpMsLzImkZEOIf6LDBxgQeKnqXe4T
	TAmwPYjOu66tTwG0p6k8Tke7R7448tvLRmn5CWunefSZW1xmLCw+rFFJ5AAXAoz/
	w==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8h06d-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:02 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KDzrmce8dGprwuF/TL10Pgkr1Beechzn9v6h4FuaFdom6T4tN0peOxA+BYuHAUu4tandw0tfRFm8DktkTtb4R73TTic7rR2prdvWj/8z/k3VXfSwN++J78I/RlIQxlOKFCSFcAgwUTXpSGuFoDVo75/RL16PU5DI15UZ+aPafFRCOoghWb/yqqzFyDSbegZkeEYXyt5ZL7GXO1L6yoHpxSchL4kn+fh0xk1v+j8x9lLn8yzP90cscS5Z2PHJphicVt789Rc43KGe8z4zjR+aOQjH+X/b2eVq+k9KKv4o+kpNWzuUYuF1ugD4jX0K0EbCbAqIR7MShPg2XEh/5oly+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ySJaZJyTZGXvkXISy6xg8t3v0zbDDDT6XhzHok2ByqU=;
 b=R/4pLEpLXJMHVg4XLZ6MHlFpBt4irZ2jVkXZdYQW8VTDuctAvfvwUh89f/4bciSgWlzjocHjUxpO/ZhI6KE9WkAFpK66lfMbuQniOpctjcia5S275qJDZZeH9qq30MjJ2RHJ5RPg5y8ZYGXoxAWGnnSqj2MiZAJeE8MzoeFrnGEL7NxbfF319ub/yWOs9QZCpa1OAwYpCuiUg7LJ/qxqC3inBahG6tZ+FU9rkkM54LNQcm26euU9G8BdCfee1EDNcK6VBktoaneFUEtaZ7b+8BCE3ydsjGmCzp8g2MUgqjSYFQQm6hjYduTZ7zmlRsm6moK65DZiIWjA6MnEsBbw+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:00 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:00 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:44 +0000
Subject: [PATCH v3 1/9] dt-bindings: iio: adc: add AD7793 and similar ADCs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-1-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=8895;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=bLDQRQd+kpIkw99kQ63UynAEeFLdRjRSP0ZunNBAQ4c=;
 b=szMl3Xftl/ZhgU/vspKcZQ8bxr15V9rFyvWVjO2zX0GFr2V73q4glIfW4uUKk1CPPX9Cmup9a
 3Dz7vfJSeuhBYzq38GDjd8wLtPOsKtH5AvH2HmhPxF3EKxS+Y1671p6
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0018.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::8)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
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
X-MS-Office365-Filtering-Correlation-Id: 867b66ba-26a4-4eb0-ec30-08df5b6c63a4
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021135927099003|261026140227099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|5023799004|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
 BwU7H4ylqDx4GIAnITWBkMMGthE2MzRgtYNuwtWcc9pF6yhlcu4zIx1SNo5yUjXpvJ5ZvlXG5wOKuvYbtVV1HEUOi8xWuZ1F/F4LfEwj9hpW8GunELUHnmDcxA99b9K0bT6f1dkuI+WqghexHJLmSrZezJ9gmggghy31iySHNwJO6csQrUwFGHYLI8fHCHoXRLY1qSdOupgEAuAIgKBRlEczV7SpAL7NW7cv6Nu5pHN0W8lKJlrQYoFuqm5VDzhOFlC5l6ilOTSpmyvL6eX9WrWviprcVmKMhiqHyyh4rWavs4+k4Vj1Kco81Rp1dkAB0MA+Shf1kipbauGuUDX2FUpwZ1M7H08oCOKMqevnCNjUAFHkzB+taOcDGfYSCcEXhiKdIWt5St+Ha1iHfhfphAOSb6QhQs4iO0oCp7GUqlUjgYMMP8VwW7iSVjjrpsRVacm0Eag6KakY5BVmWY0CBKAVDgxaARcGTIqYpkSQX57JFhrW/4j0SfmLGg+IU0V3N8otVA7ldnTiurQRCDMJGTWOv+VFiWaCjt4pvQgSXv7HuvI9KE6RnESRw2TgJfBedCCsBjVCuY2E6FkrBzlcRYZVoZf099JrD5WjcwYbdOw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021135927099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(5023799004)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZzUwOW9KMnpXaVRkQmlrREsxUjBEQWZndGNodnlIc2kySjQzMW5XRERxOTZk?=
 =?utf-8?B?WVYvL05EZk04V1pjUERzOXV2Nnkxem9hUGFtTzlRSVRENnJuWHZncGpMN1N3?=
 =?utf-8?B?b0pNdmVscVFJc3dKb3FxS2pGbnZzUTNySnFiMkJMWVF2TXFUVlNJZFk3VjhE?=
 =?utf-8?B?ZHdMMmo3aTBKSVAybm5PaU0weTQwaEdiSURwNjltdmtXRDNLT3B3QTF2NVdH?=
 =?utf-8?B?WTJjQ1JNYUVLamIyZ2RsL2pUY21VYVpJVjBFeUZVWUh4UUVZWThlZjdxQytB?=
 =?utf-8?B?Q2wzYWNXT3dUZjQ5c3M2eFVmandrNkRQT2U3VVNFc09QdVl5NFFFWWlZWnFt?=
 =?utf-8?B?RXlYK3V4NVZCNXZuNHlDZHp4NGFoUXdCZmw3a283aWJrQ3pWQ2M2T2xOeWdF?=
 =?utf-8?B?ZmVWWkZCY0JvWHJ4cTVTbXZleG80ankzWWpRNVVhUUR4WUh0c1U3eG0wZnkr?=
 =?utf-8?B?RXhrSlZHc0NxZXkvdWtjbHlxcmUwN1lwbGFtOTdkbDJwTW1oUkpHbkFNU21t?=
 =?utf-8?B?UzBadVNGRkhmYm5aYmJ6cm5reDVQUHIycjZMcVUyY2hxOEZHanhYYWFtQkxU?=
 =?utf-8?B?VjFOM3JJdUNOOG13ZCtvSEt3MTUwakFTQWc3Y2EvMWhRMjM3U3dkMll3dE9j?=
 =?utf-8?B?VHYxeE1GWk4vamFMZURjNXJ5Z1pMYjUySm1jekVwVC9QN0V5ZWpheVAwTXlt?=
 =?utf-8?B?WlBsQkhxK1VkMzdMLzRURTR6NVdNRkNPWU03LzlidmE0ajJKWDBVUHJjUXIr?=
 =?utf-8?B?UWpicit2cmFNazVEODFqejYwODU2bHhmditKelpoVDFRQkliY2x2emhXQk14?=
 =?utf-8?B?aE8vaEVFNnl1TVRZNy9ZTWJzUDRoUEJqbGhNMmhDSmxaTG1aVWRlSS9VRWR0?=
 =?utf-8?B?VVg3ajVHVjh2eG9Kb1psVlFNWW9neTBOZHBycnJHQnEwUDdkckQ0ZGVjRGRk?=
 =?utf-8?B?Y003RStlREZaNXZ4QktSYWx1QTJybVRGM2hBeDBtWE1PeHg2SHh6SHpyNlJQ?=
 =?utf-8?B?Snl6WEZuOWdBVHZ0aGFmdEs0TDZqMWRsNm53YnA1TlczMlVSS2d0Ri9oWnhY?=
 =?utf-8?B?NlJxZXc1MW1xU1NnMkRHcC9xY2J6MTRhbU5LZlM3NEVCdWh3Nko4T01HaEdD?=
 =?utf-8?B?UTBFVUNoWWk1d1ZQUkt2NDhldWZzRHZXbnJPZDNmWFV0TGorSC9zTUppa0lp?=
 =?utf-8?B?NHVSY21Jc2pHSEFPaEc2MjdFZVJzSEhHT0JDWTlzMksvbVdGbWlwSjNtYTB5?=
 =?utf-8?B?OHhCMmxIYmUyN2hBamlmZUxKdDRqODZuY1pucmZtVXozbUVZbkFteXFaNFAr?=
 =?utf-8?B?OXpkcHh0Ykp5azZ4eEFyRG82dU94QUM3Y09wT1Q0MnFOd1ExSVIzQU5kYzJi?=
 =?utf-8?B?bk9TSVgyYWRsTmdKMFg2b2o0NUQvYkVNMFdqMDBEd0VwcXhoVURLdi9XeTFM?=
 =?utf-8?B?aDlxaFNtdUUyOGc1cTcvYnViRGZBYTM4S0dpdGtFeC95dmt6MjdtRDYzblF4?=
 =?utf-8?B?c3AyQzlxa2hVTm16VkFrWUdWdU1ibkVGcjI0aWg2a0Z1MEV1ZGM5NnJZeFFq?=
 =?utf-8?B?bEFXN0txTVptc0RzeDRodzJjRUJvSTFzVmkyTEFFbmtONVZIWVNxMDV2Mnl0?=
 =?utf-8?B?bHRwS0JlOTFlZXlkSW1jUnFsQzNCZ29UcnlWdEtTMHgzWG5pemlHVVp4Mll6?=
 =?utf-8?B?UkxMRWxna0tFMkJta2l1WmJBd2JLTXIwUmw3V0k2UjBCSWZEN0liaHdCVW8v?=
 =?utf-8?B?dFVTY0lPNnlrd0ZSdFVZaHlLSXdia2w5R05ESjE4bGoyamR0eGlud3Q0a3p5?=
 =?utf-8?B?ZVZkSlBLYVY2eUlqNTdZZFRWZVJURnFNOXJ4ZzJPVDVzRkhNYTFwemM5dFI2?=
 =?utf-8?B?Sm9GNWxiaG5xUk9idWw1SkhwZ0JWMzRVWUVjTDY1anZNajhPcXpUcmFnRUYy?=
 =?utf-8?B?Z0Z1c1p6Q0Q2azhUcnNhMUM5T2x6UFFwRmlUdzVlQitZQXVtMDcvdHNDZU8y?=
 =?utf-8?B?T3Y5Y2c1ai9lOGZtTGJuVUhyT0V2ZUJZMy9VQS9vRVpDY0JKWDF1ZTg4czZD?=
 =?utf-8?B?L2c4WHBPdjY2cDFLRW9vOHFzODZwY1VjaHlnOHNVdy9aOEtoQjk2SkdkVmtS?=
 =?utf-8?B?eXZUQllUSFpSVW5EZ1M2c1RVTjNMWjhZTUMyWkRzR01iU2t2QUU5WG1Vdmtr?=
 =?utf-8?B?L0ZRMEJJMkhkQW9FS2k2SE82eHVlSHFKUlRvbkYwc1MyMC96V0pjY2ZnTXY0?=
 =?utf-8?B?eklyK1B6VTlFbElGYUV5Z096UzZhSTU3c0ZuSmdpVmJscTBsaFltSkFYSFFa?=
 =?utf-8?B?ZjNSOFVNSnNid1YxWXgwbGVlWFg5VHpVdDFOMmdlNHdzR1NZQXJUQT09?=
X-Exchange-RoutingPolicyChecked:
	bqkJYP2iT8bfqkZgqOZNrCQl6PZSKnox2ITAgxZRkiFEnp1+u4/IjYkMDhegkGVWb1Oik7G0Ly8d1r6f4jX2Y46laeEooN/57lMQ6bjsHZ/CKdRSewL6JK01IFFnRBnUclbLrvctUCuNaGTlthjppeUoaMCdNauXdiI2v+UV41Hh7Q6fSXclklsd0sRxk7Zx3A3HsO5/DlB25+3QfMClrqNAzc/MHE2wnkOcyWGzBts7RI5bKE2FokNPdoviumuNK6QVSgluCyCQtHbCF9rh5gbFCrdCZ1ru16uV2LcXKtp/QG2Gvk7n1nTwd4av/5rbv9M5MU5aiA5b8xdkAxANNw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 867b66ba-26a4-4eb0-ec30-08df5b6c63a4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:01:59.8994
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KJIAl3kFW5W1oKw07S/mOc6PrY4m7Dne4REm3c0EKztFUxbFX0sFRBKBRmZC2IorZra5AbfGtzOrNM7ycuZb9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-ORIG-GUID: TUU1Vc4JjAVc3NhI0pU8CISaeCtkozi_
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b227dba cx=c_pps
 a=OG2go9lluqTXThMTGVaEpw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=iRHHsuLH0UZ76JoTv14A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXz2MbkesbE2h1
 UzxPHe1GyZyV9DgPFgT8J88ogm54AcyCNngeyKKfPeJ9ynSWJfMNz6t/j35FxLQilgVoekfImnB
 JNOMw7R3SOkzS91bnv28PTjysSoFFt8YKBQ9MuqYqImbLDDoolswoAuiKJvCSzSUg/zDLDdkL++
 MhZGKRC2q6VwcUxBUyC9maNaNbi2VockKFZPlw8kpt3GEZQQn0usmsJhr1dhKFVuuYcSdSltDJ9
 7Ok4A1lv7aJzYlp9LnmMjI4vXyE46fPpOToGLLWKb6gUTd25giu0P8p00tiO1fUtyAguUB14nFR
 g0NrVnUaxXgmn0LNqCVhoBi+Z8CnLW70vVVy9vxzhHhDbJFv2i8PruTpEAl+3LbdDz9frbDF71g
 moS0x3Ezh588p8DY0XWmjeYdtnIeUF33qe9STP+rVBsrJOd23YODEuVMgwF+n1eXyDqTFuECVcG
 6gdkkyPK1yMXGQHPRZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX5q2lray/RAZQ
 uBR6pTsIFJKaQ0wU410KGyP4dRyaI8c7/yxCZQe4KVqBrPD8DPtBJimZpjIz4gnqjF45CFyF/rL
 YH1/q+YRam0g0C8NNEDlZYEejMVXvjHelPs+BdH1aSf1w7tO6Q2H
X-Proofpoint-GUID: TUU1Vc4JjAVc3NhI0pU8CISaeCtkozi_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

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

