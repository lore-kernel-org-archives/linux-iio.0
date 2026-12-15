Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346962;
	b=R03+QuYI+96DcOKcnNeHX3Q7eD9kV/aRaaM4HgHQGDzEEU51g/1CQ7i4EbHmf1+kr8kS
	 aMDoXIfxbkJLnmRX6K+5tvr+CacXzre4hC/5fU/kLHWVof0Gz3Yq6BGeBPoAeVYNXJkl6
	 fmyckG6f4TpKcb7wa38xmWF/umHVPg89Wr+M7h1Nh9x+42lDbYFheh2Eu2+K2w6k9O4kz
	 mwY6mMP54/3TIhLxZbrkQyBNBX7hl5CdNRmNmOCMgSLCAeP1WrGLPae4GObXQxRy4KvoB
	 nOcOrswutU133oKrPPJ0G3/bSw0n6UJE3rpttTbqBMZHLFdVYNftGvQ0Lo5TJZsQrGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346962;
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
	bh=ikd7YGLIfRfjmmCju5VLg8HgPnLw0zCCwlFqZIvQ4o8=;
	b=FO9tFPDkE/OMgkob9mlwnZVUQUe8FrHpV936VO3p9poSILgvRkNcEygHoEbbgpB5bP5A
	 8yIKihS8AmZF1VFBfCeGjfjT3dwYtmYhSr6DC5APDxsO7Blf/OUZQEfYf6+edFtsjfpdp
	 igAazdcPPSwo7rrvUt4c6z6mkri/DGIhDao6d7gcGppzOQ+lEL0prCgnlDeyhFg2iwzq3
	 qlintQC2V6OYB4D0lGixWtrQ3gFgp8k+Azr9gmZmJuPtw8UetkxnLEFOsczKuEw29GRM8
	 BGCnWtz7M7oTjah92GPOHUktk/Do8tJsZuwytQF0dc0NIBFHaZJkDPHVAW/Ed30KieQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vZ781b4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.9
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010009.outbound.protection.outlook.com [52.101.228.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AEB606A31F;
	Tue, 15 Dec 2026 15:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vZ781b4P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qSNUP40oMF8FRPJykNxvhbSawqUo6yak5BGWBGTAlwXYk6Vy+EjnSxavH9+Uf666jrNaq4goqRXLx1az0HOJ8EWMtDeK7/IeETzjhuCZI2cfIe4oR1y3rsxp9aY4BFyLIrxAeW493DJww5lzg8FUZIiu7lQGYm9+BFFXmTSGsbz8u9mVEqLo+ySqlxcNA4+L3OREmhTbtZGv4HmscEkAyOO94x+x5Y3dGsbgmYtuizvn/Ug4PmbFgW63NMWl9l+B84grIAApjNoUt5+Af65vbVv7iA2PIRckf+L2IkGAxRNTiSB980Ltx5NNW4SLs564fDBcvokXsUJLgmkiJ+wbTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ikd7YGLIfRfjmmCju5VLg8HgPnLw0zCCwlFqZIvQ4o8=;
 b=jJO6CeMtqWxarlFi3e2LOzHGz3CLOn74MbeOz/hso9tXUcP2aq7vC3+vAtRRU/igSB8X3h/yT6vCuhMqtxmDWo+LjTZnb4i12BAJkJlqFXHyMzt0RgRuzpCbyBR3/1pqpUYXHOq0EJMVkuJ3THsVIcIHcD0jqRogPv8zcaV9crFUbqSqurdZuoQNKQrAxKJFH5+dw+6KmYfOLpQbt1d1uR6VzxQu12h7CH8+hv1FaH1bbvgt0scr1jbf0Ja6o43JcBmuNA1VWYxrx2HbNjRhFKxMZrPJgf4mr6Ihb7Jmb+Q67Vg4G7nRdGQSco+D15/JYP2td75ftrZ7bhMWpwflZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ikd7YGLIfRfjmmCju5VLg8HgPnLw0zCCwlFqZIvQ4o8=;
 b=vZ781b4Php+xpNptng7qj7EwFGuObH4lG9/qufeiaMPZouxk+LdLSp/365VSP/rVLJT7N0jTevTJXRXNicNiij48oC4yC7cSn7h3nYcSvHrgm9060N2o0bx8KCZUaxfAzcanAqDCsXxcCmgbFdBO3P2q1/qtbbgDB91E8DeN45M=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11018.jpnprd01.prod.outlook.com (2603:1096:400:392::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 15:02:37 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 15:02:37 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Topic: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Index: AQHdjJ8uUka3oHIyA0+sBPHHFDF29LdeLvUg
Date: Tue, 15 Dec 2026 15:02:36 +0000
Message-ID:
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11018:EE_
x-ms-office365-filtering-correlation-id: 869ec0c0-62ff-40c1-1d23-08df5abc74c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|38070700021|10067099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 7a+VTm3IrpKvc7VbVzhQISo9sP+kQOnJG29aKLXm49zr6eSMF8tzPpUBWQxoxLMymIUcrf08XYekd46R2UWHcx7bTB/yU3RTqqo1hFPh9F4g0dekIyGA3irZ03oNUAWrRTZ+ttw3OvOs+Np5Jv5ET2nnxae+oLuS0EtGNxqErmfs9/mE27wrW2TcsSRtgvveYv9B8fZOxBnsLTTpMWCtjM/pdK+HrEeHUEIcmskKs6qGoUanK/rR4DS1rOa4tQAavGvh/0odBpk9yep4sdYvj5/Qz0DYq97KhIwT15jD+WSww40zk2C9BWKj7/mIXWEPeGHcbHh1aemjP4fNoadbMDZCD+V6Kz5318Vc69EH+D8NR2V4ySYp/NHnLKmMz/d4NMLc84PEupK/9xIsAcV6m1AWaoADcoIybaHrm6bjzIWZcL0S16k40LRuiGKCg+By1dazskfB1+2sZ4rKmaRXWJStpucFt5dAXf5UAmCYQK6kXyKpsDrTMhUtaNurD64SQJPXw6uhf5KdnUZVICUadKMoJ4jIkqADoDrqNCmuT2xu58ySj0u4G3f757oed2UlUWLKXuNnY3Tj1pM6tOvXyJgpojwtuiEOdlh1mSo7oAEZHkgEtingcYeN4x8EY6LRD2xvL6jlmdTTNvu4N+Px0GuA9TVw/DyOQS99eVnbgB96vlFQ0wzf08QPuhCZ3qJMwyB8CImaPQ0UPt1h65Abxzmd9kvp2FZo70VhxLbeAsQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ufLzmNSzNzoEcORwpbV7lamYe6P+x2tDZeGA70CV1piYOeZqXK4SNE0H2XuG?=
 =?us-ascii?Q?hrkd9MSACTPFlVeMSLwEkLZ3XRENZbNKQIhmd4D/uL4xNGcXxLgAqQwmsxkV?=
 =?us-ascii?Q?B1q2FtK2jI/R1VPHTzzk9XvxwTtmhMxFHfpFh6pNQWM6lfBfiSflUgiysWTF?=
 =?us-ascii?Q?TCY/9GA4iMnzUTBqkYyiCka3FobEXo4KPr9juzoC0PDTKlQBhw30tanuOAWH?=
 =?us-ascii?Q?QYP0gE4zYNCAlJWUC5BVHoBQ2pt8P6/dSTlEtxksYAAL/Sp0zHszbCHT2lLT?=
 =?us-ascii?Q?LPSErZkE22oVdFWIfH9yvkTlk+oKYLhzyRWMzaBjO6ED7skBZAAV/LXlyyU1?=
 =?us-ascii?Q?lmBJmVQ89mvqvCz5h61xbEZd4sJfbTjOYDQdAjpgwYhcZKxrWdquUqFgc7hK?=
 =?us-ascii?Q?ql+8ONJ5gOKY8l5KlLSByi31GiSBdzGcLOeDPLgAaCkZtSTFXnTzyo9+CAxw?=
 =?us-ascii?Q?vibcg7GH18/IdHkn0qbnZXc9X8hrSB/05K++PypIPEJB2KqlOHGLaXarD02O?=
 =?us-ascii?Q?6RzeSMlbZjacov147GibBXSx676XWoLrUWM63Uk0Jge95He3qyf+s2fewLbq?=
 =?us-ascii?Q?KzOOVlkVIMac1r8DM6rj+Et5qrPa5gpTZl4+cnWJTYpTnE0s/F1wYRxlkOgV?=
 =?us-ascii?Q?7AUV8NPLGGZ++m+bAqfqF7ngci7Rr89kxnMzpmVJSJRGFp0qDO/6wlc9dpQN?=
 =?us-ascii?Q?62dUa5FJDporFF44deXBdfOHZpl2sKXqBb9UZB+DzbX6sR6rexDC1QkVChwQ?=
 =?us-ascii?Q?kCQqUoKB0cJrgDKQhz1PP/5uNVttPXeHtC54Nz13uky90tnI6FQGWJOhW+BA?=
 =?us-ascii?Q?jtN68wET4Wa5lO10NsoYJVs1yEDr3cDqfytafb6O7kHrH1ay101zfddHt5G8?=
 =?us-ascii?Q?x7oWfrrw7CDN1WrzjA2IPfJaNu6XbsRaHHULJWrSUbrkAfnHyL4lMN0FLBCe?=
 =?us-ascii?Q?weSIITQDUajV32d3Cx+LQLSNGaKyCrLCyHQKcKtv8gnWgcJUVHSm4yFbvzOq?=
 =?us-ascii?Q?VUJPvy/ELfdpvGX7vRI4pk5oXIVYBfRtNGRg1efDe0oCR4WEvwUPbrlVfy1K?=
 =?us-ascii?Q?G/nVRoKth2Zc4PUuv5Qw0MPTg9xVoUF7eNi8QmUNAoxg2/OIUL3qZ5gCHJ2q?=
 =?us-ascii?Q?OycnuPywofMbF1EefisFSV6VE7B0vYFTrv7Ro2T4Qc+cpDKc0SX7pZpLgmJN?=
 =?us-ascii?Q?nwykjzkOfY80t7+u83PAODd0yXaM2t1TbfPR4+kPEfYCHlxI8E5VXzv97c9H?=
 =?us-ascii?Q?KrO1PBz/vSCkq+jzqI5gKIbuRtfwa/2PDH/tOGocLztTV06laS3et7AHe//D?=
 =?us-ascii?Q?6bgvVYtem/vIx1/fMUjxfDsFvl/N8KzVoe889Yx7PjklWVVirk9CVaiX033a?=
 =?us-ascii?Q?IVL8lKUB5y9ZPaatfxPaKDM8ruXWBLWVAzdcz0SKVHUtFJvbtLP9HllbQUwR?=
 =?us-ascii?Q?ymyYb9fMIiNoCwfb/5CqjybMDrMoHeelKaRSmAZmVLNNoiiEx3WLq7in24Rq?=
 =?us-ascii?Q?eLzizC6FJDlokCjTFXgyDVCqz4uwb170XKlh/8a1+fGsnXvMG9oD3i5JVups?=
 =?us-ascii?Q?p4PruzgycJTZyn1788YXnZ3hMr+eHFr1zXMbi7iBDBNAji/pqpSLL17vRt4D?=
 =?us-ascii?Q?FvmrYLVMYPoZNCsawhjea2Pk1OhMVdPN8ihQnOXd3DHaN1djSpl/FF9OSxnA?=
 =?us-ascii?Q?Bv1zBksOJxmHyj6NSvNBZgvb+NA40hWmsi9H2DLq+mjrChWcf2pStOV750xm?=
 =?us-ascii?Q?wTgono7XpQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 869ec0c0-62ff-40c1-1d23-08df5abc74c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:02:36.9209
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ofqaLmeQzyczBzktOD48NhEZo7R5qckSz1yXqMjGUU5Wj6KCd9HzA5GDIdUT6++neZz5BS4yNu1/huYT2UaEqdvLOaqUlEfh+KzAUY7tQN4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11018

Hi Cosmin,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 15 December 2026 14:17
> Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM =
handling
>=20
> The clock is already managed by the CPG power domain attached to the pare=
nt device for all
> supported SoCs.
>=20
> When runtime PM is enabled on the parent device, __device_attach() tempor=
arily resumes the parent
> for the duration of the child's probe and drops the runtime PM reference =
afterwards. Runtime PM
> usage by the child device also keeps the parent device active.
>=20
> As a result, explicit runtime PM handling in the counter driver is not ne=
cessary. Remove it.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>=20
> V6:
>  * no changes
>=20
> V5:
>  * adapt to the new unbind patch
>=20
> V4:
>  * collect Reviewed-by from Biju Das
>=20
> V3:
>  * no changes
>=20
> V2:
>  * remove struct rz_mtu3_cnt::clk documentation
>  * remove clk.h include
>=20
>  drivers/counter/rz-mtu3-cnt.c | 46 +++--------------------------------
>  1 file changed, 4 insertions(+), 42 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 5df777a38a72..2a5e3bf6ceb9 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -6,7 +6,6 @@
>   */
>=20
>  #include <linux/bitfield.h>
> -#include <linux/clk.h>
>  #include <linux/counter.h>
>  #include <linux/mfd/rz-mtu3.h>
>  #include <linux/module.h>
> @@ -76,7 +75,6 @@
>  /**
>   * struct rz_mtu3_cnt - MTU3 counter private data
>   *
> - * @clk: MTU3 module clock
>   * @lock: Lock to prevent concurrent access for ceiling and count
>   * @ch: HW channels for the counters
>   * @count_is_enabled: Enabled state of Counter value channel @@ -84,7 +8=
2,6 @@
>   * @mtu_32bit_max: Cache for 32-bit counters
>   */
>  struct rz_mtu3_cnt {
> -	struct clk *clk;
>  	struct mutex lock;
>  	struct rz_mtu3_channel *ch;
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext[] =3D=
 {
>  				 rz_mtu3_ext_input_phase_clock_select_enum),
>  };
>=20
> -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> -	struct clk *const clk =3D dev_get_drvdata(dev);
> -
> -	clk_disable_unprepare(clk);
> -
> -	return 0;
> -}
> -
> -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> -	struct clk *const clk =3D dev_get_drvdata(dev);
> -
> -	clk_prepare_enable(clk);

This never check return value, so any register access during
Failure will lead to external abort.

So=20

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")

After this patch, still the driver is still using
pm_runtime_get_sync() up to next fixes tag in patch#19.
If this API fails, any register access will lead to kernel crash.

Not sure, Maybe move patch#19 to here so that all the fixes patches togethe=
r??

Cheers,
Biju

