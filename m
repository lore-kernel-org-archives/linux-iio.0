Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352058;
	b=aC2O4aaQmkMmNckoWtDoQzQ2vmGQ6pKqW7zX7626on0QX6jZj6e6ULZfDXcF4KwYAevH
	 NAXCDp14/3fvyJM6BcgIJBlwyT9cEN+3aRFwuAdrIQHUUMc6aBfxbU22AG7qsqAXEcOF/
	 oMR7sdkUKl8Xyimuz/C4zyOZMrhn6ZjtTMhnaFXMGIfgR2Hl6mL7qAgzGrdhHyPpynRzc
	 0lpNDp1YrTTVOLbNxLfetyXtXWV8DpuH5cOs2G6pLQfA1jRl+xFQdUChF+xPoFU6aoXCU
	 bo8VQq53W1xwmdmsQZxv1EUoYY17K1x+AYQms9t7KuK0WwC5t9OSGQiLt94WTgIAQbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352058;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YSfB/0OieskOzF5UeK6puGFj5WHnrARh83D7MQDsh9o=;
	b=XTEkZFpGA/PcPX9Lam+m/VJaaEcO/T1/eIXvwlSbN4uYiQFReNUyBLCvRM5Va+O9O7KD
	 BpC2g/mKKxflEwKh96+og0F0S/FtsLf5B/yquUvBx6yzDhpkT+GPU27gxZeAgj4kXlZU+
	 0tpo20R9KjEy+Japda0boJjJjWEqmUX6SjoANQhkqdI1A2LSwZOPn/du9fiURIzNCDCqn
	 oYiCRC9nxWWgqhv6HW0rDZDZAOj+wxaTSmJuD6wF5kyFugrEd9zYEQW6B9A/ZTnuKPGAh
	 vZErTrNZ6ZVBUZKI2qbPZG8uLhfBRmZCkS6pJxv5zQ+i3STCM6wj93jVbqce+DwaAWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RQw98sXw;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xqqJJVxk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1D3606A31D;
	Tue, 15 Dec 2026 16:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RQw98sXw;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xqqJJVxk
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2Rmj563291;
	Tue, 15 Dec 2026 11:27:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YSfB/0OieskOzF5UeK6puGFj5WHnrARh83D7MQDsh9o=; b=RQw98sX
	w7bK3MuWsHGX/jpdjxH1sRdZeccEzXtB45RIJoyd6Ii/FyvSxek7vgJJ9L8KNfvN
	G4qk12LOovkSly2TCle/hoM8TZcxPjST4IJQ8iqa7Imifb6+MdUCgISDaiTxX78/
	L8vdX4qhMbNZGokntO0BRZFlfWxozJ5L/cuUL91VaUENg3z8lc741/iS7BahvOKU
	xkvQGwiTbx1PkokD6kjF4GcCjcJW9r3PARktWy5tw/WmrZcr1Nj33N+XJ+LQE3Cn
	zCiUEF+d1TJyWYzTWach/oVF8gxM+DUwosjAsVek7Cer4aHo2MKPN1aLXgTGIYEZ
	lJJkV12NlL+EgBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=YSfB/
	0OieskOzF5UeK6puGFj5WHnrARh83D7MQDsh9o=; b=xqqJJVxkcJuoctRBqdd95
	DR7T5IZMp7Yo8W8nDnYuqGu2TTQaayc67AMonuMeRhwpIJZCshYIPJkgpM6fJ0r5
	wK4E8jmCXFUkQk1s0JU3Avu9zX5b+coue94gcqsITpL+Qy3GPmYtGD5zLTREqmqT
	RePLiX/Dv+e4ccR+ESrveUzPpAu5zI5fICaLlp+/7DlzyYAL4KTWx3Dwn9KTaSe/
	Vdh6PP/U5jNStZHN1qhJ65hSBt/8XnJpsNWS55GiqD+/nM7+Lw3GHxw+hq3gfQVO
	4CH5BEui8G/wcV7iRK8gOShLMslZ+30LK9keYQ+n/QRZjqdgGTxn3dkPktDaNLkG
	g==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jjt3xm33h-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:27:32 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SMuFzUhXWK5U3/lggGoE8n4+PnQgqsDhsAGyRIrvvYCrWJk32cdTT6eTU9HyPHWyMUlC7Wj4Csp0T5Y9SESok0xfTUEfJLooBpUuMIxcPadStPSq8R8l/qtNpl5xq1WCxIaiGDD+KMvPPyInJ4/BhNHwVVOGFlacGNcONES0kdinZ4XXeL8hchnvKdipzJVhIOZRCT/bz76rqSVNiKPnMmmrH7u4GwKsbpnapLzkIohI+Hq8AIQU6kXYl7/QSaDPZOGH4Qix3T2aHF1fZ76Wgr5/k094y+3h+ToHv0Du47HDI03r7kvLet3/Rt//x95Ro3Nbg4o+XHxjaAMcuyUfIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YSfB/0OieskOzF5UeK6puGFj5WHnrARh83D7MQDsh9o=;
 b=vWn96HM8Gr3wqOPfNwOJTDfQkMefPm1i5fxOB0KmDZP4j/fXea/v0504LsnmKzz99cvLl7iAgg4i3+k8FOnf/KAiNC6oqF0c8adkAnBvkCpXilfRgZE+qpWIRWCNqcm/LjgDLlJKA+jcZi1k9EAjRgKcUb6nYyB7pmzRW45avChbZSqQap6hEN3t/yDVLyWt+jXxjeV8die695xodNw6+tNPPeB8Ul24mPcer/4N9937XMsFjHxiJcZ8x3VgVGGRI59pqgWGy+JpEhzHhDfBMAeC+kBb9EIiz1E8McSj0mafhHRZ1b/wnDJDNLb+Y0z2i6fp8wSFsodHvHjz/yGHVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by CH0PR03MB6113.namprd03.prod.outlook.com (2603:10b6:610:b8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:27:27 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:27:27 +0000
Date: Tue, 15 Dec 2026 16:27:23 +0000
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
Subject: Re: [PATCH 13/16] iio: frequency: ad9523: add firmware support and drop platform data
Message-ID: <20261215162723.94e459d552f3b0c3@analog.com>
In-Reply-To: <20261205230938.36e20f35@jic23-hlaptop>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-13-9aee15b7a7a2@analog.com>
 <20261205230938.36e20f35@jic23-hlaptop>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0117.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:50::10) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|CH0PR03MB6113:EE_
X-MS-Office365-Filtering-Correlation-Id: 81b8d8cb-7d09-4228-3884-08df5ac84f05
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|5023799004|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261009223027099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 fv8r1l5sqlZFUSXhdwK8rh2ykqN5tmFx12ECfvcTMpOjDtbyFXAfhWTf+6DwcIvVLAAZUOjjjVQJNFRXPg0iYqi7/312VuFRgnqIKiQIi8OM11fKJAjHa1MQlpJ+T/u4Y7U7ZdNHalMhXRmaeXRRte9c2P0ab4TD4diktAMwUdgdIC8RDCKErS9oCiBWqDMTOdQCnPCpsSKSrpKQjPCwBIgcjXrRuvCfA4FlKbvH3oFKfI/NqualBmgBr+mO1IV8Cw8+g0nAe154u4+aWbjlLbqWlrwvojVAD+/ZX5cpyteedvaM5UjDJPO8Dk7Cj9EAe/2jaRzoM8HTdsobQrpRcTVj5CrRloTvCu/reYCw/iP+I5vz11v83MV0UzK4dCLV8T4yuKQXN3qEXSsi4/ivVxybhL7NPQBBbfOG2ZkVXEWEsjvqpIe/ZfnTwPpRmzjxP5DRk6BCdrqNzlGoXExToTtwYKr7J6pvRPjXplqwThWKMl+BVpTK1DO0x6WeQDF0GweyHiIJO6ovTrenJQnSvyU8/GiF+wTbu/PzKsTE9JJXHDVc6Kl/aJsbfmESEIdx51CJQcdJwkBctJYA9hdW3/kaqvbFWVed5BjhSvHQqjm3p4GlHG3/gfmPF0xmQHMviPFs6BNMPJZ0Taa3xe+kj7psdtmbFhQDxkh98aYzQXA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ajFEWTJZSDRBTlBaYzhoV0IwMm1rbkQ5R0JuMHhuVnRmOWp6ZTBvMU1RRFNa?=
 =?utf-8?B?Z3Rka1pXSWdqVEpqcndhcy9uaDB1ZHh1LzU3Q1M2WEVpL1dmdjM3cmVaOUFW?=
 =?utf-8?B?bGs5bFVEVEZ1NzBzR0Y5SjJaQ3F5K1ZDK1QraEdodFpQVlVDUm9VSEFqdU9W?=
 =?utf-8?B?Z1dNMVRBcWlqRU9DWDJLWGNkRVRTaHUyWlUwd2E0bm8zYXpua3diOWF1eW9W?=
 =?utf-8?B?WlFYd2Zkei84dFJWU0hLMUhLSzJjejVsR2FseDNjOFpoR3ZsUFJqRTQwV1dZ?=
 =?utf-8?B?eUpFUkdxNkppQzkrcXY1THhVRTgwLzZNVG9WSWgwSUxLRFIyRXludGlOSTZI?=
 =?utf-8?B?dzlBb0JpY2FadDNhY1ozVXV2UDFPNUozMUZmMHd3MFZmazJuZTZubm5Kb2tC?=
 =?utf-8?B?MVBldTRBRHNNSzh6b1FKVmNWV3pwTFlDeXVBUkVWWFJSeG10bFdGOUwvajhs?=
 =?utf-8?B?QlZ4MnFRMkRhbUZzeG40S0JSRnRLZWZ5RXAvTW11KzJQazVScUdNNUNvQ1RL?=
 =?utf-8?B?UFhCYTJET0hmOExXSEFkRXVvclJFVVNEbFZUYjhPK2M2UWhSU2lNMFFnc0Fw?=
 =?utf-8?B?MFZtQmV3YW5sWmZER0FlMXZyamdzcVoyQzVYd2p1MWJNbkVyM1cvZk9rOTcy?=
 =?utf-8?B?RU0vSUZMUGg0Y01DTFRleHdPam5mOFlINU5SaWh0bGo1T3FlYXFzRXEwYi9H?=
 =?utf-8?B?VGpFVmZCcS93QmdFRURvV0VzcFBPUHM2MGFsbXl6WG8xd3VWVFBUMTgxRGlK?=
 =?utf-8?B?NE5VU252YjgwK01JZUhhd2laOXBDajNBT1pOeER4Rm5PZ1F4VFZXdGVvL21y?=
 =?utf-8?B?TThaOS9LeDVnVnlaNjdpT2JBcUZ6a2RKWGhLNklxV3M2OG80VndxSGtOQlRy?=
 =?utf-8?B?SW1naTZWbmFWU1h5S0E0YnpLU3JJZzFPdHVWSjBQUmsxdGZDNGk5disrd0tQ?=
 =?utf-8?B?dDFoMVNtQmFiUExLMG1iRVFrVSszTmZ0ek5WOThEOEFPSVArT3I3bFhvL0FL?=
 =?utf-8?B?YnI2OGV1eU9MMmNHbHhIMlZSMnltcnBjam1oZWwyVWg4azlHVm1uVTNkazZE?=
 =?utf-8?B?ZGRrVWpra3ptdzNNTUM2TVVTanRXcGNHTWlzMkN1a1V3Y244RlAzWk50aEM1?=
 =?utf-8?B?ZVZ0N2ZhZmZvZEw2bTk3OFlwVUF4ZWlJMmdpU3hmNzZHNTZtNVMzTWNrclNH?=
 =?utf-8?B?cUVJZ0lFN2x1eHl1dDVwTDQxdkdTUVRnMnJ2TnFDV0lxVzlSU2N2empqZ3ZE?=
 =?utf-8?B?cFVhcDJGeVBaeldBbEM5aE9hdzRZWWNOWTlyRnkzTFJoOGYzbXpBekhlQjdj?=
 =?utf-8?B?c1lvaFA2RWxZK0JxT2p0MFNuNWlTR2UvRElzTXFaSEIxWTMvSWFVdlI0bXlZ?=
 =?utf-8?B?dUdOVWhxK2xXVjIxZTBuN0lvZDdYNldvYnkrYnpGbHYrdEloS0djSDZOU2ZO?=
 =?utf-8?B?anFBTStCZS85eEZHYzV5MzBwTU1lZ3VCVmRWRGs1N3BWajZobjNWUmk0dnpC?=
 =?utf-8?B?cm1GN0JKT3FabmZiaUVWUGhtaTFWVGNldDRkNTUxWlF0TWEzTjZDUWVkUHFB?=
 =?utf-8?B?RGxwTmtnWVJURG55NHpRbzJCU0hacDUwRXVJWWM1RzNiZ1FLZWVpQVdVQ0NM?=
 =?utf-8?B?MmV4VkRYa0xxbE5sUEhSOElzUW92bXBWZ0trWmt3YUpjSlk1UFBhYy9jUzZI?=
 =?utf-8?B?bmNYUC9DSzlaRUgySmMwRm1meTFGUUhyQkJrZ3JraHN3Sm9BOUdXZGZ6d3VE?=
 =?utf-8?B?aWp3aEQwRzRRalZjUzcvVkk2SWFrRXN3K1VxNDFoYUJTM2N5TUgyNCt6Sm8z?=
 =?utf-8?B?eU9RcjFVMW53UWNyaVZkS2xtZmRtRDRidWxnYnZSMHlLUCtCN1Vnd21yeGhx?=
 =?utf-8?B?NE9EYnliZ0NIRE8ydnUrd2l4ejg5QmYrekdBMkVFM2dRd0JkS2ZYWkxwZHht?=
 =?utf-8?B?MlJaYzN6MHpEQnRVZE1ocm5hSVlPVm1IUWtDVEpnMGd1b09pZU8vUmo2eVFz?=
 =?utf-8?B?WmFVMlVRVXlWV2lvVER6SGxBNHJ3R0FhTndEZWdPWHVhUXpIZ05RQi9WOFNF?=
 =?utf-8?B?aWxaUzZEdUZwbENncVVCd1NKMFh0WVIxNGpJajBjK0hHREdyTENta0dLNWZ0?=
 =?utf-8?B?NGdQMENqa3Q1QjRVZ3UxUWlXNlVLOSswWW9zUkFTYUU0ZHk2OTNCWWd5VTVk?=
 =?utf-8?B?eFFwdFYra2Q4Tlc2cnd5OHZoTW9XR0NPZGVid2VES2d3eEN6WndCdXRUZ0E0?=
 =?utf-8?B?SGlNbVRiaFJGMXFZWHZ4YlRXTjQxdkszMFcvWG1KNmpFb0llUjlCd1UrVVFy?=
 =?utf-8?B?SDk3dEo3b1h0WENUMTdldkUxM1FHYWhlZ2gvMnNhL0Rjb0NVQzZ6UT09?=
X-Exchange-RoutingPolicyChecked:
	W8W7Q+OGpUXmEBsltYVr1FkSMgOi2cwFSsQSIc9xq6MXGJ69NED1j+UAgqNcea/tM1YPyFxYLnDO/SheZtFasvc6Re6ZkuHRkFD8GrPnRnr1G4NkNMQcFcefIZhpGzT9ubpDB1aIQ/w2SUmpys0UiWZyTv/Z2IoSQaEObG3hVadh2LRO8jQvPlkkqFw+CBnafa14uDVn7B7ZFESRYSdkyxn18Xku6EBYwupxbnhZk4a0UGbtndTSvyLCY2OsXyI/qGmOIcf/AV38lHD0QwUYyxWoCZ2CNr5hCQERLy/M0Nn5GsnZOWhdL/Zf2x/l2LGTq3yXS7QJ/54vLDM8NXMUXA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81b8d8cb-7d09-4228-3884-08df5ac84f05
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:27:27.7157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sGcIoGftWpYljtO550vFv7sTFUqgE4hOitYREgyT6PioCDTQzpfimbw7cztcJnTnm8LxywcOr7YqF70H8atJxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR03MB6113
X-Authority-Analysis: v=2.4 cv=Gt/XaU1C c=1 sm=1 tr=0 ts=6b216a74 cx=c_pps
 a=9fOKxQ6q+1oHddUNM5AUXA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=gAnH3GRIAAAA:8 a=K9EsY-oZNz5mo8nBKj0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX0sgy/NsGs+f0
 Le29xCDlwP1gO6SqYpjqTZUa2kG7MPFMQhukxo5imLhogFRYxCkVA5/o4JAqKovfyo9BT+VcMhd
 cFo0p3o+qJ3HzzmU9DAHYVVK5vQC5K0eIHhk4RPzgpX9gUljmMwM
X-Proofpoint-GUID: hKR7hfRxtLUzHaPs8owyKSesJikdmkD0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX8n5WLiLsiqRq
 hSonuSNcJ/uaPijm1J6mDVw9/5EhgqGA+pMpBhTUIhOMcFk/wuTFxM39kKguJjoYjK68mGNQy/M
 o43ZkTv8kdcmyyXaR+Odaw7GPyCjeNwfipcrEfenA/P+a2e8r1A9iE/6wLvODOaH3lAIs4L8KvG
 FimXMKbYAZ4O4ilBKoGugQ4IuX3p78D/VQQaKlXgOCXXaUHfKpcIGro6E4dOpdTjK010hLJbNUx
 QDM45v+Px8S0+YOTsLETGYrKxOEAPbfGLF1wIXJcY1lCezaKcohtKH5V+LMoATWXb2TVwPFf/p+
 8geSmBomzrs7i1wWR+Jen4ozfITgud+OM6rX4No5a5ZviekZJrO0lesZzvhszancw7R+RpFuh1p
 rCZK1vHgls6blgyUijhSPDyfCnxYzx1n/TxQgYZHFXUQZmZZe/B7Aa94/mpcdySYfqUZYR1sCMU
 oWVhjvXMGLUsA+0+vng==
X-Proofpoint-ORIG-GUID: hKR7hfRxtLUzHaPs8owyKSesJikdmkD0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065

On Sat, 5 Dec 2026 23:09:38 +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:37:11 +0000
> Nuno Sá <nuno.sa@analog.com> wrote:
>
> > The driver refuses to probe without platform data, and there are no
> > in-tree users of it. That means the driver can not be used at all on a
> > modern system.
> > 
> > Get the configuration from firmware properties instead, following the
> > new binding, and drop the platform data support:
> > 
> > - The OSC_IN (VCXO) frequency comes from the oscin clock.
> > - The PLL2 dividers are computed from the M1 (and optional M2) output
> >   frequency. The VCO frequency follows from the M1 frequency, and the
> >   feedback divider from the VCO frequency and the PFD frequency, given
> >   by the reference divider and doubler.
> > - The charge pump current and the loop filter components are given in
> >   physical units.
> > - Each output channel has a child node with its driver mode, polarity
> >   and label.
> > 
> > While at it, get the supplies as named in the datasheet instead of the
> > single vcc supply. The option to override the IIO device name is gone,
> > the standard label property can be used instead.
> > 
> > Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> Hi Nuno,
>
> Just one small thing inline.
>
> Thanks,
>
> Jonathan
>
> > ---
> >  drivers/iio/frequency/ad9523.c | 341 ++++++++++++++++++++++++++++++++++++++---
> >  1 file changed, 321 insertions(+), 20 deletions(-)
> > 
> > diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
> > index dbf29797130b..f0caaae4d39a 100644
> > --- a/drivers/iio/frequency/ad9523.c
> > +++ b/drivers/iio/frequency/ad9523.c
>
> > +
> > +static int ad9523_parse_loop_filter(struct device *dev,
> > +				    struct ad9523_config *cfg)
> > +{
> > +	u32 rzero = 3250, rpole2 = 900, cpole1 = 0;
> > +	int ret;
> > +
> > +	device_property_read_u32(dev, "adi,pll2-loop-filter-rzero-ohms", &rzero);
> > +	device_property_read_u32(dev, "adi,pll2-loop-filter-rpole2-ohms", &rpole2);
> > +	device_property_read_u32(dev, "adi,pll2-loop-filter-cpole1-picofarads",
> > +				 &cpole1);
> Even though it is a fair bit more code, we have pretty much standardized
> today on
> 	propname = "adi,pll2-loop-filter-rzero-ohms";
> 	if (device_property_present(dev, propname)) {
> 		ret = device_property_read_u32(dev, propname, &rzero);
> 		if (ret)
> 			return ret;
> 	} else {
> 		rzero = 3250;
> 	}
> etc

Fair enough! But I really don't love all of that for optional
properties. Maybe time to think on some
device_property_read_xxx_optional() kind of helpers...

- Nuno Sá

>
> you could group them with the handling of each one rather than
> get all properties, then process the property values for all of them.
> Not sure if it would end up easier to follow or not.
>
> > +
> > +	/* 0 ohms means the internal zero resistor is bypassed */
> > +	if (!rzero) {
> > +		cfg->rzero_bypass_en = true;
> > +	} else {
> > +		ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter rzero",
> > +						ad9523_rzero_ohms,
> > +						ARRAY_SIZE(ad9523_rzero_ohms),
> > +						rzero);
> > +		if (ret < 0)
> > +			return ret;
> > +
> > +		cfg->rzero = ret;
> > +	}
> > +
> > +	ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter rpole2",
> > +					ad9523_rpole2_ohms,
> > +					ARRAY_SIZE(ad9523_rpole2_ohms), rpole2);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	cfg->rpole2 = ret;
> > +
> > +	ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter cpole1",
> > +					ad9523_cpole1_pf,
> > +					ARRAY_SIZE(ad9523_cpole1_pf), cpole1);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	cfg->cpole1 = ret;
> > +
> > +	return 0;
> > +}

