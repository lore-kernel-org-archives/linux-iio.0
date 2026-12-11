Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004385;
	b=R9Z0qEa02wsEBwy/sT96fSN1KcTPtfEG5aLxX7UiFlXBJNJKmHciKcmE2cpjldmmVSqW
	 zmDVlaD8pVCeLadvvkidKR8ByEEaHB8COEpI5Q1ShO8ufFWO3HfJDZogcmOE/aram60T0
	 Wg0ptxAjxu9vMM3geU1/OsvdU6Regn/Kf36CkdVajwbm0sM7Tz0bX9M6B6AvC+Trcu+G4
	 0dVADqSNqK9o1qhlNarkEI/LTRay8OOZ5nl+gwI9q53/NSUDOyiDgM+yPaU6fCQ5I61kH
	 /U/Oqq0l+y3XIS2cSZc0EQ0FPYwjE0cuIkNkAhGyH18QiV9zKDODbP364pyMgzggs6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004385;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MqOL/3FmkTETZP2TgPB0xmaaGy0C35NrZPt0fW/nDxs=;
	b=ba6gVxE8ZUmnhBP+eApDEjnh070B+Rnp9T3/nJZ5ffcefjIhbso+L6f6GZP/NwVBzB5g
	 sK7NoXtY5lMcm9bjueS4lNLM1shyj7U7X1o3QZ7JT7va3hp/NvlrVQmWc69BlwxfIcEhM
	 G/gaAvYp9yk6Z4/kfnz9U8+pNFG+bTcp/1BnEGG8G7C59aqWAfvo2wR+eRt19TAvYsQuF
	 x7jGBVEKuIYLp4GzJaFybVOKE2uYrTQTJ4QLHDOu6pNPgGDTFo+2mFsPBEx7WS6phEEhP
	 oxpZ3wWHW49mL5jVfubUsgBMbbljtUY1I2IYgilSyFoPEXIbN7/fjKcwEmghnkQTPwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=j9OloBDt;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=iMr95sdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271F6606A31D;
	Fri, 11 Dec 2026 15:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=j9OloBDt;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=iMr95sdH
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0O4S030362;
	Fri, 11 Dec 2026 10:53:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=MqOL/3FmkTETZP2TgPB0xmaaGy0C35NrZPt0fW/nDxs=; b=j9OloBD
	tObbNMKlI2xMKunDK/hWU18rvclSzEOTqzre59i4oa09cb33R4+N0oW/kxlvzLMW
	y6bcgFXG4SV2PXO2JTIRF+gRvq4koKvWycBvuopCdW/tEGO+HIWTeiEFqN4K5XU1
	ZlLq6DvyGxJRQz4bNB7myn8OfWMsqBYCiKPTbHpojEaeV/rPCo1NPO5FGHtjpoQ6
	yKri6wYq5orUV09XUhs5M7W7F3G//rIdFInLXD3GOFadHDoAs4dga9wUpd3tslhI
	gA7da6Sx4RXKG7tEPdmNp1mU/xQnOYnKB8t+3QJWaMq09ZEHwTEyaj5c8LwDPp+a
	gKNppBraTwPwdVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=MqOL/
	3FmkTETZP2TgPB0xmaaGy0C35NrZPt0fW/nDxs=; b=iMr95sdHzziBzTzti4oR1
	qW7oFEGbQmt422HlS1j2Edcw3+IvuCEcJwcMoGZL7TI7K9SUZ0dThuKDz047Yxpx
	dx1b843KsWBTnpJCq1XTGl3aovuAFbxgsdX3ebhejHKNMx/cuo+gdLDyHCK26oSe
	cs/ZeD4osew0vfXzTSI78tWtI1Q11CvfqQ6RN0zLZrDK2kURnKVELcl9bqAUPkVP
	qyFmB9hv4IrQBjz9HpMPfuSz+YaRXOAC/eGcqZp/EUHdmkLxH0l4ZDWNISBlIGHM
	M7cANePh1oqB1UxYHsZhs+3aqbddIR1ieNza76DZ3Wp5TyqpHAzVaC6LFI9OYnTg
	g==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012027.outbound.protection.outlook.com [40.93.195.27])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jg86c336g-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:53:02 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=phG+DG//2f8rQEEPYhwS9i6SIpdymfBcUpl1KChitH/Ugfx2KSpEhRbVeIOru3UEA//TYWPUyAFyv6dI//W/4t1HxJ3AHpSJo+Sh7YRRYGdW6FVpD9Wh6OZNgAhPVcg8We4fRU3/zVzFj5HtO4xv8k02++odFxNr54AOdN4AL8E8PiHYqHiBvb2l+blabNwc8KuS3Oi1DD9YZaZu7DMH96P3WJy/j5FJ28b9jV2h2e/32eRhsPn7PHWGs9dNHpmZKr08RsJDmSX6uFObS3WQ1hXQ34+J5ANUijQKr+hlnitHM+KtXcWSGlwELz30PROVZBVUPguzjjLWbOpOrGOVuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MqOL/3FmkTETZP2TgPB0xmaaGy0C35NrZPt0fW/nDxs=;
 b=PQmDv9DryTDg7aanWREdoyr7iPa1g8AN/zlnQ86sr2ZhYEu+GQByYZeux/MYCHtZAKfJixNcGWhtgGASztm+kJ+6JuUkvuwDzBcqel9apta5spBVzqag+txHNdxoms1xVnN2r+0k2JILbsiJo/PsPF2coPxnY3HHUVp3sFaHy+H2wrZ3S85u2IvEiN9pdJvkvu71ajJUYLyvGYpITlQcGTUWmOagkESddsaITnjn0xqqMhQx2z4hwZC7eG/wXF1AJdl8XOIuu3wuBpaIY1T+R9W+D6jdCCenuyTDJCrQqnzpoXccAtN1c6c/6TQ/lHJdfkwttG7qyhzPy5f4ZihSUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS6PR03MB007525.namprd03.prod.outlook.com (2603:10b6:8:4f7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 15:52:58 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 15:52:58 +0000
Date: Fri, 11 Dec 2026 15:52:46 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Stefan Popa <stefan.popa@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, andy@kernel.org,
        ciprian.hegbeli@analog.com, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: adc: max40080: sign-extend the voltage reading
Message-ID: <20261211155246.83fa4f45a5033f7b@analog.com>
In-Reply-To: <20261211111403.442252-2-stefan.popa@analog.com>
References: <20261211111403.442252-1-stefan.popa@analog.com>
 <20261211111403.442252-2-stefan.popa@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA4P292CA0001.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::20) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS6PR03MB007525:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e1273f0-cf8e-427c-8099-08df579ed3c8
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261021121427099003|261009221227099003|261009221727099003|261009220027099003|261102123227099003|261009223327099003|261022115727099003|261009223027099003|261022105027099003|261028144727099003|261021123027099003|11063799006|56012099006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
 mvYbI1xhRvAJJoh06ocuJrNNkwP1SmC4nXDeLfdZkhQJ3DlL/4p1gigqx+9KYtc0hMwC7UCHjra6IKB2YbWM1ZdDxMlKIiN9diFvjYwqyGETKRYojJCnRyuVOWR7VUZ1SxVfNmAg0y1ciNoKNIKIFfjKCopfUtSIXhtlY8yqj9skY74auLhpjzYqWdYjpjodUjZaMlyxIkiyCnliEYGid+3fBpFRlAqj8injx5aExyheZhKTJOir3GI/vFplMg4KUI7ZGrkVqW+VGBQ+hO+y+xfAZKlv/XX40sldNhtFFCGp/3dcMyTKC7sN4QHnnexDl8J6eu8QGZlZJubN8kTjJE+P4gKW+q6o8fFUlZieEV7MtaXtlX+i6+slPNssdFqqZnpaC91bNh4LaIrkdKLRTxZTFiarlJBkmMvCwRG14OzqUzMW53XdELSZqdgm65kth+vJEBPbc4syOyX+MfPvziNaPbMF6peWpHyjfubDMxuDEYkv5VCtxS9KRlAlikAKBEOSVXOvbFJr6d/E0h0MP/JN2ZrNI7a191rykR7nToTkpsVo5NxpaL3qzHTz4LeAPTNTCl4KXajAHwEKfXWKpo2Yw7/DVP0IqI3aJ+7EE5hQsaeAVvflZ2BaMfUzMLfoHvZag5amewuTMhTItiurG4lIobbb3E2JLm15ZGVQIwE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261021121427099003)(261009221227099003)(261009221727099003)(261009220027099003)(261102123227099003)(261009223327099003)(261022115727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021123027099003)(11063799006)(56012099006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eVR0cWcwSmV6blBaUEREeDhDWEF6bnFIZnp2Q210b3A2TUlzVHJQMUZlV2lj?=
 =?utf-8?B?MmRLVTdsKzdMZTI0WnFHUG9lWm1nNDQ1dUozMU5iZGFob3pkWmprcFpBUEdZ?=
 =?utf-8?B?MkxxWWhHTERDdFhBZ3VtdlVveFZwYk1NR2tXYjJRY0FzSityZ0l5bitpWFJD?=
 =?utf-8?B?dStsdVFsSmZNRk82U2U0YjFoRzVPdFptNjNja2llMWQ5YmpGekoyM2dvTjhQ?=
 =?utf-8?B?V3BlRDJzaVZSNTlXSFZVUWxYY01GdzFsZzBSRHh2NFV1UDhScTl6ZlVKb1lF?=
 =?utf-8?B?NlZHcGdpeXN3S0lSUGpQOXZ1UDdhSWFwbWZTbUJxSjk0R1VrdlQ1bFFTSTV0?=
 =?utf-8?B?QSs3Rm50ZGdsWjFJaXkxODh4MURCMzF3ZnRIcFloZnB6eHp5RG5Telh0clg0?=
 =?utf-8?B?blZ6WWlDU1EvOGdxNEF3S0ZrandRT1N1Wmx0dWgyVTcvVVBFZEdsVCtyaG5J?=
 =?utf-8?B?S3BmaWQzdm1oWEZISlNtV2FpVDZhSjQvb2N3VzhXbEFOakczd2d3TjA0b0JI?=
 =?utf-8?B?L0JKK3cvdjlCUkRoRWVjTnJhbVUvdUZTRUNPb3NqUUVSMkZHZ09CSGpJL2ZJ?=
 =?utf-8?B?NlZnWVpGS24xaUJyUkRiem9zeUJ2MFhCWHIrZ1ErQ2ZoWFhLYlNKNGJMaHhv?=
 =?utf-8?B?dll1cjNjOVBuTFlaU3llR0hYS2tiSlVlNERPODVDNFBJcEw0VjZydTc5NitZ?=
 =?utf-8?B?WGtham1MOVVrMXdGY3FTQkNmS2hBekRSK3ZSRGFob0JjVmUvTG5aT1g5M2RR?=
 =?utf-8?B?TG9Uc2I5cG4vMFJVTVlvcjl1ZWI0YllBbGVBRVVHdHM2WllyT0NQVFR6aFdt?=
 =?utf-8?B?R3paVENmV0N1TEd6QjdsR3NtNHVIR1ZONkRTdXBWeDhGUUFFZFFGLzNXSktx?=
 =?utf-8?B?R3oyY3RJOTQ2WE9sVDFEWHNMV2V4K04wYnF4YXFzT2d4UVFBVGhpVmUvYm9a?=
 =?utf-8?B?eGRUUEQ0QXpUVHk2VFVUZ2RaVkV1SDlNK0wvdUxRQkQ3N09zQm4wMFJHeFZZ?=
 =?utf-8?B?SnBsWkcwSUdhTDJHcklFNG4vdUwzSG1pdGtHYWMwRHVuSUlZdUN6R0ROWTda?=
 =?utf-8?B?RjBGdG5kQXlGeGgzSHNpaUpURWpkRE13ZUcyUk5Edm56S3c5YjgrbGJ0WGZk?=
 =?utf-8?B?STdYSk1kMC8vSlBBVEZTOTh2K0ZMSUI0YmoxTUdKVXZxL2VYZlhEeit1K0tF?=
 =?utf-8?B?dmI5OXZraWlrMmpWTEdDR2RCVEJMeUNzNWxKMi9FZVppR2Y0dUszOEhyNkE1?=
 =?utf-8?B?TmE0NTFqOVVsSkNYeXdqYWFuWVM4OVNnbDRKdEQrZFcxZzhUQi9xVW53QndH?=
 =?utf-8?B?aG9OMlUzY3VXWG44MWV4TVY5UTd5Ykl0Z1BDL0tVNVd6UnIybGhudVR3ZVFX?=
 =?utf-8?B?NHFlSnh4WmlHVFV0V2JqazRMamZwZldMYk82Q3BzNWtVL2Z1YXkzejZoMHRj?=
 =?utf-8?B?UjNXMXNLWVhpMVUxUG9hdUdPUk9Ob3hpT0oxLzJqYm82eUFhbHNwbUxHamoz?=
 =?utf-8?B?c3dSdWY2ak4rOGtSdldNSkhmemRMY3J5TFZ6SUwzZGdKb2lLdTVhcFNMZW9E?=
 =?utf-8?B?bEpLdUpFT1BRUFNYZjBJbUs4M2FGam9Md1g0NlFNU0N0LzJwT1kwM0FRZzA1?=
 =?utf-8?B?dHgzYjFhU0JmcWhYQ1Juam9RbDVuaWVBWWoyTlJweXZGVG8waDFNUWhqMjRT?=
 =?utf-8?B?dVVMVzRNYWxqWk5aU1B1dUQ5cjVmdHNhd3V3RTN1VUt4ZDhQR3dZMi90SmZ4?=
 =?utf-8?B?TU1mdng4NmsrcFVGN2h4cXZUSlFwUFVqVmJpaXhvc2RXNjQ1Q3NNdXhyaFh6?=
 =?utf-8?B?cC95eVM5KzNUZExGU2hBUEFyVzc2N3dvOHNVRi9xWUdLb2F5dkc3cWt4ZVVn?=
 =?utf-8?B?WDlxdFordTRmcXY2M29ZYTJRWUY1NjViK21UaERjak93bFRhVFExQlorZHg5?=
 =?utf-8?B?ZTM2N2k4cFVsZzdvbWlvaWl4ZEM4QmFMTlBjV0xibWlxNU5LQWt6UWpkbTNo?=
 =?utf-8?B?aVFNSzdTaTNvRXhSVk5oeVJycHhPTkZ4YmY3c29kQi9GRUFUekNVZWdSeEFK?=
 =?utf-8?B?dEJhZUlFQVc4bm1VenFpeVNneWRDL2pTTlBrZ1hkRTVsY3BFVEdmZkJwMk1n?=
 =?utf-8?B?eFhuemJxajVUbmhYNnE5bW9tVmU2ZE9KeHBTTFdiQjdUdUpBS0g5UEtjMUY1?=
 =?utf-8?B?NTVCcHM3Tm8rQTZPTm1NQjIvWWk3TXRjeXpGTHNQRjdRZHlQQmlVcm9XY3do?=
 =?utf-8?B?dktqOStkSHRoMVYvRUt5QWJPUkxocWZpcVVsNDRvOExYVFozMXBIMm1mMkU4?=
 =?utf-8?B?UnJZVHNIakRhUTRyeGIvcFNYYVBxeUdHMVJzcXBWV05EcTRaWUxJZz09?=
X-Exchange-RoutingPolicyChecked:
	Ayj51ri8fX3PXT/5if1zxezbCyTCS6AnXuRkHlVebitRk54E9yYjRqQfQms12DLbbwFvbITtCSfjD1ygbiYr7lzW9WxwGp5pWz7/E2BabMhvzBFK1jdig3E/WkCs8HAczBvlA8rTDi4OBGRJnDdz0luZmXBSJNYEd7Y2dM9PJ/LThCq6ul5GVNxi7LCfrLbP6GJShyMStDiBwwYyie/aj9shoC4rC7iV6IaBwoJMuM0z2RsfL0jIIReoArMeiwc0Ff3CZTKX+uashoCdBIpMA7aePJMTgpTtDIozEbkYFhoAuCRTGSA1zACGI2lTruOT0P05Lg4Ve/c8rpdHfXYMYw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e1273f0-cf8e-427c-8099-08df579ed3c8
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:52:58.2216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JfvbKE9a8Lt7ubwk3tqh8iaUAmH25nhxniq/QxDY8tluv+uXHGbls+T5Rts6/swR0kJtJYI1WJDGwHE//0P21A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR03MB007525
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX/LVYw7Kbk3A+
 nCAqxflkDbHSI2OdFUmOctprpFKCzpAHbO/g/Y0bi2ILUHdJDuaXLzmgDG9AxGtQAnFdKIMCKHz
 So/sPtn3VwT+M6V1M7uLrbYMw8BTnaR/b2vb6p4e0OT7FEfxLMsbIcTiGL9CWyYWTZwFmfOT3ho
 3d7OKEaWrEyNpl+0/drAaT6jnVpuHyj8tCU/fNGz4wuEQtdrWXwBP9mR2W/jJT2alxGhGZ2qZBd
 DL8vKMYI2YM4RhmisYcUTGLaBpIXVhV+fqNIM9vjObEoAtvW5D2PcXXa7OG1nEPNlmLJlkkeI69
 SGZDt3Bi28ilZPime0oBEBjmXHpec39yiPSkD9EblBUYqfe3P3O/+zOs719vtDG1RqoN5VvPm9B
 AuP6C5tcyFhC4Nd46XZHjU5Q0vwvOEfUEMSCAKujeJ5RhUTxH5p4JaQwNwf2VQyOTpmXdeuGJ2p
 20op8Js/1NLDlf1jG+w==
X-Proofpoint-ORIG-GUID: k2ZMIU00Ie7AFyKy2HhU0ilPlocx9HXQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX/uXtaQ8ELGD2
 +e3PfaUSthCTN0St+kW5Z3HovC1fOkwkNrDafg/DnQlF7tUr8IlUks/ZwhxJj1D5kXUNrm8/ZmO
 Rz0H6u2gP5EkgxKFqmaW9pTBy+L+u0ijIxHDWQWi9mgf9yZF89go
X-Authority-Analysis: v=2.4 cv=fqdJ914f c=1 sm=1 tr=0 ts=6b1c1c5e cx=c_pps
 a=0pMqp0B7/3h4ah4p3fuJNw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=v9i_eO2jhGo47hx9oSgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: k2ZMIU00Ie7AFyKy2HhU0ilPlocx9HXQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On Fri, 11 Dec 2026 13:14:02 +0200, Stefan Popa wrote:
> The voltage in the current/voltage word is two's complement with its
> sign in bit 28, like the current. The driver only takes the 12
> magnitude bits, so a slightly negative reading, which the offset and
> the noise give when the monitored rail is at 0 V, is reported as a code
> near 4095, about 37.5 V.
>
> With the rail off, 60 consecutive readings gave the codes 0 to 4 and
> 4091 to 4095 and nothing in between. With this change the same input
> reads -6 to 6.
>
> Take the sign bit into account.
>
> Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/adc/max40080.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
> index c6946eb6ff5b..21a282a7508c 100644
> --- a/drivers/iio/adc/max40080.c
> +++ b/drivers/iio/adc/max40080.c
> @@ -38,7 +38,9 @@
>  /* Current is a 13-bit two's-complement value (magnitude + sign bit). */
>  #define  MAX40080_IV_I_MSK		GENMASK(12, 0)
>  #define  MAX40080_IV_I_SIGN_BIT		12
> -#define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
> +/* So is the voltage: a 12-bit magnitude and its sign bit. */
> +#define  MAX40080_IV_V_MSK		GENMASK(28, 16)
> +#define  MAX40080_IV_V_SIGN_BIT		12
>  #define  MAX40080_IV_VALID_MSK		BIT(31)
>  
>  /* CFG.mode field values. */
> @@ -199,7 +201,12 @@ static int max40080_get_voltage(struct max40080_state *st, int *val)
>  	if (ret)
>  		return ret;
>  
> -	*val = FIELD_GET(MAX40080_IV_V_MAG_MSK, iv);
> +	/*
> +	 * The voltage is two's complement like the current. With the input
> +	 * near 0 V the offset and the noise give small negative codes.
> +	 */
> +	*val = sign_extend32(FIELD_GET(MAX40080_IV_V_MSK, iv),
> +			     MAX40080_IV_V_SIGN_BIT);
>  
>  	return 0;
>  }
>
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> -- 
> 2.53.0

