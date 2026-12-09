Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823258;
	b=HiInvaYaZRO375gdcnTg8cbioRuKnTdyvAxuvbZ9CZrC9CIY19nhX6SLL15xIPwIpHG9
	 CHEpt7kX80KOE58NrNFmgLrCQWX/yVYBoSpr73sSDk1jPexmCveZShSR/v5jDY2apdpwl
	 QwkjqtL/iuttthd16S5wnuIAckGohVVEllpBNhuB0lgJNBZI2rl2q2DYBWMOIteAgfBSQ
	 q+hG0JWBA2Su8g/fdPrHwXplErrMR0B6/alF16qSFxuC80zD21pjaQxuGoJKQM9hRakEc
	 icZBl3zMJwIR3YHSBQfgUg0+W7ggiGme6BuvYZHbZcB3oIjAtSiMjsmAI/lii5hOUhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823258;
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
	bh=EZ5C2SomIKL0m2BfoqdsI7jIln708SKJxFpCMqOhez0=;
	b=FAvbKB0eZg/VQ3rLaudMbrr0QO2bXEtomPP+2O14BkHTfDrkZ79dtdUPpnU26DZHgLmQ
	 czRHA5EcjJlD7UdV3S1sU5ODFsnNf6RZ4Nu2BWCpUePk1LuRQEYf212x6UYYTnIcHUHP/
	 qjm3wA5AWslokqJifvoVKo2nW+MrOxC7xJ675IViFAZBscujawRXbbLz4dEAfjUHRxofy
	 O+I7aaYDGgjvz8S7djRe47SJJyzSv4BqTEFJIRvdkv0kig/Tc+/me3Hal+hJfGa4iv5RE
	 wb8aOBfqPcPSOu1DjnsYCm+AGd0lHtOWm1SdNQuRWHgHWa4ieJ9SXywNeTfMTwpeo+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XYawZHhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011011.outbound.protection.outlook.com [40.107.74.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F00606A31D;
	Wed,  9 Dec 2026 13:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=XYawZHhM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qyH0gDguDpM0psmZ1v3wsnSQ9RuK8lb6TkaZtIqc8Tv94imc/P2Ng2TyDSQnXeyxUL1/tzUEaJDcZgd54+26nVXBMSeqic4m0RZcCwL7DsQ5AjjvhNkVDPD6AKeg5pHReorG4HypiAv+tXCdwmzwQ2vUdhDD2ZWm/R22wxRDyPiVT+GYBMIDWlOQvaIdx2YrTz7heFK3c94O7AQBtHndzLOeFpeTDHctmarXLjRuHWUPbJm83Fy/X81+hbsei9gfJGFgWlbcebhzFvO1/kWEvx8O920GyGSYIzdHikXRLz+Z3upp+R5J/yKRWOunPSnyehQYfKR8s5hjS+uUrkd14A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZ5C2SomIKL0m2BfoqdsI7jIln708SKJxFpCMqOhez0=;
 b=AGnZcVkIQ+QwozkkFKsjqNSazHjwNThkaensynYIrBLKfTBnziO1yRV0EhYubJLmXZ3tfgSceXiR3i8DV7JntAWGzlMqcmiXbCi9JD2TOHGtCPp5VcLXufFhCdxMD+b8A8vagXqf9jwZPpMuGejH/aadpAa5vUvgY7VoNDc3UXpZ9NZr0ehazAsC7GfiaMlCbXBOjASGW6/xLRd2eNLM8OHOFqu9wNz1V6rXh5267+njv5U9jcKs4g+HCbs6xwCj9Ye4kWP2OzR+R4wVb30PkAGlxU0FeipI/t8XX0oKiFWq+dgBqVds6IjMgvxyT/alzLsAWRSP089qOkUw9GD6UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZ5C2SomIKL0m2BfoqdsI7jIln708SKJxFpCMqOhez0=;
 b=XYawZHhMZ/I4qN862Pbmg6jS/8VvpUgutZZ5Q0PeJKZeVVglulaeMMACC/aQgAxfWTuJmvgx4ud53WJEuz8xhYEBuwI/QaGDUlilCpLxq8kMbp6uKp3HiPdgoa8AFOdpo3vkjwk+Fj4HqylSgbsutX6flJE1sKPfazKL0oxdwrw=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:34:15 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:34:15 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 07/16] counter: rz-mtu3-cnt: unify ceiling values
Thread-Topic: [PATCH v5 07/16] counter: rz-mtu3-cnt: unify ceiling values
Thread-Index: AQHdh9T8U5D0jEeHc0WNDU9STcTnabdUtDHA
Date: Wed, 9 Dec 2026 13:34:15 +0000
Message-ID:
 <TYYPR01MB66036253D35415BF01CF3FBD86552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-8-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261209115939.3587933-8-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: e063ac14-9825-4a44-12b6-08df55f91e38
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 1+rkmmGt+qXt3et+2U5FZR5XZHYAE8tHPmkcgvcivfcQdDmWF9QRIWR6EkHq7s+u2b+ui5ODsRXmiQpRnKDSGvHgOyFSLHC9OLqAYJWJcEz10PHtV5pFKy4CI0pqZPUBFyJ7B9CzW9YOoo/jb7w8AxBsd4EnV3oB8vFtWJzcmZLOk5O7eF6KAAbWEZc9zlBG0ZqyMr8mWKBC3JptNFBeTxrnPB29w0Q17V4Ms6ouvj9O6juqvNlFkFrJq02pSq+nme1RvzRYB7H7d0I2GvQ+HzdU3eIqlYTm3H6zwxbVZuEPuYgwL4sEduNmVeRbHpmA4Plj6AK9tp1tCpadMtfL6SQc1wdxvMGxPKz1tYBIWq4+Z6qiBIwPp2q9dhdb/KK5qyH0X6r5VxaCVoynBMqWVc7k9P9xRIwLJB0ZkMJ8kbwQsoEUAAl3p02AUy+5KDpVEonoUpxYnW9NSq6Rwl26DMTp559Zdu/CxdEEgEXyTEp+0n58iVzOO1ZP8q/p9L49osNEEYJTi9BSFcV+QjSSv3LQ7BggHH6xlBz8DFzBHU1m3BGXSJaJJixRXr0jR/LuPNhPJZthx4vP003kb0jqgtQv4wdDG8zxfRt9D7yxHA3lVG6ndL+6BpqT0LnYhH0TPgKGNjqYdlvNjSprg2OBc/bm2Wjh49OaHTOpFIHaiZ4vTdR2fyPFaWVW3zVV/eRHaj4XiPRmuiHJV/70WXkPnEjeX4sAGg8Q0ukQeVpNpZw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nn76a/HOJheKJoPmAZwavGuFjsVMANMsBVkgWTgf+yo5nltKSaeLoMkoG6Q4?=
 =?us-ascii?Q?wHOIAK8jXre6prTH+upBrA5zXTALaaGtBLJxchiPSz33AiYXo5IAXKxrh8G2?=
 =?us-ascii?Q?o0umi2aPIeyo/1CyiMgl0I2IcPUdLAwrtzb7wZFQ/KCpQErDM2dYQ36Ue6eB?=
 =?us-ascii?Q?v9KPbDsZ7/nykE9QJVTNN5N2kwuFDvj47NCgwtpRaXjBYQ/iVf7hk+mgmnfp?=
 =?us-ascii?Q?6I7mAeV2DbBCfsAzYu7oOpqszU3PGOpuEegytYHKUuWjk7vVtGFOkf+y1tcI?=
 =?us-ascii?Q?+MrDDET13UWGT2RYpeg7+Ch+JwnAD2WckvFyW5PW805V2m8NY0RRjPEcHd4+?=
 =?us-ascii?Q?7iduaUtGHobK3VYTqTgRe+XR2w3orLommwf+5/gmXcGFsy5cnDIXql5LNkc1?=
 =?us-ascii?Q?SMR6BHXsxspklMYQbcu2kez2Iuu0wyO5zeD13U7qujqz92JY7CZqvbHVEl0v?=
 =?us-ascii?Q?1viTbuPKDe7mFXAZZI4M6wipslMue7KqdQz37fw3N4HUJNUB2axLfVQnBwuN?=
 =?us-ascii?Q?Q2Q4zk5aDpBOSZWjpe/k3PZ5fPEey4mw24Ts+EAS0IDGmSJWrOflh8RpgeqX?=
 =?us-ascii?Q?vYn0i0xkJolEsBpPYj2W8qoWCCpSexEKb2DP83Zg/AHS+wMAxPuldaXQRZNT?=
 =?us-ascii?Q?tLebdej1b2hpqZvVhsBV5F3RRD1v/crujIvD78hQiiNLliUbBCLAAEa6TA87?=
 =?us-ascii?Q?8eb+HXdghTy2FwEtbAPX8ZHICae2hhHJxrj9pVyuLZcnL2BVOuckc0dSCu59?=
 =?us-ascii?Q?2L/vkL/beBE9h4fOUh1ZKB5WRov4HLTds/AZUGJ/ooqF9cc5Ougvz7m6lZEh?=
 =?us-ascii?Q?Q04l8sAHhmgk2EXjWqKsp1XHihmOIAiWLB97iG1td4NyAHiJ1GRMMRmOmc8k?=
 =?us-ascii?Q?bMRzXEte1xNMkB8eeNTRkQAPk5R9LChUWW9gNuGajcVCt7kRfDBh5I9uSmP4?=
 =?us-ascii?Q?CqcOZYLSWAqzsdo4Wlch0SgmWQhn1rjkxNDQnANQhud7OBaCvXmi3QMO8KT8?=
 =?us-ascii?Q?24K/rImj9iH7geg7Xz/jVJdzI4OWNue+n4xizTYrA75NQ3eO2pStsf8RXrrj?=
 =?us-ascii?Q?ECXXS8b71YlLgKhFq8czuGoJHWP3pu437mt8eMXm55cqDyQFHQoNln/u/o+l?=
 =?us-ascii?Q?bCPtrUi+O5mCyOxUfMBgE9iw5IqQzLdFFJHRB3LR7bownWuiS6vjVrjbeBIe?=
 =?us-ascii?Q?Pmv99dFH20EeY4aoM8NXhILJ0biMPnGksdwx/fQLEpYmAiI9KXttEL5vemXB?=
 =?us-ascii?Q?2IkyeOTwm3Piip9wl1lQdsPFzNY0W6vZDW0contcpVTi00XP7LfBwoOhd4up?=
 =?us-ascii?Q?0A4KJR3RsJpl8FdV7CWXm6xljan2DcwMoTEHwo77cJ4nWQK/A73Tr5IgbC4N?=
 =?us-ascii?Q?z+xu43jM0sp50blGDPZV0TDPGG5+/v6vStbmK/HtKZCRgz6jH5jLfjQssziq?=
 =?us-ascii?Q?pK9P/5eSDQ+jP52mo2qEQuyu/1IIE2Emy1xEezIP1nUg8FJsS8DRxJiofbJD?=
 =?us-ascii?Q?g4hrTWqa1ijKQI+rA68CBP+7KrZ2Dj89dG5tEDjU0EF5VxvCTKYFheNeb8N9?=
 =?us-ascii?Q?3U1xp+xCmEyekcbg2RUO8i5vNc+ODucfda2pv/NWrqM8wAHF/pTTPiQvG+sk?=
 =?us-ascii?Q?ukoI+4aHxt+alxMJNNlxLieWtBjonKrTG6TrQLZt9NEPNkJo4P8J0GBVogcB?=
 =?us-ascii?Q?2aG3/lX/VzZ0DYIS2FfWCbl1ofNVGYqsrUWb1iy08iPeM0/ZdUkEQiwdD+3I?=
 =?us-ascii?Q?5l5D01uOSA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e063ac14-9825-4a44-12b6-08df55f91e38
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:34:15.1665
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0diO8x03hgZp9FcOZqNWVQfAKJDRzqvS4uMNwlHAll74q3vcGoqIUfHY8WMvBajKjuuakmkanmsicOtLXG691LrffY1nGp02e0vJlysGo3E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi Cosmin,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 07/16] counter: rz-mtu3-cnt: unify ceiling values
>=20
> Writing to the 32-bit ceiling value clobbers the 16-bit ceiling values as=
 both are stored in a union.
> This was probably done to save a few bytes of memory, but that memory is =
then wasted on code to handle
> the two separate variables.
>=20
> Move them out of the union and use a single u32 array to hold ceiling val=
ues for all channels to
> simplify the code.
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
>  * fix struct rz_mtu3_cnt::ceiling documentation
>  * remove now-unused RZ_MTU3_MAX_HW_CNTR_CHANNELS macro
>=20
>  drivers/counter/rz-mtu3-cnt.c | 36 +++++++----------------------------
>  1 file changed, 7 insertions(+), 29 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 66d2fdfa79ce..ab327ef41dd0 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -58,7 +58,6 @@
>  #define SIGNAL_C_ID	(2)
>  #define SIGNAL_D_ID	(3)
>=20
> -#define RZ_MTU3_MAX_HW_CNTR_CHANNELS	(2)
>  #define RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS	(3)
>=20
>  /**
> @@ -67,17 +66,13 @@
>   * @lock: Lock to prevent concurrent access for ceiling and count
>   * @ch: HW channels for the counters
>   * @count_is_enabled: Enabled state of Counter value channel
> - * @mtu_16bit_max: Cache for 16-bit counters
> - * @mtu_32bit_max: Cache for 32-bit counters
> + * @ceiling: Cache for ceiling values
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
>  	struct rz_mtu3_channel *ch;
> +	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> -	union {
> -		u16 mtu_16bit_max[RZ_MTU3_MAX_HW_CNTR_CHANNELS];
> -		u32 mtu_32bit_max;
> -	};
>  };
>=20
>  static const enum counter_function rz_mtu3_count_functions[] =3D { @@ -3=
14,27 +309,13 @@ static int
> rz_mtu3_count_ceiling_read(struct counter_device *counter,  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	const size_t ch_id =3D rz_mtu3_get_hw_ch(count->id);
>  	int ret;
>=20
>  	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
>  	if (ret)
>  		return ret;
>=20
> -	switch (count->id) {
> -	case RZ_MTU3_16_BIT_MTU1_CH:
> -	case RZ_MTU3_16_BIT_MTU2_CH:
> -		*ceiling =3D priv->mtu_16bit_max[ch_id];
> -		break;
> -	case RZ_MTU3_32_BIT_CH:
> -		*ceiling =3D priv->mtu_32bit_max;
> -		break;
> -	default:
> -		/* should never reach this path */
> -		mutex_unlock(&priv->lock);
> -		return -EINVAL;
> -	}
> -
> +	*ceiling =3D priv->ceiling[count->id];
>  	mutex_unlock(&priv->lock);
>  	return 0;
>  }
> @@ -345,7 +326,6 @@ static int rz_mtu3_count_ceiling_write(struct counter=
_device *counter,  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	const size_t ch_id =3D rz_mtu3_get_hw_ch(count->id);
>  	int ret;
>=20
>  	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);=
 @@ -359,14 +339,12 @@
> static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
>  			mutex_unlock(&priv->lock);
>  			return -ERANGE;
>  		}
> -		priv->mtu_16bit_max[ch_id] =3D ceiling;
>  		break;
>  	case RZ_MTU3_32_BIT_CH:
>  		if (ceiling > U32_MAX) {
>  			mutex_unlock(&priv->lock);
>  			return -ERANGE;
>  		}
> -		priv->mtu_32bit_max =3D ceiling;
>  		break;
>  	default:
>  		/* should never reach this path */
> @@ -381,6 +359,7 @@ static int rz_mtu3_count_ceiling_write(struct counter=
_device *counter,
>  		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
>=20
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
> +	priv->ceiling[count->id] =3D ceiling;
>  	pm_runtime_put(counter->parent);
>  	mutex_unlock(&priv->lock);
>=20
> @@ -819,7 +798,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *=
pdev)
>  	struct device *dev =3D &pdev->dev;
>  	struct counter_device *counter;
>  	struct rz_mtu3_cnt *priv;
> -	unsigned int i;
>  	int ret;
>=20
>  	counter =3D devm_counter_alloc(dev, sizeof(*priv)); @@ -831,10 +809,10 =
@@ static int
> rz_mtu3_cnt_probe(struct platform_device *pdev)
>  		return ret;
>=20
>  	priv =3D counter_priv(counter);
> -	priv->mtu_32bit_max =3D U32_MAX;
> +	priv->ceiling[RZ_MTU3_16_BIT_MTU1_CH] =3D U16_MAX;
> +	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] =3D U16_MAX;
> +	priv->ceiling[RZ_MTU3_32_BIT_CH] =3D U32_MAX;
>  	priv->ch =3D &ddata->channels[RZ_MTU3_CHAN_1];
> -	for (i =3D 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++)
> -		priv->mtu_16bit_max[i] =3D U16_MAX;
>=20
>  	mutex_init(&priv->lock);
>=20
> --
> 2.56.1
