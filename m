Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422559;
	b=NYpaq9wtjdPTfYG5gHETqUzt6snQ8FE57g1rNt+8wa8DwUJOw8f4l1gdCnwRrpUseleX
	 o+SX0XxseNbJupQKM0lqKCJSAn1JsVOf/2vf31r9zYutzCr8md1zysyI5CGoTz0DdRKO1
	 lvbbedvo+g7xnoOjhl1kTipSRGSBc+g847CkfZCcwlYgHvxjPIJKIMa+36N1haeNm+mcb
	 vsq00lU/d9SzjKpAlOBmD3XSvJtnVNGWqJB+lssSndipyDMwXa4FcrvmOuzpaEPEPlJS/
	 W9Zp6LXZ8x0VMVaf1A8PXrtP4p4o0d9l4se51hjjr/ziQip1bCbhkPZKPyftT8QDwNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422559;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HyXu1NzqzNat8urh4cGblpO+D878C+U6hxWJwSMIzfY=;
	b=uD2+kDQj2bBrLth7UXdrvEVOHPzvTLwrspWOccAtIPoaaGmVjy6jK3Mu6pxxgmk7SBqA
	 QyVS5u7a6iAhDrBMwatvng4y/CS94I+gNV2rtIv7FQla7fT00hiszjuFwL3AYJjoLqwTW
	 ADzLx2m4ybF8lC/0V6ZRKuUe/R0jrf8okQ1Bv3Ij7tDvTchFoJ+GBNi0mcXMNMvYYvIjI
	 b/mpFboPOAncaLEzq53uxDbCZYAjW6nFhHYw7zBV+4ecw/cJNQ07WR0qfmeJV5hL9FbtC
	 aAF46YhJm3IV+dJgP/SAvpikT6Hiw6EI9uhjZRqw0G2vPKmFPym/i1ZPCH+bwfuNudQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QYiYcNzu;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KeV8joxD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B632606A31D;
	Wed, 16 Dec 2026 12:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B632606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QYiYcNzu;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KeV8joxD
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBencJ1240909;
	Wed, 16 Dec 2026 07:02:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=HyXu1NzqzNat8urh4cGblpO+D878C+U6hxWJwSMIzfY=; b=QYiYcNz
	u1HVLL/U846qdovNV1DtMLMUq4GQFSffI50LuIoMUUifuTJWeu+N/bo398eMFrae
	fWqbTi7V67vv09GHZu92x8MmAYFy4zutRTHPCm8QIHNRNcplGsN9TZx/tEsD29s0
	VP6HqLpCXtD5DxKlW4grP8kyrVEYmfbQgq3Jw7VX6xSQJ8cIVtAYIPtpnH7fJOHb
	0Xt94T6R2xg2nA2nHRxRLxqg9XrHZzmNtF4ZZs8avW5+TKgQScDul/4l9fVVybHq
	YIaNy/k/FGBJJI0vy22DEOq7HDnxZfGiO75sJ2JwDbkeioCGTD/9IjepwHycERUo
	F/pLA++3UONaLCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=HyXu1
	NzqzNat8urh4cGblpO+D878C+U6hxWJwSMIzfY=; b=KeV8joxDhJyU9EmXvkizX
	KLEHSg6rYeM00Q8jZaNWScbgHyeEUtbJAUkRQ5DN+6xTPtSbcNv/KFe69PDOrcLc
	r5lEND3NdEs4NN7ue/1jnXz45CcQjqJK/tVo7EbHE81oKKg5x71GJ1WPMFwQi7Fh
	E6yYA0Akgn392DXwJi6qLt71U36anI//CLNCrJCu1VbViBcrQOSTrabO6nyCn25c
	F9JQ0/u+ZYt7KJUum7WvXHOSHp2kKUUonCZxvxlu99uDw8wVjjTVK0nwGjsuyVsp
	3PULzr6Ud634st1bjy6R7L/4h2Scq/N4uESPGOGQew1dI1ggUpZwYMrEnZt7GNzM
	A==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vhx7-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:31 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+oNP0oK39pLdpOo7vDJuUV3Nthcrl+oWGRwm0lEwiJn5TLgrt0TScu5bAPmONs9RI/boUlpwIHW8Qjd0MuZmydqcBN1rjR6rdO/wDvbvkdRuigNe2bXns8hXswgfIl2q02kpAO9BwOyXYTA8Xmq8rGquHtF9o/XupKCIrZl+GVJi7wf3GJ+aQI1Fd1uUp9pRSNgEoW1a3bvKdjySPFwlSfjOnn7gpCRTFKEzMp+DhOTy6JBJ4N7aCPvnjZMwza1PnHTpmnPJlrB+DWhNFxAvzrHZYY7BBheEoAvl6r9DXtZxytLYJl9xixfDYKCptdva+CNsv1Br5d+3VCg50KIQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HyXu1NzqzNat8urh4cGblpO+D878C+U6hxWJwSMIzfY=;
 b=uR/4d9A2slVBsMyWl9YvpFKXSExzmJd2wM4/TrRAJ/v4hhAwYd+ibHaLGCbuWtJlYV9eq0e2yI5auQwI7EIQB39siuby9G4qZUJSStSeUBY6A3mSu4qMZaaLWSJ4EQccuiAmaJMxAXQEukwADXMOfJjYhC2F1CnPb1kmeMkf5gNd4jBVfYfy3O51S6O2EN4pF7PNqrBmrXKYJUZDVvkUbhlU3VJLyR2Yhtqie4hn7UxOlheA0zsrMKf0oe6svJgLIvxpFgOKdkA4mP1uavJy1Q0MTr9ZOA2JoCNDcCZWbZjzPqyJE6n7GEG4W7as6UvyKRBYvoExN+IevPCXl7Cbyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:22 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:22 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:50 +0000
Subject: [PATCH v3 7/9] iio: adc: ad7793: rename platform data to config
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-7-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=6134;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=uRar4+ilY+Izha/vleRNSXgs9/4Mff8quMXFnpjqtCc=;
 b=6632PJlgSiaiWZIVJulk0dohPxmLitR0qdK/0lVb+fZcrreyr12A/UhXItUtkmN9O0MpiIaH0
 KZlnDdHE80yCMwRafMnGvkxNvTyaxN1OxVelFJlsGkXQq4ttHHfUEqu
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0023.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::18)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV0PR03MB603233:EE_
X-MS-Office365-Filtering-Correlation-Id: 13f7b35a-0137-4e56-eab7-08df5b6c70f4
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 k3PV5KYURuSX9asF5V6cxwNvSCLgxuQp3eePVszMuflM0PiZd7V7ae7D4LiYeOUUaiYp9SC0bmIFQUoGp2wVrHaiGjcjg5VQM4jHJdmxqSoPdmxoEC0kkogsQjGZxUmWCy8acnFpXGPNKNR4Gi9i1GZ5XEvnviB6ET7bsB7BL5hBclaGmjGg+1d6ZgMGfez4qXiEJz5Vsmcbv0uyRdJbwFwG/UFxJkqhv8ul0W7OP5H5VAfLbwmSGYNRsgLAT5+OttyCGEjePyRvXOI591c85/5H4ZVxFYGBoeC5qUHqjePptBeyFRC4HeGdbdn8IL07VC02mQ3mwOhY3SikPPwGMLWBUeZcWknfBZxuksu71UGMq5Gn6k/Sj2Ck8V/3wVMqk0UfuqEQ7f8VmXYJAH3UJLPwzsWHIkHMtXR+A4Q/cUzPG6dj0K0tjp+4wNq8z8Qvp1Kmhj6aLhPhXxRWF3ft6J0VMgOnYOTJIcUoQmSrDX9BOidm7RZdI/3wh7Q4VYrGcTX0a9WE4cPxJGkcqLeeFh8cwPat+ca8x/PCSY+fVr7fnveTAb0bjqlRXI/G7YRG0iDX9aKeYMlGsGszGOaA246hOl7rZMfjhjVKC9cInWgnKns5slZjRoevEcM5BOmwnRy6Z3L2Q2PDkKF3Bp0yFVLcogbGIe6N910wBMgWi7U=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?amRqS1FGK3BWRWVLTVEwR2VNdDR4WFpnN1lMN3g1a2hVZWdZWHBZN3Awby84?=
 =?utf-8?B?MXdLRHhIbzJLRFQvNWlxSzJBejFNYWFoQysyNjhWc1VaUWNoVEpMODBMYXB1?=
 =?utf-8?B?UHROc3RyWmI5TXFYOFRtL2RYblRKa2syMW9TNHU3QUtXWkJtMUhud0V5YmVX?=
 =?utf-8?B?ajAzN0l0TUNZQTVSQUlaUjdZSk1uZDQrcTBWdmV5ZnU5QmlsSnJNVTlOZlVZ?=
 =?utf-8?B?bVpkc2NHa2VlQVFNMytsVlFIMDA4S2JoYXE4NWliM0plWVhMVEY5cEZLRlhj?=
 =?utf-8?B?M0o5WlQ5NEJlUHVTa1BPUENqQUpXSUNtZkExZnN3b3ZZcHo5MFc2VHZab0Zu?=
 =?utf-8?B?WFRnN1FVUkVZU3FhTjhQMUVJOW9pMTlFVWxFZXV0VThaTkVIU0M5b015WkRv?=
 =?utf-8?B?UWg0cWtpQnQwYkRUTy9sMnI1M1lQZlhQRDVLQ1EzWEk2RXZDQXRqRWhqQVd5?=
 =?utf-8?B?aXVBYWJkR2tFdEdZa3RURWIzYVEyWUFhbHVUalJDL3pYK1BlTU9OcVJ0UDZx?=
 =?utf-8?B?dDl5SzZRSlBGb0FvRENZcXFwTzBZMmNVQ0R2ZU83ZXFab0NESHNkSmVYaXZ4?=
 =?utf-8?B?V3JmVDM2L1hlRFpQbXNPQytzSHk4bXY2a2VzY2hleVkrYnN1Wkx0KzhqSFZT?=
 =?utf-8?B?djVJV1JUQUd0dGJGaWI2TktwMCtzNER2MmcxSWJCUFRzVk9VM1lIUzdUeG9B?=
 =?utf-8?B?UU84dUhkRVFHQjFIU0Q5MzdkMTgvTnMyem0yZDRQTk1sYlArcWRPRUQ0S1ls?=
 =?utf-8?B?cXpnR0hNbFU3REhLenNvRzJsbnd1Z082QmhtY3RqTXBwclhxSzRGcUZHVjhz?=
 =?utf-8?B?NTQ5RXFPdXovUzlGNXNtVWdOYVQzb0xyNkowR1JDMU1YcWtrYUVyRWE2MUEx?=
 =?utf-8?B?QnBKZWlNQXlsUXJuTHd1MUVYL1ZkcnkybUdEd3EyOWtzVlRPVXlGZGdkZnhn?=
 =?utf-8?B?L04yWFJPanNaUFpYakFaQ2NaeUtxNlBpNXlFTzRrb1VtK1puOVAvWmpBNnI3?=
 =?utf-8?B?LzNXRXlHaks2OEFmblFzWGRQZkx3ekxaL2JuZG8wbEpWNjFkdHBLbGFvKzBQ?=
 =?utf-8?B?TlZ2VFNYUTN2aHlwVitJK2w1bmg5cHREWk9OVmlCUitya2I2eWRVTXpaNThT?=
 =?utf-8?B?VDB6UE1tdFptSjdzT1B4NFAxRXhnYkhlbFNETzBKdzdmamJSdFQyZnZrU0w0?=
 =?utf-8?B?YXR0U05QVzROTktpSmltQmZiN2VybFQrbDRyb3QyR1BLUUd6ZmZ5OXdmSFVC?=
 =?utf-8?B?NTJSRE14TG1zZmVGSENFSEpXSUcvVWxvclpUUWhHdnJJaEVtY0dWSE9zd2Y4?=
 =?utf-8?B?aUdNa2xhM01pdmkxMG5xa1J3WWtwYWpjcXNjVVpBT3l5SzI5WTdaVndOQitz?=
 =?utf-8?B?ZVhjNTRQNitGdG9rVWRVRjBUdVllQ0tON214ZXFENklaQkNUb1ZiOGg3QVhT?=
 =?utf-8?B?cUlKVzNNOWozRVg3cGdvMEthaDR2T21zaE85RW9wTUtUeHRwZDgvSFBmR2gz?=
 =?utf-8?B?cDhuck5pNFQ4Tmg2aVZqb1FwSzR2QS9uY0cwcGtCaklQaVJRbE4reHczc0Q0?=
 =?utf-8?B?dzhyN3BFaWFINit1YWpiRE5lQ3BwWVhpV3hNbW54dllPeHlqb012bGxub0Jh?=
 =?utf-8?B?eFl4am4wN1A3ajhRanB1ZjJxbGZBbmtoSS83eXZhM3FuVDhkZUY4eGpZaDVz?=
 =?utf-8?B?VDFGZFFyUlBYSUNpUHV3ckhGcUVNTVoxUjhBcTdsUUdiOWZYeTBCYnNuc0pw?=
 =?utf-8?B?SE1ENjV0bktrOStoNTFHUUJXSkhCQmJteDB0MUFFUDg4TVAvNUlEdmlvbmF0?=
 =?utf-8?B?SWc3Y29PTUFvOGtsaGxsL2pCS2laaVNGcjVEQVJBc21CRkdpRTVaY3ZVS3R6?=
 =?utf-8?B?eno2d0ZXTk0rcEp4UnZaeFFpY0xPdk16aEwwalg4R0t3bjdRYiszKy90THhK?=
 =?utf-8?B?SHp6elk5WlBISkdXdTJJb3NrSUlxSDBtQ1RMejFXWGI1VEhLWHd4MXF1eEVp?=
 =?utf-8?B?cjdEajhEMW80cm9TbHZndkpDdkVTN2t3Mjc5b0xkMCtPbmlrUHZ6c0hJZEQ2?=
 =?utf-8?B?WUNIaEI1WnVtNGNaRGNOVjNyY2RpT0ZuUjlMWVNxNTNRa3NGRFpQR3JPMXZa?=
 =?utf-8?B?dE1TbUIyM2IvTjhlY1hVU3Z0NGhncUdtRVJhcG1BcDFidkNaTDkxQkZTTDNW?=
 =?utf-8?B?Z29HZ0NCZExseG0zVkdtdTA3Q3FSNG5uZnlrWDFoMGgzKzhMeVB1SHEvQnJ3?=
 =?utf-8?B?OG5EbmZQVFBnOWhtaTNUaGs2TUV0Smc3TU5oZzkzOElNbmdBK0tPaVMzTTBw?=
 =?utf-8?B?UUk1Ky9SMjhaN0hYckdlYk9lSExOcXZtVDg0MGhaMGhzWEEvbURiUT09?=
X-Exchange-RoutingPolicyChecked:
	BAfNCTdFL9ryJdBLQqhcFwE6eDPot2DIQkRHmImkPRkkTicHYHxmYazxrUtfQHYjVitqsVFIaktsKq7yGIyfO8vX36/L1+p7OBDaY+elx1bU6mzOObvvZV8ROFB2yw3SG0VxpVN+pqmXD63TdODbxcPg44V/pkVTQE+7jgBFAVT8mpoPvjxSkECWSqxTzZaCTQIxv3O8mbHfNd2c3SwOjUNtLKgr94IejYDW/z4ywwCaHW+bDDlJ5/OSbBHVZXIyDBZ6pR6wH6RMwECR7EwJwFQq5jGqeGl6/RWGLMr4ZhB5cEMj9ilmavf38lZFDXBerF2agSmCQioYn05O6ZgX2A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13f7b35a-0137-4e56-eab7-08df5b6c70f4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:22.0635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v9loVVMwg1bXHvjHqJwPnNe3d8xXt4arFHBBUisw256DPXeo5tEUsi0C/BXPioM6T/fIx2Z4NSZw1otcSGm8fQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b227dd7 cx=c_pps
 a=0xEX3eBh0rLUWVDLTvkg2g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=ML4BnkVoOBydCUR7QToA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: TU8gW4AWYcX3B1U18PNlidQNsBJmWTwI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX1e9TFDgaHSPy
 zZIJ8a77lfwb7Et+rVHXSCzfzUVzOiOh1bB9d3ciXvK4WuQ03niUIPY6Z02EOQWqjeJs8GmK4Sw
 ycy8mnv9UtwoqE2YyVu5Tj+vnqyl1FL/RNeLzQ4P9tXXq3w6uveUoN33nlIAhY3/SXPTX4M/Z4d
 +2J0/AwmGH1Uys3ekBe/wXnWo+EY5YbKRkuvzwdQdyl3vWPPA4ORomfT0HieI+fmUvECqlXM9RA
 kJC15C0fCsf0PKJLcyDsuPHUT6s7g+SNYpFjRZrO5nz1Qu9/jLD0bm9VX15BuH9MnuecAtbz2JK
 1Mzkk0Dps/+B4KnX6Ni5KftrWKhMFn09z136pp2c9yKpuD64cAFYutzHBJQjIJUrGh+6wkgSp20
 MNn1AJ4eumpeNqVQu82QJsZMAxBp0znosa0Rn7GlJcQodGC5pGIgpypaQDNXr8QgG16fLy+W0di
 Vno+THSqvpHuSfv37Cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX4toRQdUrYJd+
 seLry87M8cx3xWaricUnwcl9enveo0GrO5T1VfYWNxTFrRUlqUwRfgtd7hlCHi0AbGAUe6mXsx4
 MJMfo4ZuH3RgZEo76DrOG84olNOciTW2QaIPz343S3uGIHUWn8Pz
X-Proofpoint-GUID: TU8gW4AWYcX3B1U18PNlidQNsBJmWTwI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

As the configuration will no longer come from platform data, rename
struct ad7793_platform_data to struct ad7793_config, and the pdata
variables and ad7793_check_platform_data() accordingly. While at it,
fix the alignment of the lines touched by the rename.

No functional change.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 56 ++++++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index e2e8a87a7810..79e9acd2e023 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -214,7 +214,7 @@ enum ad7793_excitation_current {
 };
 
 /**
- * struct ad7793_platform_data - AD7793 platform data
+ * struct ad7793_config - AD7793 configuration
  * @clock_src: Clock source selection
  * @burnout_current: If set to true the 100nA burnout current is enabled.
  * @boost_enable: Enable boost for the bias voltage generator.
@@ -226,7 +226,7 @@ enum ad7793_excitation_current {
  * @exitation_current: Excitation current selection
  * @current_source_direction: Excitation current direction selection
  */
-struct ad7793_platform_data {
+struct ad7793_config {
 	enum ad7793_clock_source clock_src;
 	bool burnout_current;
 	bool boost_enable;
@@ -323,36 +323,36 @@ static int ad7793_calibrate_all(struct ad7793_state *st)
 				   ARRAY_SIZE(ad7793_calib_arr));
 }
 
-static int ad7793_check_platform_data(struct ad7793_state *st,
-	const struct ad7793_platform_data *pdata)
+static int ad7793_check_config(struct ad7793_state *st,
+			       const struct ad7793_config *cfg)
 {
-	if ((pdata->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT1 ||
-		pdata->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT2) &&
-		((pdata->exitation_current != AD7793_IX_10uA) &&
-		(pdata->exitation_current != AD7793_IX_210uA)))
+	if ((cfg->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT1 ||
+	     cfg->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT2) &&
+	    cfg->exitation_current != AD7793_IX_10uA &&
+	    cfg->exitation_current != AD7793_IX_210uA)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_CLKSEL) &&
-		pdata->clock_src != AD7793_CLK_SRC_INT)
+		cfg->clock_src != AD7793_CLK_SRC_INT)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_REFSEL) &&
-		pdata->refsel != AD7793_REFSEL_REFIN1)
+		cfg->refsel != AD7793_REFSEL_REFIN1)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_VBIAS) &&
-		pdata->bias_voltage != AD7793_BIAS_VOLTAGE_DISABLED)
+		cfg->bias_voltage != AD7793_BIAS_VOLTAGE_DISABLED)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_HAS_EXITATION_CURRENT) &&
-		pdata->exitation_current != AD7793_IX_DISABLED)
+		cfg->exitation_current != AD7793_IX_DISABLED)
 		return -EINVAL;
 
 	return 0;
 }
 
 static int ad7793_setup(struct iio_dev *indio_dev,
-	const struct ad7793_platform_data *pdata,
+	const struct ad7793_config *cfg,
 	unsigned int vref_mv)
 {
 	struct ad7793_state *st = iio_priv(indio_dev);
@@ -360,7 +360,7 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	unsigned long long scale_uv;
 	u32 id;
 
-	ret = ad7793_check_platform_data(st, pdata);
+	ret = ad7793_check_config(st, cfg);
 	if (ret)
 		return ret;
 
@@ -392,19 +392,19 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	st->conf = 0;
 
 	if (st->chip_info->flags & AD7793_FLAG_HAS_CLKSEL)
-		st->mode |= AD7793_MODE_CLKSRC(pdata->clock_src);
+		st->mode |= AD7793_MODE_CLKSRC(cfg->clock_src);
 	if (st->chip_info->flags & AD7793_FLAG_HAS_REFSEL)
-		st->conf |= AD7793_CONF_REFSEL(pdata->refsel);
+		st->conf |= AD7793_CONF_REFSEL(cfg->refsel);
 	if (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS)
-		st->conf |= AD7793_CONF_VBIAS(pdata->bias_voltage);
-	if (pdata->buffered || !(st->chip_info->flags & AD7793_FLAG_HAS_BUFFER))
+		st->conf |= AD7793_CONF_VBIAS(cfg->bias_voltage);
+	if (cfg->buffered || !(st->chip_info->flags & AD7793_FLAG_HAS_BUFFER))
 		st->conf |= AD7793_CONF_BUF;
-	if (pdata->boost_enable &&
-		(st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
+	if (cfg->boost_enable &&
+	    (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
 		st->conf |= AD7793_CONF_BOOST;
-	if (pdata->burnout_current)
+	if (cfg->burnout_current)
 		st->conf |= AD7793_CONF_BO_EN;
-	if (pdata->unipolar)
+	if (cfg->unipolar)
 		st->conf |= AD7793_CONF_UNIPOLAR;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_GAIN))
@@ -420,8 +420,8 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 
 	if (st->chip_info->flags & AD7793_HAS_EXITATION_CURRENT) {
 		ret = ad_sd_write_reg(&st->sd, AD7793_REG_IO, 1,
-				pdata->exitation_current |
-				(pdata->current_source_direction << 2));
+				cfg->exitation_current |
+				(cfg->current_source_direction << 2));
 		if (ret)
 			goto out;
 	}
@@ -889,12 +889,12 @@ static int ad7793_probe(struct spi_device *spi)
 {
 	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
-	const struct ad7793_platform_data *pdata = dev_get_platdata(dev);
+	const struct ad7793_config *cfg = dev_get_platdata(dev);
 	struct ad7793_state *st;
 	struct iio_dev *indio_dev;
 	int ret, vref_mv = 0;
 
-	if (!pdata)
+	if (!cfg)
 		return dev_err_probe(dev, -ENODEV, "no platform data?\n");
 
 	if (!spi->irq)
@@ -914,7 +914,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
 
-	if (pdata->refsel != AD7793_REFSEL_INTERNAL) {
+	if (cfg->refsel != AD7793_REFSEL_INTERNAL) {
 		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
 		if (ret < 0)
 			return ret;
@@ -938,7 +938,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	ret = ad7793_setup(indio_dev, pdata, vref_mv);
+	ret = ad7793_setup(indio_dev, cfg, vref_mv);
 	if (ret)
 		return ret;
 

-- 
2.56.1

