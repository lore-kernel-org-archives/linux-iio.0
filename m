Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420159;
	b=g5yNK1mQZNVkRvXblWYIBSjV/mdNlCO/IGMZqf1ESnlP0/rsTaSx9n4Oatv983yYhlSe
	 m317gYqCCaxYFoLXghnSD1u3zL6uaCnV8UyTf8M9bzM4YsunSeto2zarCrpk8vfYw+6Xv
	 4X9Cr3jZ75Bc2U+7ruR1hwCOzEgDugN+ZM9KBaEoDls968v+G+yy2RM/49cPb96rE5b8M
	 uVo8cSdATmz+E/on1O+zfhNWnLQnqg1Lsc6+o+tGnPjtVOc/EE450xOriy9oCaYY46vfq
	 sUG+LQ/ASPLas1Q/xiqg8Jp8E+BN7G3L9oGk5JkFsMjAv3IdXUmur4t7i2Fdvh2OUZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420159;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Subject:Date:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VBzhl49eX77lKbEJUgjg4pcJVsgEBGR9uVjxJ31zoc0=;
	b=hhMddBmS7rMUgFJXp0vLmVLkOXO9aiMaCD65RteGoBkBaJyfjrSEO8+9M/kYjjPJ2GCW
	 GkGTIufvAI2vCWfR9rn6Tt6DA03zwsDPem+D5oJNwbHjX/2TsZtBh5veonHJ10gQqZnB0
	 QWxF+P/6iz11niwAEqXeG1Wevu/1LDo9VeibsR0zl/+E3OiI5UfospKKe2R4PMIpJVA7q
	 3IrT9ZGMEsvM+VkVvY1U/KlxRKAq8uCxKtWwnSCGuEus7p9zPXGiXV8SpoCi1iwd3rfLg
	 4EHlprvBpRCokmVj5PlIkx4yhkld6+HCZEOHNtq3iCaNiZCWXp8RmLYXHFAGc63JBQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CgYFEKYr;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=S6icDqDB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75682606A31D;
	Wed, 16 Dec 2026 11:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75682606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CgYFEKYr;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=S6icDqDB
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG89lJG676812;
	Wed, 16 Dec 2026 06:22:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=VBzhl49eX77lKbEJ
	Ugjg4pcJVsgEBGR9uVjxJ31zoc0=; b=CgYFEKYrukbu5FB1+gZufEnBlY3QdiqV
	iT8rGQGSJwyBQ0f6B1E7sTOsquyj2VajOmrcIvrf6rm4zzq/nCTaAxcXTepyp4zn
	zKP5CfHc/NhNntOpotODsSSy7JYju6xugwnwDxIRTdquazTJt9oLtSuXp/qQy8J/
	xVFoTJHCI8DkeZWZkXC5kcRDVOwxjeC2iCuWvMmRcA2eb1TuOzkCbkVQtCks4a9V
	0B8WNw0NKhkOaZ2Dj413xjN8M69Rxlvot1N2qS0giHVRFhh4Bq45KibekwG55Wex
	GxPm1KYaCi+wM79Fg5wtcWS2NZd+JSo98Yv9FkVhwPVJvsEYAitj8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=VBzhl49eX77lKbEJUgjg4pcJVsg
	EBGR9uVjxJ31zoc0=; b=S6icDqDB10ElVcwLjiEN668CSXsVobudRTSwKeg8fJH
	PQt+YY+cFjSOiu8TyMzy8vPjurONRWE2+vbHwhHKS01lrAqUztrtFzky5TzE4rmQ
	0Rux4SL3iHcMVhLZs6WQoXNFCiQOYS9t4neZkFaQx22MKhw/gky+VuKfdXHqy20u
	3oxvtlOhVWcw5gurQ9tBf9Rpops8DfhvVnmRJLAix+RKVPWlE4jIYSSJUCDJ3XXS
	hO9HPNF91ur4rLuVPi3ZmVIMjes2fFASVkejzLFeNPuI4uPY9bZkMnQrtVHY+sUI
	eeje1aR1Guguqa6VQLprYwnlk1xUYStMfygjKeaf4cw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013016.outbound.protection.outlook.com [40.93.201.16])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c44xp-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lqUcRvj69tSzJjEaMLI9wCkUbn4uoOxdB5bvg27kuTCbU6c0xvUnSvB5hDYq636zsT/wJeYeDr8P74X8lCdbhb6zkz06IHWAv6SWXEgrHA8IWAm2n6e9nGB6B0RWHEv3DqmJ+KyHF1mLTcEORO7gZdBz7dncamMejxnevqt8hp9WgDmcvYn/lgAJKvw+Taw31YJYj80RjPo3MVCueqKe1WfKIgcVtNZ3hMXDAlRTDfGFJNY0IYjgAXPi7KkDsSP5NkoRU8TUAcfqe23jjbyWtPX2/b/UKhGdz5iMTCWVaWdibglGfxPdNvCM197DGwjjcTbjZrgWyKTPdYx9uybsZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VBzhl49eX77lKbEJUgjg4pcJVsgEBGR9uVjxJ31zoc0=;
 b=DQ6IqX4sbS/7wAShzqKtDxLqtQ6RPovsDFMdrUP7jy6T/7CVXi/niE92ABsHyOOKikzHMPo18A9VEcC+epmlGP1l/L1xJcK+w9J9ozDcT3nWOY3iPGoVnLqB1k7f+BgemBpI8bXOdlJE1fWZl64AoohmjWcL0jhw5grsj5qVeis9Qwa9H3wuSTBY7/9EjwKWIA2pMJ+pDMdGUv0Or1tI8kXfniXcy1Da9hxWRtpr6pKi3R7vR2rZIGT77intUYoqNlnKFxVkE4GU9U84dsJw3j0s7uvY45awORLZKAqjXMltfW3hZjf4UJjCK8vQkWFFsbO9gNHJLKANOJY420qd4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:27 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:27 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Date: Wed, 16 Dec 2026 11:12:30 +0000
Message-Id: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNywqDMBBFf6Vk3ZSY+KKr/kfpYkxGnWKNGBsq4
 r83sYXShbMYuHDvOQtzOBI6dj4sbERPjmwfgjoemG6hb5CTCZlJIfMkHCeyHAzxDhvQMx86mAx
 MwHOFAAKVErliYT2MWNNrI19vn+ye1R31FHGx0ZKb7Dhvap/E3tcis12LT7jgWYqpLkslqqy4Q
 A+dbU7aPljUePkDhbcPkgEkapOnUGGh6vQPtK7rG+VwENMaAQAA
X-Change-ID: 20261111-iio-adi-legacy-platdata-63eaa0e33063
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=2537;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=Gw9IqVFLEDwqHYTCezyMYo2zMpz7veIACdF4l0vDxRA=;
 b=7upxSCSp+Txomco/lih10LGMjVx6gPELpeu3lKhzhlIWLLESmtHn4NL17omgskSvInZmZz9N1
 ViO3ffi3H6BDaLLQpQ5oeYB0LUzOvrRCwcRnpSTar/2ds/vb4EM5W/b
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MAD0EPF000008F4.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::30f) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b9712a2e-0693-447c-2d37-08df5b66dd84
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|5023799004|56012099006|6133799003|18002099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 JSNY83S3zip8cfKBpQhz5EBdkWSpl/jcYyZBmrViisxJXh94SDODdZM74XBezneuVtEYnHJ1mRvDbti3E5B2xKgQ2soFX/QNq8mw3NjJsmHF77xVKZLdY7AILo33pHdep0VBKhb4p8c0CAA2+j5YPrzqNGhDwhnmeT+08VTKkEs69PVGxf6qfSy1+KJD36aKXK4SCl1klzUJzqXBot/qozHwvhLUocV1YtoVMA5rb5lz4bRzIhg+oTUQKmIlaLmpGycMrnLl0LJy01fsXsozIzBaUEpbZfv3b0XMJ12T+BXK5YWPpc8FI1emCd4KG1dTHbwk+AAZoh+GYpMQF/jrYPDHVDxuaeFylwZ/kulszq3aSqYv+a2H1E50rJTrjbfmeUceC30KuXOWEUOH4FRsSQvFYMaFI6fFyBh0sfnJh/mZECJNUDvkqhgfO3y737CQSlP5+nkBTIQnQBklQ/5VisUsSSyYPET5oChg++AVG8MA7zbEOMeDBzT9jLCgfQj7CAaIERHmM0ry1Gmchw2u0cBko19PHZ/3B8lAiFnlGZIGQRJ+Px/pnlkXobR8aSC4AwGS6Uv6iUGQqznlQsXWt/Lg5IYo56rmoMv55Kmv78H7P7eOPL9ln8jIZ1yupKbe
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(5023799004)(56012099006)(6133799003)(18002099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?cGhHNHQvK2Q1NWFhdDBLTFMvanVjZ0RpczZRaE9PY2thS0xLRmNZcnBJZUFX?=
 =?utf-8?B?RUdSY1I3TGd3NFcrejRVcFlDUGR4cjh3U0VKRTNXcjJaTDRFRVA4Q1EzSnpj?=
 =?utf-8?B?RTlIT0Z3TXBDakZxMDZpOWQ0c09wM05jODVzM3YvcG9GOWVCeTZsNm9LR2ho?=
 =?utf-8?B?anhrZDRadnl2RDlqenB0TUM2Mi9mYjVWWWc4SXFCcTB1cWovQ3d4aE9VdmtF?=
 =?utf-8?B?ekxNTkcyUUtWNG4vcXRsOGdSSHBpeklxU3B6M3JoRWE1dHRrczZKb3Y0TmJp?=
 =?utf-8?B?OVlGcmE1Z1Vwdm9vemxQTHBpWVIvekFzRjMzZ2s5cnd5RFJkb2pmbDZJNSsr?=
 =?utf-8?B?VU9aazN3Y0kwT05NR1dHa0FtTSt2M0VIaUNJZ1pjaWdxMUNNRHFhNFpFZ1I3?=
 =?utf-8?B?V3ZSQTl6aDhob255YlNJMzJGU0czVWR5N2N2dUowdU9QUk54TDY2UitCSUlN?=
 =?utf-8?B?K0pJNzZMSUF2U2p2aFNtbkYyTTh1TkFvbGEvNG0zRXpVMGc3TnRTTWZoeXRS?=
 =?utf-8?B?M1hRdnRaUVVGc3ZMaStFNEYvcnEyRnIzSXdGK2h4aHpEVm5wUUEwM0loNVk3?=
 =?utf-8?B?cncwdjBOb1AzZHZrbXE0VUJrNkQrZ3VnYjlSWkhuWDB5eFVnQmsxZkxOOU51?=
 =?utf-8?B?VStyaVo4NzBMNjMyWnluNG5vaEhlNFh3T2x5UE42MGlRVlRZSWloUzl1QlUr?=
 =?utf-8?B?QUlhYm1iQk1IOThjcXE1N1lHeUpRSTNmTWtIK3Z5cC8vekNwTGQ1RUJucUV4?=
 =?utf-8?B?Y3hYa2VHdlBpbDVhNjJRYWwyVWZaTktrbWtKdnpkR0xzTU8rL05PcTg2U1Fl?=
 =?utf-8?B?Zmc2OXVaZkxnaCs1TmtGRHRWczJXN3ZmK0xjRnVLMEVuK0YwMmRFMXd0RmJp?=
 =?utf-8?B?YmJDa1MwRGUyNC9RQ1k5SEpvYXpFRWw0ZHoxOWR5dEJKRjRvWFFmY0w4dG5M?=
 =?utf-8?B?cEtwQ2FZWmxvY0RQdElrQmVxYnE4VVovSlowaWF3ZGUzOS9VRVMrV1luTml0?=
 =?utf-8?B?bzYvanVwNG1UbGlrL3BYZTFPVkJLVU1jUTBCRG8yUnUzaDRHQWM0VHI5QUk0?=
 =?utf-8?B?eFpPMEdoaWY4bHE5cnFXcjRjcG1TTlE1TEtZcmxkN21LQ2kreWxibUR2clox?=
 =?utf-8?B?dmZGVWVJWXVNbEoyUGE5NkdNNWVIQVNVWkNSQmRyZGxiZUlvZVp3Qi81WWRk?=
 =?utf-8?B?Z1VmTkVXeE9WYllCUldYbTFmNFZ2Vk5jQVV2UW8rTk9NZWFoN255US9uWUVz?=
 =?utf-8?B?YVJHK3AxZ2JtV3pEYWQ3UDVjWVJibXR1QWlaNHExN3VDMnRqR2hkSkdGbE8z?=
 =?utf-8?B?WWdVQnNqdnoxUGRPZEM2OUZKU2FCSC9HaVU2Q2JJUnJ1dkc2V0ZIL25iU1Vj?=
 =?utf-8?B?Q2lkTzk1ZWU2dHZSUzFmSWRGVHdobWxwb3M5dk5VVjBsTC9CdG81ejl2ekVV?=
 =?utf-8?B?S1Q5NEtVUjN6Zkd3WHBkOVZESkVRbEJkaDI5OEJTUjRmRW5zTjg5aHRYMkdm?=
 =?utf-8?B?ejB0VmU0bjgvZVFhT2ZMVDkvN01RQ3cxL3BaTndQdDdhQjVDQlNlUDU5MS9R?=
 =?utf-8?B?VDZjWEFKQmF6dGtVVmFsaVVKU0p1SWZmK0g3TG9ST3J0dWVSbzVqNmhWTTY5?=
 =?utf-8?B?Nlg4Ty9rSzdOR1NpMnlEWDZvMno1TG5meG1xTE5CRzZ5K25jZmJ4YmluVWJS?=
 =?utf-8?B?RS9xamZ2ODJpbk5jUFgwQXp6QnkrQ2lpVzJvczF2S3RMRFAvMlR3QTk5SDBO?=
 =?utf-8?B?K2wrN1orL0tKN3ROai9NODhMSHBrQVpFRkJCNU92dmdYaDh5dUV4RlJCY1Rh?=
 =?utf-8?B?bVVKRXZPWjdJaDczUnRoazV4WHBHcDlLSEhWV2dyVDd6TFpxWmpiNDZuanFz?=
 =?utf-8?B?Tkwvd3kvdEFoWUNVZXFldkgzdzFBaEhMeitTMHBrcGp6UXhaR1oxejNxYVF4?=
 =?utf-8?B?WFN1UG15OC84UzVzRTZGeVRIRjY2RnlST2ZydHF5Y3MzVDhKT0FWNTV0ZURh?=
 =?utf-8?B?UG9meWx1c0R3OUhKT0lGSzhmUit1Q3hyaUpUanF5QkxsSUIyenU5Q0U4M1U1?=
 =?utf-8?B?RXRGaTdMRWxiclh0S2tZTjBGblF3N2poOUx5RnUrSHpFMDZvcVlIVDc5dlE2?=
 =?utf-8?B?citrSW1iZW12M2o4WnhGT2x2Vi8xck1lL0t3TXFLWlQxVm1xL3g4ZGpOTjFZ?=
 =?utf-8?B?Ni8rK2YrZnVRbnZqZ25KOGNQakJNdHRhZDhHVnRvMVZsV2cwZzFrcmI2TTRi?=
 =?utf-8?B?VUk2TU1Cc0ZEcWVOZUdRS0g5c0RHY3Z4S0FFWk5QVnpCNWNwbHFKQzhGUTgz?=
 =?utf-8?B?RmRBaE1ROW0zUGhPcXlkNDFKVW1wM1loMXBWeXkxNFU0ZE1SbkFwUT09?=
X-Exchange-RoutingPolicyChecked:
	eNSgbdAFsUw5x7PwETRrpsucPRDpQJzs9jsbnR7t6nlGkc5eGBn8CV59npQDazNE4ZPcwQ7JrHkEiZAcecz8+PaMyoDikBkGmYEx5zQtid/CFz/dXIvosUK+taeI1Upu7lHX+gBcWYmtefZr+zqJU95IJ+vZzp1tZo+7NPQCBmPwpH10wg3n2I7gNcXqxGK6rw+hGkoVgSKcU/gmLdxHi5FSIPA7gHC/zY2C2dnHfNUv4FVPJTKDYbb0mDulDF5xjBfQamzRlU+dMKLrru/TMt7184P6Ybc36TRYMoDvgXW2dY5kdU5J5OR8yxRa5LHWv7ASS05L8fe+aTxsfvWnMw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9712a2e-0693-447c-2d37-08df5b66dd84
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:27.2910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PJFkzkfxhxcrjnIhMitQ+/mfxb/g8yeRXFcjM6Fe5mt0WCEcqfhMy5FYCHPABF/LXZSBBFrTU3XDEF4/PEN11A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5MHREIQYYyNJ
 YSm8Li5JUN1amDTX4NIx4+4Qm+YVKvPvtcFloZola9R1HHEA6qx0jssEpiqYeRY83gzc/5QGqxP
 kSsffjItW1ZYIkiZJ+Onoor9HdPyIMaVUlOv52Aumh59WK4MTQR3lUGDARMM34sjm5X6zn2wwRC
 dDcTmR42Nz3InqhWX1Sm7tJOi5IBjnPqh55fEZZMUGaaGmhPCW4Sb22HRcJQ0cHRavFa4aKWWC0
 BFt64owez+M7EUBsWYWy9AaRdpOG7w2rHjU6MFiizhzcBYL9/j3Iiamm4zaXbdRN1je7cMezjEh
 svBcQcm9mYoRDpXcLD1LvFDMTNjWOwgFd8LXoeFrDfn2eAd+RIgbD56ybmrMwSXaYOtj3x65UnW
 htuYtAtqWjinILSheBMW1iyOPW2dqY65yEa/xioq2j5ptGg0TMNcKMOnIS0D2M0u4LAt/z408o4
 l9a9Exd4ArxYadLibQA==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b227476 cx=c_pps
 a=YOgfsySBG6Gh3lLixmEA+w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=bC-a23v3AAAA:8 a=gAnH3GRIAAAA:8 a=Y1hQafni-DQv5zyxB8MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: KbJbQujEKWKArNL5XO1pK5qnPulvQEU5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwmaNmANaJnSi
 1vRSAbAuFpiZirVkQNUCO4Zz2aTA59j+cdx0frrDfErSJolp8nS18sABLMd3/xLZDezZJM1Epqd
 bGmhBF2SMeoii32czphWV09Jsy6ZnfbPBGnMfMijnnyjkdFVSkdk
X-Proofpoint-GUID: KbJbQujEKWKArNL5XO1pK5qnPulvQEU5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

The ad7793 driver can still only be configured through platform data,
which nothing in tree provides anymore, and it refuses to probe without
it. That leaves the driver unusable on any modern system. This series
drops the platform data and adds a binding and firmware properties
instead.

The ad7266, ad7887 and ad7791 patches from previous revisions were
already applied, so only the ad7793 ones are left.

I want to keep the changes to a minimum and not end up with a big
refactor.

This series was also prepared with the help of AI tools.

Changes in v3:
- Drop the ad7887, ad7266 and ad7791 patches (applied).
- Collect Reviewed-by tags from Rob and Andy.
- Patches 2-3 (new):
  - Sort the includes alphabetically and follow IWYU, as requested by
    Andy, before the firmware support adds more of them.
- Patch 4:
  - Return -ENODATA instead of -ENODEV if there's no match data.
- Patch 9:
  - Check for adi,excitation-current-microamp presence first, so that
    errors reading a present property are no longer ignored.
  - Split the adi,excitation-pins error handling so that a read error
    and a wrong number of entries are reported separately.
  - Add a comment explaining why device_property_match_string() can
    not be used for adi,excitation-pins.
  - Use _mV for the new reference voltage variables.
  - Put the ad7793_parse_excitation() prototype on a single line.
- Link to v2: https://patch.msgid.link/20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com

---
Nuno Sá (9):
      dt-bindings: iio: adc: add AD7793 and similar ADCs
      iio: adc: ad7793: sort includes alphabetically
      iio: adc: ad7793: follow IWYU principle for includes
      iio: adc: ad7793: use spi_get_device_match_data()
      iio: adc: ad7793: enable the AVDD and DVDD supplies
      iio: adc: ad7793: move platform data definitions into the driver
      iio: adc: ad7793: rename platform data to config
      iio: adc: ad7793: drop burnout current support
      iio: adc: ad7793: add firmware support

 .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++
 MAINTAINERS                                        |   9 +
 drivers/iio/adc/ad7793.c                           | 378 +++++++++++++++++----
 include/linux/platform_data/ad7793.h               | 111 ------
 4 files changed, 551 insertions(+), 175 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261111-iio-adi-legacy-platdata-63eaa0e33063
--

Thanks!
- Nuno Sá

