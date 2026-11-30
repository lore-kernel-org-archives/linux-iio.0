Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060276;
	b=yspbVkpf6RQszJaI42prUz8GsMQb32fyCK/jLBwAW8CkkdArDn4ks4ApsDg9g8Lq1q6M
	 Y7CQwhmHVrv8HsV6/nIz5LPZFgvosYpT3AHWL8XNvgC96zHy4pkWjxau+J/CZYr65klkN
	 rZlqNNzXUXs8T0yrhVLP7IjZDkJr4HoTWKDyXdi5IE0Cqon1nGLuKxK4torWSzQzSyAHJ
	 UYutRwtPAM8MRhAKH72sm9TfhM7Gxg6Nnw9nOkyrs3ci3s9Q8xbPwVxjk1inzbpAox6HA
	 PoArx7Igam75ekx/Uo/bbRVzC1D0rJhqUhLH2F+fhtVu1EVntt6uikZ7zXf8wFCPzOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060276;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zO2i1vboATeg0MYtN1KIw/SS824M6EThqlqtlKOqADI=;
	b=w/olCGo3Ll7vM29BeXKy7ovKnHp8y/fAkg+xNB8xXrwnxE+I1YAT5vCIzVruIl9CNH94
	 eKBeQxQUa6hIObcRwEgebf5wPe7W1y9nYvaliEwHdUMCHybUn8i9uKRNG2wVA/0VDINLV
	 qMx3rrtqxUvoIW/mbzJDU0yoA57VNbqyuvhcrlUwiFcSr2CK+b3OArtBGicuHAbK2zzLk
	 fDw/l+2qgJ7sp2r4jQUTMn9/s0uOaYtLeEXmEQQiQFDzMJaMDiOHVPDrWVGQL6OaJ+U2Y
	 dXrYzKbnr+FyA8RzJUe+6tS2SYh60f4YiMTmhz2XZ/UnBkhNXr6hrSPyCbCn15nPCKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ipp9tW6i;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=0SgjZWWo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D567D606A31C;
	Mon, 30 Nov 2026 17:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D567D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ipp9tW6i;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=0SgjZWWo
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFj80j2967700;
	Mon, 30 Nov 2026 12:37:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=zO2i1vboATeg0MYtN1KIw/SS824M6EThqlqtlKOqADI=; b=ipp9tW6
	ibBxAiPTWfFYSYTQa4huiY/XsllFwl1lzLHwHeSkLbyHzi8dLL9UkHQS+A2Ip4wh
	BOEUmG1Qb6zfPN7CptXCOmQf4q8EQYW4j7ZALPrq4FbrETSUegVyUtPBDseSDJzg
	EZSh1qJlWNALjIIGC4okp90f/HKT9a3ZPNQg6Ex2coHBQ90WQ+VDxiWKZKQr0U+9
	oc5/un6iC5znP8kRdmP8BwVA7BXKeDj+w4xokF2fLdkDVRrchzIEUYbFt135WuOD
	eH+eBRR/5YRox3ZXPVHR4BNhadpGheC/MlJYgxH6G2Lq7JltwQ2jdN0AlnRPpMTJ
	o41pAq9l/rFa2UA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=zO2i1
	vboATeg0MYtN1KIw/SS824M6EThqlqtlKOqADI=; b=0SgjZWWo1leNn9jg2ft3X
	WZsAQFhcYOOTyKXmebIKsN3mUTPtllbv/Epm45J0RN927NZvCgTIX9oYeu7+DyMq
	oLyZHMyYI+QtkGOVbB6jULky3/JwXV0tuYlrJeEhYctef6Y5VXTHL7apJpT3eN6t
	j+dGDyMqQiy8yV7QMNzMDCvH2voQ3drCOUqw4y2yAb502QS62ah+2WKxcgEOZLzV
	oL17PM9zYp2VJVVEahf+6aJLzQaFFWcsVnVOuJiRXab60g2z1ktdJPeUBrCdElJf
	RcuXx0QbrfIDZjOPq8GFVPPAWshzCk2daHvOoRLY6fYPY/KUz1w6J9pzu/hgFra1
	w==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011062.outbound.protection.outlook.com [40.93.194.62])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8hvm5fjk-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ORu3PzQ/czu1Z2kKg29cDoTmF7CbTTsMjFgId1AcJQHmejFeX0zVAVf3HWGzzbRRIGygnikugritBNRikmyeijB3b65nGyQi08oLzRVIUxMjjprBYtGH6pz9Vtsom3xCsg/TplbNzSYwk7JAZ70OT0tRQ37479pDolMFcUJ8KQbuddRFa8MQ+hYJ+d8G7FIECTIww4IZdo1hsypd7eBzRO+nMh+XlFTbhOxZIELlMl3SksjuxK2VPMtqA2whVQGI4fFFsoqi87txF7Ux+9GeHzcG8ty36WonoJKKS5gZBgDggBEPV7yhn+xXdLuWEhuT70R8nej6XHfB16wtVeG7ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zO2i1vboATeg0MYtN1KIw/SS824M6EThqlqtlKOqADI=;
 b=sWJrN0hKRtaW1t3Lnqzlwhx/wBAgrKvJ0JeWLsQvVYcgz7Kz569mwC1zEzZsiBEAANGF57G0rgHJhf4PNQMPa/nYhl/7ipySBcc570WIF2zhJfmJiYkI9T/Xv5zV6CubvVCYb4w88GDB+L3mBzZJQr0Zz4HUV7pWHzBQanxAkax1pQxqL58UCcNUriNT9Wm1ePK7kaqJ924Ov0u41iVBGCjqnjBrEyWEvDYvUMfWpjF/qeGoQEBsqkejPSklol0BNQZLErGmZzrgv5Wyys1LGXuTQN+AREhAZqWWFnt0EgaCraGcQsHTSC/YzRA8ERWny6U2TPr2sO45DNFQ7m3Vuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ2PR03MB7044.namprd03.prod.outlook.com (2603:10b6:a03:4f3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:34 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:34 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:04 +0000
Subject: [PATCH 06/16] MAINTAINERS: add an entry for the AD9523 driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-6-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
In-Reply-To: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=1018;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=7Qbr/cQ2OYzEtLAmnDyHZaGwgtU27tSico0xH8tQ3x4=;
 b=oECZMkO6GpkDtn3aZ+8/c9CRqfjvvmFD+LR8Bho22vFvfi9VZA0RZW92ROahoKfwBn6eRV9x/
 Hz2mgElH4oCARGSzpO6lfP+bhCg2xkHpkRK9leInxeyM7vC4lgNflx1
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0061.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::25) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ2PR03MB7044:EE_
X-MS-Office365-Filtering-Correlation-Id: 36da0b56-196c-46b4-4b1e-08df4f089e5c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
 1NRSDJUdvuvwfd7EAyRzI9T1dFpnivj919smt9es3FNT11xHOAzzWyPDpTxfmVKavmPrL/m+GqAUU2qrhApsccZyxVDuetOFIsOIOEL43WXevN/0UKD5QcRrrdmDZ5L1p3Ly2Bv/VI0cuOyKHXkZZ1rY7HlbeSde8GEMjKUw/9leXHVqAQZs8pZcv+YJuRj6KAg0K91tzWr4uhhwC1jDfe/g9EOr1LZzGy3RNFxpTkMKdFSTDdxuWARySpP7hbOTuPXIeCeYJrXEFyDVDWMcNadpMTNsIHzT3dTNxLD1C7CYyly76S1Inz0CqL0V56BS+yhxgm7mhClnPm0jDiW7/9ZhkL05xoJB1D8vOEY+I6PdeA1A4F86fgmPuh/tbzJ1t/6sfgSCjdVnFbx9nIkrhMPSeLSe1DET0LH7GocqqdFeQkPeJUrMmfE/pecgTLr3mWmKAnsMxvdnccb8t1t1hWuhH5XEIwgWBHq8cBrVNXxnXQ/8ewbCNjMLtfTxDVcadvaeBYOOlGNJyAVAXMr6BullXNT5WEfGjfFIrijeKZJO3qZTluiVlMfj3r+kGKDRhG2sKesA91wvr7XOqAfuTNAA7kdUDFTeY6m968zt0r9tDycKNZh1E8E4uzRNLFA3
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?N0JzMk4zcG1xWjZPS2c3RldiNStFcTZFTEVhWWRQeEpyK3VBTnA4Z3MwZmNJ?=
 =?utf-8?B?YnFhS0ZHd3kxMlZFbmJUeUxwaFRaWlNUZWQ2V3RLTTBSb0plUGpQUmw3S3JP?=
 =?utf-8?B?bVhzb2dpaWJTR1FkSVlnTGEzZ3pXaUY5UXNJZitUbHdWT2xjcEx4WGJORERu?=
 =?utf-8?B?eXdYbHJ0T3plQVA5ODVNQkNzMnlGcUFDQXN5ZEZJa01SR2IxMkM0U2RnR1RB?=
 =?utf-8?B?NE50bnZiZzF5RE5VMm1jVVRBcXNDbEYyRFYveWhiOXMvZVFnZTFoZCtBY3pM?=
 =?utf-8?B?R1gwVDR4a282TElSbUE5QkErdExJY2hJS3h6d21nUGhld0ZyVUJxYmtCZ3Jn?=
 =?utf-8?B?dHNoZThUSi9VV3lNbGxJQ3RLL2ZPTnR6aDZpdDNLYk15QlUxWm9lV0RENHg2?=
 =?utf-8?B?L2Y2VVNHNGlBalgzUEk3cUFpM2NEeE1mUjlCckhFMEVrTUdCUCthMWpabmM2?=
 =?utf-8?B?ZnVTQjg1T3lYU0QrMStYcjA4SS80OU1kQ2JMZTU4WkxGVC9sdXZUNnRLRTdw?=
 =?utf-8?B?WjJXNXlncEl5aERVRUZuT05WZHNyTTdtMjJCSGgrNGpGc3BucmNHWHFGTUl0?=
 =?utf-8?B?dmtqeDRQNVVQYllZb1FlR3ZReStNWk1raWcwR29SZzdaSFhwZHpoNWo5QjF5?=
 =?utf-8?B?NlZoeHBzVVN4dExzY2FOV1ZOQ1UwZDFldTRGZkJLRVFIVnpEaWoxVFBHdno4?=
 =?utf-8?B?VUNUdXVBTjdWTmozRlMzNjQySnVWMkdlZnVHYy85dVQvaXJpNHM0a04raFcz?=
 =?utf-8?B?MzByQnZXZGI0eUZwZGlVQVR1b2l4azRmRGdoSmNPZ2Jkb1ZyMjBoVHQzdjUx?=
 =?utf-8?B?QzBiTXpWRHVQYnE0azRLeGQwLzNSNlVkSkxWb2NSRG5WWjBuZk9EanBFY2tu?=
 =?utf-8?B?aGRsc0s2ZjdhL2doNkhmWFR1RDNocUo3Q3M2MFFkOFdROU1PZTh3SVhwRW92?=
 =?utf-8?B?dHlaSDZkSTNTSjVlOVVLQUdLazJiT2tJcFIwK01CSGt1VkdwNjN2dTBWamtq?=
 =?utf-8?B?ZFFXeE9WVW5yU09LQ1o0enB6aWlKZUdBK2VzWmd1bzZ2MXQ5eFM1V3pzUHdE?=
 =?utf-8?B?NGFKR3V2TjRQWnlJVXY4emplTStIeFRRY1NqKzZZWU16cHpsUE51eHVKK0N1?=
 =?utf-8?B?YzlBTmllOEt2ZjZOSlFyMXozems2Sm5QVk1tYzZWWXJZcXVKeUtUS3MxWkMw?=
 =?utf-8?B?TGNsSlNTVnBuNnZqQk51WS9ZbGE2aGhFVG1FK2hHM2xjUzcrN0xMOGhRTEtM?=
 =?utf-8?B?alEwOWhrL1pVMkovUTdrWTRLZnBramJpNE1MS1R6c21CZ3NlNE1JSXpOeTV4?=
 =?utf-8?B?QktFU1JwazE1dDVYYXkxenZmWE95cjlqVE1CZUZIK2t1dzNSZEd2dlVEYmY5?=
 =?utf-8?B?bnR5b1R6L0l2RlIzQ3hvRHVkc3Q0anlMSGJ1aTVYa05iYjYrRUdzVXVLV0dE?=
 =?utf-8?B?OGFMTFUwS1RBc3l6ZC8vUkFJVldaSS9NQ1ZQSzc3d3hDSE1DQzU3ZXZIVFVi?=
 =?utf-8?B?a3MvV1NvcWMvZDRUeWw4SVAwYXhrNjVrMmcvYzJwSTRYZnEvY3pkU0p2NnZ0?=
 =?utf-8?B?MkRZMW9qcXQxalQxWlVSekdBN2VjZDV3TURrVGFLcUowWC9KQzVVSDJId2xK?=
 =?utf-8?B?UTg3dzhmWTNyOXNKNVFRMkFhWE9mTWdWem1xenFDQmlFZmVKbVErcTh1UHBk?=
 =?utf-8?B?blM4LytwdnVuY0g0WDI5VmhwRDRzbUdOOStPaC85MTBQY3JyQTBsUWhvemFZ?=
 =?utf-8?B?dHdtdjFzQjhxM1RWdHlYaklqdHg2SXhNak0reWYyeUNFdXJ0bHR1MGx5Nm5M?=
 =?utf-8?B?MGY2RExLZ0RYeFVPenZSaGQyYjdnOW9iUXR4cFlqem5vNm8xMWVFc1BuTjgw?=
 =?utf-8?B?ei9TVHBXbjdRa2FCNzRqazAzeWNzZEFHTlo5bGVlK2ZENWFyVDBtVWF6Wnk4?=
 =?utf-8?B?bWJ4Q3FMUkkxTjRYUTl3dWhIaGMvc3h2R3BYb2dTb0lBcERIUTk3NGVtd1Vi?=
 =?utf-8?B?RWNOVnQ2Z1M5ZXF1NVZxVThwWWpKMHpiTDJ6NERTRFdKOEdHWW9UZ256T1Jh?=
 =?utf-8?B?dVYvWVpYRTJvUUlXeWJTNnVMUlhaZXJvMXZ5Zm5JMWU4R3ByS295RG1RaS9B?=
 =?utf-8?B?ZXh3S0RyL3FnbU9mSmpiSTUycWd2QkxoWHJwOEVrTnpnR01NUUtxOE9EelZR?=
 =?utf-8?B?YnZCeW5yRmdhQUc4cEdaTFdhdGszNmp5K2E4TlpmUGFXaGFuVFd3dmtiajdp?=
 =?utf-8?B?TTdUdE03S0lnTytWL0d3R0hPVURRQXJaVzFEMU02K2IreC94eGd6SDZFWExk?=
 =?utf-8?B?MG1TMmp2ck1TU09hUW5kWTZlSC9CYlcyRmh0M2VqdlFMWTVZWDViQT09?=
X-Exchange-RoutingPolicyChecked:
	pEMEP8s3x9atRD30smm3zA/3W76vO0PwJtJ1KeCjMvCoaHzkYLeUu4ot0LYdWVfd8aTI7Ol66wKFW1zlgbUX4ZJV1Kgi9MIXV+tISrsSAEmmgQM8kanAPLj5yUtHif3h3L+3HlajzcAuGySVzJLkMCl1Psm2ukMJhsYa1/h7IfUXL6P3GP+b7VJIDgL3C8kBpP99s5alvggD3RtorU8Nvx3Ui3LHSCucqmjb7a9aMpqIURW2IJStOgMQTAbUKxtaGNiZUXAoj52DQ7xOOeLsP2WFfx/kv879FMSq5rn5tvg1riLrHVLii3fzS6lvgQs2Q3Sj/AdOYUfINmgWmOJ3Jg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36da0b56-196c-46b4-4b1e-08df4f089e5c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:34.6802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UKMW2tWCb/vrTaH0FjxYuu/vdtPMBnDeGj4TcgY9OR3qOgT0U3SCnqBkxBRjpdCQmWCNT/++nxj/GVoEA4Jamw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR03MB7044
X-Authority-Analysis: v=2.4 cv=eLGGH3p1 c=1 sm=1 tr=0 ts=6b0db461 cx=c_pps
 a=MAgfROEylrrND5Jw8NuT2A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=hU_GDLZgKgqYLtEl:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=iZSIUCweCk2Oy3QsdGPA:22 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8
 a=DYFSb_SsU0G3nKdrqEcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXy+tYhOxBpyv6
 CnUeoW6TlrlUIuDI+g1Su1z1KW61nTcz8oj/bycyBg95l4ZFBCKSL6fKjPpSooXVLhCK5Mpm3fR
 MxiS+fZRSkAlJHNr+40uzuUCzWM/uKVoeEpiqI0ea7QCQSOluHMs
X-Proofpoint-GUID: FHH-NRMua5_Jt4T7PTqp3XzjzcL1aIAo
X-Proofpoint-ORIG-GUID: FHH-NRMua5_Jt4T7PTqp3XzjzcL1aIAo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX1CPkzSGgHbkd
 BeAPe89oE4C9fe8krcigdtn7598PKBS6PvfOy4jCCpY3yrPz97pVEC5XnNT2nQTWbnMtX7uZTTQ
 XJoWicD1MZmfnctrjYZogAb6eSqYQHzi/czjJRv3p7QEAJMJJMe2fvtBzpYomoAz0y+UW4WgycB
 QNyj6J50kU1e7gLKv0LIuOz2Oh90K2QiPzva2ROk/7Oa4R+S2oAbia/SZfXKvs66sBvKDlzKCxk
 zS78ahKoVTNCanfFFVli/WCp3l54efIGzB5VkqgCn0qPcxZLRYqmxB/udWUplkqaQifwMmyNJaW
 8xgrjcEVxjEzTGdBur/WRYM84SWMtPGnjH+JEuM2Z5O5L0gSkLd1I9E1NaCnnbh5XDM3fmGLtT4
 kBeggk8BxjNXWpCMGvp2K9TM7KSQKu3jsw8XJrOd1x3huBhGw0TtwYwwQJJN0blt8pPuco1zwP8
 tOatil0HUEzl+RN5TrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

The AD9523 driver is only covered by the generic IIO entries. Add a
dedicated entry for it, as it is about to get a binding and a fair
amount of changes.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 658895c3b0fa..8e18a68379e6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1758,6 +1758,16 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/dac/adi,ad8460.yaml
 F:	drivers/iio/dac/ad8460.c
 
+ANALOG DEVICES INC AD9523 DRIVER
+M:	Michael Hennerich <Michael.Hennerich@analog.com>
+M:	Nuno Sá <nuno.sa@analog.com>
+L:	linux@analog.com
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	drivers/iio/frequency/ad9523.c
+F:	include/linux/iio/frequency/ad9523.h
+
 ANALOG DEVICES INC AD9739a DRIVER
 M:	Nuno Sa <nuno.sa@analog.com>
 M:	Dragos Bogdan <dragos.bogdan@analog.com>

-- 
2.56.0

