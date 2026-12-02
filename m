Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231184;
	b=wCKAillknbULoaOPj/5UcbmiwXsVdWPKnkX9eis04AO8KMS/9X8fTbDatq6Pujva3NkB
	 EwPNnYOK9s1WXKl+9sZEB+AmRbH8XqFKSx5OYuxVOw2sZgheDLPKxaiJJtOhBK8ZDDryp
	 R9a7KKc3awNH6HPqZYl83BmZnHD4lp9Cji4F+ptaBIwOMQTZ6725c4WPNUxN0kTWdgD+w
	 LMkVNiF0Y1HWE67IRPK0dZ+wpsLZcL73aJxC3ygGRc8NT8C2DcwnyM+RMFptAygL4Kyz4
	 ZJZpNbTprxyLrULYr8/tTc3oR530AC0G9tnMTIi0WUYLcsRTVQKd10GujMFMepSkIAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231184;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b+j3405X+fu6yGuZ7L2uic57onNffwhjYL2REavuVk4=;
	b=U1XL+B51AB2bMMn0k8OghgcoUSJQwzneHmKk6sHtaeq585QFlNdVu3XUJG5EV463hmBL
	 7acXxdGcWJyaZVx1PldEHVkWBBJJXBcbkRNOA4fKpmqfJ/5/pKDC1kpbn/Iav6B6zSfLs
	 0hRib5qy0x/cV7YfiVeN7bVQ7gRdHNYgy1b0spCOlMGmKCCI5kE1HbDFEbZfcduhmeFkv
	 ZSqWpKLKgUosV+IXKn6zUIoeSd2K1feMrAa+grM3L32VGxXQBs3Io7LL7wUGGVJfBX5q/
	 EvcP5NgatMB3N2xc9l9ssOw8g8hlE+2R3KJlCR6+nApY9nDG1PWX17n5Wk1KkrZF78A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rwi82KKa;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tLS3EVT4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4062D606A32D;
	Wed,  2 Dec 2026 17:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4062D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rwi82KKa;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=tLS3EVT4
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxEOm1405051;
	Wed, 2 Dec 2026 12:06:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=b+j3405X+fu6yGuZ7L2uic57onNffwhjYL2REavuVk4=; b=rwi82KK
	a5Y/eqx8jEdUvPQQCB18wfocXFX7aHk/iRMMqJAyt26nDngK1Wv8DNJsBj4/tBCm
	puoJ/5qnFs3vcT4uulqkcCbnbRZLZiMHSkc7NQTBianXOUdHEfZyHdQqFvAelpMa
	4uYbp0x9RO2s/cRD6DGQCKrpEV8/fudLg/kcTbKMy5QPDfudz5BdzKunv1ynfm0q
	JPNv8HQ8/Tm4cuzeDRCcf1LeHoTs6mrIZHRgFcyauZAKYsnC3jrfGYYGhIaGewoS
	/tgYCsRHj7D/OWn+btAiGMLkJGZ0SG8Do3m8DsKqYnBE2gfGphlQA5FLKsCKNHep
	OhzYkcvcFeO6xlg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=b+j34
	05X+fu6yGuZ7L2uic57onNffwhjYL2REavuVk4=; b=tLS3EVT4Nufs/cEHBrovI
	0KrKxT6iLuGiikhLtypyfyrqWG5mU5pE63LTfDqnlM6zJzypyz+oCzXnRw+OKX5Z
	oM7mTMoeHlnHnJ8qPoOMLVzRJZ2w7RVmHxUdQxXJrBGlasC5PxY4wFrLDbYWYjg7
	xqusaxuea730DVbyuewznUCYebFTXqaacrDfudFf+XqlflKjOKdZoF4RvzTBBfnY
	DKboqLBTM4cSTisq3za5v+3pFJwoUuvBbeLzgm6O2Qjl8gOlcyEbXkh9UCP3NMas
	w3B/ah9RX4JRX9YPu7vS5CBfZUwEqtXwtHYwo3To+tfoBRnHNKWTHSlKNllXO5ZI
	g==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010030.outbound.protection.outlook.com [52.101.46.30])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9xm7f9cm-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:10 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vZQYp64d++PAyCW20LGXgI1wGbD/k07TuXLRSunccruuz/ucWcbwvUknBpdO6lsKrS9Zoo0w/YmfCy8g2jhxLWVzqxyUPFSUzB3MN2y2z9SENBvT+sjxwdmX3UdD1YIriG1JMURm0ia2t0pqEByt7t1WAHaz29mU5rMotPV70plp3qAewqBdNjTivo26X+XkyDakSU+OPxe+d7zke33hlFTx8ojLMgk5BwwRqUyAc5yGXZXdEBonHtk2PJ5Kt5Eh15mktimF+/2Zd8BK/NMoHYGaoZHSiy9WZDXL4kZYNlzNomBrvtMWSW+X7cv+piutAgWgrgzidewvV/ZuzUK2Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+j3405X+fu6yGuZ7L2uic57onNffwhjYL2REavuVk4=;
 b=MlFo6kCn0S9Yhi0HFyNmfKfshkH+xq4JC52QELSTz5IQuTHMZ0HEGxsgcjpj6aFkvnKykEwHbYny765xpiREvwabWZp/AUmdOwWcWR26eipPEnDK2LYEYSifRO6qaYEMhLKGUSnS0YEnBrXZvOF6cA8/yFKi+J7j3wPJ3avWWibHhgmAannV+Yfn3qpUjiuqzq7jgsqUrIqNJekEvc2KyIgBaZ28qJeE5HC96IXYP/lfZCA1nBawrWzTZwc6YxhB6PEttyMQWQknkxr1x9NxAvucnyfy9eWCjkp139Olo0o82Br0bJPP1uzRlKseo0jUyhZi2HnJABIcBq/eXF+Yig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:06:06 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:05 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:37 +0000
Subject: [PATCH v2 05/11] dt-bindings: iio: adc: add AD7793 and similar
 ADCs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-5-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=8845;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=DOytd7EJp7awwl5vZWWwwnPvROgmqFDd2kOyp3YelVI=;
 b=dRXaiwIvxdPRLciyD7imQevHIc9uwM6NHzyV8BfDLYzGB+OfsQZJYEeHFUJcMhc8ClaCVLRNx
 57UGnwDEz/nDBrz/r9aZ5CcGAtEcpkyoIjdpUXdj4pjy94r2WNQOEW2
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: ZR1PEPF000077B2.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::428) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MWHPR03MB989340:EE_
X-MS-Office365-Filtering-Correlation-Id: cc2b2e7f-9063-48ba-836b-08df50968ce4
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|5023799004|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
 e+2/y52zqVjHtaJVnhtDhH7yQEhs4WgG9H5M76oQNFdfL6tf8+jZbRGYzDiTs4V0Ee1IkPjkDhvCR9fa4gTjVQGirzVfK31/44IncVU0R1Sv78FTQUiD1d9HYay/Q9A7wPqo8RDSuaKbqhJkI5GuK4fC6+bKa7BUcccMu9LfKrDr6PzrsupfvxjdncnV2QtdaCo3jkNrFHW0c/mO3jxyyYgjMUEGL9I2rq/YXxBpI8Udy8kb36woZY8wH9OyIsut7vzhFa/Ej4dGqLmcu6vBkudo1sy554/C+I33hMuD/TyLEum9owWxFHX4w6pi/5vSkNgpaUqsyRJ70YLqkckzj81RRFe/1aiaKgWiAVbG9douYe0j57/vc0tpQfvGoIwjCnlQDo7Ums5dWGRizonlmrH1WtLTqS0qcOi6TqH/QP2qT7MzwT1wfJ1Y8i/tsE2LasuDqfRHKwq9gL6pwkwA4G9ooM+wR9P3dVbWpc/2cHXkStMj35Th3JXjlaSK0gI/xC0pnrG2VU2d/KeZqDrWlwUgkg9neOa244mpsya5D97LV6Bcl0kXLnn1dLEOy8kSxp9nfU8QTBVFzv2t2XtXnkWJ8kuQU42dQpnjmv9CyL8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?THdVU2lKcjNTQnVEME9JRVJJZlRlK3p0eW0yR0dpUzltUmZCRnYyaW5DdGhn?=
 =?utf-8?B?UGhCeTVZZE5hOUhSK3I5MFArRFUzV2ppaVRHSXppQzNxVmpSd1lKS0xlTE10?=
 =?utf-8?B?Ny9SSzFHTXY1NTdkV0FmZTduWTZTSDV0b0ZoM1FCa1N5RnpGVFBtd2V3QWhJ?=
 =?utf-8?B?QklId2hQMHNIVkNCZFo4NWhMeDd5TTBFb2VpaldQWVh1N3FXSVlPSGVpSyto?=
 =?utf-8?B?TkhiZEtGR0I5bHNNZXlWT3ZlaXVvUlhxV2dKb1BYQUNSZzZBWVFlZ1BuVDRq?=
 =?utf-8?B?dG5Gc2M0WDVUdU9zZnh6em1BenAvcTZ1RWM5blF6ZktORkl5TU5BUDQ4L1Nx?=
 =?utf-8?B?d2tVRFJMZ1VZMENMOEdCY01Mdk9NbWZyYVR4ZVp2a2FrNFRrWlUyQlFhdlBC?=
 =?utf-8?B?enVNSWhoTEVlZE9FczJ2dmF0clFwaWdzUVVkbjUrcURNcC9WaFJqSkxKeWth?=
 =?utf-8?B?ZWZnSnVWY1l5cTRUNnFOVkNXL05sKy9ac2NFT2xRcHRrSElndFRrdytwd1VU?=
 =?utf-8?B?cmJ3NE8zQVdLa2QvYWxpeFEwU0pTaFk4OGNoNEhqOG1ZN3ExRXRIUm1semNI?=
 =?utf-8?B?N1FQeGhMcmJSNHlPV1RTSHhYRmJSdWd4OVVOV1hJcjBDeFN0VU1ELzcra1Y5?=
 =?utf-8?B?blNkUnZoSkNUSThPRXpLblpENGZGQkZ6NzN6bTFSN0JkaGxZaFlST0pTQWti?=
 =?utf-8?B?NWhRTVhCWGpBdVU4TENWWFFQYTM2cDBFVVl0YjVXZlVwK2pBMFVDY2Y3QkFl?=
 =?utf-8?B?a1VYb0YyOVNKNVRDbDJsOG81ZjlKTzZKbU4xS003NWVRcXhEcm1FNU42Z0ZU?=
 =?utf-8?B?ZTVFWWlrd1dtQTlCYVJwMVBkL3BacDhyQ0lVbE1KSWFXYzMwMXA0Rld6K042?=
 =?utf-8?B?VElJRGprWU16enBxd1dNRGhKVjVOTnpTUllZTHBxRWo3UGdKaVQ2QVZ2OXc4?=
 =?utf-8?B?bGs5ZWF0c21mYkhIbDV2SnptUXF6UkQrdzhscnNMQVZYVU14MWxCREVJS2Nz?=
 =?utf-8?B?NWlFOTFKbS9Ia3lxdS9CMmxTVGNESzBHOENqK0tmc1h1aVFaalRvd2Z2WkJW?=
 =?utf-8?B?Q3BzbXQ3OHZDcnM1QTV0M3AzVkgwRWQxdXViL3BQVm42UWFZUXk1TjQxdW53?=
 =?utf-8?B?Q29JMkdVZGx3SU1lMkZZNUxIKytqQllhVEhoektLcjArbVo4QVBZL0JkZFBG?=
 =?utf-8?B?R1lQTXQvTHhnUzhKZ3VqN1dvNGc1RFFMais2OFZNVUdySnR3Nkp1Unc0aDZF?=
 =?utf-8?B?YStrcjhpN0owQStOR1A0cnh5OFJhSHM4aHZSbVdDYW1KRXlPQSttSForL2NN?=
 =?utf-8?B?UGhUeXpqQm5TVzk3WmhlRjlWSWkyTy85K29sRGg1aDdMSnRvU3JQQXBRZVZ6?=
 =?utf-8?B?UkFmcHRsQmp1SGFrQ0FaWm9Ed2g0dnVVdGo3S2k4RzBveVMyRm8xcDhuRXRG?=
 =?utf-8?B?OHE0TXZwK3FlZWFXeHNJZzk3N1R2SnpBZzkweFhseWlCQlBDZkR0OThrNkpo?=
 =?utf-8?B?dFRhVnhyZkJmMXpkMThRa3JKSThvMjJIRkE1dVY0U1FzS1ZiMGNpNjVTbDFo?=
 =?utf-8?B?cVJlN1lkaVBsdkVXT2p4VmdJaWVCZ21pbDhaRDhobHdSS01JL1lsSWZJMDRu?=
 =?utf-8?B?cGg5V1kxRGhSRGlyWmlScGprYjJSeGtYeFVMZWxHekJXSTd3eENBWjRoN1Iz?=
 =?utf-8?B?dEtvdXpLdzVDMTl3bXBoQ1RCWkdFUUlNTThwckZrY1FOQkp2cjlPcUNWYkoz?=
 =?utf-8?B?K0lHYVl4Wld6endXL21ORWI2dUgwQ2xKT3NLcWpSNWk2RVNDSVBxQjBwOUJo?=
 =?utf-8?B?aTVHM0ZwVi9CY0RBNWdjdzhlSGRHRHpJRHU0bG4ydmd6bmovZkg0enNkeTJO?=
 =?utf-8?B?NzNkRVVqWElEYlg0NTNRK3cxTzFUU0pmR1ExYVVoaitiNXJRMndRRkFlZVBW?=
 =?utf-8?B?d2h2Ni9ZNnFlU3JHSzZpRG5RSUd0ZEFsVUhsY25kbDd5YVZiQ2dUTjZYNDcr?=
 =?utf-8?B?Y1QrOWUrUHJ1T0hsaVA5TzhsbEt5L21hMVRKSFpkdURrV1EvQk9QWXc2ZkFm?=
 =?utf-8?B?ZzdROHlaNEFuWTFkMCs3SFNDb0FGWU1vRjI1VU5YbHN4OVRyZWd5V21JOXpm?=
 =?utf-8?B?QzJ3Z1BiQ1RVZE5FWENvUmNpdmc5a0NnNWxwbVVheUJoTS9pWDhQTGRsNzJ4?=
 =?utf-8?B?NFJNWnk4MGx6emsvUGFjOHlLN0ZSY2V6dHZjdzJ5dm0xQ21VS0RtSkdXU3ps?=
 =?utf-8?B?ZzNNWlVIa0JpMXltUUUzbWRKSHFETmkvcFlQbXJUNW1URDd3NFRYSmw1akt2?=
 =?utf-8?B?ZWhWNzV5OTNXVUcxUThaR3JLYVNWakl4ZlFwVWJVSkNMTkpqeWRHUT09?=
X-Exchange-RoutingPolicyChecked:
	kgx9IRHOC9bJobJM+mM1MsDb0zeJDwbCwYF5QKZ7ZJUvzNP5KZ7YNf/VTzt1d9aW9dwTKEH7UosDxUc48WKpKbSycF+6f/cCcKuqoKHr3cbZplea8Ih9Q8b/RtAL4kF7zKTtwQ8NmJlSOiM1K2gowMhvZgllTuuV4g6v9+ZZOppEv7WS1tzjxtJ1BJmqs8wLGL5nyzqRpTkf9YG8j2ide/ItoQBw2I3oDrcqxndg6Yexn1A7cODevBkGxUNkDdVeVrC/sefgPMOPIYeb5jh3fqUNCECh3uDkO96nM7U/KPhKFOLYvCxCQuWFtDyGq7fUXQwCsJOWu0nBkGATjC2UzA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc2b2e7f-9063-48ba-836b-08df50968ce4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:05.1470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HKUrTFsKzwgpZ39JDmLqL2Ey1n897TeBKfunBG33CqKcURmaa7VYWGe/IN0/loWXQ7B34h7xBet5lz7K3C9jJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Proofpoint-GUID: _F4tPOHJDHD92PqI7Ilk4pUzukgJyFwK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX08mK3OEchOQF
 naEatY1AqPH+O9r+P9HwPtlNJo1piL2f7O9IW7moYx5/QWWFwEfXblZy4Ld3Ppe3PUdBeLkm0iB
 0jKXbMzOcZZ3cfqVFNL4/uP5O5NHit8etR6oNwgzDRWpr+oGndzs
X-Authority-Analysis: v=2.4 cv=FqiQbGrq c=1 sm=1 tr=0 ts=6b105002 cx=c_pps
 a=7sXfYZKWL/+VDStniiEWIQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gEfo2CItAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8 a=iRHHsuLH0UZ76JoTv14A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXxwBpwcTlKaok
 0K8sPTBKwUMyYBFbA74gQzc/FlmkP/72vNd1VVsIUOwFQs7JSe6S8tY5435Cp8w16VtCVJmOeb4
 Fxxrosze+FykQSr465cK4WNTyihapx0LFAa/CkiWQV8lv6l6sx3A+dEu1E1eXFWIewKMQCei4Dw
 i4eKFuZZXRPiYQm8j3QDWzgnrgckwvqHJHA30DJ2Op7+pi/Je0FdMC/eU266rP5wHU12iOgC61T
 QgbF7vEEm18MSWpbERggY+YHOIJ7nk1jgxrL0AaUTANhXd4JxSGmdamKB8vp2GCUJcaQJD9qcVA
 6E4rprAx1IRNOarhqM6aSKLw5cmAp60OzREDLQiM/y2ZcugsINWUpkgU5q0CXp+2hVpD2pERFVy
 oJkb/rvfoP+b9S77e1mb99mCssBlBCBqp8TQYsU8sKzdtqipibWNh0Mb+F9ALi+xKbkdLTxP1VE
 ijhBzYrf8qNEZdgtg/w==
X-Proofpoint-ORIG-GUID: _F4tPOHJDHD92PqI7Ilk4pUzukgJyFwK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 impostorscore=0 suspectscore=0 adultscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

Add a binding for the AD7785, AD7792, AD7793, AD7794, AD7795, AD7796,
AD7797, AD7798 and AD7799 low power sigma-delta ADCs. The driver has
supported these parts for a long time, but only through platform data.

The ADC reference is described by which supplies are present: REFIN
(REFIN1 on the AD7794/AD7795), then REFIN2, and otherwise the internal
1.17 V reference. In the same way, an external clock on the CLK pin is
used if one is given, and the internal 64 kHz clock otherwise.

The remaining properties describe how the analog front end is wired:
whether the source impedance is low enough for the inputs to be used
unbuffered, unipolar or bipolar coding, the bias voltage generator and
the excitation current sources.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++++++++++
 MAINTAINERS                                        |  10 +
 2 files changed, 238 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
new file mode 100644
index 000000000000..c5388e95030d
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
@@ -0,0 +1,228 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/adi,ad7793.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Analog Devices AD7793 and similar sigma-delta ADCs
+
+maintainers:
+  - Michael Hennerich <michael.hennerich@analog.com>
+  - Nuno Sá <nuno.sa@analog.com>
+
+description:
+  Low power, low noise sigma-delta ADCs with an SPI interface.
+
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7785.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7792_7793.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7794_7795.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7796_7797.pdf
+  https://www.analog.com/media/en/technical-documentation/data-sheets/AD7798_7799.pdf
+
+properties:
+  compatible:
+    enum:
+      - adi,ad7785
+      - adi,ad7792
+      - adi,ad7793
+      - adi,ad7794
+      - adi,ad7795
+      - adi,ad7796
+      - adi,ad7797
+      - adi,ad7798
+      - adi,ad7799
+
+  reg:
+    maxItems: 1
+
+  spi-cpol: true
+
+  spi-cpha: true
+
+  clocks:
+    description:
+      External clock connected to the CLK pin. Either 64 kHz, or 128 kHz in
+      which case it gets divided by 2 internally. If not present, the internal
+      64 kHz clock is used.
+    maxItems: 1
+
+  interrupts:
+    description: Interrupt connected to the DOUT/RDY pin.
+    maxItems: 1
+
+  rdy-gpios:
+    description:
+      GPIO reading the DOUT/RDY line. DOUT/RDY also toggles during SPI
+      transfers, which usually triggers spurious interrupts. Reading this GPIO
+      allows to tell those apart from real conversion done events.
+    maxItems: 1
+
+  avdd-supply: true
+
+  dvdd-supply: true
+
+  refin-supply:
+    description:
+      External reference applied between REFIN(+) and REFIN(-), or between
+      REFIN1(+) and REFIN1(-) on the AD7794 and AD7795. If present, it is used
+      as the ADC reference. If neither refin-supply nor refin2-supply are
+      present, the internal 1.17 V reference is used.
+
+  refin2-supply:
+    description:
+      External reference applied between REFIN2(+) and REFIN2(-). Used as the
+      ADC reference if refin-supply is not present.
+
+  bipolar:
+    $ref: /schemas/iio/adc/adc.yaml#/properties/bipolar
+
+  adi,low-source-impedance:
+    description:
+      The source impedance in front of the analog inputs is low enough for
+      them to be operated in unbuffered mode. Unbuffered mode reduces the power
+      consumption and allows the inputs to go from 30 mV below GND to 30 mV
+      above AVDD, while buffered mode needs 100 mV of headroom to the supply
+      rails but tolerates higher source impedances.
+    type: boolean
+
+  adi,vbias-pin:
+    description:
+      Negative analog input (AINx(-)) to bias to AVDD / 2 with the bias voltage
+      generator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ain1, ain2, ain3]
+
+  adi,vbias-boost-enable:
+    description:
+      Increase the current of the bias voltage generator, reducing its power-up
+      time.
+    type: boolean
+
+  adi,excitation-current-microamp:
+    description:
+      Enables the excitation current sources IEXC1 and IEXC2. Both are always
+      enabled together and set to this same value. Where each one is connected
+      is given by adi,excitation-pins.
+    enum: [10, 210, 1000]
+
+  adi,excitation-pins:
+    description:
+      Output pins the excitation current sources IEXC1 and IEXC2 are routed
+      to, in that order. The default routes IEXC1 to IOUT1 and IEXC2 to IOUT2.
+      Both sources can be routed to the same pin, which then outputs twice the
+      configured current. This is not allowed when
+      adi,excitation-current-microamp is 1000.
+    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
+    minItems: 2
+    maxItems: 2
+    items:
+      enum: [iout1, iout2]
+    default: [iout1, iout2]
+
+dependencies:
+  adi,vbias-boost-enable: [ 'adi,vbias-pin' ]
+  adi,excitation-pins: [ 'adi,excitation-current-microamp' ]
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - avdd-supply
+  - dvdd-supply
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      properties:
+        adi,excitation-current-microamp:
+          const: 1000
+      required:
+        - adi,excitation-current-microamp
+    then:
+      properties:
+        adi,excitation-pins:
+          oneOf:
+            - items:
+                - const: iout1
+                - const: iout2
+            - items:
+                - const: iout2
+                - const: iout1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7785
+              - adi,ad7792
+              - adi,ad7793
+    then:
+      properties:
+        refin2-supply: false
+        adi,vbias-pin:
+          enum: [ain1, ain2]
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7796
+              - adi,ad7797
+              - adi,ad7798
+              - adi,ad7799
+    then:
+      properties:
+        refin2-supply: false
+        adi,vbias-pin: false
+        adi,vbias-boost-enable: false
+        adi,excitation-current-microamp: false
+        adi,excitation-pins: false
+      required:
+        - refin-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7796
+              - adi,ad7797
+    then:
+      properties:
+        adi,low-source-impedance: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - adi,ad7798
+              - adi,ad7799
+    then:
+      properties:
+        clocks: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        adc@0 {
+            compatible = "adi,ad7793";
+            reg = <0>;
+            spi-max-frequency = <5000000>;
+            spi-cpol;
+            spi-cpha;
+            interrupts = <25 IRQ_TYPE_EDGE_FALLING>;
+            interrupt-parent = <&gpio>;
+            avdd-supply = <&avdd>;
+            dvdd-supply = <&dvdd>;
+            refin-supply = <&vref>;
+            adi,vbias-pin = "ain2";
+            adi,excitation-current-microamp = <210>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index b37bf911c2b7..ccacded39c66 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1730,6 +1730,16 @@ W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7780.yaml
 F:	drivers/iio/adc/ad7780.c
 
+ANALOG DEVICES INC AD7793 DRIVER
+M:	Michael Hennerich <Michael.Hennerich@analog.com>
+M:	Nuno Sá <nuno.sa@analog.com>
+L:	linux-iio@vger.kernel.org
+S:	Supported
+W:	https://ez.analog.com/linux-software-drivers
+F:	Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
+F:	drivers/iio/adc/ad7793.c
+F:	include/linux/platform_data/ad7793.h
+
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
 M:	Rodrigo Alencar <rodrigo.alencar@analog.com>

-- 
2.56.0

