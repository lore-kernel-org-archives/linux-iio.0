Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004887;
	b=3YvvHl12pMm74xeZaXR/bfKb7rJvWc9AztTLvNQre+96lSeY85FDb9sC1GTKYbLA8V5/
	 1d/coamWznqBPL12VRKVBtcHfk1q0y0mecemoZ62iiOjMLm3YFEOWOuYf58s7DG+DgoxS
	 O/dUh0NmqOTXZQLLIPNUsVonXqaL+glO+Q363RCuQok90GRIt0aewxVda7Ao/S0SYivvE
	 0ez1WUkLupDjdZAUhbcwVR3DtdnewuGV/kAILxxmPJMUpbHeN93BC23bELI581mh0lDSl
	 fvVGwgHphpbA9jsk6WlU3Be4Rlxqc7UrpDF1fvZIBufF53jdvKpcz/YLSkF0w3/sFOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004887;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N1IBUPbNaiBWTJUC2upq2iAI+Z+pxGY2czNZinWrmuU=;
	b=EdbrZ2Lh0Ly8E0Bve9Ya2YgZWYdRpRwwJKQvPNErlgLuXvjo7tJXJwR0pF5yiBs1Wu/z
	 wA/Vg1gb3rTx2Xa/BbEZUpK4aC98CxaDgYZ2P6G6+QeSHUGxey00LypVd0N5VpVPEoEIk
	 A0lelrLE+ZkziH/eWxr44LBQQgy/sJZmsz9XMs4nqYkatPCwnLrxcFkaM6ZDUZt8m8eg2
	 k4nNg3+YMzzcysuXuyrarjHGATk/lI+qKlYX+ddtZV2dvOSyTC7mmIHME/4lvemy4fymK
	 2UN3eyCVQEDPSOE3f2LQTaxAoidOS25xVR1EFl8TrYCdB9brYUAFFpE+rApIe65lEcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bGRSCf0l;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=M5Ib+Gz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC301606A325;
	Fri, 11 Dec 2026 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC301606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bGRSCf0l;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=M5Ib+Gz3
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0kjB2204815;
	Fri, 11 Dec 2026 11:01:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=N1IBUPbNaiBWTJUC2upq2iAI+Z+pxGY2czNZinWrmuU=; b=bGRSCf0
	l3xpgKl+Q4CLItPAf40UBtHocltzoOPLiO6wJaKPhg4ba/+ZeuGrgcisPY4v1W1Q
	iwo4YLHuX0gv8bD59BxJzcDkUmtB3Nm2uwV4J+FJ4zqghZddZxZw1s9jaMNhLCs2
	m0U7JtxmPCV4xLHBQkt3vnJ+pTaNVbRoqo26j/YrtfBoQ1kl+pOoFsnsZgRH6MdJ
	Xg7L+Bb2y9hsOdzp8nxkCvXsQt0t2gSCDIptAUY+Tq4YDQJW0ol4vBgYDhv2t2Td
	WdIIHM3GblhnxO5Nof5G5ibglRSfbsCMNUsmAMPqlgjUtowPttcIcInHVitAcHiX
	j7LyLN4tx0bNgVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=N1IBU
	PbNaiBWTJUC2upq2iAI+Z+pxGY2czNZinWrmuU=; b=M5Ib+Gz3We0ERCphDVhPE
	8Vwb36kCzdgYLEw8/dqybbGZcfTdkmnK/AWJKeIxDwxaG7e8nb7trrAm857mSfV5
	OxycIyPyDEQ04znsaniGTj1YSstI7lY6aUhDMyo3i649AD80A0BupqjDt4AC46ai
	dFoOnr20DnvJ5WAlZ2iAuFKSrL2NB8ZustFnkesDX7APYniqQRWUx8Ccbi4TW6Bd
	NyZCDroye2WzQ+VDcVFShCm1ZHgf5y0FJUPbOwFn7sLuSUjXk5W6sN+aeuOiAWmn
	hImXxDZznW5K2nr78ZPf2N0dHA6YFVqkBR3X7npQ9LvSkjXIEjdwBbkuKhOYCT6c
	A==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012052.outbound.protection.outlook.com [40.93.195.52])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jgdma1rfg-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:01:24 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XNuwdkgeWBVNlw3ozPlNV0sYL9c+oyYEYbQdOnYij6LtOdykpZO4Nzr3Qw3bpQDNer2SrLS/5Jw5w/6fLmS1mIeqWx/l/zazuz5n2bHx0UUCzfvESdCJUJw/IFU2TUQRl8KEMlgc7wvAqg2vcwkgGzLHbcrTQVLdXO38E8xT5kO86sFNtCKiJzkhrnrpAoqdnX6GuGrt4KnnZTW6ciSZj3JPlz6PEEzY2ZvWDHKeSq/ZvjRO5G9QGD0ksXMXTzbiFqE2S6Lw2Bk7eJnV4WPUF1htat3AOfOzOm0lLkRH56cQ3yDYsXwmXnf+mNWq8Ro45/xol2TdQwkzW6Vej0rq1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N1IBUPbNaiBWTJUC2upq2iAI+Z+pxGY2czNZinWrmuU=;
 b=Bl+AH+fSRCaDppynye/KoIvhovDTvMVtwllXj8BOTf2MdO7wkEW/UAKRoYsyX00MWszw68VNwPFdPqWN0K7p4qlK4zaPYt1M04utROxZCHCrWBglR0kXJN/5YHfgF8BaDbbBn3t5eCKQeiSS16cN1F/UfwiRVn9yXy8df8Fx5d/VYhU9G65Zu5sF1fToDQPUuv9b/377rPkfEse7oBPd16QUwhrjBT3+Nr2kYzEs2VrNCBNHHsO+ErPQH0f7PCbpNEWa6PV9VHbwV2rW0UwErKpbzqFcvSmTIxrfJGFMnQDEampOe+4cgWKYGoHWasCWBzTm9BlPYx/QHSXxgvcfbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB5006.namprd03.prod.outlook.com (2603:10b6:208:1a4::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:01:19 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:01:19 +0000
Date: Fri, 11 Dec 2026 16:01:15 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Stefan Popa <stefan.popa@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, andy@kernel.org,
        ciprian.hegbeli@analog.com, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: max40080: add triggered buffer support
Message-ID: <20261211160115.cc4acc5b5a85db7a@analog.com>
In-Reply-To: <20261211111403.442252-3-stefan.popa@analog.com>
References: <20261211111403.442252-1-stefan.popa@analog.com>
 <20261211111403.442252-3-stefan.popa@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0143.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:51::22) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB5006:EE_
X-MS-Office365-Filtering-Correlation-Id: 74d81878-b8a6-4386-1930-08df579ffe84
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|22082099003|18002099003|10067099003|261022075727099003|261021123027099003|261009221227099003|261102123227099003|261009220027099003|261009223327099003|261009223027099003|261021121427099003|261009221727099003|261022113327099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
 x6iG9ThGBsbLe+VDym6CddpR/jJ8IxsxWSK/EbC2rDATpdRruKZ+thrAaFxK1tCqp+t/xAiMgO+DGrgXLmXGgK1gk836LQHP0ySZIlj4s2eGSdVprzrRE9afqfkgroBAUiSVXFojdrCHsDPZ4GlMx2K8XiH4Kp35rU06uE14M0AZNcrL/1r44DMiOe6nnZpRc+6kmLs2Ji8GwLy+jQXpyKMigBZvGItwK8TQfq5sAXGOHkZ+JkciEoQXpk51l0O0hz0SOXbFBOBAME9pPtDcFY0eP8K5OR8yN/kweazvNW20H09OY/T+2Zun9iDBKl2B3nAhtgqG25+PkDsi8II3nX9fPGEp5TFbgSZMmg8tcjNUDoRUGbez9zv39xjVIbxWA9zZa4qzeDH+AOmcXB9CBNayazceFJ+Chf3SQeXfCY/f4FANsFrCsTAAIX7R01qTJ3FRQYvGQD/Y4K4C/rgR+V/Vifbw/Vx5F3dHAcStP+jps7997DxH3xXSnWWgf1fYeSkyeWpwSl3DHm08GyXnSJrWdDROso3fG+nP4+D48Pxm4olJZJ7m89ibVMwWO/M+UqL4J8VzCOaoIejluYu6mggtY3IPZcKl1jtj1zwgMU5q7sht2Cf5yVSrNV0L557lzpr/RDa4CdNNbYu5Nn8JIlbqn5R0jUaBMrIob9pOLJE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021123027099003)(261009221227099003)(261102123227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261021121427099003)(261009221727099003)(261022113327099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eU9qUHlFak11SXFuMWh0ZVhNaUhnd2V1b21lNWNkbml5RzdVTzM3MmNaQTRZ?=
 =?utf-8?B?NGZIYXFSU1gyRFlZNHRwNENiczFzamxIc00wYmhIVTVlOGdrU2xQSUc4NWZr?=
 =?utf-8?B?MTgvU1BhUkdnUVREa2hIVTQ3RnM3NHN3VEdhTDZhQkp5SHd6LzVuU01reU1E?=
 =?utf-8?B?Ry9lZy9BVE1QVmlCSVhDUHphb2hoUXUzSDBBYlVhQkVsVkRVZFA3Tkp1ajZQ?=
 =?utf-8?B?aGlrQ1lzd0pUYTdCQ2llNmZBMTdIQW5kYXAxRkN5dlJPbEtCUjRaeWdMN3VF?=
 =?utf-8?B?cmkwTGlIR1hpenJSWURDY1kzdkxicW9GNE9qbDkxbzhrQjNCbk04UlZKMVV1?=
 =?utf-8?B?RzV2c2toNDhUZTdwd0h3UmdhcjVGeUlTbjlUT3lzbWI1S3krd3ZzdXNIYUxs?=
 =?utf-8?B?YkFTMzBOV3VPRURUQlcxcW00akJ0SHExZms5WVV3Vk1tVlRzaWRndFk3UjFt?=
 =?utf-8?B?cll5Y29rTHZsZUhvNHpVUXh6Q3B5ck5sS1FqK01xNjJRaWFkaVhCRFVKRnVx?=
 =?utf-8?B?VS9aVDZlYWNFaEI5dE9hSW5lU0xQam5FeDd4TVRtSUZreGNUZnVIUjNzZHMz?=
 =?utf-8?B?M0l6VW5PMDlydTBmZm9VZDdIVjlZa0JKZnBlZyt1ZDB0N0NVRUVoYThOTjRs?=
 =?utf-8?B?YjI1Z0cwZHVOWlFVUXlodWFmT0N4ZmNuK0xIamlWbU1SOGFaNTdOQmkxdUNq?=
 =?utf-8?B?NlRkcGZTNGpjMVE3OFlYVE5PcjkyMzNlOTlhbWJwc25pM01aR3kzSmlleWRn?=
 =?utf-8?B?YTRhckttTTBESkxPS082SnlDZkI1SXJMb3dDVFVsWlFQYW5ZRmphenZzcFVi?=
 =?utf-8?B?V2V6WFdRMzAvL1h1R2FpZ0dvR2N5dWdzTDVBMFpoeTZDc1ZaYVUrSXZiK2hp?=
 =?utf-8?B?K1JrWmhaRk96aVdJQXROeGtZejg3dVdMeUU1TDR1TzNDd25ncVlwRS9HRFdJ?=
 =?utf-8?B?RXRYbE50QnBueFRiRFp4ZDR2dDNiY2F5OWQ5QUM0NWFPZkpHa0tNd3JIdFh6?=
 =?utf-8?B?UTV3RzN3eDdESVhhbUwwR2tab25lYkc0WFRudE84MWN4aTFLK21HNFRCaCsw?=
 =?utf-8?B?R3dDbEROZ2FBa1JHcFRJSTNDWE9YbVhiK0JzWFpLbDQya3lsMnFGcVp1cE5X?=
 =?utf-8?B?cVhXK1QybEd4MGNCUDVLanBMUUVydHFySHM3cmVmYnBPdFlHcDE0UURpVXFl?=
 =?utf-8?B?ZkE3YnRDMW55T2dwRGhUUHI2YVAxRWRvd0JNUFJyUU93a0czRG5mS1NmU3E4?=
 =?utf-8?B?WnVudEY2KzBGZC9jbU8zcHpTVzZ6YVY1UUZ4ZDdmUW82UlM4UW50OEtqUTdQ?=
 =?utf-8?B?TXNnbnRHVThGR09qUVNOU2Q4SnI2dURxNGcrbHFlV0trVDM2c1ZFWGNDMkpx?=
 =?utf-8?B?NCtyNjNRS0ZUd3NTQW5ZRmwzSGJPaVFneEZ6ZDRQNm9jOE9PekVHQ1FMY2dv?=
 =?utf-8?B?cUozVkFTcThkRHF1b2pjV09jbGdDaGNUdW4rTzFIV0pkZUNLSmVUVCtTMldU?=
 =?utf-8?B?QmdycndVdFVnMVJVTG54VDZlRlJ2c1lOcys3VjlrWFU2b2p4bjBYNDk2eCsx?=
 =?utf-8?B?RGx4TFRiWGZocTNLai95YkRoRzYyYVZseENQQzErOWZ2YUtnSU80NlhMUUhO?=
 =?utf-8?B?eENQSFR1TTBON2VjK09CMXBUMHRSU3FTd09Ed3VsQndMQVNJVTR2WVR5MFRs?=
 =?utf-8?B?eVA1WXgydktxbnBYUDZNRURvVWwzM1lUbmdXZ3h4WTBoQ0pOYzIwbnFMK2ox?=
 =?utf-8?B?SElxUW1FQVRiNUZZdXFSNElrV0ZtZnBZaC9YUXdhRk93WTRlVkp5Nm1rckN4?=
 =?utf-8?B?ek1UK1ZQanJUa2Y2OGt2UkRKcmk2d3l5dEU1VEF3TzNVNndOamhnSmlYZ05W?=
 =?utf-8?B?TjVvWFVLQ3BpU1RsbC9FekV1aktPd2ZVdXU5ZXRSczBnd2h5RlJMUVNNSEdq?=
 =?utf-8?B?aXFORnE4ajd0RzVEQ0NvZTNMdGVqSHpKQ3o1V0FNWG9hUE9wVjRIbENGL2Yy?=
 =?utf-8?B?aVA1SEl6QXhZZFY2THc2RU9mTjdiVU1YRlpOZXVaTVNIUmozcXQwcVZwcERl?=
 =?utf-8?B?TVY2dmdzeTlLVk9EODU5R0ZYMUpJK1Y4d1FoUG5LWUt0U05heU1hOWROM1RT?=
 =?utf-8?B?aFdsVW1ZSDY3RjBtWG9BQVlzNWlkTVFieVhBcTdSbXlsZnducERXdGYzdDVF?=
 =?utf-8?B?RGM1SW5oVHZveGNOT0U3L3N5RnBYNzJVNGdGSisybzJUc24wWDBDMEdpdUlo?=
 =?utf-8?B?NEtLM1E5SXNUei9uM21KWEFGVW14Q3IxbXlCN0RxWGFSTklCQWhDeTMrQzd6?=
 =?utf-8?B?dXRqV2NkQzdRRFU0Q2FkMFE3bmZkWjc3NExEMDhHeWZmZkQvQWw2Zz09?=
X-Exchange-RoutingPolicyChecked:
	RHeQiO82Ih+oFNh4PNcH0pU6CWY3oqp99tXG9bIFrD5HYvj3KkldBgBkxktSRUl9u42rwtYqB+OZ5phAIWP1CuhaKSllEQPjwPOfW/1KQYvjjs8w9IPJYMTkqNrNM/OZskdpkqOYvn0uPLYlWU+tEn5Z6kcN2h7V7S1xFXOYUGi+g5fg3bYqT2aIYqGTZoy+Jtl3pUQ3rFj21HDEzOTyFofecLDqkJwuF/8qCiH/o/ydaualz9daoDRSU3ppr73HR5TZEcZyGRu8e7AVPX0CXIlLXxz8GRHLBo6n3w0LMLdWwrXfOzyOaf23HgqLfUVnOYYVIZ8d1L9LFTfFhxPA6g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74d81878-b8a6-4386-1930-08df579ffe84
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:01:19.2580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: robqfwyEq6QGENrsLhKgTxRAH1dWqHBno0+Gr9v6mKGZXQU9WT8aDwGIX8Cv7PJ4Pi3P7LPRUC1sFXRZCKvu1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5006
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX7mn+XhA422US
 4eFRkAKIyJJm2iYa4UK+osBp1icE2P07ye8QKXg8MQpUTFx03aNRw0H3Xw1plT4+qxA6Q1Qpgcr
 6HzMifpOQfZ7PEj+ajEgPvf3gqbhHIKwzHLrRE3DlQXUbhW/bMOHh8/aSApNsE0eR0R85aArOvd
 UNexQGmTN3gAXeYao7CNVP47jNtT1E1Kf+/cluJKP/G+uFVwiSuuFlRgKb9o1dXALwTNJuUwxw4
 P5Cju5NKwh0lsY2gPCPBoa0T0y3inP4bAqwWC1UzGvxszki4kGJ0FW4CB+AeR4+nOgArAxi7xfD
 m9872+9sSjBNsoMAMKB1yT3s/l/1Oh0LVSF01UHcp1QDe5oC14vIw1x/7TNgbOBMSS1ODCJZhyq
 xC3jLdhUfZ+swtDrSnqNOlZqG+zatcTzIqiMj31HLQf+pcq7vv0MD42gqP3uP1hwIGzV2QAJ7z/
 QagcDX7/bi4GfQ2eo5Q==
X-Authority-Analysis: v=2.4 cv=WvG+otfv c=1 sm=1 tr=0 ts=6b1c1e54 cx=c_pps
 a=OtY9ot+kQuHgQW+LdoSONA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=5TBK7U5xz8x6d1yZkV0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: QZTq5X0-rm4z8J5AzLwQgxxNRECLXTSn
X-Proofpoint-ORIG-GUID: QZTq5X0-rm4z8J5AzLwQgxxNRECLXTSn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXzMTmTyODrSmd
 1QIjrgkCbVw777CA2F5DnHdZe9Miv3MQumJZoXhxrKUw34d00XgF3kVkVmvraeiWnm1bHyDIa3D
 VKSpjxGDLKWdWSDgVuCYxjU4w8l56Qgr7MkHmc2Dkx+QT8XN6yoV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On Fri, 11 Dec 2026 13:14:03 +0200, Stefan Popa wrote:
> Add a triggered buffer with the current, the voltage and a timestamp.
>
> On each trigger the driver starts one single measurement and pushes
> the resulting current/voltage pair, the same way a direct read does.
> One measurement always converts both, so both are captured on every
> trigger and the core demultiplexes the enabled channels.
>
> Reading a raw value, and changing the current range or the
> oversampling ratio, return -EBUSY while the buffer is enabled.
>
> The sample rate is limited by the I2C transfers and the conversion
> time. Measured on a ZynqMP based board with a trigger faster than the
> device, the buffer delivers 136, 131 and 41 samples per second with an
> oversampling ratio of 1, 8 and 128.
>
> The device's own 64-entry FIFO with its ALERT_ interrupt is not used
> here.
>
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
> ---
>  drivers/iio/adc/Kconfig    |   2 +
>  drivers/iio/adc/max40080.c | 101 ++++++++++++++++++++++++++++++++++---
>  2 files changed, 96 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index 560f7c16d84f..a74610769745 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1199,6 +1199,8 @@ config MAX34417
>  config MAX40080
>  	tristate "Analog Devices MAX40080 Current Sense Amplifier"
>  	depends on I2C
> +	select IIO_BUFFER
> +	select IIO_TRIGGERED_BUFFER
>  	help
>  	  Say yes here to build support for the Analog Devices MAX40080
>  	  bidirectional current-sense amplifier with a 12-bit ADC and an I2C
> diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
> index 21a282a7508c..19ba2fc3bb57 100644
> --- a/drivers/iio/adc/max40080.c
> +++ b/drivers/iio/adc/max40080.c
> @@ -12,6 +12,7 @@
>  #include <linux/bitops.h>
>  #include <linux/cleanup.h>
>  #include <linux/i2c.h>
> +#include <linux/interrupt.h>
>  #include <linux/iopoll.h>
>  #include <linux/math64.h>
>  #include <linux/module.h>
> @@ -23,7 +24,11 @@
>  
>  #include <asm/byteorder.h>
>  
> +#include <linux/iio/buffer.h>
>  #include <linux/iio/iio.h>
> +#include <linux/iio/trigger.h>
> +#include <linux/iio/trigger_consumer.h>
> +#include <linux/iio/triggered_buffer.h>
>  
>  #define MAX40080_REG_CFG		0x00
>  #define  MAX40080_CFG_MODE_MSK		GENMASK(2, 0)
> @@ -292,17 +297,26 @@ static int max40080_read_raw(struct iio_dev *indio_dev,
>  	int ret;
>  
>  	switch (mask) {
> -	case IIO_CHAN_INFO_RAW:
> -		if (chan->type == IIO_CURRENT) {
> +	case IIO_CHAN_INFO_RAW: {
> +		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +		if (IIO_DEV_ACQUIRE_FAILED(claim))
> +			return -EBUSY;
> +
> +		switch (chan->type) {
> +		case IIO_CURRENT:
>  			ret = max40080_get_current(st, val);
> -			if (ret)
> -				return ret;
> -		} else if (chan->type == IIO_VOLTAGE) {
> +			break;
> +		case IIO_VOLTAGE:
>  			ret = max40080_get_voltage(st, val);
> -			if (ret)
> -				return ret;
> +			break;
> +		default:
> +			return -EINVAL;
>  		}
> +		if (ret)
> +			return ret;
> +

It looks like the move to switch() is really unrelated? I would either
drop or move to a different patch.

- Nuno Sá

>  		return IIO_VAL_INT;
> +	}
>  	case IIO_CHAN_INFO_SCALE:
>  		if (chan->type == IIO_CURRENT) {
>  			/*
> @@ -338,6 +352,11 @@ static int max40080_write_raw(struct iio_dev *indio_dev,
>  {
>  	struct max40080_state *st = iio_priv(indio_dev);
>  
> +	/* The range and the averaging must not change during a capture. */
> +	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +	if (IIO_DEV_ACQUIRE_FAILED(claim))
> +		return -EBUSY;
> +
>  	guard(mutex)(&st->lock);
>  
>  	switch (mask) {
> @@ -425,11 +444,24 @@ static const struct iio_info max40080_info = {
>  	.debugfs_reg_access = &max40080_reg_access,
>  };
>  
> +enum max40080_scan_index {
> +	MAX40080_SCAN_CURRENT,
> +	MAX40080_SCAN_VOLTAGE,
> +	MAX40080_SCAN_TIMESTAMP,
> +};
> +
>  static const struct iio_chan_spec max40080_channels[] = {
>  	{
>  		.type = IIO_CURRENT,
>  		.indexed = 1,
>  		.channel = 0,
> +		.scan_index = MAX40080_SCAN_CURRENT,
> +		.scan_type = {
> +			.sign = 's',
> +			.realbits = MAX40080_IV_I_SIGN_BIT + 1,
> +			.storagebits = 16,
> +			.endianness = IIO_CPU,
> +		},
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
>  				      BIT(IIO_CHAN_INFO_SCALE),
>  		.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
> @@ -441,14 +473,62 @@ static const struct iio_chan_spec max40080_channels[] = {
>  		.type = IIO_VOLTAGE,
>  		.indexed = 1,
>  		.channel = 0,
> +		.scan_index = MAX40080_SCAN_VOLTAGE,
> +		.scan_type = {
> +			.sign = 's',
> +			.realbits = MAX40080_IV_V_SIGN_BIT + 1,
> +			.storagebits = 16,
> +			.endianness = IIO_CPU,
> +		},
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
>  				      BIT(IIO_CHAN_INFO_SCALE),
>  		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),
>  		.info_mask_shared_by_all_available =
>  			BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),
>  	},
> +	IIO_CHAN_SOFT_TIMESTAMP(MAX40080_SCAN_TIMESTAMP),
>  };
>  
> +/*
> + * One measurement always converts both the current and the voltage, so both
> + * are captured on every trigger and the core hands out the enabled ones.
> + */
> +static const unsigned long max40080_scan_masks[] = {
> +	BIT(MAX40080_SCAN_CURRENT) | BIT(MAX40080_SCAN_VOLTAGE),
> +	0
> +};
> +
> +/* One single measurement per trigger: a matched current/voltage pair. */
> +static irqreturn_t max40080_trigger_handler(int irq, void *p)
> +{
> +	struct iio_poll_func *pf = p;
> +	struct iio_dev *indio_dev = pf->indio_dev;
> +	struct max40080_state *st = iio_priv(indio_dev);
> +	struct {
> +		s16 current_raw;
> +		s16 voltage_raw;
> +		aligned_s64 timestamp;
> +	} scan = { };
> +	u32 iv;
> +	int ret;
> +
> +	ret = max40080_read_iv(st, &iv);
> +	if (ret)
> +		goto out;
> +
> +	scan.current_raw = sign_extend32(FIELD_GET(MAX40080_IV_I_MSK, iv),
> +					 MAX40080_IV_I_SIGN_BIT);
> +	scan.voltage_raw = sign_extend32(FIELD_GET(MAX40080_IV_V_MSK, iv),
> +					 MAX40080_IV_V_SIGN_BIT);
> +
> +	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan),
> +				    pf->timestamp);
> +out:
> +	iio_trigger_notify_done(indio_dev->trig);
> +
> +	return IRQ_HANDLED;
> +}
> +
>  /*
>   * Configure the device from the cached state. The device powers up in standby
>   * with PEC enabled (CFG POR = 0x0060), so PEC is kept enabled throughout.
> @@ -545,11 +625,18 @@ static int max40080_probe(struct i2c_client *client)
>  	indio_dev->modes = INDIO_DIRECT_MODE;
>  	indio_dev->channels = max40080_channels;
>  	indio_dev->num_channels = ARRAY_SIZE(max40080_channels);
> +	indio_dev->available_scan_masks = max40080_scan_masks;
>  
>  	ret = max40080_init(st);
>  	if (ret)
>  		return ret;
>  
> +	ret = devm_iio_triggered_buffer_setup(dev, indio_dev,
> +					      iio_pollfunc_store_time,
> +					      max40080_trigger_handler, NULL);
> +	if (ret)
> +		return ret;
> +
>  	return devm_iio_device_register(dev, indio_dev);
>  }
>  
> -- 
> 2.53.0

