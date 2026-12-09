Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823362;
	b=GG5dXg9SEyFBhwCb8PTO/VffJETOqCyASVOZ+fIfdVhXVqdAo0LpHnzcXWvVQlftRCLs
	 yMuP7y/8B+sU1cidXEfcCcDPaR2fj9I25lg9TxtJu4cml8Dn/hYhS8m+6u4OOA9l5SLAm
	 Za0EmZxrpzDhPerZulful5+FmGXHY7mxmwx0bztvdDHrtVCIdiCm/PY5h8Yw7A3KSmAfj
	 NabFAhYPntVP43MKc+CvVMuGbTAr5HvMWQHJavhj3776gp8Xi3wspAHcKxgr1MhGpJdiP
	 rZr/XZuBWacY+sOf9ZKmIXkbYGuJ2yAmuSZCyYoiklTJpUQoniRxDVkt1D0Wm0pJ1RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823362;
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
	bh=NQv/e1vj45K3IQT74pvF7vmRgjRDBSIrlyMv+3ajEqQ=;
	b=D30RI3VmoiTtpqTlWXV0l8ZydjTbL+yNnvgv1Fv2jMqfXUJOPwqxnfVxlANfuhtmof66
	 ZFNIMj8X+w5fDC9NxJ7krXhBNnaIPZ5ZELeCfznVwXW9LRSb7XWouLcsAwRREoqX5PKSw
	 Y/VgZnuUtPWedAsraNTUBgjcRUrr/knUEtKJxAPLdH/7FqxHBvESJPNU6KRZQ15k0IIZ8
	 utk8oydheivj729XBjIqb16bubWGot3nzRAbBImaIBEmmBD8CE8vbFcuCJGyYPRJHCURS
	 DKv8aFmWZDZlOY5GZyiHfeRI3Dw/YMBdkcdItNFMpZ0QoRo246k9aGToz5rVboFkgXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ooD0nDA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.17
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011017.outbound.protection.outlook.com [52.101.125.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622A4606A32D;
	Wed,  9 Dec 2026 13:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ooD0nDA2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=leezAc9BcDxeCdBO6yhLj6HpqrJO4j3r86gqI0NShmO+uNKko2u016uzlEPfrG9cJMDjv6v+X25V68HtZ/aqhtIMvDwSYWwGWQRQUW+zwWpEtbtFthe//V8TeTUI6xuvZTygqa2/qN5FwRs/jNg0MihPx7EL/X/loMM1JFcq6ti99YiqHCIwOg63whe6XCv7Eo2nmcUCoF0qb6J330rgCyaNZchvupp33Bl1iNFHjY2lcVOuJmN3J9YdufX2nkTee8OuWu23S1Rfb5t57zNKGmVhN9suXkpL8oR6qzNZrrSPT0B197AQaRBnSIwOYQ2WHy3w50js35GMWIA8K9ko1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NQv/e1vj45K3IQT74pvF7vmRgjRDBSIrlyMv+3ajEqQ=;
 b=QIXTgzLuylN+iKa7/a2txWN28nGuIXiTmYdKfX++hVOx3Ewhwxb8ZF6JExrJbboPZtaD4z1yf76flsAkEfeUBX3ed81Wc13AVhV87xdEA9j4/2dEQufSYFPzKVX4w8+izSDjc84us54pTUY0RSnduKH/JMHAMcr9V9VU4btu8nCd1Eu58gjc9xSHLXaiYS2v9aU7HDIQS/lm5Gx1X6lbrPifWgh5xJsK9wkkY2DY/tl1FOmMDc+rVdEp0RFF+DmXuYTfo+RxMQkwp2FggcOre1SoVACfPTc+WisVtKDVmvvp3IoEk0gsa4UaoDddnyNeFTo6sbRaPtwFYie5+T9ScQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NQv/e1vj45K3IQT74pvF7vmRgjRDBSIrlyMv+3ajEqQ=;
 b=ooD0nDA2fW+mPPxhv33/VbeCO2FPy3AC3hwUXkfubn2jizfwR4qxnhb2Exqbicn17so4c+WdR9yGhX8IXHaCXUqjtO7mpN+XvcSJyG40LEXDHsqJ0bO9Mk+cSdxvZ1xkWkf/jXxlh9WnYI945PnKeyb52/IZVfa0nE+9WQ59pI0=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:35:58 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:35:58 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 11/16] counter: rz-mtu3-cnt: cache external input phase
 clock value
Thread-Topic: [PATCH v5 11/16] counter: rz-mtu3-cnt: cache external input
 phase clock value
Thread-Index: AQHdh9UEPyvvAfapIUm0YpZFC778nrdUtLKA
Date: Wed, 9 Dec 2026 13:35:58 +0000
Message-ID:
 <TYYPR01MB6603E90FFB6FE1A94F7DDE3686552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-12-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-12-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: 8565bf7d-0f03-41c9-f2de-08df55f95be2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 VBMQQx4tCgnGtUOv0qrNv9ia6jzQhK58Q0OaZlN9VD62qx0P8/w8wO2EOKLxlZMtN10yTvmC4eptfiwk3Xixl1CrHeFahsYxyS2NqKKCLDcGaXJ6HmY1nvsHUWoCWTNRamkLCmaE/gyhz3kbRTptZGHqgbDPfzR8o86xomdi+qG2EJB/CPQrhlc1qTpW5b2H3ohChImIR2sZO3M6Qb/fw6Rba7u6i+5RGBWzAL6P+9Q0bWqpIsRWheexWCU9NIiAWBBKb87J3KRBPy+TU2vGR+yj73Dt4rVk5sunpbB1wyCFnHkqCkSDNZ6W4WMwRmEpGhqAnF6r20+pJ9y9veGzUS0fxSeJzse5U5qOajNFT/NmirwBXQrvHxJkCU5xoJtVT26fYkTI1+bqpgcqd9uDvdFQ3YPTLZTDJz1HzAk22EiQHtFI3RJbKVrAO7E3HJ+p08TnjSQjH1/RA74hlRxECuq8h4ZHjmHTvzeNMtGnjAYjmO8pluAP6YWhS+bfjEoh/umKirUQBL31ZfuCqIhNyS//7xPl3u+e40NrOSKajPaZQQrsVThTF6eVVKzDrofe1HRl+wGV4LkrTxaKufBpKtuIk20En62WvZNx3FwCiPdsfTMJYNaoMz/V6YwoUpcnYcKr5i2bbzYBVwSwO+Hx0+dpUpszY9YemdLCAHZ4+Qf8z36Fi/MaB4V2coXJExhB9VHyhMa99R1aBs/rCrfO8inNE6CUYx63DPUfjCjeaFY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?hXYhzrSpqG4Drq53lYln8GarIX1MFNGkqeLIswvEoveecCv9OzsKYqhdT/Ut?=
 =?us-ascii?Q?9lppqJF96PTREg6+CVbwhlXnoVsUbMUznA+fMkl408Y6BEraNDlYl7me6Z/h?=
 =?us-ascii?Q?tFn+QtSceSbSD1W64BQwueX9mCJOq7XrAjfhu9FVUIywGRfN6eu1/EMdb6BY?=
 =?us-ascii?Q?Tz2RsH39qHXR8QYQ92M4Dcjqw/BZJ8Yk9JKjbYjNfBNzSDfSzcRqjuPzJSF9?=
 =?us-ascii?Q?1/2u+wTwds6exwuoxCefYHf20XH7OY7LldMLTE7h2m4HamxEzYdpk5YmA0yk?=
 =?us-ascii?Q?pXSNlxB7d4XeIZIdz9KRUFTRaYigeRmRBwrbMri93s9guPQGEVpn1zPdbcAn?=
 =?us-ascii?Q?sIA9AQAUJf+T7qulaqDFFDHKTvwCLTyrKDRgWfOyWyfmPQrp/vvABV5xQyB5?=
 =?us-ascii?Q?ma+1LVxxTeCo8jc+MPIDb099kZTNPuaC/LPtKerGHxa+OUAcYS/ePJBUrm50?=
 =?us-ascii?Q?4aEz5BUL9cWta5jFvzeYcWIyqOFqJ9FDUQBrH7ykJJhygFv1HZ8EamtouiiY?=
 =?us-ascii?Q?SWYQj1wyX6U2QVkZRnfTie8jxkx5w7W9SY6W6UZSFysCBKPdz9RpjPW1AbKF?=
 =?us-ascii?Q?4JcOu8X/lo5OBt8yW54WKWb1kgenmgl0x6IVf+76Oog3valjvSck5CFJm1xd?=
 =?us-ascii?Q?lb+gM9jpK+B2jACTKBN8al7F4Rue3isTf1twn98wxTHFp9ygCT+aYS4ZRVTm?=
 =?us-ascii?Q?M14c9aD9+PN+jDKHpJ0hGF99YOXf8660w+zfOE+lj+E0OYdsStrVRvgbxO4d?=
 =?us-ascii?Q?Y9yM+CEqYx4T6EQR1hEUerPRTA9DTRSAAsaxy+cb0vm47xBhx/5YaNwYDvei?=
 =?us-ascii?Q?MgqrxycB9ufV0RWoTS3f4nDZmmjmdyv6LnqBfFt0xiiZnAEyMNyxa4N9gyKK?=
 =?us-ascii?Q?ZXe7GbbNB6vZhACFPTNIW1vHeBzMkGH5HzmX+iwnlwvn3DstnVPjMa+azwBU?=
 =?us-ascii?Q?5dLxHMVGRtS9nkabNJKeaxrFlcnteLHUbIY2DTQr5UYXcwzrXPLn6PfPlvam?=
 =?us-ascii?Q?BZlzYzUhxtyHFmiYVj3Oh5mO9gZYTmjAUuCGXBvs0cpwCyvrgTOGI8XDzf9n?=
 =?us-ascii?Q?7FLbRwbz3cu9Ci+BfKv7dN3Ig+oovC2NH32sasSc02otPnLO1TZ8GxHZOmJX?=
 =?us-ascii?Q?2XT4ZUbwIudznzwhiGK/vPp7zSpYnsZ+D9ZpW8T1ee9ok1hGRH6mM6S8sLDR?=
 =?us-ascii?Q?OrKQ9HY5uUl50N+fc4us608+y6RrqtfH6i5DTB/oTfsOEtAGZCo8W7T2rCJX?=
 =?us-ascii?Q?AhKPGrKJi8ut3TZvKPa0aFrYXE1/Lg/XYO0JzAiDvv8KkKDZiOHWFSHYcWFI?=
 =?us-ascii?Q?lFvpKbng9usGrJ5EoKfscThDwsbawfR+uicMjcMz0ROh3oPdaXjJB3k5xOOd?=
 =?us-ascii?Q?4y58EilsyCHlfauHzbokTJzNliBo2enKi2ZdHaCbfvK0mMQOAVDxK21o1Ta9?=
 =?us-ascii?Q?nuA4ddhGCmV7/LoRZy2h1hDQVf4vdVdxW92GK8RwoEYGFsbWKdq+CnyAAVcH?=
 =?us-ascii?Q?vT2KMxlf5XvR5akgV5xjC1F4y26LWavkRTgbezp94hAoc6cqzoq00d9ynlc8?=
 =?us-ascii?Q?/ZTFSE/TN1hEfYZKJ2MwsP1KJpxMtxNbjDCrd28XZr4uGrdWdnonJKDbt8hL?=
 =?us-ascii?Q?XpyI5k1+w2zCNhgvnBR8NfDpm52CZ8DTJRdw4hxLAFNkWmO3NtSl6v2l5Krb?=
 =?us-ascii?Q?XgGfjcQSABT5eRnzW2pYJpkFq0pl7w2ScN9MpbbZZhWK85Gy7CAwlcAGD+Gw?=
 =?us-ascii?Q?Z22/suYeog=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8565bf7d-0f03-41c9-f2de-08df55f95be2
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:35:58.6231
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7BC+/yAcc2U03GZeADYUrnjjT5YOf1l6YD+KtVl9Noz2lN75E9DWVPqqZy7q8I0TsZudjRMVLsvtC6dJWaDGePWLJlYd44kiSujVjgNo94U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 11/16] counter: rz-mtu3-cnt: cache external input phas=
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
> Initialize the cached value from hardware during probe.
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

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju

> ---
>=20
> V5:
>  * initialize the cached PHCKSEL value from hardware during probe
>  * resume the counter device before reading PHCKSEL
>  * add rz_mtu3_get_phcksel()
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
>  drivers/counter/rz-mtu3-cnt.c | 51 ++++++++++++++++++++++++-----------
>  1 file changed, 35 insertions(+), 16 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> f5e5bef27445..4aea8eaf7fc1 100644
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
78,6 +180,19 @@ static void
> rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
>  		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count);  }
>=20
> +static bool rz_mtu3_get_phcksel(struct rz_mtu3_channel *const ch) {
> +	u16 tmdr3 =3D rz_mtu3_shared_reg_read(ch, RZ_MTU3_TMDR3);
> +
> +	return !!(tmdr3 & BIT(RZ_MTU3_TMDR3_PHCKSEL)); }
> +
> +static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool
> +enable) {
> +	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_PHCKSEL,
> +				      enable);
> +}
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  { @@ -390,6 +405,8 @@ s=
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
> @@ -409,6 +426,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, id);
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
> +	if (id =3D=3D RZ_MTU3_16_BIT_MTU2_CH)
> +		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
>  	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
>  	rz_mtu3_set_count(ch, id, priv->count[id]); @@ -570,17 +589,13 @@ stati=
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
> @@ -596,11 +611,10 @@ static int rz_mtu3_ext_input_phase_clock_select_set=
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
> @@ -630,8 +644,6 @@ static int rz_mtu3_action_read(struct counter_device =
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
10 +660,8 @@ static int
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
> @@ -841,9 +851,18 @@ static int rz_mtu3_cnt_probe(struct platform_device =
*pdev)
>  	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] =3D U16_MAX;
>  	priv->ceiling[RZ_MTU3_32_BIT_CH] =3D U32_MAX;
>  	priv->ch =3D &ddata->channels[RZ_MTU3_CHAN_1];
> +
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	priv->mtclkc_mtclkd =3D rz_mtu3_get_phcksel(priv->ch);
> +
>  	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
>  		priv->timer_mode[i] =3D RZ_MTU3_TMDR1_PH_CNT_MODE_1;
>=20
> +	pm_runtime_put_sync(dev);
> +
>  	mutex_init(&priv->lock);
>=20
>  	counter->name =3D dev_name(dev);
> --
> 2.56.1
