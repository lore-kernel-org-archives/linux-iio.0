Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988192;
	b=gwnGDu7geuDhu9SaP+BXRP0kqH4omDtUb6nrKKroUCha386Ygzmc8Xn/k/NrKQboaY0Q
	 TxvReUpFEjPPqrBZfHKZQ0/mSjyp5iahnbaDIT36ZTZHOZObXj/IzHfOJzO5GQK/rZC0t
	 3m43G/o5RpBX6Ib3C2eTj4F42hfJc98Lj23fSay4QYS/PeNMWpIt7D3k6pn1svwIdOR/z
	 UjCTgqnfvXVaNkuse/hs0cOaYN69hxkgE8j/eeJziS90ucifV8TGs+ktVK1r20y2mDBEF
	 X603FU7cSjI6EkTBdA4TSFVarGHGI4JxHen4iC6l1I854yE6/8c5Hllhmer1WXc24Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988192;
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
	bh=4osY1OBKUNMQtFRbvlo43KgM45Z2vc59dBWISRQhB0w=;
	b=ozmX6tjei3VxrBWyFQdgaoafOdKzj1QKfERmmQVvW1Z/HPrjh1MojonJDsQKJWBU3Uz+
	 BYls74nCslNZK7rN1bQ0bZIKrW/VOSvVxXZ7Cp5qaI/fHCC7ZZ9FxCUa2ozcgH5Gd+o/j
	 GfcThqy1YuedoB6e1sTUvZvMhfls3jhhDfnz0ideNlk8iuCPBrALElXjAMTEKrPHJJKUd
	 s9mgNohfOdnl5RIsKzwSrLBJlwB3IJpX22qkEO8BC12qjvb4XFzTNGkAUuEsD/Vzh9rgD
	 7ZLcC8ppyDAXDQKlp2E7fhy1R1pGmMZ3jyJrrwzD4HgFeY/J2NyogcU9JvjCpP79KQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TVAilUaU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011003.outbound.protection.outlook.com [52.101.125.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015D1606A31A;
	Fri, 11 Dec 2026 11:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TVAilUaU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pNXutjX5O0HZZ6BzyRAcKYeG3dXeZvDbPqfy3hyDDLMTQUn15w1cORWZIrmsGOg6hl2cYoNY18LcRlF/VB8pupsNUn1Tq2Oz3sVtnZGJiipTyJ7zcbkBfJa/AQbDH5CkImQS8QVSlMtXK2LEJFY4Eh4pqWseav0cpk3FFPrKpeY+lWpKVeadKSdAoHwcnYEt0Sd4+Pj4cweAEIhq5e0vW3CjTomF4q45Zv3XnuFXJgszFGm45abulxzfjwtSBqIkYibwrIEnOTerhfpfoca58SjSmSffuQLp2HGPrguUibuHirLB7f6cJUKyjYNHFYHzkQ8fAq0kH7NNfPm8QegoOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4osY1OBKUNMQtFRbvlo43KgM45Z2vc59dBWISRQhB0w=;
 b=c7U+p/wLu5t30WBrhxX4fFF368RWSSEFVQjTKW5iipbvmu6EMbnn7MNk4px6CUc7Lvyg0E+bhQGHx3ZOU4cy05EMtYyaAcjR7PL5DSzi/4QNVRzGPFH0Ln4yozmEmmHEnAFdKAIKIEZlryuYGP5r5BBB1/pLeFoabnHT8IC7pILanAagt4zdRWzF4X7hJWrJ+PiLa6eg0Q6zhIS4zSzmQix9jqhoIjCxoVwDOEAVg5glafRVLk+f43XtCaTwKEBHIA9K791fOv3cJPqkEOCU89KpvqPOfc2ZuXI/O4ampK/lsdDdx+W4qIfL5TlmuwreDGqedzVkEg/pjcbVKFC0mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4osY1OBKUNMQtFRbvlo43KgM45Z2vc59dBWISRQhB0w=;
 b=TVAilUaUjxlIlQzTIaUgrhSiFBNergAm9wa0D3Za5Y47/SU8tLGtCt88c6fHuvdy8GSxu9nHX+kSY+FXYwFT9WWafhW9nE0uT4HE+oWSuzcHcY+H9UB1Hh8wLl2fjvI4ZcLyrUJID2b9xrk2xEcFRywcz9UESEY+QTSqwtWx3sY=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TYWPR01MB9788.jpnprd01.prod.outlook.com (2603:1096:400:224::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Fri, 11 Dec
 2026 11:23:08 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 11:23:08 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>
CC: Biju Das <biju.das.jz@bp.renesas.com>, "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v5 16/16] counter: rz-mtu3-cnt: use
 pm_runtime_resume_and_get()
Thread-Topic: [PATCH v5 16/16] counter: rz-mtu3-cnt: use
 pm_runtime_resume_and_get()
Thread-Index: AQHdh9UNy7nXv0ude0WJV+2HJrO+Z7dWwl6AgADwOtA=
Date: Fri, 11 Dec 2026 11:23:08 +0000
Message-ID:
 <OS3PR01MB866755617C4C6643A7B4179F85532@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-17-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261210205708.289052-1-wbg@kernel.org>
In-Reply-To: <20261210205708.289052-1-wbg@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TYWPR01MB9788:EE_
x-ms-office365-filtering-correlation-id: 8f6f7c8b-a68c-4ea7-f33b-08df57792213
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|38070700021|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 mrBgEyDiCoD9OkUTAhhPn1Irt6jh+x9PDwFbcykNch0dxbMIiPXItfybYq3Q201cIwIO1B05/scC0BlRHTvAsPhh5cZq1AazXSHoXfSeCMX21oeZymYYMEqyhqYwK2QSwUAMDSHPW/dcSacJv/+lU8L2lwUww3o02tL39gIFy3p4vQIJGSuGKprmyO6b2wd0oaRDpiidcxQibDI/gLtQmDDYD9nneDhVLdXf2Gfj4s6vwP8ykWl9DhFhTAczjeTI5JwNyPft1uut2iw21o4Tm35Q4fmyAz/dJTjXMDIE04/tEBJAZQTG9mrKNQ9v5nqGPcwtGIkYvHL6DwRUcfB/PbJ6gix4Pz8J0fMGNvi5gSguxjKjVvl3UFmB6sPCsG5khfMVxgU0AlJRddoYnHsdkPu/Wd9wL6kmYVp4/U4McdIpDg1hKWVNrjHacBKbyMJi0UoSPq43c3dyLhSpMPkuiGUi3p5r/zhek3TIMyCjP+izyNqRb+WMNmi1OBg9e9B0nU05lkMKLkKTf6MwDnW9P2gOC9FipejQXxph2rUMNK/JUE3rrtdiDlHLhEboRQuOTP0OBlJFAOD3/DezaIa30HeXc/P7YrEov85BJiuK9O2SEzWysgcKaTCdcCJrrnV7W05/B7MT+SL+gOz4Fpl0N+Ifia3YSr1uua3R3IYu2XtLvYFjXbKjBeJx55sKfXjx5yLpZl9G1edrCTwCt90uTlbq7kRpnsK7eBwKz1LlGLA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?WoqLTWmF9Y8KqGIRbnaYWFBZg3ofOejDjxxfAxkEIBq7IQqYK3N0GIpNhXeY?=
 =?us-ascii?Q?9dtXmH3EaZSzZMBORNFImHtsZNOyHKrRaIDzobzHMA15AZgNA+zx1aqMG8Fp?=
 =?us-ascii?Q?SxCcD4rcK1qkVS8zUqAwILxGvCSlNOjrUrBb3TsadsT+r270ASJDlqYV+zDf?=
 =?us-ascii?Q?Cs5mQrM3tCTW0BXCOTPx8Ewybwo0P8yBJaRBVZoMbLsJAu+2/e06Y9anh/Ri?=
 =?us-ascii?Q?KqkRPSjGqqtMjnkLImldEQoXbHsPi2XuAoJ0cMpW80BViHO8fYD6cWDSWhHX?=
 =?us-ascii?Q?YPV7jxPed6uF9IioCpQ4Lnlhe6qQBSInnNJaIKWOPX7KyG0LelQFMIo66RpK?=
 =?us-ascii?Q?38GUgoDSC5xV6aE+IRR5Qzk5hxhi1j/s1Q5T54U5HFBK68boenDdsHbXGCvY?=
 =?us-ascii?Q?aHK9Uo2R2SzLOMYMDILBBj2vHKeGhclS/z6TzSLcOvUHwtpNBw7NB90UYb7E?=
 =?us-ascii?Q?zj1aGjimUW8OLi3mH8jPqv5So3qb6R8TjrqqZBvFdkAxiZA0x2wfJyVCyi0j?=
 =?us-ascii?Q?NmrC1p108cxNNiAgQ6vbPMxHq8KG9PgUll5X9yOvZW/21KE3YTiC4dfe+7gu?=
 =?us-ascii?Q?nk8odRLJd+ukqeRWWDhQ7BcChhioUP5oIvAN8cQBFTtgQQX3Q4NBEQCCTvTS?=
 =?us-ascii?Q?OTt0ObwNY5qXbN8UyFY5LY/1kAJtK4TWOQ2KGLRuoLL955RPso8Ya9HNbTq+?=
 =?us-ascii?Q?cvPXu50o30r7SI42uL//udmLw+9beJ0asKmvNnNqpbPnbqh3s8433kNUTqKN?=
 =?us-ascii?Q?b81ts8kHsrxmuSpcp85ETNCIm+0Gnlv7zVOhT/o2hRg88shOXHx++hPbD1EM?=
 =?us-ascii?Q?V/xNtEBkzEkn+WEkWCS7fJ8CYz0Ns7TCLqh78WkngOtdXGGFI6ZMz/NUadCy?=
 =?us-ascii?Q?qx9BHBDQkbBn4Ry4ZosTe43krKBYtm/ZGFGGq5LsWL5WaoZH1L4WQiw29TrJ?=
 =?us-ascii?Q?w1XNTMukEg93JsMlTTV1PSQQyxKy+Pyz2LCO7CpuSOVx1I6h6a1Dv5jLTK7u?=
 =?us-ascii?Q?exPZkU1vxYyE/OTICp0i3pxOvf0RJDDMTaBSWgZTH1fVvkZBOunBv++Ar7l8?=
 =?us-ascii?Q?0PqU4py03S3mAjFvOQ7FUHjBQBok54lRsaWKeCZYmxvoUsBfHCcACjZ/JKI7?=
 =?us-ascii?Q?knh5dRKk7LEI4+l80Scs0Hqaw95qe5r3eNM17YPdZSjG4TipK413GaDYgd4I?=
 =?us-ascii?Q?QcVI/bcDjvemgdBvmS8WgJ9P1CO6gqXWcEorg1KXRmo9bapbGPJhZjU3tP8h?=
 =?us-ascii?Q?6KNhqt/x1KUu+L00D7X6ppAE1ItNAIeiNyBMqVsz+DWCfreVR7p/xBLdUGJx?=
 =?us-ascii?Q?60tN3yW0B4GAkXtSHZAXRsQ0at3S1mE/Xm/S/mq8Le7m01djj6d020PL/4MG?=
 =?us-ascii?Q?7RDV1htOig/pY9M+owjYLFfRwc2bwT9IE8SQhRx5SX/SiMxvelrIKKgpAv5U?=
 =?us-ascii?Q?2mJ6RbjwveFun0f06b56MKbq+ZYTecftDzSyw9W01bNYs4Qgc8suO+zOUZZ5?=
 =?us-ascii?Q?OymsE2Ft5Mc13kcOFS2ozVAp9R/GOSwWVT6K6wbMHPZwpX8xFSmEGGqg/MUY?=
 =?us-ascii?Q?JVG2WfRmryH+9wdx/aPbiILIfhZaTrtrai9G7PRfeoqIwn67PT6tipdcAega?=
 =?us-ascii?Q?54c8DwFpC6hwdz/vBQQtf2LiHdiN1sv8R1pxZa7AEhJ4ZR2fgDxqVN0se69I?=
 =?us-ascii?Q?vVhCi4/1O6zVHJvKuPzLmEqUjVLVhvR0hkxu/J06xyJhsjFtm4+uEfgv3GXk?=
 =?us-ascii?Q?SRbgpAzdFw7Rt4XFe3WMuwj9lGY38HZ0a2Ez6TjtSX1QwKDyjtBx?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f6f7c8b-a68c-4ea7-f33b-08df57792213
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:23:08.3876
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qkdn4SUWbVsRsfwNiMep6t65DDQBaw/Mz2qNMDlqvfcH7nlSCXUSXfrousgyJA77pHPxGOpQhln0oMe4RJzy8o8a0pFemAGaFidjOhgTzVFfodkjFsggCreo+yz7R9Wd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9788

> From: William Breathitt Gray <wbg@kernel.org>
> Sent: Thursday, December 10, 2026 10:57 PM
>=20
> On Wed, Dec 09, 2026 at 01:59:39PM +0200, Cosmin Tanislav wrote:
> > pm_runtime_get_sync() may increment the runtime PM usage count even if
> > the resume fails, which requires an explicit pm_runtime_put_noidle() to
> > balance it.
> >
> > This driver ignores the return value of pm_runtime_get_sync(), risking
> > accessing device registers even if resume failed.
> >
> > Replace it with pm_runtime_resume_and_get() and handle errors properly.
> >
> > Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver"=
)
> > Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > ---
> >
> > V5:
> >  * no changes
> >
> > V4:
> >  * add Fixes tag
> >  * collect Reviewed-by from Biju Das
> >
> > V3:
> >  * no changes
> >
> > V2:
> >  * no changes
> >
> >  drivers/counter/rz-mtu3-cnt.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cn=
t.c
> > index 08bc463c2d7d..58ccb448bc28 100644
> > --- a/drivers/counter/rz-mtu3-cnt.c
> > +++ b/drivers/counter/rz-mtu3-cnt.c
> > @@ -445,7 +445,10 @@ static int rz_mtu3_count_enable_write(struct count=
er_device *counter,
> >  		return 0;
> >
> >  	if (enable) {
> > -		pm_runtime_get_sync(counter->parent);
> > +		ret =3D pm_runtime_resume_and_get(counter->parent);
> > +		if (ret)
> > +			return ret;
> > +
> >  		ret =3D rz_mtu3_initialize_counter(counter, count->id);
> >  		if (ret < 0) {
> >  			pm_runtime_put(counter->parent);
> > --
> > 2.56.1
>=20
> Does this fix depend on one of the other patches, or can it be picked up
> independent of this patchset?
>=20

Hi William.

It depends on the earlier caching patches, which remove the other
pm_runtime_get_sync() calls. Picked alone, it would be incomplete.

Either way we're preparing V6, so please don't spend time reviewing V5.

