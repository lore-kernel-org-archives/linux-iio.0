Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008363;
	b=ZIpaXwSThU++xMxNsOrA0RfIkifn7O1POcvJP2P5JQA7/JS81YPRi4HskcBcE7T6FZG9
	 zwElUBo0Aha4yiuyv7E+K2T92foFpcksYTaDjUidvO/3dL0j47hfhMgfhi/Cbm/pFECiq
	 VhhrDdeh9sD49LFdzEPnebA1+X6V8e1VCUd1ljh6qmrIJBTTxFYx9GcQrIxfE4j5THJHY
	 RdIyCsf4Wvaawu3HQqGn1XxU/YHRTFhMk/hePYHYhr8eQW8w5T2EgCU3RYQ6MYB7Ek8LK
	 URVqE1zSocwfVHJDgfwEL1OY8YjCrLr/uG58Ug3sEWK2IWCKPrptDhE7w8/cnPTdaVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008363;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E/Eg7vIrl+nSkb0KdPRirycfbmTe9BymTE5eVvTMYdE=;
	b=M0fQCPc9+Ofyzx61MYicGl0H4gwKCJgJ2SsxpWWwQZPxCm+BU4CNaIOkY+CMt06gALSx
	 pnYv3O5GimxQNSMaCGyUAQpu3H2F5pzqgBfIKFXlmzdRM5BqYTCXLAheIFy+2k3GKZ0/T
	 JmI8dxmMIaZaItuq8/gJOeHoBxiz9jElLqH54zv9VuZrx0ZgCQRxv67D5rKcx9ESiQ97l
	 cHfyAbivefbRMLH500oFVsDEwW7yoDu10oxej9f/Xf296DYuSdTDv1ywuAdEZlYtc+f2G
	 bW64xAqHnWV7HQ3duDMpj5NsnZRQeWUL5+87k28eqS18Wwu7y3PwAKi7tOG/aZJP3Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="RcE/xcKA";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FTTqOGa2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7CA606A325;
	Fri, 11 Dec 2026 16:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7CA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RcE/xcKA;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FTTqOGa2
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGvERK3659697;
	Fri, 11 Dec 2026 11:59:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=E/Eg7vIrl+nSkb0KdPRirycfbmTe9BymTE5eVvTMYdE=; b=RcE/xcK
	AhsjTiSdGd9Rc9Kmc3Xqdnd5aYHEYci+Mk8/EX0g/vFPSeoav+zQjxPAwQM1S4j7
	gY1NCY0LeQl1BfhHHGZ65d74zb6BrdKDcRyAqdiN4ZfvCn0DhzL3IxNUyBLkW16y
	kn+jZU3d5j6FqmXkmg2nZU8k5lzjz/h3XDgy+GuOE+sPVVYYi2hlsV8MAsZ/BsRv
	/8riN0KTfLF4ji1kms119upxLso2VhjPRijhrQ7VTvPyyq9rNeTtju75tlAX0WMd
	a8qKc8ge1k1oZvyX7GeSrTBAVA80MEV4Rk6Dh+PYIGP8ZNEbRyqYhTOOC9D3PIKn
	fSm5jEI2yOgOCdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=E/Eg7
	vIrl+nSkb0KdPRirycfbmTe9BymTE5eVvTMYdE=; b=FTTqOGa2fOHZEdcHRNEFW
	Xk8DUy7ymRePcSlapuYLEGjpbUiS/DG5HB8eljWuvpUkz2J646DPtR4td+wlU4/Q
	DSrB/4duGsmtvCRx/cYDMUzG4uqSZa0bYlUdhPkuIlKMvUDDEjZV/79WdVFY2eCd
	MS9BF+49lByzNZZwtye2Sr5MRRDgMRLrNRCm23POOEbTmyXgWVgZvB/+JH6e9NE4
	/+3B9DgqBm0A4gVf1c/GjCOamsrNb+TZTiS1xjGDEBvoF54hpsBe1TT4tGfSmPF8
	S+lqNLQWTXFvYhZq0JRz7jg5DIxaQXAkcxLKo97nKSDHjMYh4/X0gKDIHdiBhnJv
	A==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010022.outbound.protection.outlook.com [52.101.46.22])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg7fs3kvn-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:59:20 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lllQU656uGscO4WpABeOVePEYWhXAIl/PL7ojulT8CHcXcwuIJfpz+So0IsiKLVjsVeTHUZEV2OIqVPUZxKFCL5dqWOphBlNwACh/eQKu5pGSKb/ID4L7GcRYv6N32cm/vkqBlGmYoeq1Pn28ss+FwYwZrMqrpbOzTKsqg2mzfD45MbkrxwMoT8TSCWlTpCbiOQwVSBr0TjrDcfSNhGWuS17D+vp98xTyDFScwBeU0vCc9UAEvJ2uPdebrgZj7YQC7pkhgQADd7x0oyTZ6nHy9lcr+Q7Q2makbeC4LTzzgZntNcQyI/2659dlXde6KD8QF1hnoScep7pTI8+iy0kfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E/Eg7vIrl+nSkb0KdPRirycfbmTe9BymTE5eVvTMYdE=;
 b=muKv0ptk4fJAIAM8jNl3g1TWRcM8TVSNf30ozch1/oAU0fXALjuuWvwrS1MKUUOb0XzWQ5LkK0cOPd5+QlZpZJ7I01YfNnFHTbvtN/gr86zImGnK4Wqsx02QxuYFLoD/0cdy3iU7cn1x3k/JxvDIrjZ2/bb0EDmXbuJlVloE4z/aZ7ct2pAkB07CKUTrxFHW94Z12AqP8fiv0KmXFAiZmmYRso5zUHdjuvDRTi1i0iZpNic9xG5cvRD3ugvCxaotTnOaXF+OawL9CTNGlx3oKgYIFiUrfW0xEz/6n+u+reZ+vljjSumhBTotJTUWVUhQk8VFADUteTHiEWjFQoDekg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA6PR03MB7805.namprd03.prod.outlook.com (2603:10b6:806:42f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:59:15 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:59:15 +0000
Date: Fri, 11 Dec 2026 16:59:11 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Yasin Lee <yasin.lee.x@gmail.com>,
        linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 02/12] iio: proximity: hx9023s: Wait for async firmware callback on probe failure or remove
Message-ID: <20261211165911.dac15802e7026937@analog.com>
In-Reply-To: <20261211153035.4095032-3-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-3-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MAD0EPF00000906.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::327) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA6PR03MB7805:EE_
X-MS-Office365-Filtering-Correlation-Id: dd14b11f-f518-47cc-a597-08df57a8166a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
 1jg2Cpxtu+Mzsn/yhvr8WJ2K3tTjJXp+E0u13+RRL1G5SexkuK3f5ikGXOOOoHnw+u45x5LAlMgi2L75//pI+ATY7/FPZHrNLr43VGzZg5mogLIctB4nypwF6zFtu+AHrHeHN57aAu2DatigwMuJBvFPukiFkNyK+tP8BmxqPMHYNjNKxHpQqjOUJAD3j4d1yJfoEeCyaMafV9sn7yg0d3ZIU/wPjS6kVZGeiF/7YyCIbgLE196nPT1lQp6XGJvxWIRUqw3N1nKAGN0cu6BtJrTeT4AGrKkXWP1+n6M87QqJS+Yc95yfBhf0x2c0T6nykhiK0j8LsCi7WIESsnyFQUqnPoT3TGJRn3AMSGu1sbq1I6ma/ZVL/IGl4w1mdh+SBkJR/a26/hcZTBNlPJ7I1Zclzl0B4nbVkDymxzd1bx7Jzi7ywmBIGzadsGLNDXkvDOc2Wn0CN69JET8VhPIx/bXL2VzWpwiSJTX7IGSz2iGkIOtCjAsMCaGCG3/AzjnB3FQvpK+FBfowuXFeE/1TO2L9VNiJ6DLbTjD8jkegLkNGj+BLoABDRnBZyXWhikzzjCInILHMxNKOl0o/kFXIG4+CdwwM0fNCXU367J6Lhh0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dWlVYWY4VnluOE5rU1J5WjFtMkVaSHZhZkxWRk95R1RwRUJMNUpqejNsendv?=
 =?utf-8?B?WW92eGJhazBkVlFZZUxtZ2t2WlpFM21ZV3JacjgxTm02SVo4UTBXUFdPL1dt?=
 =?utf-8?B?ckVRcFU3MUVVTG9XK0k2ZnhYQStYVk5KYVFTQ0FBdWJ4all3RVYzaDJyZVN1?=
 =?utf-8?B?UTlsbjdsSzlCeGNVaEloNDk5RmYwaTUyNzJ0RHdOVm96SWd2b2RPUWZITnNI?=
 =?utf-8?B?VXp1RThkdzVUemxSSXBxRzVIV1JndnNMajJ1MmQrZ0dDRHdSNXNZSEIzYmFk?=
 =?utf-8?B?elZKeUlKaDd0MGFtNFNxNGRlS3ZFS1dZRU9BY2V4ZjNhVCtRMU9JSkZsVVl1?=
 =?utf-8?B?dXZ2SytqMFhpR0Q4dWhIWUtpanBwNitzbXREaHljcnp0aWZBYk5KckNVNzhv?=
 =?utf-8?B?UWptU0krK1A3b3FhUW9OZkNqQ05kUVcwQ1BrSlNJU3RUaU9TZzI2MW5aZktG?=
 =?utf-8?B?eGplSlU0RU9pSFRTZWh6RTRCUmVOTGEyRDdEN1RQSnhpM3lRazlYSGF1c2hy?=
 =?utf-8?B?Z1c0WnRDZjVud3JiUTJyMUdNZmRBbzZVSU9Kdng0T3prV2U2V3NaZkNkbFFG?=
 =?utf-8?B?UWxwaHB2b1h6UGJhb0N5VWhBU2JpVXJ0cC9XMTlZRHJNcW9Nd3kyOXdiOXlG?=
 =?utf-8?B?Q2NzWGVnU0hQSVBqSGs5WUw5aVplUHRKanlpUXdGUzdDdDFZcDBEOWRXMlZz?=
 =?utf-8?B?Mk8weUZJczl1cEZEVXNDMzNhaEYrank0MVVoaWc1Q09PMWNoMi9ENnhDQm9r?=
 =?utf-8?B?QmlQRVBVZFFGODlLS2pmNjZHOWVjSVZjVDV0N3JmN3R4M2xHVzNwQUxlbi9j?=
 =?utf-8?B?NHVKSC9BSXVFdmp0djVIUUdZbEpLUWJuWmRtaFhpUjhhZ3FkQXhlL2xHWEI0?=
 =?utf-8?B?RktsbzhiSGljaWUrM1BLSGpZaHc3UjlZTkpHRVE4NEFOYkd4eEZHd2k1TGJl?=
 =?utf-8?B?YlVNdDgvNnZMM1hPS0pqeTRwQlhxRy9jelhCdUVMQ1ZuUjhDRWNxdDRIQ0tu?=
 =?utf-8?B?aTNRQ2loSzFGZmhaRllQK3ZnQUlzb0VCTm9ieWU2bHFORm1GNFYwSWtXMWFk?=
 =?utf-8?B?SGJTTXNkQ1kzbVlTTWlKb2sycHE0YjdYb3ZWdHpPWmJ1VUdwa0J3OU9nYStT?=
 =?utf-8?B?TVZxajNwQStQdWpLbzZRK1dWUkN3RmQralBvQnNMYmIvSEF4OGd3K2tJbnNX?=
 =?utf-8?B?cEl4NWxMZVNaS0pLUTVyVE9hSXVUWnNUNEwyTlp2Y3VKTFRXcFhLTTdYRW1y?=
 =?utf-8?B?dEljdWVyWW5EZ0dMUnlyQkVzS0wrUGs0VjlrZXBKUjBzZ2N5cTduSlFzTHpJ?=
 =?utf-8?B?UXo0ekYzaEZ0dVVsVGl5TmxNSCtNVVpkY3V0YjViRHVpNVpJL0EycEFKWEpQ?=
 =?utf-8?B?TmNpbW9TZTZOQzRhby9uYU94TjVsTzMxZmhCN3NheGdxNnFZNStiaFpoaWV0?=
 =?utf-8?B?RUtYVHA0NWxUbFE3aFRNS3crOUFTK05iaUdDN2JpV0ZFcG9vODc3T1gzVUkw?=
 =?utf-8?B?b3RRYzQvVG9RamRiTTJWRk9FWms0QlNHMVYydGIveGY4Wm9EaGc5UlQwUVJQ?=
 =?utf-8?B?Vm5HNlVDSlNKa3E3N2pLZVBYT1BSbjQvWmVQOVpLQXdoQmlTZFBXQSszcDRs?=
 =?utf-8?B?V01HVlFlSm5vZG9tUHhPWURrSjkrWVdOenYwWVU3aGYvQzd5ZkN6MExjOTZn?=
 =?utf-8?B?UjR5RnNmbSttRTY2NE9YNzJaUXY5ZHl3TVdwQWhma294S3BBWUpPRGdBeFVO?=
 =?utf-8?B?QTlYdGNhbmdCVU02bWUxcDRLVklYOEI2d1BVT1Q5U2hSNnQvOGRGNWFwdE9i?=
 =?utf-8?B?OFQzNDlXSmpUQU45b0dqNHkvUm9PZ1lLMENMY0E1V1lucHlHN2Y5Rk5UcmV2?=
 =?utf-8?B?eklOV2JxS2d2dTRHWExldGFHYmNSd1RwNVhOUGJocUVZVmxES0hUZm93SHNF?=
 =?utf-8?B?R0ZjT2liSlR3dWpmOE50NXd2SnBHcHovSjdYdVRvclRLMnB1ZEJZTEFVTkNW?=
 =?utf-8?B?L0p3dlk1aFNma1dzV2xKeG0wVEVjeVgvdGdlMzgzcjVPd1gvQzRoK0NSRlhK?=
 =?utf-8?B?YUZoRGxTaG9DYkJWTlZJemVpUWxsSTMraitMZVpLRTVWRWNyWkZyU0F2MnBK?=
 =?utf-8?B?dk1mQmpUNW1nS1FQaEpMbjZLbG9CTFc5ZnJuNU1lR2NSbXg2OERCa1lGU0Yw?=
 =?utf-8?B?T1ptUEI0VjAzSEU0d2t0dEdQUE9uQ0F2UUdKMWtXVHFvajgydXBIUmNvTEhs?=
 =?utf-8?B?REd4OHM5TVhsZXF6SzUycjNwVUlNV2ZqVXdMYlRzYkRqaHNuRFBUWThKa3hy?=
 =?utf-8?B?UDlxVGtLWFNQbzVBeWlmY1prbkIxRVhUMnYveDMvdmZxMk5xcmNIZz09?=
X-Exchange-RoutingPolicyChecked:
	Cpl4bVX36JyDrzjwh41E9U1blhJdW1K7REb0W1N/RPozERRSKfmmooy44oBFZij1qvTCO+kYxuSBoPmGNFIldSPa/eZ3FK1WXDQRMbUJgyJYfFFDFIXVf6C1f7jdw/Qzvb739iciVh3pquPIBgsM+7zD3/SkncNMTSeBEgXCn0yJ2s2rU+WHUmfUZHI2drcS7DElKqwpoLvdpJNlWX1xCZrORgJV4gb4k3y8eQsoHvK6IAFOrMseTalZ3ulB5tpA4OqVoyG7jvPV0zVVcHpEMqSlrQBup1Le7s9KDN10sfM/tRjQwajP8Q60ZZzSaoXIjsWal+JIB9krkQejSdrPJA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd14b11f-f518-47cc-a597-08df57a8166a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:59:15.3164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QPmAp3p+qHXMWD2Isrr9L+9nFnJZ/MJVCndk5Xah5uGWR07XRAIyfkNtXb2r+txQfAde0m1IBhr8MXhxbstpcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7805
X-Authority-Analysis: v=2.4 cv=Ccydd7rl c=1 sm=1 tr=0 ts=6b1c2be8 cx=c_pps
 a=QRdqWuRaZ29IqTB7rU1R+Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=i6wXh9fsxCTYwE3jtbgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: w-zkmk8V1q2AigzmLSxB3gOQ4lm9AYIO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXz3bC+rnF/Dzr
 fBj7fbwBM5Xrbfw9l0AYA7N8zXS37m1WykIqHwT/4l+YYyJB5MZAJnXsnKfOctLFJkYK5IFgmo1
 h0BvpMOjZkrj7pVV8l3dAqcVwS7RCdgMe+OFNApmj+NFL0ETOYu/
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXzixlUUgaZT4r
 BfFd7qnBN4WNj5XZ1YKHfR9z7jOUQvo+PHKjWUpxovQGJjzlS9BtKVyXFz1tiE+60hvwe3KLpfw
 5m0hQNIxpHNwloJNy+EgvcuFcfjx05k0piv1loNEm79aTy6pTQ9HhUM80tSxrGT1u9K1bmvw7nt
 GyjC7RGdVlfcxJmrBPuuGpKtxUTbuB3NNqfrBRQmNQPFOxsVvLYtetSyWvOUSm31vHBYh2wgEot
 1bK3+olLE5gQLqvTg3eH6tiHTGrpbd3Cl8MJUrjlb6J9ZkSsn5NFaHRD56aFiEVVDQwZBhTXyc7
 dPBDQLlNyNIiuCtEiuVFGcOVOfHX+zG6HThiRD5IU1WgOvMAvBcKJRw7MU2200LdrL6eM/4yBrG
 rxJhjJ86eyzgbcEQV6bo8de663/dqXcUYSn8aSkoVijh7N2yIxp0+LmC7e1kSVCXOH007k16ICb
 FLlomNl6mOakETYy3eQ==
X-Proofpoint-GUID: w-zkmk8V1q2AigzmLSxB3gOQ4lm9AYIO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0
 suspectscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:16 +0000, Lee Jones wrote:
> hx9023s_probe() passes devm-managed data to request_firmware_nowait()
> without synchronising with hx9023s_cfg_update() on subsequent probe
> failures or device removal.  If probe fails or the device unbinds while
> firmware loading is still pending, hx9023s_cfg_update() dereferences
> freed data and regmap.
>
> Add a completion signalled on every exit path of hx9023s_cfg_update()
> and wait on it via devm_add_action_or_reset().
>
> Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
> Closes: https://sashiko.dev/#/bug/linux-fab76b8c-543d-4995-a9b2-515c1ccb942b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/proximity/hx9023s.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
> index 4731d646c8e6..de2441feafe4 100644
> --- a/drivers/iio/proximity/hx9023s.c
> +++ b/drivers/iio/proximity/hx9023s.c
> @@ -12,6 +12,7 @@
>  #include <linux/bitfield.h>
>  #include <linux/bitops.h>
>  #include <linux/cleanup.h>
> +#include <linux/completion.h>
>  #include <linux/device.h>
>  #include <linux/errno.h>
>  #include <linux/firmware.h>
> @@ -135,6 +136,7 @@ struct hx9023s_ch_data {
>  struct hx9023s_data {
>  	struct iio_trigger *trig;
>  	struct regmap *regmap;
> +	struct completion fw_done;
>  	unsigned long chan_prox_stat;
>  	unsigned long chan_read;
>  	unsigned long chan_event;
> @@ -1073,19 +1075,29 @@ static void hx9023s_cfg_update(const struct firmware *fw, void *context)
>  	if (ret)
>  		dev_err(dev, "regcache sync failed\n");
>  
> -	return;
> +	goto out;
>  
>  no_fw:
>  	ret = regmap_multi_reg_write(data->regmap, hx9023s_reg_init_list,
>  				     ARRAY_SIZE(hx9023s_reg_init_list));
>  	if (ret) {
>  		dev_err(dev, "Error loading default configuration\n");
> -		return;
> +		goto out;
>  	}
>  
>  	ret = regcache_sync(data->regmap);
>  	if (ret)
>  		dev_err(dev, "regcache sync failed\n");
> +
> +out:
> +	complete_all(&data->fw_done);
> +}
> +
> +static void hx9023s_wait_fw(void *context)
> +{
> +	struct hx9023s_data *data = context;
> +
> +	wait_for_completion(&data->fw_done);
>  }
>  
>  static int hx9023s_probe(struct i2c_client *client)
> @@ -1131,6 +1143,7 @@ static int hx9023s_probe(struct i2c_client *client)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "channel config failed\n");
>  
> +	init_completion(&data->fw_done);
>  	fw_name = "hx9023s.bin";
>  	device_property_read_string(dev, "firmware-name", &fw_name);
>  	ret = request_firmware_nowait(THIS_MODULE, true, fw_name, dev,
> @@ -1138,6 +1151,10 @@ static int hx9023s_probe(struct i2c_client *client)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "reg config failed\n");
>  
> +	ret = devm_add_action_or_reset(dev, hx9023s_wait_fw, data);
> +	if (ret)
> +		return ret;
> +
>  	if (client->irq) {
>  		data->trig = devm_iio_trigger_alloc(dev, "%s-dev%d",
>  						    indio_dev->name,
> -- 
> 2.56.1.987.g2ec0ab4260-goog

