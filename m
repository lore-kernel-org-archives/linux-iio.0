Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823287;
	b=q3SBdtHOWe5DM6q5xOyJJMqhh1ZrTBIGx+9TqPNBkxp7YvqM+LPh4Ds0iv/PvGRV3kXV
	 oIttDadWmC9Rk9N4MHb9WS2a+etSNSVt//MxOzrZ2BWz3084yYjrcEv5qzk1xTRbW8xvv
	 x18Q68NYJubOVO+pjQs+19bsnT/toklSDhLbWcYxoQa7BHNKnVxRzSjkoFS9RqyPI+VCg
	 eK18YLbhkcUIdTEuoHWdbVhzdttSFmZQ3imTMLoxTMDkA+6wD9rTnJc8qhYOxpJfiNVsC
	 +tL/HJrEe5AbgTFXJv3kCVTTVIollu908A3Tky4k7XqSCg1MA8l58lVATTf1Mb6Pcwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823287;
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
	bh=rwryL0N9RDGfBelqyYlaFIM4E6N/e9tKoS3olGAn5rw=;
	b=jF3jkK5wF4AiLTy23dTXGwVYqHwrcg9+7S6coBaw6EIopSf8YAIqe9N4zgD/E+q2pIRs
	 X064dKYAO0p/pKF/edmCYJ1vzdqRNup5Zp8uNhpZ4wYSYmwfqobovZZ9IJy7HvxH1tf3K
	 DSIfwnqiuAZJ8FqargxYsklHFhIRT1CIyldTdZ4P/om1TnvkmttjYTP3S1DR6s44sLItU
	 fn4Oc5A0RnvFUhb55qqH6NSuNe8b0r4OfFk+kfVYkq3X0q2Grvpu+TkHO46c+kSPb5QgV
	 QpsMnYN4syzs5kNJD2aBDgFsfKF4WWaC8W4hJyn4xFm9pjpaT/9G3FituAX9rB1Jlrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gOQvamEa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.18
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011018.outbound.protection.outlook.com [40.107.74.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B4C606A31D;
	Wed,  9 Dec 2026 13:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gOQvamEa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVVjJAMABdqndHrWACC1FGZf8zbDZUVA199W7q5dy3clDq37aG0HGoCjQz7C+FtvpCU7VsYupKj+y9a2JUdFQC4Wb/3JkaLGJYkJ4HSGoDZbGOXMUVSrDctWjiNq1VP3EsZWQz2Tlju9EK6guuj2JUxw5CEg+Af4kplnywzqbdHk7oqoTOLypF/6mFkF4jobNufvMK00FQR4n0SqRI9XdOjhXK7IiFtGRiYAe80kT4SiYY2ZK+CPAddyL/xsjnBSzz2LeeAt1sas0CiR2cAKK9j34pGQ5iRRVcxtImmW2gJ1vZet8JAFQj6hD5RYiwDhMBVEtkwrBplTWntp6fbSwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rwryL0N9RDGfBelqyYlaFIM4E6N/e9tKoS3olGAn5rw=;
 b=e1AJ6QJdESHA2Fs0A/Pqb0mEws5GQvUW6lDxSyXa/PBr7xOB/q7sjrqfbIrzir7G18zD+xNVWKszXf+6FvNSjKRuWO2WxDRG5nwZeQsIbjihQXLr5TmzrClhEJ934oMmTf7pkj72tfsN/DRXr+jZt1X0zqbB/3lq9sbZmTT2X50333TwucBiXxe5Wk76poewlUd3QsHqZwX+LX9rpl/YKuud88P9j94ogAXVhWWAGMOrVg4QMK6bwY1A84lMEaLf+7y4KoFJdulA8m+4/DAMZjYlacVkWVEt6x+Pv/Y+AmZmOtLcHYTUq0Qc6A0OtMyP766eYrA0RWVa6DoLVo7ApA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rwryL0N9RDGfBelqyYlaFIM4E6N/e9tKoS3olGAn5rw=;
 b=gOQvamEa5GOf7AXZrt/OOmgNwyrE/tos7EZKMU/U0EuVj9qMndRphomOi17LgnxLqCtjMCAwLTwEM+qqzUCjNGy1GNKu0Pu8H4cbtarMf+pWPu8iwKW7TzxYcAQU/P8XQJ7Ac3f664FSxiBgwNXxOctV4PBnyJbvN4W6En1e1aY=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:34:45 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:34:45 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 08/16] counter: rz-mtu3-cnt: cache ceiling values
Thread-Topic: [PATCH v5 08/16] counter: rz-mtu3-cnt: cache ceiling values
Thread-Index: AQHdh9UAjyplMPOc/UmWW/e6hUz1+bdUtFuQ
Date: Wed, 9 Dec 2026 13:34:45 +0000
Message-ID:
 <TYYPR01MB66039AD59A13F658659B1A0886552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-9-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261209115939.3587933-9-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: b3650539-afc1-4e31-1fde-08df55f9300d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 X3TDAnl2G0LJblKg97Za+ViDYunKApYMc5r7RXCoD6DSpd+/3wmRElcNVC0P1l5lEijTjQdDT8oURvM8MMiPdkPCDtTAggFBAn9oQZiYwDVDae8t5V6z4xXwNwrTlK7C48Eqcu0BeVMTyA1e6BjYMRkgSBGYuzK4lKtQl7ukpqLCsUPHRcVSZpI6RK7ZSxTjUhRAwVs//uehBaYppEZ/l3y5xgFPUCRXXNfvotY5u2ceyZfD2RvVDO+9x8knfWNgWZs1cmX4T76xRC6kwiMoPFY17iU4WKo4Xuy/FBlf5HKdetBMpv5izj4sqzuces2x5JZEOti9n+br4AzdRX0+yAUou1gMM50fbrBoJGUWb6hZuoIQNG44kSDJNm5KI5bTwA3kvVZvncUEWG+2vR+OiJAcx4sV9A4iBa7zxVPkzq5DDUQEtVPORxlS3Jm9XLXQ/40nVDRDcj1y0nQocNVkJiNuevlzK3R8q2eWs7YmpBTEWL2WxMM1DyI3Bf06TXcPzzUgBxWuPtmu0zWSCuTA5aZgEjC02VVIs5xl2h5VIoku0JdGPseY7Pjo+LTGw6NJ7LvGBmqQbgkmqW+x14Qbs0lmKIWyjAd9RMO4GHE5VX9O57A+kVyTw2VcO0w1MzEVIxzhFrpSiTFnUGiqNrrPxP8VYf/QzuIgw1NiXIH3lrSKRwAZkbg6+jQEUeURKOdJB+LlgNFym+9Rk1k/3wOZtNuIO06Rz+kpcFpGM5A8Ut4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mStZd/qFR7dlXhiDjTYFf756HKOlgc8XcZBNmbL5PazfdOf+JIOClsaOcL9z?=
 =?us-ascii?Q?GDH/bQ2EZJbqecseEYg83hqydrcCOwDg4pTXooq/FVCAxngYA2XLncCefVyf?=
 =?us-ascii?Q?6jlhPz1dfQGheCzv6isErTD8PFzoL4YpkyQboN1xC+uWbVyjmFRiUDEi8r2r?=
 =?us-ascii?Q?fdXwHQPi3PpSo1ztYyyoMFrDG48ngWAq0IWLDaY+4MxFzZBiSlb84kOkprUE?=
 =?us-ascii?Q?mORff80m4ZwqslGstS6yMGra3AgBSKsRkap+59+iiRNFwtCMswZ+kuEp3y/i?=
 =?us-ascii?Q?LY0AdJZCrNTZSxBBTQyGULIGvw/+auMRcgMjM3XOugmnUWPbtyLcARyPige8?=
 =?us-ascii?Q?Cf/T6dH0DswoEm1p5AV1O30TRF2anxv7yzQlRKaa06f4k16XHzIGR+dA+OUP?=
 =?us-ascii?Q?rmavuzEPoktzBCgCmlmScgFfdYzK7LuvlSu1DxEKbcVxQvJuoVbsv/26MC7y?=
 =?us-ascii?Q?q93gCBcPtJOUxkJncRHbWQS7N9Gv1yw9+zkJPSJiStu77C6JPM8rI/6M12Hq?=
 =?us-ascii?Q?FCIEz9CJhT/am8VbSH/lYCcuhdyAB4fMqr2NOyyvf9DtjxYoDXNiVUMSkjU1?=
 =?us-ascii?Q?pZIKHYe/6gejMzy4h+b3k8wsJAyGi7v+FUrf86RMNgMm7fhXTjZudDth8fr/?=
 =?us-ascii?Q?8Pwzl/IngPuhzcFSstjZ/+oukpX1Nw07Vk6HIupGs1n9kkD154LyhmatmfkG?=
 =?us-ascii?Q?+k5zrpB9ZyVyhzvLkjD2W07RZXk+XoGr0TCgc3OOa2zl/brVME8eovitIF+/?=
 =?us-ascii?Q?mumInomC0W0BUq18Z5ib6NkZ36nCsg98hUvjmsLKUtGoQSHk2AYv3FfEEeyg?=
 =?us-ascii?Q?/zZ1q3bxAtL+Sh6fPIz0mXxqa/31Up1iVNUEkCGgFgb6H/EeGMqFSC1wAbvk?=
 =?us-ascii?Q?uQZA1JGwb8+jnee59HBblgjIebJvaxV8EEyxu6jf8N4vEjsSXNrsgGiRh0qY?=
 =?us-ascii?Q?117YE1TY41LVB6JKH+kAQrUhqGD+gSQGRFJn3lGR5jIf9jyyGKNt4Tf3UOD9?=
 =?us-ascii?Q?5JIYiyPPZEqcTAJbOiTpEQKr7TAnW+7BdUyoCrsy7OuwT5W2ntfrxyMngjjZ?=
 =?us-ascii?Q?SyIEh8aFqJZkLqsaRHlewlyO0xUWbM9FAhZ/g7YEAetrfflymxc7As0bBurA?=
 =?us-ascii?Q?EaUZulAhByebCZbUbyzeSeBwd1N0Ovhq8ERYkbqolccpSS5UpRtsxxNLluVc?=
 =?us-ascii?Q?0hUqe0YRnMGzZ21vlp4h0fwfSVROcjN43UzVngs7lSVSifJGgECq3qJ0CoNX?=
 =?us-ascii?Q?Cq2ejCxtgblC3mEXJ3jMUr0bSKg0Pz9iokRV4lQ7cpfjmWsppPpR39FiS5Od?=
 =?us-ascii?Q?fBxJPRFqegP6QRqOEIMCxwl98/e+3r68dX6cQ4oRF37FZDBYACMstGZdkwQh?=
 =?us-ascii?Q?w4EUjdq7e/Pd3ObZtyI7DzMSbVwnuLDgv7r6z+8ZIT7eta4YLhOjAxmMGS2Q?=
 =?us-ascii?Q?zN/+0QBDrSSy57IlzxkrGqLj39cIvybfKSkL7AQBSEqDyQsurmGu4qSfAVTJ?=
 =?us-ascii?Q?1htOh4zlEgf7/wP99HuGufzf9mxHdUCrIjC/jGBkcmAOdzzcxKGVmofxhSA4?=
 =?us-ascii?Q?6QfPRSlLgqMpZSxLVvdcx8RkKt97VB48XNdNwtEPz4+9zdCbPEyA0ljkX56u?=
 =?us-ascii?Q?xSkc5qnJz0zdmRGntQKu28+Kp15yIX99WS+tuQI/oSivK295kpLslr+mrv3S?=
 =?us-ascii?Q?R6OXYBq9rbZ4YhWxWq1EJGg3xOaEghVvrbCDjK4lRb337Nri/9pyDhNbvjri?=
 =?us-ascii?Q?h7slPPb2BA=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b3650539-afc1-4e31-1fde-08df55f9300d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:34:45.0916
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jo4VASrVOUeZFPD+B0q4fynowWL4jy8O0JBgf/7ROfYSg8rKEtEM+gtK6r35qZ7KLF48JSELjEzdKI2846eayfhQPeDEHuO0VC9fAPC1lH4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 08/16] counter: rz-mtu3-cnt: cache ceiling values
>=20
> If an MTU3 channel is used in phase counting mode, and then in PWM mode, =
when returning to counting
> mode the ceiling value is lost because PWM mode clobbers the TGRA registe=
rs used to store the ceiling
> values.
>=20
> Restore the ceiling value in the count initialization functions for both =
16-bit and 32-bit channels.
>=20
> To avoid writing the ceiling register when the count is disabled, and to =
prepare for the removal of
> the rz_mtu3_lock_if_counter_is_valid()
> function which is susceptible to TOCTOU races because of the ch->is_busy =
check, only write ceiling if
> the count is enabled.
>=20
> Since runtime PM is ensured to be resumed if the count is enabled, drop t=
he pm_runtime_get_sync() and
> pm_runtime_put() when writing the ceiling.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju

> ---
>=20
> V5:
>  * no changes
>=20
> V4:
>  * no changes
>=20
> V3:
>  * no changes
>=20
> V2:
>  * no changes
>=20
>  drivers/counter/rz-mtu3-cnt.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> ab327ef41dd0..2af39f9295b7 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -146,6 +146,17 @@ static int rz_mtu3_lock_if_count_is_enabled(struct r=
z_mtu3_channel *const ch,
>  	return 0;
>  }
>=20
> +static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id=
,
> +				u64 ceiling)
> +{
> +	if (id =3D=3D RZ_MTU3_32_BIT_CH)
> +		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
> +	else
> +		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
> +
> +	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA); }
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  { @@ -352,15 +363,9 @@ =
static int
> rz_mtu3_count_ceiling_write(struct counter_device *counter,
>  		return -EINVAL;
>  	}
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	if (count->id =3D=3D RZ_MTU3_32_BIT_CH)
> -		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
> -	else
> -		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
> -
> -	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
> +	if (priv->count_is_enabled[count->id])
> +		rz_mtu3_set_ceiling(ch, count->id, ceiling);
>  	priv->ceiling[count->id] =3D ceiling;
> -	pm_runtime_put(counter->parent);
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -370,11 +375,14 @@ static void rz_mtu3_32bit_cnt_setting(struct counte=
r_device *counter)  {
>  	struct rz_mtu3_channel *const ch1 =3D rz_mtu3_get_ch(counter, 0);
>  	struct rz_mtu3_channel *const ch2 =3D rz_mtu3_get_ch(counter, 1);
> +	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
>  	/* Phase counting mode 1 is used as default in initialization. */
>  	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
>=20
> -	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
> +	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
> +			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
> +
>  	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
>=20
>  	rz_mtu3_enable(ch1);
> @@ -384,11 +392,13 @@ static void rz_mtu3_32bit_cnt_setting(struct counte=
r_device *counter)  static
> void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, id);
> +	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
>  	/* Phase counting mode 1 is used as default in initialization. */
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
>=20
> -	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
> +	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
> +
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
>  	rz_mtu3_enable(ch);
>  }
> --
> 2.56.1
