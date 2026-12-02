Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231173;
	b=XRzKoBHpjhu4BRKijsrxe2xLMUF+SHh3N6bDefr5TCTjeRHGthrOOtkIB9Q3KCv9l9tw
	 PMi7fxeYsbnK6lJT9qIgImuj1tlu3UIsT3wkPzzWDn1MuK4Y65eSeR/rtJgZm8Yt6gs5O
	 ArBGOcZKsuQFOFqVb13vrwEBdfbHfx43CQPee1M1Hb6EjAEvCTamMRy4OCXzXZyOR9o4N
	 9hphudSnMyBqbrUOGrbgPigMV/rBDY88PL4/GaZ8j24Z/EQkkt/iQfdmQmJIYUQE1Q8mz
	 nQxGbzyDkNIslZw57u6jJ70Yo8NCAMmZxxQyiSmB+Peji6Yomu555XHwwAIsjtRNO0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231173;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Cw8yPrRac1VdEFILtdgTCTSwMzKya29F9gaF4gMPDM=;
	b=JxCMKnJkuFI5dzvrLJThTCYlysKatjDxgoce0N9t28Aa+aKenJVFj9KYXqdghH0Ncc2J
	 xd9pr4OMvJlY1b+wQMUMIBZTmqMN2eWurSw77/42IQXNmYtrFhSDeKWxZfcx+9oj3TmnT
	 HuS5k8EeZJaM5QqS3UQNFsNNbvB7g3oOUbcCE87rPzZaW1A0TzRtV4WTWrrsaRmquxu2b
	 jxeJP82Lftfy+05V/ot9I437cQpZQkAe/uLPJ2T+224Us7wxnjOX1rTWkN0jVXuqdy4Ne
	 BeXVpVhp4PFhoYSAuHwdofYUl9txMsKiZj84F3kpKvi7C0lQcsl4nFzhwKM91GsB1qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Ikc6CY2D;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Xpi9Coxy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE256606A683;
	Wed,  2 Dec 2026 17:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE256606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Ikc6CY2D;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Xpi9Coxy
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H1UAp1680165;
	Wed, 2 Dec 2026 12:05:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=0Cw8yPrRac1VdEFILtdgTCTSwMzKya29F9gaF4gMPDM=; b=Ikc6CY2
	DAp13OhRKEgHNxP0KMGjkl/Any9Dzc/wCA+cll9N9PedqFHH5HFz5K0hnxN+SdnC
	hOHtDox2Qqfh69T65ivQ0PiiARR56AZmsTnzZdo+ldFbt8+bNNIcDeHpVH25UARN
	lYP/LyCE1ySshfZ/1h8ypJ+2MYSdHKb5SxNXo9L9O5BWUTDLKuqhk1CxhA45tLkG
	1YP/ke0wWvTJbhH4WfixwTGiwFuwEkhn5PLkCapH/RouIX0RjqiWfzJbJRDCsbFU
	JKQTnkZhW2E+j2wZVfgBMzSY5FbK5gL/v8sBkvYznSsnngHVUwRMEZm3xkmw9/bf
	DieCFIUFNq4mciw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=0Cw8y
	PrRac1VdEFILtdgTCTSwMzKya29F9gaF4gMPDM=; b=Xpi9Coxyo81duIc9lF3QC
	wslD8RfQFN4KAJcGj/QO2NstM20PLVwm5PxkYuuaAVPvk+QLtLqwxFNOM/6rJ5HK
	hhqDTWwLy4Y0X4oL6J3/9d05+BzTOAiJ6BbVitJEpbfsMhvrDCY6nYiBKiFqCZgk
	WUjQT+Ajcx9wGZcn/fFNOXmfa0oJnkuvQ/FTBWV0LBe/4OxZxJrguHEDAscCiWve
	4ahU+kJmVEa/94MlIvXSFuLs3I/IYVyQIwkSYCq9oE+v5qCLSbvA3VZFwShWSNq3
	gQHxbGdxSeRx9bzB4mJvg7JadquzFUDj3ETzQ+inr8WATal93NOarcsktZzIo2Ln
	A==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010024.outbound.protection.outlook.com [52.101.193.24])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyjtw22-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:05:54 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cZFppd0ToPcSa8zN+7G3w8VNSiLili1nZi+K6AMV98zx1ctgc3fXMnKGOmVXH0U6lqgW5SmWItzZsiVoeqM6u720GQtLFdQ8vFrJ/YqTd5UBFD79kfAuH3xJPhoROD6ERl/QOfg15gO6BGIylcJ7HsLoNZahkntpmIMTSjy9oNxtAcLEmhmQ6iWRIh9NTq/67y27nXnBGtWOZNQZI6GEjeOjiQcol8ys0WbZM9RN4bpyl+w4F6jVTZOb2yxQU73IKbcntsP8O2/j7KAtg2z979/VPt/qZ7Maj+Wg4HVdxhySsRWe2/TZo2LO/Ynb4tSh9EYynFeJWDMcN10rGEAgog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Cw8yPrRac1VdEFILtdgTCTSwMzKya29F9gaF4gMPDM=;
 b=Wi3K06MAFMz/Cw771PZAv0mcwZftNImQX4ocCMAMTuFN2ToppSrotQlDL9+7x13QWHex2xrWgNAwnX8X4r3eGqj1KvTWA7HbeJtJND4+rQRGRDLagoGeWzoLW9a31zGOHRDb9imZC0aCGgeyTGvEziMrdH2G5Kp9MeBCX4RKhKCxHjmdiBQH4tsc5t58FeSqfRNp1ynh4rPEawSUUH0kMO9Voj8zZ0wT7IEw6uzQA/0TCPZnODselZ7vpKJRgOwe/KoQCpXSQAwq+XQsdEQFqcG4AWV0GERY+Qia6JIzRKVLAvezXT9KZX8eysLo+VbakGI92ovI5fldgL27LV8aKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:51 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:51 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:34 +0000
Subject: [PATCH v2 02/11] iio: adc: ad7887: drop platform data support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-2-0fd64abe73f4@analog.com>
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
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=3268;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=Bk2Y83pE/A9B+Ds5MxQ4sZnH5e/u8lVMs9dirNkqEpk=;
 b=lnbSUUvyjo8CGk15ugx0IxYWbm036fA/O55mB8Um7qm967IqYuVnG25wNlpz8BfrL5bMMf/xj
 qDx+xa1aPefBDavQlgc9u0WrANrx5RPG3pj1FWn4si6HyD/iJCeukNq
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0029.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ce25897b-fc26-4bde-621c-08df509684d4
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 dlM6JOe+3EB0BHfnt2xw4TiCW0mFuIDfQPxN4ippmwRO9XI4lFBZ6fqGAKG092gZJFUVrrMwI/0kIHiKrCubsWEsOEQw0YgwCqnG8uWjLStiSzAXPvUBusTdvmQyc9jfCdUvuSC7uXEPkph+wpAp0qieapbUuJMZrQQ51mnENiAFfOaQecWADP05mZW8h2QkPahH7cC0iqDpY6DHTVxJQfyCP/CR4eaIenOl47IIgrIYDqSDEijg4Umrpf6IKDkY4vV+OTEiuu9+L2x89XQV1UYdHxvzkFhijLXDDVpl2nvQA/IKxhmRwTUmJeyN8sRmaHzjVOQj4ki3b4ekZUswhmV7avYLr6BQsfj/+/iP/e9M7Nn8fu1RZWTU7+YepcWJqT7eYClzHr5+jAHKfbNC+uXLNn+jfEpmfob8FhNO3ufRQgFOqxBPQ5phOnpzGgaF6/Qj75ykhRJ7x/CXoH8lz5IGWOBjEoDrQV+2hhcI3bs8jrDqyRcD0R4ejljh08U6sjSTYgRIeiwfNoPsZhWIWcEe12PCZFlPIuPeIa0s+/i30flVW5BXIQm3mceNP5ixQSkmaHVikNiC942NWgpOTr4anvXna/XOs9CUI8qq0wvTiLnxee8M7fHwGpvOCcbVBZBnVdtineyN9hMrNqUY93/Cd6yUbd1DNOgX5RMxVK8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZlNkV3M0OEpBTHhsL21reXhSK2JqTUhvOWJnZUVYbG9ZVVNoRFFJbHRabXBT?=
 =?utf-8?B?eUtmNnRFTUtxem1tUWdlM2p0VFJMRHlWS3QrSDZhV0ViZ3VUeUN1Z3NkT1VX?=
 =?utf-8?B?aGNPYXpxUlVTQ05vZjJNUmhwZjhSS3JFRjRHK1JNU3djYkRLc0VIY2M5anFo?=
 =?utf-8?B?UjFLRGxpQk1TM3VUWDNFVE9zTWhwWG01YUQ3eDVGdDJOQjJLOUtqTlQySEZl?=
 =?utf-8?B?L2ZSZjFvbEllZzNGdTRxc3NIenk3OEd1dmo1Z0JrZndRTTdqQjZvUjBQUGFV?=
 =?utf-8?B?RW5HY3RoTUw1VFBsUFlueW5WTkRKV2ttSEk4aTZpRExNU3NLanZ2MGpiR2h5?=
 =?utf-8?B?bmlUUnJ1R0NLTGFweG9CT1lmdkJzUS9lTEQ2a0lmV2Q2UThVSGVMN2F4OUxx?=
 =?utf-8?B?Mno2WTZvcnJpQWlFOTZwSEczUHIwWWlPN21HdFdoVklDcWRiRjlJUkFTL09G?=
 =?utf-8?B?d3hDVVgveC90RVl2aTQvWGhBbzZ2c1B1ZnloRmc3WmpZSzdlZmxXOFhuWXpJ?=
 =?utf-8?B?Rmw0TnYwejNNeGdaSGFJcFBXMU01Mm9DUys5dDN1aU5UOUJyN1lUV3ZDVjF1?=
 =?utf-8?B?TTFqSUJScld3R0JLMUtDaVBOVzFWT293RHBTVTNtWWdUU2o2bTNoK083bnZK?=
 =?utf-8?B?TkNXOWFjb2lwbDFKZnl1SU9LMWpOMlcxMWxUbG54WVR3c0VZQ1U2b2pFeU8z?=
 =?utf-8?B?eGU2dWozS2kvOWs1NGdORmRuc2ZWQVFkU01rbE4vUDVrUERscUJ5RUtUVVBD?=
 =?utf-8?B?UEh4bDN3cmt0Wk5hc2RDdDJrMm4vQzlTR0MxTnkvcW1GYzZMaHJSL3BNZit1?=
 =?utf-8?B?NWNESGQyZVdCNHp1bjJ5SVZRSnV3ayt6aHVWWHRjOHVRMDFLdUJrZkRXUWNO?=
 =?utf-8?B?a2pGN3B1cTYzekVVc1Nwak0vcURlQytkTlMxR2VkTlpLNC9ZbEx6VVAvTzhQ?=
 =?utf-8?B?ekxQR1o2WUpaa0VKWjdIZ3RzMzBZYUlpdTFpUUhqdXlsVWVuS0VtUHBRdVJT?=
 =?utf-8?B?OFdGRVZENlJ6eXptU3U5UTRDVFBpZUY3M01tV09zb3BGMlBucmRsR0pKZUhR?=
 =?utf-8?B?RkluNjUvNnJpWFNTQmtjSXF4Q1c3Y3R4eWdXZ1grVWhrNWZERDBOWnhuMzRa?=
 =?utf-8?B?WWhTUWMyMzdQbDRkQ1I2WUN3NWRCNlNEOFMwTVBGaVgxWmhLZ1A4aUljbnRQ?=
 =?utf-8?B?NGRsYnlKVjlSYzlPaTBqRDlMd3J1QmRibU00SVRBR1RoYVlPRWoxWEdxZ0cy?=
 =?utf-8?B?N1JMd2pXWktVdzhxOUhIT1pFdGpodVo5SGdtYXlCZ1RjMjF0UlJRY2N4UGNK?=
 =?utf-8?B?K3lmVlcyelZLcGJYYWszWFBKRFdWKzE4NU9KenVLdHlRRVRMSFpnaUNmRG84?=
 =?utf-8?B?emxQd2ZIODVZc0VKQkdIang5NmdVeUt5WkJ0SUtYRXdDTFNTSy9RcUJ2VEJQ?=
 =?utf-8?B?R1RBVEc2UHpmL1NNa2RsSUhoT0FXV2lLVlFIbnhDTFRMS1JQazhCdTVqeGdL?=
 =?utf-8?B?aTJkdEVpT3crMzhlaDJPZFo2TWNzVTkveHB2cjQweUxRUVZyT0phOUhYZHNi?=
 =?utf-8?B?MncvMGx3YVBHa3pMRXAwQWVwUXQxV2ZINXNDejBZYWNUNlNaUjVNNE5jZFJT?=
 =?utf-8?B?Tlh3Wnd1UFpaVzJxc1h0V1RTem9RbnRJcTBiQUJVRkNpcURheHZhd0ZaRklO?=
 =?utf-8?B?cHV5YUo5OHBuaWFseFA0MlZxWEI5blFMV1MxOCszSFpRaGlpTXFGbktMSkFo?=
 =?utf-8?B?d0lZYzJrRDhsSWZEcTkyN2h5OStvN3lBSG0ySWZLUVhvRFo0WFVnbnJKaEln?=
 =?utf-8?B?MVpzTXZUNHFsengvMEFhVFJPNzN5Tzk3dDBjR3V5ZU8xNi9vWGx1V2ZrSW14?=
 =?utf-8?B?Tnl4Ti94aHlVZWw0NFlFMXo3Mmczck5vdStFemhDRDFTVFBtN0J3Z3BCTnl4?=
 =?utf-8?B?R2JnRzFUYkxyMEJ0b21NclVJem5NK21QdTJpZFoxM1BKellsQU5oUE45Nyt6?=
 =?utf-8?B?MTMxekp3Y1d6VUNkSHJKbUNOU21CamdRQ204ZWx3R2lYbm42NWRLbTlVZWhM?=
 =?utf-8?B?NDk5TU9lTStMdDBLSHdvV3RqWkZ6Y1o4MDBaMFZMT2pYVkNBSUNEeS9ma1NT?=
 =?utf-8?B?SjI3QURqbE9Ec2gzUzdIQlliVU95azBsMDcyL0J2VHE5RlhVb3F4RktHRHFE?=
 =?utf-8?B?aEJDSjk5YnBXNjZmLy9Nc1NRSlZTWkEwL1JacVBHQTVaK0FXNzYwVjJQVEgw?=
 =?utf-8?B?WU84bUpOc3RGRkRaOUdpSDAwQm5EMnlaVmUrSThOR1BKMmdCMHlLQmRDYXh5?=
 =?utf-8?B?RXdvSU9GZTV6NlNhaHFoNjlQZ0FVQlppOWhLSUVuVzREQ2doeFYvQT09?=
X-Exchange-RoutingPolicyChecked:
	MZmzvgErAwgsn/bDdVAxgNoz4xQGLjffXIXxioxIbRdQDDgnGctwrjRQ5tgPDhPsgzpf/gvArhPtkwAvibkUIy/xMeSESw31rYlKcvfu8Kab5T77B5kKDPXepomW9Oq4MmyQypEky39+pQZBsUpm2Ne+iREVohXMh8LQ3TB+kj32sUNispwr8LVu7v9de7M9FwOEWGkHK7RKfOSvY65LDq55LQwzUJadwHs1jCayMeYYQf6qrCoCXF+OQlqMHAM5eFCb7sqXFLcK4bxdXPCE7eOoVhb9itk8BB4kD/lUQ5D35ZCrZfgptxbfoKF8k6H0RVbIgeRRE058vYq16akFNA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce25897b-fc26-4bde-621c-08df509684d4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:51.4976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n/RQDRFlYSNVP68OvEWBHlRvmxespeZw457Bo+ZnbMZz6mgJeWZLBagSw5ibzQQ4YDeaJW/ppu1kbri0vn24KA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX6tmzYdoY+e95
 0+XnX3VdsMqvreUquvV/YTOC+vz8DGbOmPAti3qhsjkECOWpt5g+saP3OTjq291pYde4Pn0sQ7w
 szT3W0zNAf9/srZHLEVJMnAWbj1P4x9EEdrg48IvKsXsbOfDgTQs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX3xCL2LWfAXMM
 SKkT5RX7gk6GDJ0Tdx73nSEk8ItldsQOQG/A1VeEe7tJ108mZAE0Pm1prEoyFW/d682q6wBHzVd
 3tCUKHwfcCKcjtQbK8OWuynOlBPIBhEUCqHrT7iGfgJjMD5djIbkVKy21k/Y4uB6Un4FHjvDjMe
 WxDiGfu+N8/l/6Z88nsrtWT9pUpNuVum7hHOEfSHM91+9Tn2/yESApYu4pZV5u0pzVJGAhZtOIP
 69frzFQ0NAehOiacpELD5aZZlleKmBUfsvuEutHTZ5NLd5IVXyteWrnU+Z41pPWwMElX68UoQpg
 VuGmQMmn96jTJ9KvOCIDnoZID1XXd5/5nXz4Uw3g8JFc5nnMLeUaDIanOLbfBi6vRZ4VjxtjJrL
 GhmwzdBDR75cj6VeBAUX8V/RlQGU3FKJeEl1YVaXBBPEgHw1urG0HQRlZAd0GbMHoyHKEkREO/u
 mJqkgJuOXpx/Xe4jY3w==
X-Proofpoint-GUID: aBiS8EFYUNbCQQuHOLKBu96BPNsgIBu1
X-Proofpoint-ORIG-GUID: aBiS8EFYUNbCQQuHOLKBu96BPNsgIBu1
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b104ff2 cx=c_pps
 a=T1Ebi/dL4O4Qy7Yf5tf31Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=Ww8NwTx-x8-eAu1ZIqwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

There are no in-tree users of struct ad7887_platform_data, and the
driver works fine without it. Its only knob, en_dual, selects dual
channel mode, where the AIN1/VREF pin is used as a second input.

Drop the platform data header and default to single channel mode, which
is what the driver does when no platform data is given. The dual
channel code is kept so it can be enabled again should someone need it
and add a firmware property for it.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>

---
As stated in the cover, I'm glad to drop dead code if no one sees value
in keeping it for possible future changes (which are unlikely tbh).
---
 drivers/iio/adc/ad7887.c             | 12 +++++++-----
 include/linux/platform_data/ad7887.h | 21 ---------------------
 2 files changed, 7 insertions(+), 26 deletions(-)

diff --git a/drivers/iio/adc/ad7887.c b/drivers/iio/adc/ad7887.c
index 980e6a303047..1ac8e2ddd44a 100644
--- a/drivers/iio/adc/ad7887.c
+++ b/drivers/iio/adc/ad7887.c
@@ -25,8 +25,6 @@
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
 
-#include <linux/platform_data/ad7887.h>
-
 #define AD7887_REF_DIS		BIT(5)	/* on-chip reference disable */
 #define AD7887_DUAL		BIT(4)	/* dual-channel mode */
 #define AD7887_CH_AIN1		BIT(3)	/* convert on channel 1, DUAL=1 */
@@ -229,7 +227,11 @@ static void ad7887_reg_disable(void *data)
 
 static int ad7887_probe(struct spi_device *spi)
 {
-	const struct ad7887_platform_data *pdata = dev_get_platdata(&spi->dev);
+	/*
+	 * Dual channel mode is not configurable yet. Keep the support around in
+	 * case someone needs it and adds a firmware property for it.
+	 */
+	bool en_dual = false;
 	struct ad7887_state *st;
 	struct iio_dev *indio_dev;
 	uint8_t mode;
@@ -273,7 +275,7 @@ static int ad7887_probe(struct spi_device *spi)
 	mode = AD7887_PM_MODE4;
 	if (st->reg)
 		mode |= AD7887_REF_DIS;
-	if (pdata && pdata->en_dual)
+	if (en_dual)
 		mode |= AD7887_DUAL;
 
 	st->tx_cmd_buf[0] = AD7887_CH_AIN0 | mode;
@@ -285,7 +287,7 @@ static int ad7887_probe(struct spi_device *spi)
 	spi_message_init(&st->msg[AD7887_CH0]);
 	spi_message_add_tail(&st->xfer[0], &st->msg[AD7887_CH0]);
 
-	if (pdata && pdata->en_dual) {
+	if (en_dual) {
 		st->tx_cmd_buf[2] = AD7887_CH_AIN1 | mode;
 
 		st->xfer[1].rx_buf = &st->data[0];
diff --git a/include/linux/platform_data/ad7887.h b/include/linux/platform_data/ad7887.h
deleted file mode 100644
index 9b4dca6ae70b..000000000000
--- a/include/linux/platform_data/ad7887.h
+++ /dev/null
@@ -1,21 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/*
- * AD7887 SPI ADC driver
- *
- * Copyright 2010 Analog Devices Inc.
- */
-#ifndef IIO_ADC_AD7887_H_
-#define IIO_ADC_AD7887_H_
-
-/**
- * struct ad7887_platform_data - AD7887 ADC driver platform data
- * @en_dual: Whether to use dual channel mode. If set to true AIN1 becomes the
- *	second input channel, and Vref is internally connected to Vdd. If set to
- *	false the device is used in single channel mode and AIN1/Vref is used as
- *	VREF input.
- */
-struct ad7887_platform_data {
-	bool en_dual;
-};
-
-#endif /* IIO_ADC_AD7887_H_ */

-- 
2.56.0

