Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354554;
	b=uk9R4ncYvDrFKoUWZh7k9nNlDOh5wDD3vdPNP7Q6wcrDK1UjQs7EybCuRl31LAL8ojD9
	 ZPp9GYVRqKwxaVlWMTyMPGDzGv3ffhKddWqeZAIwVuGgB+un0I5S1SYtYwIw+hnHYOltZ
	 Q4cIw6aFuq5ZFj10ZqLnuJw5y+4fElGeLujaO4QKa90bePIW+G2khRC/NPp0IArcwH/I7
	 SJ4BaJ70SO4mOdOvrDeywOv+k96yjG876kwhWUMFF/fI+ccJ19ZxEFmr7MhaQIK6mz0YZ
	 h8HBFa0IaBihbaQIn3xt1QSLiouMuejsrLMfYWGn6K9qyCHvWDxJWudQ0ieGOEj/wmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354554;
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
	bh=mwqCR9H/2gO0su7baw2fj6FgGGQmfPzEhOCkoDddJVc=;
	b=PRBt6gTgz43TpP4bUzN+iM6SteIQY4IoFAMonE5vq+9hGasjSsuXjri+gtAS8604KC1n
	 N3wEdfaIi/Fk9VSZb6hguJEZvNF542EYyM9S3oyWmnqgOfiTmkKKxLVmUjMPXjxwfwbxp
	 01BEXuqR6mX8LxEg9nJOK9p80npvd5wyvbvrRiLGUPJjxSNp+5koyjEMfCwqxXRs09eS5
	 6WS3X9KYjjSDY4XTcBn+FRz22S2mZs3ZBnDTnjEVQWBgvIyTAhrb+CMXaoO11C/+1xZ4z
	 APr2MgjY3JsoL0dJIdHainKjqWoND12WySQ8kzBs1bY67me8vYC0ciGtXbRtbxLSiLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=JA1jGbxJ;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=C9neoSZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A198606A31D;
	Tue, 15 Dec 2026 17:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=JA1jGbxJ;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=C9neoSZR
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH1DSD3138864;
	Tue, 15 Dec 2026 12:09:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=mwqCR9H/2gO0su7baw2fj6FgGGQmfPzEhOCkoDddJVc=; b=JA1jGbx
	JcWAs1kjFG+iRXTCca6M5x4eagz7CMKXN3uBT/y8ntcUCx0+xDcIjPpPTVoa4Yzj
	+lWzHA6Sn/eHAFZ5ZbCu7CvkWzC6/w0RXrTWTqT6Zvq+eWORJBv9y/ppHuLWdOJo
	E/EdeRgP3WW9cif/i9Wdu+Jv7W/Y8zHSV/nTOMpnbHX3n5DgvpSkFdLjFzZUpOcJ
	MYZZ2GnKbIwVYFAa3z67j0WX8CiGle6ZZsF7S0ZLj29qMYs29Kep3JaiEwN9vN54
	dXvn52PS8sy/dfFKBDYOWay2YdCMr1snm2VtxGKfBgXp2K/4G4/Vms+cF3cCBHyH
	yd1ue1nmCkReh5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=mwqCR
	9H/2gO0su7baw2fj6FgGGQmfPzEhOCkoDddJVc=; b=C9neoSZRWEvnAMNOHMt8g
	STSidrGjw/i/qIkifJOMvBzyJBRgTbYOVH39UqsWolqoFY6tMlG3nLXB5+jj+WwT
	HutI78lvLeZiSxDY8gQpU6UGIuQFv3/79MC9C56Cbfj3Q3nROphGjmj7L6rcE8m+
	hXBWTeYQM7o1Y0C5fpMDhT2xsDbiJJYoqZTEnpme7ktdBFSQ2Xi4xkZpvY79czIh
	Dx9N5JnfaieBrj0ydQYiakeMR2E5WaWpGDsc3SLhwj+k3KDiwh55fX2Aw4MfdgZ8
	1B9yqI8PBt+r/qiFocVJLHA2RT+GFuMT3Ar0DNWOA+jSrXnRS0/MRQJo4Hs1XNQI
	Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010034.outbound.protection.outlook.com [52.101.46.34])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jh42675wa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:09:09 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjKVZ+SLpA6kjeJG7z8u/p+HPxffJpuQ1og47YuyzlCYPBjtgN8gb8WFmzARvtBWO+zTf8SF4EgOizMOPo5k3bLgXBkQ+JiBtRkF/bDBbFlzP0pwAzWQgEsuWHnDe6qcdd2sMs+byXNVRDg3RETQb/R2rpH+mFimtnX8ZhH44aZLZp/NRVuUFnfgJ/TsWxXFbHaLVi+xsAe8pTOaBGdY90G6JHVm1hn71TD4gVuhDodc2yq+7kljhXV3LLnVl7d5ggOHmI6aoKlAxp9qZ4N6zVlYM51tP0jpDbx+6nYSYxLcUyyzWZ4/RpuShiey+SDIQa6sIkTkij76PE9jz6OSwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mwqCR9H/2gO0su7baw2fj6FgGGQmfPzEhOCkoDddJVc=;
 b=tUOHqptybhqgMA3d6dtf29CVn76YwYQnsFZWJ99RPwTfbm9CQYu2hwk2/EKV9GmpFP1bF/go8IwtQPLHgPOh+gJe58ljlJcd1pzR2Yu5qJtxc6pv8MQNNi+3ijwE+prSqpx8CQWdVuE6crqV3kIjVoewnWkscfMhajHPkbyNyXUePHSJeTNdQnwEmoMNsgG8yNFPjiMJ2UsbIUQlyBXId7ACSU2fFLOxQd87+NpEfH66AVevV0UBGQr17kCqDgTFtSXAwVKSeExWRXZp7fvad9zZz0Oi+pui7iMBT1gv1vt9gN282LUHClUOLNqewmzIbsoArPR8ae8SPPKu3lNFKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB6526.namprd03.prod.outlook.com (2603:10b6:510:b6::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 17:09:05 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:09:05 +0000
Date: Tue, 15 Dec 2026 17:08:59 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria Cusco <ana-maria.cusco@analog.com>,
        Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux@analog.com,
        devicetree@vger.kernel.org, Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 06/18] iio: adc: ad4170-4: Fix voltage bias programming and offset
Message-ID: <20261215170859.1f445e326f937ea0@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-6-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-6-f51041539ebe@analog.com>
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB6526:EE_
X-MS-Office365-Filtering-Correlation-Id: eb147471-803e-42c6-1054-08df5ace1eb8
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022115727099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009220027099003|261009221727099003|261009221227099003|261009223327099003|56012099006|5023799004|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 1wqIvau1SAsy9bZfNjq0CNN3YNlZ51+YMEfqdxZjm6ZhIu91hmbE1nwJh7c+wCl6v8jUDybd0Kr2tx4SdAks2pnFm2O5K4eWhwQZj5JSkAV6HLF90R8fhSd8yTgOZhPpGOICk9YrSbQqqMdvRO7l1SrN0EeTHshAY7W8ZTeP97G1S4hHyh41UDhMtfmmS0si/z2qfN5Odn4z8C416vs3gJBCTzXp4RwQupUWZ9lIZfsn/KehW0DheqFkrhG9RYS9WgzX05gCWzO6WdftUdiNVIoTWv4Jv8w7G9xLyTRuSxRfNbNGlYAUf38GKmCxjA73wHO6ZA69ttg/79fS1xU6DsV756h06dlaHKVV8JdGzUvbztlDxROK3h5mErvgQqYYIUxDSx6XHTFJxoUCe2YekMrvkvJMV8nfvdx9XESld1pm9jbOntAo3tytf8fYfstIGIw6aBqAUgI6eUpwKNKvjRSEUbnvUoWCvMzyshwMfkhDAcwxWHC+h44UJHTFUWfJHGPcTlWyADJ/SfDzd5CuKg95SN40+3gNXzBTpuyfrTIyosdlOTa2kTNTRWJh3gY9xZmnalmNlgINI4GCw52+8jC2yIwDPbnjCF3WDO9XAooqXyIlsV/T6172k4XIkIxtyqMHeU0OnOq3xBRJOUEwLvAk2f4iOb9oCVIyeC/5OGU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223327099003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?N0Yzd2JYU1hFUzZqM3NTUy8vcTJCM0sxbUtkUHJmMEVFMlZWUnUrNXZYaTAy?=
 =?utf-8?B?V05TalZweXlxbVJhTW8zRDg3czVSSkhrY25uRDMra2ZGN1R2QmYvWC9WdUlD?=
 =?utf-8?B?WUpSN2NYdCtYeFk2eFlpbXZOenVWb25FRitUWFphMDIwODVnU3o3d2tYR2s0?=
 =?utf-8?B?eElMeUd5VUQxRmNsUU40TTJ1cUJJVnorMnR3dkdrNktwS1R0TTh1OVBPWlZO?=
 =?utf-8?B?dUZQRUswZWtHbTJGbUdlVmtMUXBJeWg2dzFGOXBDYUw5ZXJicHFLNndBY2l1?=
 =?utf-8?B?R2ZFM3JRWXM3Rk5vZDFpOWkyNnhpRGluVXBNOEp4Z2s1bjlxRCsvYVJvRVhz?=
 =?utf-8?B?VldSbG4xNzVzWXV1ZDVJaDUrN1VrT2lGS2hkK24xTjgyYlZiN05NT29jNUFR?=
 =?utf-8?B?RmM4clJxUEx5Y1ZqcURCNWNwVjIvaEhsR3FvUEZvMWVhRHU0R0tmQUxPdS85?=
 =?utf-8?B?L2NjeWtUTzhEZmRRV09LcFRSSWJmOXJDTE9sSk1sSlBrSHEySk1nNmVxTndT?=
 =?utf-8?B?U2FMd3g0M2VpZ1pBRlMxUmMxY2VzaTRBMUJRci8rUXpJM2xnMXNIaUN6aGVI?=
 =?utf-8?B?LzZaem9QN2NGdkk1TnBkbXJMZzFGV3J2Z3pKU0hxWUo0NUNHRFFST25pN0Np?=
 =?utf-8?B?eUdMa1lUS25rb0QzMUhBdWNCTGJhTXdnR0NMRmdsdml3blByZWp4eEhLbU9o?=
 =?utf-8?B?L01WdGJYYUx4bXVxZzZ1OTNaUUhURXRpMjNGdE1RN0NNeVgvVjloV25yK0hU?=
 =?utf-8?B?QmgvZ2ZibWVMVFNneXhzNjltN3VhTUdXVWpidUlqMEFBL0NlOTYrMXZMZmc3?=
 =?utf-8?B?TmM3OXFWMExvYTB0eUQvVVZIRjdpaWV4RDFIV3RYMFNjV09QVjhXOFNPMDRZ?=
 =?utf-8?B?cmhVaWROdFlSa2xUdWFJaEoybU9IMEloL2RsRjJiS3cwZTM2S3UrODN4Vmov?=
 =?utf-8?B?NTY4Z2xWR0ZSOVU5dkJyT0x0ank5M0JRQ0x3S3ZoOU85dmxvSW8zUEpOeHlX?=
 =?utf-8?B?aWdOemdxbHlQMk1VUTlFN0t5RGdJMDdlRXhacWJYVjZXd0NScWw2eWV6a3d5?=
 =?utf-8?B?YXVTcFdxakVUL1Q2R3JqaG9vVHF0Y2VsTDNCNWE4VCtDSlduMGlGbDJZcm5y?=
 =?utf-8?B?bHRRVkYycWpIUWVuNXMzekNEUkFNUjh5RWQ0RHZOaWl1V1ZLV3QvS3RVM0Ft?=
 =?utf-8?B?L1ZKTzZUd2lmZXY1ZXZjY1JLaUhyUFM2TVlxTCsvS2tReWhhN01BaEt6ZThi?=
 =?utf-8?B?STRhblpTeGpUNzU3V3g3QWMwM1o3citnZHl1REV4OUErTStKMThLYTJQRDBR?=
 =?utf-8?B?YStmRCtIYVM2ZlZ5R0d5YUt3Qys2TzZPR01Uc1NZUWpIRFlidHBJclpsUUNv?=
 =?utf-8?B?NjVxbWNCdHdhcGNJa0RRZjdySkc2cytLRTBWeU9tcTNLck4zYUlwc2xiN1d2?=
 =?utf-8?B?eTRPYWlySXFXWVg4UnlBZzI1ZWU3UUlieDhPYTAwamdiOEpnUlpzQzVDdVlq?=
 =?utf-8?B?SGlxckhEeWdvNm9SbWVKejdmY1lSK2RrM0E2a3c3M2JXdk5tSVhoZWx1U0du?=
 =?utf-8?B?RHdnY1lEbG5OSjYwTjdkNk00eGo5T0V6L3lRcUMvaTZHRW95QytremtqYlJv?=
 =?utf-8?B?ZkFOaWxpZ01JNFg5VWo0RWYrZ2xEbEFiMHF6TTVnR1dvVEVIdVpEOWxEV09R?=
 =?utf-8?B?SlgrRTJ2NnBIdm1IOFM5eDA3ck9pQjN1N043cWJVZ2EzQngyN1dsV09idlor?=
 =?utf-8?B?UDFCbmRvYmd4TWN5QmFYVTdTbXdaOUY0OU1RRnNjdTBEWXBkTTVqaGQ3WDdj?=
 =?utf-8?B?RE5yeTJ4NWZwTFZLVFVoUm41a0orUGNLQy9GMkh1SWNlVVcxZlcwLyt4Uno2?=
 =?utf-8?B?QzFLNmtyMmNHSU9Xc2laK1VRRExxUTdwZkdjeENPRXhVRDYvTGlJbkttbXIw?=
 =?utf-8?B?blpKdElRQWUvbWhtaEhpazdVdlZXWFJpQWlMcUp5ZVhYVTdsVDhiU1BMV2N6?=
 =?utf-8?B?UldKeUpvQmVxWVhHSldCVE5ENVk3L0dIY1hJSHMyL2J0NTBZQzg0RVJJSFND?=
 =?utf-8?B?ajlxbmc3aGJid1RlKzJ3c2xVNUs2VzZsdUNjYVJlbzd2Y2FwYnh0YVRaSktO?=
 =?utf-8?B?TnBrMStDRFRLWkN4VWVUZVlTUU9XK2MwZkVlWHpvZzg3SXo1UFdtbnpzVlhW?=
 =?utf-8?B?VDlBMlRGUndyUzBCKzVEczhjdFVUdGZra2JkN0I1TDZ3eDVQaitpWmVQTkUz?=
 =?utf-8?B?aTVkWXBFNFVTK0phRFpiZXJFTVEycTJ0MUVZcHV4MEpZc0xvaFBvZmwvUm1F?=
 =?utf-8?B?Rks1OXdiZlpENDZ1K0VqTDNMSW5JOWlydmg3d0hVM08yRG15U0N3UT09?=
X-Exchange-RoutingPolicyChecked:
	iO8diIyfAonyYCCO/3HD7BsyFMy8bDDZq4eu1OjnWsyWAl0DHdn+V3MaDC04hjB0xGxkTZ9JkUntkBM0T9qDA41JpJu4pNyO7rA8cASH4dAgnLOcDndTcD1vjTlHhIdOF9ZKtg36LAl5rkFrbC6DsqszmwWV+tEKGKeSQoY0JOxqFhdMRtuyeyghKK9weJJ0wSkGKK2kLywemxhocnU8pefCxLmDwkkcetSktEaB9Xt8T7SxeUtrVoCspf9sg7a6HOsuMhdCHiP0RqMpaNMQtxLqQnHeHkPI5ii3lQuy+ukCLvUID7p+FKKM4LV1yQmL8SbApytLTM+iDYQikV5WXw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb147471-803e-42c6-1054-08df5ace1eb8
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:09:03.6796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: op+fTAW9exd9vncR1rTCxniS7tf1jYRTcwK/zrNtLyukzDmgfX3mCZ/Y1fXmXCdHg6YRHP5HALBllg1Q3dPYGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6526
X-Proofpoint-ORIG-GUID: U0fubZyxXueiYzfUKVyknXjrPvGOPuhK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8t4L+VKKZD61
 lqh5UekE+y/EGWpFd7RuZTRmx57lf/zUkvFUUBLk4QGiFMpGhs7+IkTDChw3ymAX++3YO1rhnjC
 izFt/SIOPq02tv85n9I4cncOHhrXfsS14x0HKuYN7HlK78k8roog3vAutBn5IfmAATwTe/tfI4y
 nfvSSPxgtTigbZqk5+VKqpWzayuvbf8T2r26+Ca7weeFK1aJ00lXzoEHHMH+TPK0OT4VOTVQIno
 ZaQsAFkjTrp7zwAKQXETGjfgv5zmvRfcYtcwvBk3g9uuYBcn8z72mPk3t5DjQibNEJD+4WfHQQ3
 CN2SvDwx9Vkr7GDZbibyriF+l1nUl88gdXLX/SdJmIv4iYVUJZAG9peDXMY+/u8kYFL+630Tu3Z
 ZTH5s/I2Gokgu2RDKKA/leuZhZmcMElxsNd8H0MDT0YSNVbtHtgkD+ZSNceQ7A3ai4eFSYHZ+yC
 JVEBruOnysjzKhDpyLQ==
X-Proofpoint-GUID: U0fubZyxXueiYzfUKVyknXjrPvGOPuhK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX9+SRB73FN3VK
 XQqt9d3FF5mdMkVmOLbem/ZfDyBAVfvulpmBkxmP3BBWYd8mitts9a6IBge9+9Rg8MbRm9Ti8hd
 SSuY+AORHB2UHLerHyGjyHqRU+D1tE8OZDVJO+7eUOY/Cv49KX+p
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b217435 cx=c_pps
 a=VZSJMqPseUw/+4g/T0Awdw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=JiL5hw9fIpFWH19WUO0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 clxscore=1011
 impostorscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

On Thu, 10 Dec 2026 16:52:18 +0100, Janani Sunil wrote:
> A bipolar voltage channel with diff-channels = <0 1> measures AIN0
> relative to AIN1. For a floating source, setting adi,vbias-pins = <1>
> on the ADC node holds AIN1 at mid-supply and gives the source a DC
> reference. With AVDD at 5 V and AVSS at 0 V, AIN1 is biased to 2.5 V.
>
> The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
> but V_BIAS is only written while setting up a thermocouple with
> excitation properties. The bias is therefore never applied for other
> channels, each thermocouple write replaces the whole register so a
> later channel clears the bias of an earlier one, and a write failure is
> logged and then discarded.

Kind of a different issue but given it makes not point to fix it
separately as the code would still be bogus, fine by me.

>
> VBIAS is (AVDD + AVSS) / 2. The driver stores AVSS as a negative
> voltage on split supplies, so subtracting it gives half the supply
> span. With +/-2.5 V supplies, the driver uses 2.5 V for a pin biased
> at 0 V and calculates an incorrect IIO offset.
>
> Program V_BIAS once with all the listed pins after parsing them, and
> fail probe if the write fails. Calculate the bias voltage for the
> IIO offset using the signed supply midpoint.
>
> The split-supply offset bug was identified and corrected with Codex.

Jonathan already spoke about the above so nothing to add.

>
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---

With the commit message change (for AI):

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/adc/ad4170-4.c | 32 +++++++++++---------------------
>  1 file changed, 11 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index 9bad480e69d7..f36d4bc2af29 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -977,17 +977,11 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
>  	int v_diff;
>  
>  	*ain_voltage = 0;
> -	/*
> -	 * The voltage bias (vbias) sets the common-mode voltage of the channel
> -	 * to (AVDD + AVSS)/2. If provided, AVSS supply provides the magnitude
> -	 * (absolute value) of the negative voltage supplied to the AVSS pin.
> -	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
> -	 * voltage generator.
> -	 */
> +	/* VBIAS is the midpoint between AVDD and the signed AVSS. */
>  	if (ain_n < AD4170_NUM_ANALOG_PINS &&
>  	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
> -		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
> -		*ain_voltage = v_diff / 2;
> +		*ain_voltage = (st->vrefs_uv[AD4170_AVDD_SUP] +
> +				st->vrefs_uv[AD4170_AVSS_SUP]) / 2;
>  		return 0;
>  	}
>  
> @@ -2114,9 +2108,9 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  					struct iio_chan_spec *chan,
>  					unsigned int s_type)
>  {
> -	unsigned int num_exc_pins, reg_val;
> -	struct device *dev = &st->spi->dev;
>  	u32 pins[2], exc_pins[4], exc_curs[4];
> +	struct device *dev = &st->spi->dev;
> +	unsigned int num_exc_pins;
>  	bool ac_excited;
>  	int ret;
>  
> @@ -2144,15 +2138,6 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  
>  	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
>  
> -	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
> -		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
> -		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
> -			reg_val = BIT(chan->channel2);
> -			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
> -			if (ret)
> -				dev_err_probe(dev, ret, "Failed to set vbias\n");
> -		}
> -	}
>  	if (s_type == AD4170_WEIGH_SCALE_SENSOR)
>  		ret = ad4170_setup_bridge(st, child, setup, exc_pins, exc_curs,
>  					  num_exc_pins, ac_excited);
> @@ -2520,8 +2505,8 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  {
>  	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
>  	struct ad4170_state *st = iio_priv(indio_dev);
> +	unsigned int num_vbias_pins, vbias_mask = 0;
>  	struct device *dev = &st->spi->dev;
> -	unsigned int num_vbias_pins;
>  	int reg_data, ret;
>  	u32 int_pin_sel;
>  	unsigned int i;
> @@ -2577,7 +2562,12 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  						     vbias_pins[i]);
>  
>  			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
> +			vbias_mask |= BIT(vbias_pins[i]);
>  		}
> +
> +		ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, vbias_mask);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to set vbias\n");
>  	}
>  
>  	ret = ad4170_parse_channels(indio_dev);
>
> -- 
> 2.43.0

