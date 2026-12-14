Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253154;
	b=RxWRrZ6ZttJf9bd+My3m6oD/DLfJnnmzMKDCe87XP8kDlZ2UIGXMstYFHd3DpZ2RavEs
	 ybRD72HDstNJKiUd1RCsXKjFuKdXgSiOcC9sqAuoO0wC/r9/cPyEbuc9u+VV/y2SjZwNp
	 Z04X6Lxxb1u27UsIcIJ7CJLBavA0LgUtruoNhO2+zLbuvn7hmNl3/+W3XH+Wg+GWt50BK
	 ePNZck5NjwuP5S9qo9KoPpkS0H3i6Ggh/i6Mt3ZFiCWYIb1iw6fREqi4C0ak0b2TSmb7K
	 RSrGh2f/cIr7mLpRnIBDzWOoo2BsZJVGWtmNZ7FPDBUSwXoT/Gp9/3gqn6oGmotfskA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253154;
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
	bh=/l3JFq35e5gOzvpWlNqrhAXIjRZlstaFo7SC654HDaY=;
	b=i4NleyS0xmDHq2eU9FTBAhFVnqKSpBxRWT3ERMREt59keXCLIBgVE33PgHYM4agQVz/z
	 WAFEkhl/JeQ4sKMTLWuwC+jn2lGQMgDc8BDvo0U1UZa4AZZgbBPOuyIGQPs85qnsbbTbZ
	 YAiqeQGI6NHmzMomOqOyvJgqdMcZ5Ylb3xnFQqPK53cY6RQ8NFIDi3IMXA+I1+cWf6UBD
	 zjkS4PZhroaP/d+iiJtzQo67aq8iO3C8i7P05gQ7MplCl5KV5RIpoXnlkDrEwmgs0yylX
	 dMc1gSIy7x8n3pfvC9cv6fDsfkrGSJ/4b+ANBoEV2kMTxUnBGUyMHmuctuHd4GIV49g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=FTkyFtAd;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n8Q1sRD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB33606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=FTkyFtAd;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n8Q1sRD7
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBKODu3739934;
	Mon, 14 Dec 2026 07:59:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=/l3JFq35e5gOzvpWlNqrhAXIjRZlstaFo7SC654HDaY=; b=FTkyFtA
	ddbqDTITPknimDboF9akAo56pr099boV1lRMCQjjB+giB0sUKp5r4/GjDe35joB8
	JuZED5pGRmI0Lv3Ow8CcTK/BRoKNg3aPaOleMpAQqzJH3qDZCAyedWHMkvfoeM3a
	XqJN2+IO36iLgzcr1gcJw0ELFmOoLmW4jBGUP6ysd8lWaAqK/qXGTpd7WxbsD6jO
	DZenbGxO5kMUvcbh4Rh69H1DFxTiu95GNxEeoRh8WvOnTm0+8XPnzPsFb7d2FxDK
	l7JZY14UCGsvSNLz5IniD5kb94ZyoPDvPpCqClHeDGiT5eH1mJIGORyOCuMhHLHy
	XYCr8d4L+yFq+7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=/l3JF
	q35e5gOzvpWlNqrhAXIjRZlstaFo7SC654HDaY=; b=n8Q1sRD70GIjZg5zRi/vG
	7hoZaMhtRVD94u8/XqmM2qBwDTc5Ft7epP2Qd3uDoHB66/Ds4DSytZtwrQPtL8q+
	CMADZaqjuJVUC0Bk+1wzrqEbrZ6fvjv29n6TjO5bcPYkcpjc2H/6Vq/L/xML/zO9
	wpqc6cD9NN+q+tyDGHQgPMJTlC3BaU2aVJB9WKkBfcZV5dWuFiC3zO4AeM9ZG9K2
	OOeA//pDFtOItUGgERTVSmCFIw6o0QblIs548TIJZJJTfkDeGKWdgMls/oo01KU8
	V4Zv64kZu6Jnn82aPRKE3lypoyHDpb2mWYG5HjO0SrGVI5tudKR12lMzxeIRP4hF
	A==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013008.outbound.protection.outlook.com [40.107.201.8])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jh42609tt-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 07:59:10 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cuzc5sMCI/UUMyNlsGq6bmpMdLp6c24aW5khbkTogO/l3Hidm/5RWs6GTpRtP+cPRsTrr5OIFtk3aTVVVUKBDHqNkdHXgZyXjzi7zrRrOvT5hPMwv4u78hmAyConnlHvq7JGwSPdWq6JYTvN2qnxRYpoFDjctBWV5gB5AVKHviFdY9RzfNJ71ndHHpMoJNt+1wwGESuZNZUERMxZYsgB0n2Fp2k6klyrkTQILm7xQK4cwo+KJvfY+U9lSI0FiSyIos/2fcC+W50a8lnfoJiHxSTZ4Y1DW4bjAF3uG8X/NPjJI34NTtIQNg3zWwy65oCbAsJQO+kHSU3uC13AyLbs3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/l3JFq35e5gOzvpWlNqrhAXIjRZlstaFo7SC654HDaY=;
 b=cKcCZaGlhXr8/AY1LCuAhuhnb2eQojQP6MfmUEBc49btxZNASgEQLd8OixcWg3c4pynAPJoDw1G/Nx2yQEybjH34wPk0kwZ0Y/nsMZgO/TDOVurHf8u/fTaClgPsumvppdcHxTHfsjs3wdEkNb9YZqRoxPNmKh/pVJfNV1kyO3lkZnBd7kQo/R2c0VLDW4v/u3hRhANLWBZAwMaNrnzYPoiqspGITeDxEKbtfFJ00O0uMpuXf7tWvVCLNxQt0TRMo20cXKnuPHtRqe0JsXBUcl9NdaAeZkb/teJyVV1F3qjI+46g8ToVx0FE2sjK0Dvv/1qvg8Q6JlSB5EtBqwHpfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from DS7PR03MB5464.namprd03.prod.outlook.com (2603:10b6:5:2cf::12)
 by PH0PR03MB989175.namprd03.prod.outlook.com (2603:10b6:510:3b7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:59:07 +0000
Received: from DS7PR03MB5464.namprd03.prod.outlook.com
 ([fe80::61a6:72a5:5a14:4e4e]) by DS7PR03MB5464.namprd03.prod.outlook.com
 ([fe80::61a6:72a5:5a14:4e4e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 12:59:06 +0000
Date: Mon, 14 Dec 2026 12:59:02 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, linux-iio@vger.kernel.org,
        Michael.Hennerich@analog.com, eblanc@baylibre.com,
        dlechner@baylibre.com, andy@kernel.org, Marcelo.Schmitt@analog.com,
        linux@analog.com
Subject: Re: [PATCH] iio: adc: ad4030: Add support for AD4032-24
Message-ID: <20261214125902.abd86a778e2a37ab@analog.com>
In-Reply-To: <20261214032323.7d8a37e9@jic23-hlaptop>
References: <20261209025523.80747-1-me@jakkapong.dev>
 <20261214032323.7d8a37e9@jic23-hlaptop>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR0P278CA0101.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:23::16) To DS7PR03MB5464.namprd03.prod.outlook.com
 (2603:10b6:5:2cf::12)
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
X-MS-TrafficTypeDiagnostic: DS7PR03MB5464:EE_|PH0PR03MB989175:EE_
X-MS-Office365-Filtering-Correlation-Id: d8d11490-c095-4efd-aa35-08df59e20972
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261021135927099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 maNQKJDq8vhUW1LksC12DS2WerP7xOMWrqOWhnA0iAlTHiuF4wFC+o0nNJIY6WYG3y3pevBR9rLr9f3b7RGoukMUb9J43nlMATzeOZEgfdPnRBAOYlcDayjkLcV9REacP79vx6jGuXY8jxUe7Eapi+LAi4yDTnoBAN+GKfR+TtW8PtrYNbTrmnfxn8jZKKmNJEJIRIxQR7AY1r5x03fnR3OPNdi62xEgck9/VCZHfQMwzdbOmOoTbxyKi0JggRF8etGWb7+iNxl7Kj7tfDtRhAdTgXfWeSBJaFuFv+MBmzVVvuIseOKpXtgqKhzYphtKpk+uh4jE1/DM3eKbE3E/tKqF4mN9wJ2BGU+nwpzvl4dE/+9onB5iCIKNZM5CrZ1cVBB+UymMBj5B/vuwLYdAJAohD+7R6cszE5Wuyq1MMWCMPtZX7zn83h73nKGClWquQOO3sOOJquCAqJRVtkveL5uJnUlCWQBf+/BWtc74b6NkrunMyjJVFC3SiZYi2HfW2/rI9d7yLkeYCr82YJLkxnQ/qdg7cp/B63HMZg2ayrQCD46zyN0xOB+fYIIiLi/AepdDh9yfMYCxMRO4V4OQuwP10Rl1IpK0heiOlT3b5+GN61iTx1Qb0Na41nSbGTly
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR03MB5464.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?azZZRElKTGNvNjU2eE9LQlk0WVh6eFpqUUh4ZjJEd1BZUWZNR0FuTHc4TTB6?=
 =?utf-8?B?cnY1dk9BWm1lS29IRlRHcThLTGVocG1FVTZGdTZhVE9PNURZZFkrRUVZWkUr?=
 =?utf-8?B?SDVoM2tiWnhjVysrenhJWWdydzVwclRzOE5pSGI0WUdFcUxmODBFc29nNno0?=
 =?utf-8?B?WHVqUnl5R3Q5aXRKbTVPUWt6S0tBQzJnY09HdkMxT2hMRlJ2UGhvWFhIR3Zj?=
 =?utf-8?B?YnJNUjhpTEFyZnJjdDdDci9IZmEwb3ZOR2xFbjVEendTTGJDdFpjTUFHT2tj?=
 =?utf-8?B?WlhSVE5ubHJJL1NOZHlKTi9GMndQdmo5RG5xTjFzQndETko5VjJDTlVjQUsx?=
 =?utf-8?B?RjVzWmF4T01iMmFqL1VDTG03a3B3Y1M1cWdNbTlhZEk5K2VYSTNLbW9xd2gr?=
 =?utf-8?B?dU8zOUY2VFl1bVc5M0VheVJIeHBOTlpZWjdVVTNtcTV6MFBUVE5OQjZBNkhJ?=
 =?utf-8?B?V1lUK01hdkVyWEtKOVhXaXA2NDdGVGNjcHB1WDVSY2JqY1RsM2F3WFdERTls?=
 =?utf-8?B?ZWRDQkgrdGZ5WGVkMVpQRWF0U3VRM3BqOUdiNk5zZU53Vk1FN2liSFJ2RkpE?=
 =?utf-8?B?eXYrNDF2b0JxMjF6S2wvd1ZrdXdhQ0phUkVoV1lhdmFpQU1OMnNxR3Iwck8z?=
 =?utf-8?B?dHVlQUU5MFhsQlZZUHQvZjk5eUIremhQS2hWdVVyUjVhSnhxcm93ZjFsalFx?=
 =?utf-8?B?QzF5bjFYc0IwalUyWVUwY3BTcE5ML0pUazMwclRYN21qZTRjcUIweXBWb1Y3?=
 =?utf-8?B?QVcvcXhwekdLTUY2alJJVVAzTEhoMmEvSUtjNXpYZTFnME41R1czMUtieFFj?=
 =?utf-8?B?NnFmTmpxK0VPYUZQOEFReGY0TXRlaHFWWWNsRS9JQm9Ud2NkMGpqellIZ0VD?=
 =?utf-8?B?aU9seThtQ3JBZUNrTXRJWlhnQjZHbG4yRksxTFlyR1g0Tk5lb0liR3B2UU5B?=
 =?utf-8?B?UnlvcTlSZ2g1SXZqcFRSY2J1aGI2TWM1SFE0UmpzZDFGMTBYaW1vRzJzNUJ3?=
 =?utf-8?B?WU1tUm1KRk44U2dFWmZtQk1NS2orY1NNTTJIZTIvbFBoSm1PSVBhNkh1cjBK?=
 =?utf-8?B?K3BsNDl4Nm5QV09DdUR4enk1OGlBdjJKT3owZFNXblJPaHJQZU9KY2xhNGNK?=
 =?utf-8?B?Z1FRVjVzelNmTnhPQkFxQitWR3hkcVBTSUx1V255SnRPRXR0eCsxQmg3Wjht?=
 =?utf-8?B?US9YY2FmS3g2S281dG4vZVRHLzhnN2ZPeFlNWE1uRmZ0em9SSjI4Z2ZNcXNl?=
 =?utf-8?B?OWdva3k0ZmxLRTdINDFIK2J1ZEFsWW1ZdjFqTVk1OU1GRjc2QUJqcG1zRVEw?=
 =?utf-8?B?WG9aR09YRUx2Ymw4ZXlRK3BqaXV3RDVVMmIxUnlaenNxNmFxRlpTU3ZwTjFs?=
 =?utf-8?B?Ukl0aUd3c3ovR21VdnhvMGtrT3E1MWw2dDg3eE1nUy8xQ292VGhkc0RGWnV6?=
 =?utf-8?B?TVZxV0l6NnMwZ1l1RDNWN1BEY3k5VUgyWDZDMEhEc3F2VXNmODVTNFBkYmR4?=
 =?utf-8?B?VVB6RlFNcThuZWMwRkcxbUxnSXBtaHpBVGZEU2pqRTJ3U0wwQTlFQzd2Q2JS?=
 =?utf-8?B?VWZ2N1piMnVCTnV1K1hENnlqbGRUVDdYdnZLdDhyY2RPWTl3Ui9LWHdNS2xp?=
 =?utf-8?B?ZjFnTGNaVjRTSVJyM0VUSjNVQXRjQ0tLb0lTMUNIWTJ0a0NOVXg4bzhJWXpH?=
 =?utf-8?B?MWRkVjhuUFYvTDFOTlBFR3lsT25tcm50cG16M3hscnFHbEJRK1VMNVRwSzI2?=
 =?utf-8?B?T1ZSUHhRMGlLV3lFYlV2am5ETXFVVjM4K2h0ZGVnQnBMSnZROWdsU29CQ3hM?=
 =?utf-8?B?QWVqM0Z1Y3RTMW42d3RVbzZkRUZ4NHdXUzRvaDdQSWh5RkVPZkRDUFpoZnNS?=
 =?utf-8?B?WE5IWXlnQ2l6RjcyWnkvZ1VWSkRpZVBQNVZoL3grS0QzUDcyMlVQUUd5N1pW?=
 =?utf-8?B?OUdETzFUYjRrRk9USHBiRmdBaFc5RHNTYmNVTUdLcWxPMnU0WHBYTzdudVN6?=
 =?utf-8?B?TkZTeHNDWkNIZFRySTRiS3hOYjNGQStnOE9sSmpGbFV5ZGJoV0laWTkrVGlZ?=
 =?utf-8?B?TEJEQ0RuN2JiQzV2ckcySm8zS3F5K3piMmdvK0NHWloyS1IyODdDUjFIUmpZ?=
 =?utf-8?B?bjZrbk8vK0pwdVpwSG5zWk5lUVVBZFRMMzZuMEhtSExIbHE0OVlQTXRZdWUw?=
 =?utf-8?B?eUEzcHFzampnSFlMeDhqemlxS0FpNURnT0RZenJHY2lMclNvaitTNmdsNDU1?=
 =?utf-8?B?RjVHSytqRnBDZjFKN2JHSEVLL0RTYklrUGZqYi82ZWt1VnNxblRjTGtQdFBI?=
 =?utf-8?B?NnY3SE8xd1BLMHhWSG9FR3I4a0lCUDc4RUMvMDRtWXNybVhxYkxjdz09?=
X-Exchange-RoutingPolicyChecked:
	fxe7GU+z50+4AO/g4t1gSQxpCn+3FaatOodKRpYLvSMLgEnXk9cMlZ8llf2nd/HEAkTJgW0ihao0iV/ZqCvqJfVGg5xzz6lE6WA602r3Gq1emcV25HITz7qbyesKq/i4hFRPAXmLwNeYKkMTyPArDR1C/J8IfLK3dH7hdjZFm6/uIKVVl7kUnNiAPF5mzwCXsAde/tBiMP0FaktILWLHySn6KLaOe6A8AWtRWlcWr0HIOnQsG3/2IFLr5sRj4smUhp3qFACHADWr0js/mNwIn+kxH77J9mjkCsmXlLQdqc91DRegOcBvWyNtMS7heVBZe2mKdV/IbEPxJRhB8DlmTw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8d11490-c095-4efd-aa35-08df59e20972
X-MS-Exchange-CrossTenant-AuthSource: DS7PR03MB5464.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:59:06.7914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uCEBD2sBnhjnbo2wJouoiXs9EQ1E4o8HWit9nwneZVPrJt/k9ydcnwg6X/UllZVboDDHQRT9RyPHLQLDivv2RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB989175
X-Proofpoint-ORIG-GUID: v4mvcKOcFtb1hz905-7Lmtyv5dfWRbC_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXwdUljGa8Zati
 21GcS5TDVJ7yoEgu1hM4qSYCzwA9PqAD3O312OBsnKOM9bz1t8yASa3pwuQyuL/HnUnBhRWDo0G
 0OKq9c3BSLvEACmrqZe+H7a4aUoo8cpcqW9akNXEanLEt2817Hvs75XM4nV7033Ixd4VGs9aKwc
 HIo9zLcQaGFXOPSGXwSr2TSm2O9rbgySAn6HjZieGL1LT/PovDZ0QjUqD49lUbNdbBRlREsS9St
 EfRqFMveUJrQ09mMr5mfd8X6FaE/x2tTtLqNfh0sgky0tlhSngmUvjs45qEVATVv8zOhk2Id7t2
 shL8Rxoly8DtD9v9r4F+vNogPoaS5d2uplufveBuzw/llIupgVmTBQbUt7pEbuNk4CX86i05BTs
 pFix67hKrYE3MeQ1IfU9qNyjR1NGg/4oJ82Qwwq9ILctUOYTpOq2t+AJsU68n8MZ9OHHbQvIKJg
 sr5RWGD+1E30kTaHQhw==
X-Proofpoint-GUID: v4mvcKOcFtb1hz905-7Lmtyv5dfWRbC_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX/+jHAeDRCXXX
 DpzFVPeDOkV7lxudzHAXfApoCKDYvzGHRWVLOQWmwE555a5QzmzWi5au1cR8GR5JwaMeEKlS5+J
 XvoMfQtJcT7053qP5pW/7EJhdEqGYlGCVHSfn4UB0oxB8YGp5Rzx
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b1fe81e cx=c_pps
 a=jhI4MnfeDZ9+1dpq/RhspQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=NEAV23lmAAAA:8 a=3ycxeUKJSB-PBqyipj8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 clxscore=1011
 impostorscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Mon, 14 Dec 2026 03:23:23 +0000, Jonathan Cameron wrote:
> On Wed,  9 Dec 2026 09:55:23 +0700
> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
>
> > The AD4032-24 is the 500 kSPS version of the 2 MSPS AD4030-24. The
> > binding and Documentation/iio/ad4030.rst already list it.
> > 
> > Add it to the driver, with its chip grade, a 2000 ns conversion cycle
> > time and a maximum sampling frequency of 500 kHz.
> > 
> > Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ad4030-24-4032-24.pdf
> > Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> > ---
> > 
> > Notes:
> >     The chip grade, cycle time and maximum rate were checked against
> >     datasheet Rev. B. Build-tested (W=1, C=1) only; I do not have the
> >     hardware.
> I'm nervous about taking patches like this.  Sure it is common to
> support a superset of what people have to hand for testing but that
> is normally the original author who is hopefully very familiar with
> the datasheets for the family.

Yeah, the patch looks clean but without testing on real HW, I'm also a
bit on the defensive side. Even more being this a non trivial driver.

OTOH, I can see this part is supported in our out of tree driver (we're
still missing some stuff on this one so we can drop the original one we
had) and Marcelo added support for this one [1]. So:

+Cc Marcelo. He is on vacations AFAIK so it might take a while for him
to give feedback on this one

[1]: https://github.com/analogdevicesinc/linux/pull/2478

- Nuno Sá

>
> As such I'm going to leave this one until Esteban or one of the Analog
> Devices folk has time to take a look.
>
> Jonathan
>
> >     
> >     AI assistance: Claude analysed the problem, checked the datasheet
> >     with my confirmation, wrote the commit message, and a local Qwen
> >     model applied the edit.
> > 
> >  drivers/iio/adc/ad4030.c | 21 +++++++++++++++++++++
> >  1 file changed, 21 insertions(+)
> > 
> > diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
> > index d619501290831..beebddacfb336 100644
> > --- a/drivers/iio/adc/ad4030.c
> > +++ b/drivers/iio/adc/ad4030.c
> > @@ -44,6 +44,7 @@
> >  #define AD4030_REG_PRODUCT_ID_H				0x05
> >  #define AD4030_REG_CHIP_GRADE				0x06
> >  #define     AD4030_REG_CHIP_GRADE_AD4030_24_GRADE	0x10
> > +#define     AD4030_REG_CHIP_GRADE_AD4032_24_GRADE	0x12
> >  #define     AD4030_REG_CHIP_GRADE_AD4630_16_GRADE	0x03
> >  #define     AD4030_REG_CHIP_GRADE_AD4630_24_GRADE	0x00
> >  #define     AD4030_REG_CHIP_GRADE_AD4632_16_GRADE	0x05
> > @@ -1646,6 +1647,24 @@ static const struct ad4030_chip_info ad4030_24_chip_info = {
> >  	.max_sample_rate_hz = 2 * HZ_PER_MHZ,
> >  };
> >  
> > +static const struct ad4030_chip_info ad4032_24_chip_info = {
> > +	.name = "ad4032-24",
> > +	.available_masks = ad4030_channel_masks,
> > +	.channels = {
> > +		AD4030_CHAN_DIFF(0, ad4030_24_scan_types),
> > +		AD4030_CHAN_CMO(1, 0),
> > +		IIO_CHAN_SOFT_TIMESTAMP(2),
> > +	},
> > +	.offload_channels = {
> > +		AD4030_OFFLOAD_CHAN_DIFF(0, ad4030_24_offload_scan_types),
> > +	},
> > +	.grade = AD4030_REG_CHIP_GRADE_AD4032_24_GRADE,
> > +	.precision_bits = 24,
> > +	.num_voltage_inputs = 1,
> > +	.tcyc_ns = AD4632_TCYC_ADJUSTED_NS,
> > +	.max_sample_rate_hz = 500 * HZ_PER_KHZ,
> > +};
> > +
> >  static const struct ad4030_chip_info ad4630_16_chip_info = {
> >  	.name = "ad4630-16",
> >  	.available_masks = ad4630_channel_masks,
> > @@ -1770,6 +1789,7 @@ static const struct ad4030_chip_info adaq4224_chip_info = {
> >  
> >  static const struct spi_device_id ad4030_id_table[] = {
> >  	{ .name = "ad4030-24", .driver_data = (kernel_ulong_t)&ad4030_24_chip_info },
> > +	{ .name = "ad4032-24", .driver_data = (kernel_ulong_t)&ad4032_24_chip_info },
> >  	{ .name = "ad4630-16", .driver_data = (kernel_ulong_t)&ad4630_16_chip_info },
> >  	{ .name = "ad4630-24", .driver_data = (kernel_ulong_t)&ad4630_24_chip_info },
> >  	{ .name = "ad4632-16", .driver_data = (kernel_ulong_t)&ad4632_16_chip_info },
> > @@ -1782,6 +1802,7 @@ MODULE_DEVICE_TABLE(spi, ad4030_id_table);
> >  
> >  static const struct of_device_id ad4030_of_match[] = {
> >  	{ .compatible = "adi,ad4030-24", .data = &ad4030_24_chip_info },
> > +	{ .compatible = "adi,ad4032-24", .data = &ad4032_24_chip_info },
> >  	{ .compatible = "adi,ad4630-16", .data = &ad4630_16_chip_info },
> >  	{ .compatible = "adi,ad4630-24", .data = &ad4630_24_chip_info },
> >  	{ .compatible = "adi,ad4632-16", .data = &ad4632_16_chip_info },
> > 
> > base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b

