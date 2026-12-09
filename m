Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823384;
	b=vC2ubAVfd9Mvk69yUeb5Mxw8+5JP/nhUzBATd1LGS81Tc17jQQeoY8wEGNSizVxo5NhU
	 lI7oAZYrrrXINMRSzTa5O3r6hYpaaG6MbW/qIktPvbz+1NjzfomAhWNByet2PjtLtnNgm
	 yDo997iAFtazr/4kJkfl+lUldtNp+2JZv8TSahUVxuMf5CxfVSigmMjk8Beft+0rMJbL5
	 tGcRo+zftekbDWXDjn2oVs1uYET7+zUV7K1PgiQ5IARL9axpQjPN2ASB5f/OvhjqrzuJr
	 TjHLtCjn1aMN5njj0XqJCXU5JExJhJiuMe5rlldL+Ga7PJwPqkkyYh0Mze9sa4NvOJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823384;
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
	bh=EQFptVYngk9dO42vqzPiEekFZN+hE5+vHBdzatAdu1s=;
	b=ik5iu4rv80fjwSXvzrX8CcwU0u0qdOe77CPQUHYBJq8RCFc06vp4MLLAbVwMvrrC4pVp
	 +My7xfadV86jIZ7Dm7+7OdjIm0TRboNaJG842WP6un5c/6ctv47BNhVb6TI+YIHPca/v+
	 zLH+3rvTNPZpHKCR0ovCpwT1IILGXa8YseOAEOVOd0N70CGIgVJbgoBxVmMd2ilcd6iIG
	 o7+DTkAGLNFIAWFMCUNK0ScdI7RslFD2CEITC8bkekZtT0RoIoTbyJXEjjycZzPG8exrD
	 KGdyjDGqKdKjnoQ+fiY1zTqnj5Bw1c2QZbeoxVlYYTEvInVBwTsms2bemvZD41mgihQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="EojY/VjO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.33
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011033.outbound.protection.outlook.com [52.101.125.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C0D606A31D;
	Wed,  9 Dec 2026 13:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EojY/VjO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RCc2mFRVxSjIoP4oFTcGBxBh52/ruDjQqVNw4qhGpurGTxKVIRlfPl9ecztcJrF5EjkP9ByKGa4Rz/TgxciLLzEiLPlcPhfzv3FfGK/pKYRDBAp+P4YnqajlbEBqkkIPaci3BqcIpxf53L+AM3CQz2O79iYbnGAx5rgzH/oVq0GhR0ovfZ+oaW78UXNFwAv557+kL1ugXu/KzvWHzDG2uiqHc922zC/T+37zfJHq+LxIhXLHuo+wYGrhzN6DmrNHaKlWYntS6dcS2R6RyS0A62tnoajw0n4948pNx7YELtrH/7xPEwM35iBk1HFInZHiN2t+3qlc3tSVN3jAqkPt3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EQFptVYngk9dO42vqzPiEekFZN+hE5+vHBdzatAdu1s=;
 b=t7Z6abTXdSR6wylW+gUmTBuL9UY75QKRzSdq9TW5YAft7upVlJlQO+cXHw7gwQLoyZyjBa+oxKjr9VYiXP7Rp6P3as5eEwyug/qMIFzKVCwryjG3Z1qCXg26B4lcXr0oOFtO13Ynv3FPKWpJEFYIcc4/iY5zIBSasZWu99kYNhg0wByQTsjVRA99ENqvyg9Dp+BZxss56EgmGKsAXgOgi2Gv64niqDmAQn/EJf5j+SBpMgtCkJAQwsmHb0GR1satfM1KxpEBaALHVStSEbZ0kgNB/4UeJPRkafjejmwHAu9/5ZX7sJYfABYT0v0qqHc8zXP8ZyfSC6zSfmwnvM5jmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EQFptVYngk9dO42vqzPiEekFZN+hE5+vHBdzatAdu1s=;
 b=EojY/VjOClDl2t41uf742Vrj5rEPAjsEaPzXwl7QpgsgWaiH7yC/xB4ta9Vfd2hD6C9gtVjQG7fRzSKL90e9Irqj1baU6QEzb7b5kzQhRSYO6v3hwdCxL2qlH66rAaw6SuYPF+aBGS/KyawmcDTZ4xrerJqLH8PWfF2KORKRF48=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:36:21 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:36:21 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 12/16] counter: rz-mtu3-cnt: cache direction values
Thread-Topic: [PATCH v5 12/16] counter: rz-mtu3-cnt: cache direction values
Thread-Index: AQHdh9UFr+z9OD79zkqeOqJSE/JF6bdUtM4g
Date: Wed, 9 Dec 2026 13:36:21 +0000
Message-ID:
 <TYYPR01MB66035A4DE8995088AB8C898B86552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-13-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-13-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: d619f890-6f9f-4ed3-6040-08df55f969bb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 Dmyk5/NznEOZwqcN5uLcX2p72K9V28Kd1Ah2CZGC4tKnZ9d1aJdndjhtQHXDCCIifbyoF/f5kGvYS5blYYscpLC1c8x9155e8ohEAIudaVovPCg2687M0jec4PdfwsKo7jh9yaDvwc/BCxJADouB6Pz9/u7DhBXne48+nm7ZIx9N/ddKMVBsM6BI/kUxyLtWqBdRknVVtc8VZ2ZpwefqrfoA09yVNvFsph3TdBSpk6czyrw9dzNCSq8CaoAnSKy2ycrxw/+6EsDgSYZpKMTHyVPgF9WwgmtePrcrrVj9vnr9T+aA5QxtwLo/rjFlkYWRieXFAFF6MjYMOMNat9CYqeffdlH27PGh1fqp55JxrjcP82vBQV+sZ4Hp4JZ3gD+R8NmemNNKLmkYx4NfHpC/6sciphjlwhP7Se+1wdN8MAC0FEFJBShU0l05CEVDBhon2bItcRRztz1Q2B1i83fOIwi/j8aUtfljsdC52Ld71ifmGepJfTQtYcXgqmuhfKeYYTldGbu9JLU1ES45FzJXY25jbMobnllE7yGNDyKHJ3RR27rF2peDkeCjp+TTO12vJ/Hr+b62hijLwgCKTQl81fGsazkXCWxOihGvGfU7W81RXpJ0r3AzjGrfrhPI0pYJdWrGCL9UBypEbELcCcIxRF3PBvJqRHhkbB+UqELtgo1s7UVIfjfl80/vUqo6H1HQz1VxVNoED4qtPNjgbdFmyWw63n8CYG1GS58VBMwH32Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2pZeD/DWoPSghP2zlOJcxvotTdDSV2Fnk2VVj8BYD4V7cMs6GC26zdahNjyD?=
 =?us-ascii?Q?zrYWM49QLQ/e7ykxDo2ppHbDoE8EjojiPS9byo5p7oZHM/hak5tO8scW5sJT?=
 =?us-ascii?Q?3GPTQ+it10jqxTibUARKqJI0hPbcHM/NbJTHD3iQ6vgfSjGf21GBR0Sz9urG?=
 =?us-ascii?Q?iyejlMlaXA3MZ1FCjf2UszrWLGl7vZyS+dVwYsm1FA4OnlMZN55g7ix9kFWe?=
 =?us-ascii?Q?8de5JUf1CQAK6UcVw1ix0CVYSe/YMwvEtDfl4DStlBxKA8t4rxsxzwkO5f0E?=
 =?us-ascii?Q?eFWGFlp7MML/WO1vEyBIg2ACPLUbXGyP+BYCSE2ANZjLxzH6JEgXejqaH3Sy?=
 =?us-ascii?Q?cocliZhBnycXdRjP5lC7RgeqFJmT72cITm3iiy1n/XbOIOAycSVHSOjLwZxF?=
 =?us-ascii?Q?Wu7iFY/PPvBtREjmTSPeoPfIimSLy3XW6LLMA7nx1UMJMtjt5Zir24uIWzoZ?=
 =?us-ascii?Q?iQGrzHhMsCUsMZWrO4KiHMHrr/0ryTLIkC0g0ha5ytxAiDwHlETxF5r9K516?=
 =?us-ascii?Q?Ycl3iNZaUxTwofgOF3zkQdxosmzZzySBWXvC3qVxASIh8mbow6OOo4v2yFnK?=
 =?us-ascii?Q?z0FvXybSkmdcftgcLnPO8ajoNmwuj8EImv/snUfIgC8ib4edyJ/zGo1XqziH?=
 =?us-ascii?Q?zCmxeFyBkIwZVjozRBVDrOuW39TlK2WYCrzPUmki7qWnQmiG/0VEoAAVbExo?=
 =?us-ascii?Q?98ABlOvkdNnrEAXatWW1OzRicz06ZmgdWvpxUt9c2ABao4aGFWcLftldfbdv?=
 =?us-ascii?Q?NhSQIJE6BnzO+eUrOObalHYc1fRDR98qcM8qzNFCWU0R85IQR3cPWovMRzta?=
 =?us-ascii?Q?YPEr3VJpDD6/XIFGKmdKlyZWcMRuIC2NymuDmArjg1q0rw/7gzubYvIGyI71?=
 =?us-ascii?Q?XbWKR5KVSOCg38xO8Hp+AbsjY82LN1mXmv/KHQ5eowECKRPp0RNYAxJjayy5?=
 =?us-ascii?Q?GrgF8IsVv+cQFZDZ/3UBEsA2i4tXlGIENMRTGpjRQNzpCu6unHxjQjTNq/Is?=
 =?us-ascii?Q?awgLvk0FSE/R3vdYtgWEi7ekwGXSkP473geQc3tU5lzk0QpItAYqhVXQppxl?=
 =?us-ascii?Q?6q0Eua5ptQdGkMfYKoAXdEkayx/ZvKapK+fceDJxnaLPGadcK4Cx7dtd2iS0?=
 =?us-ascii?Q?zGFIWiJFFUCI+KYovBkhuhc9XFc/5fwEzThXtCDgjErTEPxLqkPW6hAjWNgw?=
 =?us-ascii?Q?tVRhpu0QimvtNf9Yl78lZ5xp5aCEyKHgi8U4K00O/OHzV/BHT8ylMTgHSxgg?=
 =?us-ascii?Q?3vDfdB/2WuWF+O8uQZ9PbcdVPcrJhHmDrr7/HN8llHcpSxeiThdgwztCbcIB?=
 =?us-ascii?Q?iwgEd+70Y70mMLOXo800aLAVdDzsykZNGb6Xa5EcqDDWH6l7flg1xzJaUPIc?=
 =?us-ascii?Q?lT+2s/GeFRQ+VADMxODm3vKhAqut1jbLmn/F3958E5XN7EPeJDdESFzCBJ1N?=
 =?us-ascii?Q?0wA28eNXx/JTvxqEI6uIkteEvul9hw2+zWKk7C56jzFyPMePxD6FBbXF5MqD?=
 =?us-ascii?Q?PZMexVDnHYBCgRb6NQI060olc0Kq1ZfZSWD1+JYmPw8k9CMRfGVM10+gdge3?=
 =?us-ascii?Q?JZ/SLCJx+wVFywwCqBgiNnuyGxZd6EjCsV6CUx1FwiDCz8Zm/qykGYzFoRN7?=
 =?us-ascii?Q?mL4OhwhTtfda5utRh0wE4U7jy7N3kZNJmA0AsROxGbI+V9hSCUr/n5BTWkP1?=
 =?us-ascii?Q?kJ44QEW0XLIQmjK7fY3ivhjrbknOHR0Ddt8Al3a8wazo8bL/LFh001fSjxz7?=
 =?us-ascii?Q?F74zHAhe0A=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d619f890-6f9f-4ed3-6040-08df55f969bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:36:21.8439
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HYOPS6gtxV/L60L445fAoBXJEwXTaJQKUhxtJu5WoKnctDaomUsOTlq682O9jNAbHjLCdoY0kBWHvBj2QXo+X3V6IU6wQ6fBPnDa0qfaBIE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 12/16] counter: rz-mtu3-cnt: cache direction values
>=20
> Reading registers without the count being enabled is an issue as the
> ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
> with PWM operations.
>=20
> Cache the direction value on every read and on disable, and return the ca=
ched value if the count is
> disabled.
>=20
> Initialize the cached directions from hardware during probe.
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
>  * read directions while holding a runtime PM reference
>  * mention probe initialization in the commit message
>=20
> V4:
>  * initialize cached directions from hardware in probe
>=20
> V3:
>  * no changes
>=20
> V2:
>  * add struct rz_mtu3_cnt::direction documentation
>=20
>  drivers/counter/rz-mtu3-cnt.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 4aea8eaf7fc1..98f64c2cd6eb 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -70,6 +70,7 @@
>   * @count: Cache for count values
>   * @timer_mode: Cache for timer mode values
>   * @mtclkc_mtclkd: Cache for external input phase clock select value
> + * @direction: Cache for direction values
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
> @@ -78,6 +79,7 @@ struct rz_mtu3_cnt {
>  	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> +	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool mtclkc_mtclkd;
>  };
>=20
> @@ -193,6 +195,13 @@ static void rz_mtu3_set_phcksel(struct rz_mtu3_chann=
el *const ch, bool enable)
>  				      enable);
>  }
>=20
> +static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch) {
> +	u8 tsr =3D rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
> +
> +	return !!(tsr & RZ_MTU3_TSR_TCFD);
> +}
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  { @@ -325,18 +334,17 @@=
 static int
> rz_mtu3_count_direction_read(struct counter_device *counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	int ret;
> -	u8 tsr;
>=20
>  	ret =3D rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
>  	if (ret)
>  		return ret;
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	tsr =3D rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
> -	pm_runtime_put(counter->parent);
> +	if (priv->count_is_enabled[count->id])
> +		priv->direction[count->id] =3D rz_mtu3_get_direction(ch);
>=20
> -	*direction =3D (tsr & RZ_MTU3_TSR_TCFD) ?
> +	*direction =3D priv->direction[count->id] ?
>  		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
> +
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -479,6 +487,7 @@ static void rz_mtu3_terminate_counter(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
>  	priv->count[id] =3D rz_mtu3_get_count(ch, id);
> +	priv->direction[id] =3D rz_mtu3_get_direction(ch);
>=20
>  	if (id =3D=3D RZ_MTU3_32_BIT_CH) {
>  		rz_mtu3_disable(ch2);
> @@ -858,8 +867,12 @@ static int rz_mtu3_cnt_probe(struct platform_device =
*pdev)
>=20
>  	priv->mtclkc_mtclkd =3D rz_mtu3_get_phcksel(priv->ch);
>=20
> -	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
> +	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
> +		struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, i);
> +
>  		priv->timer_mode[i] =3D RZ_MTU3_TMDR1_PH_CNT_MODE_1;
> +		priv->direction[i] =3D rz_mtu3_get_direction(ch);
> +	}
>=20
>  	pm_runtime_put_sync(dev);
>=20
> --
> 2.56.1
