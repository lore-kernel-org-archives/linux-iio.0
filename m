Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025890;
	b=NxB+pIuyIXuqjar5BMLRiCemIdfxREk08KfO9csGLTrS0nAgESwAKQhpDeCMsFnVEhIL
	 THW9InYAZC1D0xUq0A9GPqRLTEZT41QoaH0bLlxV37BpHf72vtaa8/4JtXbn82TIKz7sk
	 JEzd8qqGRKJ5uKGOnROn03zr+OkWKMBEQhGRhvNBOaCu1V+CNet3cfkYK+0Svn+oP1RkJ
	 5mEY3lKAOpFd9hKFF/fwog0/XuTjXA1QkOZdKPst3nwS9lnkEnTzFLLUjI34xgJE3WUYV
	 +b0SO8CJtOjsZZEY7T3P14AvYI8T/iZPlOHIVFJTfxgBMk4mol/y+fduP1IT4x4CBrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025890;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dCrGLpY/D4+kDJ4EWtCzTFTq49xBgvxuwRda+UTV234=;
	b=ziGwrGscCmZJk3Cj/Ef8AW6t7T7BtwkTEchhn6djOB3LPUS9/rHKZoj9KNEumgXf0wCd
	 VYEdtJfJD6cDA9QSUUZqdKoBTOD0IkPu3CgzCTaMAq2jRYFSJRuw5By9NZtNJsK2IgN0Y
	 cpu+sjuJSP00wuumPdubP3jHS5CPUDsPvFziGeBwrz31qFr2j8H7zASoMqM3HkDIf4ybC
	 EdCv8yxGVE+qxQ/r82cMlK27QKJqt93JG0xpw0kuYgL7gPu4AirRHeAeAHcPkPwJz1ozE
	 8VyQw05sTcYUrueQ4YB7X4CkLj7BunlL+iKnrSjwH3O5+0h7wDtANQr7zM7Wc+T2N9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="DINyl5/j";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DkZvLbPL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31939606A33A;
	Wed, 23 Dec 2026 11:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31939606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DINyl5/j;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DkZvLbPL
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNADf9H2126942;
	Wed, 23 Dec 2026 06:38:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=dCrGLpY/D4+kDJ4EWtCzTFTq49xBgvxuwRda+UTV234=; b=DINyl5/
	jQ3ZCPQo5X2UHgivIpLqut7Zq5H6WpNm/zjamjv6XBuWK+tyOtY0xSSHR99dcvk4
	cfCimL/ms3gohFtWhe2WNPa7Ny2CWSVJezX3Hp6WjHn8Z8w2cUadLWkr+G0rim5S
	g7jiSzZ1dUtdSgFKbzW5OvGL0n4kiGtFdLd+WTVUB2BTz6EwVSMmpK69mrwPb14o
	dDjJaL8coR+WcS8yuLVlNT+NVljrwiXiNre9B2dSlVigDL0DmIb1qe+Um4+lB5Pf
	mvjcaWwQiD4TWGq24iVz03kVwf4YUoIm7otpjaL7I+s8dkLz6W60fOEdiJSAdSgJ
	dBkNRNlFqWBGRRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=dCrGL
	pY/D4+kDJ4EWtCzTFTq49xBgvxuwRda+UTV234=; b=DkZvLbPLevqxQMO/PqOUt
	rt+Z7RTkYQEXvOgNMVTwxgvALybXreuvfVRXX5fitmyOQ/+yaUXJY/qmcJY3W8ku
	SrSm2JxzKEUkOb2NcGN9P31NiVLauuKQ59IwndKHF+rDziH99yTdGpCAfS0whjO5
	jNtxnMJsKMbVbEp+5UdgtI191I+8PkBGLC4YoLI3QZ556pkArqoJRmVDjqQOXxyD
	rygMBR4GcIEjL+JKkGgdBPRh9FTfKRI5kZo/DB3EbdjWDcWx++H4CaY6UQiKnfJ4
	v34pS+wM1JJxW+gwek2TUhnRQ5rgmiEZYS9kMfXzhofbN4/KIM/CNuORI0paEi0u
	A==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010000.outbound.protection.outlook.com [52.101.61.0])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mmhd5-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:38:05 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gcrG9rBt8sDmmBVa6+tjVtIHGBrWYDWrBMb9On3yCz2i5oYfoNzR/1Dl+lUKN0dpGpsfhzHHvBzFcXHQGIDMvArq78orhJVmK1ISulRHONF6qb+1WTC2KriciJwgGcAQqjPD4Hdo59c/vi0QEfMLWT7j4JHhjAvAqyBPH/8x/0B4e36A9RoPJOrO6LEesOwAingFw8eML9C2cznSukFFKJxqtVV5UgAxpVsZOaXA+JkZ5dg36l6KuVTazMCHvYmcbxJDzOdLR30L9ry7swjOrWZ+vdFVLjq4lmUsfYBU4es2CT7cTcwFoetsWH/CKCXOrjElXMcLQwORRmb/hIM0fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCrGLpY/D4+kDJ4EWtCzTFTq49xBgvxuwRda+UTV234=;
 b=OnS79eRXGJrqmNRcKStU2Fo1pW4wiEqnO2NUM5oQx2mMxpa/AeBO47TTIq9i04YHlt/My62O2sNDfoZqs3cvJ1OTyViOr6eFN74H7DLi+dhY3f1xUq0t5Lupohwut++wa9KDinTTKaAqVjG7DZ6aWfMJact+3X5Os6G1erBE77dGMb1scVm4zpIzsgtM0t1y1+Osz3Vi4+ZXVUia6E0to70ZxuacPqiPj3pKRJoYqMEclvxp3Tl4mwqJ3mxODseezuF/NxFYPzUBztIhyinh6jegSpwlfWORatZ+mifych5g9Zz+e0SI6j4dzRzG1JLXwhr30LfCQ3W7rxHqk4KGnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from DS2PR03MB8418.namprd03.prod.outlook.com (2603:10b6:8:32c::19)
 by BY5PR03MB5063.namprd03.prod.outlook.com (2603:10b6:a03:1e4::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 11:38:02 +0000
Received: from DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b]) by DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b%3]) with mapi id 15.21.0709.005; Wed, 23 Dec 2026
 11:38:02 +0000
From: "Tsao, Bruce" <Bruce.Tsao@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: "Hennerich, Michael" <Michael.Hennerich@analog.com>,
        Philipp Zabel
	<p.zabel@pengutronix.de>,
        "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        "Sa,
 Nuno" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        linux <linux@analog.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
Thread-Topic: [PATCH v2 1/4] dt-bindings: iio: dac: adi,ad5758: add AD5413
Thread-Index: AQHdj91ePwk7ecDna0qwTZHo2iKfH7dl+RGAgASGdIc=
Date: Wed, 23 Dec 2026 11:38:02 +0000
Message-ID:
 <DS2PR03MB8418C5B40405AB8EC639528AFB27A@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
	<20261220-ad5413-upstream-v2-1-d4ec64d1431c@analog.com>
 <20261220141417.1f5cf5ad@jic23-hlaptop>
In-Reply-To: <20261220141417.1f5cf5ad@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR03MB8418:EE_|BY5PR03MB5063:EE_
x-ms-office365-filtering-correlation-id: 437f9a5c-623a-49d3-f0eb-08df60e933bc
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|56012099006|11063799006|5023799004|4143699003|3023799007|38070700021|18002099003|22082099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261021135927099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 TaaHLnz0hnQ34nu0JR05IqGZPbabTewvgX/lRHIVJyy7kBXeVGJyjLpousKuWV+uVCPhDa8bS959RITWOX160hFXTyCX620vOjuNfCu46JO6Axuz9Q+/HwF9t9tMk7LfR74CQdzgNg8zk8P4QJ3LMWAD8XkbKphMLdu+BkvxvvaGUZI1ln4pLG/neBVxyi1vl0E/t/9uxJR3Hh2rOtpiMuI6jnSsj749m7EgUXvmv4QPwJE/8qTbsO9TgHB+oO5whynXaJ7lreWsXol3pJOkslKFlm4iZmyiHw/Hg2kWiVmhcrADlO7JKqGYLVwdY6F5s7Ab+0cMzlx0XkO9VetRhSzJCbyRWG8qWSHoI5xKo41JoDcFxaQW1WTq37EJ/7oVsNYxFoAuPh9qbjNGC66RGBUll3NkMdbzc0hyiL00SyVfgoJdF/bN+lexKe8L1lcyyaaHpNPe9KL3d3m4DN2JhCxdaE/YqGNkxIdzXdB2CZEfrEXxOUf0/VsGfIe2VP0/F7ppOZ2VWCp2nr4M0h+HkbDJqcUC+LsUP6G8FeEaa3F/s8O71U09E3etNtCSyaHhk269tQ9S/9xAG3YdLpMd/GxMvRlK+W4LVH1NiAxGlhN3nYNDkZvnuRE8Ll6cI0az3RWoQAxmduYsqWaSIf29T0aFcin6FMnl16hvim/GS/cPrqCloXbgEMtwTWbWu6UJ
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR03MB8418.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007)(38070700021)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261021135927099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?mGMjmoFsno8yCFlXnYzMP4TcVlaIvsI/Ih/hLWMsRnsz3SonOXJ/y/ooKT?=
 =?iso-8859-1?Q?WlSdlvc4iPveFV24u3SV8uart1QFkGKtQLzv9hNn9fCopRCo5g3xIo0GsT?=
 =?iso-8859-1?Q?1H9/9wMak7/y0QGEveidGi0xBCP5i8D9quy42dubGUY0xYFy/xSg0jOi8y?=
 =?iso-8859-1?Q?N91UeVEK9fZY4OR1GsmLVm90VoFS4iOo4y7IlLHArIKfeoVjM0LAFMKfni?=
 =?iso-8859-1?Q?XWKflsngvS8PrV10xLwiqn1qvkB7cef6aJ/3s/EzWSeM3BXmYxset4DIEq?=
 =?iso-8859-1?Q?ub+o2YnogZzDUUJfYdMHMoeYP1Sjuk6DX6idudaZieJ4WYjqEMYT6o0fZO?=
 =?iso-8859-1?Q?n8GHYjlXai2v//+Q6EWiO7ZkYlBOIK0o/l2rAw0wTXueNeR+fVOc3RkeOM?=
 =?iso-8859-1?Q?PaNccPe1nrlr+zobxkhLeUYhOGYwF2b/vdLYzwtD5c9/rZfkb5byzOyRK8?=
 =?iso-8859-1?Q?y4nv+WuHwyg4zA/HyJQgq/FXNIlnYSMrA0cinc7qD+AqkBEeqFZSoVr8zj?=
 =?iso-8859-1?Q?1NB05bwu8apYL2PyRdDfiQDi4vCpxRp35+ZKhMiAQpggDQn38eyHmZ1+Pb?=
 =?iso-8859-1?Q?rEW3Jwy35RR3JsuT1PdHpcLFPm1edWm3oVNWfMJU/9OYToT7/oMkB5sN4a?=
 =?iso-8859-1?Q?7qqLeNIlgITPSfxG9wT3VZn/epOJyQpg2eqMUvbs8XIVNi0bE8612SpDqx?=
 =?iso-8859-1?Q?DLYnlMDbPRBirs+jnNhDWFIn6NQ2UpR3Nb+OH3t72RiqWb7LndKwhYld3t?=
 =?iso-8859-1?Q?7Z3P0VPzYL1H/jX1MEKqImWlaedLAu7T4CvkzUy/HDq/BwZNhhN6ACywYP?=
 =?iso-8859-1?Q?yADNXBEM0mvs/htkEosaIFUUaa0BL/iMab6vUJNM9N/IgWqChEtBBCMSD+?=
 =?iso-8859-1?Q?6Fowg9D8/IK2QBadExNgbp5RhXpbiyxp/KAfQPd33viVO7yh69FMLJ1pTo?=
 =?iso-8859-1?Q?akGy2XOO9ctntIJ9udIqJpl4m9bOQ1NbCDcSOCb5oceLFEA+PZQWAriH69?=
 =?iso-8859-1?Q?NIbSaYmozo4B6NDYESeB41XKNlT1HANRcn57i0kaGQLrXHcc+yJm6CzgeF?=
 =?iso-8859-1?Q?jbKZWg1XMQEkSqfU+d14aTavAafJWDIFJbcRS8xqItxD3gu+0+unx/hw/k?=
 =?iso-8859-1?Q?ybVV137/GEyleoUWtf4N1HDIk7UYT7DnvZaP3lNBq4ukpkgMWnrpBueBX1?=
 =?iso-8859-1?Q?SlbQa2xiCHitex+uDtsAy4ctQi7+d70FvR+xuz54hGnlHG5MkdLOfbgpii?=
 =?iso-8859-1?Q?dGGJgaPW75L88MmLR6flitWjplH0PYjkZTlnN/v6uaHxNtfJhR9Fgfa5Wl?=
 =?iso-8859-1?Q?iaXhGB2wWMS2XRWeGeIn/DTPMaJ3mLs7kInpKJyQ6h0WKlN4oDoOxLTnsp?=
 =?iso-8859-1?Q?KiQeentEpjoR4HxP7u0/CFKhuKJ5ngnXM7ZfTCOaPri9bgKjSThpqnqM8F?=
 =?iso-8859-1?Q?n8Qx/41kpJFXnKakfxBY5cJJm06Q/sDs69UfIVyCYhsYgdUzJEtEThRWdi?=
 =?iso-8859-1?Q?Y09p5sEN79Rm3Sw37wD0kSoKvbhtuUyJodlToKXTRwrzC8JwzkK8/s3PmM?=
 =?iso-8859-1?Q?kYEFOViE0LvltjfLC5RFvnTHoM6FKOWY/Xnnb5g7JI3HJr15d1bnKzYp7Z?=
 =?iso-8859-1?Q?/3CLNS2/8el2PwTpwf/p33TvULjHAp5jpA8PP7AvFzvrRKwO7dzLNW9Mjw?=
 =?iso-8859-1?Q?mbANVTqmb6a8m0sKziAy8+Q8Yh7aYE0qg3RZNRV5WnOQ/6TtDcLWozFCuc?=
 =?iso-8859-1?Q?B6K9qeBdbxW6B8zajcJNBgeOHDxM8uebSzRy5u3psn51pucTDza//cR4sf?=
 =?iso-8859-1?Q?/egCuyMS5w=3D=3D?=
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
	FGNpB8eRN04edwNU9JrhosqNl7GktjaCYbx0d0TWh7wA/LqbGXtCmG/mfTqz7gc+1fiH5OGOyGhZV4UnnHpG7OwcGDLWd/97haJJ1+Ho36J8n1ZSWcenKJv2AeaUWxzzEktWAxhDAb3d67F2DlsNRyWciY9hDzfBIGhK7f2I/CtsX5Vp+lhBzyLHr2T+crAdpAXb6J8yOrfAMgn3DJnjfFsXELuQgsxP3tVQFjdJRiTgyqtn7nLPFu2FTcnYXQUzd/ye2usQSA02VB9KQ+RvGCK6PeLrN+YyQ+pXC6ECgBfbqSh1za19xSGDgaAA0sImfhAgJ4uTefX5+HyEmdoW/g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR03MB8418.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 437f9a5c-623a-49d3-f0eb-08df60e933bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:38:02.1229
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HztHwxtakVFtCHhc0Ux93jLhEvd3jJVWcG3KY0edfQz96E8fUR7A9omGB+ZOFiE80kdPdNLUVi949e53cYKO8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB5063
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfXzyVVGqMNK3mw
 jz8GlnsHTW80cGPG8Mo6g3fTwMh53ku3wB4Q155S4W9lmtrzIY1p/c4NhLuvdwIXU0qwbWmhStK
 noyOWaD3iKbaOOuMIL6mQ5b7YP2v1okPASpVA4+m654HGENufIXhv5q3tIei+dbn+/hbNmMnGmy
 YTow4VTDNDd6n/BdzYBH4A86Gwenk7YTl9PnCGw5kscW1j7ww8zKgfTWwNd5OTEuIv4Kha+5I0A
 wdPrutinRvcLquAX5CDifAL6+4pC8LEUvtJQTo0PZbuPgFgnIgLOsDCW50qUw7AwGwFybsh09Xq
 tAVdA12jfNV4vSq5z9mEzXk0/Bv7myVFlb5Nyf2Xs1OYyvjcMsn6wRSms62kADcFFk11ShaDWDW
 T+hA9tRAqS6oiYyhKK/el8G15+DMuZteBQ0RWMZ78ZPAf19nAxF0JaEiIjmq5/Pg4h2SzWGWblR
 6amftCwTQd8shatjQPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfXybAV/5ylS6VP
 AVV35A6451O1C8aWF7Lv82ed//GHtSxjj812R5HfdecknISK0mRAlvnzv98wL8W2A/aLICc6VM0
 e0Qv6jp3M8d2vzsom2q73XBzyj3ePhJ221IJOXehB3BDLKrBdYDT
X-Proofpoint-GUID: zymdXSTIgEnE0xfm0g8MjJvFsFB4tVOP
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2bb29d cx=c_pps
 a=QHQ/c+VJRs0sJIezHEQ2hg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8
 a=y_GxD3_YKhglmRRdE6EA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: zymdXSTIgEnE0xfm0g8MjJvFsFB4tVOP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230044

On Sun, 20 Dec 2026 14:14:17 +0000=0A=
Jonathan Cameron <jic23@kernel.org> wrote:=0A=
=0A=
> The addition of all these supplies made me wonder.  How as the ad5758=0A=
> powered?  Answer seems to be that it is an old binding from the text=0A=
> file days and we weren't too careful around supplies.=0A=
>=0A=
> If these are actually required for the older part, let us fix that up=0A=
> first in a precursor patch.  Given I doubt we have any users in tree=0A=
> I'm fine with annoying those out of tree with warnings.  So make them=0A=
> required if they are in practice required for that device to work=0A=
> (some might be optional, I haven't checked beyond looking at the block=0A=
> diagram in figure 1 of=0A=
> https://www.analog.com/media/en/technical-documentation/data-sheets/ad575=
8.pdf=0A=
>=0A=
> That should reduce the rules that you have to apply a bit.=0A=
=0A=
Thanks. For v3 I am moving the supplies to a precursor patch for the=0A=
AD5758, as you asked. From the data sheet, AVDD1, AVDD2 and VLOGIC are=0A=
needed, so those are required. AVSS can be tied to AGND only for a=0A=
unipolar current output, so avss-supply is required for the voltage=0A=
output and for the current ranges with a negative lower limit. There=0A=
are no in-tree users of adi,ad5758, so I expect only out-of-tree device=0A=
trees to get a warning.=0A=
=0A=
Two questions before I continue:=0A=
=0A=
1. reset-gpios polarity. The AD5758 driver uses its own convention: it=0A=
   requests the line high, then sets 0 and 1, so the flag 0 in the=0A=
   example means that a logical high releases reset. The AD5413 uses=0A=
   the reset framework, where the flag describes the asserted state=0A=
   (GPIO_ACTIVE_LOW). For v3 I documented both. If the AD5758 also=0A=
   moved to the reset framework, as suggested for patch 4, then as far=0A=
   as I can tell a device tree with the old flag 0 would hold the chip=0A=
   in reset without any warning, and dtschema cannot check the flag.=0A=
   Is that acceptable for the AD5758, with the binding asking for=0A=
   GPIO_ACTIVE_LOW from now on, or would you rather keep the legacy=0A=
   GPIO path for it?=0A=
=0A=
2. adi,range-microamp. Its negative ranges cannot pass the schema=0A=
   check. property-units.yaml types -microamp as uint32-array=0A=
   (-microvolt is int32-matrix), so <(-20000) 20000> is decoded as=0A=
   unsigned and never matches the "const: -20000" entries in the=0A=
   oneOf. I saw this with dtschema 2026.9 and 2026.12, and the property=0A=
   is unchanged from the original binding. Should I fix it in the=0A=
   binding in a separate patch, or report it to the dtschema=0A=
   maintainers? Meanwhile the avss-supply rule only checks whether the=0A=
   lower limit is 0 or 4000, so it does not depend on the sign.=0A=
=0A=
Thanks,=0A=
Bruce=0A=
=0A=
=0A=
=0A=
