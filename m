Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349907;
	b=eiEmDanBM2Aad5zdVK0j3kNa3F+HX9fg8LhwNZO3ntzTLmSgp+AAgRjPFLGCkja5noxc
	 UrB7FF3du6xDUGr//6zDC6reu1o0+QGmBjaWvOHmK97cvYuRGE0HQCClpYawa8bdiCRSa
	 stbqDuvxZ6LgCE1qHVFu2bIukYovyFc6huCGpw3+eV3z9j5rWn6PW1insSpPrC7oHwd2h
	 Buwtgdtdl/VhYtb/vvT+pi4F6zRof7gIHZ1dtEe9XkOfuBjzK5gmkZfAbpK6Xdh35tz9F
	 1YcdDK7U90ehPL7coYj/8VlZEuOZX7FAemzLZp2lsE3zGqnXrWrzi0u86TPOHXAYYfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349907;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RIrlCi02ZnV2Y5/MVeSljDKcZO1ViDUlTg/Kdt+sAb4=;
	b=3UnH5fgWOJ8Sd1RFnh6rdK0x5lUWKG1w+/q/pVvMoKZLQo2SILo25E5BICV3RWUQjqK3
	 TlQSVH378PlTuBaHlTM+EMolH8kH0ySt/afXR7W2HiBNPAeEpHiRwSAzns6JDO7y+Lyv8
	 P97xg29I6MeD1rTGlftr8nX6xRn7CcA+6dusynuS/jiqNHCbbJtcOzKLWVhjtbuEWoHW/
	 2YJdV2gJ0MJDJyU8Ru7oWWag+xXSB6W+er4R1q9SMCbAiNnW5lQog8QsVqW+cUhn48lML
	 bhSuSRKmvDWSDi0QW4zdsnSUqour/4eqaX1gKrzPZcX+xaag7TahLflyYNoOy9RehRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TdpHbFmD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.49
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011049.outbound.protection.outlook.com [52.101.125.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690F0606A69B;
	Tue, 15 Dec 2026 15:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690F0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TdpHbFmD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ahM9ZrMHDpTB2stCqHPXSQEEw2FrByMRd5NvrSugPqRrJMz0/w0MQ/SrIDOxgd06y9n+3oj0DOMlCd97v8bTzAo/snTu6JNujGZg7NbW76fpp6KmWJdA5bcE5nd+f1iOnecgT1w5tatMAjb2lpSgmR1lF8sJWdbrH+opSyRcCRmyUyMyUBHMeQe5/MYXGdxzj3aoAhSuMMfeis2PeGAFwmDjakkTEyekIHBqOsVTkKSRxb4fK27qVDAorCW58pABhepKwLt+oOXqhKIAcy+t2WMlBNCDrncbE5tUr9eLgokV4NNh8C049KAfcbn7X0Qtdo7lMsuoK7rDnIz12K/rrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RIrlCi02ZnV2Y5/MVeSljDKcZO1ViDUlTg/Kdt+sAb4=;
 b=l5794CGVV8TrF+e7sEzPjMFaym/oGE6VvDopfKVT9J00/pzSq1vQOn8k9Dv5zcRHkVfRtO7dmn2DUavz5TlYA7vuW2/u7Vse++ALcchjyrDHC5/pW9HWTgNB36n4Xt84H+tvxel8dBHfkEQqiCS/I7ch4lqy9sHtX7739pjCqUU3tlcpa4+kgPB/IH/e4VnuQWZw+8tLsmbOxKGBZAqUBxFZJt7yEr5aFkds4hbxDeShz/HxinsMNm3T7TE0fK2KXI4sWQ+IN7u271gGmHrL0+mLVpcKxFcfDpoZYnzWHOWV+UPQ8KGOncpv8/wXKSlX1y8TXDRmJeABBFFjXhWu+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RIrlCi02ZnV2Y5/MVeSljDKcZO1ViDUlTg/Kdt+sAb4=;
 b=TdpHbFmDviq+5wex9DTlAp08qQ4Acbw9+7mazrPEauMum/nd/CQkzsuzzFkOL52mM/kQLS1tp4xE8kZDdwxXqWQyiFUUwEGoYDI6SLITxY3G5sKE2w3BA2F6LnNLlF54C1l+i3zhNdlgjTTKZnRMbfZG4xYq2nGNOjTAUXBU2OU=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TYRPR01MB15616.jpnprd01.prod.outlook.com (2603:1096:405:29c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:51:42 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%7]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 15:51:42 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: Biju Das <biju.das.jz@bp.renesas.com>, William Breathitt Gray
	<wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Topic: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Index: AQHdjJ8uMvSYjBYzfkyLYWYFJTbPMbdeMWUAgAAAegCAAAtIgIAAADzA
Date: Tue, 15 Dec 2026 15:51:42 +0000
Message-ID:
 <OS3PR01MB8667F9C7216B2E64DF8FCFFE855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <OS3PR01MB8667098DB7B679AECC993A55855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
 <TYYPR01MB66038D7460877F2241762003865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TYYPR01MB66038D7460877F2241762003865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TYRPR01MB15616:EE_
x-ms-office365-filtering-correlation-id: 351b33f3-504a-4731-1d87-08df5ac35065
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|38070700021|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 UYEPza+nB/+xPj3FqJmhvqNgxSrcqsYmouDs9uxUuSCmsBwrAWbZoYdzWK7/JE8kwicpXwbn2xn0TbvwmPcipLKyad47wj0sAn6zk+C+HvVtg7OvgWdTDbhQFvRrK+5F6VAg9KutSVFkc2OL2Hqi3CzLe2YNW/aDT2l3bz674LyVnM7enVek9tT4q8twzevEFQgkGzR7RHkKBwZmZ0jUiYkVsqJqb+1t3hLAmlyo4wGgpCQhP1/gnEYgL/0a3Yr2iv728L7/MGr8LiAyaHXaEKaLeRKPwFgHwwvPgSsVpdjNkLd06wNxrHZtG/HbwGXDT9h+wu/Hgm+umBwXMwxf4ZUGhEwHdsmOpXf8+6HQhBz9EtA/pjYQDY81Y0+KsP4G2wgt0GSHR6Js3cLV46HRfHFH7Cv8fiYKFUj8/05oBJVwM7QAmLvEpPehKeRjZR9k7ljx6H/PJTHfFKyleZeUe18u58YSFpdIsAEbvPZhAHvOv+aM85fK+N6GkvwsEu12MwvuY1JB1hMKPHMA92e5c1Bk9H7sbjMjet8P8xO/IzrmPpPlnMUJoL4/IrLV9gf4445Cfr9t7X6o3I3KDFEp3QVWjdzZDwc3YsGSES/IgL/gCqTwwqkhUWciHmfN45T34TuokWx8P6gOuNsLxDqmHge/lg974ItAjV9TnkQ98fV3nxB/BTNna6FKx1OLce0bit6ruXpshkfhlaASZ+NugypGMfuj4va2qGUJDRqe7SY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?UY6nR0p8EH/lYGQbBEKAjmggzHkhULTAb9/ZSOVDPMENgDL9jkwZMZs1ihaJ?=
 =?us-ascii?Q?xxTr4wtxOp5Pz6ZqXG88Tafdnid5Jhljte6L61BgU+tbqeXNvFpANEHetJAa?=
 =?us-ascii?Q?zPfiaBHhlW8g6glcjzPwjEd6FcJWK/ZceTBZXSSvDqMFqUeqA/IsIi9hJ+HJ?=
 =?us-ascii?Q?B7onVbQShhZCs/jxCYma+qpmBn+RZKnPjFt9emFgs4zS3NW95JLsDIQVsvsN?=
 =?us-ascii?Q?lUTVsDJQIe/ahfGq/rTA6Juptp6UaDMHyH+fzoo43mucS7IG94edB840wpqV?=
 =?us-ascii?Q?nHc9rfZT0ZlRaqEOCTizM/9YnMZKqlkCAxIWqd3196zg5rr2G4EzE8nam5J3?=
 =?us-ascii?Q?BBZardgoUHeWbz77L6+23qjgPtfJkZLpUInH1Rmho5YBrNMrT0oowR8vqykt?=
 =?us-ascii?Q?jZQKvlsubDInr5Wap8vnd9lS6DbBrDzuY4U5ja2EtDctrDBmbi3YSYr4Gd5p?=
 =?us-ascii?Q?ktI1v3ARwxMUB7p6V1Ev4GO+gk19zq0sIvo40o/cNmz5gaQoOXBlwuhV/oQs?=
 =?us-ascii?Q?hkDnFDQoMzjLjz2BNuxaTvM4tPAUmuzWgiy7W2cImskCGHBqriAOFxq6BKEO?=
 =?us-ascii?Q?VSwgHVBbGd0xLLkZwLe1TgYB4Shbsy+NIcBwSf+UyTmTGulp1SDcn7IDxXJf?=
 =?us-ascii?Q?ZFBRjyeWQrtxefBuho8/7ShiXSkbc+0D4zJSLKrd51Xjre77ytHvHWJ4qg+a?=
 =?us-ascii?Q?GkVwEwTlWvxAuT492cy/A+3VHZYKAV51OeulScd4EdHQrYmwaqp9cN0r0uUV?=
 =?us-ascii?Q?t82fBAw2AX1zViTxgwkZI11PRW2OTYSn9QCDELqYuyZYN8PCrYq4hRZAYgdW?=
 =?us-ascii?Q?zZ2iWW6WwzlPrsbtcMqZJdL9emNtL1u7mNwRxQ9rf16dt40Hv4gyxh017i1g?=
 =?us-ascii?Q?be0egpxN6hikq4Pn7KUjR6DV3ursw1TTn99eGZ0KW4b300/+LpXhen7f1jMV?=
 =?us-ascii?Q?8B7lscCdd3k6FECLHnJu3847Lx5ni9+J7i5/bI4GhR+Bl+9sLL8oV2JZy4o/?=
 =?us-ascii?Q?0OE84hUiow6l0ad3KVZIa8gUxFyn4HkritEwIsyZ9D82bUUm1oZNPGPEyGb7?=
 =?us-ascii?Q?0pEVsJyaUkVTgF+TFuNQBoV6N1iZlIdVsBVQ2LMIRmtPjqJm+NMoEuhPhIRg?=
 =?us-ascii?Q?64jAiFzzL6DE+zCbQc9pxQNQ7ncY6L+OighkhonYmPpYEjneI75Q8FUeZp+/?=
 =?us-ascii?Q?86BERYAgWR0SldaJ8aQxtfreJxpR7zHryS2jbMZJursCaZpLQp7FO2Rz0rLk?=
 =?us-ascii?Q?7o2x9353AYyqQuWEr/42tm2LdzoGvXU7+5zTgSO0zUlMIc2YNccsyZmIwPsJ?=
 =?us-ascii?Q?NkPxg33y6FocINIhciJdu477qULioKsQYgGsAPKeU9NnP0Pt4Oa+2rOeTMhi?=
 =?us-ascii?Q?HoiUUNDE504Lcyar+c5i6JMQetebMs+ieDzvF063+F90HBscrv+bPmvrMrQi?=
 =?us-ascii?Q?1WVv50wTA1JfvCON8QWMwRaEJq6ujH5Z+nvKisEyUKBc432FO7VX3vmOKHdP?=
 =?us-ascii?Q?XNj3T8HPS71HmsnHQMZDJ/sm0qHCFtu9DstwNg3FcaBb0enGWnWDPl+Hu6JF?=
 =?us-ascii?Q?mCmnodctGlE1OfEMNWpowrP3K7H/gzwwuE3vsqfcLL8aY0PLCh5hpHR5Zs/N?=
 =?us-ascii?Q?HiVYMeNZ2aqf88XoEX7FRf72HM/Cq5sq2QYbSssYrkozfPe/mqTQohMwZdlS?=
 =?us-ascii?Q?llZkLKWRH79l2d/hyvPthgkcTHI+ZU3ROz6uEZAFXdatumq58F4/WRLX5AC7?=
 =?us-ascii?Q?J+pCl0sgr8fRPE7iTOjHF0/W7Bc5Kl9qcCyElA2jaBxDYrg0+7c5?=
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
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB8667.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 351b33f3-504a-4731-1d87-08df5ac35065
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:51:42.3239
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: k6TojSWkW1eVe+b8J9rPJVDEgfj0ANzLpTWcBMwVFALQ7xFVenVteJm0NJiWuMuwd7TIk3j67UTinNMwtwrHlmC6nRFIxhA0gtGuKG19C460tkUSYsrVNHpjP1XrXcqa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15616

> -----Original Message-----
> From: Biju Das <biju.das.jz@bp.renesas.com>
> Sent: Tuesday, December 15, 2026 5:45 PM
> To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>; Wil=
liam Breathitt Gray
> <wbg@kernel.org>
> Cc: linux-iio@vger.kernel.org; linux-kernel@vger.kernel.org; linux-renesa=
s-soc@vger.kernel.org
> Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime=
 PM handling
>=20
> Hi Cosmin,
>=20
> > -----Original Message-----
> > From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Sent: 15 December 2026 15:35
> > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runti=
me PM handling
> >
> > > From: Biju Das <biju.das.jz@bp.renesas.com>
> > > Sent: Tuesday, December 15, 2026 5:03 PM
> > >
> > > Hi Cosmin,
> > >
> >
> > Hi Biju, thank you for the review.
> >
> > > > -----Original Message-----
> > > > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > Sent: 15 December 2026 14:17
> > > > Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > > runtime PM handling
> > > >
> > > > The clock is already managed by the CPG power domain attached to th=
e
> > > > parent device for all supported SoCs.
> > > >
> > > > When runtime PM is enabled on the parent device, __device_attach()
> > > > temporarily resumes the parent for the duration of the child's prob=
e
> > > > and drops the runtime PM reference afterwards. Runtime PM usage by =
the child device also
> > keeps the parent device active.
> > > >
> > > > As a result, explicit runtime PM handling in the counter driver is =
not necessary. Remove it.
> > > >
> > > > Signed-off-by: Cosmin Tanislav
> > > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > > > ---
> > > >
> > > > V6:
> > > >  * no changes
> > > >
> > > > V5:
> > > >  * adapt to the new unbind patch
> > > >
> > > > V4:
> > > >  * collect Reviewed-by from Biju Das
> > > >
> > > > V3:
> > > >  * no changes
> > > >
> > > > V2:
> > > >  * remove struct rz_mtu3_cnt::clk documentation
> > > >  * remove clk.h include
> > > >
> > > >  drivers/counter/rz-mtu3-cnt.c | 46
> > > > +++--------------------------------
> > > >  1 file changed, 4 insertions(+), 42 deletions(-)
> > > >
> > > > diff --git a/drivers/counter/rz-mtu3-cnt.c
> > > > b/drivers/counter/rz-mtu3-cnt.c index
> > > > 5df777a38a72..2a5e3bf6ceb9 100644
> > > > --- a/drivers/counter/rz-mtu3-cnt.c
> > > > +++ b/drivers/counter/rz-mtu3-cnt.c
> > > > @@ -6,7 +6,6 @@
> > > >   */
> > > >
> > > >  #include <linux/bitfield.h>
> > > > -#include <linux/clk.h>
> > > >  #include <linux/counter.h>
> > > >  #include <linux/mfd/rz-mtu3.h>
> > > >  #include <linux/module.h>
> > > > @@ -76,7 +75,6 @@
> > > >  /**
> > > >   * struct rz_mtu3_cnt - MTU3 counter private data
> > > >   *
> > > > - * @clk: MTU3 module clock
> > > >   * @lock: Lock to prevent concurrent access for ceiling and count
> > > >   * @ch: HW channels for the counters
> > > >   * @count_is_enabled: Enabled state of Counter value channel @@ -8=
4,7 +82,6 @@
> > > >   * @mtu_32bit_max: Cache for 32-bit counters
> > > >   */
> > > >  struct rz_mtu3_cnt {
> > > > -	struct clk *clk;
> > > >  	struct mutex lock;
> > > >  	struct rz_mtu3_channel *ch;
> > > >  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> > > > @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext=
[] =3D {
> > > >  				 rz_mtu3_ext_input_phase_clock_select_enum),
> > > >  };
> > > >
> > > > -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> > > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > > -
> > > > -	clk_disable_unprepare(clk);
> > > > -
> > > > -	return 0;
> > > > -}
> > > > -
> > > > -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> > > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > > -
> > > > -	clk_prepare_enable(clk);
> > >
> > > This never check return value, so any register access during Failure
> > > will lead to external abort.
> > >
> > > So
> > >
> > > Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter
> > > driver")
> > >
> >
> > This is a commit which we really do not want to reach stable because it=
 depends on the runtime PM
> > behavior being enabled in the MFD driver and will silently break the dr=
iver if applied without
> > the MFD driver changes, see 3570928befa8 ("mfd: rz-mtu3: Enable runtime=
 PM") in next-20261214.
> >
> > I left Fixes: out intentionally to avoid it being picked up by stable.
> >
> > > After this patch, still the driver is still using
> > > pm_runtime_get_sync() up to next fixes tag in patch#19.
> > > If this API fails, any register access will lead to kernel crash.
> > >
> > > Not sure, Maybe move patch#19 to here so that all the fixes patches t=
ogether??
> > >
> >
> > If we move pm_runtime_resume_and_get() conversion earlier, we will have=
 to adjust it to cover all
> > the runtime PM calls. Then the following patches will remove all these =
additional converted
> > runtime PM calls when implementing caching.
> >
> > It is less diff churn to only convert it after we've implemented cachin=
g which removes most of
> > the runtime PM calls.
> >
> > It is too much code to change for a theoretical failure point.
> >
> > Runtime PM calls for our SoCs end up in the CPG power domain.
> >
> > For RZ/T2H, the PM domain implementation cannot fail.
> >
> > For RZ/G2L-based SoCs, it can only fail if rzg2l_mod_clock_endisable_he=
lper()'s CLK_MON read
> > doesn't see the clock enabled.
> >
> > If that happens, then there's something wrong with our clock implementa=
tion and it would affect
> > other drivers too.
> >
> > Either way, until commit 80dc3ff40fb7 ("PM: clk: Report clock enable fa=
ilures from
> > pm_clk_resume()") in linux-next, runtime PM clock errors weren't even r=
eported to the caller.
> >
> > So this does not need any backporting realistically.
> >
> > Let me know if this addresses your concerns.
>=20
> Normally fixes tag should be in the starting of series. In this series it=
 is at the last.
> How patch#19 can be backported to stable? That is the reason for suggesti=
on.
>=20

The Fixes: tag on patch 19 was added in V4 at your request. It only
documents where the unchecked pm_runtime_get_sync() calls come from,
there is no Cc: stable, and, as explained above, there is no reason to
backport it.

If a new version of the series is needed, I can drop it then if you
want.

