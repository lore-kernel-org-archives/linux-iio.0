Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422531;
	b=ALyQXNBqM/0ULeNHfmh9QHqHiEnLs12YhW1P+amaP6OXTLUdd0SolUBoo00mjHGBrXDl
	 jRTrR6XoFgNrJ94+DwpYbP7TZ5D4hbtBCadD8S14mszjC9zsBkg29/tMISyjP3FwwWYw/
	 2KeNj9U4VdrnVy9zLQi2QHMjBFSjjSVceeqU7zMNYgwPq39WwtoB7HqnDVSwxyuMAvkWR
	 qjeTE7zw+uWrJtg8EGIhQqcYTwUDWWn2We0zVrQUN/zCw/fW2TtxFAmjobTzGV/G9UGUg
	 E+40JDCD1xDPlcxcPVPIPmLVGGd8kAvO1KdqbVhkuK+t9wTpAJrJSewyGpVrUUBYheg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422531;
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
	bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=;
	b=Tg6a3SM7AI9eT4hZQgzYvzOp60YXSZb6dCJZYYdLi8Meqj9zsxM7OnNLfQ6b8idtRQWn
	 MhcgqITfkHpSY47b71e5R6O5Swo4gH+KVEquAcwMRUQOkUltJQKRacsUaMiK8kqLGhW+M
	 wPbkB2mM4CPh5eulzmlb9HCSjipBXPPbKcv+MIwWIiBIYxg56o2ajzhMj6cidA/qHm+R+
	 6psqjzzSDZMD+y1/eZf5GvT9B8oxz0s496PBK/eQbC1gr1wlg+c3P2eFR+u3ujkrk4PGn
	 M4MUWDQ8VnN2MwOnWw3AZ/ffgsv+ZMdgvIgP6e9qzFlrydxM2eouKsgOjGQid6taYug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bb0UIKG1;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=VpB7vWNA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19E1606A33E;
	Wed, 16 Dec 2026 12:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bb0UIKG1;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=VpB7vWNA
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdNxR2069937;
	Wed, 16 Dec 2026 07:02:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=; b=bb0UIKG
	1bO32lIVRmCXQ0wBRo5j6jof4b0tNOpcln3AgbVGI/IvbzMU/InoH9hfizyJwV5i
	oYSUf1nv7LuuOJtiCjJAY500PkGaN/N9r5WpDuhH7XuIQn7M7PTex+v/nyvuDynB
	AAocDbELr5OALCgds5T2nHCBpuz3E9kuHW0FQeK0q2VC+gO8wv54Tpqlhk2ObQlc
	Cgtip/9fILvRqCkF7ZBf/gsrqrwwLMIzpwho18D4DiEImLYUy9yY/7p2oTKLIXby
	If/XeesIu++ncHv7PQFAxcc9gDSQL6jJj1OK1FOejvCZHv6TrgCOf12ErYzeQdII
	eB1Zrg5Me2PKTiw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=rpifk
	JPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=; b=VpB7vWNAusOpfq0A/J4bg
	35vkxSgV9qLDX7sSSLVHdafBy6PVy+lpV2OJE+xvSbbkqA6vl8MMyJ5hnCGxkzlz
	8IglleGMawg7z8gaMe3+SnDZv8RyPWBA+jmqNydmHTCfZ3d5F3VGrT1L0yBVdl7I
	GCpGmNEZbxFituyxFxDFZkeyn6Hhxi/r7LOJD82aYAwtO8BmQgQmFsNSeA4rb4qb
	w2svmAFBgyHkqMmChq4MmA7CsCMPQ0sTfB4WopAI6TD+Rsq0lIS3bZE7wmH6bNbr
	kOvhXXZ/5UJGvCQic3yEBSplXpuNqHI4jjwRl/i309ceMRJo4IX6gLbymmjz2Lwt
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011022.outbound.protection.outlook.com [52.101.57.22])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8h06k-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:05 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RYn3nnK92/4c39BiYK2/3Db14ie/nwmJqZ6B2vjVo/9yC87k7No1gEH5f3+7dz0DBhfc8T9EVm/tmC5Z1hYhsGgF9Oct5m57QJp5SELtqmZMi0+1C/XZmkGqkZx/iuJNUC7AJRnNelwUq7F75EJ0vniXBSiaoRpUf5qpx9nJBUMOXO6zULDu7MRA7299yUSC8OENKGKqwJKJdzaU/2tS0BLV+j2IW7SDMme1o2wjVsPx3yETUct12QuvgiLPtsHFhcpoimK70JDGoHP8vccplOwc8NDoI8GNbFYIdy/rTyBSC4vAhXnbM8R1rwNzvf2V89vbbR6L/859Qfps0+lquA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rpifkJPKtWiUVNjKY70DtuBDtE6EhjKHMHWacmkLO6g=;
 b=kBQ1/MevaPi79MogguvcQ860LCgi/90mQkwFAPZdyzKDCe0o154h1l68R5sJAdgmcEet1EwRQivjSKYFCKsTpX/ekvQnGJIFYLuLduqTefeZ+rRLvebNP2gmpj/DZoLr7fqFTdkbebTs2mMG7Yck0i5+2aTPoaTmanJhGTn5ApOHGY3MHJbQHQtEDWARNVvSMfsEfTJbOOgxfUHw0x94St1YgdUK0KOtwRhjH6pLvggHjzIDeQ33UNU+TJZmw0AWc0gxTRGrODx1+O8XMdY5lCNXfl/uWL6jQBTYfTW/oHgMmXpAo2+IVgin6rMm2ljwusN5diRyPqAnYEYpalR7HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:03 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:03 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:45 +0000
Subject: [PATCH v3 2/9] iio: adc: ad7793: sort includes alphabetically
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-2-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=1531;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=xKsv7lKE9ii8b76R8D9Dd1Q5v4k3yZnQqDiFhxzoHk0=;
 b=nwKBOx7pSBdnbDzHF9+RRRf5UqeS1lR0J7reTestdQ/+dsHZcpomaoGZIfKnLvz1pq51+USF+
 trwC9P1AOucB/dD6NDLzxj5aoo+8vSJ1XW8/nbdcRG2XKbJWRHt/g3h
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
X-MS-Office365-Filtering-Correlation-Id: 2a838f3a-bfd2-4d4d-e4ce-08df5b6c65fe
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 8Ef95uK17Cnqm635a0YV7JHdDYSi7uS+0wljt1pJwIUPxLZR5el1xFQQCua7+VPAR/hx8MsnnTOVtqgOBjc+eS729wad98nGQAIkuGjhsNkgOMiNsLiaAA0DNYA0jXTX1wTuAe2cIYOoerX6X/77i0cG8VMptnKC+MILVwqdLTckYl7t2oguYs3q1EOqPMZGqgfWZ3O7EXRJy+NvM0zEITVvT8+BkoYf5jYgX17jG1A89M8u0NnuBh85SuNeidmBSnHxwntEXu9xmhjWr2+hkft+nTzXVQ8Im0MeVjE/4spFLJjeUJ07nDfd9XiNM7OSWlG+Gcfgff3SLc9cniJ65Tk3JSeAgBnbBceDOXwERiLBS1px0T6Nx0XPZiCxgAcH9J8Us5EaUmak8+vD4fk+hr8xTsPeKRff+P9e0N5SqznDFVSAIZxk5aPKHo77DNKEYjIgDh4Yrcyw3r7zKyOxSztRj1N7nMC82r4u5QQZDCQHwvcgi/1Jb0LWTGFG7rhhkz34zQHTi+TnDW0Krfj09dEME1T/Vd6FahKKEdoTzHw2F0N2D0CXkeceeUylsa2T9Ji2enekBoP5qjjMXKTMmOPNXOaBH9qbyEDORTVnZ/9eP2eF8wU1g8aYyAXd9Pg6F4tmPM2B/IhlqqwIB38NzOOmghoIyW43AFx+PXNO4Qo=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?S1Z2aHgzQXQrRngwMmJ4N09ZRHE1aEV0Rk1BUE9rR1kvSjJ2Y0hGU1pBSERV?=
 =?utf-8?B?aDdRa0RxMHJraXVNcHBBa1R6YXJMZklyVGNNaFppbjFtTUl5KzExODUwdmJr?=
 =?utf-8?B?MkpCUHNiMWVYUG80L0xuMkl4cUpBZDlkbER3cW1hTEpybkJOSXE3ZkVMNDZa?=
 =?utf-8?B?UGRQRGMxT3BJUWNtY3UvTVZubUhmTnRzZkUwU0h5eWVHaXdUN0dLMW1ZSjRO?=
 =?utf-8?B?QndGZktBemd5aUtjRlFDSWpoK3l4TDJWMEEzNmw5UStwTEs4SFNoVzBJUHM0?=
 =?utf-8?B?S0xhdEZnakhvU2tXd3FnQnJXZXRzMlYwWnBUbFNyR0t4U3d1eWszLzA5QW9h?=
 =?utf-8?B?TzFIWU5OQWpFYmVZUEk5enEzcHpycllLWXlQdThqbVRTMHd4TzdLT2ZtRmpW?=
 =?utf-8?B?bFJONVo1cExyTEE3QW9uRjY1QWlVWnBUMXNNektUQlNyVlA5ekJIZlVpMzJ4?=
 =?utf-8?B?azdWZzZyMlRINEtzNUtYUnJMV0l1KzNuTTZwRXg0a25sdFRhYXordzlzREZa?=
 =?utf-8?B?alJoWTdNWHhyeE9LbGgwV2p5YTloaFp0L1dSbEI5d2pBNWpSWkV3aG5sRWtK?=
 =?utf-8?B?SGUzWE90T2w5NFRMQk9mRjZKaklsZ1oxaGNjNjA1SnE5c09xNTFLSytVbHhW?=
 =?utf-8?B?alhndFNFMjE3Tkx3aXBNcCtVSUlCck1QemJCL3lhV3VjT1MveXF6OVFlTTNt?=
 =?utf-8?B?Z0RhNVJYZ3FCaEJXeGpFekxLL2FiVDQwWmZOUzFjWlJvNmRRTVpaSUcwaEw1?=
 =?utf-8?B?cFJ5Y1MrSmQ1QzBZTGdvRkJlNWZidUN2ZFcvTVIwa1hJTzBjVURIR0VqNXpk?=
 =?utf-8?B?c0tPZXRwd2orRXY5cXdYTTRBL3NXMDAvZ0U0WEZCR2E2UDFlY21YQmNTRGx5?=
 =?utf-8?B?ZkNESzRNeGlZYmNQL2szWm1vSWUxd3AxV0YyUm9NZkNhejZRemQyY3F5MU5C?=
 =?utf-8?B?SmpNbCs4SVFJYU9JWDlYMHNKUW1XeHFGcWQ4Q1Z3N2txdzdUWExPTERIakIz?=
 =?utf-8?B?T08wT05EWjdGdmZTbVlSZ2dVdHdkaHdGbU9TUEFweUZYK1JlUy9qbWdtWFpG?=
 =?utf-8?B?SkJMUy9jdzNRRXBXamF1ZVR2ZGl1VTQ4NlNVTXRESUQ5YlpWelFCdGc4T2VI?=
 =?utf-8?B?aDZGNnpMQ0lFdmpLamJhRW1EM2dYSmNaWGtBckVHWXlmdnFkYm11VHJuaWZj?=
 =?utf-8?B?SkVUeTRLb1F3STZ3ZEVBcUpFb3JzRGFCMjRHaUd5TEtYVWFzS0RXM0ZvWURI?=
 =?utf-8?B?YTN5RUk5REVqd3ZIbnpQOW8rWlhoaFc2MTZmTmx3RDExUXJoWHFPQTZGd2dl?=
 =?utf-8?B?aCtwMDJaTnM4bjBaMEVJVlZRMGk5aThobnZ2c0tPNzhjUXFFeHFmWUQxWFF1?=
 =?utf-8?B?V1BodFlXKzhPVUxkQlc1K25rRUl0Rm0wQVNaYVVaaVgreTFpM0lsSFRzb1Fs?=
 =?utf-8?B?Q0tzMmZMUnB5L3JjcjBqbUJRdnBuOWJwK0FLU1Nodkc3REZkbjJ2Q2w2WjNm?=
 =?utf-8?B?SGc5SU9Vd3AvMGJUNk9xUW0rMDhxS1RzV3hpTDNCazVNQTgrWFUxZUx5dGdN?=
 =?utf-8?B?dlcwamh6K1dhNTZCTS9jc3R4TXBnUjJVdXh4YTNzNWltTkMwM3ArcVBaQjhQ?=
 =?utf-8?B?dXNSRTFTS3VvR0cvYUx6SVZSTUhtdVRKODBFcFlMMjAwaWlMemVyVDJCM1hq?=
 =?utf-8?B?ckV0YmJSVmhGam8wRGJVT0UvNnpvOHNYOWhpb2NwbE5oQ1drWnRLcUphaHM1?=
 =?utf-8?B?RzA2bUtWN3lkV1QyVU5COEF3Y0xRK1Q5ZndnRGxBWEM4RHlodmJzOXhvUEEr?=
 =?utf-8?B?Y2psN0JmeFJtZ1NaNlV0aitPQlVyc0RjVWdDOE0xb0NzOElUK1pEVGZ4T25h?=
 =?utf-8?B?djdEQnI4WkhSWjJvLzNsMFprQmQ4bm4vUWc5Zk11QUFNaUtkVFdKd2NlVnZn?=
 =?utf-8?B?R2NXcW1LQ3Z4Zm5RMTVqVERoVnRDeTlSMHNaWFNldWhEK2tMY2dhQ2tuVzI4?=
 =?utf-8?B?K2w1NGVPaEx4TlRsYzFLa2N6d1AwWDhBWm1oeWZCWHRSdVJRT2FuVUtaR2R2?=
 =?utf-8?B?dUkwUDRRcENsaGxMdythWGhnOTJHbS9yWHVDZk1GYmlScS9kazdhVzRFR0dk?=
 =?utf-8?B?UEc5ZUsvRWYyNTM1V3NTb1VaNVdvMmFRbm9uYVNLNFBYR29LS0lUaDBmTzVL?=
 =?utf-8?B?dkpFcmhzWmJtK2UzeFdqc3RDQmw0SWs4ZUdSOEtETXQySldNU0lqT1RwNkVI?=
 =?utf-8?B?WFU5ZUVnNmVkT3NNd3QwRWwwYmlib3Q5TWJIakRkQmVkKy9kZWQydHFSS3ph?=
 =?utf-8?B?cTBWb2ZuZnNra1U2bHZuUEcyVmRRWDhnc216Y2RJeU9LRXEzcmVDUT09?=
X-Exchange-RoutingPolicyChecked:
	HSFz6tFwHBZK+TRRXzvGCtpWx9xkRWgsQyzD/7b2oBEvDYJV5mVzQ3Fk83wiXjPM4U4uDIkvNseXWMUlpLqUhkEURN0myHgt7Mi5WqQ+jd5fKjVjpOCxO4YoCTX/7hsO5vENBFkBLLP1FPrz0Wj6dnJ2frZ4ZNraw93QolsONfQrIzgopEwCLdtZR+GQ3MWSiOXjSdxyIlYWfEk0eFpNTvqT7G1zVRezjFjLb7zQpmxz81a4Gr13LCPhiLO4sI0NzYWv1Tc+0hVPWMxs66/rahI9nZnbhU3fgV2r4WWE7TZ155H/5wtucEwToveMaYoEZrIk3iYYCetxhrmmVJ32Qw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a838f3a-bfd2-4d4d-e4ce-08df5b6c65fe
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:03.6651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qr4kBgo45uh90KE3BWbGJs9trmf99K1Zj2znTSCznWV1+7H8Y0IUgD7SkhLHePxrZynN5fim/1Zn8vqeoGA5TA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-ORIG-GUID: XrUyoH3KNFIP7ME0BVQs5w6HS8tPm2Ug
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b227dbd cx=c_pps
 a=EBeQSdYSX+IxWZlepev2gw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=WNtqVvB3b03T1ZqFEhkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6wI21InDNuSW
 yOdxCA//y1OJU0GAl5wc5jtaCdgcfuuxf/vrUw7aizidVc8IPTl4kIskugfi+FBlddFN5QCtKrf
 HKPvlVH9lRw53geWDYMtCYHQmmkQWpyreEUNBH6KKMfkmXj+2piOHeJ8BxZ7nbAeTqHepjgqwol
 lFdozmpwe55+kiT/HQqgxPdyV6KYXmC9DiZfC7heTKl+igimzz37acg/q+nnqNhM/AQtwuO3JV8
 UDFXimvDbSTStJ+NxueU9hpmCgxB8Wo5e4DDFhttMu3a3ZAbQvuM1LoY3BV9A703b39Mux4+7MI
 LE4R5gI+x6hmM2oiGZYTZMTRn0aQRDVXRIPGDcUWJ5UT01GJG8DLFDdOEP0FyUPIdt0zZZgdMWa
 N+eT6uFSgqr8A6nnSBqEAlHmquv4Nt5zesk6avA86+OnpjMDTIgBhx8Z0hZpA7qBS/zi0wr9P4a
 a/fmrc1Kj1ZM3JpCS3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX/egpUPTvq6hM
 kF4TQlIcMGzFYbxN+iKORSkloqqkg1axx4/byo9vAVHNOUjPnxovt2lTKDsmA8K7OM7uaOfKhLI
 rHfmGVxUt5okElfXSL7fGdCj8PSmymrXSoKJRf5/V4dgBKXnjBzO
X-Proofpoint-GUID: XrUyoH3KNFIP7ME0BVQs5w6HS8tPm2Ug
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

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

