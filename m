Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060271;
	b=qOtxvp1G0XxveCV4qLHmla99Wg9/JRgTg3+NA+NHYXtwTR+wRHT16BUycZ57a/Kiq1pQ
	 3xsYs2EImYTdPQiPcVQjpEtkTSDlWgMbeG18rxHxc07FYBcbRE53eTtdWfFboYShW/uKX
	 0w59VAnubyDmgnLD0nvhN0gPm470MM3UdAcFNph73y71ERt3EKn33V9fq8LUwl+APCKmj
	 9AGtB4TleTwGFSpH9HS8AF2tZZZlvausPKOih4R9lNIWC4+NDGutfbiCJ6mF6o5T5N1qd
	 Le2JjqVg5cJ9onoM3wXkA+4VuqQJUF5HapN2MRg36xYTbxd6j6YDDLHCLN1LpIZEPOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060271;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5MQLj8QLBEU21+8aBoYSx52Ih8RfHGPwgFxWeF3XAdc=;
	b=MHZDh4I3aeE7wJoi6woi67gFVLmYzxVLCDbVzKhW07wEDblnhEV8bACt/bE8NMpMFnu5
	 36ITg0vWeicrCXLW2fVaSQSRReEEEgdzgPO3GzgZIQRG+n5Pe4DNaepWzQgOJ+5R/1a9a
	 IdCzjSHGe4Sx83F4dfHmwc8RlSEx5d5kIH2lvwz0/UsrwkbEhTSlVLDvASZIfh8mSxBSz
	 2iqUJ0DOLWdbS34Ov9zSdpwHWBMsEZrFYg/ruMZdWxhWhC5682p1qaY4pO9slUVELubgm
	 byDOKSRPT2TNZMCBxNNXiAqjJKZrdXyuq9jI3Oz4IiYmZIy3+UkVyFskX7BQxoZ9zbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="hu6K/vLG";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KOFi6Vzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A796E606A327;
	Mon, 30 Nov 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A796E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hu6K/vLG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KOFi6Vzq
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFlBS84019762;
	Mon, 30 Nov 2026 12:37:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=5MQLj8QLBEU21+8aBoYSx52Ih8RfHGPwgFxWeF3XAdc=; b=hu6K/vL
	GWxMcA6JLUqPUn/LUwF/1hfZ/YjlF4mvyKPf5lkgQfEkj01T/yGVt0USuAzTFXyo
	3DJNfhkxb+ONZ5oQGOKZITxjRilFo1Bx71u/auqSNPe5Qa2/hOqxD3Ih9Xerjp6p
	38bqCSvgyp5VOQs2B1cZ26Mq/QK/+OgAYRn3goYEE/Ve9wEKzrxGX/phWuKrfU9K
	cCO3Je1al/guVTXMJoGsUSDG0DXFSFhoqCF17F4yzt5JlX/hi4Xci5JMhw7coZgD
	VJD2c6trREFvOgFEKGNOjTI8j3vkisWGhXrquwemeMD92JQuXEicnPOBk4r0Bi78
	UBZyMGGrpTBMvpQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=5MQLj
	8QLBEU21+8aBoYSx52Ih8RfHGPwgFxWeF3XAdc=; b=KOFi6Vzql8PIcyjoQRMGW
	Vzbs55FplHnwbTU0HkgIZWc32+hfrWeWKOftfbBeeXYmSp+5veAqvUo4H+RxHjoT
	H9RCtmXAAsXLnkog4Rc1bgxOajGw8pB706Z9VeEWYd7teujC6GBvGfmdu6qH1R3r
	rln+GW2212BemeOrNWaqMlFqCaDMO65LWi3qylI6Yqe0RAJrJB6ViahGK6nppwoO
	Un9BA6PZInLM+ZiWCobgovEVGK5qAuO2CO0DKY0sB9q3pv41JMWBHcwkZzF0jGA2
	WDGc2Wu34yvnIHBwWT3Z79s3/4qaquzexzrQBjOdRbyS/WJvD/4mkuCB6BdTFZLr
	Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j8h5m6v02-7
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:34 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GsRDT1N9ec70HptKFylwxddd/W5f8riDWXhJJ9OLHJu3X9t+Pdb2yke73zgcQO2ySX9ksbYUxTwMbmbWp8IIeQb3fBlx4+2SsqihRDhrluC1t8jaOQyukVvLBdV7IpR2va4vGXHUH8qVHWvWVIxhWbu3z7saChZPLp890AAGkU3DaU34PBmlhXqAMoOXqFCetxJJ3w8XCIYDPK8XWy8a97GC0nAY4PMJMrHchS4VekxHkY+ctAoDR8Kqjj62IoHjcODd3UEzjqozduBD82AtUoz4eIVoKVkY50pgGTJwOWIU4ixfhyeVmHL8o/S3/Yb8jNbdtfiBloaLzYSYY4wIkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5MQLj8QLBEU21+8aBoYSx52Ih8RfHGPwgFxWeF3XAdc=;
 b=NwjADTwfZdhCrD+N8hPZGFhfRv7fOY01fohhlI4FDeEkgLcCBTtUc8qA59tLAe5ukqajUW7MSjPhrNJsCLtqvzzAt3ystEBsXu2uY/3vtVX49MjGfzuvtBjERXBT2eJR47iovSq+BwvELr+0oVjJW2SR7nb7ksSA4nRBjLV3iBx3SUJgN2DwDaVd0desDBVSkMEQYI/ZwSp3mvrhebuQ68409Yj0r8ObwyY+oX3uxUgkVR+7h5IzEJ/ma6p+gicPk725Oq9mfWdsx+DEc1X9ynEmTjXN6Bkpia5uD36n37JefqVqTg1a6LGHE9JO5vmrqHMm3/nruN19txxPe6Rj3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:30 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:30 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:03 +0000
Subject: [PATCH 05/16] iio: frequency: ad9523: factor out the channel
 divider calculation
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-5-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=1655;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=1ze6XNd+ThcumAe0kCZXoZ9xuAnxVP1haUh9iSK19tY=;
 b=ER2St7f+V0pwXpKs1/J7jFf7WNmNLbWULKLjER18NgKUgfmvyoi3mxPpSy2Rpp5Urbx7goU/m
 oTlE37A/UMCA3ZFNUp9qdaftKYd9zg8Xn97BDzoxB7pylRxkswlyEEk
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA4P292CA0012.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::9) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BN9PR03MB6138:EE_
X-MS-Office365-Filtering-Correlation-Id: 11a817f0-b1de-4dad-c562-08df4f089b98
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 7jUvTMQLP3TRMj4WCSXPW7r2FCpy1E8JUp/UDuwy+11zZDS0jhsFYLRI4to6Inv6MieiSPrq3FZEu8mcZFTLFl2JSXJZ3GJMXlXBkqxTcAupEsnqvknpAubGJtR83ffHNbKkH9KN5OJbdMX5DUaYrsyj2JAFvkI4RE+0dqNPEWZA2LE4fzaedNpwlxKXd8zTPgZCt4VxqO9pklXpg+aGIf5u0HZ5wwMh+lFqQ/AkSChrA4lo50tzR02Nxv893MBUL0qS4SsmKfJK7z62bDkixjUu5KVSWj6ExIsXjdrwVPAWNCNh/IJSJl3RDr/c1sp26UE+hp5OyEQzBAUctInHmf/q8asHk0lzXHoutuqbo1H3Zy73vtqHB3rIrMOl6GBZInxyFEBa21Npn0gacyQiDZzdZUD4TG25fuXG8X4sNwaaNl0x4p44TU+3nYMeTFNkVIQpXqPogGQgXvpSPpeFmUvrhdqH1JaEO2LFemSZxnoaYrEtJaAQYxzCpQfxEgB7WmAJzKyUjB6nTY6+jUXVN0cv2/ExAN0gjEdQMir0Gzif7GayM+Y9eYmG4wIJuFXVCcSNSPTt2La9e8uxYDdkBzn9DPfLFV19IbqvCYm1n3ctnxwoOhMdXWtKfziHcub2xrMziUe1OjPb5/YYD6wzlpswRY8xUfbplrgGkpG+SFM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?V21WN1VxanRrNW13ZkQ0UGdVV1ZaWm15YnV2VkVKQVBuamtEV2FkQ20xMm0x?=
 =?utf-8?B?L1h1c2lnWW1lRHByN3RlQTdOajBzUlR5WnljWDN4TzlrOWsxN3ZpY0U2R2xS?=
 =?utf-8?B?WFJJMkt4ZzZSaUFtZzhHSWtHTTB6bXB5OTBuR2o3bGh4Uk1aeWh0WElsZ3Vl?=
 =?utf-8?B?SUZ4c2RyOGliYzFodWphMy8wU2taQnowWWtiZVlxUGJyN2xrVjJTME92LzdL?=
 =?utf-8?B?ZHd6VGlMMTlyWkEwQm40bTh5MGpBUXJNYS9Ub2VlZFdwYU83WDU5Zk5kRC9v?=
 =?utf-8?B?c3pZVExzckw2ZVFlWWtCejdBOFpDdW5tb1pTdnRDemhUZWZnY3hGQXh2VGVs?=
 =?utf-8?B?WXhyUWFBUmZnL3pCVGpUVk41WXhlekwyeU1HUlBmV0grSVRoVWxLaitCL0tR?=
 =?utf-8?B?alhYQVVkb2pONjhoR3FVNDNOMWRDYU53dXVxOUcxTmk3OTZjMWJEYk1MRHlS?=
 =?utf-8?B?Z2d2QU5qTVVFbTJlemV2dWc3S0RlZG93ZTZpa3pkUU5kMUJEV2FWTTFiTGZn?=
 =?utf-8?B?cGp4RUFEYlVkNTByMDZUc2RxL2h4VTRnNDRRbHdzb1dvTG1jV29pWk9ZSUhx?=
 =?utf-8?B?dlhXZTBiNXhZU1Rha0FlY2U5enpndWdSOHhhK3BYWXZxcDFXQmdyZ2NzMTY5?=
 =?utf-8?B?aHV6REpVdFZYVFVCRVhJbGNmM0FJbUo3azIwQitrRkVvbW1WZThPQW1EaEw4?=
 =?utf-8?B?N1g4QmtmS2YzRUdzREtKQ0wzODRRY0pINEZaNTBzR1hZTGNDVTR0SlhhL20z?=
 =?utf-8?B?eW51U0JrYkhIalFLK1NVOWh3RUw1Y0RWNkIzV0hmU2pybllqS1BUYlI0ZnpT?=
 =?utf-8?B?TzlScEw5Rk9URnhVemFrSDY3MUxhQ2FaSjBtREtHUEJaN05RekxhQ3J2b0dO?=
 =?utf-8?B?TWQzN1daUndYb1lvdndYa3V5SktwaTRWNmJ5TWhtTU1weEJjYmRsY3dGTU9N?=
 =?utf-8?B?V3RpQW5tTk9ZMzZON3cxRGI2YVozS0pGcGFQc1dVb2RLdkNWN3JOdks1YW9y?=
 =?utf-8?B?dlFLYkNHZk9hd2VXVXlxZmZkNklySzNxMko4Y25hRit5cWM1N0hHSmZyUk1p?=
 =?utf-8?B?bGNLTXN1VzM2Z0JmV0trbFdmaGZ2b3F5RFFhd1ZzWmVFNlBVRXFwUWZXL2o1?=
 =?utf-8?B?Q3Y4amZxc1pYN0MrSnN0RDdKb3oyUjhzcjdaWk5WRWpHcjNWcW5hTXV0QWJZ?=
 =?utf-8?B?U2dJa1BlQS9BTDJJZHZmRkpMRlpVWnpuK3VZYUtoS29aZXkwNjBBU1cwVHNM?=
 =?utf-8?B?VytvUTRBMjBRenM4RlAyVi9DckJqblNuWXRmSXBzeTBYQlVHR09uN0pPT0Q3?=
 =?utf-8?B?ZkZ6dTV6byt2RXh1WjU4b3VhNFhqZWVrNjljM2VKV095WEhnam14MEJWeVcy?=
 =?utf-8?B?K3V0VXBpYXJpTmJpeGdiQlpYUXhFbVJQRnEydTYveWNEQWdsdVVZbHdCSUFx?=
 =?utf-8?B?V0I2OXdOdGNhT2hGU3NMNW02cXc2WU1MU1NKa3BHOG54anpoODFSVHZIblNT?=
 =?utf-8?B?Ry9yTkY3OHZod09rSDFGN3VkS1YvY0JXUi9EYjVubk1qSVd6aXhrS1lQV2Jh?=
 =?utf-8?B?RE9UZXhobm5yTERWOEJabUpDa1JuUXU1dS9tRGJheG1pL1oyaGZlZTkvTnlS?=
 =?utf-8?B?R0MvNFJVamZuWFAzcWpaOEpTTVRQdEFtOU1IQ1hqYkluNFRwem0rWXBPNEZM?=
 =?utf-8?B?dmFYTXMydjVhWGhzY0s4Y3E1ZiszYkduZE5wOHAwVlBEV05IeTZTcjhhMFF0?=
 =?utf-8?B?N0kydnlzQ1N5MFQzdGxDV1EreitxeUdFQ01KbWJFdi91RFRJU3NtMFkvZWtV?=
 =?utf-8?B?N0hmRGs2aW1tYkhZWW05UDV0UlBwV2VkSXN1TFczTU9xNjhHWXJCMDhPVjN5?=
 =?utf-8?B?cGxHMFlGQnBNcXpURGhZWVp2eld6YVhCQldVQVFaVmtVSXF3REJkajBnSU9H?=
 =?utf-8?B?YTgyMS9MUmJBL3lCOWgwWnpJOVVJRTk0cFhJVjJKazNkYzR0MURJWEswMGtC?=
 =?utf-8?B?S2F2elNiMTlOTSs0VHV3Y3ZaVVYxM1Z1S1pOc2dmSjA5WnJrV0oyWHU0V3hK?=
 =?utf-8?B?bjYrd1I0MFB6eXAyM1orZXd6OEtXMHFML2VFVGRWVGhkelZudlVTNjBDeEta?=
 =?utf-8?B?SWdFc055dkFxbUN1WHpNRFI5RWR6Rm14Rmp0V1VrS3hKeXZwYS9VRU1XdnNL?=
 =?utf-8?B?eXRtRlNwVnJZMW9PVjc4UVlNU2d4T2xLamphWjloWEk5UndVYlNBdU5Scm5M?=
 =?utf-8?B?NTB6VVNuSUhHR2VyaEFLSnppSlRFSTR3Yzd1OHdTMElrR3FWWFhSa1NKbWlG?=
 =?utf-8?B?bzM4aXZubVRDeFFmUXE2NjROU0R2ZG5waU9NTGRMMWR5V1lwd1N0Zz09?=
X-Exchange-RoutingPolicyChecked:
	f5zy0aiEaryICwx869ru9rbmP5rsFCeBQktHzG9bz0tRWjLVf5omDRocK6BWznwKfDyWDdl0gFQ7JegtmMLz2JOEIUg73yFj144t2nGsk4CAi0rOF23PSKNxdTl25M2SkQtgUg/PsfWX4UiJCf+WvE3I0s65fxYPseQ4HgmAXKp6tcFITzoicoKVcTie1fMWCBkgKTp+bEms7eY6HkRXciyD8Pr3946vsB0iVG6iS/tFO6yZ6LE/hi3TyJH6ObvMJgDdNM2QTBkIk0R+b7z9qQe0lB4KO4duuxB0c9G44x73//iLGxCZoK6aClaGLXgypqKFXXD9ndM/dafHHaixSg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11a817f0-b1de-4dad-c562-08df4f089b98
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:30.1163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Fw0kATUN9puj5C0gxa0BABRUg98/yUa5JW3/PyqgPRIefgIoR58JP9Rizf8K6FSV29eA+IKUeUGx4A9a6cvvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Proofpoint-ORIG-GUID: Wbx3UA9hkjXHGxSuYL6FoGPv0kIlSUHy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX3bsO/qVmq9KF
 vcAVkEtOfaqtctQ/6PxMW+1Or/H/dIjWCvav46QSPAgRKm46wqGFBJhLElESfBNaO+WDEREsKhy
 l5ET3Y6OLut/KW7ElPzufHZdA6/sIA2a+W3+OtJfs8/OxLo7VUEt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4aSN04Z/3m8F
 gshzHYVPUf784Pw+PS5yMWUo1/gYNoc12ZzGcZGNbF/gfPcaW1GYCS4YawO3QYIalMAfAMLWyMe
 dcuo+tW1GNXzQPXM404qM08ss500CC+zgTIyp3k9YPhYiOetsYEjw6Y8bbe5blXclm6LxAbFv8Y
 30dZ+nLU4ROgWkRG4D4VwcMXhOxyGyaYKAb3nGmDKVLDQM6vr9++vJUiqaXbxGdt6rIPLEkPhxL
 L/jFUpJq775Js/C1qkbr9Hfgl/UzHPXx8FtiMCPxH64h0V4+h8K+9h+0v9SxfzCvMVISCZzFccQ
 YtiCPQTtpqabBlXJ3XDUvqZz/CmpamZxWX8Wdj+nYGdgCXbHPTcVXEAmHRf3+K7qSkqR44uQrht
 IZU6jBbKu2QuqXX7RInQVYWdN7+rBzNx9e6euidnV5SrjOPk/Z9HvLtDdNdiC9hUiWltXPgWctP
 wQlm74EFeeNFAJ2Jy3A==
X-Proofpoint-GUID: Wbx3UA9hkjXHGxSuYL6FoGPv0kIlSUHy
X-Authority-Analysis: v=2.4 cv=HJ9WhYtv c=1 sm=1 tr=0 ts=6b0db45e cx=c_pps
 a=miuBlqXM8bFb40OTON37XA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=9EDMDYjrDRjUqRElz6IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

The channel divider for a given frequency is computed both when
setting the frequency and, to get the resulting output frequency, when
selecting the clock source. Add a small helper for it, so that both
stay in sync.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 92bbe4d196b5..44774577b4bf 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -415,11 +415,16 @@ static int ad9523_vco_out_map(struct iio_dev *indio_dev,
 	return ret;
 }
 
+static unsigned int ad9523_chan_div(struct ad9523_state *st, unsigned int src,
+				    unsigned long freq)
+{
+	return clamp(st->vco_out_freq[src] / freq, 1, 1024);
+}
+
 static unsigned long ad9523_chan_freq(struct ad9523_state *st, unsigned int src,
 				      unsigned long freq)
 {
-	return st->vco_out_freq[src] /
-	       clamp(st->vco_out_freq[src] / freq, 1, 1024);
+	return st->vco_out_freq[src] / ad9523_chan_div(st, src, freq);
 }
 
 static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
@@ -685,8 +690,7 @@ static int ad9523_write_raw(struct iio_dev *indio_dev,
 		ret = ad9523_set_clock_provider(indio_dev, chan->channel, val);
 		if (ret < 0)
 			goto out;
-		tmp = st->vco_out_freq[st->vco_out_map[chan->channel]] / val;
-		tmp = clamp(tmp, 1, 1024);
+		tmp = ad9523_chan_div(st, st->vco_out_map[chan->channel], val);
 		reg &= ~(0x3FF << 8);
 		reg |= AD9523_CLK_DIST_DIV(tmp);
 		break;

-- 
2.56.0

