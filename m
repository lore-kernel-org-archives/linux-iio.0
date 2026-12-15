Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334262;
	b=zdnTKBph/3qAsMmKyWYIDcaNPcJgTVVf4W6jraT6CWsYfoOofJAiMVbDSECqT0e5AEr6
	 2hymCIx1e+ojzezh1uQyGgAUbIm3SrmGTkK8CRQD4zZ0ro5bexNvzKp9+cvULAloQWEwb
	 ZeYIY73StuBsbXeG7kGgTa9rbzTIh576vWHyzkb1BKHrKEO5pdhj+mcB6/AdAf93OsjdT
	 py17DGcjoqrMZfk9ZsHjtc5GTCSCEgVA/qq9sX5hSlHKbv0VCnfky/1is9B6Owvfso/re
	 0HSeXFwggHj4Nuu3g20Alpd/WZgpL+Ebd1V+dv5u+XA1YmvBUhx0x1I0boijHTNIVjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334262;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qzvTvxeOQ/YLKjj0SMaetFtkzbLkyHzjPm8eaA8IPRg=;
	b=jzAN3jVfboHi9Ul8neNoKvCt2CZd5wkfhvQjA1lZq0vMeCvsByHeX3mFzG0yKQoEuIXb
	 vm1RjrTKmlG/Cfphem6vBOi9d7pNIjNo6MRs2o64tEk+MjEwbHolK4Q2h3bQIG+Hxa/s4
	 /hRQy3F6aB5oOQkroUb6GIDe77a1MPehpBs9e0z6jFb4Kd1E031qajS9cxLolDjF9CcLP
	 LMWgZYA1MBe0JtnM+9ulaI7PWboOXV5GFrGsJRLKp2gguA2+3lEdXQ8HxDq3ixl2qh8TE
	 oaefKvnc0LpR5L4IaUEomh738kh8XOXWRtogjYfZhwGoaDF3/Sy83vFPeZytl0sUxhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uXHR3eJE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Dg9Q1h37;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA51606A324;
	Tue, 15 Dec 2026 11:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA51606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uXHR3eJE;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Dg9Q1h37
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7qU1U2403678;
	Tue, 15 Dec 2026 06:30:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=qzvTvxeOQ/YLKjj0SMaetFtkzbLkyHzjPm8eaA8IPRg=; b=uXHR3eJ
	EU1m5VTlNII+zLdt2YBWB0GQ7GYmJ7hWAH3X52x+rNY8VDFYH1wSXsdRWvu2Rfyo
	wOTaHyIW4dN3lkZUnd8QLplHM6MP/T1tiaH0Ob+JxkO3CaDdZZHX0EZi8XuHvhgk
	TFWsyVlKOTPVgMtFSY354XRczQ2EKWDWeE9mYqUEn4QFkLN/Y4qQhu3TrgWGFoCK
	4qtgK3vgLugcGKAydHJbsmihIEJd1MT2HFDEmgL+IJnjVZF0GT1XfFHa8qMUwYB/
	rMZitC/5TEmH0g4UrLj1LlONlE5Kodgk1PYa7xoGtQBixCEreroF5+KRVSI+82LN
	CHxK6/33N1urMSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=qzvTv
	xeOQ/YLKjj0SMaetFtkzbLkyHzjPm8eaA8IPRg=; b=Dg9Q1h37l6waSNiWvffOZ
	vrU1zhn10cBADPe9OLTAiF+PO6ZegvCapV7/xHcSvvpJb2Cyq42dscGhxjLL1yvn
	EtXc1yHSmB5mTYO9HZSdIm+CohaTuPSIMRm05VWxLFjpjyYNas7ed21dcQsCV9an
	u9C0cmahL4D/7uyPcrf9ClxmtUasG88gIlX7eTWpcOWndSEGv3Tul68r78kD2RBR
	sWhpKOvUPjdI6uL/rB3r9Ca1/tp5xAhm//s/Lf3HHRjbzxhzbhitgACyj99Eiit7
	SJc5LO6JLBbED+tdAF9dGJzz0w0RXTl0wbneTGSTKxktBT3aAtteJbOes6Xwd9fb
	Q==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013033.outbound.protection.outlook.com [40.93.196.33])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8bdxm-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 06:30:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pvBZjyi7/0yhmaolPUTr0GzIHXGc3ItutEveBZeImKNnmS2inwStB8I30UAMOciNaCU8/id7gA+W6ZhI11SppCUfO9OGcbnhgovohZYXGS/93K1I1cZ9ZEh+VKnUmsf0e8MOypa/ZyqnXxiHwprDpfq9A2iXcYLCiqhND3nWCtLN9apFQWAfGtEbjRMKciiwq1MLS/YNniZLB3hZLEAK4HdoBdvoabqlX36HoRFEmp/KMUT2Ot1gkowWA4+ebSMXSzGJ3oQfaWaEKVUyYc0x3QhvTw9itoSN3CxWV/4GqMqIpwvJVKUCg3fylWe/vytw+WAeNl/eUT86RukqbMH3qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qzvTvxeOQ/YLKjj0SMaetFtkzbLkyHzjPm8eaA8IPRg=;
 b=u4MEDckEyepQkOI7c9KfrITD4f0vbTW7ceOISNlmwZRHS9O7lRc+IbQEKCHuvhWQ8Sz+ZboLnils/sbJKoEjI3racMAAzv1QxjORhEYdIBEdZNezXkMYj1hjz4+e33AqA5v1eKfazA0ascUuiFlbeOeyce1XdBMgmBXjrxw52YLajmVnzuWzcUZ8s3Z0B0h0BRWaDEhGvNxB6hYuH3KHC6d+7euledgoNkR1llIVbL1DTMNUXKbwlPIHsLlPEuaVPVZRfCbqS2c13wOykC3fsP9r7w8UAYWtwVIA+yAQZ+Fm/K8pGxnu5cBHUzZX3JZ64cD3EbaPkIhzatQMM0vNNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BLAPR03MB5491.namprd03.prod.outlook.com (2603:10b6:208:285::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:30:25 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:30:23 +0000
Date: Tue, 15 Dec 2026 11:30:12 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org,
        linux@analog.com, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261215113012.50ff92155b256a65@analog.com>
In-Reply-To: <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0070.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::7) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BLAPR03MB5491:EE_
X-MS-Office365-Filtering-Correlation-Id: 2648535b-6a16-442d-7435-08df5a9ecf07
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261021135927099003|261028144727099003|261022105027099003|261102123227099003|6133799003|4143699003|11063799006|5023799004|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
 430k0wz9WKsvqUgsYQ2VZr4nbeq6DMjuxWY5TIzDEWZdDUfOVTFjuPItd5MFlttLkZUZxAtRYnAOT+frj+7lE5kBpM4WeDiNPiftfjxAd2iLjiccSIEBBPLbAA1VYXGUymsvZg1MiUNWhGzwfGnegXjkec0/3fOW94aMj69ngDw4RE6/S8vbTdVmdBxwBCL4LojBVUzGILfRL4Uo6ck/Ii8TWzPqTSB1MQaCEyWLH39jItI+Q8BT6TDKcn2wzR/p+sRlB7ouBb/pMehQVHDzTSLsTOj10iqI3aKly06T8lMnPNHODyC22G/psJl6SA9zKoiBboeOoF61X1RTkqLkLBSdpxh540fvC3SWMchJUapKu1taTkcKSqACeg4TCd3VUFHTIjcFVNAkYeichvde8BHsCz3O/lpZlpFLH426dbOP0OUJoJNk+fr2In0y39xHvBxOBtnFOBIQ+rLdZP0c123xhYamlHcBv45CZxxHuYCjMq7LTLAEMkotFEIj64If7txahOyvS4RJbEKgpr5h8pkw8BCf+gKJGHkuwKmKuOA8vXMUi2lXrCZoRNl68Se28BGOzda/P5tslx/4NyjqGw0Q6x1rpH3j/H/chAYOcoCsyVaUxGqEsu5BMS1dkLgF8q677uEeWqUVH11NX37MWF3pami9DAOW9/XXoaLrFWk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021135927099003)(261028144727099003)(261022105027099003)(261102123227099003)(6133799003)(4143699003)(11063799006)(5023799004)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?aXo4cUdaK1dub1p1ZVBwQkJnTXFZbVFlV1U2cXFITjQxTGZtRHJacFZ6TC9B?=
 =?utf-8?B?T3doTUlOem9YQ0s0bEhyMUVvTzhHZ2JnczNZOTBrUmNTVG91b2ZNYXNWcDNa?=
 =?utf-8?B?L0dtZnNKeDlSMFIvM3Fkb2JJeXZ3a1hyekxPVEpzT3hYcnNrNnlXL0xVSi92?=
 =?utf-8?B?YXIySjRzQXVVbkpTcUFoV2MrWXFvNmQ1MlRtY2dCaEhrTHR3N2xNRDNYZUxC?=
 =?utf-8?B?S3RjdEl0YnZQVXZjMVVCUzFIZDJRUUhjclcrbWxyRUVJQ0dCS2JGWTluNnZT?=
 =?utf-8?B?cnk2TC9RUXpHZkdjdDVodUprV2lHUjlSWko0V1NlS0hRb3UwTGtUS0hNVnJ4?=
 =?utf-8?B?dGQwM2oycS9hMVJxSGlIQlNpWjNIc1RBRFVqUlBPSjhoMG5sMUVBYnB1c2U3?=
 =?utf-8?B?c1lQMHBGSFhQRlVjMU13dXBxbERYc1ZLZnBTOFFLdjA2MXRaM2xPV0ZBOUwx?=
 =?utf-8?B?cDJWTnlhMVJ3L3FTTDdVUzVkSFNUclV0YlVMV1ZFWld6SklKZHZ1NWVLSEky?=
 =?utf-8?B?VnovSzFVUENUc1RYTGhHRHNTVXdQZnRrd2R4U1Z0WmRJMG1vZXN5Y2VRdTZB?=
 =?utf-8?B?dm1TclVYZVFKcnRDd0tFWE5zOFp6TnJvSXNkWW1wditaWmwwNWMybG4zOFdp?=
 =?utf-8?B?S3doMHdtM2JOQitJZDErdEUvTWdrMU56RlVLbTQvYVFZK3dReHd5SGtXM211?=
 =?utf-8?B?c2JsMjdZMUgvMEpHcjlaVDdxYnVMTGRjbUQ1elltVXRDaVRYSzlRNkYvZGZM?=
 =?utf-8?B?bVBzSW9jZVovQVI5ZGZtSGtscGVrM2hpMFRrK1pSMnlhRWFKRFlXcEtoYTlG?=
 =?utf-8?B?YWVPZVZZeHlIbDlEYWIxY1ZKZmJJa2ovWGRKNExxNjZWVTVJQXBCQmxVZzgy?=
 =?utf-8?B?YW9aOHdmWTBKUi9pYndQdGkyanI2MWtXQm4zVWNOQ3dENEk2c0pUSzdQODl6?=
 =?utf-8?B?RmROM0J6Z2tvQTlENXBsM3U4eFN6Wm5XT2RQNURpU0JpbFZMVStPanhobzZZ?=
 =?utf-8?B?RDVXbnVGY3FlS3pSM1AxU2tyS2g0WHRiUFJyY2pKdFA5QlVyUVRuM01QRmRx?=
 =?utf-8?B?cHlUVkcrMWRrS3R6bEJ2akxTU0xXV0lIWnJKMzc5ZDNVTUxUZW5qR09Vcmdz?=
 =?utf-8?B?WGVMUXlpaVZPaml2L1VSZ3JsL2VDREdIbWxQYUtHZ2NCektvRUVvYUgwT0Za?=
 =?utf-8?B?b010d1owSUZ2WWVFZjBUalFGNU1BTVdJWUJYOE12MExJbDVSYllnZTNod3JD?=
 =?utf-8?B?SUpLR3pHS2FuY1FqTXVHU0t3UCt5TnpMeVVqZTJYNGFnZmFaRXRNaFVoTVpW?=
 =?utf-8?B?VWFEK1hickJGRFpqakxtN2R0WDhoREk2RG83Q0VCZ0N1NTF2QWJ5SXpQQ3ky?=
 =?utf-8?B?U3R4a2wyMTFSZitoWDZQZGJGQ21JaXJiQWt3NkI2cXNkYzU4WjV5ZEl3R2RK?=
 =?utf-8?B?OHF4U1dzOWNVZU4xTSsxTVN4N1dYdnhmVWF1c1YrZ1V3MU9nd2JvRzFadVRu?=
 =?utf-8?B?c25qd0VReXdRbEZEMi9Ba0dSNTdPVXg0ejhzR28rYitPNFd0SDBJditEQjAw?=
 =?utf-8?B?aG8yMjRqd3VId0pLSFkxREF5ZWpHN2NnNGlxbmFLVDBXd3ZEWnFFd3V6THVQ?=
 =?utf-8?B?Qy9oS2RaL0E5OGNiTXUvME0wemJINVpwT0pvejl4eTdTYlVrKy9McTZrSmsy?=
 =?utf-8?B?ZGpNOWlncXdLb3NtM0ZoZEZNblhTeWdtOHd4RTN5aVNwLzVyZlBBdVJYcWUr?=
 =?utf-8?B?eG9TSndyNTJQR1VjS3NiUmVKZk5vTFJmRjI3UHRmVVE5bGRjZ2E0NGUzeWph?=
 =?utf-8?B?Y0ZvVTVXQXhHMTlHRGxnRWREU1N4a1JvZktNVXdvb20rY1dpN2JyNkRWZU5h?=
 =?utf-8?B?aW1QSXkxSU1ma1VxUU5WbTl5eFFxZXR5dHErc3F6aENDSEZia09ZVU5UWWND?=
 =?utf-8?B?d3M3MThNR0pzS0NtNnVncHdYaHArSmNiZUc4ZzdFdFJTZHdudTdUa2NJTGNu?=
 =?utf-8?B?RHBOMEdUV3BMdno3S2M1bkhRM0Y1ZDZraHY1SEtFNWFBY0IxVFJsTEZtUXUw?=
 =?utf-8?B?V2RnSzRyeG44Y3kxeC8vV0UyM2VvdElJQ2UzK3AvcWZRS3V4Ry9aNjRKN0pL?=
 =?utf-8?B?SDB4TnNtMTgzUmw1R3RMMXpvSE5iTW9uWk5OdjNJcVhkUmYvUnBSSTNUUXRz?=
 =?utf-8?B?N3QvSk9UalMxK1MvT1RENUJXN0IzNHN1T0ZXZGpqRWtaR01DdDJXZXNmQm41?=
 =?utf-8?B?bDQyNnJTMllScDBpSGNNc2F3Y0diUXh4ei9leTJ3UXJRaGRzU2NOSkMzNzJo?=
 =?utf-8?B?d3ZrVHY3S0Jad212bmtZcmgwUGJCMEt0d1lBaGhEQmVZTzhPb2sxUT09?=
X-Exchange-RoutingPolicyChecked:
	Y0d57AwGjHqtxDMky2zhHZbZ0gdOzFL/QuFDsm3CpyN4NjhnJk6lwG2rfpPuZBpE+4JJti89vwWwUtdKC4Oh4DkuEkxa099ulo5o404jyJEn8Uc0VqJkK4RRl/TwR4Zl59jFg1rxWH1MkqkS9pixASqaI+R83YtM9J451EIzMefTe2UniXtRzmefJ/MXOj+Yj3EZ007liuCND9Sl0tTOHNznitv0jl1IYOH/WUbto+qhQBZlf/CFBhKUsZg2GtV111lAXqqiXO7gAOEdNP+nMY8gRZD3+8J2RovwyoKIvT0jqSKjLeXzHHiqlO6LDg69mrrZCXNgQhGKrLuqtGFjSg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2648535b-6a16-442d-7435-08df5a9ecf07
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:30:23.7567
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pB8Zd4NbxG5AupOLvHOOjS82lq+uR71vskNt1hmU/ScaMRBhJc3jV/ZCvhWWIpgi4NCuEwy9Ko7jQehqpXiYXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5491
X-Proofpoint-ORIG-GUID: tppITwbebMAGOLvBntZ-CWx2Go7Qj_V9
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b2124d6 cx=c_pps
 a=uZgmHucj+isDzLb5E5/Wlw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=GMjre2tohiyKAG4a_GQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX3CYIBOLLpcfC
 1vKqVjT+2c4TGxpSoaUFj3Zj+vuqIN+5WGJpW5DqzWdllOVOMMxcseo/+A0KwiiCnCxoQ/JrL0z
 jvrvwjnxeu6F/FRWsutK8fLd0BPKanaao3VvYYEmx981Lk646rfnsupmE9Ae2PvLflJNQCeqWCh
 cHW8Pjq9jThNkEk8m0UXIaS4ZRJ+Xf1/Z2FCLXfLyFt4jHan3HVSA6gcRBkT4KMucyGm34V1VH6
 ZLOSfeNRtamHB1Z5WyPQPFHQ1b/kCbrfZP4nIfq/Hk/7q9TVurzibaQtz1P2+534keUDxYrUAdW
 1AMY5Jm0XTrg8dbxUHGFLX9B4eKU8sFfZsRbApxIwFrteQbEsUJsNUfBtFtsJubjUK1XyCRsGHR
 D+RWwLfUgnwsqjTj+7ckde68hjmnFIR4l7d55bjPWtYvhahSwIHWauCbRfPTezSe5w8sawdite7
 74JvPM+cEyPxv9bRGBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXyClPGaR+IvKe
 0l9IV03AKU4/BjHtzvRUH6hVMHGYOmv5gdWycjYrmR2VHSe5Yi66cmeWeB4/R1ZonQQgWZGX8b3
 F6BlzqZ66sq47SX8gkKvJUiw++dZExq0kMRfPSVC+hetJDQH6LPo
X-Proofpoint-GUID: tppITwbebMAGOLvBntZ-CWx2Go7Qj_V9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150045

On Tue, 15 Dec 2026 09:46:20 +0000, Rodrigo Alencar wrote:
> On 14/12/26 18:31, Nuno Sá wrote:
> > On Mon, 07 Dec 2026 20:07:14 -0600, Rodrigo Alencar via B4 Relay wrote:
> > > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > >
> > > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > > wideband microwave upconverter.
>
> ...
>
> > > +static const struct iio_enum admv1355_if_band_enum = {
> > > +	.items = admv1355_bands,
> > > +	.num_items = ARRAY_SIZE(admv1355_bands),
> > > +	.get = admv1355_get_if_band,
> > > +	.set = admv1355_set_if_band,
> > > +};
> > 
> > I think Jonathan already mentioned this. IIUC, input mode is DT. So
> > maybe lets not expose an interface if we can't handle it.
>
> Yes, IF channels are not exposed, setting num_channels in probe makes
> sure of that.
>
> ...
>
> > > +static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
> > > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > > +	{ }
> > > +};
> > > +
> > > +static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
> > > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > > +	{ }
> > > +};
> > > +
> > > +static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
> > > +	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > > +	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > > +	{ }
> > > +};
> > > +
> > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > +	{
> > > +		.name = "calibphase",
> > 
> > We already have calibbias and caliboffset so maybe this can be supported
> > though the "usual" mechanics? I can see Jonathan wanting at least a
> > second user of it though...
>
> admv1013 also has a calibphase attr, but in a differential channel.
> Then, maybe I could have it documented under:
>
> 	Documentation/ABI/testing/sysfs-bus-iio-frequency

Also meant that maybe it's time to move it to a normal channel attr
mask. Up to Jonathan though.

>  
> > > +		.shared = IIO_SEPARATE,
> > > +		.read = admv1355_read_calibphase,
> > > +		.write = admv1355_write_calibphase,
> > > +	},
> > > +	{ }
> > > +};
> > > +
> > > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > > +	.type = IIO_ALTVOLTAGE,						\
> > > +	.indexed = 1,							\
> > > +	.modified = 1,							\
> > > +	.channel = 0,							\
> > > +	.channel2 = _mod,						\
> > > +	.address = _idx,						\
> > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > > +}
> > 
> > So with this parent relationship we have:
> > 
> > in_altvoltage0 and in_altvoltage0_i|q? If so what does the .parent adds
> > when compared to just defining the channels to be on the same index
> > (being one modified and the others not). Genuine question as I still
> > need to get myself up to speed on the parent work you did and what I
> > mention (yes, it's an hack) is what I have been doing to express the
> > same ABI.
>
> Well, a channel that has a parent can be considered a non-physical sub-channel,
> so they influence its parent channel in different ways (e.g. composition,
> mode or profile related). in_altvoltage0_i|q are separate channels on their
> own, but not exposed externally in the part. Indeed, the modifier with the same index
> helps to create a relation between them. Adding a parent makes that explicit.
> The existance of parent attr may assist userspace tools to create a
> hierarchical/tree representation of the composed channels. The real result is
> ABI reuse, where a sub-channel attribute would influence the parent channel
> behavior.

I see!

>
> > 
> > > +
> > > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > > +	.type = IIO_ALTVOLTAGE,						\
> > > +	.indexed = 1,							\
> > > +	.modified = 1,							\
> > > +	.channel = 1,							\
> > > +	.channel2 = _mod,						\
> > > +	.address = _idx,						\
> > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > > +}
> > > +
> > > +static const struct iio_chan_spec admv1355_channels[] = {
> > > +	[ADMV1355_CHAN_RF] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.output = 1,
> > > +		.channel = 0,
> > > +		.address = ADMV1355_CHAN_RF,
> > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > > +		.ext_info = admv1355_rf_ext_info,
> > > +	},
> > > +	[ADMV1355_CHAN_LO] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.channel = 0,
> > > +		.address = ADMV1355_CHAN_LO,
> > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > > +		.ext_info = admv1355_lo_ext_info,
> > > +	},
> > > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.channel = 1,
> > > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > > +		.ext_info = admv1355_if_complex_ext_info,
> > > +	},
> > > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > > +};
>
> ...
>
> > > +
> > > +static int admv1355_write_lo_rate(struct admv1355_state *st, s64 rate)
> > > +{
> > > +	int ret;
> > > +
> > > +	if (rate < 0 || !admv1355_lo_rate_valid(rate))
> > > +		return -EINVAL;
> > > +
> > > +	guard(mutex)(&st->lock);
> > > +
> > > +	/* With an LO input clock, the frequency follows its rate */
> > > +	if (st->lo_clk)
> > > +		return -EBUSY;
> > 
> > Is this also something we know during probe no? So maybe we can just
> > tweak the mask and don't expose it at all.
>
> the read operation is still exposed, so the attr would not go away.

ack!

- Nuno Sá

>
> > > +
> > > +	ret = admv1355_set_lo_filters(st, rate);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	st->lo_rate = rate;
> > > +
> > > +	return 0;
> > > +}
> > 
> > ...
> > 
> > > +
> > > +static int admv1355_probe(struct spi_device *spi)
> > > +{
> > > +	struct device *dev = &spi->dev;
> > > +	struct admv1355_state *st;
> > > +	struct iio_dev *indio_dev;
> > > +	unsigned long rate;
> > > +	struct clk *clk;
> > > +	int ret;
> > > +
> > > +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> > > +	if (!indio_dev)
> > > +		return -ENOMEM;
> > > +
> > > +	st = iio_priv(indio_dev);
> > > +	st->spi = spi;
> > > +	st->half_duplex = spi->mode & SPI_3WIRE ||
> > > +			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
> > > +
> > > +	ret = admv1355_get_chip_addr(st);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	ret = admv1355_get_input_mode(st);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	ret = devm_mutex_init(dev, &st->lock);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	st->regmap = devm_regmap_init(dev, NULL, st, &admv1355_regmap_config);
> > > +	if (IS_ERR(st->regmap))
> > > +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> > > +				     "failed to init regmap\n");
> > > +
> > > +	/* All logic inputs must stay low until the supplies are stable */
> > > +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> > > +	if (IS_ERR(st->reset_gpio))
> > > +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> > > +				     "failed to get reset GPIO\n");
> > > +
> > 
> > If nothing changed, reset has been the preferred way for the above.
> > 
> > > +	st->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> > > +	if (IS_ERR(st->enable_gpio))
> > > +		return dev_err_probe(dev, PTR_ERR(st->enable_gpio),
> > > +				     "failed to get enable GPIO\n");
> > > +
> > > +	ret = devm_regulator_bulk_get_enable(dev,
> > > +					     ARRAY_SIZE(admv1355_supply_names),
> > > +					     admv1355_supply_names);
> > > +	if (ret)
> > > +		return dev_err_probe(dev, ret, "failed to enable regulators\n");
> > > +
> > > +	ret = devm_add_action_or_reset(dev, admv1355_power_off, st);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	clk = devm_clk_get_optional_enabled(dev, "lo-input");
> > > +	if (IS_ERR(clk))
> > > +		return dev_err_probe(dev, PTR_ERR(clk),
> > > +				     "failed to get LO input clock\n");
> > > +
> > > +	if (clk) {
> > > +		/* The LO input rates do not fit in an unsigned long */
> > > +		if (!IS_ENABLED(CONFIG_64BIT))
> > > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > > +					     "LO input clock not supported on 32-bit platforms\n");
> > 
> > The above is really annoying. Not sure if the clock folks have any
> > intention of having it fixed (We already proposed options in the past
> > with no feedback). Anyways, we could just make it config dependency. I
> > understand 64bit is only needed if the above clock is used but the above
> > is also not neat.
> > 
> > Bah, up to you.
> > 
> > - Nuno Sá
>
> I agree. Not much to say here. The result from the above is that 32-bit systems
> can still include this driver, which is desirable for my testings.
>
> > > +
> > > +		rate = clk_get_rate(clk);
> > > +		if (!admv1355_lo_rate_valid(rate))
> > > +			return dev_err_probe(dev, -EINVAL,
> > > +					     "LO input rate %lu Hz out of range\n",
> > > +					     rate);
> > > +
> > > +		st->lo_rate = rate;
> > > +		st->lo_clk = true;
> > > +	}
> > > +
> > > +	/* Release reset, then wait for the digital logic to settle (t3) */
> > > +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> > > +	fsleep(1);
> > > +
> > > +	ret = admv1355_setup(st);
> > > +	if (ret)
> > > +		return dev_err_probe(dev, ret, "failed to set up device\n");
> > > +
> > > +	/* The RF circuits are enabled only after the initialization (t16) */
> > > +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> > > +
> > > +	if (clk) {
> > > +		st->nb.notifier_call = admv1355_lo_clk_notifier;
> > > +		ret = devm_clk_notifier_register(dev, clk, &st->nb);
> > > +		if (ret)
> > > +			return dev_err_probe(dev, ret,
> > > +					     "failed to register clock notifier\n");
> > > +	}
> > > +
> > > +	indio_dev->name = "admv1355";
> > > +	indio_dev->info = &admv1355_info;
> > > +	indio_dev->channels = admv1355_channels;
> > > +	/* The baseband input bypasses the IF signal chain */
> > > +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> > > +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;
>
> here, IF channels are ignored for when input mode is baseband.
>
> > > +	else
> > > +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> > > +
> > > +	return devm_iio_device_register(dev, indio_dev);
> > > +}
>
> Thanks for review. I would also appreciate comments on the custom ABI!
>
> -- 
> Kind regards,
>
> Rodrigo Alencar

