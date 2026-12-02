Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796209831;
	b=kNk5/kHkwpaHsvRDy6oZkBBVcTEy54uLnyN123XUUoAhcSHtUCTmXu8JeuCb17fzBi6C
	 9F3BgfDs2ymqNvCyzAA2g25Go2FJq2Y3vt3E+/MQxkb2Ha/UD1NKfrj0qBPIp5LbrF6do
	 bxA8oS5CMfhIedjX5k+OFUSinYSQTQnPosMJA2WQybfZkr9fzi+xwV/8RjZtkjt9GrCDg
	 WQLFNCzisicys6GmjN3VpZBAg57UzV0a6Q7JAaTp1LYmTOykZIkg+B8k3mVnwVvNWM/gG
	 zvIKVHQMZpEIjOkZQR8pcerb5YbXZTT8fspgNWqA8QTPl6vCsKBzqLCPkwjOv5/9nwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209831;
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
	bh=4I7PX2ZoIsOHRV4YDeT40cms1hDlT2z8Bj81XqfWsFc=;
	b=RCpWhRI0mstX4URmEr/262os06KL5v0lOsFZ4FsrqRlNvR7bKwBc3kFKOW6iuusIByCx
	 RmXmJRfEYcIU+SmGmPoAB9ybneVF3+7Z/ysX/Vf+ysHIvgwaLdsOOYTn41Qk9xNu9uJy3
	 SQyKexuCmdPlnbLFERpDZ41cV8Fax33M1w6iaZVXzge6AcIGp9YACnlcpOIl6MUxe+AGQ
	 I37lOzCPkwrlT/DRJBSl1TPS095GZ15YLLmy/B8fizdfokeeTr+Q76Q2MdUTvEbAzcdVj
	 HTPkDl1Gm8UTMXEFHg6DUmxI23H1gGUFlz84V+hB4ljqoTlJ6ryUnmlN3zaeWPfN/sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ONpFRcH6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.48
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010048.outbound.protection.outlook.com [52.101.229.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDF6606A31A;
	Wed,  2 Dec 2026 11:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ONpFRcH6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CONGPNXdBFbTBVg2DpD42ASaWluXtyQdtPD1RqJY1/NOnrYrQh1gqsIsunrGsz+YvaMdKCE1gzJCaY5DvxAJj7IYZ+C8TaLFGlQm0jCYIvAjozP0M8FZttFnLhrFbQC6sWiuPSjEoy/zlQCfAxVL+PWhsE/QH4TH4r2mBsliKDD4a4bWJCenB86SkCMIGBD3oFVxnTlL33Jmytm8KAwBVpEsb1sRZfQ4a0xXXbalDJQ8j1Isr9fAFZ+ll++X0B9nW3RIEJuRnr6pvN9NNNYLiBqnidr8pUxj5YQMPYQDa5z1IGL90r1BNRwKSuXg3atItwGf+/1ofi9zbaKLyPcNNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4I7PX2ZoIsOHRV4YDeT40cms1hDlT2z8Bj81XqfWsFc=;
 b=holSoar51cb6h21QsakHJwNMZU6b1czcJEvh3LfzTkI1qK87UlvcZ6t/4Scx8wlHl5ZahtpJfbRdkkl++4il3/j5Nq+tTMkVbIrA6oS8HeshK2l2KiNpnvvmB5X+JgpQotP1HfADmQogdDyQDElUK3JwXtIvf6rYdkOzzctplpXP/szq2CMaDSekx2pepRCGcb/eqcQrJoJiMvX1Dsw7FeUlLLk56i+ytw13W4YW/LC0acb143jGhPjy2TU0gps1d5/dggIkOEHgL8v6SZ9Ck9xsjh4IdiYBj0KB09JI4K/K5U6KDsYb+tywEbID4gXWbtfk51AFgD3azZNc0oFrTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4I7PX2ZoIsOHRV4YDeT40cms1hDlT2z8Bj81XqfWsFc=;
 b=ONpFRcH6Jt8yyAb7YPMERIsnF9sT70+Y5bItWY07Wu14tMrRPw82+e00Y1MJ0kUizcriz7qrPLf2AWpBI7FEWuJeBk32COMb4cNp5fx3bPTb7y0Ic0AgRlb1BNFRvRRID80HQKVboNZn69ezi+Zbsvgzx0M6JwgoR5dL+JpDCXs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB8357.jpnprd01.prod.outlook.com (2603:1096:400:15f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:10:27 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:10:27 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprecate
 cascade_counts_enable
Thread-Topic: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter:
 deprecate cascade_counts_enable
Thread-Index: AQHdgd/6YB8DqWT/AUGg6FqaGZPavbdJh2RwgAAPzoCAAABQ0A==
Date: Wed, 2 Dec 2026 11:10:27 +0000
Message-ID:
 <TYYPR01MB660355FC8B30E52D9A663BCC864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-14-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB6603697AF7B16C14B139A122864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <OS3PR01MB8667B78A4C14F71E7D21B210854C2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
In-Reply-To:
 <OS3PR01MB8667B78A4C14F71E7D21B210854C2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB8357:EE_
x-ms-office365-filtering-correlation-id: 09e7d94e-8731-438b-5dc8-08df5064deb4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|5023799004|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 BtnHxVJqLOcwWm43vyCpNKH5HN/GctrN9zlUfUD0HujP2gFugVL9J0wwOFCNAr7OKHm5w+oHsabAgrU3283ELgxU/HRlKmzHMPWYCgmUIGpJxvrtUlEqOiRHt8WOG+zLohRfBkLauvpUtX0pVFoNbx+XzfWCcwYtzX2e/+ua82RNE3KDx+aZ6Gm81IA7Z44zUgmtCfKPz0wP4McjUo+PEVGUEGl6ouEvoRh4xiAWcDRsWB8qM51yobGJnW2KpHZG7e8KmhtwMI0/vrez0VoYh2Tw7dP0dBJNG7Xm4qun1ZB9yO7k65fOAgLP5jgXaz7Aak1eX9UqRogQnxXYJ2zyPhdKb43NBkM08qXto/WxCUCXi0dY/+dOUSS3uiCBQQNL3vMp/sTmWBkPmuDHBxemXWX8dHryPO2GGhs26XB8UP5Mb7ZS5/vWWx4sEvUBnRO7MnpyZUsztuH/E9QFnu7aRpt6pwJOpBm4ftL/9tvZWQD3g3PQEaRByARZgJDUYcb6UrywqQhnOdIf/QuRHeb7MNwq5INArHcBrLCFbctoK4+wCH9NhXIMnXgR1OOXUSD8KU7YUmC68VpisnK9lopgC+yOWYqtGWxsAkO/Ea2i1B4oQjeI2qF/by1KguX27yP+O6W5cgWHjCAAWGmrDqO6eJJDAvMiSH1MSfZOszg9Tzq+sgEd0cv6/K1mvlnTrnTckd2l8zknOjKJ9WkG5kntJUmFLR1URrYIdh/BaxnXyA0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?sBf0Tjo9pFTfof9cr2iyO7dN/xaKMkeaMfe39O5s9lBDSe6Dc4HM9rplLj?=
 =?iso-8859-1?Q?IncyxghhWBq3HlpI10Y+0qphq9wt8WwDR3MLVKMVDqDKms4G2ZBvyKUvRb?=
 =?iso-8859-1?Q?YCJH7/SfvFejpAtOmFeOhMOxUNYdWcinMcg1svxTpfWO0QZ6+PtjcoMxcU?=
 =?iso-8859-1?Q?TCNKYYnFpvmrPK1aeoD/VMT7x7BvT+d+0ZVOVBGuq+F8OWkyl36TGvydNL?=
 =?iso-8859-1?Q?Y/IERaS0AvuWzqfvbSy02k+7QVoi07Kc9I8kvbMeKH/0URQykJbMNuhWOU?=
 =?iso-8859-1?Q?ReV4my1bWwas+JTX2UWgzTkim8sqCpOHD6r8l6SWO7rEyjoTCmmCFxSBuy?=
 =?iso-8859-1?Q?jzqXGOsbVwzwAfdbC11Gey1dyartKWBKLMkZaMoRpE0eJLB0/pdlT5qylQ?=
 =?iso-8859-1?Q?DzNrW6irV/30grKWfxZR7wNMrr1mjx+vM7BX2uau5Cy0wcc143f4XubFvc?=
 =?iso-8859-1?Q?QABmeN8aKvNphqs21taNpFPpgIPU2Y08v87YZ1ga2FE+3ln9nrK48xLOSz?=
 =?iso-8859-1?Q?eZY9Tg6kFscCLiDCnqaP4R4/tHS6/Xn+5/lv8g3Cb8ePsL3V4+Lxqig7V4?=
 =?iso-8859-1?Q?b8yovp3q6o32p9SIdtmAstdzMieZ66teYypL4YzrRHbQX4pRin60uojm6k?=
 =?iso-8859-1?Q?5RgXtldFStWFFpjf+NClHCJSxe1LHVFouBTxR6el0d9PUwz338O2juAx6u?=
 =?iso-8859-1?Q?IU2PVq3/dHJDsSQWmBwFJYiC8B4Ig0d6/nT2+C6LNvmvaqk8DzC9TOZAU3?=
 =?iso-8859-1?Q?SLo6e79x9KHK9vxwjjG7D43NP9mHec5dnQMAK+/ePcF/QNk5+HIOj3eT7V?=
 =?iso-8859-1?Q?v8eZ0WHc/9FdXtuQBHTtdWxnM8I35x7C7QiZ6dLbrZQ9Ou9108QnymZ4VL?=
 =?iso-8859-1?Q?oI4FM9xiGAJC73LvpvlacuQSIQFEo3+YfLzwr62CZerPLVGuQBb3bJYDlL?=
 =?iso-8859-1?Q?NdU3K7aXFDtAazfI/skDGe2v9A3hqhGAd+RqeJVv8XM55/M9csBqiQ10Aa?=
 =?iso-8859-1?Q?+urKiFBdoZabhrcFb832jhXRKlLzhPJyv86CQm/D0lfPqdoXi2yalmCpXJ?=
 =?iso-8859-1?Q?tkeSXMQQcosB0yLVbzdwrbd7vZAH/6rLFwEcuv+bZ80kaU7XcKQtBRwf0b?=
 =?iso-8859-1?Q?Cjoqby7wo+4NvJIzUH0G9v0t5TgV9psCnFIHe+mH5XRoEqwCse3q5d+ELk?=
 =?iso-8859-1?Q?tK5iDKbbTEWPe5q8zNkhicYQtvNctpKMUZSuJR4KCmmhBfhtHIrVqtiRNt?=
 =?iso-8859-1?Q?HPw/jU9O+nGOt/+10S4cAHEDroPsXBNzzQlDZGPBYZ34zEGF+rrwBJtJ6x?=
 =?iso-8859-1?Q?2/VJfaIPYJXjV8DEvbGRV6WqbIogqnGzeSivmsuLP9MfxWrXmMLBpSAQEk?=
 =?iso-8859-1?Q?KTn4c1KE9/0ouihK0vvkynCT6ggOjU9eetjjC9V0n4lJaFEbKgUGMmt/QV?=
 =?iso-8859-1?Q?WF2F5bR6pxtP9lnwmeGplKN9hrwzjSgr5qhXAly0vLbJsvb3oF4IrP8guA?=
 =?iso-8859-1?Q?yXGxD3xC5ZjE1lRNQvAs1tz42IxshQxxR3JKE3uXkvdUu37LvWCf6/M4D0?=
 =?iso-8859-1?Q?My9nK5iQXB7HVM8mYyuC2aaDwTGkvs6HvMWriaioGM1b6879QxlLLqztsl?=
 =?iso-8859-1?Q?sB+j+SYlVj0IDcyVJunIu/4XlUrvJl4t3AANRU5pV/Cjh6NDKZeUgnwjpb?=
 =?iso-8859-1?Q?ScEBOKmIPE+B79P1kn9M61/uzH6pm09R2vwmev11XS3wQr6vu2QeAzkEBw?=
 =?iso-8859-1?Q?OlvO7JB6yyIz7LRfghOoHce+mwfhEVVc22t7nZZ4J6LsBKYD4YexP/p+nY?=
 =?iso-8859-1?Q?DTypq/MPKA=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09e7d94e-8731-438b-5dc8-08df5064deb4
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:10:27.2833
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ec5QeA7HW79MWZz1Z5S+FappGGMqaOM4A/BQchm6B2pJSekEgmuPb91JDFu8nEEAcnfok7PxraMeVR/mkIZUiKJs/TPGLGDkW9hOKHrLd/U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8357


Hi Cosmin,

> -----Original Message-----
> From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 02 December 2026 11:09
> Subject: RE: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: depr=
ecate cascade_counts_enable
>=20
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> > Sent: Wednesday, December 2, 2026 12:14 PM
> >
> > Hi Cosmin,
> >
> > Thanks for the patch.
> >
> > > -----Original Message-----
> > > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > > Sent: 01 December 2026 22:03
> > > Subject: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter:
> > > deprecate cascade_counts_enable
> > >
> > > Only the rz-mtu3-cnt driver provides cascade_counts_enable. The
> > > driver now handles count cascading automatically, so writing the attr=
ibute has no effect.
> > >
> > > Mark the attribute as deprecated and document its current behavior.
> > >
> > > Signed-off-by: Cosmin Tanislav
> > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > ---
> > >
> > > V4:
> > >  * new patch
> > >
> > >  Documentation/ABI/testing/sysfs-bus-counter | 5 ++++-
> > >  1 file changed, 4 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-bus-counter
> > > b/Documentation/ABI/testing/sysfs-bus-
> > counter
> > > index 3e7eddd8aff3..d0498f4a2e4b 100644
> > > --- a/Documentation/ABI/testing/sysfs-bus-counter
> > > +++ b/Documentation/ABI/testing/sysfs-bus-counter
> > > @@ -2,7 +2,10 @@ What:		/sys/bus/counter/devices/counterX/cascade_cou=
nts_enable
> > >  KernelVersion:	6.4
> > >  Contact:	linux-iio@vger.kernel.org
> > >  Description:
> > > -		Indicates the cascading of Counts on Counter X.
> > > +		This attribute is deprecated and has no effect. Reading it
> >
> > cascade_counts_enable=A0now does nothing.
> > Not sure entries like that normally move to Documentation/ABI/obsolete/=
?
> > The driver also stores the written value without ever applying it.
> >
>=20
> Based on Documentation/ABI/README:
>=20
>   obsolete/
> 	This directory documents interfaces that are still remaining in
> 	the kernel, but are marked to be removed at some later point in
> 	time.  The description of the interface will document the reason
> 	why it is obsolete and when it can be expected to be removed.
>=20
> obsolete is for interfaces planned for removal. We intend to keep it arou=
nd for backwards
> compatibility.
>=20
> The driver stores the value to preserve readback behavior for existing us=
ers.

After 3-4 kernel cycles we can remove it, if it is of no use.

Cheers,
Biju
