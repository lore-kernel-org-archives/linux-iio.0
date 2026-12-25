Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194796;
	b=YIpFPuAhQ7WyoD8ytZOL0Z0eG683T2//St/QFsx8kNDX7zY5kU9a/sda34w5AjE33/VW
	 5iosmTajPM8SB40J6mBQZEu9mbgjB4gbAihwcS3HuPpZqrW6yUicd0aziJB9MJ2u4MhMc
	 fXrIzbcSfUuak1G+a63ocHv93qDwCETQXyMPSZxLqDHDT2hpZb/2FYK7P7dqUNPuxz5nH
	 Awt2cCPI9hrRAKAYOyJBz68rptv9wyFyGh72LCd4EyUTvMAtMPloReH6my8eAJ/mLIHcb
	 9baIb8wyW5PoJgPzLTPO1DGttzp/tlF1UC9yQQv8FUDydGqQ2IqAyu7t3pcBeGa0oYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194796;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tYSUQkGW1GI8xCswWJCkxxK47O00oEsSejrWfusz+T0=;
	b=AxW0IML0tbRD3oBZyBJk98diNC8rtxjXkDvLx8bv98Y02xUR5hooi51NeVsfHv4gecOD
	 qrKENsZra9jo8r/gffOtRHl+95gVTIeQnmt3nl9tBY7CVv/vJpnTtWdXL3Ut9Jy40QijK
	 +spsI8lcTV9Gx+kmnXrzc+wNjt461DRP6RX9sWyoPnErhVMCKs0X8W2r6sA9HPadtK2ia
	 u3r6injxki5BTOWIMAEoGtDH9KEMBNWFjjjRt3jl2f1MU3R2v3CbYYcUJaLBdAnG+9TbM
	 2ujNzTUTGsP0WEYc0JDGVikVRzZWU721Z/3v4DntzdtVO7O0QKju8N6XXP9kRmFAWWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="oWtv1/X+";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=p4nxUB2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C524C606A31A;
	Fri, 25 Dec 2026 10:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C524C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=oWtv1/X+;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=p4nxUB2g
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP85OMc553478;
	Fri, 25 Dec 2026 05:32:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=tYSUQkGW1GI8xCswWJCkxxK47O00oEsSejrWfusz+T0=; b=oWtv1/X
	+vmv+M3ok2kEN4OtZYDuvzAr6mM/S5AAgDjfruMoZrON4BWq3/d224CzGBUqIwrs
	nazaPcs2F/5iu3ZeQlmbqG6ujCkPUmAE5h69s8epQwD+Vq8xwW+cFv6zTFtkAs78
	YUhQM2Yu4vNMzLBocyUimLo6744SMSHv3zNvdHFvES7TWnsYOLASVs7yaH74NY1Q
	VN62/zAKYXB449+54bGt07cOP1XTrf7h1MOOb92cjSgaZWv6ZJ5W4X7FCvoTQj2q
	TtJ98iBV5/j8/AhCCSesy5joPrgTalIhFxeioQbzxIdZNVWImdLQUpvPKM1chKbO
	4cuDpkH8qmtUGtA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=tYSUQ
	kGW1GI8xCswWJCkxxK47O00oEsSejrWfusz+T0=; b=p4nxUB2ghYjcekq3hLgKR
	aeVXr3Rw9aH5fWXD8PS+0YREGzzzlHzafX9E4DN6F4UDgPFzaO8QrrsL2ut6+QyD
	PgPP+qIX+4naqkadB9rcAOy/t/3gDs6j26GEwXah2oDBuxUgFggGdBVAfaQvWK8o
	khA5IM2UvIz33jkvpGdhiNF9UiojE5X/MvvS3WOVSfpBlRo2huvY8neK9kocIu+3
	HOIz/l1g3Ri3azqqAhOpO4kkwsD7PTOPHVPCv6agOLumG0GCh/GWua5I8LZH/zXC
	m62iEceMPq+3QjIyK0TOxUPSPuVoDSPKB3tYgAMXUCs+s3/mkbECbW5+kbq432ux
	g==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012059.outbound.protection.outlook.com [52.101.43.59])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jrt8sd3dv-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 05:32:56 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YkVQqO8vVcz080roq/BYR6xDO4u6Km3Q7m+5A/jKWFI7vBO+X+DX77PZEJA/yW4ASGWnczR4dGqLQ45iHvRxksjL/AI441Hb+zdLLr4LLeXcF6rqGCSw3DZbOAsyFhpkozMrz3KQwpkfC5lrUPQNrnY6HgGVhE+l+JeZMFFRbKpmZKMPV9RzKbGjPSiAeOo/B23J8TEW/3R+Y520kjzwRiI+lTmnsscQkz9r1EUSw1MQN8BHG0ftKvTEBpNSQpykTD2a+SZZoXGO+LMFG5ev6lYXdCHN8q8lLDmOqL98zJI+gLeagI5W7mpNSH29nl+hzKatiOzoWmwQOYmuXnI/Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tYSUQkGW1GI8xCswWJCkxxK47O00oEsSejrWfusz+T0=;
 b=xo1oq5XP8blKlgaJe5x/h0B7yaWmwp2+qVyGtZcOjRBBc7VjTnPISGqj6hH6jcZF/TN+ZvEHa2AyH2wf3w48U9EiaAUqqiFHhEvVkPigsN7wGvWUEfIW+ITpvBjC/JiFzKL3W0oCcy+MwMMaGs7TdmMUQo36uHzcF+QTcKGSLooL87JeSO6Q2pOgtGD/KUfebuoWV2r9c7a4+2tNbzLxYUX97AuBPFk9WjtR/2LykX/ldY4/P1yvdWzOkqC03xfiegKGWlzou/xnYImH58SIJaLNJhaxsNDle/a3J24NA817tURdy4ttAHGBfpaJMgofqCMkJpkFfFJFtgpBQazVjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from DS2PR03MB8418.namprd03.prod.outlook.com (2603:10b6:8:32c::19)
 by MN6PR03MB7648.namprd03.prod.outlook.com (2603:10b6:208:4f7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 10:32:53 +0000
Received: from DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b]) by DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b%3]) with mapi id 15.21.0709.005; Fri, 25 Dec 2026
 10:32:53 +0000
From: "Tsao, Bruce" <Bruce.Tsao@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
CC: Jonathan Cameron <jic23@kernel.org>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
        David Lechner
	<dlechner@baylibre.com>,
        "Sa, Nuno" <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        linux
	<linux@analog.com>, "Tsao, Bruce" <Bruce.Tsao@analog.com>
Subject: Re: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Thread-Topic: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Thread-Index: AQHdj91f8EcD7YNkDU+QjG+8afO2+LdlvLKAgAfZBso=
Date: Fri, 25 Dec 2026 10:32:53 +0000
Message-ID:
 <DS2PR03MB8418A9A20ADE5F36464DDDDBFB25A@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
 <ayewFRGLFZkoKcdq@ashevche-desk.local>
In-Reply-To: <ayewFRGLFZkoKcdq@ashevche-desk.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR03MB8418:EE_|MN6PR03MB7648:EE_
x-ms-office365-filtering-correlation-id: 2245540e-2ef9-41f4-2f7f-08df62726edc
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|376014|261223233116899003|23010399003|366016|4143699003|56012099006|11063799006|22082099003|18002099003|261026121527099003|38070700021|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 ioBez6wiY45MVjZeRYfKLyeZMRZR7gbddJydPY768CCY8qn7ESRQ96Lggvtz/ss/6qvVnZOXnWBuHSB2zeST1EDiLHUHaRPQwnk1qsexIesPpskkJlSVj27ThfSYr0YyDLvPVaHlclKMKG7d2MI36LdLR+A6/FXZxBU6KWni6mA8+oICS2ECpNunV0zEY20dN5S2UpS8kBNO2oAMyIt3ivBNyFo97NIGiqQB5DjkmQV6yyWLoZmfefb83ixFOtpl08hMM19svAMuJRd3KlHdQhb2g0AQhxea5BsPHIXpPcYJHCkPsHbH6uaG4JCfRk6ASi5L9Bpe9F4NcYRtWRr5BpbWeG0wV5M/RX/8mMOWCiVjA5jEV+8/JseNjzjxYyFG5SkB6nRc4yqWE3Qb7YmxLImqYy5aT33/7j/R+ojOE1d3UJSC6VIuM3skVmtvrT9/Yr/0kYcpSJ8SYQvdtTBXf5cV72hEkBtkA7z2hWJv87KKpEq+x9nX8ioD363WH/+ijw3IM6dtTmnWdwhrZoDuFUAsWzIM9Gnk88r7YpHwyGYWofi/Bx2ptHIlL7GIm1dykLEhuSYRoTAP2B5GqAJTr6of+7b/2Sx1UdghTVKGGmE2HBzQgmQTSXh7nh+ne7MPbDb5QCD8zpUt0uagbwtX+waE92gcngPI23dAgZTKqlbHglMFMjlJhW6KunKkAS2zv3RefugmSTgzW8EYGJov16oht62dwprxa9y8agYLZHo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR03MB8418.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(261223233116899003)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(38070700021)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?fZf+oa1FpZFqO4uqV8UY47dHiD5GTz8Vp98DpI7u0ZLTpmL1jBrqWa0/ed?=
 =?iso-8859-1?Q?xT/8yCMS3kYagyeIEZO/Uk9gDy5Ni39AdRnan41ZnXOiDwJ4SX4FL6eLfV?=
 =?iso-8859-1?Q?w41CegO5/PpABzR9bzOLZgyFjcYAnFX95MGuuhu6UNrGMUGZAdD/8gGwzx?=
 =?iso-8859-1?Q?ie3BggoZRRz0VcjwampDOsacfv/5S/RoeZMFr46KQbAOPcKS7Kugm1u5pb?=
 =?iso-8859-1?Q?MIIKntKcwg6mMvh+4oP2SIo9otd5ug8ns9Fg9hpiB+dVIx4o7Gug0T0w6H?=
 =?iso-8859-1?Q?2Hf1stxWOehytjH7yzEs6qI10/CPFfB2k5Kp1k/eWdgZW0ORZEn11WRjSr?=
 =?iso-8859-1?Q?J84tO8sWiCVEErQWCYSFcazQEcVB1srBvQ9nPu2fHq1z2hLRBmJpAmpp4k?=
 =?iso-8859-1?Q?aL5iohd5HkxCEo8BS+WcBnaSC5pYVB9V6blWsmw2Z30FJ5kvvfnG4gMsFO?=
 =?iso-8859-1?Q?Ws/A/Dti/lwAQFBGxaOoF1t4zXhB2FqAVUP0LVSaZQUYAZuR0RFfbUpxDR?=
 =?iso-8859-1?Q?1nZP7Q9ioO0CNocaE7XE0m06G3h6os3VERIY0dla50LlsJmCwvmlDfbg79?=
 =?iso-8859-1?Q?2yoF6x7BH5OmTswQzq/I91K4X2dykXCgeHCv5cA9LE7r2IZ8cwfGASc1OW?=
 =?iso-8859-1?Q?wfs5PrmtjIsY343IQevxQrCDtOO+Q1vIH3JyJ0iwX8/q84qRZIzC0CIH5u?=
 =?iso-8859-1?Q?d2eyDZkvn+0zgA1JnUf8UN7IwaPWmEdF2yo+fq0ELTeclDPqtdPBJwjjnq?=
 =?iso-8859-1?Q?8g0eFg0PrVHEo7fb0t9+77ikZZwaewKBwS67hhECkNoO68F8OXbcASBjRL?=
 =?iso-8859-1?Q?GZLdWpmBf6fcshD2iRfie9PxuVbyvPgaLrWaf4iPlevQsPlc94/5tMO6Sf?=
 =?iso-8859-1?Q?4+xxNSkgR+b3hQIcWr+egMtps7HBmC2RbrGwROcccKdwh4ZRpOJpgaqusz?=
 =?iso-8859-1?Q?lqAXwpOIUju5j5tZDINGL6sO7PWdvR056RlfXyKDr+Gx68VpEYiv5Dwl+A?=
 =?iso-8859-1?Q?ek4WaSrPy2BmpjeVZ0KnyEYc6NVdhf8q8FRhjABXyP9LKk0r4UUN6XqhSO?=
 =?iso-8859-1?Q?Tu1QnvAxHz5qIMH7xS1vbTgKWnFzDDyWPWt0bB6uHNrWDDVhRxQNbkRlMA?=
 =?iso-8859-1?Q?R52Ow54IT8AOfk/YaFTP0WsQpW+tx4pNLNG85XFFdbbik0nQzNzu7MP19v?=
 =?iso-8859-1?Q?yG7YwTxWjnxDSfslqByANyyOGoZC18ekvCfMh6nYIYip/ipJRjfxf4PejE?=
 =?iso-8859-1?Q?ltP1FKJj8ynyNdvo4F+qJhoGNLbHTT1I6gGlozq5xsDE3OyCzQKzmmlD1t?=
 =?iso-8859-1?Q?sG19Utr1G2IFSvTm4h82VMfeeZDm5Cub+CdnFkPGC2h7ON8+d1pDaKwLWF?=
 =?iso-8859-1?Q?b0JCpmJ0O5RbocfDVG2olJEHKvA88w1jTSE8F082iy8eoWLZ1TWt9Ix8A0?=
 =?iso-8859-1?Q?LWxekoRwBDU7fvTeIPyU1rwERjosnpEIbNbKZRUxmT/zCGVMmUZ6Mj1Boz?=
 =?iso-8859-1?Q?hoBgCjb2vT3Cgn2Yt4UnSZiZuGI+vRMOhTsGNtP6zJAc8kaK9W9De0/Spn?=
 =?iso-8859-1?Q?BGMyUTTVvoK/68SZS2sAVZ0a/oxJZ1FfAluwbaJhHOoG7mZco7miD/Twja?=
 =?iso-8859-1?Q?8KtDFTr1hkkOvZL7HIuW3WTlbvVX/lecqFOqNg358BUniAheCaPx7m8Ah7?=
 =?iso-8859-1?Q?4dPTa5YisAXrMhBdNSrIFUYx1Blwg56W11BN+OgGd1/MXNp1vjeIyel9xD?=
 =?iso-8859-1?Q?JsaQB/m/USa6JPdbM0qpHbhnjLm77ivbVBlltJwTFVyTgNEzZrCbjdWF+M?=
 =?iso-8859-1?Q?fIsW4KZ/Pu07vGaaXaXHEroAgvMaL/A=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
	O9DEThAFo/hkm/dOTRjobUTR/WKtAEX18r6a36OqtjqaqM/jJqYGENYRohH2Vprcw7wgBDv6ysb1/55laLLGwwS/+9BR7fRHs/267MPPXmph/rTlTAXS5TJLzBEUGNkQEKLiJ/l8VQIq633jGdN+XibmA5ovoo2ayCk5lJzzQg503hbYY/V6PUFD5JH7rrz0P8ccYWMHtzJfiADeo0msX6rcl9bqxjrNUKPKXQF+h0qUn/4GZW94AyWgAUKUd1s4XR1SDH3RO/xobJTDK7n3Ot6m1CRBpNMcCMI97R3Ogd0qWMSWC069zYmOmtcmMYv2r4dkIcV8fk4RwYo5k6AoUg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR03MB8418.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2245540e-2ef9-41f4-2f7f-08df62726edc
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 10:32:53.5582
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dJyjR9aBeLYUFYaMYFXQoAT6/WdVH7IUxdzyjmlpvceS19Qhj/tz7ijWHIlmATtnwZ/EMaO84vRgu2DeivJRDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR03MB7648
X-Authority-Analysis: v=2.4 cv=EM+TQFZC c=1 sm=1 tr=0 ts=6b2e4658 cx=c_pps
 a=tVU0SsWZS/EEg8/MReKahA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=iZSIUCweCk2Oy3QsdGPA:22 a=Pg9g1bpESm5bQywSO9YA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: QcOTGHsL-xJ2VRFcjZAcvrPoEloEf9xu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX4piFlwKz4/qD
 XPjIHPiB82H0cZ+FSNqKeeF80FtTqrPnCT9x0frSL2783rR9BLCKc4SZUXnog39XgzAnvTjiOXq
 2CuZV3ISX79KQksZagM957oNEWvDoPwnwcdDOAbQBKZoLztq0oxWCbEpSeltGsYwnIN54f/lF+S
 4dnvXPU/CK+8lqDKAZ8GZZi+KWRqMpVkLIjuuLX5x2Ngkr5SVbbIfnLg0BkbfjY/SbuHAjWY+bZ
 SGKBWktgatvjQG/lOTOQ7nAsgup+xx2ua78f5g9JCJN17KM/HMXnv+x2qYY33zR1J0/wuf4Dj4/
 xjTQ8cXuFGXZggDrbMtjIJIgjh7/qT8yOVL0oTXSI6nF6NyvvDV97rEluTY/4e5pWgGnyYX9efa
 PyDY0Cb1NCrNNqsEqhfMnUVWMSohSG/CIHHAzTly24btqjcBKx16KT7//lX12gApDt99iKeT4BK
 PrWK8yq7vRIbZGfwakw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX9CrC2YfbP44o
 WxZe8zocgQEqI5WyRvLuyNXpFHdCt0L+O0KWQcal41hAqZTADniCGMeypG8rWiT3Mgy56+iV57K
 j2p2AcUaofkrNXv33St/FJ54QvBWF+gDLnP9VmK3sblNJYWuWcYC
X-Proofpoint-GUID: QcOTGHsL-xJ2VRFcjZAcvrPoEloEf9xu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 phishscore=0 adultscore=0
 bulkscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

On Sun, Dec 20, 2026 at 12:38:13PM +0200, Andy Shevchenko wrote:=0A=
> From the code I would name it 'needs_crc' and invert the conditionals,=0A=
> so it will be like=0A=
>=0A=
>         if (st->chip->needs_crc) {=0A=
>                 ret =3D ad5758_crc_disable(st);=0A=
=0A=
Hi Andy,=0A=
=0A=
Thanks for the review. One question on this comment before I send v3, so=0A=
that I get it right.=0A=
=0A=
The driver only disables the CRC on the AD5758. The AD5413 keeps the CRC=0A=
enabled and every frame carries a CRC-8. The code reads:=0A=
=0A=
        if (!st->chip->uses_crc) {=0A=
                ret =3D ad5758_crc_disable(st);=0A=
=0A=
With the name needs_crc and the conditional inverted as in your example,=0A=
the AD5413, which does need the CRC, would be the device that disables it.=
=0A=
So I am not sure what you intended. Which of these do you prefer?=0A=
=0A=
1. Keep uses_crc and "if (!st->chip->uses_crc)".=0A=
2. Rename it to needs_crc and keep "if (!st->chip->needs_crc)".=0A=
3. A flag with the opposite meaning, for example one that says that the=0A=
   CRC has to be disabled, used as "if (st->chip->crc_disable)".=0A=
=0A=
I will follow whichever you pick.=0A=
=0A=
Best regards,=0A=
Bruce=
