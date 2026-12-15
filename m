Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354048;
	b=x9NMmUfgYcMmfXDG9DIlNpt2hRQInnCMBg+/G4fYvoyPs8JQRwYpfe7RJ7ym7+kStfm1
	 EZyCe4ubRV3ih15xsAPepyYoShE0YjCZf2Mf48Gtrg5f1iT+mt2o+DB4NNqbnjFU/ANPi
	 DRirDq9Bupw1wsRs0afAGAAtY6U2WWxRkGLvyFYiEI1p041xr4twZdc7XQaW06T8oHxao
	 YD1sZsFNIy4DpCFd8iTbzXj3O7TzT8UsntfIGDxLI3yN9mq9Pi4AlpiK+iXhCoG4K71bC
	 9Ti0hXvBkHF1Wrj65qFf5Rwef0eTJ6SPzaDZY1lG4pb7//vhR2XZZ6KiuTcO+rEExjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354048;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1w0u8wslMy9B62AtOTTKdWYNsPXcPBO4JCWmPfH+uvI=;
	b=GwBLVzS8kmtqpSrpyRiFjVJMum+T+C7gex2Y05i6cI3Kx0tj59mvGMDIxd1GjpgSXwu0
	 8o4bNeCblcdMaw28VcltraR4/ql7k3vN+jUv6MJp6hoTAwKeGu6QllVLzhx9RQtfwEWYq
	 sy9uepUe25s9OJWbHDTaIh/VxL9Tld8dD9A9FCV6zeLPaNT/X1fcLVT+7V231wBOBY8Y/
	 FFZssxY5gLxHvg6WffwbVhBdvsVFXkODOJxRM8Oz9WxJna4mkaTxJx+/ICN2dLm2N83Nz
	 FNbT3PrPWm2Y0fNFDQFWAYz2ZPWCz0iFMBteKSq6sUCyJ5+9WpzFRAo6cWMVCTkvkJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dmovLuvp;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=c7JK6ttr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A950606A31D;
	Tue, 15 Dec 2026 17:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dmovLuvp;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=c7JK6ttr
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGx6lI170055;
	Tue, 15 Dec 2026 12:00:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=1w0u8wslMy9B62AtOTTKdWYNsPXcPBO4JCWmPfH+uvI=; b=dmovLuv
	pntBivauZ2+Jj+pSEoyA8Pn2h2O87GviEk9w86vwdfInWOoz2pkM52hsCbFVrpQK
	GR80xQB+ICMdysfea2gBi56FfQxZ059/1htGTw+cOFdVvw2Oknj9B/JqdnpOfAYp
	+UqF/q7cEpTVzj/hp9/OjoGbAawv7KQ+TnzPwcBWuqEmszi1Suxv45uBHQWhjpdW
	Tg5i0snXWC2BFyrM1ckxHgF2QjzVunKZc7kv2Co9a364kXvob1FLrh//IEwsh6vq
	w80AWyKMmhfEeH3CtBwnGkdTmtm+ghR+8iG8GApQOdjZZjwNwFao2cC2If+Gv+e4
	H0JA6feWRniB27A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=1w0u8
	wslMy9B62AtOTTKdWYNsPXcPBO4JCWmPfH+uvI=; b=c7JK6ttrGKLW329M6RCOn
	PNJnoeciJejAJY3AHWoXlBe4tX+ExQRCyDALZ7cUAL14AW07ishCCpr+tcGBsuo7
	ODGzQUYy53MlyHiLrxgFBOcQ4p7LXje8aBh8oV3bJl+xg9UNXzNIufX0yQynwYBO
	iy2KAJtcwMn5fxFkBXhSWCWDsSK9rXBGFm+BeAN+Ymy5DRKXStmuHH2Kw1N4x8md
	C9bfDPFzBKFXLDVXZfS+A78K1vD0d5d/dUTFLIkEstz6XHVfyaRP7d20Rqm6DVu7
	zPdQrL0ELtFmNRIrsOD4Q+sfiggqCV6KA/peAIZwPQh+GUGS48IS3wvUfqsLWjFF
	w==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jhqrnatwr-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:00:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OmvmYfhStTp6/gf6ZxpSjb30m8DruDaW3r2rErOClYs7Axwp1szC4dgqgKxTO6045vnqtvN9szS8ThnlJszfdkp/xxFUQyW0gYpRwj/a/tApcBEWe/76+0iySyhi1V7310zJD8ECoKEvtGA0e05r47WAPxaTj+MoRNPKJbnh73jVgs2XbGWIvbKEy1H1pnXjy/fJdYHe7HLNMxNN9l7AjVldsYP2kRiop3xYMyPVTVQTyLF+FSjofx2lBtAHcEPnbhAtDBznHszjMWU0S3nOL2eWjAXlK61WKsjzowEbX6iclFHtJAnWrXXC/T5s2WW9zyZQ3P87O9t9P3cjaJz+fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1w0u8wslMy9B62AtOTTKdWYNsPXcPBO4JCWmPfH+uvI=;
 b=Cj/Q7o7KiQe/OCvcOOFfb2ZIdjWRSaaXWUlZitWsEgSQ4rV7WPhV5ITJG4CE2JUtpCVQXcEpNN9Tnh/P8bX/90htbvEr9plBqftyOH3NcSJs9Dv1dO4VbKSozmQlqG9JoCpk3yeRxpmHoSpwS405j4p/tPBkvQol7kgfk4ZLkXX/UvhfCBR1+a5VQO3lp5bCRnEl9CSWpgTvdRjkQKsYvJ+MCvWSIfeoB4WUzhRL6c+CNdEVkGDe+Tze3yxcjDM46H+P7SHkSoCff1H/ks/3gE1yTykjqsjtllo7seBDRtWHMzgR4/PspktB9C4XER/eGnIq2DdSuTJQtVRlgollPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS7PR03MB5526.namprd03.prod.outlook.com (2603:10b6:5:2cb::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 17:00:28 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:00:28 +0000
Date: Tue, 15 Dec 2026 17:00:24 +0000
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
Subject: Re: [PATCH v2 05/18] iio: adc: ad4170-4: Fix out-of-bounds accesses to pins_fn[]
Message-ID: <20261215170024.700ee1ab00a15454@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-5-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-5-f51041539ebe@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0001.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2e::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS7PR03MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: c2ed423e-3b3a-40b6-df0d-08df5acceb8d
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261022075727099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223327099003|261009220027099003|261009223027099003|261102123227099003|261009221727099003|261021121427099003|261021123027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 rHIUCotk96pKDdjsMYBpnhSBwL2TNbFvi124cE6u6zj1dYXUz7g29akNwM9PJV52E3ZGHbWSTG8KqkJVZ8Qt8IV+3HcH+P1HHj8oMw4OuG4R5GHsMqTwMrCBHsuuzil+OssiVCYGuI6d1gfxdfAVaNPAez9Ph3pqXaRnXOx0qLhMln3Fl5l9NBGf11gPCoaR6KTwIdx4ewtTVRx4GX9UJCrKV3FawgcsWVVYomM9ehEjBgbQt1GBb7sjvYDagJH2OQ11sxHpsmSUMtxNLHwHtD/Aj6s97oLAD/SyXpVQHKqTjUrk9pbt8MWgq1hYXY3lu9yfykEjkuf7FApisKEjofFa1iToQl3RoDNNBiir+zCbz1RPxtFwoRmbtDwzUqi1gqP1DXt4te7ZhvNGRM/cz9b8fVYOzXPRqSQsPwzA4oPJMaQ5dBDpjIHHMoBNhHfjcRw84rIU+jP81xoN9Pbwkr/CMt+KacHMjCKgeKWWrAWA9uxmgSmO0UUXScobCcgpUnD+NfkP5Z/7ZGQVlUGM4kvjeA73dwtRUPPRXpVFwL3AbL2/6lul1sHjaMqQt0CD6lAX83XegIPcMZ/8JJrgkVm4AvRBJoPZjvW41HJPy3Wj/ckmDdrSExTLOrpZu3Pr0cdKktWU23/yiGju/EjspE1uXPy1aksTun8cZCWIzYk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223327099003)(261009220027099003)(261009223027099003)(261102123227099003)(261009221727099003)(261021121427099003)(261021123027099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?d29MSFhTK2NuSm1CbFhpSlV5blNxRERZeGVqV01Hc000NjcyZmxZQmZjUy9L?=
 =?utf-8?B?eW1oMUowMjQyN1dPbTdEYVAvNklSdUp2OXVxcEZEVzN0QTFyVXBJNFRPMzdz?=
 =?utf-8?B?QmxrMExLVFhKc1hiekJBQ0hzaGZ3MTRNTklBS0didUU1T0M2S1p3aVF5MkhL?=
 =?utf-8?B?ejZQSnFORVdoaXV6S1oydVZBOXV3cXNPMzM5ZDhENm0zaitKMnRkbFFDeU9S?=
 =?utf-8?B?R2JOcStsQmVaUlpxcE9iUHZJTU1kdUQxdlJ2cis3dlRQdTRCOWoxTC8wa3ZX?=
 =?utf-8?B?Tm1BT0poYWE5TUMrYTErVCsvVTNnczlwTVJEN2M0TVJ0Y0FkSGVRYlpGc05L?=
 =?utf-8?B?UEFwSU8ydktWQ21zd1IrK3pIUXJweHBRcCtxNHk2ZERiVU13ejYzcTlJUzZ1?=
 =?utf-8?B?OEgvMXJUelJudG5HRlZORDJaSnNGV1ZXMEZDaDNPMEx6cXVqWThFSkJxbzlH?=
 =?utf-8?B?SE1lbEUrOXNFWEhPUUE5UlNwUWhqdjMyaW8rQ0xTUXpBQ1JMU04ySzJMbThp?=
 =?utf-8?B?R2w0S2tsM1EvWW5Iazg3OFljZ2RncVpYbk5XRFczeFNGTEJuTHc0RmNGY1pL?=
 =?utf-8?B?dFROTlZmamtINStTaGRvUjFJdzRNUWhWRUVUN1BjeEpGWkRtKzhiR3hWQVNu?=
 =?utf-8?B?YWJFdXZEcFpjZjFRRlZRVzFUNmxISHZ0dnBId3JucHE5Rml4L3Z0c1RWQ1FU?=
 =?utf-8?B?eXFOcXJ2VDhDa0YvQmJYZDNZcTgyTk5ybEJ4bEtWQ0dVbnFQRERGMEMrK3FI?=
 =?utf-8?B?MzRicE5UMVdJTDNGTkpzNU9GZTJVT0hTL2EwdzdydG8wSGloZnJkOGFENGFs?=
 =?utf-8?B?bklGU29CQVNKK3YyYkVKQW03bm5ob0VwMEVteWJRSVdQWUNjR2U2eVZ4ZFBW?=
 =?utf-8?B?REc0WWMyaFFiblVWVm14UXh1SjBERldMdWZLc21KbzBHcEY1YWh2cXh4aHBL?=
 =?utf-8?B?S3pZbTROV3p5T252bkMxTi92ckxKSkZVWUMyb2JnMWIrRXpVdWdaY0JRWmt6?=
 =?utf-8?B?ck8ycmJzaGlDQXNPL1lJa0U1c1Z4YXFOd0VXVmhNTGw0VUp5cWtXY2VrV0lW?=
 =?utf-8?B?L244cmd0ZVBDZjRUTzFKelNIODdPWVU3a2tkaHAzZFhnQm0wTFVDcFM5SFk3?=
 =?utf-8?B?TkVuNlQ3ZGtMTkFpSDdnbmg1RkJTT3h0VDRyWXA1cjVlek1vUDhzZkNMQS82?=
 =?utf-8?B?c3dWV25LV1FkTUFSVGNuNkliNjFvSTdoZHdINkFuSG9mVTN3ZndUL0VLaEd1?=
 =?utf-8?B?N01xMVZ6QnFLZ2hZQ0VRV1REemNFWXplT21kYklhS3llRmw0TEZ1UGpqdmVq?=
 =?utf-8?B?Y1VSTWQxeFZPN1kwQUgybFVsbU1hUzZLbmxRTXJ3bks2TjdITE1PK2dQaXgv?=
 =?utf-8?B?d0tFTGJZb25EdG9FSzluaUVoV2NrK3JwaUlsRWxGZ012MFp1N3dDWXZWdGJU?=
 =?utf-8?B?em9NU3Mzei9qS0FML3JPUjhSNmxueVNSZU9qSjI0NWd1djAwZ21zNWF4VEhv?=
 =?utf-8?B?Nml5ZlVjWVpnd2VhVGZXcHZ6ZW1XK1RwTXdTRE1LZk4xNVBLdXphZWJONUhF?=
 =?utf-8?B?QW1zM3BIZGdtVHlObXR1ekxvd252M2ZxaTVSWnlWeWZ3R1hteHlONWVITDBW?=
 =?utf-8?B?OVZlRFh0NEo5YVpyNXAwZmhvM1MzUS9yY3B3VW5ubzZXZnR3Ni9LT0RXdnhi?=
 =?utf-8?B?WkEyeEVTNXZYNTR2eDhNWHVUZTU4eU5YWms1d2I2S1ZxUDVJcDZrQmJUdHBh?=
 =?utf-8?B?Tk1BNWpocSt5c2U2Z0VLWEd0Z0xZc3NjMUQ4Um9tNGNqUG5GdzdXdzlOVmpz?=
 =?utf-8?B?aG5NRjEzMW1ZYVhXSHY3VUxzZVVYa1ZJZ1l4cU50RGJjVGUwVlJwVUk1eFRY?=
 =?utf-8?B?YXJqNVJPNlFmZmtkbVhJb0lHQWVGV29NN0tBRFA2empSRWZFYUxPTVJmdFFM?=
 =?utf-8?B?TTMwMzdZdUNLSWhXYjFtUEkycFZLQ1NGZHVNZjdFSlQ3SWVSNUJ6UWVEUHZ3?=
 =?utf-8?B?RG1QWlE0ZlB3U0FxYUJhNzdPQXFOM1RDcnViL0RJUHpDUGNkd1QrdGx2Y3Fl?=
 =?utf-8?B?MWQ1bU14QklvV2NMRVFaODlmSGRTTk5PNktLalJubUJOVE9RRVorNlR0Ry9t?=
 =?utf-8?B?VCtzb2QycVVFQzNXTUdmTzJZZXJWYzl0Uy9mdDNOV3dlY293Q1dKNXpEWTll?=
 =?utf-8?B?ZlI4QlVyd2NOTU5DckFoU3MwNmM1WENYY1B2UHlOOXQ0TjZ1QmNJN2xndEJF?=
 =?utf-8?B?aERxSUlrdGV1UTdabm5RVXg5ZGFOK1llV0tJQUZvRk5rTy80cWFHZTVQUWVX?=
 =?utf-8?B?SCtNWmJJcUpnZkVtVDQyN3NpRkdpWlVST1BMbXd0QWNVVHl5U0JaQT09?=
X-Exchange-RoutingPolicyChecked:
	O5AH32QkjhvkAZNl+elNIzNW3BETiWDYRsmtq7U1+OU6fmCmcd2rDNgjS1wmJ0m5SpaG1QJ3Vn9GdbhabPqu/P704rDrFPsLvHp7be41coWwK+Uo6bU5PKqpYvbpNZkbvGujsW/ttjX3TkvzW+93w++wthH4OczEWeR6K+z6vQGRyWB+MyKak5OrLQlEjgzMHGJbNJppjLSoIWFAJ3EnSSzBt89epRXW5DtszPIBcQzEiClh6OrYlqgaw73CMyBeguqbZR6fp+iOD6ZhWIoEiyT+rNEWSw4aA0AdBy+XJybR4epU2aGSQ7iFiRdJ0j6XWu7jL0uZtGcewqn+/vXZUQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2ed423e-3b3a-40b6-df0d-08df5acceb8d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:00:28.3507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9J8nvNswwDOFh1AhDEN/b88OnU4CRfhj9nml7nWloYzlRZXaXekpCvyJC99cCQQM4m4IJxXEoYrj6pirpl3uqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5526
X-Authority-Analysis: v=2.4 cv=fvlJ914f c=1 sm=1 tr=0 ts=6b217235 cx=c_pps
 a=cXHsTeABgwIgPhuKzetQTw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=cV1o9_ZFJEiHOdvHiO4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0JCYoUBFgpeKl24ze8i_mXcTNl0sN6UV
X-Proofpoint-GUID: 0JCYoUBFgpeKl24ze8i_mXcTNl0sN6UV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfXyuIXgf8fbbYK
 sdjL24oXCIJzIB0emWg5aHKL1kEtwBGeaAk/fLQEbNOiKYN91/FSjbn+s5IgXGDisJMRMwUA69Q
 mXTyRt2IrmDX5camDPUsHG419GyC5Qc82Bvn/Gq2AtktVIfo1kcLN4aM6CpF0DQcKLskmoW5i8j
 03HAGRK7Ei6eHXi2GQB6FdB0RjjUW/c63MDnvaOZn/BsFmCV2mxY1XIZ3wrS4GK3q2/PJLiyaED
 R0hoj+8+gNZ0u/pUZmGopTILnnhFnv/G+vRxyEL3K6INhcE5l1B5cV/0TI5ewXU/rrMmhAXY3zH
 QFtMJ4Q6a0CStYV1WZcV6CyqX/lAivj3x/b9ss0+NH53RMd08exBVnuUsXqM72qXo2Xg2RKDL9z
 xztElKlsRGtuTCITbR6oZm1dwptrFBsJOX898DLvvXcvvHhN3sZaylEdpX2rAr6Kxwba6ROYaCv
 25+53jLASwUiTfSikng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX6Q02I/ETsbHT
 UtOjffqimrNxrateBbQ1ELLwTudRAP1mptTQ4qMnMiLb97auePXBgh2Z6nuRlf24dey1IaR9U0x
 M+GcX34Vfugwc43t9vF4M0SC8DUj3IVgb7na6uztxYUxISmObIp/
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150067

On Thu, 10 Dec 2026 16:52:17 +0100, Janani Sunil wrote:
> pins_fn[] has nine entries, one for each physical analog input, but the
> binding also allows special mux inputs as channel selections. For
> example, it uses common-mode-channel = <29> to select REFOUT for a
> pseudo-differential unipolar channel. During probe,
> ad4170_get_ain_voltage_uv() reads pins_fn[29] while checking for VBIAS.
> A device tree that follows the binding can therefore trigger an
> out-of-bounds read.
>
> Only look up VBIAS in pins_fn[] for physical analog inputs. Apply the
> same check in ad4170_parse_external_sensor().
>
> Also validate adi,vbias-pins before indexing pins_fn[]. The binding
> already limits this property to AIN0 through AIN8, so this check
> protects against malformed firmware.
>
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/adc/ad4170-4.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index a04ab03f3938..9bad480e69d7 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -984,7 +984,8 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
>  	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
>  	 * voltage generator.
>  	 */
> -	if (st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
> +	if (ain_n < AD4170_NUM_ANALOG_PINS &&
> +	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
>  		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
>  		*ain_voltage = v_diff / 2;
>  		return 0;
> @@ -2144,7 +2145,8 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
>  
>  	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
> -		if (st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
> +		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
> +		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
>  			reg_val = BIT(chan->channel2);
>  			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
>  			if (ret)
> @@ -2568,8 +2570,14 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  			return dev_err_probe(dev, ret,
>  					     "Failed to read vbias pins\n");
>  
> -		for (i = 0; i < num_vbias_pins; i++)
> +		for (i = 0; i < num_vbias_pins; i++) {
> +			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "Invalid vbias pin %u\n",
> +						     vbias_pins[i]);
> +
>  			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
> +		}
>  	}
>  
>  	ret = ad4170_parse_channels(indio_dev);
>
> -- 
> 2.43.0

