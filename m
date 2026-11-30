Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060307;
	b=UzdvBkwyb++ZxxbnzVhJWTLppq7GDNbNHVwp1BI2soXB/MwUk8PuTJk5b8ah8iweWm0p
	 HFU9uM+mP5OWcYYP6vJmf2oBsgHw888hxmRTZ0X4VcnNxAKB+OdLFiSpUrned+MQYRcRp
	 +BzIh5JwJ/R++VjtvS08rM2SFGXt23bzIw41aZb1SmxB1ZyI0RRonZb4SDOD34EOSYiaV
	 76296NOHMAD76ad3Y6dtE3ap3fK2TBsPBP5PFK2Dt6KO1oYsg+/+wVpyg++K5EoUaztVw
	 /UUh0cKM9r1/XW8Wo2bC8U0c/cj0xQYqrYtqGZ7KL/W7V140s9Ni2OpitUoNNnTQjeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060307;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GeBpFszmNPdvU0Yb9ptx6QHVs6Ag9/ymt2eyZ6338Ms=;
	b=WWi0Cm8qkUMCpMF/CHstHXNUKFTmNoZjFGCa3UNsXB9tE/z4JPoZFMkCWVcoiW7otByH
	 XQ5c11ea28iETpxiNA1xeKlz8QKWFT9yQUWuPM6nwuprALxhRjiHg0Z8UF4ciPO1NhtTM
	 gN7kEAsO8v+skgcbx7pHtxLm6RBtGSPSMsk4HT5cs5GY1tvBpbFG/VMwqN5cp6l+Cknke
	 +ZgPaJinLCTh7z9ylLkoDH6aUB5hVs02ga6FvM1noZHuTiqwDoA+Krxo5qWpPhRM+d8AN
	 mB0wQeg2I+G0Iui+5hrdE54GA6Uf4nHlIzqaZTFBtz7pStw7Zj9lYa/i4kDnMuPW1qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EG8CqsEs;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=bMjDNskd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA09606A33D;
	Mon, 30 Nov 2026 17:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA09606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EG8CqsEs;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=bMjDNskd
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkZKj1969592;
	Mon, 30 Nov 2026 12:38:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=GeBpFszmNPdvU0Yb9ptx6QHVs6Ag9/ymt2eyZ6338Ms=; b=EG8CqsE
	s1TE1dECWQQSesh4+NP/bGxvLXof89ryhPSUzjLfyVnoNZ4A1enSmPMBjUBEjlGO
	5du8HRv3JHvCCtMwQrGALl4yiwWh7XfOR19q4E4zg8jHUP0x8wPcmOXPFaoUwDGL
	tccJHoGGf7Jnqsdm1FlllhIOWrrBp6+li+IQhzLfwihOlJBBjFWvrPfKWQ7NCibG
	hQ4YIMVqZ9GjcaZGyAwGAhFqm0S77xKuuTjW0jhutx/VkegdPHVbg89r8jKKtY3G
	zEnUmb+YZKRY1i+rsyI4Fz68wNmmbQBT6+MOpdwgdOJnQERdZo2cYA2JaU+1VWWu
	IvgnNqVzKDaGoBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=GeBpF
	szmNPdvU0Yb9ptx6QHVs6Ag9/ymt2eyZ6338Ms=; b=bMjDNskdQjPEyHPFvz+iL
	JJaGFkOxk77LMIAqT98Guce9ZiiyTp2ZZfNp43L3oBtLIQ7yw/MHIlJQwEKFIO19
	hBzs2TiVrGiHMGdjLeFnaiYFPVIrI4Xqn4WyrUebJ8kJjw88MYwu5ldVx2b2m4Qr
	XKtNLKbKwYCUvuv+h68M2rDB1xqUrC7lnODdguVBhHEuwqp37oZeO+5kK7kNl/0w
	qmwRhqtjeW8IRflFmjWD1x4t8v4LveQHC33zjOFw5ewW7VqbtEAmk6i4mgFov/YP
	kfRBH6Wfvp0xRweaBArWcZAY7YGo47k/WQnLclxVxauQYUTjTXlGu02CaOO9RXum
	g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72j19-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:04 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gML2IqL+gW5U+iE35QPRLPnUJozUsWydTTYgQKC+uD79L/sJgnq+J5gS1VYMnpCgjrPHH5JR8XV4886h3h0Xlr27MYUOtDcw0dizIA4rOat9evEq65akGVSchb3JhHhwaA1so+dXvH2H4vH0XldeMm0gw3NxLAE/mIc7wxWk3tgccf3zN5UP0RxY3r+ZbB19SzVNCBC4GbdOt8zCBheYIqDXnUM5EesHoXE5FtPWl0sUwxuO6V6YGnFRhvjZYVNrlrLHcw6QJUDcWAVmD9AJHGVKpfB8V/ULsuI1sLqnZgn/hmMMiDYi4Na7oECsN49ZNJeHeMy0jeZs7urubSjcFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GeBpFszmNPdvU0Yb9ptx6QHVs6Ag9/ymt2eyZ6338Ms=;
 b=C+2mPbYso+0DhZucU1J9CDYOzL5+zjyTn+gAFVNGQJRbjujcp5VFwZYrtM9YyEeH0BMOOZzYBFS3Vxt+hi9ZU/Y5C9hyz368ZcJ5rxeX0T0aAMiVwClWFdCVgThpPo+i/jMbwcp79WCyQj2cJZfkMBi1qVpD5sNbNReN7innaefwz59g3ajcak33Yb4Bbzpb7kqLiYMtzeJsTLGULDiTQDG+iWHRX5moN80S+2X8Dr6GdC4nHyDOYPnv3gY62eAWs7FF6ZkWgOqv8niltFdnIv4vKUpHj40fCBZUzwPnMrALOlgMtG0ekFSCOqwkJAvbzdS778yMjys9mQd26mg0Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:38:01 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:38:01 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:10 +0000
Subject: [PATCH 12/16] dt-bindings: iio: frequency: Add AD9523-1
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-12-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=10666;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=pmr4SCFisUQ0hG+GbMXTvbUwa+IXYlX4mnwcMHigBJQ=;
 b=xQ7RKvQCgvRcJZb5zuz+e9JkoooEH3YBYDIymR6Xv1lIIDbV918P2fmNARv0XwmNSulWZLTSH
 VUT1hcMQBQ0C7SDDTlLTpPXGIBy4RF1A7OWLf6ENo9dnQzbk9dBdfAG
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|FT1PR03MB055788:EE_
X-MS-Office365-Filtering-Correlation-Id: cc89a4ad-0b01-4a4e-4733-08df4f08ae46
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|3023799007|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
 4zH2lxq6+xIHrHClRQfqBjz/KmiQM32Y4ZXqQ+yPM8lhKSffp3cpZ4ccRgcz1V6kFkCPV92K8d0Q2N1Be5gGjagXs+lrG5BPy24xZi/gsD1MwilXvFAEeC/AYrWwoIyiq4AbJ8sxOronkmMoH7x78qnv0how315yHIKGDcZ5NOySH7zGBjtdr31edSDS9GZa3iRklQc1UE/rAkvv3n4k3SHvskpkGYt33DU960pHer690HqE6icgW0QBbM+ujR5SoN8ovDd0cd7gbBC3MSxHsoSXv9FmCg+eic/LVLzWQKEbNhwqLjoLlj8F+jWgT2nc+/53H2B9ftwRUS4kU5GYMnI1Muf4HoryPP82ct3fSSTah1VmKrgjsN7qypTWegW2mo5eGUhcWHhHvMJRcZjHV8Dthy9w4EldoMXsvFJ6Cn3j2r2yfvI2TkkqjWOQj0MkernJ4vYJOqZpdWMpNQPxJ0oC7lCfMiGDM5X9HadpjNMfAy6Zqpdtz21nyi5eHY6ZXRVeFrkkSgm/JUpxF3AMYM/3G5E5Jnw6QUKMX8L+fMaeGo5/Ti2F+L/NllxIH0QpLyu10XV/cU33Lw/86xaMbVSPncYsOHu2DsQs0qwm83g=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?d1hZR1JNRkM0UFl3OEpISG96VFpUZW1qSTI5NFdOaHRLdWppdndEN1NPNUl2?=
 =?utf-8?B?clJRWXYxWUw1MHFvcUJjVlN4VWxMTEphVjRITENocGZsMGx0V3pNbkU2UlI1?=
 =?utf-8?B?Y1BrVXJRaDRQb1VndjhsYTk2VVpCTzZLa1JyT0ZCdnN3L1pMSm42d29LWXpl?=
 =?utf-8?B?WldFemNKUTZNaTgwTkJxWnVnMDRtRXkrbUxQNTF2WmhFeFdiTXVlcXAvVFNI?=
 =?utf-8?B?NXdDU3pyRDgxeDVsSlVMZVZkWnkwdlFqbVhleDREejJyZUZMOTE3RE1aL1dN?=
 =?utf-8?B?NzBZSkUxcGlxNUdqbVNqSXNxeUd1TFJWSUR2ckZmQXBlaUt4ZDNQNTdBaCt2?=
 =?utf-8?B?cnZqUm5LTUxjWXNuTDljRXRkMXpqME9NRGlMd05sUnk0dUt3R3pjclk1eW43?=
 =?utf-8?B?WTQ3S0dnbWV2eXNtQnQ0WkFrNk1xWW5QemZPNlVJQW9IaGNTQ3hPSklVYjRB?=
 =?utf-8?B?MS9rMGRvSG56OWVGc3A3ZDhBRlFFU09qMkRla1NkT3pxdWlJeEpXWjdCQ0t1?=
 =?utf-8?B?amtlUXBjZ2ZseFI5WlE5WHRRb0xaTE9EV3hjenNTVnVDOUUwL0tOdGZNSVdZ?=
 =?utf-8?B?ZE1lNW1wc3RSM0lTM1lYY3h1NXNZQk03U1VLY3RwdXRKUXVQN0dsanljZjk4?=
 =?utf-8?B?b1FQYXB0VTNyKy9MeFkxYUYxWDg2WDltK3JnZngzdzA2aFpjTGVvMjR2UTRx?=
 =?utf-8?B?eGhXdFAyR3ArNUNPclBLanl4R2hpYXBzVFhYVWhxWDk1S1JrNkpycVlQK001?=
 =?utf-8?B?bjNsV3dVQzJjQS9hRTQ1UGY5cEVNc3BQajBtMDF0aUdISE0xakgvcGhmWjZD?=
 =?utf-8?B?WXFkd2RTV0JHaGJyS0RyNDMwLzIyTTFIdFk5UWdHc1FKMGxjYW9yY2E0OEE2?=
 =?utf-8?B?OHVjeFhNdDlqbEZuMUhHOXEyQ2tZT1RJK0xjdlRoWmUzV2FTL21pc3Vmd01M?=
 =?utf-8?B?cVU1WWJMdzJ3clJBKzNZUk92S28yMkVINXFXc3pnMTdVRWl6bFJHc2p5K0JD?=
 =?utf-8?B?RDlQaTBhS1lLNUh3aVJmWEV3M3NpSTh2dWFyZW8zc21VeGp6VnJmS0JQZUp0?=
 =?utf-8?B?ZkVDeVJnVjRueEFvNjlXUDZQV1NUUG9YalM4UHJpSlRwczJNY3U1aXRDM0pD?=
 =?utf-8?B?elA4TjRMYmtGWjV3cEVwTjlRZDFSTW44L0RhdjNuOSt2Yi9XMmgvd0NJZHN5?=
 =?utf-8?B?WXppZVlMb1NBNWkzd2Ywa1VvUGozc2Rza2NEcGpCSGJ4eUsxTXY0cmt1bEVx?=
 =?utf-8?B?SGhtYjhCR3NWWjFOa0x2Q3lDZE9wMFdxZ3paT0o0Tkc0Y3ZKbHpZT3ZqQTJY?=
 =?utf-8?B?SGVTYXZDSWRQKzNPZndyczRXSlhTODNDRlpPRjBYS2ZNbXRIbEt1anpFMVRn?=
 =?utf-8?B?WDNpdWhpbWVMUEk5K2IrMkh5cUt3eDFUWkhDRFlGVTRPT0gwVno4cCtLWHMw?=
 =?utf-8?B?Sm01cFh0ZEE4ZW5ldFExbDR4Q2l1RzM0R1pnSVlQSkl0OVVWODlaNldDeTc5?=
 =?utf-8?B?TlpZWXVscXdEcjJQOXRNb1FQTmpuc0FpYldCN1NNMUsybGJDWjBxK3ZQNVVw?=
 =?utf-8?B?UDdRdENNUEdseHNTKzM3QnNTcGkvcGxzalVHelZHUlkybC8yV3dIZEZmd3lC?=
 =?utf-8?B?cnBvNCtVc3hrNUFFOXJpdUJyYkF3a0E2bHlIby90d2pqYmEzY2huSEprQXJQ?=
 =?utf-8?B?cG1sSktyR0Yyb2xSTHFmRVJBNEV5R3VUeEk2WnNKb2o1SEFmdVZPVTc1cDlZ?=
 =?utf-8?B?YmlnNThaNmsxTlppOUFBckRmWW9EZFB5bUVEK3diRWtQZnlkZDVwelFlc2ND?=
 =?utf-8?B?Y3NPWFhEVVRHM0lJWUR4VlNNc3RBdDRDUnFVRVRhcWFhNlBRQWRQd3NOWVgx?=
 =?utf-8?B?WXF0R3RqQ3pyc1RUOGNoWlVQVjRVSXgxYWdSVW4yRENmd0hxdWkwTkJJUXdq?=
 =?utf-8?B?cVN5OVE0NXBHcjBqbElkd0Z0dTdrRFc2ZEhZaWEyOWx2Y0R2WHcwT2NBdlVz?=
 =?utf-8?B?VHRPV0ZXVDEzVmx3WnBJU2g2VGNpY2xYSjB6Tk9qM0dueW5qQWJoSEhCUkVN?=
 =?utf-8?B?eE9ZeGpPOW1XalVVNHFSMlJ1MFVsZVpTbnduNXdtYlJQKzYvY05JbnZ5bUlz?=
 =?utf-8?B?bG5pVStLUm56blo0STF2Nk9GOSs4cTdFa3VlaU4zL0lmS3pTZG5hMVlPeDVL?=
 =?utf-8?B?Q0Y0ZWI4QlUyR0RpS0xLeE05Mm1NOFhYOGFuUGMrb25ydDNzSzE4M1ZzL0Ju?=
 =?utf-8?B?UDFKdnZLcU9CcDBjSWlWQWxSSndSTDBVOXY1U0FaTHVVcUxZRlU5UWR6MjR1?=
 =?utf-8?B?WDB3N0QvR212VjNMamZpdUVxenhBRmN4ekF3R3BsNXdjR2U2WWRSdz09?=
X-Exchange-RoutingPolicyChecked:
	YuMXoWKEfJ1OPEKNvzRIGFtDrW10x7fFiqtjIp1JIYKthxN44oAPzUhEKg/uOlyIfXBsUyHq8mTcukZCAs1ZMeMLqagz+sEkJkdrjKXAHJLzKxS/hc6bWtCLEVz6d+OmGsF+1F3YkgYt/QVm1QKUizhWAezTKNi8GhRxmYwXmplkpblvc1Vmw8T4m0+jlftIJ+PU57WpSv114j+v5SNqCrMfRmvSwWbYLdD3vcwbFXA0hD8s/Zw33FfmhVrVOjXZT//EjCCkL9TgROnq+xojLtxUviNsBhpN8aJTMj48e1Tlus2aJv46NmTx/S20MZBi8In8uJA9HVcIbjx91lqFAQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc89a4ad-0b01-4a4e-4733-08df4f08ae46
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:38:01.4998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1f7uN4JFUT9bW278wEckvf4+e4uz6YdnXqge4a8GGNf/3Oge/R6/aNUlwPv680fp6WcuYnPlMpwLjrSY5jpKZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: DE5DrVcv95k_MvGwgStkXyP7jAgdiLxY
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db47c cx=c_pps
 a=RGUNHxVObgwraRyadLFC+w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=DD13RCkILdNxwXDeqrIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4rniQXpSaJGj
 25rRCfUcAwpUnD0vv1mY0DU+CUp45Xm9HQw+RaghMQLu4y44cZkpPj7vhpzXyaztN75blRTI7PJ
 1VRXIrb2uTbI1IBZkcXeO4I8LluGK2On8SG6Fbr8xezEuL6wtL6KSeIzjaKRygH5DD5550yqcXr
 PMiSOU+BeJaW0dEeOwD0MZMGnDdZedy1m2sCUmgT5zKMhd1DVZUn/iqCrdTrC4QxPggQ71EQb5D
 UEkcTP7JzrWEG96gBvutnbdBTC1P/l6T8zei2r30ZSHfW0o/jPfWaon8eTIaQBTnG+6QY0FaiA7
 FUyC3J8bkY9pMeea91pcVq6DbvuYwwUpbUNdP0wHIXuwbf8+VYnABlgcEGJd9APLaO+6ShWoCag
 mBtqzLBMuckdXLS4aV1gRCKILQh9/O601tvCg1mtBxZKSIsJsWaruhJNyiUjACujlsP/hGIztTd
 PmPpRO8ErsN02bPTgtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX/jWRXHq8I93w
 i4AVhNalMDVUVeg1Nq6vhQpa3DeSP4sNW0+bdi0Y9qqufy6isq3bA6RvZBhjqiwddoe7jajf9wn
 WUDbcBqTErCbkzQJ+JfWvdc4y4BGMk9tZJ002tVQ93+Lsr/nAxSi
X-Proofpoint-ORIG-GUID: DE5DrVcv95k_MvGwgStkXyP7jAgdiLxY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

Document the Analog Devices AD9523-1 jitter cleaner and clock generator.

Only single loop operation is described for now, with PLL1 bypassed and
the VCXO on OSC_IN directly feeding PLL2. This is how the known boards
use it. REFA/REFB and the PLL1 properties can be added later without
breaking anything, as a missing reference clock keeps meaning that PLL1
is bypassed.

The PLL2 frequency plan is described by the M1 (and optionally M2)
output frequency, which also sets the VCO frequency. Like for other
PLLs, the reference divider and doubler can be given as they affect the
PFD frequency, and with it the loop filter design. The charge pump
current and the loop filter components are given in physical units.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 .../bindings/iio/frequency/adi,ad9523-1.yaml       | 289 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 290 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
new file mode 100644
index 000000000000..e0f328866859
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
@@ -0,0 +1,289 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/frequency/adi,ad9523-1.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices AD9523-1 low jitter clock generator
+
+maintainers:
+  - Michael Hennerich <michael.hennerich@analog.com>
+  - Nuno Sá <nuno.sa@analog.com>
+
+description:
+  Jitter cleaner and clock generator with 14 differential (or up to 29 LVCMOS)
+  outputs. It has two cascaded PLLs. PLL1 cleans up a reference on REFA/REFB
+  using an external VCXO on OSC_IN, and PLL2 multiplies the OSC_IN clock up to
+  the VCO frequency. The VCO output goes through the M1 and M2 dividers to the
+  output channels, each with its own divider.
+
+  Only single loop operation is described for now, with PLL1 bypassed and the
+  VCXO on OSC_IN directly feeding PLL2.
+
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD9523-1.pdf
+
+properties:
+  compatible:
+    const: adi,ad9523-1
+
+  reg:
+    maxItems: 1
+
+  spi-max-frequency:
+    maximum: 25000000
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  clocks:
+    items:
+      - description: VCXO connected to OSC_IN.
+
+  clock-names:
+    items:
+      - const: oscin
+
+  "#clock-cells":
+    const: 1
+
+  clock-output-names:
+    minItems: 1
+    maxItems: 14
+
+  vdd3-pll-supply:
+    description: 3.3 V supply for PLL1 and PLL2 (VDD3_PLL).
+
+  vdd3-vco-supply:
+    description: 3.3 V supply for the VCO and VCO divider M1 (VDD3_VCO).
+
+  vdd3-ref-supply:
+    description:
+      3.3 V supply for the output drivers reference and VCO divider M2
+      (VDD3_REF).
+
+  vdd3-out-supply:
+    description: 3.3 V supply for the output drivers (VDD3_OUT[x:y]).
+
+  vdd18-out-supply:
+    description: 1.8 V supply for the output dividers (VDD1.8_OUT[x:y]).
+
+  powerdown-gpios:
+    description: GPIO connected to the active low PD pin.
+    maxItems: 1
+
+  reset-gpios:
+    description: GPIO connected to the active low RESET pin.
+    maxItems: 1
+
+  sync-gpios:
+    description: GPIO connected to the active low SYNC pin.
+    maxItems: 1
+
+  adi,oscin-mode:
+    description:
+      How the OSC_IN receiver is used. In single-ended mode, either the
+      positive (OSC_IN) or the negative (OSC_IN complement) pin is used.
+    enum: [single-ended-positive, single-ended-negative, differential]
+    default: single-ended-positive
+
+  adi,pll2-charge-pump-current-nanoamp:
+    description:
+      PLL2 charge pump current, in steps of 3.5 uA. This value depends on the
+      PLL2 loop filter design.
+    minimum: 3500
+    maximum: 892500
+
+  adi,pll2-m1-frequency-hz:
+    description:
+      Output frequency of the VCO divider M1, which feeds all output channels.
+      M1 divides the VCO frequency (2940 MHz to 3100 MHz) by 3, 4 or 5, so the
+      valid ranges are 588 MHz to 620 MHz, 735 MHz to 775 MHz and 980 MHz to
+      1033.33 MHz. It sets the frequencies the outputs can provide and,
+      together with the PFD frequency, the PLL2 feedback divider the loop
+      filter is designed for.
+    minimum: 588000000
+    maximum: 1033333333
+
+  adi,pll2-m2-frequency-hz:
+    description:
+      Output frequency of the VCO divider M2, which can feed output channels 4
+      to 9. The VCO frequency divided by this value must be 3, 4 or 5. If not
+      present, the M2 divider is powered down.
+    minimum: 588000000
+    maximum: 1033333333
+
+  adi,pll2-reference-div-factor:
+    description:
+      PLL2 reference divider (R2). Together with the reference doubler, it
+      sets the PLL2 PFD frequency, which must not exceed 259 MHz. The VCO
+      frequency must be an integer multiple N of the PFD frequency, where the
+      feedback divider supports N = 12, 16 to 17, 20 to 22, 24 to 26 and 28 to
+      255. As it affects the PFD frequency, this value depends on the PLL2
+      loop filter design.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 31
+    default: 1
+
+  adi,pll2-reference-doubler-enable:
+    description:
+      Enable the frequency doubler at the PLL2 input. As it affects the PFD
+      frequency, this value depends on the PLL2 loop filter design.
+    type: boolean
+
+  adi,pll2-loop-filter-rzero-ohms:
+    description:
+      Internal PLL2 loop filter zero resistor (RZERO). The PLL2 loop filter is
+      made of these internal components and an external capacitor on the
+      board, and together with the charge pump current they set the loop
+      bandwidth and phase margin. So their values come from the loop filter
+      design of the board. 0 bypasses the internal resistor, which requires an
+      external series zero resistor.
+    enum: [0, 1850, 2000, 2100, 2250, 2500, 2750, 3000, 3250]
+    default: 3250
+
+  adi,pll2-loop-filter-rpole2-ohms:
+    description:
+      Internal PLL2 loop filter pole 2 resistor (RPOLE2). Like the other loop
+      filter components, its value depends on the loop filter design.
+    enum: [225, 300, 450, 900]
+    default: 900
+
+  adi,pll2-loop-filter-cpole1-picofarads:
+    description:
+      Internal PLL2 loop filter pole 1 capacitor (CPOLE1). Like the other loop
+      filter components, its value depends on the loop filter design.
+    enum: [0, 8, 16, 24, 32, 40, 48]
+    default: 0
+
+patternProperties:
+  "^channel@([0-9]|1[0-3])$":
+    type: object
+    description: Output channel.
+
+    properties:
+      reg:
+        description: Output channel number.
+        maximum: 13
+
+      label: true
+
+      adi,driver-mode:
+        description:
+          Output driver mode. The CMOS modes are named cmos-<pos>-<neg>, where
+          each pin is either true or complement phase relative to the divider
+          output, or high-Z.
+        enum:
+          - lvpecl-8ma
+          - lvds-3.5ma
+          - lvds-7ma
+          - hstl0-16ma
+          - hstl1-8ma
+          - cmos-true-true
+          - cmos-true-complement
+          - cmos-true-hiz
+          - cmos-hiz-true
+          - cmos-hiz-hiz
+          - cmos-complement-complement
+          - cmos-complement-true
+          - cmos-complement-hiz
+          - cmos-hiz-complement
+
+      adi,divider-output-invert-enable:
+        description: Invert the polarity of the channel output.
+        type: boolean
+
+      always-on:
+        description: Keep the output running even if no consumer uses it.
+        type: boolean
+
+    required:
+      - reg
+      - adi,driver-mode
+
+    additionalProperties: false
+
+dependencies:
+  clock-output-names: [ "#clock-cells" ]
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - vdd3-pll-supply
+  - vdd3-vco-supply
+  - vdd3-ref-supply
+  - vdd3-out-supply
+  - vdd18-out-supply
+  - adi,pll2-charge-pump-current-nanoamp
+  - adi,pll2-m1-frequency-hz
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      not:
+        required:
+          - "#clock-cells"
+    then:
+      patternProperties:
+        "^channel@([0-9]|1[0-3])$":
+          properties:
+            always-on: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        clock-controller@0 {
+            compatible = "adi,ad9523-1";
+            reg = <0>;
+            spi-max-frequency = <10000000>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #clock-cells = <1>;
+
+            clocks = <&vcxo>;
+            clock-names = "oscin";
+
+            vdd3-pll-supply = <&vdd3>;
+            vdd3-vco-supply = <&vdd3>;
+            vdd3-ref-supply = <&vdd3>;
+            vdd3-out-supply = <&vdd3>;
+            vdd18-out-supply = <&vdd18>;
+
+            powerdown-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
+            reset-gpios = <&gpio 91 GPIO_ACTIVE_LOW>;
+            sync-gpios = <&gpio 92 GPIO_ACTIVE_LOW>;
+
+            adi,oscin-mode = "differential";
+            adi,pll2-charge-pump-current-nanoamp = <413000>;
+            adi,pll2-m1-frequency-hz = <1000000000>;
+            adi,pll2-loop-filter-rzero-ohms = <1850>;
+            adi,pll2-loop-filter-rpole2-ohms = <900>;
+            adi,pll2-loop-filter-cpole1-picofarads = <16>;
+
+            channel@1 {
+                reg = <1>;
+                label = "dac-clk";
+                adi,driver-mode = "lvds-7ma";
+            };
+
+            channel@5 {
+                reg = <5>;
+                label = "fpga-clk";
+                adi,driver-mode = "lvds-7ma";
+                always-on;
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d747e10ef125..3edb552c50ea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1765,6 +1765,7 @@ L:	linux@analog.com
 L:	linux-iio@vger.kernel.org
 S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/frequency/adi,ad9523-1.yaml
 F:	drivers/iio/frequency/ad9523.c
 
 ANALOG DEVICES INC AD9739a DRIVER

-- 
2.56.0

