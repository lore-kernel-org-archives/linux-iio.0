Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823230;
	b=iJMtvfis/mJH5Yx/H1fPxZq/mTO20nj89SBEMIm6mmuuyO6pgWyv2A4GBGwkf14Vv3pY
	 Himx9J+T269JbVLUZSV/mXJRd8xA33nou7f8xKl5exumGYySFvvtYr8H1nrZi+MMZJ97e
	 LIWmWuDQSdgN3chnXY8kgNFGMbtm7fdiS0XKR/rxnpkHy8WiOMFFMsg3tPxG8bxX8ER+q
	 hpVV6R21GXRKgGpxybPr6x9SVjyNM9LdnCBpc7SqU5FkA+3Tuh+gUDzYI09s/igjK3fQb
	 Qs8HR50P4OIruawA3FoSLQndsp+nulKTsYr7mEOcs1CW1CC7tY+x1OeKPhcnwyed3aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823230;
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
	bh=lCFJPkJM4R1S6NONYhYsX+Pu62nbntZgbei8RvtqPWs=;
	b=rqaMa+b7OY3kSscmcMJclNvBnabcpd8YSRx6DyOqKhFiYK70zwVESSa0E2Q7qJT3Hg04
	 OEkjBQuG895z59qrBuQqF77RtIbkYE+LZjxdgQ0Na9xgupOABDw4qoMZyFpqjwErZLqmg
	 Y8owTVHCM5T270AEmk++XPfZwm+DWgix9GA5/+kznDnRTjvTYrossNvEUjiQRO9j2si0C
	 +INabYX5oQJNYm+i3xP40kbiSTTJcDoCXwuuk5+IKERLZcKaU0BcP/Vbll5KUJOIxkDwF
	 h6XIF5eArjrl6q9bfLBL5XDsCpt8mceZ/u4kRm5DxiRiXZBfoRbngnMPxjd0BFJn1mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=audnRmG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.11
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010011.outbound.protection.outlook.com [52.101.228.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFE5606A33A;
	Wed,  9 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFE5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=audnRmG3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Luuvhu/M5YQ21ZA5hxL/zORkNMnYVHhZwnMiGR8pcVkbXvcMz4IXfC76R5VOc6h9UCWhl3pATM4U4bASvxfbJCYQIRAtE+BNuyS5Pg+N1TvJx8c6VctL9Ua30h5/2RZDqh/aEK4prOtIEsaXIkpcHBWv6a8Kl6PzR4MABxXeONCquPuRFV0Z93teKwlGXgUlRn/a0vDebYACGrtBNUDY8elnhjpfLTXNZNFKldM8HKCoqQM5iiUpYhebTY/YM+speMQ6Ii/KR9/Ct48vkHAJ09bnYT1ejT88xWU7PyNimM9jdXwhZGcol+5b11njtAih18sGGkscsR/hULVKLEthrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lCFJPkJM4R1S6NONYhYsX+Pu62nbntZgbei8RvtqPWs=;
 b=j40y3x8sZ9qC9z4FjZOvnovdo4sub9gBU4JqZuRMMhxZlbLnf0zpEGrVgihwteexEjb4QW5r1f6TlDPUVTDCqu22zfbIhAL1J6pcHIt+4Ri6N5rcRbLf3i0aziwbEeEvkYAVqCx65xy0uyjQvDqo19dbNckeq1/8+xVuYC2F6VKxOMcrZOOZiSoEhJ7QNcsbzVQ17wCFvHFhqyQ3ipyl81QrK6su+TH3Rna9AkqixXEnYLpSs7YiKIKhgIyaTX4rucx2DiE39C/ifeY0Q68DpcQ93AL/0MB06kLkC3P7ylp3Xs1SdY13U8fN7c56yACIg1fhZO1BGjqX3aiGySaTQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lCFJPkJM4R1S6NONYhYsX+Pu62nbntZgbei8RvtqPWs=;
 b=audnRmG3aLArZHu12CVAKsi3KC/k0TgbDNB9L4sVJHXR4bpt5vwQQzfY2fpgRxQxpPh5yeM/TTXkuWR1T/SUG1nB9K216rF0rr1Hk3JMQU0K7E+waXJQC6+7zYtpAK52FMqiBfSkIB5BuMMJS+JniVNaEkjfIaHQcDmVIKGjLLU=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:33:47 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:33:47 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 05/16] counter: rz-mtu3-cnt: use device-managed
 pm_runtime_enable()
Thread-Topic: [PATCH v5 05/16] counter: rz-mtu3-cnt: use device-managed
 pm_runtime_enable()
Thread-Index: AQHdh9T4vYQIYra50k+i1X2VjQcz0rdUtBlA
Date: Wed, 9 Dec 2026 13:33:47 +0000
Message-ID:
 <TYYPR01MB660322631BA96242A22E766486552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-6-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261209115939.3587933-6-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: 279c8f17-4fce-4bdd-fdeb-08df55f90dce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 3CnS8kjdhnwDvVyNQG3QdssfxRNc0TIeZuZ+3b8A83arpsOh4CU8YBDpaL/XKDr7bfyGfx6ZOvmRwh7eqnssZaYA+LDUMzybwGPeTZLQs1VOYw7dq6vsC7C2Ws01Skdl5Rh0Tnw/qyOp7CQ1eKrZ7xeCkztrBj/7/SCzGAds1I5PwLsy5cG+xZXE0EUHhl3U97x0DSPI3Xaaaj0RKlu+J467efFgxL2xWJYDT/s8azNPaiDUG0UIfwpPPp8lL3bL/XceAY5vAMTCb2dYHSkzVsb2l37BDiwEittiRfuKde00jSpHcNr2Qr2HZxTUynZvpMKikBqc9TMjVxps+OgvrIyBpU31rePjp9Rf5i69NpNQZBlkATJidLxw4ZYoPjXc8l9vaft+rjZ2N6pr/UwucJrygcx7l2HbcdbbUNrsLNWpqwMNfdRoAtzWvhJ3H/NxBtZDbhRsc+QLCMmV08E6maHIuvWi5R5gOCb9cqyzom28gXROfCN0EDR2n0ihUP2EU6rwILBLxzMq164bgG05X64obdRZ9rXy/sHh2dhSo9Blt5e5PytVf8i+J3mH6mLY9Z60Z/ff/TF5mwHFMQXDnL7F0eIrbAh9jFyeXRdLXs76FgcttaYKSq0g8BrgE5mqafTTGALYHbQbYXa5oz/8X0M7f8w5p1dR6lI3RKqnSjTIHUyol17HYaW4Yqx6kCndpuf0Fod/l42cnXc/hTmqk4M/Wk5yO3lZAAugKk3Ba0U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?WpL9Kg3YtkgKQc/B0GFKVgcnm/X0BzT9Ke98xAAXd1PvjZla2lKMIHIHajxh?=
 =?us-ascii?Q?0P1Za1N1rVEP0mIjnQxbdFzurPfR5IIU3ojBCocdOGMVDundWKg8RDfAKIhY?=
 =?us-ascii?Q?1bhCG+lUYm57YakmkJq6ja57aJXG6ynT72IqtOiTQ6uig3t+Sah2bcT9IYHA?=
 =?us-ascii?Q?zJFTTCy3APk9K8XJD1+EWA01dr8av+aVZgTjqOUpPNB838tzVmaWAbiHP+Li?=
 =?us-ascii?Q?mW6d5gAQ4BvbKIeRw5GGlcUR8aJIWNnOuqr5R7u7X6sAm5+crDlKhtxQ6gFz?=
 =?us-ascii?Q?bTa8JZJRTug7UeCuXjK5knKxOTsz+Nq1xTq/18MkzAXjhOh/KkABzeLz3y4r?=
 =?us-ascii?Q?H0zxn/qZd8xrPBz8HBF4zAdXMGkl4HF6Nzz/4Xu6gS26Bdk1Gr6EF58/tq10?=
 =?us-ascii?Q?BgDNOiXeEsc5mHhJ3WAZVnFDkLGmGhRQtOvpf9UTc47f2tGeWlmAdt86GeF2?=
 =?us-ascii?Q?/I9hpoHb5RnqUcevYVgCHQmFpoeP1j8RBryNANCQO4/ZfpedSCLxuNOQ84Dx?=
 =?us-ascii?Q?C6Bgo0BeP7Z6QIYVn8n16WQsLhhqOAXn5w0QS1yN7QRpdRrN4Fh+EMXFF8i6?=
 =?us-ascii?Q?BaOQNXPTn2IShC4ZZltJ1x95Va5IVysdunqMDiRekwxtgvDUy41SY6PQCEbD?=
 =?us-ascii?Q?/qb9ea7k6cslQ+wFtqcp2b/e+XS/rYYDZ/zw3/89hI85vz3QQ9Zu9YleR9vO?=
 =?us-ascii?Q?ZyYViIFqOsDMQIADUzGxdsm0iI2mlO1LzcGOdek9MBTTNRrzxpYC/iIspnWd?=
 =?us-ascii?Q?MZS4FUlZIsxXSLLPtmn7CRG0MXwghLZiiTR/fz9zDS72rakpR+F1zQCpqbD7?=
 =?us-ascii?Q?ev1urcXY2WWqvqPE2Ns2M7Ol9lUbZ3h79F9edgMLH/H5xT4ocxzEbETIZ55g?=
 =?us-ascii?Q?Uz9CxgiCpVm0yW79Qu/yEK1Kwa76go3NAgJ8DbErpSeiwYmZxeA5usvO80Sq?=
 =?us-ascii?Q?n6UquwZUiJvb/OMJD8pX8IbfFfZAAudm1NVbJUfQuu+emSgsj/bqE+SAZGMS?=
 =?us-ascii?Q?uoLUPwHyuj+glWA7FqjpbkzCuL3vKPhqaWxlFH0hS6kpqB1P3TR7r6so2Mph?=
 =?us-ascii?Q?fbFY8pEnhP0g210f4978jTvuDMFR4I1LdrlTR4mrHISYayfLP8vADpfuSE66?=
 =?us-ascii?Q?tVNtwmoN2s20MvxTpXTUfOqzyP1F85litb4UnWB3tRh8v9RqwVmJonw6Yxb2?=
 =?us-ascii?Q?s7zR+EIrQi3V7wGgd4skDNYCm/lm9oxqUpmx5rNvJbW8Mh+POKtzQFK0kHcs?=
 =?us-ascii?Q?Oa6VLbGUbv+ReraojPiYZfunkyMhVUKP5SlxVElGBNwPLkCcf6fF+5qRlNj1?=
 =?us-ascii?Q?QapHXXX/NO16A2lQyN/rQRtmkKVRNAL9ZX3pztAGfwdk3tPtE3KrQXE2VVG+?=
 =?us-ascii?Q?WNTTa3HvgcP3DgrYzvdciWCNrZcs5Ng3kowfc4ZuLrTWCLeIH40k2byMhqpO?=
 =?us-ascii?Q?KFMyHnYdjZSxOGSuqGW6yjywPXV7zrAh61L7tAe7gYT50zYit3oE6oDfActN?=
 =?us-ascii?Q?0+IOWh5TKe39R04fQA+lvH37bEfMX1PikR094IaaokykJ3B3J0WFDzSu1hjd?=
 =?us-ascii?Q?I0g3+BvZHlp2IgmPGjKGzZcrLMkQV6V3d6aK1V3fHEcbgHKh3klhvx9xZfva?=
 =?us-ascii?Q?bxwKeRG0L5Xfu547SHlN2rtamqNeEbulMnj0MtdUqxvRUXw86Xx6NmxMTllJ?=
 =?us-ascii?Q?P5wT9AXCnSeJiPlUEvNwVenpSSgMnlTLb2J0HWQXhKnMvveJKT/02sSARrzU?=
 =?us-ascii?Q?M7TAE7QMFg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 279c8f17-4fce-4bdd-fdeb-08df55f90dce
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:33:47.6425
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IfhcNs1XFMCW7WNFRwDlBNyWUHdgtOOZeYmHOLNxhgN8ADObgzzONDKg38SV5NYgptPH+CVLA8Cm9laOkowgsTiNhAC/Cqf/63B2HNxU8+Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 11:59
> Subject: [PATCH v5 05/16] counter: rz-mtu3-cnt: use device-managed pm_run=
time_enable()
>=20
> devm_pm_runtime_enable() has the same semantics as the current logic, use=
 it.
>=20
> Enable runtime PM right after allocating the counter to prepare for readi=
ng the initial hardware
> state.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju

> ---
>=20
> V5:
>  * enable runtime PM right after counter allocation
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
>  drivers/counter/rz-mtu3-cnt.c | 15 ++++-----------
>  1 file changed, 4 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> d8c6167b8948..58630bb88272 100644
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
>  static void rz_mtu3_cnt_disable(void *data)  {
>  	struct counter_device *counter =3D data; @@ -844,6 +837,10 @@ static in=
t rz_mtu3_cnt_probe(struct
> platform_device *pdev)
>  	if (!counter)
>  		return -ENOMEM;
>=20
> +	ret =3D devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
> +
>  	priv =3D counter_priv(counter);
>  	priv->mtu_32bit_max =3D U32_MAX;
>  	priv->ch =3D &ddata->channels[RZ_MTU3_CHAN_1]; @@ -851,10 +848,6 @@ sta=
tic int
> rz_mtu3_cnt_probe(struct platform_device *pdev)
>  		priv->mtu_16bit_max[i] =3D U16_MAX;
>=20
>  	mutex_init(&priv->lock);
> -	pm_runtime_enable(&pdev->dev);
> -	ret =3D devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, de=
v);
> -	if (ret < 0)
> -		return ret;
>=20
>  	counter->name =3D dev_name(dev);
>  	counter->parent =3D dev;
> --
> 2.56.1
