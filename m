Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205411;
	b=Trg0D9Yd/IZUzr3OW7OgNUae36+tyBFtyu/UVFQ8JjZqIsSl1iAOb6dk5RqH190hTgoY
	 /PEWSLYLsFlyMUOsibddPXeFqocdy19sBNjAE0dkqAyAnGNUdyJN+LXzDvfyMw/H4kG+s
	 3yhbNWn/epioiI49IJjPsviFD2h8rtSUeYu574DawszbKQ8ImsM1OnlZzzHTZFQzOMEr6
	 a9Mfi93k/hP5xuNePYDtyOmdDjsChw787yk5SwDk+tg6ovl2V2a6jtVjYW02mhSjHmKYF
	 zIsihlG0xM3zC1HYM8tmNUM6WYe4/kgEkWH/LZolM+eAwexjBAeEz0IENrNPJ54clgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205411;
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
	bh=ZBkQ5kHi2JcGUm/HxAL9lLUgWOmsbHL76DrDhqT4qJU=;
	b=kX/WMrcTE8pYXWQ2lPulSU6USu2mRQKadOALw7+McDhytuByf/uw491y+vsN5mamPOWp
	 oZI/hg9yOBp9LkBnYiKXwyOlleADoue1ZIR2035FuuohUkpNdNrGjhxq41VEuIeWiDSRh
	 KUYXG2d9mqKQRDW6w8Ncl43NMWakGDco0ZLJ0urKNN5acWGZR587CnouEnvIvWR2JHPFf
	 c19Ioqnz7/Wp9IPrLL5+2PT44NhNASbV8l4SyhB/PcdgUE+10TalX1OMQwScTLIISDVgt
	 7OnxtV8Vp8D/VCKAxG+15okVOf5sM7CphiD1fXlrNFmpGogenSY5xvRWjU4NHv4eJDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=emTO5d9l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.19
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010019.outbound.protection.outlook.com [52.101.229.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32536606A31A;
	Wed,  2 Dec 2026 09:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32536606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=emTO5d9l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IPhuCWaP/l8/BorQT1gNYqE5ny+kdAW4X+DBZaccrJtX0EDDJcb2GRhd3CZx/RjYPeOdOWRmOaG0eorr+OZwvH7ENcxXhBgPqL80NFU1zInuGT3iRtrOBU4/u3OsH84zH6sJUhZuPloLX9dmlztZFnu0a3FyTwazzwr2syLIDf0xVaTYOdw9U2wukxM30lAib2vC0eliQbJdGMl89Xr7gtPtVppVH2MxVdZVUE7XP1speh2fcKd9GTI4PiOgO9h5SRheqEw8O0nVpIGJy6cZjvYy35m2X6xjjUPuSVZM2o2WpDNaqdhRdu2NcKA4XsYoBhDY2o1DuZWJmWWhgXD/XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZBkQ5kHi2JcGUm/HxAL9lLUgWOmsbHL76DrDhqT4qJU=;
 b=deRBLCZ4ox3Cw7zJ+CBpGBFgNq3MoDUdTeLQOCzcC8c/OFvM0ywhFK8liI0srNLaRIsG/WrvmOqD+LTu/pZYqTxEQJD96uI+3BRy5JjzUe1BwDnapLfdnOMsbFCX4ZDUcDod076yeDS0T8uwMnjFJ/SCpHebH8tBhAKkJ53anpDtYnW5PaW3RgS8wopXiknIHlFYtrxWNe5pfKxipjhyk8ZMSV5c0rTRYaGV3YfEERj6B/in9J5tt0/x9kJoTqrzDIfyjyPz5b3I0ulhMkxGme3kjICmIFkq03pwu9Dx+tljihkAJudOCRUN9Ygma992bddJR0raaAyDTrK/KFv4Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZBkQ5kHi2JcGUm/HxAL9lLUgWOmsbHL76DrDhqT4qJU=;
 b=emTO5d9lrPs43kyRjfNolHR85ECqSV/jOhFNhBKXZLfLws7NBNWukv8bNk2QdeUGllD7hJt8cAg6P/8TiNf+gGAmVXWG+nj49u2DAPs/muSY37OrJ3yOS+edBMor2KvaOvC+5TmYC56JI6sT1Kl2ABNnanb25xVRXCUrrsIvi2c=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB17840.jpnprd01.prod.outlook.com (2603:1096:405:34d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:56:47 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:56:47 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v4 03/15] counter: rz-mtu3-cnt: use device-managed
 pm_runtime_enable()
Thread-Topic: [PATCH v4 03/15] counter: rz-mtu3-cnt: use device-managed
 pm_runtime_enable()
Thread-Index: AQHdgd/pUW69sYVXHEWpQCsJ640UgLdJgmqw
Date: Wed, 2 Dec 2026 09:56:46 +0000
Message-ID:
 <TYYPR01MB660368EA7D673F5417442670864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-4-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261201220257.647022-4-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB17840:EE_
x-ms-office365-filtering-correlation-id: 839cce56-c943-447b-c0ff-08df505a9409
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|18002099003|4143699003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 jY2mkk32Y6cUy4erNpFatYmBln9797Zvpn/zsZcNAaWA985OyxDwSS9FmhD4g+KA2F4vjsJEwaorDcdD63OHkWaixqkT5cb7dgcJfJMj7/mShMGoRZfOfJaGhy7MZeGA6OllHvAHNU1YsWDAhZD/fV+rqh2Lex7qdf5CB4JQz/ly1wNY+r0pPaRSwLN18Aacrne09rQEHYSTffK9tQ7yNJUPPZ7L6/4Cj+ozhPdj6vheON3J52CftzQJiFhFoYFwF8BkMr4yp+8HLC79V6EgPwcvZjWPUYr+bfFsLP2YnXHQZhbPzY08G//bTLu8DItG+Kp6rtL3aYqgpSWnm+tJniyInCOLuktMZDbQoxtiybSL2MM+Nj4cW4/2271PNy4MYbDvb8QIyu6iLP8lYvePqJCNkkBnTIZ/g/WDxWDHejQNVEoUPkrBRdzsVHIYaMPRWozPEEweVpaO9fqsMx82mhm6lsPn8JBD/fM4fbfDJRe4kjbblsCUgDcZ2+d18IO03o8yFhq00LthSw7TDZz1ivNIcMVoMPJhy6VEQpMSYVKPa813hugYTqesI98Kn1WnKrw0NMGfy4uXoZH/bl25Rh/bgViiPoklg/8cBDCjuBsHzHan9tWliOvr1zgExFOI20HYC0s1TsypwEdbcmA38DCfcC6JB+WWe//gI8XrKT48Y1I0C1qHxAa2jdUSzEY96yG/y8DNpCo3028PGJrcfqDUUHGoltXh+ycuxRmZVBs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(18002099003)(4143699003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?BGhRcTve+jzpWaGCVjEhiylcU+3NRZlsT2ZZoN+S39f5tJuxSEpRJPMNLb?=
 =?iso-8859-1?Q?7mqny33n3zpXFe5Z/jZcnObiK9hcz+Bcgh8gp7Oy1J7M3pjlT/LPSfPdJV?=
 =?iso-8859-1?Q?Ia5vhTM0oecg3eAB3nmYBAF8U1grMbtl3QykqasIhzqgkq28hSvLdIheMo?=
 =?iso-8859-1?Q?wR/EJ2YNy7AqVQ0KvbWGlMTk84SacKSm43n/yZPoOX0Ac4DI7y9FX+yuUL?=
 =?iso-8859-1?Q?n+Ph0j4Pq8IyZLO79lHJJ/YkT8N3mkU5rekXpdLuYHNlJw4hboZEQ6Z6+9?=
 =?iso-8859-1?Q?rJbftHLWo2kVkCPzlLifIY5sKcON2Xje0sg0bjRJzgVCD8Iwdlc4Kq9PpN?=
 =?iso-8859-1?Q?KNGKgIQPqoHsqg3/dl3UkgY3W+++vSyvY2caQrAqDWQ7aqHtZnXPFpBWZh?=
 =?iso-8859-1?Q?PLZydI2NSAvuFBywbhif0XDjD179KZhbZj4s4NUZ1bG3Rd68YvWw6jvLmb?=
 =?iso-8859-1?Q?v9lwwf9rkUaMRGH23tiFYEvvnHAgqNplyEdrNFxYxsRWnYTJEV6oQsViJd?=
 =?iso-8859-1?Q?1tgsKRNf6H4W/rzaatVxIURQyUjkCWCOdBfT8l4kryaX/8zuscrqBfHyXH?=
 =?iso-8859-1?Q?w4SWy1NSjcB7p3WTWtSA029EOc7QrDAUEp2k1LyQ7y2zKWtamG7+UZMCAa?=
 =?iso-8859-1?Q?OL3sohHLEP1FEDCn9qMLn0ZJWByl7ke/xBlsYXzXevC9wCCapaTTzn6sIu?=
 =?iso-8859-1?Q?KG2FdZFSQ7qNaZQ4FmO0cbrdJWX+1arPJkzVNCiva7qkuoVZk5JI5BU5Xc?=
 =?iso-8859-1?Q?iPHSr5/03BDgJtkBDjRn8JVNh3pTdp/LFRPj/dvJCpLlpBY0yAihJytQS/?=
 =?iso-8859-1?Q?99gNJMJnXlQmOHbfAfKrA5XeJY5B36mXxYughD31vjAfvfNeQCD2U4RSQb?=
 =?iso-8859-1?Q?nqEossQtmQdHsEn1dbdxTpyq8+/Z/pt1CdIPiUv14gUN+XmTmaRAaqqEG+?=
 =?iso-8859-1?Q?MXxfIosp939lNCqxK/rAr6PnxWH5t7daoiP9TwPbJPWtsYboTxRA5azLpr?=
 =?iso-8859-1?Q?IArUmFyI1qGwEUeVTvJkMx2WLFS0ssuAKD2ETPMajE+vkJhVJGwIZjJy60?=
 =?iso-8859-1?Q?GVhkjaDlfObCI9jvt9syRUu7I9PqRhZP2lgSW+5xyNMbTRz+csirL0PP7/?=
 =?iso-8859-1?Q?B80n5vihMELGKWj/MDgmtkRsVaa38x4TvycAx4NjJSw4Tr6JESb0IJWsib?=
 =?iso-8859-1?Q?naGL0VIFxgWBSY92W+LyySdeR8H8lwr4u1zGA1ppB1cSuBxZAgVkZCbm85?=
 =?iso-8859-1?Q?15iJAHvJiaih7Bcgs4qj0NdUICMT7XtysX5Q2TZl9YXScxFgdgIwylzeUu?=
 =?iso-8859-1?Q?Xlnc6Rd0xvnswOC3UVFlIYZNEY36wOGUSvLIFf1tk2xqtIZ/XaZRb0e2p+?=
 =?iso-8859-1?Q?Z2LjrXAbZoZiDYmXyZV22gQxVbj4HY694P/8GE7BU+iZA3eGef5YF5iOhy?=
 =?iso-8859-1?Q?ckEN+CJxgAF9gMvvu2TV+m5cd6dX42bDurXsRF9fRTYYOcW7heYps4Haxy?=
 =?iso-8859-1?Q?lHnsQM+krl9z8AjZxI/NyqBWXoHkFzfM5ipKXZmz85N6u8damN2dLDBqag?=
 =?iso-8859-1?Q?1dFhS+0h+41JdNIhDwQ7sPMQD1b0oXYPFgWGyqHhW2IDH3jkYDJa8NWFgM?=
 =?iso-8859-1?Q?s3fslY0hYgDmdk0Ld8lmeu3K2fdfd790CsMSKJkhNlarXvuS/gvpSM85CR?=
 =?iso-8859-1?Q?Q0di/QK3+GeVeq+9TI15LfYLYWg6oUHeI4IzbGdLq3nbTX6lPoLl35TXdD?=
 =?iso-8859-1?Q?9qAMNwjWWKbx7XsSBP0ZJ+7Qam0h7Qq+1SFHquaq9/CQuwD7R7pNhkKgTv?=
 =?iso-8859-1?Q?LuQ2tzLv5g=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 839cce56-c943-447b-c0ff-08df505a9409
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 09:56:47.0743
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dysv1DMbOrXFPNeTdjbxqA0Bspdj2w7tEe6dh53L3NEuTr2VcRMJczxH/Fl5SWu106EIXMYH/iXoyoW/XF1q5LmhXjMBo46Nvtzi44gviqk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17840

Hi Cosmin,

Thanks for the patch.

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 01 December 2026 22:03
> Subject: [PATCH v4 03/15] counter: rz-mtu3-cnt: use device-managed pm_run=
time_enable()
>=20
> devm_pm_runtime_enable() has the same semantics as the current logic, use=
 it.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> ---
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
>  drivers/counter/rz-mtu3-cnt.c | 13 +++----------
>  1 file changed, 3 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> d8f13c5ac525..b1848a0b17e5 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -804,13 +804,6 @@ static struct counter_comp rz_mtu3_device_ext[] =3D =
{
>  				 rz_mtu3_ext_input_phase_clock_select_enum),
>  };
>=20
> -static void rz_mtu3_cnt_pm_disable(void *data) -{
> -	struct device *dev =3D data;
> -
> -	pm_runtime_disable(dev);
> -}
> -
>  static int rz_mtu3_cnt_probe(struct platform_device *pdev)  {
>  	struct rz_mtu3 *ddata =3D dev_get_drvdata(pdev->dev.parent);
> @@ -831,9 +824,9 @@ static int rz_mtu3_cnt_probe(struct platform_device *=
pdev)
>  		priv->mtu_16bit_max[i] =3D U16_MAX;
>=20
>  	mutex_init(&priv->lock);
> -	pm_runtime_enable(&pdev->dev);
> -	ret =3D devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, de=
v);
> -	if (ret < 0)
> +
> +	ret =3D devm_pm_runtime_enable(dev);

Looks like there is a leak on unbind? If a counter is still enabled when th=
e driver unbinds,
nothing disables it or releases its channels. The runtime PM ref and the is=
_busy=A0
claim on the MTU channel leak, so a rebind fails with -EBUSY=A0, and PWM ca=
n't claim
that channel either. The cleanup would be a devm=A0action that calls rz_mtu=
3_terminate_counter()=A0
for each enabled count and drops the PM ref.

Cheers,
Biju

> +	if (ret)
>  		return ret;
>=20
>  	counter->name =3D dev_name(dev);
> --
> 2.56.1
