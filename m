Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823313;
	b=sn4DKx3OBTA27eXaqlDPWlaEFCvyye6FRJYWRWgBCsxhQ8BzU5Myd5Bkny2gOojhNkgi
	 3hppFe16b/z18/9JtfHWeCDoji0hsqEuH7xZ1f4B1rxYWBmdtlRCJKc+/ptV9nABKzNec
	 lNnCxwzZwEt3BSptMHbvGfnFFVqEfJi/BFs42z9puB5nT2h037ZHaYEFsrwJ60Y60G9N1
	 I1jYvzpmwYSoFg5cOfOERVXW0thHrdIPcoWrAnHxRgL5Aqj4Nf8TgTauodgFS1zwvdqQ1
	 6sgdpiwuxWbJxoAL7XF8ECOMXG8WNzDhXJv9laNetE2y9mGCVq5ruXulgNYtkPuerxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823313;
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
	bh=qvXLEkLRYn5n+f3p2rftKML62FjiQN2z7QulknSuChk=;
	b=pNpAB0vXxJx5yQ1cwLjT+CTr0dvov69AuLbHMHjU+EnB3nddl7dOSpdnE7DCuF2xCn2d
	 0Ud9NRc0u4LWwmUKol53IsvrNJydIjKl6wJqCukJHT0SMpTc36fvtZtXrInb5J0In4jaA
	 Tj9dtqjQDRk1F4nvV2Fgi3GjrW/li3Q/Okuze5QiFC4oUVoj7NHcjwSG0RTpYV2kfkeix
	 2pGIp3P6Hc3xhO8VY6iZJ3AdhaFEJRUePhR6Qmib6n8oJgjci/txE1wQoPhNJLsRJ60cq
	 rl9KGDAy9Czu5eBa7BPnylTKCHnECxLxSx1pJqn+OjKjwmdVykd1zMFgo9n7kztf2cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fh8PFbnr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011008.outbound.protection.outlook.com [52.101.125.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D61606A69C;
	Wed,  9 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D61606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fh8PFbnr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J094SEMsDvo2QZ6AJxYYQ/hZxlN/sxVHTxZq3n73ar7BqZLylH3HXdS0/WQoJdYSnemhFd3LGpB7lqrdMPVfzybESWrJ/+SCQDyJ202FJDccYv/t/78pvv/7H3VRfQ9F/6vloycpkxENHbvZeKb3fFaK/beJEdtB7q+LykVPJuNq5kGcvq0eZwsQQFq1CAXjc1X+ncCt1ZgABgjtPAFghjtgGaNlxSh78GK1xD7b0/wQhXjCLQh4QO5LVC8LWby1SnYwokSEz/U82XciIwJsHubjCphEJpC5n37Yn8YtcSdWfFoVkJ8PMymtJEhRmqkGlO4+fsRE+GP06FCikwY+jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qvXLEkLRYn5n+f3p2rftKML62FjiQN2z7QulknSuChk=;
 b=VnytZjXM5cYWfS9rM5pdFR/p0uycpj2yuDsxOvQHg52bWDpIk49QiD9jxha+RJ8WpIvj5Ylvi911Bz9MvFtRWIj9qtsx3x+LZr5WNX7y9wGMF4VwI/h/mWSYvwXOH5tZZXxqM9+llVhNLw/lIPrd1mUAtJo28jlezv989dvrqMRHQr7LE6VdqdyNb5xRj/006ibxs8aI5VMnKyfX6G+0RXVsNFOP6q8PUb+y79ImFTZHVcQF+ZY+f+7SEBaTzq/zC7WvtmbcZEe5ribl/ayeFlq33WD0ohVE+CKiAatEQeZ+KTnYiz9tFQA9xxslf12Lcd0PATdb0iExDAm+glcCSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qvXLEkLRYn5n+f3p2rftKML62FjiQN2z7QulknSuChk=;
 b=fh8PFbnrZejR32yNrjZczR5wGtelImiKW3FEsJHcns59YlUq9l8XU/OL4Sa4/CbUAsylw/F/kEEhXGnS9VqQFflfch61qMNkIEH0EkxwVL8eiQeDG9VDJEm2T7QdpoOfvJhGhlVW8HDpf/8NsS32VfyYmkzS37QG8rjZDii4YpU=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:35:10 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:35:10 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 09/16] counter: rz-mtu3-cnt: cache count values
Thread-Topic: [PATCH v5 09/16] counter: rz-mtu3-cnt: cache count values
Thread-Index: AQHdh9UAVmSkIZOZeECVYbmvI1tCb7dUtHjQ
Date: Wed, 9 Dec 2026 13:35:10 +0000
Message-ID:
 <TYYPR01MB660386A4157FD000AAC09D7086552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-10-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-10-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: cb6e9a80-3158-4f6c-9c42-08df55f93f0a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 sd+IoU/+IxDfDBI0DpW+5m5JJEtUclgNfm0t1hFz8Fv8dFaTXeUDnbDorUjd6HgnssFZ6JRmb1So/Nh49OHLOgrZIrYeuylUe4TBBjH6dwOFpE3sFOECrhBoaVGMQpdzEbW7agWQDdLBITrrAL+qAEh8SLKN2ZYPdOQda2dxN0xpBSjI16SIo+xeAAK4B6OTd+0wVb579OALZICSPtvhP9oDqgQ9KiuOck3c3XgAW8MXAczQSvAZje9o9XAPpXzY7+fQLZzwO5eudQTcd7WbFjmQPUko7Fv/FeO/mO1/+zgKDWXq1Zl1hTNkumK7z0f7t9TksiQoZDLop+6DgYOeLTnt0Yjhcy36wRNJix8s2IaSdTZBiptmjKE/VxKcWLBXrCV0fvSrrKa8pBZK1lIcaD+kHv3tRKgvcGP/ahTc+gCBpgXBKLzyvt1167pyk8gQOsjrJsQ5OdsogYZWlS4zYP+CEMWo6g4tNmqNoGkFo608w/rLNMDW2KLw0TiP7L/HZO9aYJk0nn8nsLQALIy+Nykqyj3oFDZb0Hlu+m8z/Qt/fzNyRkd5oQMBXliM0YPiINnZ4T08SBATYXVkwiEbIItBG83E4bb01LNyf8J0We3xc4mcJSxc1xavT0ajF2/ZpMjvtES8TLzjL8/w1bF0FITIlV7ZicLHms6WTIF1Jg1emeyegdKxuixG4bF3GDae2VQhQR8G0KOVRxbq9Owe3X2uKYOincDDPVxabcigpmU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261026121527099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?G8UggC9Z/h85hfgx87Io6yDxyO5W4CCWvEUkFp8EK+agQtDA1/JeTT3/bVpt?=
 =?us-ascii?Q?8Vn8YTxG1t7DsLmFJw9h5NfoD3rfQ/5SDM1iF8Tx2zpKFxpUfxHgvjISFDz0?=
 =?us-ascii?Q?uVJ+ljIA8+lJZFXjH9QYJm+ulTAf1dzN4VKUQ0RW/7+aJc5+Y6wEZVMNmSoC?=
 =?us-ascii?Q?VqGykoJp1JXW/Vg0k/yh/OKMZ1VJJyTJ0qtswzSAz4IFjMxCMtUVzXUV10pL?=
 =?us-ascii?Q?wiP6O1xv8dG9QJ8a6ml5R+gcD7i93ZyaU4N94XtP0GhV9zlp64WFjk3h4BwT?=
 =?us-ascii?Q?ekf3d7yCSVtoblwAI+n6LN6X96290JuPR8XhGHba5aAxzA89iW1dfgxxHmnh?=
 =?us-ascii?Q?yKT6mIAheU2gdu0hFQEvOtljxGk7Xzm7E3A1Fm4cyYs0ATsZHZLDFmQJ10Zd?=
 =?us-ascii?Q?nHRap+yYN84WlR7lU0zk6bv4rfLSf2Y2uxMXJlxVgpOGBndRSju2cq+nQZ2x?=
 =?us-ascii?Q?yOvyTDZz8FcjT+9Tkz4cqKhwOrIXBA5fAu4hmQiZy13x0Tqpa5N0wqZFRXtU?=
 =?us-ascii?Q?ZAMst8pKHjseysn9PrqKIfdnzhIVQlksWpXsO521yEqhhSxjFh0Znk7NdEDF?=
 =?us-ascii?Q?uNgcP3Ss3Hx6FLt0QS2vTMayKYRjnAgOBC7QqATeBwZZi2jnfxEu2yVj4gEv?=
 =?us-ascii?Q?ZHHv8ZoGweVb0QeblF5oGWIfnL+hl2KjeFfpI8iCG4dgfyDtOwp7go6uIofG?=
 =?us-ascii?Q?7PB8LL7sZT73NkYfdlwgoU6YscgjcDWaGGDjDC6yOeRH/DuJWao9K04y42g5?=
 =?us-ascii?Q?afdWyITlCgfsvOHEuUy28ShQhaBd2S0z+ojKlyuvK659f1I2BXL/FjxJ18Pc?=
 =?us-ascii?Q?wlDhmMNlWDPoZ2GY5Ky1oOJb21ZS3xDmkJjPw0NmFTHRSQHxR0Wx4Qx+AfXg?=
 =?us-ascii?Q?yqf9Hs6PZbaxYY85IRKMgxB9rrrEc4VUX53RLcudOH8g95lEvT+fs2fIpOEw?=
 =?us-ascii?Q?fpDYRPtsKq/ngKAb4FSvLJ8yX2B55Kxr0O0oBPIwgXQp8H+2PLLo8DYlonpt?=
 =?us-ascii?Q?1I+N0ZiuUx9T3AtWi/S5ky5edAy23yErJizhIQJ7wDZBzYeOCoOzEVDfZQKd?=
 =?us-ascii?Q?H8KAqzuqH/K/x/Gg85vUKBWxwUglvl6xHdd0STtnk/2A71z/28cfykOBw2gl?=
 =?us-ascii?Q?apMx0qoBMfF4lmgpFDjOG+hecB/Do5WYZc4epUudpGPe6CH779BxX/UKKosx?=
 =?us-ascii?Q?qItzkxoIlOKFfFpPQ4Ti826k0KoOzk/lMCXWv04sgL86+gAVrMsS+bmBz6rs?=
 =?us-ascii?Q?x5TAii9FWdqOpQvcehPL8kLsOkr/C3DBgf5QGOecmmC7x8rgBKbzhCcK+HXV?=
 =?us-ascii?Q?bPHZHIoimXFjKUFvWx1pzHGLJ2d/PXm5rlImaLPwlq/SDYSY0UIRUkwdg3eD?=
 =?us-ascii?Q?E4DcZCQ8CEo0/0SDFx2qkn3gm7JS2/qb6WQ3bBaIsXMNnUr78zBPnZp24K0L?=
 =?us-ascii?Q?C01iDhzHXNM57NSD2Amqf7flTL8akbKIkmFEEdnXsZKLApWBFWROvQuvndND?=
 =?us-ascii?Q?IAuUE++D8a0hqfhqt3fCXCqi8Ltcz52UtzcYf12xnitWI0gbK8Bv9YrOUq60?=
 =?us-ascii?Q?POu+s8HQ7u5nA+XmyDVKxxagL6a9S7UvrdvoBC/v7uO54fDsTkEP8oimNpGM?=
 =?us-ascii?Q?DjL2NbD7rFuF08fuole2V62yTXCYt0Epznnk8KzdfSR0DbT1wXa1SaV9lsA3?=
 =?us-ascii?Q?N7v+JA/E0OFDL8MVpUtbj+FVMkV0nmwUkZDrJA7ZiCC32owJBOA7e5wEqwA1?=
 =?us-ascii?Q?MyZqt2KrfQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cb6e9a80-3158-4f6c-9c42-08df55f93f0a
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:35:10.2438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vZ2mby1VN5oOqv+btzfQ17Z3dmLAiOGXF55xvzvA5lTLP2qaESQZKKGKK1eaQ95//VHoWvRh6t4Oam7EIIfAywTfhR2qgSHQfWwYYZGQoyk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 09/16] counter: rz-mtu3-cnt: cache count values
>=20
> If an MTU3 channel is used in counting mode, and then in PWM mode, when r=
eturning to counting mode the
> count value is lost because the TCNT register is overwritten by PWM mode.
>=20
> To handle this issue, save the count value on disable and restore it on e=
nable, and also save it
> inside rz_mtu3_count_write().
>=20
> To avoid writing the count value register when the count is disabled, and=
 to prepare for the removal
> of the rz_mtu3_lock_if_counter_is_valid()
> function which is susceptible to TOCTOU races because of the ch->is_busy =
check, only read or write the
> count value if the count is enabled.
>=20
> Mask the count value to the channel's width before caching it, so an out-=
of-range write to a 16-bit
> channel is truncated the same way a direct register write would have been=
.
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
>  * add struct rz_mtu3_cnt::count documentation
>  * mask 16-bit counter value to preserve behavior
>=20
>  drivers/counter/rz-mtu3-cnt.c | 47 ++++++++++++++++++++++++++---------
>  1 file changed, 35 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 2af39f9295b7..167213472e0b 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -67,11 +67,13 @@
>   * @ch: HW channels for the counters
>   * @count_is_enabled: Enabled state of Counter value channel
>   * @ceiling: Cache for ceiling values
> + * @count: Cache for count values
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
>  	struct rz_mtu3_channel *ch;
>  	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> +	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  };
>=20
> @@ -157,6 +159,23 @@ static void rz_mtu3_set_ceiling(struct rz_mtu3_chann=
el *const ch, int id,
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);  }
>=20
> +static u32 rz_mtu3_get_count(struct rz_mtu3_channel *const ch, int id)
> +{
> +	if (id =3D=3D RZ_MTU3_32_BIT_CH)
> +		return rz_mtu3_32bit_ch_read(ch, RZ_MTU3_TCNTLW);
> +	else
> +		return rz_mtu3_16bit_ch_read(ch, RZ_MTU3_TCNT); }
> +
> +static void rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
> +			      u32 count)
> +{
> +	if (id =3D=3D RZ_MTU3_32_BIT_CH)
> +		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TCNTLW, count);
> +	else
> +		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count); }
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  { @@ -168,12 +187,9 @@ =
static int
> rz_mtu3_count_read(struct counter_device *counter,
>  	if (ret)
>  		return ret;
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	if (count->id =3D=3D RZ_MTU3_32_BIT_CH)
> -		*val =3D rz_mtu3_32bit_ch_read(ch, RZ_MTU3_TCNTLW);
> -	else
> -		*val =3D rz_mtu3_16bit_ch_read(ch, RZ_MTU3_TCNT);
> -	pm_runtime_put(counter->parent);
> +	if (priv->count_is_enabled[count->id])
> +		priv->count[count->id] =3D rz_mtu3_get_count(ch, count->id);
> +	*val =3D priv->count[count->id];
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -184,18 +200,19 @@ static int rz_mtu3_count_write(struct counter_devic=
e *counter,  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> +	u32 count_val =3D val;
>  	int ret;
>=20
> +	if (count->id !=3D RZ_MTU3_32_BIT_CH)
> +		count_val &=3D U16_MAX;
> +
>  	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
>  	if (ret)
>  		return ret;
>=20
> -	pm_runtime_get_sync(counter->parent);
> -	if (count->id =3D=3D RZ_MTU3_32_BIT_CH)
> -		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TCNTLW, val);
> -	else
> -		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, val);
> -	pm_runtime_put(counter->parent);
> +	if (priv->count_is_enabled[count->id])
> +		rz_mtu3_set_count(ch, count->id, count_val);
> +	priv->count[count->id] =3D count_val;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -382,6 +399,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_=
device *counter)
>=20
>  	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
>  			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
> +	rz_mtu3_set_count(ch1, RZ_MTU3_32_BIT_CH,
> +			  priv->count[RZ_MTU3_32_BIT_CH]);
>=20
>  	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
>=20
> @@ -398,6 +417,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_=
device *counter, int id)
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
>=20
>  	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
> +	rz_mtu3_set_count(ch, id, priv->count[id]);
>=20
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
>  	rz_mtu3_enable(ch);
> @@ -443,6 +463,9 @@ static void rz_mtu3_terminate_counter(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, id);
>  	struct rz_mtu3_channel *const ch1 =3D rz_mtu3_get_ch(counter, 0);
>  	struct rz_mtu3_channel *const ch2 =3D rz_mtu3_get_ch(counter, 1);
> +	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> +
> +	priv->count[id] =3D rz_mtu3_get_count(ch, id);
>=20
>  	if (id =3D=3D RZ_MTU3_32_BIT_CH) {
>  		rz_mtu3_disable(ch2);
> --
> 2.56.1
