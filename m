Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211840;
	b=yBwxmeFKVYE1MpsghCqAgDSEa7cesn4SDUuk/4TeJ/Ye1O8LYh4qOI4JhbbgolKHlrH8
	 XIUpXU1Zo9iWUI6r7U/pntm1eU6gqwHSMn8iP9r5hTu8Yx2snl+mIIEn4t5RuDFOPnXUu
	 VWB8MeWsvGngqtbdY3JflHKNBh1uEkXGeam7QzAw7H79x+tAvTNptUquyd48GRPLukXgS
	 IXF+xma3EjYHyD7JOtmUZb4HA+nbes6mnJwXwunf3+BqKMfhunUO2chc+eJLSbRLQCp3r
	 wqR4xtSBirSPvOH1MvLP1mSDgJawOJPdLabzLQauCySpLARfKMh103Snsu7L3TX0WHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211840;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OTzi1Va6VBuTvNhJzTsczwEv+5K0GoFr0+BfFFOVMvI=;
	b=CpePxn+qZkE6Dyee6HjSgHc5lGw70p9lvUZjb3umjcmt/iL+tRLKIT77Hk6/5SUcxfLG
	 cYc5G2LDqzu3gqdN1Uo6F6GkWQ8VnPxA7Ns5lXJYqh5te89bNbgk4ZSgDctMWdMLnzUlB
	 oV+FymByXfBdi4xt1uJxsYdTAt0MwV78tfQIx81Mj/NVUjNHQP4UKOTqno+J0PY0LAYbu
	 6tSCWLNBn2QsuXUZdYc4PN6lS+OSzyglROVrMu3pPV1lc+OZf4NQW9J0pkWE1GacPGG5I
	 zTlDfz86hWp6VsUyg9DUjrGlTa+AlglGJ60IliUf4A4djthnZlgPPR6XG/mOBRaeQIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WPGXfCMe;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vc7SeTWK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA0E606A31A;
	Wed,  2 Dec 2026 11:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WPGXfCMe;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vc7SeTWK
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27lV4u3551190;
	Wed, 2 Dec 2026 06:43:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=OTzi1Va6VBuTvNhJzTsczwEv+5K0GoFr0+BfFFOVMvI=; b=WPGXfCM
	e+Y3w/CW/Q5HJgw6E2jp9S7afigElQpXQMK/AkM1tlSEIVGX781AneNFv5RH8gg1
	t8U+cY+BLIuMogxfIR1Nivm9rHK2VlNLoUCSmYbNIfh6qHd8rUBMP0Sbbzs6QWkz
	kVz+8KYpjImHC48e0/B2DRqZaFirrIe4eP6NFK+kIUM3JVMEp4bfQG39kAUcyMI9
	IgXw6aiBcWoM4gDTxOnbjB6NpDxyb5GJi7C1WxBi5F31ARNU1MZScxyR5wmGVtD3
	zBWedjD42eM0AVq+dkH0XyYcgeS4bf31pVhyTWm6HUeDRBgO0Sn6NNC6ajsyMTlf
	dkcNyVsVIbQH2Xw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=OTzi1
	Va6VBuTvNhJzTsczwEv+5K0GoFr0+BfFFOVMvI=; b=vc7SeTWKi/Anj4GPq1C6q
	3pq6whCWTV0bpZZx6fsh+GtgLEsn/V1UOHTvuVwlU/BtMfsKu+Himk3y+y4dsdOd
	dKTU6IWkxNkWLR6ow18dWnAYOSPfSZj8GddJyIcOf5R7ZEE7QxbPwd14kh84mK8e
	SAlIcFUBKyPVA2vVA6SlgfelRCm4L6GJJUIYP5ZxRW9Q51g/X+VA3pP+FO468cE/
	Gjadg2ZMuSTbDwHNaoXuuOYaH8xstfuj5QgvgQNbbwRIUoBfw28UKEzF65i8anLu
	OhfmEHLIIn3mqXfzoSCXLpuShMnXG7Xv82AiQSTwhnr63IxD1SL1GuGIIzRkHFC2
	w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9y6rdj74-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:43:37 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AsIMcJIOXzbJUuX83v2+zLMc5sDArExG4C74mKM+473gr+vBhpLA04MKAQiA2ffMKN11p9h8rMj56U37dVqWY8DGvERwzvNi9drhUod3jox+6Bxc04RyaPMnX6VJY7K62YwUZYU6b4TJCwZmgVBhr2mjtt/fQfUAPiDzuu3n6AH0HciCsKx0A5lz46MWL+myjPbFRxqBW9la4RcsSS02yI+y2gdufgDgPZ7tobUEM/0Rupl61ICXZqF68778tzHna3NHO4OBRgTSSrcYSnxKyZ2fzjhnEBjPqnQQEMaaaOwu3+4cYL2ncALmT+pZih737QGtvOWI/xpaMBn32N+NKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTzi1Va6VBuTvNhJzTsczwEv+5K0GoFr0+BfFFOVMvI=;
 b=jv075XG2LfHU6EPcxmdk5SWuoiLRXFEkro/rjO+5+DLFXHPzfYA1hMk0dpF5ZzxxwhZGoePBvlauWYqNglsYHYEp9xCREN+U65co3xHIIfb7fCeb9knmGAlrMDSEBHJtxrMyPm0krovfmt7NFvMGZiixhnK2ykvtLmgokRRdkKEu5DnEFvEXknBwUhv7ro+P06coiVKxCGXBdi71d2mYmcoBq0G51ynFl3EtR5UH1ehY8vVTMfLWUmTkGfmq7+7SygLitnq8+/AU0zc8+Qo3ODqQ0XMl0l1oSmRj/tip6oozavucQ4cCKJ7t9eOFqjh5FbgmtuAyAMH6t/BGYFWyIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from LV9PR03MB8414.namprd03.prod.outlook.com (2603:10b6:408:367::23)
 by SA0PR03MB5466.namprd03.prod.outlook.com (2603:10b6:806:c0::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:43:34 +0000
Received: from LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81]) by LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:43:33 +0000
From: "Sabau, Radu bogdan" <radu.sabau@analog.com>
To: Jonathan Cameron <jic23@kernel.org>,
        Radu Sabau via B4 Relay
	<devnull+radu.sabau.analog.com@kernel.org>
CC: "Sa, Nuno" <Nuno.Sa@analog.com>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy
 Shevchenko <andy@kernel.org>,
        Ramona Gradinariu
	<ramona.bolboaca13@gmail.com>,
        "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>,
        linux <linux@analog.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 2/7] iio: imu: adis: Add a kfifo buffer setup helper for
 FIFO devices
Thread-Topic: [PATCH 2/7] iio: imu: adis: Add a kfifo buffer setup helper for
 FIFO devices
Thread-Index: AQHde04nvmE5V/P0c0yVDjci1gTNfLdEDXOAgAWfOiA=
Date: Wed, 2 Dec 2026 11:43:33 +0000
Message-ID:
 <LV9PR03MB8414067870F2A8AB704FFD21F74C2@LV9PR03MB8414.namprd03.prod.outlook.com>
References: <20261123-adis-fifo-v1-0-f6ad9e493e19@analog.com>
	<20261123-adis-fifo-v1-2-f6ad9e493e19@analog.com>
 <20261128214715.1791222b@jic23-hlaptop>
In-Reply-To: <20261128214715.1791222b@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV9PR03MB8414:EE_|SA0PR03MB5466:EE_
x-ms-office365-filtering-correlation-id: bd0e63ac-851a-478f-5eaa-08df50697ecf
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|56012099006|10067099003|5023799004|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 91oEQTqzE1YSRjFoxH/4ACIAht+z/j928P3v5NcgbhHdbqxvduOQfQP3t7PpzPt7V2hmDya3g5ZVmVnJlr2+xhFalXrmo2TA+P2N9Q4Mt/s3gMKi36wBwEyFzQ4xrsN8kdhyWT4gPNg2+JlforIdPxSnNmWKp3AYgqxa+PLV2vBYScIGbN3btuLW8J5P7/sdLSYgC1gi44USZk/bRCTQwztxRW55fV9IZvsJTdM16Jii4a2inlWgfclTsiBY6r20eZKp3iCSe9jUz5wZPfboR15ro9jUXb9FbzDCfa5fdFpGku3D27GEbgv92udJJqBaF9L7AONtMUnZUKTDnrjPYBrLhDftQwmkSVq5R57bxAdAN/kY22K49Shj7JDdiJbrZ8hFoBx19hnM23bS7HXORLugfAcwISegPPRCrI+geISQAt13/YBXpoDRrUCFkAuR0KPkE1MPCjNYk6duHeAR63lPSc7ISLmt0ofx/AxF+Dpt7djvOnbUjlPp0CDpYjzO2oHDUYLPOU/fPAR79DLQJJ4p9373JFWiqrUH0JmWAIaI/1MJbVcpSFoi8EUQqcFGvT3ywUzho7wjveZHGeBDicGAnzMh5fypgoHKCXjUWoLYEfHZwe0hQmRRW8gxT5ThEMZfps3zeF8i4QbRRL1HcYp4t62pOHp+MymqxlA8Z1gE/mtbIwovuMN0UkP+8UliX3P4szXDR8wOhnxRtOazrx4spDF6PV4kiGW9XgJe0gA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV9PR03MB8414.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(10067099003)(5023799004)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?eMCBiZNWOppkxqMp0J6u+u6LTQxEX3/mE5CVG5ZqwRFaKykK7MLZHLw2SXEU?=
 =?us-ascii?Q?jY5aTMe2OcbZFtiPWrz561nw8U+R1H2cmFInwof5Z3UsKqdzCIPrIiFAZVbh?=
 =?us-ascii?Q?STa+99HNsxM5On82DTUxRKHBRcnSu3sFynLGgyReIPTud7625SM52KeuNnEa?=
 =?us-ascii?Q?YflZdEmHz+sxSF/sTb92Z3wTMMx83AyxEsV0WXXfbWtykWDRqMcCI9nHHfGt?=
 =?us-ascii?Q?F2GqCDUN4R0+mVAhaA//PRnkdMCZwc3+yV7ddAOfWe31p4PjPPe9XLg9JBiR?=
 =?us-ascii?Q?/7i0kQ5Jzy5X+XfLP38hVMcK4498abEUkLM5BtuZ1gI0FpDFk5xesu2UQgDS?=
 =?us-ascii?Q?Wuz7zk+mmOxHkx4C10JLj2/HuSe3gsCOScWXfysX8ULgRypSG2Vncuovb7hs?=
 =?us-ascii?Q?xs8koCo+MuecJN4ouJfxmAWVEnT7y279O0l+BAEwgaXbnatVQhpSZBslQBGo?=
 =?us-ascii?Q?948QEuNLQRZkSoTnC6YM39uCM90N+4h0+aQ0CNmybBGbeMkqsLdoD6nQOtt4?=
 =?us-ascii?Q?Io8/x2PvIkc2/3XO3x06TXTGdtkcYxyMMPbwkbuFLrwXkRnuGfHJ2bxOAE/V?=
 =?us-ascii?Q?CrUy5995yAfmoBDM9VAxxIr0my5glmxTwnBaMzSh2laxBiczpjg01bdPDbvx?=
 =?us-ascii?Q?SO8N/IB02VrqTmkAEDYdVWZvsv8q60x1QhF+nG7eQzPkKVBl0U4idbihGdbY?=
 =?us-ascii?Q?Q1x+zcEOK8IgjphXSZgqRv53AAiOwrKxxHfT5OgTj2dyezQh6cdleCeKLD+v?=
 =?us-ascii?Q?pZe4+xef7in3NJnh6HHf/g9FTznfb3iXvWebpN8xqeP9EIvXGucoZXrkKLBY?=
 =?us-ascii?Q?Pki/Jol0V01n6HOcJvnBSg4onQQVg0iAKyAAj5Q5wel3XrMLyKyyejMhNSXa?=
 =?us-ascii?Q?juCkldCcpAEp0+pp8vm3RRFjER1YVERs4Sf4dqtSJwSRPmFxUXXgIGDLFLk3?=
 =?us-ascii?Q?si5x5nau3FAPOrQB37ZgmqQ6WxIRU0iIWHMe2fJFqwBduh4WjWRuNFzZ7Pl7?=
 =?us-ascii?Q?b8tjt9wdxRi3B83WzhvaCbfHHapZrT9FMVgdjHuMRy/Nnd0brmWyS5YUKGRK?=
 =?us-ascii?Q?zJbiwuOAePSKIZuTWsHIj6/hBJkN+bDukjHMmksrRC1W0lqoAEQ6UuqzV5qw?=
 =?us-ascii?Q?xqUhZbc2dgaQV553VyfqKAnl1mp5pH/K5I5zRQFZX2vxVajFq34KaL9YVB5d?=
 =?us-ascii?Q?Q3h4Fj1tD3Qxj/rUDfTYJt6BOiOVAAQ8Nm5AsWgr7vEJb+u1hnkufx3aGkwa?=
 =?us-ascii?Q?+8hfgVwmg8qfrJCrPSyxOhVYRw00p5nftVro4cZyJ6Mt3UFqoBAjwXH6DLIg?=
 =?us-ascii?Q?yqDL+zHcWI5yfgeqZe5Sn5MaAKVP3Wh8fRAFH/7XFdp1sQhkdqGbjAj70M/c?=
 =?us-ascii?Q?3dhL81T9Vqq+2gMGnsEYgOFZmUu9oEchHPzd9KUQ90k3sbLuolEB4YUVLi9o?=
 =?us-ascii?Q?84n9XL+EAxmnttuce9xcRrI6APLSPxaLas9wf8CRvNCSBSszPqgYCk0VtHtK?=
 =?us-ascii?Q?4QJVtTkVl4DkTJbvBl0/R1YNH7Kn/jVsV4H2V3SbwG8rEQSysrSnIrLiaH14?=
 =?us-ascii?Q?FQZI1m70Dxi6pc04Ab6anlvo8XDFzvfHyP4MuKK6ReaENISGOYCvL3UDG0yW?=
 =?us-ascii?Q?7EFMw90dOEAcbjg20YWVN2B/5XJHWWLORsMkTACIsNNa3YwcONGxfzcb6cMm?=
 =?us-ascii?Q?USkDF0jqkdS3/08zDb+ym/s//PPMNfNk2sXVRYEzzX5NgYWL?=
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
	kaNQPSRcimHtaLCfeHwJ1CWBR/4cVdtp19ooMbxS7DwTN6ushOVHWiXUDkBsHCg5TLbNJrRi2x5J8C7gsdcqDMVTH+5LFq/vQXVtHN7awNOcPWn97kCh1ddEX3WGQByN+tm2XUA2AghfoLJGJxu/DnuurJQMx6iTMBZFBwcBXf8QDvqUScfA+RmUuEjzZ1hOX3smjBtSjssPqtUTiNaywRcDLX+r3tb6zmyXSB8Lz7NRgRASw/XxDWfifV/UHGcH47lkAgUcE998HR5o0EdGPRaXLEMg2Dvy7f2yhPs3uBONb6HkuxHFhFOqeHbiBVIqjuCEQxCkDJO4tTMoHUPz/g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV9PR03MB8414.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd0e63ac-851a-478f-5eaa-08df50697ecf
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:43:33.9082
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ndFnQfcU50+DMAPbWbY7bGvz+bdOWo4DzNZ0nTzz5qVasUQtawOyCIjUIdGzuLTzP7kvxZMXtTxPzjADMCutLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5466
X-Proofpoint-GUID: xAT9yNba9ZwLmVokSeGj0700dqxcbp95
X-Proofpoint-ORIG-GUID: xAT9yNba9ZwLmVokSeGj0700dqxcbp95
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXwHXUEWFf46mX
 PNr7UhblfIYqnggLfhqlUwC2ghh+8OPp5ZPvfQC/Yk7ccU7T49XsE1Zhu3oh267pS1RnsIjViLg
 7KZf8sj19X2RHP4tYLEG8ahwnLQdhsTb5jAMt+D3Va56O9BkmnkM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX8YGrUH0kAj4A
 M7fdHHufdQ3Jh5l2vEsjmuaPdrsrA6b2etfBLUOPSlfNKa+N3e8rCvXOaGMlyRjaMV6iCNMHFQC
 vA6S+Z1mCs9925wAq4W6GAIMZtLzFCgv1fVhxHchINEXyEZpCw22FlFxDC/OXDtZ3Z9TtbNU0e4
 UebivPoywYl29wr7vrFc+gKa4pAZb1tx6zUnxc+mOJP4Rc6LN+5tasYr9vRfL8tIUhmrFTmMh41
 IDusCstRofzqCcpqZ1cUWqog1V3vCDsIuBUBIp3dum+efkVyV7SeDCpA5vM+WEUb6NvyiwZgruk
 8wvgZ5V3AjGi2jJj+SvpzfpdLNHfrrWdqJxnM3v7z62SWp8rllJY41Q1HjL4Y0a57mFapYAPrDK
 toCWfw55okYl69DJRjnrNwcOlEzD9Nou6sDN6wLIMCnxKjroyKafnq2PTbK51VArd/TwexplXSt
 Af7PUUhBy/XJhYspnLA==
X-Authority-Analysis: v=2.4 cv=Yc0odARf c=1 sm=1 tr=0 ts=6b100469 cx=c_pps
 a=miQpwXaPIJxEFudIojRT/A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=iZSIUCweCk2Oy3QsdGPA:22 a=VwQbUJbxAAAA:8 a=gnt0KLt2rPOk5cRicBoA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

> -----Original Message-----
> From: Jonathan Cameron <jic23@kernel.org>
> Sent: Saturday, November 28, 2026 11:47 PM

...

> > Add devm_adis_setup_kfifo_buffer() for such devices. It sets up a kfifo
> > buffer and requests the FIFO interrupt as a oneshot threaded IRQ runnin=
g a
> > handler supplied by the driver, which reads the FIFO and pushes the
> > samples. The interrupt is requested disabled, and the driver enables an=
d
> > disables it with enable_irq() and disable_irq() from its buffer setup
> > functions. This is done without the adis lock, which the handler takes.
>=20
> Why is it masked host side rather than than device side?  The rules aroun=
d
> host side masking are vague and inconsistent for instance on whether
> interrupts
> that come whilst it is disabled are dropped or queued up. As a result
> device side masking is much preferred.
>=20

The pin cannot be masked in the device on these parts.
The interrupts are level triggered, so nothing is lost or queued while
masked on the host. I will explain it in the commit message in v2.
More in my reply to patch 6.

>=20
> >
> > The trigger/current_trigger attribute is user visible on the existing F=
IFO
> > devices, so add devm_adis_register_fifo_trigger() for them to keep it. =
It
> > registers a trigger with the usual name and sets
> INDIO_HARDWARE_TRIGGERED

...

> > +{
> > +	int ret;
> > +
> > +	ret =3D devm_iio_kfifo_buffer_setup_ext(&adis->spi->dev, indio_dev,
> ops,
> > +					      buffer_attrs);
>=20
> Does it work without the irq?

No.  Without an interrupt nothing would fill the buffer.
In v2 the helper will fail without an interrupt, and the adis16475 will onl=
y
call it when there is one, so devices without one keep working as now,
just without a buffer.

>=20
> > +	if (ret)
> > +		return ret;
> > +

...

> > + * Registers an IIO trigger named after the device. It is never used t=
o push
> > + * samples, as the data goes to a kfifo buffer. It only keeps the
> > + * trigger/current_trigger interface of devices that always had it, so=
 writing
> > + * it is accepted but has no effect. New drivers do not need it.
>=20
> We want to keep the current_trigger interface for existing parts but
> not add it for new ones.  There can't be a regression on devices we haven=
't
> supported yet.  So I think we either need to push the setting of
> INDIO_HARDWARE_TRIGGERED to the caller or have multiple helpers for
> the different cases.

Agreed, I will move the trigger registration into the adis16475 driver,
and only for the six FIFO variants that already had it, through a flag in
their chip info.

