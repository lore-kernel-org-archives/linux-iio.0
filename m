Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206981;
	b=aeUtL0H5JHgXuF6uSHY+xImWPVHSf3OpPzWVLw8xXzPxjrC+8tMeDzKWsT9sD0LCKIVM
	 /xq0xDgMVpWw96wrWWWu90ul+/Pfz5Sh5k9V/ZdjMGa3j6w+c/0PY18AINLCgb1GY23ly
	 uuF7fYOrS2+k+TI7SMgrUFUvKoqR2V0XUZctzA5K6NWh1HpeTymhUfkGbn6krn5olhIn2
	 Ptb0JEx4NTafivJTYcRWwOc0u5576NZkQQisAG7KXdLL5Gr3uv2TWSTBkwxWrEIwWnE2u
	 XbWOxEJkFSCvItg99aBoc05/1Scsa+LmXTgelfCJH0f+X6B5BbLg1eLhBFGIQIQCCzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206981;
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
	bh=EZw/tzCy/EV8EYYeFOWBmg4qFKC5ZyRPAXnOyYVn9fU=;
	b=RQny1RFwmA9gZsip756BzJHTECYDvVSSsyidbx2+elhwi39HszBoHlMHC3EaoBAdFNcd
	 rs8QfrHFezhhfid6rcLQS1OFwHusvhVenm0cHxmHMN6/N9t/cryN1+gwMFDVgMWibAZuR
	 s3CJvV1tWZvQP+WD24oo/+Cukvx06OUy6X+VmgadCphc8Mn1CXto+r82wdAorXU7IdI5z
	 8X8g5ATSFCID9B+zFXDqXaC23BeMp57duV6pr91RM0lr0Imumt+tHCKJBcWKQmhzEZG6r
	 4Z6zr/+dNsbqT3JY0zOZALVZT3puNUGFvZvm9CkKs1M83UciILixSu0Df9HdyeBW7iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kPiev3zM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011050.outbound.protection.outlook.com [40.107.74.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B12606A322;
	Wed,  2 Dec 2026 10:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kPiev3zM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LLRAEk3kmHgPXgpxKbgTsQebJoG2fHvV5vl+Y0CJ8DdrOv5x0OyV7xJEeSkqTb2/ittfrGsJ7Wjgmw6ThMottNL0+QdJBjNN5P9Gj7GPPAsfGB1em0kRE5FWTsPso79/Q39Jh/FGMnQ6VwDN9t26M71MFwc2O0OTCHX/+887kLkuxTCHmPIe3jlj67fhGk6wHIb4nxI2ZiJzZXIYDSrKWav0CkVRbZNUBkD6uU8aYeza3X+Nhtin1ULPxcE7nckVIEV/eTZj0XQSBJt2IqefgH4F88rWNP7QPgwYvjOqI+zV8gRxyzZxKM3xU/1w33xWaKlrGebTGGYS2d7Cir7Rag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZw/tzCy/EV8EYYeFOWBmg4qFKC5ZyRPAXnOyYVn9fU=;
 b=BdPrQL0gea/n6IfY/h5E83OkKDyatZ38lUQzxHa2A+7sytDQwcp2fYr6BQbgD2WOgUk/i38hSRjV3gRZv0It4TYPUxPL1cuITNu68wtcse/buPmEEOwB1RGqZn+WrOxb1DmGdLVmZn3mxyYlxytTESueWpxfbwLKI/ABlhovM6ueotTmoFSt5RpTDg3U9bBynJPyCL/WZ1fPb/1JLOCUPx6WQQN/4DGEzY8fX9SmuNOtpulkuMSI15WyHnA11s3IXb5X+iP4nwtDvlxwkbqAoHrMGMObYm/ongSQZxjQq4eZnE97DnxvH0DwK5cBm12kkQM4RCbLNVfGNeSNIHjO2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZw/tzCy/EV8EYYeFOWBmg4qFKC5ZyRPAXnOyYVn9fU=;
 b=kPiev3zMoOWTkKgyC7u/GdEhNyYCqcCEBhtH31cp6daT17srbjmgMSXVkk/zAEpgH5J4HW0d9IEBLMr9YLVp4nSgWjbCKyjE6pcT51TpNiY/9a4V/p6cUwI+0QI5g9YnoEvHuDCCC9uffDF/q9AY78eWDmGlFxvFaQuXLO+9ARs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS3PR01MB7215.jpnprd01.prod.outlook.com (2603:1096:604:148::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:22:57 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:22:57 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v4 14/15] counter: rz-mtu3-cnt: drop conditional locks
Thread-Topic: [PATCH v4 14/15] counter: rz-mtu3-cnt: drop conditional locks
Thread-Index: AQHdgd/+GBlH1tMBFk+Akng1iXFuC7dJiBDA
Date: Wed, 2 Dec 2026 10:22:57 +0000
Message-ID:
 <TYYPR01MB6603ECC04C2B4076A149902F864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-15-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261201220257.647022-15-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS3PR01MB7215:EE_
x-ms-office365-filtering-correlation-id: 00420861-fa80-4a99-5667-08df505e3c08
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 g9jWGB4ta9ENhzt2tDZcXlpb+1BCgVkVO0Niw+GyvyWCQ8u2DDVt+7PB7Zo8WAmM48o9PW3AF/Yc+f+ihNhrsFDmyCDnuBMhQlq886FZntuvf6HLKSf9e05bbboSDbVN+k5nAeiaj+E/t/kpcW3AsyThD0qQ18rC6rYDdm2L81mGS015WzKe2Ogc0lwZa/fDuGEpDHMsXATSk0G8TBtwr1C9XEIUKRPKl7DO/0N8KuzKqu98fn/cqp7zJMAkZPoX7MYy5CW4NtoVgcX+IB7pJbE3XBuAUjvK/RE9ASSiy+JaYHmswt476ZSmrjXzdlxkdioYkcQcPCCZLmUnfRbkq68aMmv3/lHPFgV04ZbCXd+qEmRjZ3zRhWzDGEHBee4bVXn6hYfNuUY0SeqYBliNwVyKfvO4HK5xNrEJ/z/GI8gH78EfEEMZgD1T7GpXAgCedPArA2uWVYnjMUdHSYXS1NgZE98/NBJbrkETdrmPQJE1UV6kBN6QAyUMIkOwzXEKgZ6Tmhj3RggVbNUWwj+xkyskIGjSKpoiunWqmixqgzqWhcrJ481+9nPfThcP8cllVi8hsqh/1IqeC8zVTOGpNQFiO7FfHSC0IbFENvqtH0ODIrkcH1NR22b+s9uilKL5yYJkEGEfb41DuSuCpgwV9PIgw8IpSg+ugsR0JvwvjQUgGBu9xfCF+WxkEKX+PMAzxOAU7QsfNq0TJaUwxcgqZ0ttucFfaC5SpE7lys+oXbA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?8nk3lprtPFZ4XEu6hNpdpjjuiHHBO0wm297nLxQj7nGCuxBlp7IyJ5PbDNg2?=
 =?us-ascii?Q?xXuUjZcEakYrSwZtEsyof5Z/a0S5AWuv3LyvLZtGsBMDQp14WMCxVNyVRzbE?=
 =?us-ascii?Q?fcu8aZUttzbmpLMjkTF3dx1RUQX1MH2109fyBCPiw1ICFe5Lf3gN54kWTxhS?=
 =?us-ascii?Q?Y7cH0eriZf8TqXeogmWUhcpq7WtqVqpMgHRhWrnvWJ/t9BedIPZtacFO6WiJ?=
 =?us-ascii?Q?KbVoO73bBsWOaX3FtazwXGn+uIx7vDZ8cNt8T6h5rtNz+yZrvTjZRCqUNGqT?=
 =?us-ascii?Q?rnjpbZyimm7T5R/P69qt920bzwFYbXXSZTlEEBnE8HmQpUvazzBPHFDJouML?=
 =?us-ascii?Q?rDxTqBnoIM7iBZNyF0INrNPz9BVhG4qSjNQ1x9q276lWVfyPP0eAIXY6adwE?=
 =?us-ascii?Q?tuV4GEuf3JV0+KA/o21pNTAuseWSrpOwy9sS4Ni6hG8hB/n27bKCfOSAG4/P?=
 =?us-ascii?Q?RjqF4StAodPjBVTRPJTcWmBo+5RU10JD2C8+2U87ENHF2dpulZHabuH+uOHh?=
 =?us-ascii?Q?xgK1lMIvEFlZ82uQKcBnHXMXIc4prKFW4me5o4+/8K9uZzjrf81wFzDTK6LP?=
 =?us-ascii?Q?M5C3yLmLKjb3/2h4mJ3BAdee4mLi0vt/OI5ac/Qs9cGzMVbgRJeSrD39NAZb?=
 =?us-ascii?Q?5d8znF5DZaAhpDF1H5danN9Sf4nGzwLPCQZayJbOSFleG3umm83+GbzKOCz6?=
 =?us-ascii?Q?0vrFDqwrHctX2h4XqpMPWzHJzs/AbWh3iZGtydZK+fZ4YDEaT5g34lhjSvY4?=
 =?us-ascii?Q?tHg0pUqQ/MK+8o/SVn4Pr26onVsmtKQeAkRD+rZ8mtcpM01DBZfEr4/PepSG?=
 =?us-ascii?Q?gNgkdaI90Es0FJoifel1fEpYn6egkXghNKP2xk+UM5yfdUU9ZRF23jbX/gjW?=
 =?us-ascii?Q?MU9+s/6S344dbxfXPK0C1twX3cL+TYZzawa0qdui+CBofD0gD+YWY4xM0UDT?=
 =?us-ascii?Q?ngfOTgKeM3FkffTqtS8S2zipsEm1KS8fIXPRHh7XPlohn6Sd4Gt0RZoHJTR8?=
 =?us-ascii?Q?gIWb30ibLVntKCfrgMgMgdqCvZ0bEc1JOKsOXPxdldMBdrWSe6Fy2XiM+Fvy?=
 =?us-ascii?Q?Ac+3hXo44L2xNbE1kAztYkuMMkyzBYq6nZwnJACslrloY5SxaGTpgZerdZIR?=
 =?us-ascii?Q?SiwwASxPnpJwmAucbOt9Ylo6dM3ck/I3hWnJ70Qy1AeDC+F5klSFodyncWO9?=
 =?us-ascii?Q?5kMkeyr9TV6cAw2j49MyO6isEvYCubFiTplm4PJbXcC3YSlRV6vu0HHVNQ4l?=
 =?us-ascii?Q?JvySHYB1EHJbwnu4m4CMrussW7VjNasgpL8O3Csy412FN1deT+v8/hjNLFB+?=
 =?us-ascii?Q?M5nhtYyjqjK1lTqX7qUack0KrCgTycpqWAW9cxmDbaWHxyLM2cd2U/CHLpX0?=
 =?us-ascii?Q?Eo9PopwSIRenEv/u8hEbQxlKac2PzxOsCS/dGzmlxuJuko5TShGaFkOJmGDr?=
 =?us-ascii?Q?dnkiNUgUrJx/9hdwJEFZEZ1SKHCiv9/3IU1vSz2y+//frSrmeZiaMoOur9/l?=
 =?us-ascii?Q?V+6d0p2dsIG6+xy84CglhOEeiEAvmgmusCao7N/J5yH5Z+pnWHMx6U1kTXQH?=
 =?us-ascii?Q?8ue8e9q7P+sNjM9Ttp3FB/kUwLrnj/2Isk4hFYEI4F3aXvZ3RnRD59eAtCg5?=
 =?us-ascii?Q?bEpfFP77bmNEaEqqJDjRamv1kLPz7sroEgTWWB1mpVRKfOj2FMqGjK9gwmfm?=
 =?us-ascii?Q?bteJpqfI55O7+au+HRJ/kh8/1H69CA4b2vPHIWOFwISykNxegHELEHPAN6Ws?=
 =?us-ascii?Q?wlsKk5CoEg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 00420861-fa80-4a99-5667-08df505e3c08
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:22:57.3974
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n6/WmdloF2WfulkhwvCYp9b/dqJmIAePRFjgFwYMahe8je8zTQmr8x34kwMz3gxfpbdwzf+Utc34VWxf53RT5I1sVsTADzvTVtT0X0P5Jbk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB7215

Hi Cosmin,


> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 01 December 2026 22:03
> Subject: [PATCH v4 14/15] counter: rz-mtu3-cnt: drop conditional locks
>=20
> All read and write operations now only access the hardware if the respect=
ive count is enabled.
>=20
> As a count cannot be enabled without the underlying MTU channel(s) being =
claimed as busy by the count
> driver, drop conditional locks and replace them with simple locks.
>=20
> Use guard() where possible.
>=20
> Remove the conditional locking functions as there are no users left.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>=20
> V4:
>  * collect Reviewed-by from Biju Das
>=20
> V3:
>  * adapt to "put runtime PM ref if counter init fails" changes
>=20
> V2:
>  * no changes
>=20
>  drivers/counter/rz-mtu3-cnt.c | 120 ++++++++--------------------------
>  1 file changed, 26 insertions(+), 94 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 426dcf9c211a..56a60dce5859 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -104,20 +104,6 @@ static inline struct rz_mtu3_channel *rz_mtu3_get_ch=
(struct counter_device *coun
>  	return &priv->ch[ch_id];
>  }
>=20
> -static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *cons=
t ch,
> -					    struct rz_mtu3_cnt *const priv,
> -					    int id)
> -{
> -	mutex_lock(&priv->lock);
> -
> -	if (ch->is_busy && !priv->count_is_enabled[id]) {
> -		mutex_unlock(&priv->lock);
> -		return -EINVAL;
> -	}
> -
> -	return 0;
> -}
> -
>  static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id=
,
>  				u64 ceiling)
>  {
> @@ -171,11 +157,11 @@ static int rz_mtu3_count_read(struct counter_device=
 *counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
> +
>  	if (priv->count_is_enabled[count->id])
>  		priv->count[count->id] =3D rz_mtu3_get_count(ch, count->id);
>  	*val =3D priv->count[count->id];
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -190,11 +176,11 @@ static int rz_mtu3_count_write(struct counter_devic=
e *counter,
>  	if (count->id !=3D RZ_MTU3_32_BIT_CH)
>  		count_val &=3D U16_MAX;
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
> +
>  	if (priv->count_is_enabled[count->id])
>  		rz_mtu3_set_count(ch, count->id, count_val);
>  	priv->count[count->id] =3D count_val;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -227,18 +213,11 @@ static int rz_mtu3_count_function_read(struct count=
er_device *counter,
>  				       struct counter_count *count,
>  				       enum counter_function *function)  {
> -	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
> -	if (ret)
> -		return ret;
> +	guard(mutex)(&priv->lock);
>=20
> -	ret =3D rz_mtu3_count_function_read_helper(priv, count->id, function);
> -	mutex_unlock(&priv->lock);
> -
> -	return ret;
> +	return rz_mtu3_count_function_read_helper(priv, count->id, function);
>  }
>=20
>  static int rz_mtu3_count_function_write(struct counter_device *counter, =
@@ -248,11 +227,6 @@ static
> int rz_mtu3_count_function_write(struct counter_device *counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	u8 timer_mode;
> -	int ret;
> -
> -	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
> -	if (ret)
> -		return ret;
>=20
>  	switch (function) {
>  	case COUNTER_FUNCTION_QUADRATURE_X4:
> @@ -270,14 +244,14 @@ static int rz_mtu3_count_function_write(struct coun=
ter_device *counter,
>  		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_3
>  		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_5
>  		 */
> -		mutex_unlock(&priv->lock);
>  		return -EINVAL;
>  	}
>=20
> +	guard(mutex)(&priv->lock);
> +
>  	if (priv->count_is_enabled[count->id])
>  		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
>  	priv->timer_mode[count->id] =3D timer_mode;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -288,11 +262,8 @@ static int rz_mtu3_count_direction_read(struct count=
er_device *counter,  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
> -	if (ret)
> -		return ret;
> +	guard(mutex)(&priv->lock);
>=20
>  	if (priv->count_is_enabled[count->id])
>  		priv->direction[count->id] =3D rz_mtu3_get_direction(ch); @@ -300,8 +2=
71,6 @@ static int
> rz_mtu3_count_direction_read(struct counter_device *counter,
>  	*direction =3D priv->direction[count->id] ?
>  		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
>=20
> -	mutex_unlock(&priv->lock);
> -
>  	return 0;
>  }
>=20
> @@ -311,9 +280,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_=
device *counter,  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
>  	*ceiling =3D priv->ceiling[count->id];
> -	mutex_unlock(&priv->lock);
> +
>  	return 0;
>  }
>=20
> @@ -324,32 +293,26 @@ static int rz_mtu3_count_ceiling_write(struct count=
er_device *counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> -
>  	switch (count->id) {
>  	case RZ_MTU3_16_BIT_MTU1_CH:
>  	case RZ_MTU3_16_BIT_MTU2_CH:
> -		if (ceiling > U16_MAX) {
> -			mutex_unlock(&priv->lock);
> +		if (ceiling > U16_MAX)
>  			return -ERANGE;
> -		}
>  		break;
>  	case RZ_MTU3_32_BIT_CH:
> -		if (ceiling > U32_MAX) {
> -			mutex_unlock(&priv->lock);
> +		if (ceiling > U32_MAX)
>  			return -ERANGE;
> -		}
>  		break;
>  	default:
>  		/* should never reach this path */
> -		mutex_unlock(&priv->lock);
>  		return -EINVAL;
>  	}
>=20
> +	guard(mutex)(&priv->lock);
> +
>  	if (priv->count_is_enabled[count->id])
>  		rz_mtu3_set_ceiling(ch, count->id, ceiling);
>  	priv->ceiling[count->id] =3D ceiling;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -455,9 +418,8 @@ static int rz_mtu3_count_enable_read(struct counter_d=
evice *counter,  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
>  	*enable =3D priv->count_is_enabled[count->id];
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -468,17 +430,17 @@ static int rz_mtu3_count_enable_write(struct counte=
r_device *counter,
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	int ret =3D 0;
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
>=20
>  	if (priv->count_is_enabled[count->id] =3D=3D enable)
> -		goto exit;
> +		return 0;
>=20
>  	if (enable) {
>  		pm_runtime_get_sync(counter->parent);
>  		ret =3D rz_mtu3_initialize_counter(counter, count->id);
>  		if (ret < 0) {
>  			pm_runtime_put(counter->parent);
> -			goto exit;
> +			return ret;
>  		}
>  	} else {
>  		rz_mtu3_terminate_counter(counter, count->id); @@ -487,32 +449,16 @@ s=
tatic int
> rz_mtu3_count_enable_write(struct counter_device *counter,
>=20
>  	priv->count_is_enabled[count->id] =3D enable;
>=20
> -exit:
> -	mutex_unlock(&priv->lock);
> -
>  	return ret;
>  }
>=20
> -static int rz_mtu3_lock_if_ch0_is_enabled(struct rz_mtu3_cnt *const priv=
) -{
> -	mutex_lock(&priv->lock);
> -	if (priv->ch->is_busy && !(priv->count_is_enabled[RZ_MTU3_16_BIT_MTU1_C=
H] ||
> -				   priv->count_is_enabled[RZ_MTU3_32_BIT_CH])) {
> -		mutex_unlock(&priv->lock);
> -		return -EINVAL;
> -	}
> -
> -	return 0;
> -}
> -
>  static int rz_mtu3_cascade_counts_enable_get(struct counter_device *coun=
ter,
>  					     u8 *cascade_enable)
>  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
>  	*cascade_enable =3D priv->cascade_enable;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -522,9 +468,8 @@ static int rz_mtu3_cascade_counts_enable_set(struct c=
ounter_device *counter,  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	mutex_lock(&priv->lock);
> +	guard(mutex)(&priv->lock);
>  	priv->cascade_enable =3D cascade_enable;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -533,14 +478,9 @@ static int rz_mtu3_ext_input_phase_clock_select_get(=
struct counter_device *count
>  						    u32 *ext_input_phase_clock_select)  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
> -
> -	ret =3D rz_mtu3_lock_if_ch0_is_enabled(priv);
> -	if (ret)
> -		return ret;
>=20
> +	guard(mutex)(&priv->lock);
>  	*ext_input_phase_clock_select =3D priv->mtclkc_mtclkd;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -549,17 +489,13 @@ static int rz_mtu3_ext_input_phase_clock_select_set=
(struct counter_device *count
>  						    u32 ext_input_phase_clock_select)  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_ch0_is_enabled(priv);
> -	if (ret)
> -		return ret;
> +	guard(mutex)(&priv->lock);
>=20
>  	if (priv->count_is_enabled[RZ_MTU3_16_BIT_MTU2_CH] ||
>  	    priv->count_is_enabled[RZ_MTU3_32_BIT_CH])
>  		rz_mtu3_set_phcksel(priv->ch, ext_input_phase_clock_select);
>  	priv->mtclkc_mtclkd =3D ext_input_phase_clock_select;
> -	mutex_unlock(&priv->lock);
>=20
>  	return 0;
>  }
> @@ -585,14 +521,11 @@ static int rz_mtu3_action_read(struct counter_devic=
e *counter,  {
>  	const bool is_signal_ab =3D (synapse->signal->id =3D=3D SIGNAL_A_ID) ||
>  				  (synapse->signal->id =3D=3D SIGNAL_B_ID);
> -	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	enum counter_function function;
>  	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
> -	if (ret)
> -		return ret;
> +	mutex_lock(&priv->lock);
>=20
>  	ret =3D rz_mtu3_count_function_read_helper(priv, count->id, &function);
>  	if (ret) {
> @@ -611,6 +544,8 @@ static int rz_mtu3_action_read(struct counter_device =
*counter,
>  		}
>  	}
>=20
> +	mutex_unlock(&priv->lock);

You can use scoped guard for consistency.
Also it ismissing cleanup.h and  mutex.h headers.

	scoped_guard(mutex, &priv->lock) {
		ret =3D rz_mtu3_count_function_read_helper(priv, count->id, &function);
		if (ret)
			return ret;

		/* Default action mode */
		*action =3D COUNTER_SYNAPSE_ACTION_NONE;

		if (count->id !=3D RZ_MTU3_16_BIT_MTU1_CH) {
			if ((priv->mtclkc_mtclkd && is_signal_ab) ||
			    (!priv->mtclkc_mtclkd && !is_signal_ab))
				return 0;
		}
	}

Cheers,
Biju

> +
>  	switch (function) {
>  	case COUNTER_FUNCTION_PULSE_DIRECTION:
>  		/*
> @@ -637,12 +572,9 @@ static int rz_mtu3_action_read(struct counter_device=
 *counter,
>  		break;
>  	default:
>  		/* should never reach this path */
> -		mutex_unlock(&priv->lock);
>  		return -EINVAL;
>  	}
>=20
> -	mutex_unlock(&priv->lock);
> -
>  	return 0;
>  }
>=20
> --
> 2.56.1
