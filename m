Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422528;
	b=xXEO+kvrKKNmAKTQKh3hI11ElqCpe7TFc4rjrmLz5em+AQrp+arZnBgo4Zfh0mAPAa18
	 gKO8NkpRcxyNaEtLTe8AQuwb2xRsrtAMpwwT0wftWZfVMAOWUsw27E+8w/c/NCeLYCSUP
	 izf22Tu+UrlNq18hdWLyxyf1+RryQuTVNfVnAWBW4xjM67RL8T+aeslRQIxTtEnQ7IAFl
	 CrYU87VB/GNR5pO3SnqBasGGT9o/kYjRQkL2OnpxFaq0Uz9CxVvWyk5EKhpwdXQ/ddEwV
	 KoSyF5fXaxihcSm6OTadHixuBycRj0UGcZ+GWjOMCGzMc0xl+E7l2ykG4VDvJfbzL1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422528;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VBzhl49eX77lKbEJUgjg4pcJVsgEBGR9uVjxJ31zoc0=;
	b=GPyPZXLphFrWCF/Ea6/r69pGtngLbwCLPlgyEseTJtX31sYyw4l/oF5SJD0F4dfoVfzS
	 zftVWznKL3LuwkQzIhBiBY3myNAE99LluC2IQtx540xkn1VjkmoeP5sBR8kFZk28cU2wU
	 BrxVDHeC4V8/sNeAOLUR4Ondkt+YZF9VFiQjdW3DRLFmC8+gNlICGCfuy1Rj02gcH7E3R
	 HVRxlavARW8oV0fbDmxDNPa35T/3md33yDDs0zYvJZJJ1eSM+/Vb6M1neb1JPYESmbf1K
	 Cecsh0uywpZJ0ng/NvZmJcbSRTGsoowWZkjut6Ow4m5DdO+Xb7WJxgSsLUxMywMNhfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nVCJHGX8;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Tgw3PTfj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8225D606A31D;
	Wed, 16 Dec 2026 12:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8225D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nVCJHGX8;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Tgw3PTfj
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBeeeg3453552;
	Wed, 16 Dec 2026 07:01:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=VBzhl49eX77lKbEJ
	Ugjg4pcJVsgEBGR9uVjxJ31zoc0=; b=nVCJHGX8UT9gc77qNTNO7LvRCs/K7da5
	k3YwF3od24WvhCraTP/gerkSiR2HNGpqUtCpHqCdmy/8dF1IArOxVLKXX1FpnGPT
	vRHWRo1idrwOx1RdZcuPIGg37Ttyeg9SAUHAsGD2JcSmJdX5qJiAiaoLIeOlxWb3
	xbMri1IFKkt/vKHSk0CmnOkwrtNdKPPb4v2Tb7yM0auupflACX2uu7hJF1m0VpQ7
	gWpwSZCm4jnR6cHxqRlXADHVPp+O5xVPud6y9B3YvVY2o3swbP3J6sQAbkrR3u9q
	T7z6nMXm5s+JUJy96S+8U6G8bSCLnswLzoi6vCgKrE7zr+7TQxyxVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=VBzhl49eX77lKbEJUgjg4pcJVsg
	EBGR9uVjxJ31zoc0=; b=Tgw3PTfjVpnC2lE6AsGIEv605CQelkOX+64PVO+byx5
	XCnrtWvYcap6vYBam+8A5PnHFYWB1883NyG3rDFTO0XJBEC6wK87Tn++RJ3M8fih
	gH/KcyQ0LjdFvIjcFLibq9+2IlfMPgVvSdiF77IWw7i35LO0/OicDiV/8Upr7XVY
	hHanM6mRA5z/KRCb8u31ay/iO759bPHDHEr1CYsqhNbMj0v3P5WrBfnbYBJ07ggf
	j3J+O/44FF9B/LHiGnKxD9J3eOsNswgr21xli5pIyzeocF4WfZX8B/lLirrvqlQR
	0NkZb++U0SiU7No4D4poFmaiIflHqrdlPDZ0/7x6yUg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011050.outbound.protection.outlook.com [52.101.57.50])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaxp4mkv-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCJ+opeh0AeGPe1M4PwNVs3mqfX4n4w2Rw+FRrGdooi/me8Xg4Ja8gMWNrJ0R12Z7t9QcthsNPcmZVEXJf3IccOZZ5ngHouE7ZtZAodFV9Ism3ab3M9pCUWl1ViVYBkK42ovRhtZNLewnvlmhdk+BDZw18iLE8gRdI6tEFpKUPioLqeg0X2kpABV6rM1mMXu5sLbxOBibOOvX68ti75/cdRJhgWSHQth/+iWBrz6LQq7IhZFm68+FkSKvOFcUaqaTp6csy1/KOJxS4d9cbdY09PbU1nvM6blq6j0yp4/82gHQ8SFzMkO7Thid+pwNSAo3bN2GdLBFVGu0Ud4/gFWXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VBzhl49eX77lKbEJUgjg4pcJVsgEBGR9uVjxJ31zoc0=;
 b=tJjcR2kPg9z7LgAI4ozUu8VI7ue8flRNhDTLXM3Aiu6vLFJ1AZXsstdDn/2MJusgC9Nmi6wueevJLTxIobancr2OAqNNbh4Jibhmwm9wK5wCeQ+ZkxKXIwHjr6nav+8uKIkyucHIJjCZ97zwKbu0K75igZ6By8zwyosPSDjANANL6h/xGd+uaOBI0fF395Kp6gInwfLMcNrn7vLyzjCbbS6AXzFDsaclLwZ8RICf+fieu+Nxz/+fGqaBNUUAz4YIZBZ8qinM2vn4u6jd6vGS4/X4RlL/rVBsLM0eABDrPejKmIoPJhrbHRxjumMVOyLzSvTCqwgxBUax3ofH0YC2Qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:01:56 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:01:56 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Date: Wed, 16 Dec 2026 12:01:43 +0000
Message-Id: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=2537;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=Gw9IqVFLEDwqHYTCezyMYo2zMpz7veIACdF4l0vDxRA=;
 b=4XJu2lz17JZXUhiKdUOfNRjl4WdfJBlB8KFLEkkrzJQgJnpMp481JKeWn2XGQk1Jom0E3Z6m1
 kGNzJnYnkEFCajXSyE7clmBL9kAx87Bz7eL2ftOheEvd2TvN4dApld6
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: ZR1PEPF0000F7C1.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::714) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7ac5efb1-11d8-4914-4313-08df5b6c615a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|18002099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
 +I572fV/fN9BJgfEzoMvvl1OFXN5yCuI9sPlh2SG9GFqTu6PEkJ2Hq6c8PvTVQvXBnckHNdjD6Sitz1OD+gnVgwBCZ/sbhw0mDPNdXPz55gpXBqPGw4sST0C19vbVXBi6q0c/Es0ET1q78pbjQDsvlZG6wBNXhkwBtdyVsLNSo+zie4xy5TPy7iBJDISFYlQboFl1pb7vLhjuz3eSlbQob4tPknd2HD8c/YLQHQWRT1Tx+9TxgSBPlgsbXFtrZMPBsDE3aId8L56aFWCOMQ0apaaNwVzVNCQNxP7e45OBe4d80YyoSTVagLBfLh6lGfe9ZMMGnXT2Fiyx/y/Zet6R1tr8ELqHc2U0D3hLOVvtTbldgSJuyi55Wivrh0PmTCPHf9ZSw3tFzPvZzO9+Fip1fDq4LlfXOGDGYbJW80IX3+eImYFx20ogpPKQzHNsqFHIDaEgfpSsBuwW9msgGhiQP5A1npiF58S6G5CeLQ4UDGo/ko5b7Xyl42MFd/QbTIBLq1z5LeGg9irf2dPgJaT6UTwpuHfI+hn1WwmebUaMReGvhd9MKseFYPufA2ubdcZchalGk15nbFOiu2Slx7lG1FNtuVkSbDA1qG5K6SU2U0Hq7BkxsNBKIloXxzekL7F
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Wi9STGhEcXZrdmhsQzBHaVBqUGlvMzRyL0wwMUdsVDNHQ3dHZ25TZVpDWHZo?=
 =?utf-8?B?MDNhempVOVZ5VUlDOVdWTndlR1AzZm4wY01vVVV5ZG1iUzFWbVlCTnVkSlZz?=
 =?utf-8?B?UW4xZHY4UzZML3VoOE9haE9TTnJ6Q01KNU93YzhNcGRtcnhwOFZUdE9ydktS?=
 =?utf-8?B?NWkrcm1xYnd3dFpSSHVteUp2bXYyOHNwTUtyb2g3YlpLdXZRaU5Ub0tGZjMv?=
 =?utf-8?B?RWlMNXUrNjNTZ3pia0x1Z3crMm12cGd1Y2VhZ3hxd1FTb0ZOWmQwbEF6aVVO?=
 =?utf-8?B?N0twNGdxcnhha2tKLzBkQ2xFZUtUbk9RUnJTQTF4OGM1cUZVTkxxZmR1M3lv?=
 =?utf-8?B?clZFRG5VaXNNR3ZDTzdTOCtOMjdsWlFOV284eE53dVlOaXgwdDE5M0VUb3Ar?=
 =?utf-8?B?ZUNBSlRxbldZT0YvTnJZR0c3SU0yTW9ZczVSMDBpV21nZW1oQTI1WWVQOUVC?=
 =?utf-8?B?M1krSllZYkdCem9aaDVtSjJ3MTN6OUtFZktIbkVxZHdOYjZEZnFBZzV2SlJR?=
 =?utf-8?B?ekJVRkx4YStUYzlZZzRiVEFmWGxYZ2xuRnNHS0lFZGpjTDY5QzVWcUhOMXRm?=
 =?utf-8?B?NTVQaUFzbkxQQ2NPUGxvcUp3UWloSHJBTWQ5Tjkvb1o0em1ERnNVb0FyU0Y2?=
 =?utf-8?B?TzZ4bU9Dc1N4SkFtOGYxZ3BvbEI5SzQzRzkyMnpLRDI4WGI3eEFPcnZGWVpa?=
 =?utf-8?B?VFJvUEVKb0lDZjVhQ1U3OXpoK0U4dEY4V0JwaWF6Sko2VXh5ZUswZ0F6WDlm?=
 =?utf-8?B?SncxY2Z4TWFKbk1sQTdxS0I0MlJYZjlqZkVUODBEQmJXWXNiTk84VVVsemZK?=
 =?utf-8?B?dTJZY2huQWs1RDd2SGk4YXc4Ykxtb0FCcnUwSzhnc3VCRVg0Z3M2aUpvaTVN?=
 =?utf-8?B?Z2JWWTBHYnY4TnBqcXFHVVVFVk9BYjVDZ1Y5dnZTQWlKcWthdjV5cG5TUU1x?=
 =?utf-8?B?VTBENVBGT0N3NnpOSjl3czFkYm9qNTVIZStvNWFkQUt3VEVySVlkQXRLNURx?=
 =?utf-8?B?N0lubkdtUHFLRnJTZVJuMXdsWk9TRGJ0VmdMdVRPNE9ZV1pRY0xLYzJmMmEv?=
 =?utf-8?B?dmNRblpxeHJlWEN4RlRBWU5aVWE2TmlFS2N1NzhWR0pmcEp6dWtldm1rblVs?=
 =?utf-8?B?VnRFQXFRcFZVSW1Dd2NlT0d2Sng2M2xLbHBpVUpJcjBJaktiNW9ZakwzRERt?=
 =?utf-8?B?a0NxdTJOcGplU3ZrOUJpem5BNWhDWDFpS3pTRjZUaUZMKzlxdFBsS2NBNjNx?=
 =?utf-8?B?L05IdTUzWmRzTnhBZG1RakZIWndmNUtkQXZnOFJxZjlaMFVmMGprQmcyM0dO?=
 =?utf-8?B?Z3BsU2pzQ0RxdWtqQkQvRXdQRlB5bktwM3lxQ1pSREtWNWN6WC9HR25hSm5Q?=
 =?utf-8?B?ZW92VDlPMFZzaVgwMVdFQ0RFWUlrUzJOdjM3ZzlGZVlsVnVrZHc4ZEwzRGc1?=
 =?utf-8?B?MFZKWW5xZkhhYmd1d3M3T2pZZHR4a1NNT0ZkYWRwWlA5Nlo0bi9nR2Zaa2tH?=
 =?utf-8?B?RU1MU1h2WGkxOU5TNm0wRm5HTEZyanByazJ0UjFndzdJTnhBQXhHZDk0M2xL?=
 =?utf-8?B?WGkwUFEzZjhDNGtCcUhBZjNWbEZkRVlsNTJkUzBMKzdWcE51cWZPQ2VtT2Ro?=
 =?utf-8?B?TmdVT0x6K2lmY2hLcDF1UHVvTFJHVkpNcFg4OVJPZlZZTDN2MDNQU015SVk4?=
 =?utf-8?B?QzFkZGZzNnJHcW44R04yWGVJMTQzaGNGd283K2hPbVlEYURIZ2pGY2JQZndN?=
 =?utf-8?B?V3RDckMxMXBBb1dwblRrY0Z0U2t2UllLbkxOWG1GUm1obFFGdmY5b0YzK3dT?=
 =?utf-8?B?ZURpTDFjdDJkbFpoTEMwWWdlcHpZdU9TYjk0SEFVbHBjRDlhR25Gc21MaHND?=
 =?utf-8?B?VGpXdnVEaEs0eWlzTW5UTFd5Z2dLS0xNMVlhenB1b1ZERmpaL2RNMjNlYlRZ?=
 =?utf-8?B?UWJXc0FkakdXTlQ5ZzI4V3VucE1hUjhGZEhNSHJSaWRIdWdKQ2VkajdDa1dm?=
 =?utf-8?B?NlN0ZFNMWitlMWVZY0xCLzJLcXpndEdWNk9tUnRPNmhBbWxyZGtNb3pZTEw1?=
 =?utf-8?B?aUc0c2NGYVdPWVVYa3QrdkdIRjY1VnpSVFdsSGpvV3BZeUhReU5iMkVLaWhH?=
 =?utf-8?B?SllOcGZBd0srdThob0NMV3RkVVRCeFU1b1dwNlg5NUlFN1lvR1dEbGRva1hW?=
 =?utf-8?B?Rms2bmxIRGlUbFZsVHZDMVRzbXpJazNqN1U1RkJqU0o0VHJON3lsN2RJQjRi?=
 =?utf-8?B?ZHlWeUJVU20xOHNJWTVCNFE2TkRkRTJLN0RuSTVyQVhkTDg3UytrWG50a1dD?=
 =?utf-8?B?aTBEZWoyQUduT1pIQUJlTE0wTmFudkowK09jS0VlZDE2MDZtNDRUQT09?=
X-Exchange-RoutingPolicyChecked:
	nw4Cw/CpNWEx5o6rOAKJr0hSDC1N1ueIMwmGlOUfCQZDUIz95Szg6YfhVelF+qibjFxTBtki8nuwXLmDkNr9kO3mevsbtBcDGVHbUgE7qOUH3Kg/ZoKXUuhFSMfVW/X54/vJqej3qacJrbTWgtM1BJ+ED+ZEKdyFwG3kLASTmKe4d2XgEbetFFbKw8hipAPiZdZ9kVZsZAjYb525NzjTPDP1ejzURDpfQyplKycRKSF10QYc2RFA5cmYnWrJfZf3Kl+iCVd4DoxNeupNf3vgiSE0rRPLaFBsjD0NczrOEQw+KYEbEB5FWU4fRRxfdaStMhgj9XBwCaYXlq0lVRIdgQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ac5efb1-11d8-4914-4313-08df5b6c615a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:01:55.9483
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8yZSKkoNd7+5LuhCyPJbSEulGU/AlzVE3ocQjEflSCPcS412i/HwznH+C6z0HUMET820hPosbSwNPX0r0qP5QA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxyK9Gxw5MqFo
 T8Gnxv5/KG1pDlfkrg3NLZSCkgFXtfI6oYNMwYpIrQJON/EgjAWQ3iuIuFr7nN/aE6CNys3095Y
 8BqGsv6E07S72LTgR1faM/BvDpgubrsEGPE7MsEcSv7qusswIb4z
X-Proofpoint-ORIG-GUID: YxT1PkiO59gseh1k73AGQ1u-rjGSSIfK
X-Proofpoint-GUID: YxT1PkiO59gseh1k73AGQ1u-rjGSSIfK
X-Authority-Analysis: v=2.4 cv=KMnPn1Fo c=1 sm=1 tr=0 ts=6b227db6 cx=c_pps
 a=l+Dg58WJtlZLJwH7BKFLvw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=bC-a23v3AAAA:8 a=gAnH3GRIAAAA:8 a=Y1hQafni-DQv5zyxB8MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX3jeHpmT6Hq6w
 7EA8Tn2ZeJHl51CFe1lb4KRyf1gi6cQDKi2LKAiSQspfligt8O5KYgH5PCtu73/7e4Uv1PfGYre
 2mSIQLZYghMgTwr+cZO8P7yVaAAtKIgGcIQ6vNT62eY2TVk/4MDshMEUz+gpi3clBMLvxt00T5w
 tbh5cDhieqERNfDPW49v9sexcBIHJkuFJSaV6SpMMcmZnj7dcXF2EClOUkJB9a+pCGG8G7juyEv
 gQUnmHKt1jBd6bp36oFJ9oWQ/EmVa2BKb/jRYmeVs/3tJM7/xAs9edd4NNdJpEUIFA9pcsUDp7/
 yPs8iOLOk5vYpgBlWgOyVchGiPwrd2IWWQMk4sZ6ST4eB6kUlp0MSpucdjAjJJj/DbzFhFbfmAz
 lAaofYp7A2KFYfySXTisKhDE8oXi+SJfihjdr5VMguja3z4TzmPkhkSplHmBcvpaYPsaY8dZfh4
 OVPu5nIZ6GhHJyxQm1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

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

