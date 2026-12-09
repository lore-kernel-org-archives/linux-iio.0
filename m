Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823335;
	b=C/kBdetL7RChoNi/astRF42VcNNwOEg0vInQfaW6YcBvNWHtYCxtRfAg4A60W8kOqXfH
	 yDzN385fIPClsVbeJMWo7gT1WvnE1Bd3N3Scws23j7IK70vRsaYESsQlRGoDrB2rjmOhf
	 u/qZUCNgdGlDN5La1HrWQVO7g6xw4qRY7wrk++KQ40ifq+5QUzjERnbZr0pzJYBsQ5yeD
	 AOnQyCfpVyqNuDU1BHAp+XC7HkR7VZIf9oC30B2ywSWRpjyqSBDH6BnwR+Qw1KosYkHmr
	 D0Mhs1sILIOFCEgerM19MjP/swUzJ8lzT1mdHCzOhwUbsE7/j8ZaXcw8rGDlU6SZhNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823335;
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
	bh=ZE3uLC0reTzUEMg4PjgWfLNQ+0NEgq0t0o8nMeRXK4I=;
	b=4liBWJkqNc1NPD1A60wLovtlwMuiC6FZZUi7tjlJWxZ1T0Q1GyDQhEkh3U+STcEifMCg
	 KrLMY5WxFdNzCIWonNwwIvIBLS2mHB4KKTMG92z6eKdfwYJcyajIUTAY05aTpx6j0vdBZ
	 N7lNIHsYx+BEIv6cDFn9zJRonqEmCX+Gc7j/4E8W9j1gzJHexr01SN8fn19w7ljagbQME
	 rFpoxA1aXahRDDrBL3UHbBNxJTII+pMxZUE+8SfwmvsM4Aqb+2z/y5vT4NNuBya+z6keN
	 bGQ5o1wtV+yd0NyB15o1WEv2yhsSwjUrXknv4igAqd2jXuZODUZbO6fBVQBp82LsrfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=v0eo0igt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.17
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010017.outbound.protection.outlook.com [52.101.228.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDA3606A31D;
	Wed,  9 Dec 2026 13:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=v0eo0igt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TM4LcVKETNaQrEVpzevb1BbhKhTBrBWLi1dcTmQiPGN+AiJ6qJR1iTnUxmnJz5Z1n4Y5qgNDcPs/gojnnxOCSrMJi2RlOzem5jLPm1YkIF2ur2oZtPiI8ZwrQebHOPVhvqylIsbJObbSdsvqQhpBAbb8liGq0/MDcR0rLTH1VWQVZiPzx7PFDMC/8Zx2EaaBKUN7myNoGCbSzV/Vnj88WREbT4pb9eYEPtyObc3HJ80T5m5+MDNTuQf7kWuOVED99LZxnssba3/jHtoe3WasfrESQOdDfdFsVPHl2gxkSv0Gd63FjYaquOmQHY0CrxBQxseHnJJqbieP4jU5amnwQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZE3uLC0reTzUEMg4PjgWfLNQ+0NEgq0t0o8nMeRXK4I=;
 b=cVcq4je1JmrOQGVfY1Ec93+zL26CXXjUNuHQUIlcg1kw/SNB/HhNbeMkDPdpwv4I3z6K73UjzetRrfGQCwDOMv+WHu0R4i2tR2dvT5AXfyP5ymspcTn+XFeE2ar3gl+W8vsKJpzCDFGbcXQkoKuIxQQ6JP6RGdrC3kh9pXzV68ybRfi0Oc2+7YejycFW4miVvjGlN4/9Q9OpcMrTJWLvB9spvcKUHXXPMXB1ZsdOP9+04jjdWlpvXgLS94iYBeOwyUzIrRjqzWWT3FPXUsp0zc7AU8i14IkTJraq9qOhU3+i43d+f/WxEK+bgYMdzDg12IqcQZ5AY3oIcj2Hz9sDgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZE3uLC0reTzUEMg4PjgWfLNQ+0NEgq0t0o8nMeRXK4I=;
 b=v0eo0igt7+8sl7k0wxYP7SiC5cXqm34u6oIgbU1tEuRjzYsoyT4JmE/X4IBQrOugLF4rhvajbJ4ZF+4eGmuEFhW13VNT4NLrS2KjazftedVAzZDjwBT8PtA+DHRuzRPO5xAVoqeyaqMJzd/Vx1HKW39DGI1HHe9F0wxyxOsH7LI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:35:33 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:35:33 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 10/16] counter: rz-mtu3-cnt: cache function values
Thread-Topic: [PATCH v5 10/16] counter: rz-mtu3-cnt: cache function values
Thread-Index: AQHdh9UBsM8V5HH65EKSJoRizWcR2LdUtJSw
Date: Wed, 9 Dec 2026 13:35:32 +0000
Message-ID:
 <TYYPR01MB66030DF82E673F1EF179F23686552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-11-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-11-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: bef72eb1-164f-4a7c-b41d-08df55f94c92
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|18092099006|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 ToaZ2Lhqywuye7MMbgV57+jeHpmDZMuc+ZeAFcujJu2jAK6jss87YmAVMRfgKokEQ89p/r4I2kMJKzNSOd6CvpYfBZAUlsw+zNzL1DYKGk0LyumX1Mz4fNDd6skcwYenZwFovxw/9N8Uhiah8m8XWM7tBVdufINsac6OlYGLhsAn+v/6VYRqSsz1EWQcobksvdCDZ+fQRclrnEwP8dhCgxFNZGiOY6yHWhUcws4HnnsTCzIKbNttRe0BTbgFx7h/WE4mxjSYRnbYMK/2K4nTKNFH2CJEAHExyrubZEek9fNRkS8Nx0KslzR8ho8hmsdJvFvY5h+yNP6J+G6lIcn/nEcSjBLs9iHAIr0JeF4a9uME7Y2ozF3ucsIDkHDUslLvF3MgHknGgXmvQeZUZk4mIDbmCW8f7tBmixrsy13U706RLRUxz3ofW2d+afHkzfysUk0y64GQiKDNyDLrLASMjX/P4mHMYh3QyrF2B6grKuF6vLzLwQfC2wm8XRNLY9jRyy5HAiG0V/o6vU9EuUi9GIaycTUCW4FQqbdPX5/C9a+vwTPgygCxVRhWGHztjf6oU3jjS9XNNluoHX9VVTAd3bhQjUjZW5r6JI7gJwIbo/FyecIVgoHUkIwx9p3LQT94IuY2F8rrD9qF4U6u/2OA/gW6bIkZdK0wgs3FlLjb870EZQwxWoYsebsZIlVVQ+qwOHia/Mja2y9jpCwsE6uq665kg1KtbGRZzJyVUz1+aR4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18092099006)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?JY96bPji6wO0d2mJUce2O+da1dWJj5H8udmJewiDj5J/6ikMcmJm6InlJ2NY?=
 =?us-ascii?Q?R3fZkwtEQaXfCylkqaCn+KR5G/Om5q0u9kGS/NF4OqV0/lKjZUrNuDbmwIUj?=
 =?us-ascii?Q?ZgcnRkOd98d0jlzlalCoZmAhvO/0EEtmLEgKVIpu+kUNsdxaZFCwqTh8ISJK?=
 =?us-ascii?Q?jMh/Nfr4yTlB3QKypeM60Zn94rsFHTYu8UHSHAOrJ1CDsZ0LVknBNCeYyJt+?=
 =?us-ascii?Q?QYQAPBfxDaQIWEyhUaIKrsTPPszGo4ZjHTQLp9k+QSiiTX6w3329tjF5ux1m?=
 =?us-ascii?Q?P58H4ut5pporxCu2fkQbkyvaBZyvfu8n4BXWbbHI0CMuhRtYVGImUBK+uFhT?=
 =?us-ascii?Q?QVCqggmg/9dClUoJaJ53ad/NbT+FU7CLQ+OCC1dnTkW1vogcjBqDVqgK9Jur?=
 =?us-ascii?Q?ZK2D0owuyLlw2ndGkqfWjpom0PR9LDNkmjMk1XwtOm16hEbix0oQMHJCnZk4?=
 =?us-ascii?Q?qnBri43aAC03x1rGRH57R9EFa+SkXxRR3gdHQfhGIpYN7U1L7nUnIDVzO1Cn?=
 =?us-ascii?Q?YrrBRXjw1xqDaPTIXqy0eV8cvSM7GBQQ9uTBLEf2O6hvjhxwn5q5xIq+yKS9?=
 =?us-ascii?Q?mK6t93n3NSVVE2ktf+fnB029/0+QwZu1ZuuCFt63yyaPSVUC9zEM0bBzRmGf?=
 =?us-ascii?Q?jdVH0Wm7ONgOGOj2XVb3rXM69e+gCyZj4yYw2k7TSI8n3Cxrpsi3ZqJc11xu?=
 =?us-ascii?Q?sY5sTdnNTD888bxONWBejrqTl+2bqeKlgNDbQfhucQx5eG3nOKfm+sfBF1t0?=
 =?us-ascii?Q?isV4iKjMOzTbW1uwWj2tQ2Hoh014T3QtAGPgJYsmFxAtHT0G297NcWG8gdzV?=
 =?us-ascii?Q?88eB+fQ5DD9cMPoaIGSk0Rf4sljkTjnr5jK5C2OoBWWFFpbezd+k5PQ/oxqS?=
 =?us-ascii?Q?+/WSaU2bckrGxsyaXLMVrZE0veAUo0tEekD7q1d98onpNPy2qofwpnwupM1i?=
 =?us-ascii?Q?vd9bU+FmVcrYwn6oWNT1/ZbEyGHVHfCqK40nzIwSAlhRpVllffIn27LRWizP?=
 =?us-ascii?Q?yuT9f2LG4MT//j4puR+ijpExVVxpFdUYh38nA+MbY0UcMzs17g4U+qnEt983?=
 =?us-ascii?Q?4qK0yRdJxaneJMTGxSaStpP3bevxg4yyRcIOFFW+c8roeEj2gnA5VNJup/F7?=
 =?us-ascii?Q?NJVWwSFHXMv/0MT0fYiuyUmYqSDN20jE8YKt3pcUuncV3rvQ/lcR5n4zZB+3?=
 =?us-ascii?Q?3z4tXU+tQ9eXxmQm9SBLho414/UNI5ZinXvStRZ8k6qjaalPgMHyKgisuzVC?=
 =?us-ascii?Q?3c86RRjXClP/Qeg7MpQljQWNDF1oSPMKL2HSu9xnNWmjjNlGCOAt1kRWmII3?=
 =?us-ascii?Q?65Q4okEyTMLbRJtPbKqkynHVtWO8DvhO1EFTauUbmEabA32U0CLHKmeGNrd2?=
 =?us-ascii?Q?yepr/+/+jue6DZ2Jp4DchSQmTlmz5W1mSCPUoE+lER6BlJ1RzAKqRXMCnMbZ?=
 =?us-ascii?Q?iuOP5HS/h1fnE7Mrz46RdbeWcPFmyPWatoQpuEDaKCmiQDrCR4Sm6PpoMu9v?=
 =?us-ascii?Q?BYDfFeU3yv1dsRLWGHKP1DoW+/bnB4IBHHvI/KZ0UYCoWpQT+iITxxT3JkXY?=
 =?us-ascii?Q?4hEzaPUFwlX0k4KE+Q1UG9+Q+xDZqj5Xkn3JX+L+AcUxgXeGFLPBsW9ylut2?=
 =?us-ascii?Q?h8Dp64EVzFUO8mm0YGfAJ4ZejfSllCx5GAFaWOp+Qnw/4TPnIdC/pfjOJ0R/?=
 =?us-ascii?Q?RyhDpW120YmLXbBCFXG119NqOW/xLyX0VP36uniNcDrpDjhLnZf1JSzOCDg/?=
 =?us-ascii?Q?uvFOXRqnug=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bef72eb1-164f-4a7c-b41d-08df55f94c92
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:35:32.9429
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wNPAl1XzL9dqF6rzYNkLLQRc0NjehDyoR+YV+T0TNblQIez8UjXjx2bNcFj5Ra3LeltqUcePaUsPO0CrF7XtlsV5zWvc6lqLc+PzLVA+1O8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 10/16] counter: rz-mtu3-cnt: cache function values
>=20
> If an MTU3 channel is used in a specific phase counting mode, when disabl=
ing it and enabling it again,
> the user set mode is lost because the timer mode register (TMDR1) is init=
ialized to the default value.
>=20
> Save the timer mode after setting it and restore it on enable.
> Use the cached value to determine the function in rz_mtu3_count_function_=
read_helper().
>=20
> Avoid writing the TMDR1 register when the count is disabled to prevent wr=
iting registers without
> actually owning the channel, as the busy check inside ch->is_busy can rac=
e with PWM operations.
>=20
> Since runtime PM is ensured to be resumed if the count is enabled, drop t=
he pm_runtime_get_sync() and
> pm_runtime_put() calls.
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
>  * add struct rz_mtu3_cnt::timer_mode documentation
>=20
>  drivers/counter/rz-mtu3-cnt.c | 35 ++++++++++++++++-------------------
>  1 file changed, 16 insertions(+), 19 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 167213472e0b..f5e5bef27445 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -68,12 +68,14 @@
>   * @count_is_enabled: Enabled state of Counter value channel
>   * @ceiling: Cache for ceiling values
>   * @count: Cache for count values
> + * @timer_mode: Cache for timer mode values
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
>  	struct rz_mtu3_channel *ch;
>  	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> +	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  };
>=20
> @@ -218,17 +220,11 @@ static int rz_mtu3_count_write(struct counter_devic=
e *counter,
>  	return 0;
>  }
>=20
> -static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *co=
nst ch,
> -					      struct counter_device *const counter,
> +static int rz_mtu3_count_function_read_helper(struct rz_mtu3_cnt *const =
priv,
> +					      int id,
>  					      enum counter_function *function)  {
> -	u8 timer_mode;
> -
> -	pm_runtime_get_sync(counter->parent);
> -	timer_mode =3D rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TMDR1);
> -	pm_runtime_put(counter->parent);
> -
> -	switch (timer_mode & RZ_MTU3_TMDR1_PH_CNT_MODE_MASK) {
> +	switch (priv->timer_mode[id]) {
>  	case RZ_MTU3_TMDR1_PH_CNT_MODE_1:
>  		*function =3D COUNTER_FUNCTION_QUADRATURE_X4;
>  		return 0;
> @@ -260,7 +256,7 @@ static int rz_mtu3_count_function_read(struct counter=
_device *counter,
>  	if (ret)
>  		return ret;
>=20
> -	ret =3D rz_mtu3_count_function_read_helper(ch, counter, function);
> +	ret =3D rz_mtu3_count_function_read_helper(priv, count->id, function);
>  	mutex_unlock(&priv->lock);
>=20
>  	return ret;
> @@ -299,9 +295,9 @@ static int rz_mtu3_count_function_write(struct counte=
r_device *counter,
>  		return -EINVAL;
>  	}
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
> -	pm_runtime_put(counter->parent);
> +	if (priv->count_is_enabled[count->id])
> +		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
> +	priv->timer_mode[count->id] =3D timer_mode;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -394,8 +390,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_=
device *counter)
>  	struct rz_mtu3_channel *const ch2 =3D rz_mtu3_get_ch(counter, 1);
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	/* Phase counting mode 1 is used as default in initialization. */
> -	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
> +	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
> +			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
>=20
>  	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
>  			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
> @@ -413,9 +409,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, id);
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> -	/* Phase counting mode 1 is used as default in initialization. */
> -	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
> -
> +	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
>  	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
>  	rz_mtu3_set_count(ch, id, priv->count[id]);
>=20
> @@ -644,7 +638,7 @@ static int rz_mtu3_action_read(struct counter_device =
*counter,
>  	if (ret)
>  		return ret;
>=20
> -	ret =3D rz_mtu3_count_function_read_helper(ch, counter, &function);
> +	ret =3D rz_mtu3_count_function_read_helper(priv, count->id, &function);
>  	if (ret) {
>  		mutex_unlock(&priv->lock);
>  		return ret;
> @@ -831,6 +825,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *=
pdev)
>  	struct device *dev =3D &pdev->dev;
>  	struct counter_device *counter;
>  	struct rz_mtu3_cnt *priv;
> +	unsigned int i;
>  	int ret;
>=20
>  	counter =3D devm_counter_alloc(dev, sizeof(*priv)); @@ -846,6 +841,8 @@=
 static int
> rz_mtu3_cnt_probe(struct platform_device *pdev)
>  	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] =3D U16_MAX;
>  	priv->ceiling[RZ_MTU3_32_BIT_CH] =3D U32_MAX;
>  	priv->ch =3D &ddata->channels[RZ_MTU3_CHAN_1];
> +	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
> +		priv->timer_mode[i] =3D RZ_MTU3_TMDR1_PH_CNT_MODE_1;
>=20
>  	mutex_init(&priv->lock);
>=20
> --
> 2.56.1
