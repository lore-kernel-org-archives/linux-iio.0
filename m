Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236388;
	b=j5A8Kl7fbecIna+lnQXGUdasgWiWlmlDpsJ9dUFll/5tECaYk5uuWWAb8R+2n2aQGulA
	 4q42y3ghmEss4SHXYFGiSiBcp0ZRJecz85UkmiDs4u4kFE1WommZWoRzHqJ4w/FcVYmQM
	 lMczQUVOqIH4215Y9nNgl18XDPd9e8RM+kNBufxLMBGJu/4XK4ibVC7Ru/76M3TUpXfcK
	 LJrSReBzu0RDHZrq9tbyMTO4zgpceCh6KVV0kxV66vJPmlPGFH/UzRpSot5q51s8S/IGO
	 OxnAosbSS6XBINFN33s6qRXHvN89TYxLDxfE7bvGQXJb1Xfz8fRGYHqk126kUlnpuEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236388;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=23HqGpTcoJeH76tSV7VBlzvk5TdDi539/z/DwZ5IB9c=;
	b=Z3csVZJY1mFf/6wjOK5i8GMrbcjhF0XHtlFr4bdAzAGfIkDG41iZvHGzF6c9EfOQ4S6H
	 YCEmgpQ+d37ehg0z0UySqcG2NHNQHMhEKgYjGAVGUWgKUAOCZUA3HCR+0IE7M1gr/WBHN
	 mWrK5stJDE+dwuhNfZ0M5SV7tSvDrPvzGyW7ZgqLBgK5y+rTqLrg3+KhN22Vrl7Ts5X5p
	 PnuaV9gKkb2pZqoCqjK3nDa8LPKHbNRo7L85IUv/+pucokAAnbT5kQvezJB6ZIYt7mzWH
	 L7sx1jsJHxklpRsBkOWFjwjoOuT1npI793JsZnCvtuwsiCbqLb6A9XEZ8qEYj2/O+Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uMjDjlfA;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=wjy65grw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCE1606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uMjDjlfA;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=wjy65grw
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UN763315908;
	Mon, 14 Dec 2026 03:19:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=23HqGpTcoJeH76tSV7VBlzvk5TdDi539/z/DwZ5IB9c=; b=uMjDjlf
	AY7L2Yhf1NJpLUuI/9NUOiNFB5qfbNbkrFS344+eeEZ9MBfLlCAaYsW9v63G4imL
	PmsTVH9+6qspNHMCn72VZDbSSm9kwg4xhwkjLlRf/6eNpLrfTdU2RGSVVEHqfZdA
	E56k4XTknghKlg2IXHU7owmj5Lca+8N4x54WWaRneIvwnEe+000+4zVx45r3CrDH
	kVlJRBiyz1wPqnxQlk3lUJHTBcJDpPVv5M8WRmyGvAG2+ZYQPMOWaCJg6k/WQIz4
	ZEuyyfbEy9Bn8tjN/8gSYCaZncGaoGNLp8JOo4nMA+aQVPSRieodp/X44jpXMf20
	xvHYzuj+vGdDErQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=23HqG
	pTcoJeH76tSV7VBlzvk5TdDi539/z/DwZ5IB9c=; b=wjy65grwmROaETLDbXVps
	5OENzeAF8wXFZzgCmiqN5jkFZglfDCQdeNv5VSvBjewGp89jSERsTfXSeRNsnlMl
	+q4XQ484m2kARxV0fRqdKUlnJOOmBkIfnLMKzPnFq0uGQzyuRqxTrv2j1W4RbuOH
	RZcItTRpdQxgwnhTcEk5Qk/sULOzwRypBnkmEVcxX3AJtdHIT7+sAWJhV760iAAb
	zPmlcp8PCmxgQ2X3P0loReCaxMzLy3S823GRxQXYGFIuYhu5a8mox2qTQ1VG1alN
	/nV46OUjSDg9ELC24U5oTgXEKnQmHk/M0lj0pf+OATWuXTlgVMNXDDR06T7+30fP
	w==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010042.outbound.protection.outlook.com [52.101.61.42])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jhs6kkcgb-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 03:19:43 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKNfUyJYD0zBvYzndL3kbSKauzZDdKijEDDoZqXjx8orIHQegOSAALT7Cp58spWn3JrsUABLk5GeTgmLzy31VgqX1glprKJ/LBmoFbRmnq+mbb8JvzcDpbFRfMwi0qgk/4DtWc1FX7z9mxsvN6gBn6mF/sijWWr0DSyhUOebT54whvhdwoOXKrn+yfRZy063GN5wxrgzIDnwI762wdMl4ElFd4zhPfYk2IvtlqtXTASQUm4zdEBcb2QcnntUwcq6auQF0R3S2+eb+aWebg7bLo6jVY2pq7Y51E253CVoYFSH7CQQ6yR3rwKkJpNlcXq+QF3Jqcy7eXjHMbhnmUvIDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=23HqGpTcoJeH76tSV7VBlzvk5TdDi539/z/DwZ5IB9c=;
 b=uNrt6U1BpwwherUIPx36fH5KA6kCJlb3WkQ7K+vxKdA4YfLF4TdYUKZ+EGP5pCJY3490VubtFU+HA25M7ogUzPsq8QCfDGbyv1eomIM4HzlgaGfI6DnFeJbqjDjFJV46HH5xXedUSqAqXPNv//rCodA8x+pxwceik2laxkb+Y/I0wanE3QHOco1zfmotj/Cn2v1wYu2nx9rry+qY31KNWJUvLdIBZKeHViDyLiMAdX7+uP7mEhxC6QhaCYQcKCgG78zIg0t9M/o/8sSxoxeqC3KlP1XgrPHIOcSqiuPDpd1gzHg+C9EXeWQ8FuNNpZhPeqt3zRQO7RubEEQK8R1P4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from LV9PR03MB8414.namprd03.prod.outlook.com (2603:10b6:408:367::23)
 by DS7PR03MB5512.namprd03.prod.outlook.com (2603:10b6:5:2c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 08:19:40 +0000
Received: from LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81]) by LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:19:40 +0000
From: "Sabau, Radu bogdan" <radu.sabau@analog.com>
To: Jonathan Cameron <jic23@kernel.org>,
        Radu Sabau via B4 Relay
	<devnull+radu.sabau.analog.com@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, "Sa, Nuno" <Nuno.Sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>,
        linux <linux@analog.com>
Subject: RE: [PATCH v2 0/6] iio: imu: adis: Use a kfifo buffer for the devices
 with a FIFO
Thread-Topic: [PATCH v2 0/6] iio: imu: adis: Use a kfifo buffer for the
 devices with a FIFO
Thread-Index: AQHdhwxu+ecoiU0O8k6nPcjIk2NU1Ldb7ZQAgABJJvA=
Date: Mon, 14 Dec 2026 08:19:40 +0000
Message-ID:
 <LV9PR03MB84142F26130A1C9913ACE824F7502@LV9PR03MB8414.namprd03.prod.outlook.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
 <20261214034728.1e0542f7@jic23-hlaptop>
In-Reply-To: <20261214034728.1e0542f7@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ActionId=9c3211a1-fe2d-4038-aa19-b2825cde9f82;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ContentBits=0;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Enabled=true;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Method=Standard;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Name=ADI
 Proprietary;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SetDate=2026-12-14T08:09:16Z;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SiteId=eaa689b4-8f87-40e0-9c6f-7228de4d754a;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV9PR03MB8414:EE_|DS7PR03MB5512:EE_
x-ms-office365-filtering-correlation-id: 2bf3c896-9026-4697-b9f9-08df59baffe1
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|4133799003|38070700021|18002099003|22082099003|261022115727099003|261102123227099003|261028144727099003|261022105027099003|261026130827099003|261026135527099003|261026140227099003|261021123027099003|261021130227099003|261021135927099003|261022075727099003|261021133027099003|261021121427099003|261022113327099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 86c2nCPINLqwP2g5d7CEXKVGxwW9xEhujwBtJ6miZfbPFAZwDOLy8WQVEjYSzQ9SEnegk91LN8j2CB6fl/rEB5pqK/YRBaNTKldCFNNAiJbxzQCdFdDoqfqPEykKjj+l03mq7s8pzdJQ1js1Iv0J/MinmP+m1RA82wYOA2AJD5eWJFHz5SUzqiKr83Dm4BMsnXhGWYg4Elx8rh9fsbZIOHqD4fANtPjlNuTB0SZlmEJjcu07LhoLmeehUEYeK30CpKdqHVvPSZmmgS1D/9eSlTtt+4Vl8kviTRB3pLDQWAOCML7XhkQf87jYljRk2Hzt1+BCeJD7uoG5PJUN+L9AYX3W2sTIkv87pmVvwLgmDxBpHeofVsnUhx01XuTXvU4hZrKKk7bnRDTbwYo0BMhZTfx2BHgXU6UaCYLRY5gxsFupts4OxRU2WH2PDEVCX+4yoURt/XxEYnt6ATJ8joEuUwiFZxUYesYMY0elDR6+5vzAFUZd3knt1Wmb+9dyASatqB9LZYzCQqogT2CIElHfBvSInIrZEyrb8NKRndwSxPYsDfOCbZFjBf/4IaKy7rLVD5pgdqorA76QB1Vuu3Y6QX8Fn/6tsa/WB1pBXx/Tx0RsLGoDZy6yPKxegDYn7fyJf3H3HwnEgo89yHL0HiFsx1je+0c1dLvBDReC2Zl7OhI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV9PR03MB8414.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(4133799003)(38070700021)(18002099003)(22082099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026130827099003)(261026135527099003)(261026140227099003)(261021123027099003)(261021130227099003)(261021135927099003)(261022075727099003)(261021133027099003)(261021121427099003)(261022113327099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mKpbtMMQFLjtJN+mMWVBD24318ylitzMAHhn/2CsHNcMDoV711N27myW+jXu?=
 =?us-ascii?Q?zK+0dpXZzhA6cXnl4y5OWpUURHx5gjdcRNqUrMzHUNkmsuj1pbLCO7GHMLTZ?=
 =?us-ascii?Q?CCFH+1tNUAHH7rVj/j1sH1N15Qha29q5QG/l125HjUQuZ3h2EOzpXWg0uzoc?=
 =?us-ascii?Q?sy+tJn/U8Sh7KOTVI8RnhMXj/vyLZWzS00eSgabVYc98He2z3uSItuqMB9dT?=
 =?us-ascii?Q?TjZSD2my914bjXHZpImqn2AHalhU1X2vmkhQmTqv+O2U9EUQpKAmnWLWTLqm?=
 =?us-ascii?Q?E7RyHpSZRmbpvcidDKGJUQoQ5XVQOKWopdo+2QF+BwbDM/4iQ2bVy8pSmXif?=
 =?us-ascii?Q?cvhL/YnPzyRNn4GygJS77khTBJQJl5rDBt+KZnwZzvWu/w7qSTJSMsxK/o0m?=
 =?us-ascii?Q?uilCHrc3Mv58K1d9T2WFjlcYz3ntMRbiV6SMJoMTYbqjOrRq0b1wxZfbiO0v?=
 =?us-ascii?Q?Urt6y9sgxJseacmCtede7/DP2vy/2BzUBnpcx1RQu7vCtFQ/j/2BfOUNB/F+?=
 =?us-ascii?Q?AsSKNs5ntpS1OPHUNjYzqmxx/ERtGBvkx19331iusjyN1tUcTZ1wPDA6p8Z2?=
 =?us-ascii?Q?hliBDLz+l/4hrPS8VTe2/WGhYHrkqHCA05A0K2mdukCdOD31dljXoYyKcx9e?=
 =?us-ascii?Q?cr4RmOn6zRN3VSbBFV4Pz/Sr2/WKB+7Iz/gtVXf1Agtxt0H5I1OCtUr/fkKy?=
 =?us-ascii?Q?2O46HZBYc7fR2zVOzQRYDkA/RlrfT7jOqQIYfDwAVeVifDh9O6gp06Vlg0DY?=
 =?us-ascii?Q?hm29xCmtFDCxjwilR2UIRCH10wpmWic/Bp1X7UVcYt3POVd1eTGmckZtkTJU?=
 =?us-ascii?Q?bfx1ahC8gUE4dFrpsQ8bKUAV2zgnkfzghuK9cRRG4IP4LPuOPbzB9bLyjiBb?=
 =?us-ascii?Q?FmEyeKmDbpEzflxDH4qxNvW3XRpPpej/pp6lcwfTZ7KUji7+++glr3e97kFX?=
 =?us-ascii?Q?T8nbZ8xuKD4zcPME20pGQM43DGLTDL91BL/JwnBhOMjt5dKmiA3Dukm0IElg?=
 =?us-ascii?Q?XhIsuvREGLayMWa8wZgR47GK+2WWETSvS26kUSFOStD06Jhxg2zerhthH95w?=
 =?us-ascii?Q?bjCL9K58zwOFR1VDJVO/gMQivqsMDoIyYKvBFXjOcXVwDyjDCyMawJNZ4/fX?=
 =?us-ascii?Q?fKtPhCQQ/iroGg/D3NKfLjh2PvtWxewljEE5dpGEhENuuM3/U2hjahWgxPKn?=
 =?us-ascii?Q?97qmssx8ml4ZxzOjEA0CTs2+SwVwO10+mB/S6bxFgFy8aDF8miRW/OxFWwIy?=
 =?us-ascii?Q?CQcypOCAy7VpURgwNdpnQs5wv67JtmMlR04pbHRnENiQC8nzpHu9UQlaVd9A?=
 =?us-ascii?Q?vPjHaLm9ENyZ4simLODrXS4voa2mNO3jhvLmXRNmZev2dRcckBSn1ESMEwCW?=
 =?us-ascii?Q?K0vXxJhnFehvKV5Yi7v4aCcvTOiSojubmlxj/7vGlqXPluA51ykhRnzrNYla?=
 =?us-ascii?Q?YpsBqfCuhiGg6aoan/QZbhzXRT3s7obKybYmoAy9Op6657Q1+52nsYdkN1ai?=
 =?us-ascii?Q?u0VZQLmmCxUT8GQ1d5APgk6ifPCRCEoIF0oXw2bULJCDCrzcvjkTJR4RycFq?=
 =?us-ascii?Q?LMS/dwFbsgZqVo0ltfFzXjVkpxQWOpNt5LDF0ZYj4sJr1Eoxd9gJw++NOune?=
 =?us-ascii?Q?D48uEWoQ0kE6wxhWqHBMbmY1h1QftHqqJ4TMlpbgPXe2dPF1pYn7JYrQ9m4q?=
 =?us-ascii?Q?l+AXHfJr2ypn7AWu2WaDrVTCUgRIciGDRlpMMH6DPlAH4gh2?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	DMigLTjhbBgLknZyvflWnceaKwqxf636/h5x4JJw0k8uXFz8meJnnHlED+1Uz5SHWNFawrLEFxKsxucDUixueJCdsiIVkOqIJjxW0k8ozOyDaiZTqFu2Jg2Al9pZfvnt0mbI1dDNbIK0rMo1xXq0Vf4XWCh7STKNpKikIgTyFFkrbFYRvFxOEUz99mUaI2MyzFqHqlor1lyMgcnfhF3nEYqQvmY07S+qQfJVrdqMLYBViTC2ZNRZKqLipDk6y4qj0/ZjStpF89AcJ8K4FajCoOEmeaYHtN/BsGZoiNSTvLdKWc3KGe+lliWzKh+jed5Qq+Hd24dzZOmBArzlPzYPzg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV9PR03MB8414.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bf3c896-9026-4697-b9f9-08df59baffe1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 08:19:40.1602
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t+DBBhYYUhK5uM0kQQJECUh1umIaCCRAlX+XiuQqW8c7nPsxlmsnfvmzUCesqYMbwPPctkQmWL3AvyuCtXwrag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5512
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX0D4aX0DLI9Hb
 rcgNoEVuWoRZE5/okLOV5vmaa8bRgYq8/5zL8nv2lEP50kVqKifNyvP2NLEJFwHL5e6WHqJ4l1y
 11S2tcBIGlnHuq5vHMt7vTjbLGXqjUbh3QYl5jXDq0wIRCby3GoS
X-Proofpoint-ORIG-GUID: xS44S0Ze2RHczvaWsjzgK5-fwEcl5tju
X-Authority-Analysis: v=2.4 cv=HeaB3SE8 c=1 sm=1 tr=0 ts=6b1fa69f cx=c_pps
 a=ggyiYYPOIDPuJa++h0h3+w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=3w4EQX0yB26g2u3T:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22 a=uherdBYGAAAA:8
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=IpJZQVW2AAAA:8
 a=m1SYO2Ig5bh_9RGKaoYA:9 a=CjuIK1q_8ugA:10 a=GvGzcOZaWPEFPQC_NcjD:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: xS44S0Ze2RHczvaWsjzgK5-fwEcl5tju
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX+C2/9NqsDrkR
 c19xEjkvlhYSn4vP7hsys8wV8je5CgHcEW8OPpF2zaSBbFq1sVwwqRgL9ML5FCzoPS3yOIyRRc0
 Et8zojwiiNdclzGgAZyi/gDnWwIy9+4b7Oss16ZfVTisijd7EywdD2eghNz1cN/VyjiXNzawayG
 Wuyd4e/iCUQW3VzUJJ2MZap+VywWbxUuVwF1wNwE1nYPLY1lN6YskHX4rT9RjEOytmPiT2Mii0B
 84Xyraf9VuwJGPZXu67pcESzUGi08f0icnFSIOTFW4rzB7f37EFowOGGLrgQt4/Vv/B+qhyb61u
 347pPlP7dnUo3MDJlzqyC7Uk5s6sMzCP26bydTYDYabwU4J9K5JVQlhexxbLZvtDC+i9Hd4Nh9L
 62SCVGOpnV7cx+4yDo2LmbZ/00n8Kxr4EmKzW9HZcbifAhb7z2tFpVN7rU/Bt6hkuJGRCQ5+Ghu
 bu4/Q/mHSfLeseJSfVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0
 malwarescore=0 phishscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033

> -----Original Message-----
> From: Jonathan Cameron <jic23@kernel.org>
> Sent: Monday, December 14, 2026 5:47 AM
> To: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
> Cc: Sabau, Radu bogdan <radu.sabau@analog.com>; David Lechner
> <dlechner@baylibre.com>; Sa, Nuno <nuno.sa@analog.com>; Andy
> Shevchenko <andy@kernel.org>; Hennerich, Michael
> <Michael.Hennerich@analog.com>; linux-iio@vger.kernel.org; linux
> <linux@analog.com>
> Subject: Re: [PATCH v2 0/6] iio: imu: adis: Use a kfifo buffer for the de=
vices
> with a FIFO
>=20
> [External]
>=20
> On Tue, 08 Dec 2026 14:05:17 +0200
> Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
> wrote:
>=20
> > This series follows the ADIS16607 driver, which was applied without its
> > buffered capture so that the adislib part could be done first, as
> > suggested in the review of that series.
> >
> https://urldefense.com/v3/__https://sashiko.dev/*/patchset/20261208-
> adis-fifo-v2-0-
> 7641a629553d*40analog.com__;IyU!!A3Ni8CS0y2Y!6HnVWRgxUXY8W93u
> b1buaxx08WvbfwSiSj8bilVzqS34m8_S5kF4px6epQ8fCz_ibToBcdX5rj0aBA$
>=20
> I don't care about the legacy corner case of other drivers binding to
> the trigger but I suppose we could shut it down as a useability improveme=
nt.
>=20
> The spi dma one comes up a lot in sashiko reviews but as far as I know it
> is generally fine. There may be specific controllers where it isn't.
>=20
> Anyhow, bunch of stuff in that sashiko review that either needs addressin=
g
> or some replies here to say why it is wrong.

Forgot to reply on my own patch about Sashiko findings, sorry for that.

He is right in most of them. Indeed, the spi dma shouldn't cause problems
in practice, or so it did not on my tests. However, I will add another sepa=
rate
tx buffer in the struct just to be safe.


