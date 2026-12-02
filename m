Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231185;
	b=K5s+zC010LbFK/czp5q+/bIVPdTAOiRL3LiKO8hTwXBSn17GWeAxPnevgCajdJqWxzYm
	 D15b96HpuX8SK03k/3txgjS0HsXik70CzQ44Uh1xg3EHhwUKNFobOfxTdu9QA36TdXFDY
	 ZtPofr+LH/e+Fs3nKs1PuF2r7W6QjN0ryEpt4QQc1AczSfDyYYkEM7G4IEr5/W5v1csYl
	 ec07yYDKya+0pYTT5GaOfkVHvj/O4CYS2lTfHzxEdxKQAT53z3epB0Oal54uvN7K+OxXM
	 khojmJOSf/AZY9gzfcP0AgW09SZo7YqKWu1yu6T6xCVGGihtFHP1O28Ge+UI7fIWntw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231185;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c1ssHkzR7nDWnPhrGpuIbVJ+y+2l4P3OJ67yQXGKZoo=;
	b=eCtaOb8OMPeB+2jS677P9BpklM0P7bMgHvVXregq2txwE1mf+g7QEst3C6tAA7skkQwJ
	 BcKJvSdp9pGAR94zyuB1FJx2H67vYY8F3gxisbjNlbgtQznPjzxofGkENPrRwupGMNS/Z
	 sDUuDwEL4tJw/jQJopeDuGkuJosfh3MgpOrfgw8U+5z6rIAwdJdvcbv1dyKzivab9znYW
	 t4lfDfHwi9EmVWzgZzvHBJ0KGYAncj0dqMrg/UagTXAtcAEZkdROrD5CyEgOaOZ79ocvt
	 h/MGdA5EE+a2+e1Un9ZrJe63zqQzOqz0UEKHimkmKflY3+6kUnGsH8c6esJzEDasKyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XjyHPmRD;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zhSn4vM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9399A606A32E;
	Wed,  2 Dec 2026 17:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9399A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XjyHPmRD;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=zhSn4vM9
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxguX1554540;
	Wed, 2 Dec 2026 12:06:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=c1ssHkzR7nDWnPhrGpuIbVJ+y+2l4P3OJ67yQXGKZoo=; b=XjyHPmR
	Drn4E2LI4DOrxdOYuxSJ4PMCef0jxgdbpS5Gr0ZkJZkQWu4EHjE/EExWPt57bfI1
	mHXixvvSs/lWu2i4rrYq0o23WKkvOZp5vtKNYlQoI5WWfbmfuqooVkFXSjRVuijA
	PW0Nxj6jQNG+iROtt59mx5+moAFq3X5o0/bO3JDZj4FR/2swqzv8gWm2/+WJQGN+
	2MOlgnMgGcoGgLJeezG6Hryg6X2iNUP8U2RxLYWfs+NIrdSBrUeKLfmKcnGUk30+
	jK1SimQ/+akNeeYwnHHaz+vzyJKvF3lQzHieskVJoPlQ1zBhav8Br2MwB1jHg1os
	jVHV+Q4B/y2rj1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=c1ssH
	kzR7nDWnPhrGpuIbVJ+y+2l4P3OJ67yQXGKZoo=; b=zhSn4vM9M/tjGVvhjru72
	GsvRcHv8XfD91ndMuQH8LTzvuaYbjcto5AlusUQMcti/WcIX1QQejU6C5yCPbZnS
	3eq62GfFTc/v5i1R/9v9LsYNq4npe3HNV+9/kXdLw4NwMMnGvoz8i3xj8KHm0o2P
	JzPPgl86gIojWfS8BWEu33VMPzq/GTTY0Au27CTi7AC0jpXDMsnt2EaJyg9vhLEe
	wo1fyXO+YUaNjFzHL0sNEONAamhaeiOe96Rxqbgl2/p9cwxRp0DLhHLovbS4Gx/K
	+qtiXj012WNpcPzApvaXBNIZ0akRaPEIjMiuydAhHU5YtcacVJtLDg1hEOv8clXJ
	g==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010038.outbound.protection.outlook.com [52.101.193.38])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a3c6r-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:02 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=to0AagaPw1GrteacOi+b0UcBXvO4qLszfmwqFYNrI8c89JeAOuatsSvA8QB8FgHYD09BPjzLwAB9OfRD6CH92FCodabt1aZkc43akn1ytun2a7hKeaJKCOsj4n8latOaUyNJeSTfBVusp14rz6BIY+8HrvS8b7TII0UDuU4SG5Ye5+v1eJ2EbY1VcK/Ug/EatkAFLIbXHnrYgRxZjgEh+dEjuUcR8wvYs7CPAkOGtrivNm4u48lLu9n/1kj1RilzuXNj0yTwl/zMgAHxzZK8Rjimh0xIVCzl4v0DQ925r9+AEjbF1ovMpu2lma5zfAwcPgqhoVoK9qoqS2R83cplYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c1ssHkzR7nDWnPhrGpuIbVJ+y+2l4P3OJ67yQXGKZoo=;
 b=e1p9sl04yg7scR308JhB9/cOstVMUgViuDF8WL8JWIkD0A7v/BaH3ulN2qLm+ZVnv1hExj4441HiUXyv0Y3DHhPu3UrOi2pj56QUeNws6srcW+5JiEST1G7ifr2AEBpw7Doccn0Rxm+3tVDUzrBRNuCcDAGk0Zyu9JyoETAhcs/NFkRG0Wix2qxGR3N6fIj6ljODzcboYO/WTlOAzqpShIF7IS2o6istfZZHgNJeiGnrKCFzQmaLhyGlipqkmQbqjogwjf69OvcHBZhYAFzILjuQP3W9LXl2fX1rY3CxJJ+b1iV7kao/1QXOTU40ZfOiGxBd1ub+aTu3Ig3RSZ3Iig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:59 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:59 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:36 +0000
Subject: [PATCH v2 04/11] iio: adc: ad7791: drop platform data support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-4-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=3419;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=FdhGG4UvGQoxg51YqFtp31IjW1lWusaycWRlGila6Mk=;
 b=RhR3j43zNd9jsFrLL2N/RDti12d7ljlRlV+vBX1S+wlYw6JmCRuvNmy8I1hneQbwzu65ecxa8
 l+DUkkmnGIwABj6hZGCdlE8aeGJDKwM/ZM4WtFngJN4i5nxGbFEr5Nu
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0192.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:57::8) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MWHPR03MB989340:EE_
X-MS-Office365-Filtering-Correlation-Id: 865beb3e-6ef5-48e4-1b58-08df509689c2
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 A1c4MAPTgD3XH2kE4HXHH+tbW7CsUgfZ91jiVwesP8CEdv/YS38sqyzN/YvRb0XYe2BaFViyO24aJXlgX858tEv+dsYECxDKY3Fr2MOEAdKFDSjOuijsf956wQ4pIQdOMRjjwZJciYYkhckS9CZDmQevfvPQai3s79F+6+ak3AKx8wmbMl3eciEIfjEoiz1LMsqnFG1veLBtXRIdk4+3Tghg1kzbsfxbW6dtiZhx+PVWrNkkMRY8wbAatVgOq45PZe0FaXLgFmtd1TG1sDs0/Qo56rPwH2OCGkNrW9RipBs7kY9USvZDFx6zUgU4+XDaf5PDN1MDlMfTb3Wd2JUGeE4Ed5xYMJq67r7/XlTX3us41Cuv3gSEmy5gSBsc2K28x6irpq38swobPAW1ka6AMjqt8Wh81vscPvoytdvnaGeQuXVTypameJfe445VEVaZG6LGXLEsP+ucYgiuAbeEPbD+sTm/CBI2UZYxnMBoHq4CUuIctZeVTdQPtEbj7qAxiQ8RFnvcxRZXmG8ryTlKx6Ko8SfOYeH+2iSebx6hSsze3cCry6uihks2JENlRXNn9zq8xUhLBIAGhW5jT5RI+zqFRfQ86yMKQ3v0Stv8Spz6k5f3ydOFhx1SJ1/BwZXdLUavxAXco4wBTbb8r4+Pi3oj3Ib+IvWkGdNBspC35fM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WXp1bFArdkNCdEZGeTdVNlVVbkFNQmxkT3B0UUJ4dElUTUgwd2pJLytPSnRx?=
 =?utf-8?B?ZTIwbkdIWFdRRWkxTnNwSStWSWRpd0JKS1piQ2VGNkFhU1RDdjFCbmdDaiti?=
 =?utf-8?B?NEtLa00yNHBjTkloMjlqQnVBeFBpR0k5dWNNaTd1Y3F1dzlUL2phMHNpM3hW?=
 =?utf-8?B?Z1lCZ2djZmprNXcvNTBsd2dPSEc5cmpDUERjb1o2czNYWThLRmZPcCtxSU5x?=
 =?utf-8?B?MlFBQXdmclNvQnBGNFJrT3ZGdUcwQ29xOXZocjRaTFJab2pmenFGYVpFZGw1?=
 =?utf-8?B?KzZicnRQRjdkSDkzUVlETFJsZ2hJQ09ST0lWTnRPUU9WRFVnQUVyTHlYZW1m?=
 =?utf-8?B?cUg4RS9BZE95MWVpVzYxeWk4WlpPbE83dFBLcjk0SWh0RmJZcWxyVU9ORkQr?=
 =?utf-8?B?MVFnR01SRnpPSUVYZEloMFN4djM5aHRVVXA4OVhLb09OSFdNTG9hK3Y3NHZV?=
 =?utf-8?B?ZlpZdUtBS1JibjZuaE1NM0xJRTJtYzNkQm1XS1FWeW11d0Q3N1hUY0ZpZDht?=
 =?utf-8?B?YnBhbkJnd25nZ2dPUzV0ODloM1VpTWlxUUJ4TVoxeG1oU09iVGF0RktNN0h4?=
 =?utf-8?B?M2FXWDNOMEZscFZCeENhQ3VTdnNwV2N4dzhqSE90TDRkVzN5T0NDMHkyZTBO?=
 =?utf-8?B?aDdaeG5JWGgyQ0Npakd5aE5ra3BiWW9ycnBwdGFjNkdhK1ZQZXFrNUhsVDNC?=
 =?utf-8?B?OXZDWWU2THpGZGFQN2dGZnZLNnFwUEI3ZDNVOFJ2SmowVGNMMEpXUnpmQ3px?=
 =?utf-8?B?Yy9sUWRkenRnQmNTYmd5NFNjVk1Ma3g4U1VyTVJWZ2VhQ1lXY0F6aGJ6TTl4?=
 =?utf-8?B?OXZhNzB5NTRzZVMwemF3eXg0KzEwN0FiZ0x4aEhxM1RkbXVlYkZjaURkbFhK?=
 =?utf-8?B?NlY4dDZNb1R6cXR2NWZudGV0RUNpY2FjMDNEeGlHU2tXN3hweXhnT20vZGoz?=
 =?utf-8?B?OVU2ejdlZ1VkSmo0aS9SS3RzazIwR09hT2p2RThqQTIyRnJzS21JeFJFRVBT?=
 =?utf-8?B?OTRCL2RIeXlldEVQR2NSMnNHQjJNclFIS0d0dG1jM3UrMHNpYjBBbGpWb3No?=
 =?utf-8?B?WGVHSnpDMWo1amswK2hoSFBXL0JMamtkSFkrUGpXQ2JGY2NEK1d1eXdjL2Zv?=
 =?utf-8?B?cjloTnlFZWJsTmYxRDJ5VEtGalV5VzIzeVZ2Y29qYUo0S0Vud3VlQktHTURM?=
 =?utf-8?B?cDlUdEVLUy82QzZ6WWtwd29MVnplS2FvRGJKWTFSNnplUk9VNlhhdDl6RmtQ?=
 =?utf-8?B?c25iN0FEdDdTaFpYeWw3Y0hjQ2ZaQUlVcFI4MjkxK1FwaHZPZ1FOUEFPbjRM?=
 =?utf-8?B?YTF0WjZNSkNONXNXYkRqQzNoRnAzaFV5eFdLMVViQjQybzhPUVVJZ1ZJbnly?=
 =?utf-8?B?OS9OWTA4TTIzbEtJQTVPcXpPb0lQb3RvS1FGNlRxZFNlSmVLY1JZTHJtam4v?=
 =?utf-8?B?VFpwNUlmeERCWSsvQ29iL0xKdlVuZ1lncW9TQnpsOURDQUZmQ1BpZk1uNklY?=
 =?utf-8?B?SWFROEFuTkwzZ0dlN2owMFpoWmV3eGw2TFAvN29BNG1LMXJBSFJaaU5OanMr?=
 =?utf-8?B?c2Zpd015K3c3N013STlFVjRrbmlTcllNbkVQYmQ2b2tGNUVhdmN5Y2VKZUxy?=
 =?utf-8?B?OUtMcWR4WVpQMXUvekZqK1Y1T2VaK3M2aFFhNHZXaXVDSStrZ2k3Tm5FQm5N?=
 =?utf-8?B?TWhUV2VGT0NaZkZ0YmdxRjBoaVZvNjFJSzM0WnlheE8rUENsUnlEUlF6M2c1?=
 =?utf-8?B?V3NPT2ZVRkZCVWZ1Qzk0Rk1XWFNiRWpnUzhuV2Q0R0VMRlorV2FPN3JmQXBW?=
 =?utf-8?B?WUtmNEFkc3dzbWVFRi9SVkJWNXVBY3hvQnBwZ29vQ2tjTXRHdXZrTDlubXdt?=
 =?utf-8?B?bDhneXYxblJLTDBYV1VZaTg2UWtkZzEwcGJ0eVRKdVZHVEZKc1F1YlN4MlNi?=
 =?utf-8?B?TEdnem1JRjhzcTdoeHhZWWRGem0vV0p3VDhSV2RoWnNDSk5FdnlYRGZZQi9V?=
 =?utf-8?B?QzBVT3VjZ0tmUXRFMFhhcFI1alZVL0RBR2Z5bS8rUDN3Qm53QTEvZmRwQ3NI?=
 =?utf-8?B?aDJtbjhhQUFKMVRsdHFHVERNQWppR3NvUVBSYUh5Y0kyNUhEYjNURmg1ZEU0?=
 =?utf-8?B?VDQ2eFRaYUhEVEdITVc4R3VXeXJCb3dndCtCaEtWdjlPb2Y5L0Z6c1oycGc1?=
 =?utf-8?B?Y3drZHdlOGp2WmdZSXI5YXV6amNNMkJNYTN0bllMQ0R4WGVuY3dFbTRpM3V2?=
 =?utf-8?B?SDJOYkt1dEpQQllSWDdRdlJBNTB2eXVCZFpjTk1UNG41dlNqazZFZ1V3S2RG?=
 =?utf-8?B?enhrZ3gveHFLU1NhYkZVV0pzVUVUS2pOcjVObVdQQThYODBKR29TUT09?=
X-Exchange-RoutingPolicyChecked:
	kHPd720Rz2hs+5gmFW1AYmIjHyOqBiw/7JQ/wn8IrchUEgu4HSm1TK9SZI1DLKrci45rycwoZDusceWMyWFUq5D4HF7fwWqv9kwgErJXxIOcZzmTLmyoTqGSELAJuVS4NZjPTZYhuAfusoHLvbThXShMlxUnfD7RazU9NEJVoyI7+kPCTK/5e+9wzP0pOAnZTCz0z0z8Jd9RQynHMlMAVPmZeviksC/h9xutVSAmncfKoz7Wnwz5ZWLn49OmQNK85uSBXz5fDw/MbksxtGmzE9m3ywdL/JM85iOzj1cJxMwjDqbZ6VcMf8bc29L8kUhJeg7IOoEu8RBCGwjWhF80qw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 865beb3e-6ef5-48e4-1b58-08df509689c2
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:59.7940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ynj2SEV5F2OWZr4vox3WVjhaF1ZUaaaZ4LNkxL2jNXCFA9gU3paERlKolp3azvJWE8+5Uc2cExXiFJjtkHoG1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b104ffa cx=c_pps
 a=GIpzcxtwJeIxOlYMAF68DA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=e644-nuCMJy5pIWW9kEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX4KiaQ9yAhB3r
 dK5q8FBGdSGrFN49Gmeb72jT/sORAnpH1Y/4pxa3pKs9LJd+HAKu/gJHVL9h9uhYd9kr+mYVMJB
 /+U/0aMG/s/mqX10xsuF9foPKV4+6HyPOAD8W9dM9c5qIWLWVq4yhmNzD5dJWELkjRtFn4XL04H
 OFEsrM2jt9FX98bC5/Rsu1tQapA9vOSCbYbt5+eZz/1SlxJyI8SkDqcuiaWXqMfwSOKt3s178db
 0GomX27QTgsm0aB0cTLPNfMsaorZ7Pn3SrzdG6UsTu5Kp1YQVIDosxqzMgcO3/m/9ohwRzD1oPi
 LyaxlO6gQnsN35tWkAvoUkxi5DEGkQYO2IpYjwCodVbk5o1mPYQnyd/oZV/r3VFxOPnuZymNwPV
 rlUBKUT4Z5iR2QF5RTFf9fMGHHtP6zw+dy9bMZeJVATVQ2pw4hmS6hxzhXKQMz6bUcGRfqNX/HN
 7WiHlfwFTAoQhIseMjQ==
X-Proofpoint-ORIG-GUID: vhoOcNaRkk34opA_4ESI5caJDVi7DSvm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX7rbAl4vAZzbt
 /TyttZvEvoIKzW+YCsfd/6TtlY/5lhT94S6+F5ciUfQIm4RXHwpmhvfFZuTVYEag3cRqLeqNHa5
 OAUXXB13/1xqsbMpQd3ub/cz/z273HRDoPF97lmKZlNDyM3N0S3+
X-Proofpoint-GUID: vhoOcNaRkk34opA_4ESI5caJDVi7DSvm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020068

There are no in-tree users of struct ad7791_platform_data. Without it,
the driver already keeps the power-on reset configuration: buffered
mode (on parts that have a buffer), bipolar mode and no burnout
current.

Drop the platform data header together with the code applying it.
As a result, ad7791_setup() can no longer fail, so make it return void.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7791.c             | 26 ++------------------------
 include/linux/platform_data/ad7791.h | 18 ------------------
 2 files changed, 2 insertions(+), 42 deletions(-)

diff --git a/drivers/iio/adc/ad7791.c b/drivers/iio/adc/ad7791.c
index 10aa40ca35e7..a939b0a0c29f 100644
--- a/drivers/iio/adc/ad7791.c
+++ b/drivers/iio/adc/ad7791.c
@@ -26,8 +26,6 @@
 #include <linux/iio/triggered_buffer.h>
 #include <linux/iio/adc/ad_sigma_delta.h>
 
-#include <linux/platform_data/ad7791.h>
-
 #define AD7791_REG_COMM			0x0 /* For writes */
 #define AD7791_REG_STATUS		0x0 /* For reads */
 #define AD7791_REG_MODE			0x1
@@ -376,28 +374,11 @@ static const struct iio_info ad7791_no_filter_info = {
 	.validate_trigger = ad_sd_validate_trigger,
 };
 
-static int ad7791_setup(struct ad7791_state *st,
-			const struct ad7791_platform_data *pdata)
+static void ad7791_setup(struct ad7791_state *st)
 {
 	/* Set to poweron-reset default values */
 	st->mode = AD7791_MODE_BUFFER;
 	st->filter = AD7791_FILTER_RATE_16_6;
-
-	if (!pdata)
-		return 0;
-
-	if ((st->info->flags & AD7791_FLAG_HAS_BUFFER) && !pdata->buffered)
-		st->mode &= ~AD7791_MODE_BUFFER;
-
-	if ((st->info->flags & AD7791_FLAG_HAS_BURNOUT) &&
-		pdata->burnout_current)
-		st->mode |= AD7791_MODE_BURNOUT;
-
-	if ((st->info->flags & AD7791_FLAG_HAS_UNIPOLAR) && pdata->unipolar)
-		st->mode |= AD7791_MODE_UNIPOLAR;
-
-	return ad_sd_write_reg(&st->sd, AD7791_REG_MODE, sizeof(st->mode),
-		st->mode);
 }
 
 static void ad7791_reg_disable(void *reg)
@@ -408,7 +389,6 @@ static void ad7791_reg_disable(void *reg)
 static int ad7791_probe(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
-	const struct ad7791_platform_data *pdata = dev_get_platdata(dev);
 	struct iio_dev *indio_dev;
 	struct ad7791_state *st;
 	int ret;
@@ -452,9 +432,7 @@ static int ad7791_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	ret = ad7791_setup(st, pdata);
-	if (ret)
-		return ret;
+	ad7791_setup(st);
 
 	return devm_iio_device_register(dev, indio_dev);
 }
diff --git a/include/linux/platform_data/ad7791.h b/include/linux/platform_data/ad7791.h
deleted file mode 100644
index cc7533049b5b..000000000000
--- a/include/linux/platform_data/ad7791.h
+++ /dev/null
@@ -1,18 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef __LINUX_PLATFORM_DATA_AD7791__
-#define __LINUX_PLATFORM_DATA_AD7791__
-
-/**
- * struct ad7791_platform_data - AD7791 device platform data
- * @buffered: If set to true configure the device for buffered input mode.
- * @burnout_current: If set to true the 100mA burnout current is enabled.
- * @unipolar: If set to true sample in unipolar mode, if set to false sample in
- *		bipolar mode.
- */
-struct ad7791_platform_data {
-	bool buffered;
-	bool burnout_current;
-	bool unipolar;
-};
-
-#endif

-- 
2.56.0

