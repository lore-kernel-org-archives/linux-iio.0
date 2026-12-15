Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351836;
	b=IlTmg1BnhlSrxQ2/ems1CtUX9m8ThNlg1zlBS0l5lIRa0oE1m5+7lbo6bfKOx24wANQy
	 4HRVwcHjUIt4NdjILCVuA20WwD26g4R2Sr8tZuB58lsPhT8d1G+ehnGlXAjnmTQz6FaN9
	 DafIoxeSzLqRUsd1L8Re2WwqVBXX59wqJdza3eNlKvjTYaMnwCtEjdNFCnirvmOLXcG3+
	 srFYGvV5H0Xftv+jqX28DbFdEUgyEhyejIUIcX6NUiLsuLyrfFh2woXAV2ZbYK1/jpJGR
	 xas1pvQcR1lrSoHXZN4venEhokw/HaVymLyPwBx7VIyF0wBWg/w9/z80Nhk0fZQFD6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351836;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rSoUqbjtCVrT8V7l36W3xHwC+wr8LAsyVmWK4RFZn4k=;
	b=VZk65Ttx6GnAgb7ok/NFmXtF924MK/6KJ9SssbsdZQeZvW39EixMnZN+etZHfuQODQQm
	 sid/+xOqyNHCqTw7ZNbbxUuZ8W2zhMWaDbVUYDiCLymZTgNk9yEZk7HRVmOsT2fntHHND
	 Dn4QopluAI7VF76tuU4MrjFnj111qrVuFr1Jb0cIyGDDTfYRGamsnuCdvVaoddVQe/+2G
	 nCF2Cmv/v6qLfoMKErw88HpLNBBE+/PS+o+zLXaOuDFx6PVTwnlQhGrPdtmc8nzE2VrIN
	 JHDNjzwGyWKGEHbUhAZ4I+sB3Elw4EVl3ej1C2uQzu3dCre1d/F1GJedoA2F/uRyXFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PXdGJtPh;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=eXd0pXZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A7E606A31D;
	Tue, 15 Dec 2026 16:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PXdGJtPh;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=eXd0pXZZ
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFG9cC02648472;
	Tue, 15 Dec 2026 11:23:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=rSoUqbjtCVrT8V7l36W3xHwC+wr8LAsyVmWK4RFZn4k=; b=PXdGJtP
	h9oj/a+LTq7ybqNpkYDNBYUXvxy7wwZBJPRjCVUtL8aPDRDVabB1QoX54VZUwYgy
	0eznXTlvxWPaDQDq1thivRXWsw/8CBQqQQKS/d6zmDOYxYbN47plLDcNZZR3W6zv
	gdjYERy+vnGJy0vWRSE10XlppbimIgmi2mg7RMzJXmVlGpC0P462eyNOZ1OcQRTt
	0ffTQzo9ajN5xiuKrsS1JD6AxPGvsgokqBGfLDbUJWZTItws5WYD95HQ92YST4AF
	bzHLsY1wU/tV+KQEMdmTi/+qS+4ZGqsWORZDmzrdmMHBYb5nveSWqgmGDzS7CeZE
	b6yJcbPtYYZX19w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=rSoUq
	bjtCVrT8V7l36W3xHwC+wr8LAsyVmWK4RFZn4k=; b=eXd0pXZZ4xezn0fFRmx0r
	4dTuQ8m/xdrDsJBs3S0syZR3HNFwq9EHxjsU2j5eE5/3ZKaaQvr0dCWwF2xBjrl6
	XcZJR17rR7TxKilx7L3h8q4vC1w49Nvidp7qUUmK5mQa5z9q8q/GXMrDIticFTvh
	EPYM+l9e5cnTmcNRtskCCsG9NDbGqZ4PsgKs30P/8VZNdAMdF/8m+Tm6SztYLpgl
	8DKVR7AFblIJO2emeGtccvViXfsug7Wg2BziwYfE4k9JWnRLADlKX5mO4nejVRwW
	/MlvI7aTB9CpCjpC29pOeK05PwWBFYm2OUf5EPk04OhN2UkO++68dK7FDowq151J
	w==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012022.outbound.protection.outlook.com [52.101.43.22])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jh4266ymp-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:23:42 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AzGNJ2K+f8DLyYeHHkuEMG9batEtAczOBC9NIzhomkm1Dj++f6vvRjtb6xvZVmQ+eGWjHUJUWETvphQYBTzIVPeYSoBd9smftbOXvdlB+PEPa6HMp245dTGLQlBzudzW/IpisLjSrXFeat/gIYU4XHqR7w+0tEHGIFJcmeGnVZDkwtg1Z+/dyAKf2VqvrOfAuiYQ1aFkD4ik4w9GGpO5TwFoF6bFpK7DAxr5lxhq1qVnWqbwTsEZMcE7hGkGoel4k3x01CNkOE4VuhnoIC34hjSwgw7yab9nfPl01vRzpMDZQOZDNPaDZ2ghykyRGSXinSkPR4nHLlTEc+CC/cCfeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rSoUqbjtCVrT8V7l36W3xHwC+wr8LAsyVmWK4RFZn4k=;
 b=STwsw1WrZXJXcn05kHiPv2cwkVlelh+v2Flxb4C1jWCgSNzTk/T4lFrN+5amvo1bGgWt9qplj1OK+JgrGdgmMKld9kBPUBLQnoj+hLBpmo9tphTuBrUhlqtVEssUw97yNga3sbO2s7G7iNcBzLNdzgkj2tT/Mu3BH7yVUH8yRjVhTWt9UkBRmp8yIre5YzBEdmhMh6huCDDAG5b5NUDDRQE//1rcpThFNC3DqXkEfXyZOqvH3EcjxQz4tz7oPdHFtDiOujdREgDg0QCpnurHqxLTFxVBagVIT4bo4FvMQhSzKMkcU+HMo3XE1DuMMjqhER/v5cO8VyzGOWepwq11+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by IA1PR03MB8063.namprd03.prod.outlook.com (2603:10b6:208:594::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 16:23:35 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:23:35 +0000
Date: Tue, 15 Dec 2026 16:23:30 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
Subject: Re: [PATCH 05/16] iio: frequency: ad9523: factor out the channel divider calculation
Message-ID: <20261215162330.047a9fa2f213033a@analog.com>
In-Reply-To: <axFeGB7_NwktMpeG@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-5-9aee15b7a7a2@analog.com>
 <axFeGB7_NwktMpeG@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0035.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::22) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|IA1PR03MB8063:EE_
X-MS-Office365-Filtering-Correlation-Id: 3491ea25-b1e9-47f0-fc8b-08df5ac7c403
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|4143699003|3023799007|22082099003|18002099003|261021121427099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 MlNLvjV7F7T53zukWb6M8OmfzZNK22rFvdQZKkPiMCiFX4BIxzBHq0oAzaSwS9V6N1nRxqx8s+e5FVmAKSsQlHfnmHf1h2zdfN3yaZC2GBYLMCvrtuCqoWBLor9tGvrieQ4rOcjettY1Jqkn/KsC7ipWEAif1f37Mq2+hRown8OPsukNhI0vfJoxqlKhm33jsdiOjXVfue6X48B+mwKh0wPJfZ7hWnazi3sma08MsWAfQN9i8G6DVDZ9D49S376wyHDKUfamguBKhEQkyndSJwHqYyjnl1rvb1G1BCjSZU/i3dVNDyU/OGG79FOYtYBOLfPNiM85lqWSAon2FznM4Vjd15drOs4fLSFyPy+GRuUTH/hog7xK9FUI84OipHo/LDCbtlMzIQMo5g1HsvkIwtFEBoefmCm7NWBsWSQGE+e5t45X3cXw6MwAu8Xq2odN49KWIBDgayC/SA2BY6wwo8odWlXtLKsbKrpN64Cr0tBCdH1a5H649NIhXD1QnP6Ez/AV7D+eeXxWTyWCMW3a6kat/Q20nnyTGASZrhbHAVj8IaNQgBM/dm8dYNdjTLspks9wPua75ztZ2oWdGZCa+TRiRJniMoFxF73BtPUspFPuGn49ZaVuScElPl5WAzE0bBffL5H7a5/EAsz1HgiXQnwoLGcVcL4DRNneDAJAYUo=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?RDdXa3dYVlM3WDdqSEVmZ1FvQnB5VzhZcEJFSjIrT0F0cldoYlI1dFc2RFdE?=
 =?utf-8?B?YkcxVUFyV2NmZDk1cHBxS2V2NUY0d2t4MkdTckJpdkdhSEd0Zkl6L205T0dk?=
 =?utf-8?B?WE1qb0tOcWxWQVppbFZFWnNreExQZVlhZytnZFJ1MUZVYlp3UGtEK2JqcDVq?=
 =?utf-8?B?UTl1bU5NemJuYVBBT1NGdHN1a21CS3B0aVBnYkN5VjZiTmNDbXpLZG1mVjBn?=
 =?utf-8?B?ejA5Zk91K2FBTVlieUtxc3hqZUxXTW9STEpVb0YxdWFxb2hSZGYxREk5akll?=
 =?utf-8?B?a3IwV294aE9KTDJvUkZQdTFpQXV2b3RBRFNHU2xDSU5QLzBKN1hDL2tmbnd6?=
 =?utf-8?B?L1pPU3FacXJCb09qR3NiT3o5cE9YaDJYdjBqTFB3cW9hRVpHSmVIdkFrd3Iv?=
 =?utf-8?B?cHlhK1VCS1hDZTRkN2FsaUtJZTFLbXNKMFdyZHNoTFVwY0Z0a3NYZnVRSXhT?=
 =?utf-8?B?M3AxZ0xwUDRmOVowUHRkcXh0dzVuRnBiVmVXL0ZlR3FTSG90a1pPam1LeVlv?=
 =?utf-8?B?Ti9tcnA5aXJWeXVseGlyWndRQjFaN3Q3NnVwemVPeWJ1a0xaSDlielNUR0RI?=
 =?utf-8?B?NFhLMnBTb2crblNmOGJPV3oyb0l4MXRvbmU4ay83OEZyejFIZVRCMzBnWUdF?=
 =?utf-8?B?STNPYytVbkpqZXAxZzQ2amZsbW1sZk1sU2hlZVNGOG1iRUNOdVdDUFBSQWR1?=
 =?utf-8?B?eC9Jc21vcDdnMG5ZbjV2Vks1RGRhMlA4cUtSVVJCUSt3VnJIRlRxVVVHeTR5?=
 =?utf-8?B?emt5akwwQ2p5d3BVYSs0VXp6VjJSNW5CUXYrdXVSVEJ3a0R6TFNock9UNnBl?=
 =?utf-8?B?cUNlVnJ2a1VLUVVoZW5Ob25qZWt0NzFpa3RPQzYxc2JQZEtCTXc5RERMU1Ra?=
 =?utf-8?B?aGRPdEJUV1VlaEtDU1dZOVdFa3lVNmEyOUdZSEdsTkI0VGdTQXFNOC9VQThP?=
 =?utf-8?B?L3krQWhaOXZhSThYL3NZY2NyeWtVM3dmeEsvUEg2Q1ZQV3BLZmQ1RjI3Z3Uz?=
 =?utf-8?B?Slp3QTZrb055VENhemNsWG0wREVXWkY1ME9EdjZSaEV0NjVnbmFYeHJPaUJu?=
 =?utf-8?B?eFJkTHBZMW53bG5DR1owMlBQeDdQQVlGSzMyODExVFJPd1d5bFZGNjExTjhp?=
 =?utf-8?B?dlo1MHpKVnRnZEFLL2Rxeld2V2xEV2xBaDg3WDUwSk1Vd00vTDhKcDA0U2Rj?=
 =?utf-8?B?anhJQTFLdkxlUzBtZTkyMWVBRzBzdFJJUDVHU0hVRmZqR3JWb0dtUjlaZFZG?=
 =?utf-8?B?U3V2ZmtySGNYMnNoMlZDNW5BRFg5WUF3TktyLzdBV2ZDUzQxWXhaWlI1TWlW?=
 =?utf-8?B?TlgyZjJ3U1VjbHR4TDVxK0hsY3ZtZ3NiemU3dHpVV0I3WUpaL2tDcTlodlR2?=
 =?utf-8?B?R0lHSzdRYTkwVmNEZmI2WjEzNkRBN0ZheCtYS1NqT1daQUpqVmE3ZXE5TnRa?=
 =?utf-8?B?LzlqT3MyT2taQytseWlpWitoaFJEdnlXVnFzUHlvWnBBOTNmT2RDeFoxVGJF?=
 =?utf-8?B?NmpOdFQ4S0UwQUFHU09JODI4Uk5HUnZDdmZLREQ5dGJsTlptSVB2YWE5T0Fn?=
 =?utf-8?B?SHlCVVVCMm0wMzBwWkp2Z1JPRXdKd0JMQU14Wkk5enA4ZnNlZHFjaXQ3N3Jk?=
 =?utf-8?B?bmNLVGZoSVZmZHdQclFNRHNDL2llWXlLMmhCaWQ1SzZOZ0hIRkJFNHFrckVK?=
 =?utf-8?B?NWNUdmdJeE5ReHBnOTZlbk9YdTI5ZEd5RFlCMVJFM0JFaWtzakFtVlFwRzhR?=
 =?utf-8?B?UVZ0MmhYSEY1Q2IxeFlKV1JheGZKTFBQbkE1eTNwQ3FSWXMvNG05amI1VzVx?=
 =?utf-8?B?RDNtZThrK0k4dkg5azdoM200L0RSY1VmOG8zQmc4UTVUcmwxb2gvOUJuWlBp?=
 =?utf-8?B?eW1TZWJLWENuc254WFFOQzFmWTR3cW5hUVEzcEpNUEpqdGovOGhsRDFpTHlS?=
 =?utf-8?B?ZE1HVlpESE5vU3BWR1IrY3NQc3YwNkdoTTg5N3ZtRGxoTjJTeTFkVnVTczBl?=
 =?utf-8?B?dks0WGZDQ2tJQzhxa1g3M2hEejZsNjVwL2RhcERaNnZiUmdPWHVWUW0wOURw?=
 =?utf-8?B?TklBNkg4TW9ON2h2TUdIZUFtZVZ2NEFtZUdPQTA3YnB0RHcvRE0rMFZmYTNR?=
 =?utf-8?B?d0JuU1EvTFVRc0wxdElHVFlKYk02V1dBSGQ4SUh3Tkl2aklxVWJ6NDJwdktD?=
 =?utf-8?B?ajdLS2grby82WlQwcHNRdEtBT1NuMnJNdHZDaTF1YXo2UUZtdEkrZlBmMWFN?=
 =?utf-8?B?Vnh1aWZwZ0VZbzltM1VPNGtZVklUeWI1TTF2OVZGZFdBWkdWZjh5RFBtaFRS?=
 =?utf-8?B?OS9zY3M0MzJSWWNMeENDYlJLYjI0MDhsZXdWYjNnUG1TbVBLL1J6Zz09?=
X-Exchange-RoutingPolicyChecked:
	H1IGcuXCw+nas0mnnCHsxuwWwqCcmQQ+lP4nr6zFmWavdDL0oY9kaBPNr3pmYpGjnDlq3Ijk6XsU+52H/uWrT9Xf9XL7HH7yXVMffNQ7jIMpaibCFZwzF4mEgtlEDozkpfCRJEdTIcdloUk6MlCIJSZ6ZAVvgp7mEGXS3cg8GBtFTNJ+BT7lp6uL/msZGFI1hINaBpkZpjWa3gAIttvjsku6BlVcHnW35GE5odvGEn6hL3oB9ucyjnOiByN1Ygea8eLdVyT3vLD/QLz23eu9lbHi8CEeWmHChp1+YtTyVDWbaX8+ZxEKu/VsXczqRAUNnEBeuC0pwPphSUBc4zI18w==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3491ea25-b1e9-47f0-fc8b-08df5ac7c403
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:23:34.5501
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pi2Q4j2aGnRxDjp84DHWDAqP/BQQfDGaLHVeNDNpG9N3MQLzj9RdukTUp/3RFBdGPnVrWAw5A5TOFsZ24yy0ow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR03MB8063
X-Proofpoint-ORIG-GUID: 6y68Eo_TwIkyVofmuztL6vISPbdISH0f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXwT31WH/XOWTE
 LovdBFvA9EgiTicA8P4i3QDdUK1rcnOE6pk2+R1WMa8zv4C7oUS+aOPRpRaGqfRkdioWYRc+tfo
 p076L30lOMaaxhT8FmTwQhJR+O6DZL8InUfdk8249Gem47hsE7vq2bQMwirhlbR0MN310GHQb8L
 4mL4uBUvMMUavMY8NWLIusXG97l7W8ZETZIzQQzPBjZw7Nx2ElVnsBK6U6PIvv+3eI3KMExbaD2
 uVqGWD54uEFN2/okTdR/HKGYb6Wfmox+8QK5+jVRhIq+4yXhABSCXQZeH/6atjPzcVQzi+TSVDc
 QYCH3I9fh4uB/tRuDlRBKiVxjY1fzV3iFn/WuRsDyeVSNBYdSzaziKNywyYZqU/fs3Od4rBoi0h
 xn4+NGjck1fjKRESK/WaARfjHyAdyg2vrk2HhzdOC9x/JvgEjpRWNekQXjEzdeNrL6xGd/1KPfG
 t4hn0HrqRUcr1NJsUjA==
X-Proofpoint-GUID: 6y68Eo_TwIkyVofmuztL6vISPbdISH0f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX9pWgX0hBr+Zs
 FL6OHSIgoLTjutC2iV1MqGn1lGvSFRbD8D3am8OnmxhvZXfm+irjnNDwPSbOgz6nohcV62YKllm
 BxTtNLK467VmC43qCIBucqhumC8LhuRbclY8WSuTOsN4LtTcy6PA
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b21698e cx=c_pps
 a=DKBbczBT0NfZzOMt9NccUg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=fn4bCZkbzcqDHHsSv1UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

On Thu, 3 Dec 2026 14:18:32 +0200, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 05:37:03PM +0000, Nuno Sá wrote:
> > The channel divider for a given frequency is computed both when
> > setting the frequency and, to get the resulting output frequency, when
> > selecting the clock source. Add a small helper for it, so that both
> > stay in sync.
> > 
> > No functional change.
>
> Why not making it part of the fix? I mean two patches to be backported, yes,
> but it will make the logic much more cleaner from day 1.

I could squash this in the fix. I did as a separate patch
because of backporting yes, but in the end I don't think any of these
fixes matter for backporting unless we bakport the whole thing. I mean,
no platform is defines platdata for the device and without it, the
driver does not work. So it would only benefit, potentially, downstream
users.

- Nuno Sá

>
> -- 
> With Best Regards,
> Andy Shevchenko

