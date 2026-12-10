Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796907270;
	b=Sxjq9xc0bg2kqcsWqOdyGIqwOU4mZcKByYfeE24/SfC3v8kaDez1omnGI4QlAd7qREwP
	 1F7Z2xYFzstY5E/n6dnuP/O1phpcblb84a30hEKG/qs5jGJ4ALYCtmo1E2IzEpzOeguCB
	 qN6qKRk3lG8UeGlj2lLkAymBT5cfFjnXa0ci52LXBUlGKDEN7CtvV6Yl+2dM8ZyXHOCW9
	 E49E33MrN/yf6uuNl1X6976wA65T39dnXoCGu2osrO4Sbtz+mOX5SnNnc8EAyMaSvVIjT
	 Zf8kJa8rPseTWb4xMhmIwYFqxkCRcZrzOipTGhcW53JM/67LFReQaKGrNaAmpuEQYzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907270;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=42BN/+esXmbZzzlMPZuyBpb3/b0Q9q8wrolgONsBs5I=;
	b=pVfSzeHbyQoAnwDxbYdDQSD3a+tNEaGTkCHedu9sNzXD5dfbD95UxvYW9GQzMHKBeysM
	 Zt0JzSr/vexWnLJOU/hpt4BJac9kSw6VaghDcTTyVtgLTJdJt9lRgA4RDnBhYE1gCtV8v
	 w+7XGDvFsI72anRMUh1WSCPwk7uQG3o8mJOIRU1/J8VVwAUGh7JSVB1Ef672yfvNXop6k
	 x/Xslc/qvYe88x/N3KaMOXzSSQMWIBPgWF68Qikr+aX6KPp4inBPRxVQKV4ojcTvr32DC
	 2DvP/psodMDUlbnF0JH36YKYWRd0WPNQjHxsgcAA0pQ10Cj0fKJj3XWlpwZaNAjWDTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dPc2nyaf;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="I/Lax+FT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CDE606A31A;
	Thu, 10 Dec 2026 12:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dPc2nyaf;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=I/Lax+FT
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABwuFl1973835;
	Thu, 10 Dec 2026 07:54:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=42BN/+esXmbZzzlMPZuyBpb3/b0Q9q8wrolgONsBs5I=; b=dPc2nya
	fBAqze8wKBXuFNNwftfpMNXYnEfzY/RTrKdqEmcy5K1UBTWhPN/CjLmdhiFHOL5/
	MW+TBHb4HqLErBzv15H9YmZUgD8vQIS7U99bXGhsc6sZo9EzguxtMiAm2sZlKUE3
	DOLb4jetc9Wg1v8CmhFJ9eEZyCDXycyX6YCABAGMhyU0S3VsMuadaEO5LDQBH8oP
	RZNfy6XNtS81pXf8B/SVJt46yaSkDKdK1UyGJl+SlT6GDKxeH4Yp7gMQPm9CeHIc
	LVWWWBTfmiwqtWlwRhUBvRqCsULXShKNoFsO3sLVUR9YlcoKt4Mgx9mM/6U9bNJL
	c9KhOYomo7HHhTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=42BN/
	+esXmbZzzlMPZuyBpb3/b0Q9q8wrolgONsBs5I=; b=I/Lax+FTzr5kc8iiSgTEF
	4q0GE53j52eatfdZrFOo8Pc8xR4BuJanYTwXlp7+jTdGrGGCb7eOE9gW7VfLtU7m
	af9hzPYssZNGLc1YknAo5CM6efkSrD+P1fQSafqn2Hm8rB+UPthkD0JK5aLx0l+k
	5Nv9YSEc3J060m0UtX7S3N6EjfDT15RPonuQyecp0NUBgeOwuQAJalUm5nXCu35m
	IpWMGFW8tEtYejcIcGtVFvfgqU+pwoDkDuOVDZqbyFjKpm7SZ3F5NTHEughFbOXY
	GV/dw9cX3cIZ85xdbm0pwQlPK0pi2Nzryr8U05BFMAGYryu5b8H+/FxN5bJ32myh
	g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010058.outbound.protection.outlook.com [52.101.56.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jev479qmc-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:54:22 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UWdp+jQYcJJdVylaFOr7xEnLebL6WWlUahu9qwwJUm/JZ8NHRpX+0jZST2Q/+KjdOhzlRFJ1eZliEewKP70huEo09MqtUtbUcjWw37P32quXJayAq5Juv5pT1+bDBQSCrja2SedWXlHWtG461zwOKx0+4Pftg9MBN4FIAD57Y0VKDVsD/nlNJBwolxtSxexabh08/U3dKxLZ347yCqTArCUJv/sLcvLAmIPYOj6Yiwr3O79GtKeAdRt8Je7RpCXLhInyH4QQEJUReCrJj4WZwNDakzU4EP2R4q6q2TtwtB1W7R3ISRaz9UojvbsBNTqfSSrB+Ono1e9S0eDHnPrwDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=42BN/+esXmbZzzlMPZuyBpb3/b0Q9q8wrolgONsBs5I=;
 b=TnpEYNEopiFrZVr2QaOowQiEHyeMF0Y9MaGbCV9KWO6NMfofr/bs+Mf+ggxd0en2InXPj8JEYpXxxOgsjwEhdEwrJzNLJrEx0zMTRwnQTRg8VRRUbvnHWMBm1HH88tV/lY/834TbkE3IVZwgZSfKmSxhnWg6w1G+z5yad/VeblkwDcIylU4/d2nb30d7G0VBpMLQ1KQ1v191ueT+pQkj+QHfj8+mzpH7wyD9FlKWoqhoGzm6xnmha8HDWe3BPQNr3Izprc2Gvox/XZIuLsQi48YTcHdS/MLqtvJE2znw1EWH/WWEs/d13OhF0N6fpfEDKfg+mwvROe0lXXS4TZ7DZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA1PR03MB989231.namprd03.prod.outlook.com (2603:10b6:806:4dd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:54:19 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:54:19 +0000
Date: Thu, 10 Dec 2026 12:54:15 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux@analog.com,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 11/11] iio: adc: ad7793: add firmware support
Message-ID: <20261210125415.08176bf2ea81bd21@analog.com>
In-Reply-To: <axbexYpnbjs3hhGk@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-11-0fd64abe73f4@analog.com>
 <axKuGWDVqze8JLqq@ashevche-desk.local>
 <20261207142129.4a743524a987353c@analog.com>
 <axbexYpnbjs3hhGk@ashevche-desk.local>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA2P292CA0018.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::8)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA1PR03MB989231:EE_
X-MS-Office365-Filtering-Correlation-Id: fff59898-c504-48f9-2fd1-08df56bcb477
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021135927099003|261021123027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 zHZv5gc7ab7E68QZrqNPDJEr9i43sLTTsTLWWNrP2YsoYEEqzmRvwF01gMNHCfXuSE65vAeisNDoqJ8i3/Ukv18/o/J4WVghqvgeg/UvrFniDjlxmk9EfBrPGQXYpRWT2kmTubUvHobet4laPvOloJ/tn/e29+28RnkjWTFHkuYCFpYuw6ve5QLFulcW8n1wsSjnznu3obBugY62Jzu37fx57FXerTX+U94s5zNblhj+X3APvU5XCMDf20opjDuKSwNa/d1/v8lG119C5rLKOOL0AfKApH0wKYnF9YzOmDhYerlyPwBN/HPq25EHHCmnTGOGLQL1UX8zE09EQE1z+TZv8CR+oV0ue8bl15DQai4gqrzHz9C3X849yYbmg+ynJU9hq5A08KuOPuE+ecEuWOJTWLMsi77+zu4KDqan3woI5v/UwfEY/OQUdXlsoWTZ/P++dDWlRjTw5q1+34EPgFFsBKMstQjKLCygNqs4r66D1zTPJaCUaHLiQKC9mezPTPkNqqvljDCw/8k4GGcsvzRCD17w5fiMpI4zhKZ9AS65AQOr5FVaVXD4+IjnvF34lFrlKbJklmUwQUrsAsL1B5jDQDrXK4kOfvhsQZG4vGaJUmSAbteb9eIOucj//lAjAZKRSzzq3ybsxY1F8kjonOZbfKYQwmwjnDb84HngGZU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021135927099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ME45MUZ6a21KUnFzV0NiMGg3Y1ZxUDNyVjhBWHpXa1RDOU5lRHY1UjVhUHZL?=
 =?utf-8?B?R3EycHVMTWpNWTl1TTJPRFVLWUc4dk1vNUJkbEtScnBydUJ4L1h6cjlCam13?=
 =?utf-8?B?TU8vZGI1NHJaS1dKbjNCN1R6cmwyQytiVE0xSHF1Q0xvdTlvSUtJVTluWitj?=
 =?utf-8?B?YXVIVVJlcEw3ZkpGUHdZemRyQ3lMdTJmUVo4Ty83MnJENGlIc1VVMndjK09p?=
 =?utf-8?B?ZGE3dUtzR0M2QThicEV5QW9MWnZHeWlmZm44bS9JS0dwWk41Qzc5dy9aUU1V?=
 =?utf-8?B?VXIwNW1pd1BlcmF2R2VCeGhEVTFydHkyOW9UZVVmdlFTMVhwb3NMVVZIVFRN?=
 =?utf-8?B?M2ZOYW93QWNJOHZGUXhTazVwVktzUk85dGZFT3AwYWs1eGNBUGZUNU50QnBE?=
 =?utf-8?B?bW9ESXlFdmxTc1dtbkNUVmNDK0FqMlVWYjdkc0VJZ3BkdDYxcllYYk1USFNl?=
 =?utf-8?B?NTFaNDNMWU9jRVdUcDUzWUZKamh4YXluUEN0dk92K0lxM3NlN0JaMVRpb0I1?=
 =?utf-8?B?ajlEQkU0aGNJQ3J3YXRlTUNZYzdzYUtQU3FBVW1YVzRsYXBpd2JYR1BiY2hX?=
 =?utf-8?B?eW80OHhsNmhaRHpEOEViSm1SSnEzaSt2VElzWGlNM28rWFFvQkFaSHZlNEJO?=
 =?utf-8?B?TVVWdWppZHlZUEV4NzJYSGs5aU5FMjBNNjlmaEU4MXMxYTNKWHVsSU5ROTNz?=
 =?utf-8?B?WnNKanNxWEkyVDhVdmdWSGpnazdkUDRROFFrVm5MOEt4Y05OY1E3RkFySGdF?=
 =?utf-8?B?Y2J0LzFsMkdCK3dJQzdLQklFMURsc2pwQ2p6T1ZyaGNSallFVFdsZDVUVHl5?=
 =?utf-8?B?bFVBSHZwNGRlNEYvU25PSjhINjFCV3l1WHBEQmtXNDVyVkg2TzFMNVVrM29N?=
 =?utf-8?B?TktIWkFQN1FTaUw5QXE2elUzOFdYNGFRWmREbUdQTEduUStqczE4K2JoUnBU?=
 =?utf-8?B?aU5hSE5ZTlpmNDFpY2p1YUtjT2k0SU1pbllLdkliWlhvVThlRTZNZG4vQ3lN?=
 =?utf-8?B?cndTY1NvUldLQjFPVU4zZGE2bGdyck5vbUZRd3ZSd3dBbDJlTXpsNkZnczla?=
 =?utf-8?B?SitkaXJhc1lOMlJTd29rOUV2SzJPeHNZNWtCZkdRZDI3QjR5eGxFUXN3YmZo?=
 =?utf-8?B?VlFFS29Xelo3aEVPVFhHa0ZuR25ZZDZWcm5xekl4SXAwN0twd1NtdDViZ0tQ?=
 =?utf-8?B?ZmtPRlBDbEZYVlRETVRtaldHc3cxZS9nVlorYW91dnR2Vjg5U1kzQTQ3WUs5?=
 =?utf-8?B?cHVrS1pMT3FmbTlyem5pdWNPQ1YrbHd2SkVEa0FNbWNQL3dZL3doK0prNmdS?=
 =?utf-8?B?YUdYUGpqaFBPRkV3T2kyQ0pjRDdmcDI2d1MzMk5ETkQ3NVF5ZUVEcWxnRjJU?=
 =?utf-8?B?OElWalN2NXdXQVErTk4zaHFDYWtKN2hkcHVjMWR3ZUFhQnRhZVZOTzd6L0hQ?=
 =?utf-8?B?MU8vUThMcHhDVXlFUE5tdUhUZE1YaExBZDBpeno5Mzl6enZiZGw4bnQxSWV4?=
 =?utf-8?B?Y1N4OGtmbjVKY0N2OFpQN05WK2xaOHV6VnhoTG1mcGx1ZDVNakorRm0yOE9o?=
 =?utf-8?B?aTJUM09DQk13emxVRFk2L2U0b2Y5STBWQ01zRWpSZFluQVdERW9DVm5WMkU2?=
 =?utf-8?B?dVpqbnBKQU82bERDS0RyWHRYK1U4NUV2M3JaU040c0FGdlFINHZZT2ZMUUNF?=
 =?utf-8?B?T0xXdnRxVTlhWFlkb0V2MnFtckFhemQ2KzhVWkR5YUhjTE94WG5ESWszQTND?=
 =?utf-8?B?MnpLa0ZPa0FpaDh5b3ZGL2ZpcmpuZUhweDd3UnNtWndjaG9pWUlSR2FRT2FO?=
 =?utf-8?B?RVBJcVdwVlJPWGYydkxRdE1BTlNnMTN1Z051NzR3blZzZ0oyaXVHakJQNGQy?=
 =?utf-8?B?QkN4bGdDblROWk81dGU1VXhRd05GZUh6K1Jlc1JYOTN0WjlBUU5OdkJqQ1Av?=
 =?utf-8?B?UUl2STlWUFU4anB6OFB1Q2w1Z0JNbEl6dkZPTGgrQTFGVFI1NUljTW5rOTNt?=
 =?utf-8?B?S3VUL1JLaVdsa05CaFBhTHZrUThWL0Q2VGZaNU5uK0Yzb2w4RnZGRndtSGdz?=
 =?utf-8?B?T1IyOEtoa2wzYzRNZWZLUHNkRSs5MXZVaEFTdDhrMHRXN2tKL05jUlQzc3pm?=
 =?utf-8?B?ckFCL1BvODFwcUIwN1Z4cWZUaFZOSlQ1Q0gwVEE1eFBtbnVhbzZkYXppRGpw?=
 =?utf-8?B?UWdROGhkendTZ2dZZ1FSb1VxRmtWdHpJa3hGVWtNRUtERWo2c3RsTU5EUmJw?=
 =?utf-8?B?dllHQWFHSzYvQkpBVCsxUTZBeUpkRFNJUXN1VTEya2phZXY3SE9XYWtER0xw?=
 =?utf-8?B?bjBialZORXJ3WkYydS9zeFZNUmdwUktHZGtTbld1MDBPTnNYeTRLQT09?=
X-Exchange-RoutingPolicyChecked:
	oopd4zundqVoEUaf6uwgRU3hGvbdxLg1GxRk7OhM4Kjq/ac6lrUJStJaxm/Xcfe4kYQJHiHuEUyHHRTCOKlBVOlYf2vAB7UOt7mEtgOBh09E/YVnJeLUv182aoMGqnPNSAPdPox53VBYwk7aHDfTJFXSDQgOtMn5eRWTBqG5zgcqc+aeD3Uz0vI/Ry30FB93y+ZLjcPFC8MLuc0b32MplMQSkWweeYcXWWFa5ffICzBva0dytyKr4lpFmFHRPbBz8yX/gWIbhG6igGAArUiJ7MsiG++aGXlc9XJYZBuC1mlBzoY/eP89WKOuMo6+D4xfCyUh/48eo3JnCm4AIlBRHw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fff59898-c504-48f9-2fd1-08df56bcb477
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:54:19.3348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bFvpWzaUwBD3oltiMd79n8EsR6c70dZuxWFKGv+68Vaj+vSPkF3Iajbi66Xf61zepuHOi32JRmJmK0Ws35ZAuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB989231
X-Authority-Analysis: v=2.4 cv=CeOdd7rl c=1 sm=1 tr=0 ts=6b1aa0fe cx=c_pps
 a=0NiyxO+pn7gKe2yT6URb/w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=X2_gGmgiXY1S_SXWifMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 0mx62XMcxvjPJWDaUSfP_Nc9cZ_Xvosa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX+Pm/w8eGR33G
 EXw14bVtAFtk9zc7CAeF2phVqO5ZS2P7D69xmfEI/OPnlQQHqpZaImbttHvKu7UmXpmjE6efRPe
 p6rxu59qxFAq8wH2OfT/Q5GO2ialx+iOWUCwxPaf0lgygrYsOt9Ksekx33npX2JZauAHgYwoHKr
 Qe4Rs5KosqaZAKvn+YgoR1sN7jVjUqqQWROwEk4klXIRZFjf8AwX1yvZV8Wc0TjVNgDGafQc6kk
 kNOHIY9drFM2sb2/IJVS+MI7E3Wyzs5SBhnWvTtHzpO+Qj0Vam91LWbEP+Mrucdu69Jd3QpEx55
 TJoVtECYzKBkNdK8VJltL9e5SOHXFCgUNyYQQxC1cdNGYBCtPYxpNE7aQ0OSkcVAQqukhKfEOCT
 VETG5FpyscTm4Ku1Sh5LWhn2u7A2qt0zlA/SNxvvyqfKBw/XExMy9QqsMTxxGhydIQ+j3RLqr9/
 g8Rym2LZ0rt1Bxcxndg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX5mrK1U1PORhT
 Qj3n3R7l8q9Btz+eUo85acrNuZgX+bcq2oT4amk3JWnKobQca+qZlZ1tbAeiP9ZCSWX7b1sbdFU
 bG0vM56kvkSNVV1+R/BXZzepoGsdzVm3Nf9z0jMi8nIpRZIBii6+
X-Proofpoint-ORIG-GUID: 0mx62XMcxvjPJWDaUSfP_Nc9cZ_Xvosa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100051

On Mon, 7 Dec 2026 18:28:53 +0200, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 02:21:29PM +0000, Nuno Sá wrote:
> > On Fri, 4 Dec 2026 14:12:09 +0200, Andy Shevchenko wrote:
> > > On Wed, Dec 02, 2026 at 05:05:43PM +0000, Nuno Sá wrote:
>
> ...
>
> > > > +#include <linux/clk.h>
> > > >  #include <linux/interrupt.h>
> > > >  #include <linux/device.h>
> > > >  #include <linux/kernel.h>
> > > > +#include <linux/property.h>
> > > >  #include <linux/slab.h>
> > > > +#include <linux/string.h>
> > > >  #include <linux/sysfs.h>
> > > >  #include <linux/spi/spi.h>
> > > >  #include <linux/regulator/consumer.h>
> > >
> > > >  #include <linux/sched.h>
> > > >  #include <linux/delay.h>
> > > >  #include <linux/module.h>
> > > > +#include <linux/units.h>
> > >
> > > No. With so many additions, please cleanup the mess first with two additional
> > > patches:
> > > - sort each group alphabetically
> > > - rework in accordance with IWYU
> > 
> > Well, I explicitly mentioned in the cover that I do not want for this to
> > become a complete refactor and keep adding patches to the series. I'll
> > do the above but I really don't intend to do more unrelated work on this
> > one.
>
> If you added a single header, I would keep my mouth shut, but there +4 inclusions!
> That's why it makes the difference.

Well, I added the ones I used/needed :)

>
> > > >  #include <linux/iio/iio.h>
> > > >  #include <linux/iio/sysfs.h>
>
> ...
>
> > > > +	if (device_property_present(dev, "adi,excitation-pins")) {
> > > > +		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> > > > +							names, ARRAY_SIZE(names));
> > > > +		if (ret != ARRAY_SIZE(names))
> > >
> > > > +			return dev_err_probe(dev, ret < 0 ? ret : -EINVAL,
> > > > +					     "Invalid adi,excitation-pins\n");
> > >
> > > Unroll this mess.
> > >
> > > 		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> > > 							names, ARRAY_SIZE(names));
> > > 		if (ret < 0)
> > > 			return ret;
> > 
> > So I assume you mean:
> > 
> > ret = device_property_read_string_array(...);
> > if (ret < 0)
> > 	return ret;
> > if (ret != ARRAY_SIZE(names))
> > 	return dev_err_probe(...)
> > 
> > FWIW, I do find the above fairly readable (yes, I also don't love
> > ternary that much) that I went for the less LOC. I can agree with the not
> > so nice "catch all" error condition though.
>
> The problem still in your case is that the error message is the same for
> semantically different -EINVAL:s. You also need to rephrase error message for
> ret != ARRAY_SIZE(). I think the unrolled version will be much better at
> the end.

Ok! Also, if device_property_read_string_array() already prints out an error
message for ret < 0, I would just put another one on top of it! This
settles it for me.

>
> ...
>
> > > > +		/* IOUT pin number for IEXC1 and IEXC2 */
> > > > +		for (unsigned int i = 0; i < ARRAY_SIZE(names); i++) {
> > > > +			ret = match_string(iout_pins, ARRAY_SIZE(iout_pins),
> > > > +					   names[i]);
> > > > +			if (ret < 0)
> > > > +				return dev_err_probe(dev, ret,
> > > > +						     "Invalid adi,excitation-pins\n");
> > > > +
> > > > +			pins[i] = ret + 1;
> > > > +		}
> > >
> > > Hmm... Can device_property_match_property_string() be helpful here?
> > > Or maybe device_property_match_string() in a loop?
> > 
> > Not really. We can have the same string in the both entries of the
> > property.
>
> Ouch. This might need a comment.

Can add one so that it's clear why the normal helpers cannot be used.

>
> ...
>
> > > > +	cfg->refsel = AD7793_REFSEL_INTERNAL;
> > > > +	for (unsigned int i = 0; i < ARRAY_SIZE(refin_names); i++) {
> > > > +		ret = devm_regulator_get_enable_read_voltage(dev, refin_names[i]);
> > > > +		if (ret < 0 && ret != -ENODEV)
> > > > +			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
> > > > +					     refin_names[i]);
> > > > +		if (ret == -ENODEV)
> > > > +			continue;
> > >
> > > Deduplicate ENODEV check, we do this with if-else-if chain.
> > 
> > If you mean:
> > 
> > if (ret == -ENODEV)
> > 	continue;
> > else if (ret < 0)
> > 	return dev_err_probe();
> > 
> > I really feel it's just style preference. You don't want the duplicated
> > ENODEV while I prefer to check for errors first. So I'll prefer not to
> > change the above unless Jonathan steps in and asks for it :)
>
> It's really harder to read when the same error code is checked twice or more
> (Why? — this is the Q reader may ask).

Still not convinced tbh. Still mainly feels like style preference to me. Also,
a similar flavor of the above is already used throughout IIO.

So I'll keep my original "only changing it if Jonathan feels strong about it".

- Nuno Sá

>
> -- 
> With Best Regards,
> Andy Shevchenko

