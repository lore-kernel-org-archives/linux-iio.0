Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420190;
	b=UgheIMDbTr04cefdQS1kZOSd+xuWM8JrI3sjZOhoraH8JQphGWv9NaBFjEmJEGQ+iyun
	 eb4x3KNcIjjb1MoW1UeOHycjGvMQ1g1BNhHQdmF32o9XrnEe94CTPxXFnmnnrwFX5Ts6F
	 HeertW8JWGebN+1Rn0ppVRpkZ17MlMVUGujpI+UZQwfxsgTKILz0x4OPRkxMR0EfjXUQp
	 kkaiwCfOiS91tNJBq+T+lnFpD3vAk4lH/SPRsj2cQXNgeD3+tTMRoT1BvQ0H1VF+AZlqS
	 fp9a3MecO1eNlr2VlOMLclMQ8n8VgOvka8kKDxDECLCB44x56WX6ZPxbaxt/9AX9Yxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420190;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=;
	b=JbtNN7ZB8I/WiroKy8FX/m34wVNMJe+Oi1oc0w4caXhIahbHrRDpwjZ42ETz2SX6l0yB
	 BO9V4xoFwbQa2ydOrNxjIyiBF9uZHCs8jGCdEeV+4fjvT/aTA+Fq7DTE0pBjbLXpXdPEP
	 TxAYMRcpccvGKTIvoQQgjkc6ojwpm4E6PIS+y0A7AYOA5/6HP/RF3KOr1ukQ49qavW/E6
	 2V/CVimzm2DsbT4864Zh9xpKxm5gg9g6lypvh93bN2C+QzDRgWA3/0g6ThjC1ShE2guAx
	 NynCkspbHl+6rjBzABLdNIGeCmDAk1II/QD8i7pbPWSA3hWEIuX2i+XGoxabMjkq9zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=SoXS3TTL;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SEFhrQuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C73606A331;
	Wed, 16 Dec 2026 11:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C73606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=SoXS3TTL;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SEFhrQuh
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG89IJL1795091;
	Wed, 16 Dec 2026 06:23:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=; b=SoXS3TT
	L+Au4cgUaLnYYI7fw4jxtpxlIcGPOdJdrWjdQdRIJ442ehuglxFsFXuYMD0XesR1
	9sLppwzZOzjiax5GLkNel9ZZyVt5wGp6x8+X3rkc+Kwdrb99zYUz9qnFHdmL6xqD
	h905s9+f1ZleVeTgOnvtT8yisPRpWTsJQryjAR3UYdptHHuEjldmqqEZrfO2P3lN
	N+/ZFB6OsT11xJ66YL1X8bv4jIjVI/XanjX7dIXH058vAwKJ7xqAknWdo0TXB1rH
	PXR3sFvJpRCTeTE5TNdv2A4kqjNGHMzusBjKWbxypB08HGD6ncSAxKbcLX5IXC55
	7XSoULBfhdffDPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=NaDZD
	wYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=; b=SEFhrQuhxAd+ojAWtRp2s
	IXJDu3Jyx4s/AmpUxHxcv500qkxyj7SjRu2DgT8od790Byuh7DsTNMBueIK6y1DV
	11Bd+tpixmKBbehriNLqqYO1+mS6GTg5+O9eRGjWZlj8Ff5drZjymRhlqlPmnHF5
	uBonvtYoqdYjDJacm9ZZpMapGj2hobN9cKJ1m0Dky4D/N1fYfQr3XmmkdSl/CJIv
	SyG5XZnU8KlhT4h/mVWUpsyDRb1pTrrxOHmAX9dt4VaJ2YuVkBhyu+Kr3UOmoUlt
	hVrTrdhaR7iStNgqGhRWkFMA1K9AnV3AMpip3dqztTm9Nyrl+U7QX+StHY0mO/gy
	Q==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012070.outbound.protection.outlook.com [40.107.209.70])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvty3w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:23:02 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZVZ3gFeeJdIW+WfIYxM8Dw12nQnaX7J3tjcB9Srwq9z9fJAQvyjkXPod6PPg2GYxsaLv2LxatvrMFtkUeZ1pxgUGUWjP2nA7CmGbvrxIct/HkpMZQWvpHCqvApyDwYliBnF2l6sjjBT1ZamCwz6vT4UccnFk+MtngGw1S5+dagm0CeA3km0HF/V2t/eRQONK0ICKi/4EPH3HUgMePvCVju5Y2MBFY3z8hd+WOTDqAxqbTR18fEysUr/iJtzMWE/xFlvVgUHQ8vLKMeip2zzXOmvzWIv4w5a7SPZVbSngdkn9WOPlTNGaivLvyZ0gKmAuWxBL9jE+EcCHa9qPw3ktmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NaDZDwYeRacOuE1VKxAZMmi4ToKPFAMUBVfKogOj/rA=;
 b=X5NuZcnCecUU4l4GXpiycH3izT617QaqzMGSGQB/T0Kz8Z3M5+tGwB21LkLklrAAErEcFomvCPv0JAgi6w1rLyo6nb5rONf0VuKDK6SxY14wNoEzDYos3QmqZSpKqvwnzCQ5KiEbZyjD/2tMFw3d3r+/FTgwd31j3Aa1yrunWeEUx8v44NTQd8lhL/Xe0cXyeMmJej3VCkUw6a6ZNDPTYA9dPFlE7QPhMjVOz9RWEo343AsJq0zvYdhdEmf01txtQ0zSfISp9yPL/fNSAR6l/dn0mgUElEyKIpc19OoZORchHLe+8aObN0SeAl9xl/pFJiHeAviVxQLVurR7+CW6Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:59 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:58 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:36 +0000
Subject: [PATCH v3 6/9] iio: adc: ad7793: move platform data definitions
 into the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-6-e1f7fe5e40b4@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=9888;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=43Opakqp7S+zE+VlXGenXVZYWBIzdRylf1SPDbbuvvc=;
 b=Utkh1gXiICRYsQjMpkPMscU8geLvIsjThE18qvEIez6AEFBF5ZzPF8YggYDDPNqFPeEnq+YwO
 Ll+AnyIPm9uCAkrOI8oEkqzUQxUiZ+YlM0JFW3scX8eiUXQVTdNx8Ek
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0155.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::12) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e81abb77-a544-448c-b62a-08df5b66f057
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261026140227099003|261021135927099003|261022075727099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 ktsyih5UtqqKUdxasNJIlphynkMkqpW3sZcIn2UvExab/k+hGY6RZGS9TWrWDVy+kn9Z6cBE7SXYowLDXdGrZngYQZ9MrqJd5wMattRuYv/470eqYqG/bD6IkmbHtQwBkWgTNYmHo8DqKSN/hOle1AjwBUuV3x15WwZBC70+Icw28Yve0JrqILBAY9RzhADFIeI88aqGKJB+Us5y2qWNSZsDIXiZXB3rxzEsdxibaP93LSBKNInba6tfpS9JXCXnwfn86RAzqCBoJuLdWwfZ0KjHCrVGkGKP3Xho48DrQIYI8c7EMJeg7XCx1/ELv9GEcDbloqJc5yDAcsxrNZSo0jp23ndSrKCCW5cfHsiUVxXXcG0AZoqvlCy6GbManmkBHzXrOWGOIyJxDgJFvdb1juLJv6TQgMv0PTSZTuQ0cL/lTB2Tjican2MD+9FUraIt8oKSQWix/t8yKg2wXOSW2j6D4ZDZEMxyZzXprzHKb7YJ6sCtatjYTB3Gw+4LlFz0Zc3/dwzYQNTSQ58ZZZoYh72i+MGIuUHnJ5vdaIhD7F6J7tJ9Oo6gM/1Mtdk/oU9oCi1du3MZIDgmnlcmP670aEkHQCz3uHtIUYUNF7vB/zwa+GqBoXp2FWe4biCvUL8BleH4R52ebZ86+COpYgL4Rsn5d7YH3g9npcFFCjWTiHY=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Q0RQMTgxeXRBZ2xUdXVJWXRFR21MVHNqTFJaSVE4dHpLUWhoV0l3KzBaaGtS?=
 =?utf-8?B?WWV3MFVRV25mcWRVWm9LcnQrcjdaZS9sQzhwcGRNdUJaNGl1NnlaaUJQZUts?=
 =?utf-8?B?ejVObTNtcVJJT3dzdXM5Rit1SnR2ek1DLzdWZUlraHNTSlRWNm5CTFVZRCtP?=
 =?utf-8?B?VUlTOTJoUEJ4TTVNOThEZ3JXZ2IyUURVRERIZUhua0swTlExZm9FbUI5TExC?=
 =?utf-8?B?TW8wZnpOaGdxYzJKV1BqdmxFNEtoc0FJQ2ZuTFUvK2xQV1pwYyt5amFQRTVW?=
 =?utf-8?B?LzFyQ2dWWkozVEY5NG5IQW55VnQ4UjAwem54UHVuZTc2S0lkSnEwd3JDaE5H?=
 =?utf-8?B?TUM1ZXhxRys0anBSZFVGSEU5eXRrNVJaVkovUk1WS24vVTV5MkE2YmZMY1ZU?=
 =?utf-8?B?eGcrZHFMVkxCN256RDU1SHIwSWdLOURSTktwNDdCWm1iYmRPSHNMN3hkVEU3?=
 =?utf-8?B?bXE1U3EwOXY0RTJkbTBxV2tYTVQ5eG1pNE94THVZbjBhMVFnZlltV0NuM24x?=
 =?utf-8?B?TWlnc09UdXNhYm5zaWx0UjRxK0lXbUU5a01oSVRXL1FaL1BqZEhUUjZZdDc2?=
 =?utf-8?B?MTlobUhZY0xZWDVOS1FldTRRZllZeVRnUGRjaVAxUlI4bUJJYVBkUEtXZjRp?=
 =?utf-8?B?MXovR05PQjNmWEhVek9jQXY3SkNQaktSR0JHQVhLc2ZnNkdVczVtbDJYTDFX?=
 =?utf-8?B?VFdSdmo0SGh0NndZYzlEcisrb2hxc2ZKSmxUdVlpekpSd3FMSytrL0F3SUNa?=
 =?utf-8?B?MHlTSlVQTkxzUlFNWjJibkFhaVpPSUhpMEgyR05NeElOZGg2VjZHOW9hcUxm?=
 =?utf-8?B?YVI0TzNhTHRHMnExYU1PUHNDOG5JRGR2QXpDUVFPaytaZi9VYjRQdDhhd05L?=
 =?utf-8?B?Rk1XT0VzYlBlVDMyOTFiYTl6enRVUTd1NlV6ZTRTZVB3WkFFQUpTTFVmSjFh?=
 =?utf-8?B?MXFvNDcvV2tpYk1BaGlhc002WW5hV3UwelVmL3RWNTc1V3BhdnIrckkwZUtP?=
 =?utf-8?B?c0xISmZONGJ2SE9QOVhNWmNMZitpSDRxY0JublVXY1hGbFNBQWhaaThPZCtt?=
 =?utf-8?B?eUQxSmNLemlPWTgxeFU2L1F5K1ByWXF6Mk54WDNDL0NOYkNjUEFYNzhacXpD?=
 =?utf-8?B?RVo4RHVLRVlYREVKK1dYVjJ3MW12a2w3QmUrNS96YXJ2ZVM1WkZ1ekhDcjkv?=
 =?utf-8?B?bWNGTllnclp4TzFER2s2RUZIT2xRNkNSR09jeHRFU0FpV2NIQXFYUkxRZGVC?=
 =?utf-8?B?d2tMS2UyN0VqOUdxdCtCVStyNUdZM2psWmV1dWhXKzlFdm5CK2ZXSUEzbVc4?=
 =?utf-8?B?emdhWWxhZkxkL3lZR29LNHVpcUVBTkN2VXZxWk1IaEtOWU4vNDRpcHg4NTRG?=
 =?utf-8?B?MFdnaUpZUDFuUnVBcDhxTDFjN3VRZVh3T3VXMVNXVXc3V3pkb01PY3NYYUdo?=
 =?utf-8?B?WUExczYyTlFiVjRFcG45MWFvdTVubkVOTFA3ZXZCMXVUNUZPRDBZWERMakVh?=
 =?utf-8?B?ZWVTVkM5SDI0WC9kd0c3UjRKbjJmc0xBZDREbDg3MWdNTkpZZVJ5R2JJSFZl?=
 =?utf-8?B?Nmt0NXE4MldkYWNQWnhrSFIzbHdGR3RhYWFCOEQvR0hydEJ0SDV1N01yVjlj?=
 =?utf-8?B?R25KSDhpanVKTmJWY2MwZVNvNndMMXA5WHBtZGw3NndLQU1lKzNKcXdNOTBI?=
 =?utf-8?B?ZlV3Q2IyNG5LdFUxVERpY2FGZytvL0E0SkJLV1g4M2V5SXVFd3RKWEcrMVh0?=
 =?utf-8?B?d0FWT2pjaUQ2T2tkMU5ndlRTL3dVbjVmU2tBR1BaN2UzQkFJTlVlVmtoWStz?=
 =?utf-8?B?WFVEeFo1UmpVYWdPd0RuK1FiZ3haTnRIK3I1NGlwWlRzMVc1NklvUHpsclRy?=
 =?utf-8?B?SHdsYkhRUGdqY3VPUkRpTXhXL0pMaFpRSDJOV01tR1ZVVTNTbDZJWHpYeTFT?=
 =?utf-8?B?YTgrUk9UclVnV2JuYmxnRW84Zk5abzgwSUFCOFZGdkRFbkNnSjJRRHZ4bkt5?=
 =?utf-8?B?M3kxRFRuRnE5RWd2b0JTUkxqejNSeWdTTGhLQ2JXWTRueFRGUDAxWkxCVnBV?=
 =?utf-8?B?Z1Vwb1kweE00bVhudWlnYXRmRnpqbENmajhFSXY3ZHNkbzBDNUlmMkgyWENG?=
 =?utf-8?B?SkJCY1NVOVYzL1BRUnBWTWZKNENiSkhMYno2cHg5KzBrbmdyeU1Lc0NEZFFm?=
 =?utf-8?B?b1lUaGZ4all2Z21LSnAzZHlzRDkwN2lHd3cyVHUwc1RsSk1sVzcwU2V5ZTRq?=
 =?utf-8?B?T1FpOC9BQ1BQcVo0R3JWaVFiRGFWaVduN0d3RkNMN1dIYWpxdE52SlYwT3l1?=
 =?utf-8?B?YmhrNjNEY1lXY0tsbGVOdS9hS3lFWm9aZVNFWjR5RnpoZmtjcDVRQT09?=
X-Exchange-RoutingPolicyChecked:
	XH1NQe+mt2hh0GwWZr8ar0MmVQGhF+v6ztFmqQda4ylMCMnof0810dMC1u8Uzuz5fjKqoJI7H2XNLVFmNhiw8uPdcPa93qgQu20Qym2Cf+VOFbkBmCqpFIyck2yzxKpSHE5IWxp7ypYmgz8PCL3MXVbZSkO2/0hB7qEXw4HfRNuVnn9mPLiwjjf6VeqylN+cAgJsVAG0tQeJyEWyXBX74Ym+/PQ7CkbyN3Kk3nJQ/fBBNbQUQzXeXDwXfL7QF0IoDYM2WBdYTu83SCKykXOuWAUpECBoCLqNUrg+lafwTH1m4gYol1HtOogM1ltEbMRxbHT0QcTSMXri/6HMXMqxrg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e81abb77-a544-448c-b62a-08df5b66f057
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:58.8674
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ib2QMctk1LnxVO/Lc/ZjCB/TAhU2pvrjZlC0f1gqc86hnBMFIN4HH/u8bTwdb+J8vHvMICdfPqxpPfDz/2IwYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXzUfth3ZszOme
 OyI8bfKGZwiMpNsEegQjVkjqi80s+ZCA9UzA7F307zCvtMuDZLK7hxSiuh+hfYP3QNeSNNlY9i7
 60M3fSMRqUbFGhDqIAO2TlfHiBX3yL6k5tKUThHH642jh2h7L9jh
X-Proofpoint-GUID: QYCiXyeXD_eqkrEWcN_HnqO3YP7gJZ7W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX+ZqbUDUlskKq
 XRDw+tXLqblNo1xznSz3FtS8IcDv7qMLA0cxMH1iAGpkmsgr3tnSNfrSSJaZgrCApdj0j0p7ehk
 duIxiPfJO17eT2kwLExxl+9MVruxCoFOniHeEpJwo4tjKNZM7z2XHVDYxRYrqM4aNi/Er5Iazy7
 nUmYsQKX2YmlJq/xOGbukMTqQ5daWRR3VHlVBBMl2ekzTSCjx0Mjr19hC3YSgpQL6ptjaG11CNl
 /00twsANeXM+Cc8HFSODuLRKmWvoaPP25CSn7pgyUe/x/oV3RfjaLaMLa68OFW8muguOV6BUU5C
 a2UM7k8VtXdo+o2S+YQq28erY3zrb+CiqWug6ZtwUzIN53If6TKSbU1Wg4y4bNFUpd3tVcc5Zqz
 nwezZ/PIa0k83vG7lqQQBOHQdrQKyGkLmQQU8sJJBz0+dBXroyz5EMZlU8Dh6yMfjnS3SGgjqpq
 bw2FC5fJXBkEeeOEB1w==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227496 cx=c_pps
 a=c7CpAOS9Jb82g9OYW51qCA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=gAnH3GRIAAAA:8 a=QyXUC8HyAAAA:8 a=j5yyP2Gbos0Uq_e_A6QA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QYCiXyeXD_eqkrEWcN_HnqO3YP7gJZ7W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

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

