Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796209730;
	b=hbBAKYNX27DopW3NGg3pT+HF9WCj2HQhYQxi+9zud4pr0x55ibf2u75gqZ6Dw7RtFvGz
	 0FqV8X/t2EgIvt0X4esRHs5AHGX+QhSpEOPf6fZRI1lPvR6zPtAKxgEt9xw+cYK/rXgbH
	 aFXUgwKfM1ed7algypiK5jTWKXaShFHbNXa/wDnwHKkgM5ALoJSIqBxKFnNV/Cj+/2HPd
	 DCrvuF7dk5DAzXgX8l62BWNQxW8Yxkc+6r//W3d9EBTkYRyjf7oEt21jF85Rf2rNazapL
	 bXiXcvBMcNJm57eSys0PpW9HByBAvOu7KdXOIpF+Ht+3xIYm3ukydAFqup7sCJSBrWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209730;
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
	bh=Nd9/2os9rEbX+LsRjO1gM5kYkn/dXt5sJfN0aKkph70=;
	b=ujZgf7LmO1StwOxs70/gs4MPEbR/5GSPO8szcBMTtBwOJEpCX0OpDK+8+E9xVDrm3Im+
	 ZLyRIOyyM24D7r2J1p/tthsDYLmnU1mS+jgZyoDK+Z5cdPF7tAmjaN6kipB3y0Zh3r5UW
	 McyrElW2e2eKC8J9G4hxedd06wdL7Okz/toh7UbrgwwX1sZoSxDkseH1oT8chcE0+Yorl
	 MwlK+dgi/JPRBfmnP43ZeIxcXIZKZYHZ8Kz7aj9FYbHNjhI254smelhSmkSRRxNzG+mLa
	 kOGw4lVGwItKe0qCnrtL/eTujRP59Q3hq9HDAHfygls1M6ddO4ULs6mYBPSb+5/pY9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SeaM41bR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.19
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010019.outbound.protection.outlook.com [52.101.228.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F79606A323;
	Wed,  2 Dec 2026 11:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F79606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SeaM41bR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O+6Ddda4hdNim+osh78jSq55istXf7E0BPo+ISFCE+UUpYrXG+FvbLqaPqCI2nG8LGy4fDGBYyvogsQSG8To4nlmgzvLn/cshiLBA5UyAJhAm/Ej8GGBVW38Col5v8EqIP4+7WrffvNAqeSAvJVE1FVJgqAy9a7Bi9MBqnDSEfWJK1+Z+YrmYV2yUWYwCK/EwzCV8T30ALaxs5xOLM99zDpYpa2PIeU7ZXyD6ThHg9lrzCmAgGDPMvCd803IXSeaFG9jcuazSU6Xp4kBhng3jOj5PvUWVaMXXb5ETsDtPqRJsj56HWjfFxHx41IVmHlenwxpWtgsEsrsug//+XM8Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nd9/2os9rEbX+LsRjO1gM5kYkn/dXt5sJfN0aKkph70=;
 b=ZPguLjfndhznH2dn1tWKeWuYVjzktdjK0PbMnChq4wq9ul/tUIeYsywRaSmhpCtd5u3rbAueY2bretOiwZUmdi6U8uwzsQ1dlA2ArPe1tpPxzLTr7ECI6tw8a084sjTsYVUoI1bTp20SG8Th2WFuJIxGtt8TsCLmNkTFwGbsy39SVuYaej2HInqAQYLS9jBt6BOWiJkmkgDTxoYBOz+fmG7rf/RikyeJP0GmXdUHcuZL8O5NqDxaoEGOjyVUwYjHE5r7Pj3BTBfVAoY/ajma+xOkyLVVjVCX8nhWjaBRoYOTSnML4eqmCeMcvpxgNa+Y0tsSyaFG4n8NejVnSQw24w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nd9/2os9rEbX+LsRjO1gM5kYkn/dXt5sJfN0aKkph70=;
 b=SeaM41bRTAKUlECQlPorYBrS1CBuGEF/6c3pKoPkohygQ1jox1oS/tIBw8sqldldUPFFgYjgpWI/qsKB1kr2CLvZu6Ufh3AH5hVfJGTZRsrKaKCCEE7a/LU4+x2hOgqgc4JaXAMQaOxmxqa+ctrt2N6McSF9N0SHgMtrC/KZy0g=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TYCPR01MB6964.jpnprd01.prod.outlook.com (2603:1096:400:bb::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:08:46 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 11:08:35 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: Biju Das <biju.das.jz@bp.renesas.com>, William Breathitt Gray
	<wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprecate
 cascade_counts_enable
Thread-Topic: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter:
 deprecate cascade_counts_enable
Thread-Index: AQHdgd/6Q4XSQDAM/kWKP4ssm/jYuLdJh+EAgAAOiJA=
Date: Wed, 2 Dec 2026 11:08:35 +0000
Message-ID:
 <OS3PR01MB8667B78A4C14F71E7D21B210854C2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-14-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB6603697AF7B16C14B139A122864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TYYPR01MB6603697AF7B16C14B139A122864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TYCPR01MB6964:EE_
x-ms-office365-filtering-correlation-id: 48233263-729b-4062-0899-08df50649bf3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info:
 aVl9hruYv3nDaPN9f+b+gUaGnk1IPWy4LZki6NeGOx5PhoQHK/nogXWJHfjsvBLD/H3sSfedMShEhw/nppYoDuUddCLRJQ3S2Ky5T3VgRhQqXqDBhJG+lUDmkgGg+5bpIPyBsRbQnAPlk+lBtEnzhJkwEeLEaWPu3XUTtZqJv/QJWiHgDwTyWSPEuUpsttogpeX7vYc5DbZHQjWeb2PAOcm8wRVeKG6kZIE9mM9L9PNCN8AIYc15OnjX2OTpZP/CPGaiCE6vm5xspdKOgjpvcX6x0cGMseqZnSAaz/6ilWsH8+KtG9i3a9S9jtBOCk4cslP9feFqwfjJKRkohdTHgiBRdiN9BoEPkOcXBzi/lGRjgbxpR+vuroqrXTZNwkU/GLuVGdzL/K8ie+1Ypg3j0+vlatl/Iw0zTNwymKnnopizgXO8AFHPbgMsftaShZ5dn0DfqGmxRfyVzx27iXNkr9v/ntpyFCRNxu1VtB6bsQ3vnapTEoJQ+53nwk93p0N3Q+gMMVinPwwGVHBCyE4z6PGkCYlU/n3286G3WQ0YdK4b82pmC0mPDWSDY51x9s9bszg4ptszDf/EMtpj/EwiwO2qJQWzsudUc0h6+ujYr0AlD9jc5Ba10O0EnR6ir7Xfy0nFxsLf5CqH+gRUANkKfgY5MivHymSny87w4c8tkUgnd7JIVnrZwIsZs/4nOL9tsriPKQo+NEKJYm8uyQWc8DujIY3L+49+a3v7yC3CKow=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+9Y/HwMkgNYXgk4MpnfsogQJiFIkMsKbxXFWetIMx4z2L7zMUw1kpPTG8Z?=
 =?iso-8859-1?Q?uYTUqfzKfPlwdatpJKP5ULxaL0BJJxNHn9SjDzwxbTjsZWNxqDAOkPhvHY?=
 =?iso-8859-1?Q?De0bZ9BmhfbEPG2H5qb2X00WHi7bZ9jugCeIcJDd4n4OYjGgRHFSrp+a9z?=
 =?iso-8859-1?Q?qQJjGDXFYVRv4BoOoHA9EH88nPlOyEzT6DhVs8sQsfzz+iIHt3yb/hpH+I?=
 =?iso-8859-1?Q?5Rl1SAjWem97AQ2m+JRwYD7nQ42/ruePl+5HHVmBCZqPMPwioiNRgcFLtz?=
 =?iso-8859-1?Q?3Dvw3BM1ITtE/EmIc4HDVzxcnp4mJabCmQjyZrqUkqg03ShcfD14Ne/664?=
 =?iso-8859-1?Q?bmyJ0mVjfY1rZ47WX4FYaTTiXgelMoXFMFHexrVZAshT+f1Pr2bk4Y/WgK?=
 =?iso-8859-1?Q?OQKclbQLr15K0A3419hExOjrkWBki0YBQayhV4J2CipdkjoBHaM1iIB15P?=
 =?iso-8859-1?Q?wfKzm90q0HMIGTjJzSkMV7OMpFz6dgLWgudo0Qh3HzxfMBGSapiJ+QjT7t?=
 =?iso-8859-1?Q?vCgpYYlTEmZ+/qvJIYc4fqRO0hb32H2kXJfHiJQgm2SJdbR5UlVYlM4e1a?=
 =?iso-8859-1?Q?6TpyWNaqZzek9+Uz8oAxqvypXnPe9bHRUnwQFvYfFgsKATB/F+MfXcvz8p?=
 =?iso-8859-1?Q?BriIwugTHjwh7hjHoqEi5T2UIQScbLsljLNzOLTk00NFtGxgG/NS1ApkNA?=
 =?iso-8859-1?Q?9qOKjs93GsWs23/hnciO5trw0iJUQi5GR7IQCqAs4pvbdrsVeK12zq3T12?=
 =?iso-8859-1?Q?HFUTqPRLljDGmWXxVxuUTuwU4r8Byy22hK+lFDi1WBbu0m5dtoiI3nSf+5?=
 =?iso-8859-1?Q?kpRfsA2U/KYBDbjxAfP6lOeetGf3eIHsGtdxkUi3N/iRxs8Nillog8abYj?=
 =?iso-8859-1?Q?AbCiFlpxAtqhE93wImkIDqAvt8YPQRO8YfcYLnBdp3PWIdS/1pwIGoYe+c?=
 =?iso-8859-1?Q?CjNltwD6Ciyz+RjBXRUbyBTjHqov9np8Oq6VMaZe0FYG47Lauip242rGeJ?=
 =?iso-8859-1?Q?Hy+GNo0RfLb92xDp+Zn30Uur9a2F22RT+HD/6k2TbC7xJ/BiwWxR9sqS32?=
 =?iso-8859-1?Q?ucnVIzJheM5DbppibVFiFb+cRkT3y1spRYPZCSMjiJiArXaGKeYkNx3cU+?=
 =?iso-8859-1?Q?BtP+++Rw/S5RRt8gKuYSZBvvFlB1ueCSFLiPO3BLlStQJD//Nfyy/mvyUV?=
 =?iso-8859-1?Q?QXHopkjFUrLhiydiQWxzAc7jieChWsxkIZbDQYxMIjN1DY5YIQxk7N2JGd?=
 =?iso-8859-1?Q?zbQbHHL7wnH57LAJ3qCCe5fwFyyh9LqZtLiO6Sf8uvcot7YqoK4KGlAXz0?=
 =?iso-8859-1?Q?R4V3/t3XQj3u8xoLRUsSygyzgazTeO3GjkIstbG2vuXhbK00K2F2uIGp64?=
 =?iso-8859-1?Q?1MM75lTCfpHapqf+LhQxi8ptqF6Gl0kxVyKWxzu03NN5v0w6oZCZQBDiN0?=
 =?iso-8859-1?Q?lcaJKWOZ7OABxhbGkzEaeW/aJWYsoos9AS06NQJLYTokBxBMwVmWQGtSTX?=
 =?iso-8859-1?Q?zd01WW3gDDW7kAbUawgNgqRRSDhWkTGVOa+rAx3WBwm9u5MexSmToIqUeu?=
 =?iso-8859-1?Q?ycDQjYrKpEecz/HG+csplNKx3MNXP7SGKRIsJ03lEAcTCmpr8fc3EPC+Zb?=
 =?iso-8859-1?Q?su3BqH+casaAwCp+lg8e4NNPSsHwWAktpQ1KPslEFctAdJMc/JIjPUYYdq?=
 =?iso-8859-1?Q?h9C5oqG0y1dTZ26ImLc9xhhl1WGAxFZbiG18KFMKGFyxvBNMT34bEPCp+i?=
 =?iso-8859-1?Q?o1/mmc/wRKkbT95Ep983UVxGTgr5j5kvp04LnRye0QBhl5nrqLvXMMusHM?=
 =?iso-8859-1?Q?EGQulXEq9FwpxmTYxgmBQZo+MUerMeHt/SqD8vmTs2/N531uQhKH?=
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
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB8667.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48233263-729b-4062-0899-08df50649bf3
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:08:35.3029
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qgEC6LKcbh7BVRW2yJNnPpLkrOU19f71i0I26RHXKn1dDjMM20OE9zSautc3n/j6Z7wlpcQcrLmIgNUai5mUBCEivLX9RcjhnpWSs4gnMjX8n+VrNsF6IHRImIEax8yC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB6964

> From: Biju Das <biju.das.jz@bp.renesas.com>
> Sent: Wednesday, December 2, 2026 12:14 PM
>=20
> Hi Cosmin,
>=20
> Thanks for the patch.
>=20
> > -----Original Message-----
> > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Sent: 01 December 2026 22:03
> > Subject: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprec=
ate cascade_counts_enable
> >
> > Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver =
now handles count cascading
> > automatically, so writing the attribute has no effect.
> >
> > Mark the attribute as deprecated and document its current behavior.
> >
> > Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > ---
> >
> > V4:
> >  * new patch
> >
> >  Documentation/ABI/testing/sysfs-bus-counter | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentatio=
n/ABI/testing/sysfs-bus-
> counter
> > index 3e7eddd8aff3..d0498f4a2e4b 100644
> > --- a/Documentation/ABI/testing/sysfs-bus-counter
> > +++ b/Documentation/ABI/testing/sysfs-bus-counter
> > @@ -2,7 +2,10 @@ What:		/sys/bus/counter/devices/counterX/cascade_count=
s_enable
> >  KernelVersion:	6.4
> >  Contact:	linux-iio@vger.kernel.org
> >  Description:
> > -		Indicates the cascading of Counts on Counter X.
> > +		This attribute is deprecated and has no effect. Reading it
>=20
> cascade_counts_enable=A0now does nothing.
> Not sure entries like that normally move to Documentation/ABI/obsolete/?
> The driver also stores the written value without ever applying it.
>=20

Based on Documentation/ABI/README:

  obsolete/
	This directory documents interfaces that are still remaining in
	the kernel, but are marked to be removed at some later point in
	time.  The description of the interface will document the reason
	why it is obsolete and when it can be expected to be removed.

obsolete is for interfaces planned for removal. We intend to keep it around
for backwards compatibility.

The driver stores the value to preserve readback behavior for existing
users.

> Cheers,
> Biju
>=20
> > +		returns the last value written. It previously enabled count
> > +		cascading, which the driver now handles automatically. The
> > +		attribute is kept for backwards compatibility.
> >
> >  		Valid attribute values are boolean.
> >
> > --
> > 2.56.1
