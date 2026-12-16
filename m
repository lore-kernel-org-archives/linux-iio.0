Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422602;
	b=BzWpntklur4eQLigDOfCBNpDP2Msl3mK112evIFHePlioZiV8pMiq/gKvHRNOwWjUBF3
	 Ru7VMyDS1xp6qHxDSi43ZDK1hocA0fQY/y/zPqbPRO207hCXF7j8ZlRfW8PNU+mutySCe
	 2kW5QHjECyFxiqBDWqZuu/G12nKo9R34NKOF/6GPR6wssZ7KZuhpjlLu+b5p9GbVnvsNr
	 WigGezpwI8KW8+tRunGXTmHmq6EXpY+qxdwoTEFz8GMr3BGeWpMUsY4ow6zB72QMll2+7
	 QPuzt5sf1uLcXGBVl+cCJtF6NoCJzLW2DDI6knTwuErvYfAAqwprx9sTboDIoHiIMng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422602;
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
	bh=YW3tAe0XP6EvmhlT6Wha8d8mmrqNrmN4EYdkoRaM/MU=;
	b=2iAYUw8vdaF4UbganEfgpHysOZnpskrOmdjRVCI/rlrAUnYIi8+19MUizfdLteM7iqx2
	 fPnmjUX68eMgKkCrpYbAXP/GDuXElHOklFnXr35BUuvIYWuXaVom201STTHedKSWd9eKb
	 9qOye0Va7p4JOAVPGDRJoDbJ2+FMzDGUy3kaiPTrEtMUsLVgg4lInYe933A/BEv26mc4A
	 FSGn1bynxPbECTXVZGy9yVQpjf1QY2z5B88X+8w/JqmZg+20kwVdE4stle65rzM3RI8Dl
	 Qd9cimDOVmyQkTMSvGzGunovRSf32uz2uGh1N9sJh3OWshgXhp0gkok7IDWSl4fIv3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=K4VoLhDE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JSFASm2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014E5606A329;
	Wed, 16 Dec 2026 12:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=K4VoLhDE;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JSFASm2f
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBe80G425743;
	Wed, 16 Dec 2026 07:03:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YW3tAe0XP6EvmhlT6Wha8d8mmrqNrmN4EYdkoRaM/MU=; b=K4VoLhD
	ESdNEsWt6UnkdxoBjs/Yahbbqf7fPwZZK+GwxNK3TsTE8f8BuHFep2vZn53JJ2gr
	jZcaP7UjmkAJKXTTJO49yYScTJe7TPg1787YLxhKEetfm3XK4z5fmSSxQZzsOGMg
	opnZP8C73IdvhexNlfUpv7AHQue0Rg4DjIrvKFQFDhQTHH+bS3Bv85yFgx3JV0ZL
	5K+GYpdExEB1Gj5/yJy3mBWoDwUQ7JO/oHZ4QkTq6CX896y4AEpIdIzj3cvp/WPn
	PQoEdOEVoFqPg/o5AgP+DDSrN0KMNufDD/AZvIDjWeFSfbm/cB5rTjxQUoWvGppW
	x/+fVs96j4A7Tag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YW3tA
	e0XP6EvmhlT6Wha8d8mmrqNrmN4EYdkoRaM/MU=; b=JSFASm2fPfgTdCopvXoI6
	V25aaDCLtTp1OHmgiKnXbhHFPGWxy9COV9ppb6HuJR6j9mFUNDnp6Qem1Ci1xF7c
	1/668mefk3Jenud7GMhQ+f5/zm+CmEBDOaYOMdPjuXg3bj2voz00UCZEI2yV/rdq
	qtZdtWBqbqq6pkpt1UtTTTd8FXjVX12RkeTQ0Ouu9PH7pK2AW6MdEjXh10W5RGK9
	SSuK2yVCr7NZzr5JLvp5BdqTu5I8knqhJK8TI7aGOLT9D3OODgBchb7PdDCrWBfb
	yvzgL/Ufbd9uMw1sn5OAnWuqeXlPgRDW2U2SYHZW/bejyUob8JfaoGsDgB640hqZ
	Q==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011037.outbound.protection.outlook.com [40.107.208.37])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfq8bh-6
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:03:16 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=moyLlN4R2sZqbnAKxdFPdVoNxJJow7pvolecqWTPF+jyHl78otoA6pL7UTDpTCdKinz4i6v8405IkSzKchbUWxZUaxHsMsrZ4RZi/x/8D8NuOpnGhcEw6QtFjEyXe/Za8AuT+WyYsGaZ013DUrgD7QeEKZ0Uh3xH013Lvjnh9g+cL3VEtw10ouvIUfpsBWnkQLq1EjDYo5sIcZqtxMDkVezXVOJN5eek6blhEfkI/V8lnI5P211QMotVmnCd9PyxMEI2KZ3SVwWgG68XRElxPRqSvD8mA8vB4O6cLIgcemzLUszthvw2gSOtiAs2GcxqXiHMSt5CMrzou0JqhLynlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YW3tAe0XP6EvmhlT6Wha8d8mmrqNrmN4EYdkoRaM/MU=;
 b=BwJNiC+z46nqrI2isrXE0AGyYig9LomKqM+DuC6mSf+JI/aiD0LGuGQeMQ0Z39pyEAqLbu8OjjbseT4GnFb8W5NQ0+/1SzJc/3KakebqxnSsCu0NTQQoVFg556M6Qeu7CWLR0p4F4Td81qumL/kQ95i4Wa4qOr1NnRUTFFs0SRMAuAPpJwapeM1uq1oKl7skSMe7sAnFNwfg8yL7amOWgP+koIPEzikpGgJ9axcVzRnLcC9zDS1euOkv1vVkHmICMAsV+kWVjYIdwWaUJtJAtg0ZwEq1znzpNmbXdd4NylsSv0FEXi944zdPUdt5smENhnkDDqioUorDZ3ShiV6Rew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:31 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:31 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:52 +0000
Subject: [PATCH v3 9/9] iio: adc: ad7793: add firmware support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-9-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=8359;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=lJp9uQmOpxr4dj+EdlNOfyIqh6E2q1fhfI3rdmSbiD4=;
 b=KuSIPJRLO7UHGb3+XYi5HWtLo2dBa8Quc6AU4f5Z2G6vhUp4MWp2mS8RhjAm4Ubn0MM/nBJyt
 ZiUlLIqWR7TC3RXS4qVksMoILlIJEnC4Zn/b4WCjYQR1asVtkA+JRe9
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1PEPF0000EF6E.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::70a) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c24e0f33-085c-4fcf-7b8e-08df5b6c7687
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 1RIr+aQsftYzUM/ecszM3i70A/aiS8UoHMu5+WzGrS/+oh9ezkKcJQeU+dlgPhPusLSaaxVZqf652Y/CQMPb5G0ihFJCQclHdfDu1CPxRREdBsgCmUz/RyyWRpDBvqCi9UFcl+Dp1EUbrXxY7NjLC6pvhUIDPTttez0GfOd+WLarPZVHGpK+WC7a/ZWZRZQFm50r51C5Pg6Xo2ttNsaujHKXt3i9oKwoDIiMYBBn1DxnghYKY+mLgtO5gniwdWrQ4LONtMvXOmMqPGrmsLYF/5mRGeIFym010Uu2N4J4qR3TpEHQRc0k2P3dLJ/RXncy7AzN6DwdyGHedfftbGMXYms/dMXjnXnyIYWEPhTfjsd7vr0WIce/bv8Yd+twM0Ijs+dtZZELSV5mfo1foA0gJ0fCUgfJQl6dsWVnBHMXO4E1cLUJVfptWHIFyvjQBh+QEK9P9rbIDFVkymNw7JzYlGGvG6KG3Tad/8JEscIsRiKT4Yv+fRF01y0mIbiChkvlm5izjhanfYzwuPFMTJV8J0Cq1Z+lYBalJ2imn9y6TQeC5UUxoqTCtwIZyb7tX7Ozfyu51HFIAPnG3Ms2/r7VAkTWkR/ZHCEYQPjp91b0OJj9Thxk06I6gqM5GlGa/FIsO/iN/jUvJqo0GcFbBeIf/oHxET0x4OpdbB+CTX5rHM0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?K0Y5dkc1SnAzQXlQd0hlMC91RGE5bEs5ZGFsNDN3SUFzaUFxSUhIWkMrV3BQ?=
 =?utf-8?B?VU9ub1E1Ky9lRTJPcHBNVWhONzB5QUxKSEwwMWhsRUR2SHV1SER4cUdRT244?=
 =?utf-8?B?eEtaSXVxM2YwL3QxV0tXeUN0aFlxTjJZRzBabkh1OXc5aXJ2OUxVV1o1eFUz?=
 =?utf-8?B?UmpadEJxaGlqZmFKV3pOUFBEREVGM2tBb29mK21zb1RHUHJSanlDWmQ0N1ky?=
 =?utf-8?B?eVpqeGMzNVFTMFpaMUc0M3dFNWxYcGpSRGpMVk5TWTFqdnJYQ2k5RExFZ2o1?=
 =?utf-8?B?cUpwL2dvTGk1dGhlUjdBZ3FTcDViRHhJRDVjaU4rK2FnejdvQlVYYVhxQU5o?=
 =?utf-8?B?NHdlWTE4cCtrNTRLaEJQQUlkYUo0TnVodVY1bXZ1K3VlQmI3Q1crWllXRm1a?=
 =?utf-8?B?NnB4U1NGaFd5aS9zUEdvdGhua01IanRNOFJ6YkhkbzRxZzl1TjB3Ui9tUXE2?=
 =?utf-8?B?QUZ1dFR0RjVwRldtbEkxdTE4TktFSk1wQUsvcUt6azNZNUp0TlJNUEExdkZi?=
 =?utf-8?B?aXJUSDZJT2RBL09QNm1GQmxUamcwQi9VWEU0SjRXcjdxZzVUbW12anEyNEg4?=
 =?utf-8?B?RVRtSVh5WklYdmZPbXZkeGI3UHEzMnFJT3p1S1FtZi9pd3U4TVJJSis3ZjVn?=
 =?utf-8?B?QTVHUWZXeC9yMURYZ1dERDUvc3dQa2w0OHdaOU1mOGFVSUlzZFBQQ0RYcXNW?=
 =?utf-8?B?cGVESEhnZW1BZW1TS0FJa0RJSk1HQ3J2SG9IOFBvQm1wV0F5Nm1Fek5TRWVq?=
 =?utf-8?B?SWREMXRpZVRLS1BFajJpZ3lKZlR1M21yNi9xai9FVTgreTNscTc5R0JSd2Rh?=
 =?utf-8?B?QU1HYWZNVkZJVFRUcXJMTGMyRERIMUNRUFVKSzE1cnM0TzNLSktqUE0vUGNZ?=
 =?utf-8?B?MHBDN0pzL01RQnorTDVubXNqRUo1OUVSRy9XVFh4Q0dmbndoMzBzeGdpRlg5?=
 =?utf-8?B?UTBXQUNQelBJNVhCQndJMzAydlVNSmliSzZzNTJya01BSk9GSWlKYUNwVWJx?=
 =?utf-8?B?dXJNNlZ0QlFRTnRIMmwwLzgxakxzK3dIODZxSDMwakxtVm40QUhNaTNiaURF?=
 =?utf-8?B?cXhhcEtnL3QxeTM1MmlOUU9jNU9rQU4yY29YajVXdFlEWldtVWg2VWVqUFUz?=
 =?utf-8?B?QVF3L0tab1NDL2Nyb3dZc1JwSTd3WERFcWJhei9EcURNbXZiVTBrai9yM1hB?=
 =?utf-8?B?UmtiaWs3SS9XTnIxNGMzdUFtVEtTTDY3Zm9wTjhNcVJ3cUhsVklXbXJKUHpi?=
 =?utf-8?B?T05YRXkwYm5mOHNHY2E1cmhId015OU95OWc0OUY1OXhmNHJiK2ZLSzBsbW5N?=
 =?utf-8?B?ZXNRN0NBOG0zaDZISisvYzY1ejRBN0VLNW1Ka1VaVnU3cDRxZi9IOXZCOWZI?=
 =?utf-8?B?NENzcWNXbHVGM28zbW1TZElPcEU5V3pMdFFHRTRBS0U0T01MRUlEdko4eVVO?=
 =?utf-8?B?aHpnL3d3WTJuL25sdW9OczMyNTYweTF6WlFJN09DdWhlOFZaNG8rb25oVlJi?=
 =?utf-8?B?QkhwQTkzM2RiTmNOc2ZoR1RubTlJTlJVeTdaQnE0RU14b2IybkhIMlpmQmdC?=
 =?utf-8?B?eXkxa0FkVVE5dGI3eDZEZXpNTWJuV2tCLzkwU3VnajMwY3RBZ1NYR0k1Y045?=
 =?utf-8?B?VThUZVc2STYrbEJLK3dEanBzMEtGK0RJVUdUU0ZQcEhkUWQzcGI0WERCOExi?=
 =?utf-8?B?SFk1V3VFR2ZQZXNMSlRKaTh5VW1yQXFTVk4vK2FtT1JoajRnSVNtZU9HREgz?=
 =?utf-8?B?TnVwK01lRm5uam9kaDdwUEYvVU83ZmR2SjhaMGxWc2Zxd1FuSTFVRTZ2NytI?=
 =?utf-8?B?RzJPYUhQUzd5ZnhqcytTWGhNVVpJTW1aUXlsRmQ1aUYzSjNXRUF0YTZjcC95?=
 =?utf-8?B?Uy9UdHRlYUhZdjVqOXhWOHhnOHN3R1g2Um9jb2wvYUcycFJrem96UjMzWW93?=
 =?utf-8?B?MVlVYm9nS1MyRXdxYTF2czJhKzJ1WW5BNm5JQ09mSURRYUlpZ3p6L05OSVQ0?=
 =?utf-8?B?aW01M0lRQzVWUHZOQzdCRFQ3OWtFQlA4VWRDZWRDNi9oQTkwV3RLS3ZWVXh3?=
 =?utf-8?B?eC90a0U2aW8wd2wyZzB3KzRtbEtOeVlnZ2lNRmhpT2d5RVJzUUJ6N0s3bFQ2?=
 =?utf-8?B?TzR3MTdKR1YrRkVzVm5xREdUY1VFeng0eGxydWt4cFlFeG9xQ2xnTDAxNE9D?=
 =?utf-8?B?aFRZOGhNSFArdEpWc3NQS3djdnNtY0lPK1hYSHdPZU5QTDJJMFZVcGNEQnpK?=
 =?utf-8?B?REttbEVYUHRUeGltR25kaWNDSmxaQUhNeUVnbWIrYW1XMlZMRjhsbjlLWXdq?=
 =?utf-8?B?cytxQlhSU3BZS2lhbjRRS3NDbmdDZEtLb25NMndwNDdTQndzcU1tdz09?=
X-Exchange-RoutingPolicyChecked:
	Ino9+AzKoAzsayP7kkLDjz7bmPDT0SeVY4YXE1NaRNuKbiadKcCuMLMgFlypKkdvJw/mjz7mDeO2XzvHVZmMcdlDoTyltk3eqlkOpr/VbIX8yMPVEsm+n3spBHhQp6vLRHD5Hd0KqzSUr0GWqyDZkuW5jrDY7UubGO5kn5qSLE96ijLVBexMl1RKHyqXcSe26zd1mEiYQV2nZT7uHcP4a6xbxasf47TdyAdG9Niv6g10DTCngW/k/Wj5WWCAalvpnL0sVFgGfrXUp63+gIEL/h3L6R/4FRQd9YhIhGWyqLMvibK9y5MwsACFL4w2nihDmlEtekD+dmE3fsn0L4oxlQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c24e0f33-085c-4fcf-7b8e-08df5b6c7687
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:31.4253
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C1AKQNVL/aLZjiyme7BOWN/YHO2N38xqEhfd4ZIHSMcVXL7SJVrHhGXHl/M9V0+rC7krv2j348yAQlkoPdAv0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-GUID: kTJhjgAWLS95vGKFYNFfqP7UDpFWuuOu
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b227e04 cx=c_pps
 a=9z8yexD6E2gW5LInT/Y/IQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=yRLDmyoc_smLjin5z4sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: kTJhjgAWLS95vGKFYNFfqP7UDpFWuuOu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0UmDBjavIpKh
 vhgIL3FiBvIvi8dt9ayPcBrsd6Namu1KxKvTQwUWzNS5N5bn+lnASij5liBHbHbU8sF1wppxd9r
 ouz8P5XvyjGcopb7PYWqh1DBHqohOCatRePT16oM8NXGCQ2kdxbnLeX57x0bQmoCuMbk1ANcNfM
 9KZ0EBSeaEba9lbu9TCIwiKaC421ein7qDqotko1+K1Ql+swo4WBGVZj7INUFaRBJMqnjcTG+Wb
 rCJtdsif9LOC1Zour6nItfOSaYSMhZOf3Y+04dD/8Z4d0dAq7yAyw5062vWxF1JpD/4xCC1y//C
 57JpylZ3hFFq0d+FrRQKBsbLwDxDYTzYJMfUU6NbPqi3eksDVFm/bg0CSKx2RWIZzCG9HzDUqGk
 Vto0hrS6DoL8XUPzY9TIc4A06IM7MFSAMSSAk/ZH+i93FLEZApA2R40vRVu3ln8WTEWKR6PEKCV
 Bjj5rmqex5m/d35AsbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX+FDr3sXtOFCi
 fpAEVQ3UBAD4kglwRAsMOfxQTc3DVTFRcjnt6LsZI4sMDHnE7ArLFZ+a5G+sELZxN3CTgVtfd69
 SiD8c71KWyufa58+yGmCvOUiTe+sReY3JWastqVJ0OjvsKTSJV37
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

The driver refuses to probe without platform data, which no one can
provide anymore. That means the driver can not be used at all on a
modern system.

Get the configuration from firmware properties instead, following the
binding:

- The reference is REFIN (REFIN1) if refin-supply is present, REFIN2 if
  refin2-supply is present, and the internal 1.17 V reference otherwise.
  Parts without an internal reference need refin-supply.
- An external clock on the CLK pin is used if given. A 128 kHz clock
  is divided by 2 internally.
- The input buffer stays enabled (as it is at power-up) unless
  adi,low-source-impedance is set, and unipolar coding is used unless
  bipolar is set.
- The bias voltage generator and the excitation current sources get
  their own properties.

Also add an OF match table.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 169 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 154 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index d0f1f4fd14c3..48f9b84f1e04 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -7,18 +7,23 @@
 
 #include <linux/array_size.h>
 #include <linux/bits.h>
+#include <linux/clk.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/interrupt.h>
 #include <linux/math64.h>
 #include <linux/module.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
+#include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include <linux/iio/adc/ad_sigma_delta.h>
 #include <linux/iio/iio.h>
@@ -881,17 +886,142 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 	},
 };
 
+static int ad7793_parse_excitation(struct device *dev, struct ad7793_config *cfg)
+{
+	static const char * const iout_pins[] = { "iout1", "iout2" };
+	u32 pins[] = { 1, 2 };
+	const char *names[2];
+	u32 val;
+	int ret;
+
+	/* Excitation pins only matter if the excitation current is enabled */
+	if (!device_property_present(dev, "adi,excitation-current-microamp"))
+		return 0;
+
+	ret = device_property_read_u32(dev, "adi,excitation-current-microamp", &val);
+	if (ret)
+		return ret;
+
+	switch (val) {
+	case 10:
+		cfg->exitation_current = AD7793_IX_10uA;
+		break;
+	case 210:
+		cfg->exitation_current = AD7793_IX_210uA;
+		break;
+	case 1000:
+		cfg->exitation_current = AD7793_IX_1mA;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid excitation current: %u\n", val);
+	}
+
+	if (device_property_present(dev, "adi,excitation-pins")) {
+		ret = device_property_read_string_array(dev, "adi,excitation-pins",
+							names, ARRAY_SIZE(names));
+		if (ret < 0)
+			return ret;
+		if (ret != ARRAY_SIZE(names))
+			return dev_err_probe(dev, -EINVAL,
+					     "adi,excitation-pins needs %zu entries, got %d\n",
+					     ARRAY_SIZE(names), ret);
+
+		/*
+		 * IOUT pin number for IEXC1 and IEXC2. Both entries may name the
+		 * same pin, which device_property_match_string() can not tell
+		 * apart, so match each entry on its own.
+		 */
+		for (unsigned int i = 0; i < ARRAY_SIZE(names); i++) {
+			ret = match_string(iout_pins, ARRAY_SIZE(iout_pins),
+					   names[i]);
+			if (ret < 0)
+				return dev_err_probe(dev, ret,
+						     "Invalid adi,excitation-pins\n");
+
+			pins[i] = ret + 1;
+		}
+	}
+
+	if (pins[0] == 1 && pins[1] == 2)
+		cfg->current_source_direction = AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2;
+	else if (pins[0] == 2 && pins[1] == 1)
+		cfg->current_source_direction = AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1;
+	else if (pins[0] == 1)
+		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT1;
+	else
+		cfg->current_source_direction = AD7793_IEXEC1_IEXEC2_IOUT2;
+
+	return 0;
+}
+
+static int ad7793_parse_fw(struct device *dev, struct ad7793_config *cfg,
+			   unsigned int *vref_mV)
+{
+	static const char * const vbias_pins[] = { "ain1", "ain2", "ain3" };
+	static const char * const refin_names[] = { "refin", "refin2" };
+	unsigned long rate;
+	struct clk *clk;
+	int ret;
+
+	cfg->refsel = AD7793_REFSEL_INTERNAL;
+	for (unsigned int i = 0; i < ARRAY_SIZE(refin_names); i++) {
+		ret = devm_regulator_get_enable_read_voltage(dev, refin_names[i]);
+		if (ret < 0 && ret != -ENODEV)
+			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
+					     refin_names[i]);
+		if (ret == -ENODEV)
+			continue;
+
+		cfg->refsel = i;
+		*vref_mV = ret / 1000;
+		break;
+	}
+
+	if (cfg->refsel == AD7793_REFSEL_INTERNAL)
+		*vref_mV = 1170;
+
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get clock\n");
+
+	if (clk) {
+		rate = clk_get_rate(clk);
+		if (rate == 64 * HZ_PER_KHZ)
+			cfg->clock_src = AD7793_CLK_SRC_EXT;
+		else if (rate == 128 * HZ_PER_KHZ)
+			cfg->clock_src = AD7793_CLK_SRC_EXT_DIV2;
+		else
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid clock rate: %lu Hz\n", rate);
+	}
+
+	if (device_property_present(dev, "adi,vbias-pin")) {
+		ret = device_property_match_property_string(dev, "adi,vbias-pin",
+							    vbias_pins,
+							    ARRAY_SIZE(vbias_pins));
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "Invalid adi,vbias-pin\n");
+
+		cfg->bias_voltage = AD7793_BIAS_VOLTAGE_AIN1 + ret;
+		cfg->boost_enable = device_property_read_bool(dev, "adi,vbias-boost-enable");
+	}
+
+	cfg->buffered = !device_property_read_bool(dev, "adi,low-source-impedance");
+	cfg->unipolar = !device_property_read_bool(dev, "bipolar");
+
+	return ad7793_parse_excitation(dev, cfg);
+}
+
 static int ad7793_probe(struct spi_device *spi)
 {
 	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
-	const struct ad7793_config *cfg = dev_get_platdata(dev);
+	struct ad7793_config cfg = { };
 	struct ad7793_state *st;
 	struct iio_dev *indio_dev;
-	int ret, vref_mv = 0;
-
-	if (!cfg)
-		return dev_err_probe(dev, -ENODEV, "no platform data?\n");
+	unsigned int vref_mV;
+	int ret;
 
 	if (!spi->irq)
 		return dev_err_probe(dev, -ENODEV, "no IRQ?\n");
@@ -910,15 +1040,9 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
 
-	if (cfg->refsel != AD7793_REFSEL_INTERNAL) {
-		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
-		if (ret < 0)
-			return ret;
-
-		vref_mv = ret / 1000;
-	} else {
-		vref_mv = 1170; /* Built-in ref */
-	}
+	ret = ad7793_parse_fw(dev, &cfg, &vref_mV);
+	if (ret)
+		return ret;
 
 	st->chip_info = spi_get_device_match_data(spi);
 	if (!st->chip_info)
@@ -934,7 +1058,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	ret = ad7793_setup(indio_dev, cfg, vref_mv);
+	ret = ad7793_setup(indio_dev, &cfg, vref_mV);
 	if (ret)
 		return ret;
 
@@ -955,9 +1079,24 @@ static const struct spi_device_id ad7793_id[] = {
 };
 MODULE_DEVICE_TABLE(spi, ad7793_id);
 
+static const struct of_device_id ad7793_of_match[] = {
+	{ .compatible = "adi,ad7785", .data = &ad7793_chip_info_tbl[ID_AD7785] },
+	{ .compatible = "adi,ad7792", .data = &ad7793_chip_info_tbl[ID_AD7792] },
+	{ .compatible = "adi,ad7793", .data = &ad7793_chip_info_tbl[ID_AD7793] },
+	{ .compatible = "adi,ad7794", .data = &ad7793_chip_info_tbl[ID_AD7794] },
+	{ .compatible = "adi,ad7795", .data = &ad7793_chip_info_tbl[ID_AD7795] },
+	{ .compatible = "adi,ad7796", .data = &ad7793_chip_info_tbl[ID_AD7796] },
+	{ .compatible = "adi,ad7797", .data = &ad7793_chip_info_tbl[ID_AD7797] },
+	{ .compatible = "adi,ad7798", .data = &ad7793_chip_info_tbl[ID_AD7798] },
+	{ .compatible = "adi,ad7799", .data = &ad7793_chip_info_tbl[ID_AD7799] },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ad7793_of_match);
+
 static struct spi_driver ad7793_driver = {
 	.driver = {
 		.name	= "ad7793",
+		.of_match_table = ad7793_of_match,
 	},
 	.probe		= ad7793_probe,
 	.id_table	= ad7793_id,

-- 
2.56.1

