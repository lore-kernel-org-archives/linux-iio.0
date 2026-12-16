Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422562;
	b=ycveRkOZ9KC7ZnmHfhSatJvBg6BdIlAHYPLKMYxdZNIRSQd1a01rDuVg1RtGioFKXVJq
	 9SntBKcZac9nG+UPMd66I+N+20OScD5UtawsXW+oKTc13bZ24VyvatnLBkFmHNTAQeLVJ
	 R1zXeuLAczmq1v9zDRmBdVJn2byh2vy8AQJ75D9PjvpcSeFgFTWRVkZh+J2vujQedY2km
	 6iL4rZeXNz2H1e/ZcJiKxkrs4EXnzlua5jJ530OA8N1wrbLcorxKiCInOleFFMa3ntW6X
	 jHXreHb6vZDIv3UDBenofPeMBHMdFGgsHKHMahlhQ8Hg7b8BOIEKj+I4NltdYNQ6vEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422562;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=;
	b=TtxVRgFyEXdxjieyXbxtVp1xkm0+nbooR2MOGdPfZSz54AAP1rZWmqOOgCsxgUTkvz7H
	 LQ5///u+qWOxHA3LFfgkeMkL8d2LyLLRlzDK/PqzLKBmJD1GbN5Q9RUH5jpqJOZ4kWmxQ
	 qYoErCUOwuq0lT3SrYK+w/6dYeisnozxBPMTsDjwOczz144Eq3n7rvCYcf6Pgz4pgYiBK
	 ZgVtm23kJsi2BEPtyOIAIu05JrBjU1+GYWJPBSj0RgfDKtoIoZy8hQr8WL9K2XJmfgj/M
	 7mJzIcHIdKVmzn51s7lKFlVeHvQcQtWes9LYxDh1Rj0bmzt9088no2GtoB62WPOpLuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oHZ9c7UG;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OY1sBbYZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38E6606A329;
	Wed, 16 Dec 2026 12:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oHZ9c7UG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OY1sBbYZ
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBencH1240909;
	Wed, 16 Dec 2026 07:02:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=; b=oHZ9c7U
	GW+FAFiAOX7LPeTEQHoHHialVJ0Q5cLDpcawdvqeC0BW+3NQ4MUP6qID2C+RapJt
	taxUH0CwqSzL8tUGPl/efRuly09nH8/kjAKIr43asSq/jthg/ABoz1iiHi7XSy1J
	9bMaMMysNHMxgWgb5dpg1ZIBzo6MjXNRci5GT347Q6+OSB6xrcSedlwBQoCw93WQ
	QuAMSKaQiz3rZb6YPHSSLjr1F0JrmIlRMXsljVPii6ImpQ3In8G77RP/6kL1U/Tk
	YVfoq/qtC7k54erlyfzhagwSWGx6pD9wa/D7lYSuIFzMF2b+p3tA8iRS7Tz4QXPl
	hzC/i1OTHgryLVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NaDZD
	wYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=; b=OY1sBbYZ+M5ZInm6GP3IF
	9a3N/T5iMU3t5kcX4IIDn94AIPB4pdaBaBMyzL4SGcreaMp3/lEylEWDO6eSJfty
	2W19V4ZeBv4RaqGzrpZHY7whl3FJjsf2CzVH/MS4mGFkvyvnqVVCSelOyYhoPltS
	MFr9+1mzOnJM9Hgp58ApWpY0tmGL+EL5aSBoa5nRGpUwj0CsbH6LKjMsUZIfvbjN
	aDQ9gxKKVlLOvAmEtRx6C/E9mmofEmDxr4oGyPaTW8ev2Jj8zAxZ5WiPvlEW3Sp4
	hnf7q6B48BAoZ0cZN9kswJ+H3fjo8Dn2RuTAMHdM6Z3U+S5wJ+OFuy5JlkDS/alw
	A==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vhx7-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:29 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xmJec0rfFZESDGQya+9h25QpqXpH3C6MifqpGu+UV7iHSAaX775/qQg9+8O5fGXwpxntkBUz55l3OcUamKevib3NzKNHdD14YH7N1iUu4bho+y0hq0hYeWxSJCFGuDXXOkGcEK8Kh/CnEEjL5NMpCsRTKhdDLlRIoOVORAEC8EcT8YTMKeEOCy6iRPnaUZKxzbXLdzXyw9pzQGg5dySywUngiWnrEwO0LeFwSju6f3J0xJyvpiHI9ERhQMR/FNlhw68O4XIX05jF7jIWjXxNO4OMFcnDNplnglOQwVF6MHxt1VvpM2VovAfCtLe4crjb/l78WcKUNtXkNV+olFew0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=;
 b=PXMncOueDEoAvMO5cVNRLTJXxs5HsY0Cy2i6qFOTHBaTnO/R+anxhCEIbwiH/A7O3PM/ajX3rpH6WeY8Sc2dAeWBiHAi2Kurz8hrE3Smurqu2Zme0tQ45MkmOMCZdaw7C7Xi72bNyzE1WyoTKK4+CLrukoN6GaQPAuwwemUCI7YnbECK9K9XAbGFSlWYdgK7wPbZGmIIdLJiSaodEJseQrss5NrN58ToZLFHvu/kC2KD2wtq/B+7tE9o/0J0/S1IsDiK8YJmKfO4dd2z3aBWyuODcBdOcSCc1w/xPFpWiD0kmKaW5vPQhwcCEK56/GNZ3GLFq+vV68GL1ThbzAoyQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:18 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:49 +0000
Subject: [PATCH v3 6/9] iio: adc: ad7793: move platform data definitions
 into the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-6-4c998810324f@analog.com>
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
        Jonathan Cameron <jic23@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=9888;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=43Opakqp7S+zE+VlXGenXVZYWBIzdRylf1SPDbbuvvc=;
 b=LqMciCTz6XWvCb43aFpofS94JnWVD5DNHuvTzjJQXhsZyS7ihVkQxIxdV8UJ8JgC8AjhCxq6w
 037JYDj7GVoBZSoUBFT8Jxc9bppMlqsf/uMzLV8sYO7Khu1LeqqN42Q
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA4P292CA0011.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e01cb054-7958-4eba-fabd-08df5b6c6ea1
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021135927099003|261026140227099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 rvg7erY88497m2HlX3in/ah+XEpek4At05T5Yuvh8VmnEcXJFWFmoKJieBtu4EeYTwMRD6CnTURd4EC+/4hXZmWKQvrUYip+N6xKmlIltaePsS8tQ6P4+RRHDWYwSH06YOaLFX62Qwq4IMFR4YbzgFSqRjEkX9fpU1NaN8U3HlkHCshk1Cc3YW8/Bicgc8zmbDHpEqZDWUxX9G0LsU/BzawJE+lUBVsmPz3/upfx32zRHdt1twPe0vpmFatts10JPhTdaAiuf+gFAJpk+wFF8/txNfNitnDXmiP2cKhquDPt5T+odojTU+ozarFFwJa5FExO4y/wKR+Ae4F5pCJKAGlZ/Ae0IweiVojnUfklioWoBKUaQfJ6Wf+0tX2jrezejz7YGGQBpRY+yQeA0pbboc8MvM/A17x9EfImK+QmdRW0sSUUPu3Nh9LYKDEfYzGOyRcxuP6of0FShbW0vHytUgC1HO1l+qNx5q8cfZac9/s/7OfJpg2huYipjPO8vnFKDP5GUA9x+uMKXJhJKLBMlMxW4o7ovvMDP5y8tFuk6Ji52bBwNPFvghXkxUvoV6XcYNL7hq+E1+7TY3dT0qxRzsZKnRlhWLhewHoovGw+kccwatvOA53r/oCd/hCHxSe9xofb4WmKqx4Wlj7vJqtfhC2FzuXKMhADlW8ZdJdOxJM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021135927099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?STJtdUU2TDRTdEVxUUFxTCtuM3VEUXpMMHo1QlE4dTJ1Tlc1elpKTnVaeWJJ?=
 =?utf-8?B?cUNPd1E0V3E3TENUKytmV0VTcGlxQ3FFSkFuS3JLcUZ1eVFvQ0FNK3hmV251?=
 =?utf-8?B?dXB2eTFkV0dEdTBydmxDYVNGb0FSNElSbndwemdRTE1WVWlBTE9qNnNSYTM3?=
 =?utf-8?B?dGlKV3hLQU9wLzYrOW5vZDJ0dm9OSXJ0L1pncjB4WUROWjMwdFVHbE9MS3pY?=
 =?utf-8?B?YTNhejJhVy9Kbm9DdWlhODdPVnBqZEJBbCtzcjViQW5DOWVnRmdJWWpzUFkz?=
 =?utf-8?B?ZTBaUVVVTElIU2NGUy9oZGNCRlc5aVNFcU5XM1hYRUtjVFV3SU4xWmMra3FO?=
 =?utf-8?B?OXhJclhDVVVwVVpvMVYwcVlOdlZ2aVhTeTg4VTBjOFVUTzI2QnB2VlNsY28x?=
 =?utf-8?B?QjdwODB2eTNsNng1aDR6K2h3WFBFejRYTS92NzY5cTIvQmRMMExuMkRGVHQ3?=
 =?utf-8?B?c0pvNU9UTWN0Wnh1c25NcFh3TThwamtnR1p1bjdTL1RYam55RlozVkliK1h1?=
 =?utf-8?B?MlpldXRzV0VVRU9ZYW9keldmRityZnJmdTJtaENlNXlwNThUVVBZOXh5NENC?=
 =?utf-8?B?R3ZlZjRhUmNueXdYYWdmL05xbGRlLzlpenhIMnUxaUFMN0xhbElmUjJ5UUVZ?=
 =?utf-8?B?MzVQaGQwcmQxWlc5N3dpYXlFZ2s4TjZvM3pRVHZ0YXVZQzNlVjFRSjRoR3VU?=
 =?utf-8?B?RWJ4dnB2Rm0rVnduTCtOZUhlazA1Q1FRWFVsNFRJRlhyTVlMSWFuTS9uWFY1?=
 =?utf-8?B?UGZxN2JvSHV2c1p2YVBOTWRmQXVoVmlDQlF3TUxScmxHcFlCdGU4TFBBd05N?=
 =?utf-8?B?MEFZKy85YWhub0FxNEllTkNENnRHRHUrenRlWUdhTHFZc1h2aE5ObjJHVy9X?=
 =?utf-8?B?LytqWEtmeThtMFVJZU1IcVhoOTMxWElacXlHQ1lPUzNWV3lxYVNpK0tGaWtN?=
 =?utf-8?B?U1JxRnhSNW5QU1lybDlXZERsZU1qMnhaTS85YXh0b1NjMllWYzBvazJJeDFH?=
 =?utf-8?B?QzVqQ3FPeW1pOS8zUGVXT1pkUVJ2a1FiV25COWZxZEVmaklpNFZTWUw5MmYy?=
 =?utf-8?B?QS94TTFNeEU5QVE1NVEvU0xlcG9jS2JZUjAveVhqekF5cFN5TVZhSDJBUkQ4?=
 =?utf-8?B?OXBCM1Bocis1OVJTQ05sWlNNSldBZnVkcUJWZnMveEVVZ1RDRHR5TURpTjhQ?=
 =?utf-8?B?YW1wUXdURzlaaGhtM0RXcmVXMlZGcW1tcVhTWU94N25GRUZ2VXZpa1dybzNu?=
 =?utf-8?B?QjR4Z0Y3aWtzb05JSHhNTmlWTWwyTjNNakM1STRMbkNGQm1jL09aQk5WM20v?=
 =?utf-8?B?NEdOalFpSXFMNTNHNktJQVlxN2VnWmpmR1NZSWhBY0NneUJlU04wS3VTRmEz?=
 =?utf-8?B?d1RXc1VRaG96WjJuWTB3SUtQYmlQTC94K2FWSDlEKzFOeG5vVHhLcWhBQm9J?=
 =?utf-8?B?R2l1U0IvVDdjUUxteHJKNTVnMXA2clB1RXEzbjNmMmlVWFBLU3JXWTdzRStz?=
 =?utf-8?B?ZTRNUGNqTW04OGxOMlBIblFjY3ArTUVhM3V4UUlCc2JlM0lIYkVLNDF4Tklp?=
 =?utf-8?B?ZEZlWCtqM3hjTEpPcndaZDNjZGNvNWNPaThaV3FxOStRWUR1RjkvMzF2RWt1?=
 =?utf-8?B?bFQwK1Y1NHpIQ1l2NThrY25kQlZYZ09tdW9GeGpnR2gwajh2eWhocXhqZldl?=
 =?utf-8?B?MDR1VGovUmxVNS9XQzJ4UHNjUGUvQm1zN01IMFVhNGs1ZTdNalRNb1AzK2lQ?=
 =?utf-8?B?dHhHK3JoV05uZXhHaC9yT1BUK0pDZFB5d285Q054V2RmbDEyeFlIU0VtRUkz?=
 =?utf-8?B?UFlwLzlRY1RvNVEzWGIzRFptc0VBMGdvYndmRDdLcnlWK2JaR1YwVjRRcllK?=
 =?utf-8?B?bVpUUVFCS3ppRHhrYkpubVcreURMUEtKVTZFcXY1OFl4WUtmcHE2Smp0clV1?=
 =?utf-8?B?NU9OMnloZER5by9aQ3R5Zm1XeG9yYVdOTlpkKzFlQTJqdlRYMU1vbkJlUjFj?=
 =?utf-8?B?NjBsalozbXduWVpRZ1JtUUxON3NOWG8zQXJFdUNKN21Xb0U5bUIvemJFSkxk?=
 =?utf-8?B?MTQ2cjRUNFVWd2lKcE9YZm9TcTVtWnpmdDNBVW04R1U2eEpIYzJLSUJhVmRw?=
 =?utf-8?B?ZFhnYy9zQ2JMckV2ckZsNmkwRGUwSDJhb2FURHdMN0IyY29SaWp0d28xUHhK?=
 =?utf-8?B?VzNhTVRRMmprelArb2VIempBZUdMa1VPMjNpQjIwQTdiSFJYMGZ6cVZObnJO?=
 =?utf-8?B?NDdPNFNlL001L1NqWE9rS00xeW9xMnlqbTVqYzlhQ1h4YTNHb05JdzNhZmdj?=
 =?utf-8?B?czNtbkNyb2ZOdC9sSDFxUmZPV2ZlNW9DMGJrdklDUDYrblphVk4wQT09?=
X-Exchange-RoutingPolicyChecked:
	g/+7euR6XgUn23kYdRssHvVqKt4Gey0UwD3scZ2dELENxrCR0gWEuV1WJ4KZsRU2oE0EKdZukQ0I3XSH4SLRu16ShMVn7LrvGxKD3Sujto+8A8fxX22NANbX8j2uAPkrsqRaUSOrJROxy7kSWPpwhMu+ZEVpUNRLuqbquopRd+Pb4LRN9KcmHQjLLCteFHRMO7E+cYaa5JiPW1hq+BEMNoo3VlpUvTpsRSuSGBZOxw3A14uDTrgIdORXP3d8EHItW2mEhJaHshaHyIM+jEDlczHKAYJeNjq3tuJkLaEEWBWWCFUISgYkzQsj36AKZyaI+bVOyUeN8vu6sMgIC9l5lA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e01cb054-7958-4eba-fabd-08df5b6c6ea1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:18.2436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FflOVO62UMrp40Qebp4fLS+2rI2WqHR+uhOCpe8QF1ij0BbRZ3W2V1yPMOIRERmsM+AZzBFoc7HTOMcN9UjFQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b227dd5 cx=c_pps
 a=0xEX3eBh0rLUWVDLTvkg2g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=QyXUC8HyAAAA:8 a=j5yyP2Gbos0Uq_e_A6QA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: WyPg62qTodRrj8g4-rBv_sD9Qqr7ZuYU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXz+Mymrcdh1zO
 cKap+KxclYeROOmsosFOKFbU0KGzNDOCz8PaJaWWNuqok6X3PbTsi/22H/YUrCMcplFEI4BkUJb
 UKMrBXWo+ZlyxcvZtc8Zp0EBajJQ1D+IiZ9g7JPwhRWu9ydtY51nPFqz5sR72/SK7yh7MLGzmHj
 LjVpVj4j2vTc5n+isHhcqLOYeSYroVrU9yuO8L42xK+iY8e4S29dcirDbzoM1tseG6MobzXq5OT
 O0TgqWyiSQ62XjNsVhIEq9jbm+MgwZgi7B1E4Gh6GFsQiq1pDj2nUmdcHQy0oMLzmHDAOUVziv2
 wU2tHh8rqIKa4cSxZx67xPqNvaPE3vIViWmBZ+Avcz5oThGsyXvrozCrsBrQMATEEIJrd1EZlIE
 +UhtqNmF3XFvC8fWMDj2xojygcnWCUjVpcy9sQLKtz5F7f+TpWxJdcqH2aq+eVTYG3/+FsXfd1y
 zTXZSQx3U8dXQv4BCBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6UI6pZa6FzCz
 /raADoUsc3PTsnIEHW7UALNjeAv/kxeMDbULcJ8W9Tt7LDpxcBZ0tftUtLoevegVnxKTermjNep
 SNA/YvZPEkC25jlkPK4s3F2g31L1uefshzBXB8OJzrcyfHeOwsSi
X-Proofpoint-GUID: WyPg62qTodRrj8g4-rBv_sD9Qqr7ZuYU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

There are no in-tree users of struct ad7793_platform_data and the
driver is about to get its configuration from firmware properties.
Move the enums and the structure from the platform data header into
the driver, where they are still useful to describe the configuration,
and drop the header.

No functional change.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 MAINTAINERS                          |   1 -
 drivers/iio/adc/ad7793.c             | 102 +++++++++++++++++++++++++++++++-
 include/linux/platform_data/ad7793.h | 111 -----------------------------------
 3 files changed, 101 insertions(+), 113 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5c24890b2f4a..0e53d26ff80b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1738,7 +1738,6 @@ S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
 F:	drivers/iio/adc/ad7793.c
-F:	include/linux/platform_data/ad7793.h
 
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 169db693f98c..e2e8a87a7810 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -23,7 +23,6 @@
 #include <linux/iio/adc/ad_sigma_delta.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
-#include <linux/platform_data/ad7793.h>
 
 /* Registers */
 #define AD7793_REG_COMM		0 /* Communications Register (WO, 8-bit) */
@@ -139,6 +138,107 @@
 #define AD7793_FLAG_HAS_GAIN		BIT(4)
 #define AD7793_FLAG_HAS_BUFFER		BIT(5)
 
+/**
+ * enum ad7793_clock_source - AD7793 clock source selection
+ * @AD7793_CLK_SRC_INT: Internal 64 kHz clock, not available at the CLK pin.
+ * @AD7793_CLK_SRC_INT_CO: Internal 64 kHz clock, available at the CLK pin.
+ * @AD7793_CLK_SRC_EXT: Use external clock.
+ * @AD7793_CLK_SRC_EXT_DIV2: Use external clock divided by 2.
+ */
+enum ad7793_clock_source {
+	AD7793_CLK_SRC_INT,
+	AD7793_CLK_SRC_INT_CO,
+	AD7793_CLK_SRC_EXT,
+	AD7793_CLK_SRC_EXT_DIV2,
+};
+
+/**
+ * enum ad7793_bias_voltage - AD7793 bias voltage selection
+ * @AD7793_BIAS_VOLTAGE_DISABLED: Bias voltage generator disabled
+ * @AD7793_BIAS_VOLTAGE_AIN1: Bias voltage connected to AIN1(-).
+ * @AD7793_BIAS_VOLTAGE_AIN2: Bias voltage connected to AIN2(-).
+ * @AD7793_BIAS_VOLTAGE_AIN3: Bias voltage connected to AIN3(-).
+ *	Only valid for AD7795/AD7796.
+ */
+enum ad7793_bias_voltage {
+	AD7793_BIAS_VOLTAGE_DISABLED,
+	AD7793_BIAS_VOLTAGE_AIN1,
+	AD7793_BIAS_VOLTAGE_AIN2,
+	AD7793_BIAS_VOLTAGE_AIN3,
+};
+
+/**
+ * enum ad7793_refsel - AD7793 reference voltage selection
+ * @AD7793_REFSEL_REFIN1: External reference applied between REFIN1(+)
+ *	and REFIN1(-).
+ * @AD7793_REFSEL_REFIN2: External reference applied between REFIN2(+)
+ *	and REFIN1(-). Only valid for AD7795/AD7796.
+ * @AD7793_REFSEL_INTERNAL: Internal 1.17 V reference.
+ */
+enum ad7793_refsel {
+	AD7793_REFSEL_REFIN1 = 0,
+	AD7793_REFSEL_REFIN2 = 1,
+	AD7793_REFSEL_INTERNAL = 2,
+};
+
+/**
+ * enum ad7793_current_source_direction - AD7793 excitation current direction
+ * @AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2: Current source IEXC1 connected to pin
+ *	IOUT1, current source IEXC2 connected to pin IOUT2.
+ * @AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1: Current source IEXC2 connected to pin
+ *	IOUT1, current source IEXC1 connected to pin IOUT2.
+ * @AD7793_IEXEC1_IEXEC2_IOUT1: Both current sources connected to pin IOUT1.
+ *	Only valid when the current sources are set to 10 uA or 210 uA.
+ * @AD7793_IEXEC1_IEXEC2_IOUT2: Both current sources connected to Pin IOUT2.
+ *	Only valid when the current ources are set to 10 uA or 210 uA.
+ */
+enum ad7793_current_source_direction {
+	AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2 = 0,
+	AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1 = 1,
+	AD7793_IEXEC1_IEXEC2_IOUT1 = 2,
+	AD7793_IEXEC1_IEXEC2_IOUT2 = 3,
+};
+
+/**
+ * enum ad7793_excitation_current - AD7793 excitation current selection
+ * @AD7793_IX_DISABLED: Excitation current Disabled.
+ * @AD7793_IX_10uA: Enable 10 micro-ampere excitation current.
+ * @AD7793_IX_210uA: Enable 210 micro-ampere excitation current.
+ * @AD7793_IX_1mA: Enable 1 milli-Ampere excitation current.
+ */
+enum ad7793_excitation_current {
+	AD7793_IX_DISABLED = 0,
+	AD7793_IX_10uA = 1,
+	AD7793_IX_210uA = 2,
+	AD7793_IX_1mA = 3,
+};
+
+/**
+ * struct ad7793_platform_data - AD7793 platform data
+ * @clock_src: Clock source selection
+ * @burnout_current: If set to true the 100nA burnout current is enabled.
+ * @boost_enable: Enable boost for the bias voltage generator.
+ * @buffered: If set to true configure the device for buffered input mode.
+ * @unipolar: If set to true sample in unipolar mode, if set to false sample in
+ *		bipolar mode.
+ * @refsel: Reference voltage selection
+ * @bias_voltage: Bias voltage selection
+ * @exitation_current: Excitation current selection
+ * @current_source_direction: Excitation current direction selection
+ */
+struct ad7793_platform_data {
+	enum ad7793_clock_source clock_src;
+	bool burnout_current;
+	bool boost_enable;
+	bool buffered;
+	bool unipolar;
+
+	enum ad7793_refsel refsel;
+	enum ad7793_bias_voltage bias_voltage;
+	enum ad7793_excitation_current exitation_current;
+	enum ad7793_current_source_direction current_source_direction;
+};
+
 struct ad7793_chip_info {
 	const char *name;
 	unsigned int id;
diff --git a/include/linux/platform_data/ad7793.h b/include/linux/platform_data/ad7793.h
deleted file mode 100644
index 7c697e58f02a..000000000000
--- a/include/linux/platform_data/ad7793.h
+++ /dev/null
@@ -1,111 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * AD7792/AD7793 SPI ADC driver
- *
- * Copyright 2011 Analog Devices Inc.
- */
-#ifndef __LINUX_PLATFORM_DATA_AD7793_H__
-#define __LINUX_PLATFORM_DATA_AD7793_H__
-
-/**
- * enum ad7793_clock_source - AD7793 clock source selection
- * @AD7793_CLK_SRC_INT: Internal 64 kHz clock, not available at the CLK pin.
- * @AD7793_CLK_SRC_INT_CO: Internal 64 kHz clock, available at the CLK pin.
- * @AD7793_CLK_SRC_EXT: Use external clock.
- * @AD7793_CLK_SRC_EXT_DIV2: Use external clock divided by 2.
- */
-enum ad7793_clock_source {
-	AD7793_CLK_SRC_INT,
-	AD7793_CLK_SRC_INT_CO,
-	AD7793_CLK_SRC_EXT,
-	AD7793_CLK_SRC_EXT_DIV2,
-};
-
-/**
- * enum ad7793_bias_voltage - AD7793 bias voltage selection
- * @AD7793_BIAS_VOLTAGE_DISABLED: Bias voltage generator disabled
- * @AD7793_BIAS_VOLTAGE_AIN1: Bias voltage connected to AIN1(-).
- * @AD7793_BIAS_VOLTAGE_AIN2: Bias voltage connected to AIN2(-).
- * @AD7793_BIAS_VOLTAGE_AIN3: Bias voltage connected to AIN3(-).
- *	Only valid for AD7795/AD7796.
- */
-enum ad7793_bias_voltage {
-	AD7793_BIAS_VOLTAGE_DISABLED,
-	AD7793_BIAS_VOLTAGE_AIN1,
-	AD7793_BIAS_VOLTAGE_AIN2,
-	AD7793_BIAS_VOLTAGE_AIN3,
-};
-
-/**
- * enum ad7793_refsel - AD7793 reference voltage selection
- * @AD7793_REFSEL_REFIN1: External reference applied between REFIN1(+)
- *	and REFIN1(-).
- * @AD7793_REFSEL_REFIN2: External reference applied between REFIN2(+)
- *	and REFIN1(-). Only valid for AD7795/AD7796.
- * @AD7793_REFSEL_INTERNAL: Internal 1.17 V reference.
- */
-enum ad7793_refsel {
-	AD7793_REFSEL_REFIN1 = 0,
-	AD7793_REFSEL_REFIN2 = 1,
-	AD7793_REFSEL_INTERNAL = 2,
-};
-
-/**
- * enum ad7793_current_source_direction - AD7793 excitation current direction
- * @AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2: Current source IEXC1 connected to pin
- *	IOUT1, current source IEXC2 connected to pin IOUT2.
- * @AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1: Current source IEXC2 connected to pin
- *	IOUT1, current source IEXC1 connected to pin IOUT2.
- * @AD7793_IEXEC1_IEXEC2_IOUT1: Both current sources connected to pin IOUT1.
- *	Only valid when the current sources are set to 10 uA or 210 uA.
- * @AD7793_IEXEC1_IEXEC2_IOUT2: Both current sources connected to Pin IOUT2.
- *	Only valid when the current ources are set to 10 uA or 210 uA.
- */
-enum ad7793_current_source_direction {
-	AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2 = 0,
-	AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1 = 1,
-	AD7793_IEXEC1_IEXEC2_IOUT1 = 2,
-	AD7793_IEXEC1_IEXEC2_IOUT2 = 3,
-};
-
-/**
- * enum ad7793_excitation_current - AD7793 excitation current selection
- * @AD7793_IX_DISABLED: Excitation current Disabled.
- * @AD7793_IX_10uA: Enable 10 micro-ampere excitation current.
- * @AD7793_IX_210uA: Enable 210 micro-ampere excitation current.
- * @AD7793_IX_1mA: Enable 1 milli-Ampere excitation current.
- */
-enum ad7793_excitation_current {
-	AD7793_IX_DISABLED = 0,
-	AD7793_IX_10uA = 1,
-	AD7793_IX_210uA = 2,
-	AD7793_IX_1mA = 3,
-};
-
-/**
- * struct ad7793_platform_data - AD7793 platform data
- * @clock_src: Clock source selection
- * @burnout_current: If set to true the 100nA burnout current is enabled.
- * @boost_enable: Enable boost for the bias voltage generator.
- * @buffered: If set to true configure the device for buffered input mode.
- * @unipolar: If set to true sample in unipolar mode, if set to false sample in
- *		bipolar mode.
- * @refsel: Reference voltage selection
- * @bias_voltage: Bias voltage selection
- * @exitation_current: Excitation current selection
- * @current_source_direction: Excitation current direction selection
- */
-struct ad7793_platform_data {
-	enum ad7793_clock_source clock_src;
-	bool burnout_current;
-	bool boost_enable;
-	bool buffered;
-	bool unipolar;
-
-	enum ad7793_refsel refsel;
-	enum ad7793_bias_voltage bias_voltage;
-	enum ad7793_excitation_current exitation_current;
-	enum ad7793_current_source_direction current_source_direction;
-};
-
-#endif /* IIO_ADC_AD7793_H_ */

-- 
2.56.1

