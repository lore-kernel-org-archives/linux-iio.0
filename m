Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206005;
	b=C/Rq+k5Is6IdiSnxoFYk3EwYBijegHGiglER+WjgdYu+aUZNhyOUF2X64YMsS1Y0Jkbe
	 N+aP4THFrBtCDR+p4pNOoYfsaQ7spJdW/FQQkCsozf+0ajlETqghreqq09ecP7umaV/Ne
	 PmcVWHnEQRA7mphWgozFHqIrVep3zo6JTea0KyZkl4X5xwGlHisTpl5TzsGXemvmA/aZY
	 jswE2zLpYOSsrlU/LLLWXIC9hQ856M/6YLFR6Ls4ufQA4XKT4JkS5mwvAwNEcDdNXzO+D
	 fcIdlM1hkYJan7AaOD86ZpVkhh5cYNKsufC1t4Iy6Ps1NWgb2MmMDhmor89fSbwBXmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206005;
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
	bh=MGxB75yQQDRTv6v033wo0jncqVJYILwSWIJUcfKPssc=;
	b=U3bLRKiIR9KJBX7/l07cgFvkj/KhG5iBMn8581VYis8xf/Ea70xmIxKXNWB9vgsRVZUj
	 UYEi8gTSH0AND3mS+wPxezOfA1Ww8gGAitQnjkA9ObNj03nDIG8QZ5uGsP//ZyWxvw3zZ
	 dMXhlPcx/3xEOlrV6ad2YENFO6f7hYu2aTzv0sTkKHm/gwuCgA8CwgfYUta1CkLUDLo4I
	 Ix1ha6YsVofMz49H2Wp2Z4EZ0qYBoslP3RCLuflWcdCns2IkGliKktaghM9Pi+tiTKLQd
	 3xlvadKQnmZUU8T7B6UrLjZtx5TJlIsF8IKryUZ3b+tYg6OtYmBMLJ22FON2IY6WqNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PbVfaazV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E269C606A32C;
	Wed,  2 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E269C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PbVfaazV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SlZQ7BgT/3H0TmQOOUpgM61JH4VKCpKufHxmFsW3MTNKa/wVUbU4BEkR7BvwGreLY6jswh+MsEYhbBachdmuY779Wu6ghc2AT1KWmtwbvI5MSYfRdqufAC5CAR5ZS15zK5fPBrWsV1sHD6aOLURRhP4+A1OrYQqYM17/STk6SnH1pQ3B2drJ1CNmzZDUPpWDQKi84SUV7IJJzciy7C3Zt8EfA4wyygYuNZrBYAoBT8LqdVnQJca5qlS7bAdT+AsQFYpc5W1syN3fz5Hu+3B52tF6jxkGpG+WzpZ3qy2kshV14zO8UVPbylwNfGk8hSvuLxQTxbFwQcCpUlkkrs9Pbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MGxB75yQQDRTv6v033wo0jncqVJYILwSWIJUcfKPssc=;
 b=jEi1HaqJjs5T68JC3XP5zbknkJtJ7jmgKAbi7wxLcO7Ka1/4RkGazWoOLMWwwawCYq7FAAh1uIrcToRY+76mncUsiq1gjAha2z7lCkicmtQz3BC8x99m13V/VB7Uj+VJvVC3dReJ7Ue3JQQVObj2AmzQV/20A1sSnceELshWHZRuWzR7RNVTNXf0rdqIoWtwffVcI+RJWiz/oEuuBVjSAAKWR4nF2RjoDXXwZsAYO6QKvG1ymP+Yw7eOZtEs20tvOGaV6P7lpXLKL7zjDH6IFn6aL9+jIVOr5N+XucHqLUdMLEOHddiHq4n4PfvIaUiGLuzsjsmKfbDOr7uWgp1DfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MGxB75yQQDRTv6v033wo0jncqVJYILwSWIJUcfKPssc=;
 b=PbVfaazVs2jttwMtgEm/ZPNuIXJOlWGq8piKm8ddYv8JYi4Kqfu0j1t6hH3ACEAjXe7jr//tZf4kcwC0NZEoye3wmGB7DqbvNi8o5srCibx3IhpFt+YEhQ4q6T63MmTb7dXKPM7eg5pfRHSSJXgKvHHvSWfzEpr9N83CnPIoh1k=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10666.jpnprd01.prod.outlook.com (2603:1096:400:293::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:06:41 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:06:41 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v4 10/15] counter: rz-mtu3-cnt: cache external input phase
 clock value
Thread-Topic: [PATCH v4 10/15] counter: rz-mtu3-cnt: cache external input
 phase clock value
Thread-Index: AQHdgd/2zmudiq6jfEKgcxgRCpQwy7dJhQVg
Date: Wed, 2 Dec 2026 10:06:41 +0000
Message-ID:
 <TYYPR01MB66037B9100BE6FB88673BDC8864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-11-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261201220257.647022-11-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10666:EE_
x-ms-office365-filtering-correlation-id: c40bb585-4b81-4c8d-92b9-08df505bf613
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 fnCB724HSf3o2QtkNtTXlGl6ImK9mCXOfYNHS8WyF+J5uNgLWkQDJbel45ShW05VUuCW5D+G8yt2wXWtbfb1YGF7wqvNjH9enElj4o75fCZvwUNdIoO3enL7z7m3fzA19paU39cFxqrbSQr7DpsMpccKYWahpBysVW7vqrCviI5AOwECcwUcJ+VLv9031kLy7LyHBg4uVb4ePNTyyKX1FXZqgijRrHnYqM5A6bVlRudm+3tOy7Fk/Wi99MiElbFsunNr5zX9zuc3DcA/fcUB2vfDmr0WZLeCDJjpIuI+N/oBXqgqEo8UchXDxw1Dzkkm/OLKGvkjKnJHK0QkcWmlvtS1TAl2zGqtZBULX4hUtiJT6YRtEEcv1LL0OaJeMqolGE3lgnTbdgMdg+pupLAmZ16Bp4Iu1ChGfhXdb9SCHl4qo/FQjotSL5gja5rMQLUXJk4JO2UpZtDidzE1kbNwGWhtylUmEOj+Uhps9lhF7F4yBxQdXb7nTtnCkxx1+PO6FSUtRCGMyDQ4s93XGxQbO9v6bebO28LBlqJtZVBcvKOFEKCL+B0Pnkg+OmOlpRyAv9rIBePiEsjUbAEENR2gKGkl/v1+lhYtlRyXre4rJbByX23Nxsu3FbofQHfVMYyerBtOPKRiPelFsi1A+gqVd4gPfCSBXWM9qrZrh8Jip1SX6dEqRfj7P2emkTK7PiIgHndvIGZsR6bE818I5ISaTYDijtbyeY6gEmQ9J2DaDMk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?7iUlXqIownpUHO8HMzNkkiRdVszIUPrblCjryNGKDMgsZmEfZyvnm78wwdXT?=
 =?us-ascii?Q?IKvZOuEeUqZ6WlMQ9PWnbsWTc8rHao/CP4J8/V7A9ABbu9wQTcPVPz5lZInR?=
 =?us-ascii?Q?osdfNCIXVP3vT6pw89wRJq4EHQ7NTtRTMiZ6+TEMD3kaw6qBc6somftGgEsX?=
 =?us-ascii?Q?la3ydcIdVmCvfpXJUjq7lrG8zrgBTFpoynIjqQYjoyFdsEFg+DBi3fw63UoN?=
 =?us-ascii?Q?meTLwIJbm2wKjSwEHfnPi145bT0h/Ka86HFtW4rdqr43GMbpWvjXS+HbYU9a?=
 =?us-ascii?Q?E54M+CT28HaP3etKq0d01ugIyxyLqnguQjW/gZQl/UDL2y+S0KfGPz4xYyYc?=
 =?us-ascii?Q?97lbWagUgNb6k1AGk7DMv8VU3rUF/7J2wdBGr9hDgPgHYDZShawjTllrdYsz?=
 =?us-ascii?Q?s/sbJPafNuYj+r6QiuwFQffgCsgOS+5Z730JCI8ObYplzZJzHG+3h34X22Qk?=
 =?us-ascii?Q?EHrTgbk6AmGeLT0Kp/8PSjoHwsX/cnyjXa55qpjR3rQ5t3HSeU6PZK88NIxw?=
 =?us-ascii?Q?wOzn64EMWMTPGi+yjUb6n+UTxqO3zAtJwOnVwDYII2/1AcOnzYVnFzzUQEX7?=
 =?us-ascii?Q?CnzJvsQtMS7FQa1HBXOQcj3H03i21MD/nZTx4qCQGjaA2TSaOfzKANk+2/yy?=
 =?us-ascii?Q?baCHigsA09/1Ishu/Pbt2AL1egBlexw1Ud867FBNFHy8wahplL6DuyQP1C8H?=
 =?us-ascii?Q?tjn7QEblelXRoXED1KvZ71ntFVKmbPUzGjJCTKypappk1W9a76PcX0jp2Ley?=
 =?us-ascii?Q?Rt+wG29wVH2mbpW+DcrJObl8QZVnsbsSGZsWFtjZmhibBLK/7IQc6zQkEwIK?=
 =?us-ascii?Q?tvS2CWrdKqdnV17KgznHhc8hcoPQcHM9CX2CBLTw7JcHo3j3BbL5NNxckA2h?=
 =?us-ascii?Q?mHhRB7iq/QUBBcpk/vLBkWMiiRBoRY0GdwCfo+VFK07X13BZ2O2LMGnlMxhx?=
 =?us-ascii?Q?8eGtwui03EXrHuvFFkOVm1KxwehW0t8+26WBRQ3Tntf723KTqcm1/PISPGiq?=
 =?us-ascii?Q?XxfXpXkOLl896oKnxlldobiIf6XQepQ9GTG0GT0JrR8kSgeu7MWLDdBGN0b1?=
 =?us-ascii?Q?t8DF8x510Vapg572GvcEvHc9nc8sw6n4pUFkd+IMRXeHe7rtgExF4f0yEgHu?=
 =?us-ascii?Q?R5vFt3I09cvZ5na79Puat9OxQ2t/yc1pJ1N8GhaJRTyExWYd+58IKnbCujFa?=
 =?us-ascii?Q?3Bs5RUVEehnJpZmAw4LsZYF2ohmQzdv42SGWYZ7D3Edwb4Bm0WCbjeLn0O2i?=
 =?us-ascii?Q?6D4TvMbJsJsqykkNx/0c5tOdfgDX9o8KF+0Oh9Th7n8WkWRaR2irTkPHugQK?=
 =?us-ascii?Q?deSkJnC/3sZVtA4QfFPlBGU8sD7fVSHYRsclVEx76jXnd1EgnlIaVGnAme/S?=
 =?us-ascii?Q?RSnMYdVyta25z5ZXbXV7UNRXPrCwJpdoD362XD0msH0c+W8/O1wuWUC2+I36?=
 =?us-ascii?Q?wqXolSTtDM2OBpk1orHtEv/tsOBr2NzwvVkQmdE22ffqzs5EvOnOAXVoahrW?=
 =?us-ascii?Q?TchFFUmPGduCoKjqjiXlYHWh1EABTpLSbd+HOJUkUH714FGuwPQJYPPK5aDu?=
 =?us-ascii?Q?XzlcmmKdXyaHAsOUaPi60VYqzYfJLUt/ZQhpxrTKrAf9pdcWgyDviCuyW79n?=
 =?us-ascii?Q?uTkil2IJmP904Jlwv/j5PdufqWoPuzWcu9bDvMmcybtoNoa1zwhe0+Xvd3Yx?=
 =?us-ascii?Q?WjApCZ9cgIrzqoD0IZgcOyQKaUOVPU5snJnx+MfVPz2dULgiWor6AkH0/9Nf?=
 =?us-ascii?Q?dgzQ3SdWnw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c40bb585-4b81-4c8d-92b9-08df505bf613
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:06:41.0422
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HO2TWsL80CTumknoSLgTNRVD0WuRZlcvEUERx5/IGCgwx/hhUVkQ44afmStv6wLNrupDtfq4fJKXwx43xwhpT1k1IgpPvmPS22qqIVw2nrs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10666

Hi Cosmin,

Thanks for the patch.

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 01 December 2026 22:03
> Subject: [PATCH v4 10/15] counter: rz-mtu3-cnt: cache external input phas=
e clock value
>=20
> PHCKSEL selects between MTCLKA-MTCLKB and MTCLKC-MTCLKD pins for the exte=
rnal input phase clock.
>=20
> PHCKSEL only affects the 16-bit count backed by MTU2 and the 32-bit count=
.
>=20
> Cache the value written to external_input_phase_clock_select and restore =
it on enable to bring the
> external_input_phase_clock_select sysfs entry in line with the other entr=
ies.
>=20
> Initialize the cached value to true, matching PHCKSEL's reset value so be=
havior is unchanged for a
> count that gets enabled without external_input_phase_clock_select being w=
ritten explicitly.
>=20
> Always use the cached PHCKSEL value to remove the need to access register=
s while counts might not be
> enabled.
>=20
> Only restore it for the count backed by MTU2 as changing PHCKSEL for
> MTU1 does not affect the pins used for the external input phase clock.
>=20
> Check if any of these counts are enabled before writing the new PHCKSEL v=
alue.
>=20
> This prevents writing registers without actually owning the channel, as t=
he busy check inside ch-
> >is_busy can race with PWM operations.
>=20
> Since runtime PM is ensured to be resumed if the count is enabled, drop t=
he pm_runtime_get_sync() and
> pm_runtime_put() calls.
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
>  * add struct rz_mtu3_cnt::mtclkc_mtclkd documentation
>=20
>  drivers/counter/rz-mtu3-cnt.c | 36 +++++++++++++++++++----------------
>  1 file changed, 20 insertions(+), 16 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> dc9b27461043..4b13716d6cb7 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -69,6 +69,7 @@
>   * @ceiling: Cache for ceiling values
>   * @count: Cache for count values
>   * @timer_mode: Cache for timer mode values
> + * @mtclkc_mtclkd: Cache for external input phase clock select value
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
> @@ -77,6 +78,7 @@ struct rz_mtu3_cnt {
>  	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> +	bool mtclkc_mtclkd;
>  };
>=20
>  static const enum counter_function rz_mtu3_count_functions[] =3D { @@ -1=
78,6 +180,12 @@ static void
> rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
>  		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count);  }
>=20
> +static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool
> +enable) {
> +	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_PHCKSEL,
> +				      enable);
> +}
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  { @@ -390,6 +398,8 @@ s=
tatic void
> rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
>  	struct rz_mtu3_channel *const ch2 =3D rz_mtu3_get_ch(counter, 1);
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> +	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
> +
>  	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
>  			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
>=20
> @@ -409,6 +419,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, id);
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> +	if (id =3D=3D RZ_MTU3_16_BIT_MTU2_CH)
> +		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
>  	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
>  	rz_mtu3_set_count(ch, id, priv->count[id]); @@ -570,17 +582,13 @@ stati=
c int
> rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
>  						    u32 *ext_input_phase_clock_select)  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	unsigned long tmdr;
>  	int ret;
>=20
>  	ret =3D rz_mtu3_lock_if_ch0_is_enabled(priv);
>  	if (ret)
>  		return ret;
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	tmdr =3D rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
> -	pm_runtime_put(counter->parent);
> -	*ext_input_phase_clock_select =3D test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr=
);
> +	*ext_input_phase_clock_select =3D priv->mtclkc_mtclkd;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -596,11 +604,10 @@ static int rz_mtu3_ext_input_phase_clock_select_set=
(struct counter_device *count
>  	if (ret)
>  		return ret;
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	rz_mtu3_shared_reg_update_bit(priv->ch, RZ_MTU3_TMDR3,
> -				      RZ_MTU3_TMDR3_PHCKSEL,
> -				      ext_input_phase_clock_select);
> -	pm_runtime_put(counter->parent);
> +	if (priv->count_is_enabled[RZ_MTU3_16_BIT_MTU2_CH] ||
> +	    priv->count_is_enabled[RZ_MTU3_32_BIT_CH])
> +		rz_mtu3_set_phcksel(priv->ch, ext_input_phase_clock_select);
> +	priv->mtclkc_mtclkd =3D ext_input_phase_clock_select;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -630,8 +637,6 @@ static int rz_mtu3_action_read(struct counter_device =
*counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	enum counter_function function;
> -	bool mtclkc_mtclkd;
> -	unsigned long tmdr;
>  	int ret;
>=20
>  	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id); @@ -648,=
10 +653,8 @@ static int
> rz_mtu3_action_read(struct counter_device *counter,
>  	*action =3D COUNTER_SYNAPSE_ACTION_NONE;
>=20
>  	if (count->id !=3D RZ_MTU3_16_BIT_MTU1_CH) {
> -		tmdr =3D rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
> -		mtclkc_mtclkd =3D test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
> -		if ((mtclkc_mtclkd && is_signal_ab) ||
> -		    (!mtclkc_mtclkd && !is_signal_ab)) {
> +		if ((priv->mtclkc_mtclkd && is_signal_ab) ||
> +		    (!priv->mtclkc_mtclkd && !is_signal_ab)) {
>  			mutex_unlock(&priv->lock);
>  			return 0;
>  		}
> @@ -813,6 +816,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *=
pdev)
>  		return -ENOMEM;
>=20
>  	priv =3D counter_priv(counter);
> +	priv->mtclkc_mtclkd =3D true;

Can this also read from hardware registers rather than blindly
assigning to true as it is consistent with direction read in patch#11??

Cheers,
Biju



>  	priv->ceiling[RZ_MTU3_16_BIT_MTU1_CH] =3D U16_MAX;
>  	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] =3D U16_MAX;
>  	priv->ceiling[RZ_MTU3_32_BIT_CH] =3D U32_MAX;
> --
> 2.56.1
