Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823202;
	b=LtHGXDs7wf9tfeZEaJRLjLU2R0efkJholJQaGkVu2snsgpK8MTMBPbDHyPwz/u+ux9+k
	 7M4Hg5DwOLEIrCXrnOwon9mvDyfKxR//8fKccAujm1chKuRIp4OWBEBPljYPh6AmCMmy/
	 jez54z/GUfFhi08Xa7BG6/f4BCZ6B+/q+mDqVIX8PojMWAenCrsN1mnqG4rwwkCXfYBHf
	 YpYPeiekJGwGbJWm4Zztl1R5EBdLdOjRZa6l+Vkhtgj6n9DsEdRtQd/+z2CQ567/EEnrE
	 zvQgDh6iAN/O4f+M56yGCoq5uTGcK9wJKuEv7AiY9r1rjmCPx9cNREg9mjm1kn9oHnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823202;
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
	bh=qyLPQeZMxnPXLH5OvGpmKho+ZFg1efTwA10ypLfn1Gs=;
	b=YRlWlXMIDcFaRrkk5jRpltCKOlw6RyI9lBmBXkwME/0lz5ZDUrE7vDONHwOzJs+tVcDy
	 +W+iaJtvARV34t78I9k1DWKu1SEqyN6ropZPltr+Eooak8ylMOPR5a1rkB0dd8fuZtz+/
	 JBxG8X/hF6U5NnDEbj8+RCBl7xnv/2Uq1xY8lloT6Jn39zuMs760gq7SPud2EB3NAdtUh
	 ndq/eNWt2dJX43PNV2wutv44MleECcZ0f1PR+nGiJ2EVrJsQ0xSJ48xblgcDG+tpPHh1S
	 78qGPwbdbLyWNJG4D03a3ID+UrysTlI3d0AAwOM1BIV5Tt6X1YO5k0HZeLTNFkjMfhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SifWTlt9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.23
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011023.outbound.protection.outlook.com [40.107.74.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4AD606A32F;
	Wed,  9 Dec 2026 13:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SifWTlt9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wBLIJS4bFAkYahqYzmZorwEHBRDIby2cLAyr5znHzmMR1LUhjgn0qTKid20hhIVNdFilaF5Kjso7RZ81G3dJyMNC9OY0xZJoGhpyq6JFUqVhtv1Hr/t8Wzmej7EozUUIt5lgBL0FLWkV2rnwPyht6xqBb8L3FPhekrI7jynQTlDndAL6fCLNX8XHknhOK/e2yZC+wS5IdGxcsXJrlyMMoNHd7ZgQkEsBU8IZ/V6pCHuGo3TLKA3KSbzy5q31eWfCU6hwvZs2a1y39li0OTac00HOGGkaFozVmZ6ChvcvhfPZrVorgMycsXvkKIUiNupeOA/lYN69UoZKaV17R6yaQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qyLPQeZMxnPXLH5OvGpmKho+ZFg1efTwA10ypLfn1Gs=;
 b=BgSLYt1mf/9uDztWPLoQCGf/ZxvLQOukQiWuwiirItE1xc2b3BNaETd9SmyqoxGkFEi5BBj3bGt4SxbkHr0tl+HTMI44oOmF/dR2Wxsu37esq+q5q/V8fE6lVZJdyEevuo49zM6FAxZYNRraMIOLnpLQJ5G20xFaOivIpQbq2JzhRsIo7587qSNdLwddPNvonrLhPO7IDmpZqtOUfqQTlWgB2oXA+7qQ1sU4FmQF8emg3ZAy2uKCzzGuwBTA1uZIn32vhYT/SgDlKiwcCHppNrvRHfUBub8LMPoM7VeimF51HtdSILi4tl9qwDTYKpnlVVhw/Cm/sVJ8HkGesO65Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qyLPQeZMxnPXLH5OvGpmKho+ZFg1efTwA10ypLfn1Gs=;
 b=SifWTlt9iD0NkBd+HCLuzUS02QBCePurYwfDbNm0vqj+mt48hQib4iowAxGva6QBpoHF2/ISUIhfbDfANKEcoBY8RmpTLEBo77W2hjB9YXlYNti4EFO4aLYDwbWPLlJBPcjn+VrNLgNN5e7TzWxXyLdAi2Fy0IqK8sM6+iU5BtE=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:33:19 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:33:18 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 02/16] counter: rz-mtu3-cnt: disable enabled counts on
 unbind
Thread-Topic: [PATCH v5 02/16] counter: rz-mtu3-cnt: disable enabled counts on
 unbind
Thread-Index: AQHdh9TzBVBIlFVnXkuU5Z8yfi+airdUs8lg
Date: Wed, 9 Dec 2026 13:33:18 +0000
Message-ID:
 <TYYPR01MB6603D4C71A634F70820DC77486552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-3-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261209115939.3587933-3-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: 50b6d391-dbe4-4965-8e04-08df55f8fc8e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|261009221727099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 AMmh6Lq29mFJvv5zdJm+nNSe8FY7DAZLRfENdFY9t+3LlXou0J/VfB2pG2sz0szn2LYc76AZ5rUYB6Ka0cpnAnGZxI/14rak1HDP3nwbEYc3LUuZGXy+RpCQjCUmTk9u0K6lDzVbDIBeXwSLBSJwIGoIYwSpOOc6J3oVgcFhenLcB6h07122gNmLAq23V8TmmGhMSTiVCY3boFSOqh+3JaVAe9JC5AU3g9EXqnOWIZz78YP3yLsCGNbOhSXIchhCe0tL8Vx0PVfPZ2jeqaq7k/KaNTj+Sg+iyrZbcAqnGknh8HI/bQGkN1gOltIhCbvwI2ORAvof2WEQED6isnLjmUhJNoK7BeCgvFltfX6NK+1jwadIuXd+oCj8EodseAa2kyViyKt4mQLasA1VLmy+9ywEdi6x2YE1UgP3mPb0uYUMtGa1bupWapmzLp63J9HoCRukW2HE9PNICcynqeteKSsmW8zLLGs2+A+6lye+rMVO4DJE69ZQfWJuaaFLlacSbtbB043nMPKywQKVPya/SPQLkm/CX782pxPuWEi0Otpi7bJuNpU7UoIPR/2vhcQPn7Bg6TujgsUyaY3h7FGpuVyLHdX4AdHY5i3s5nM6hzHQB7d7ECjvap+cO4jscx3+jLy0+A0ixWYPvSBAQXsHjWMNFpSZQx/yZ/0q6CxEmDcIXVTiBsOq1G6+hs0BYyRSFsJ1iLrHK4NsaGITEY5HArrCseIsExdSItWCKYQUn7w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009221727099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?IzIluu96swi46gWn82vzEuTAoPjvfZkUIQupDjpZD5bgP8SGNi+DIOsxnfFR?=
 =?us-ascii?Q?Qm7td5mcwzc45b6ZCtlSNKeNi7UZViZctT+OUYkCBZjIGBgBOykzvRuC5lKA?=
 =?us-ascii?Q?/gPvUpAmOzxSNi5f9zBvKXFQ+EI7v1411ZhjrwsCxeW1WsrE61xzLsqQyMFc?=
 =?us-ascii?Q?kUyfv1ZL2BYq5Ajj1z14sU7D7+/sRpRhVzDmmXs8IOafchn7WkNavfPIpTZ8?=
 =?us-ascii?Q?v5eDuhQ/EN+JvQRFAIy7OtfXsirkLoMCUR+WUI5Yq5EKdpK+zbfNaQ2t0akc?=
 =?us-ascii?Q?y6RXsJnDAFrgEaPmA7EZ2Co91MUtmeHClRN3dPqusyZJKHNFo/jj7zWz1/aK?=
 =?us-ascii?Q?BU0d+PWpvsZpAhnOe4ar0Wp3bB1xU2S4ap5GXbtd+ublVWUhKtRUFMgTQevR?=
 =?us-ascii?Q?GOOCzr7WaR6gi1TFUPtCjD1G1qBR5Jh5XYMcXnGs8LkwDf7jamY/llMlyoy4?=
 =?us-ascii?Q?jp4RkvTvix9r6/sVsEZgy/9JiurW5FljDm077ThZESrvs4YkxkIBoYYgl/KJ?=
 =?us-ascii?Q?OW/WGFIZWeLn1Vuxxh1ILVMPqM74VeRAy16CcYPUXVX856M4UbZ+jjXlTiKH?=
 =?us-ascii?Q?2CS6F9r9GQDvvmUMNdbcK8GSzO0CQe+lr6tnFhpAT5FuG98EOGQwadTkXTFT?=
 =?us-ascii?Q?B8F7yE7FYZRMnzRUVKo2u2bSHMmuxxN6osuU6CmRrYWHrXWY8AhnIFOIe0uj?=
 =?us-ascii?Q?yxOdDmyjMBpmtFknUlqmCEWx/QFAzZAlfDWYAdtz9uIyjsrMnn/XmqG2m9wR?=
 =?us-ascii?Q?iq7hAFB/EuXdjHdondznmU0hGVS3Ll+tsAlN/niwK3HHPDuJfXAhuOdS/A04?=
 =?us-ascii?Q?O+P7kNX7EtVd35fcsS9G5KKJxzm0K/RPdh02xp//ZUtSOkP0OoIUlMj3UJaG?=
 =?us-ascii?Q?cleAKivmn+6TAOUvg8i6D70t2m6c9GMcu9AfIJ4R1fdw8jKurkLFopMfe9Co?=
 =?us-ascii?Q?m5bB1Ne+qwUjWXq1TgLjJT7MtkUUGGw6pwoGSL9ufQl4Ou/Mz9Gk6BGhCLH9?=
 =?us-ascii?Q?DLKXT59whxw28vYJ/A6j2KDrGpCgwl0Y6nHOzFw3+N3sOF//Y7mXJo/KpRWv?=
 =?us-ascii?Q?kbQhLm/UBT9uxF9vaAxbafuDwwaGVkXLuasIZDW5VQC1cvyB7BDAypjzmScz?=
 =?us-ascii?Q?XLKYeK85PTGUYRYDJpiuwD8T0ke3gWRUPWVnd7QRA4b/pjQFNZLDqaOnnY0x?=
 =?us-ascii?Q?wLm6NmFNj8BPdTb6Lp2L8Drpq1V9RqVbLjn/8O9NvlH0v9HPkClvzdrEG1du?=
 =?us-ascii?Q?2AHjw4e6hKYhPDm/cW05ECg98xM4ClfBCZq346F6NJKN0CRVDr5PO8tlGM0P?=
 =?us-ascii?Q?uFAhykIzEh+JNOnyQJXUuwZSYkgJ1pfifb4vGAnK9xaC6b2k6gTjkiILXFQb?=
 =?us-ascii?Q?s6Z9XfkOA6NfEVAsfiVK6g/vEN5OgYV8roB1kheBtm5eITzQ1zerUfFkFRv0?=
 =?us-ascii?Q?t0+lCWkmb0gmUJaShUBuCknmBzh20pI3VgPbMazeJia9aMu0deNGlI4u9GZt?=
 =?us-ascii?Q?0ZdZmyY5GpRXH6Pufr4+FgiZn4rbFmSUlUR8RzmFt5pcyIA6G67X8XthSrmO?=
 =?us-ascii?Q?FVjsJutBDC/9L9bQosaQMEPSzdcOqMImWByKwItAlhCx8H3PGFn7s21BGlpb?=
 =?us-ascii?Q?At49gHCaCAfEZhX6zrLf30WTJnYt2IclQTqhyz4xE5RmQ5+g1aZPvWCVJefu?=
 =?us-ascii?Q?v55Lb6SrJVlxfh6ybWg6RrKDmgANDYp0AKprh0urXg0wfj6JWgAH7q08qPPT?=
 =?us-ascii?Q?83CcvsgCYw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 50b6d391-dbe4-4965-8e04-08df55f8fc8e
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:33:18.6425
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bjuS0Tb65W8C+hpbRSb7xGP+PBHAnFGkbJsz3iFL2wFaWxEMg7Sx3dOyM3U589ljIIa4l2uGFyjL7em5tEfkIXk/is0oLCqIp/eDfFM+gfU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi Cosmin,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 11:59
> Subject: [PATCH v5 02/16] counter: rz-mtu3-cnt: disable enabled counts on=
 unbind
>=20
> Unbinding the driver while counts are enabled leaves them running, leaks =
their runtime PM references
> and keeps their channels claimed.
>=20
> Enabling the counts after rebinding, or requesting PWM on their channels,=
 then fails.
>=20
> Disable all enabled counts on unbind.
>=20
> Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>


> ---
>=20
> V5:
>  * new patch
>=20
>  drivers/counter/rz-mtu3-cnt.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> e9f31cd83e00..a030f9f03d15 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -837,6 +837,26 @@ static void rz_mtu3_cnt_pm_disable(void *data)
>  	pm_runtime_set_suspended(dev);
>  }
>=20
> +static void rz_mtu3_cnt_disable(void *data) {
> +	struct counter_device *counter =3D data;
> +	struct rz_mtu3_cnt *priv =3D counter_priv(counter);
> +	unsigned int i;
> +
> +	mutex_lock(&priv->lock);
> +
> +	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
> +		if (!priv->count_is_enabled[i])
> +			continue;
> +
> +		rz_mtu3_terminate_counter(counter, i);
> +		priv->count_is_enabled[i] =3D false;
> +		pm_runtime_put_sync(counter->parent);
> +	}
> +
> +	mutex_unlock(&priv->lock);
> +}
> +
>  static int rz_mtu3_cnt_probe(struct platform_device *pdev)  {
>  	struct rz_mtu3 *ddata =3D dev_get_drvdata(pdev->dev.parent);
> @@ -881,6 +901,10 @@ static int rz_mtu3_cnt_probe(struct platform_device =
*pdev)
>  	counter->ext =3D rz_mtu3_device_ext;
>  	counter->num_ext =3D ARRAY_SIZE(rz_mtu3_device_ext);
>=20
> +	ret =3D devm_add_action_or_reset(dev, rz_mtu3_cnt_disable, counter);
> +	if (ret)
> +		goto disable_clock;
> +
>  	/* Register Counter device */
>  	ret =3D devm_counter_add(dev, counter);
>  	if (ret < 0) {
> --
> 2.56.1
