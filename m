Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205788;
	b=kXRFqL+/jxwja9jTe2IMVq4fWzF0z3cD0SwBCJVxS+uxs0GDcFdqA3y3AXMz4AIdV4mA
	 bXI5j89PHzR0S3NDBx8pQSjx4R0HF0Y3sDzfUcW8Ct2ddaej+dL904Qqzn/e4De3u6QU8
	 l9fySWsJK4lewLm2aMGdJuAvkggOH6FCGQIT4joBgFzwAy2noW6G++lAYfq3yKxtSR5Io
	 oR2Ob2tcVvwTjQYRbkqYBChLbUOLxbqAamzr+OMhk9bpsQKUS+8/JgXRTt8iwaigvgxI/
	 5SIEUb6ZdY3/U8aJo2rUjVygF7NKFOiE/nHo55OPeC+pFKp515ux1rhWqK/2G0NmvvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205788;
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
	bh=eDN+cVuIhTF5bw2C88bvtsmsFM31Sdza5One1CMfVtw=;
	b=fkj4f4HyfPpvJ+PhrkLlSzmu58b5dHAlnAwGR79tSzUU5CJ/S9WabiVmM39frLhAjIGn
	 rL1R5C4EIQzLHa2tXGHT8ka1gW4wrooAEOVDJfRxzlN7EKDLe+qoH9mP9lF8ZSoTmsQW4
	 rCZqw2a9ryjTqNReXPSoryDD/ahsuseJdTelvHM2VmBOj+vZd6rdwqgaw0DY0ij81mkap
	 5acMIvMbNy2qjQALUAqZtj9ZRV7CvwPhmK7S0FXxshNLADJED6FNoVdqU17sqZmlzQ+FC
	 ADVHjPCaUoEUYWjqisvAqtJuXhg7qcWO4A/lFVr2uBEHx/0nk1URLXw181AtYXFJGig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pAmEbxDt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.8
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010008.outbound.protection.outlook.com [52.101.229.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107C0606A335;
	Wed,  2 Dec 2026 10:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107C0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pAmEbxDt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+Rjpcv60RQR+SNoT3+0BPfh8FY3i67bKKgdjdqjVHvwiDb8TgwueE8zxI3tSkOjpnNQSyWdzNF38KYWOgeWzwHlI+JONCZbp/VQpnm6Nh8L1wJG1/8Ee3+IGAEin3JdTBGwg5XcPdxMmuQfGKTTDCKU/DTxFPwqPtO3DRNmJOv5/MdQhMu/hYp90k/XmIkCcFZupy60+72DK2IHKanHdpp+gCqa1sbw0WKZFmky4etU4t4nyDMPLThEoOYgIM8jyGsNESkJ0rnj6A4bXlxqUVCjukQr3J/UUoIzggVq0k58gIdJFPO1lPuNhnrAjdkFtng67dmlhrV9FQPT2FtWGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eDN+cVuIhTF5bw2C88bvtsmsFM31Sdza5One1CMfVtw=;
 b=yRHMZj9NoXHE2YppoNTBS014z9nqbl9C6olTfjp8x0sZDpXF2LD1a2+Z43xuYHgcYkL7PYRjxMIudsy4pkxFjfIiTFmOVNaFVwoQawdjMO9zx+5AZacpt/eYQynNOC+J0n10xLBH3mnTSw40Rl0sOlK3JdgMwNUrSUe7UuxonItTvTTS+twVXlYoYuLF2L1qbmeoM0oSOtJVh8hbiYEbYA6Lc7AaK87O2wNsouj573JactWU/hEdojJsDADV4gqNxQ120fb2AOY1mvwM3D3JQTRleNa6riVXEVSc41JnPaa6fVcFOZdgnOVKi0TrR3cxk9UsupIQoVmN6lWEiFPpZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eDN+cVuIhTF5bw2C88bvtsmsFM31Sdza5One1CMfVtw=;
 b=pAmEbxDtpUIvh5UEUSG28sSSd585GthOU8Tk0T3AGWPU2312dGSrC28f2CmTiYlysGUHDLkwKpERMlXKOFL1VgHJX3qWPTsD/tVHBsdBhIwgVKhJPOuLL/wjEcAGDw3LJtwQyigICV9z1A/jEr0ezMHT72GGumFXOLakZHAs2Jc=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10666.jpnprd01.prod.outlook.com (2603:1096:400:293::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:03:03 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:03:03 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v4 11/15] counter: rz-mtu3-cnt: cache direction values
Thread-Topic: [PATCH v4 11/15] counter: rz-mtu3-cnt: cache direction values
Thread-Index: AQHdgd/3xGbMFIR9kUaZGROb7Bk6xbdJhGVQ
Date: Wed, 2 Dec 2026 10:03:03 +0000
Message-ID:
 <TYYPR01MB66031823C0C587D1BB2042C1864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-12-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261201220257.647022-12-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10666:EE_
x-ms-office365-filtering-correlation-id: 6facc684-a9e9-4b8d-7893-08df505b746d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 24zpvg+hFn34/A/V5oo2sTYpIXD3cSTjt7WAbxMMt8kiE/TMskHg8CQNvmC/WFWqEjul0ZSOxin00UWqhlt4/M7xNlArYKyhvN1CHbmLCrJkBwFQrIcpj/Fe7cGCRp7RpFm8GW9BJmxadewm4ShWcHj54Q0w7c/riQgUtp4+nfclhYeqWcAx1+fYL+pGlk7LAFTZ6AEJQclPSwY+fLW4CfF3z7k/9ylymaBVrBPr0oiIK3KtB/yIZCZPIUYOjc7ArGTpkFMblxbcl8rojK8zK2T7JBBBPZC85GgYS4jiOWtfXWHNdGtXNvCUlW/sF7wTjxgaFtEK8bHVqIzzwU56w11qAb+nruRHLxkDVQcRw3NAuwOKvwApmABNn25or603Sl4ptMS2/WEOG9IW3VWe2e7SSRTuknpzHJ54vnZ01/hOdEFdt4ZPDSiD7rCr2cd4DJe7fG8VzgSe0k95pGwukPSh73fn5K964rXTdmmUYYfUp5lZ+RUJS4qOxFe92gk2OVBpSerQZXjKHz+eitDd6GNxFM02g7qOMWLT/SrxpRxtviIDFt8ruaEqQ02a/HoFU3CbibA7IZWFXY0bfd/qwdVZcQ2FC5lxgLx0hOkO2qXrg4QqccLBIl75e/Xwd3I9e4MV7mSUw5Bl655bbWBtVEolUJ1JpCh8ctZIffJdqye6txqyII50CEI0JVPGsXWsSsTAudsfqjbMLv52Fbu6Zwwh8bkLZnY7wSla0JX6apY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?pm4jIjNBIhKzIjAc3MOpgaWOjlGqAsX5i65UDsiKeIatiQ0aJXOGDhM9hTM6?=
 =?us-ascii?Q?WqkMHO1ALOC/mCLZvN6oDaSCPEguL6UduFAmto6dIpiPs25HqRmLAtZQgB8J?=
 =?us-ascii?Q?jhwllOxgzDkYXGlk6A/087umZSV0/E7J3Qd1Ox3NyaBGxR999JMgPO0wKowx?=
 =?us-ascii?Q?OWOuzLYhZ4IZDugyUA5W3Qe4o28PKvh4xUUa2NAvtnnFRU7/Jd6SEG1ZEA+E?=
 =?us-ascii?Q?ytCmtST4R4Psj+XasOJhej4ixVzm33ELOpvFNP2EqsxXi8yEZy2Fe983fIc3?=
 =?us-ascii?Q?fTehatX8SV71HWWbTK1yD3XKrbQXZtAQi5ECS3+SI8bn6T5dfcJWpZMz1MBZ?=
 =?us-ascii?Q?ZzZA6iw6dk960fq4boYec8qKW4SiqbkJEPi3XiOAzO707n50go1CxT6PGlny?=
 =?us-ascii?Q?We7zYCQJyTCXHkZI+vWD1jgDipF9qVyznmjxM088E159I5sOdUNBccxO+e9E?=
 =?us-ascii?Q?432YXPgHNQ6zWeoh+mlQiiX65SQT5p9wdRtRNyw5YwumMDJeBQ6YUxc4G4Qc?=
 =?us-ascii?Q?16hyUmrrsuTm/4uY9gUN0W+3+MF/R2wDMUro6wY18MzyW1ZE0PMiPPhBd757?=
 =?us-ascii?Q?2PlPZypZN0za4stO6ngn3wjVA673Ud7oGdRO9quT9flROtV3DFOaobdSnGZv?=
 =?us-ascii?Q?KAtE326Pb3FKH7MDvFM/qMoCkF6XvH7ru9TbEyrZWAZ5GKShtLxlLVZH1/sH?=
 =?us-ascii?Q?k6P6jGkdnYJB+gfSGgufCpE9O1B7AJagWexcBjQic381ZvrgfolMho/zxZiJ?=
 =?us-ascii?Q?iuCadeoJgF5V8wJaoIYR6dBgjWvgwdNMPWB0eoZPYAI/vJ8DtbaraYZuaEyo?=
 =?us-ascii?Q?Ny++eq1QUzOImhe+U1OAYaXd6W77Q32mgrnpT8c5HwyVZ0F1EjzqHhsOedH6?=
 =?us-ascii?Q?tO5QbyBb66HXul1MbYV5OxeQjG100+ueaf2nJbi4K+bewnMUMZEUHL1LgI96?=
 =?us-ascii?Q?lH4dOtRqBJw2EjaVsD8K7WLgg+a0ZCmDptoBiaXKaxHEdq1IhVdH6GTQXGJx?=
 =?us-ascii?Q?rnZ9VZcNUr/9qsD6zRAiBC/aWwD9cWFWeAFFFCZbimj3SEui0xJArs8dHaVH?=
 =?us-ascii?Q?eACO9YLiU4m2vaeXTi8gpsLBI8mF6S8/Lqh9e+VmFkoQWZ1EHFfyMfdkT/br?=
 =?us-ascii?Q?2UEMY3vsMFT6EbAVJBxFsJNAwySnp0JtjEAUcKRyD2e/VAm1x2SDF4ql6png?=
 =?us-ascii?Q?xwEWG5WxT1qeFuR+cA1gwfnLXrT6ZS8XTAwn/482TFPEUgrWjasqTwybkOE+?=
 =?us-ascii?Q?Onq+bZsXzjGEC2uaE9tLnRwEJ+3Rdqkx69LHSIWjdVqXLK31DIg7kkNpP1x/?=
 =?us-ascii?Q?de3rAxNDBxva6NArVBK3r2rQmVbyovzZM79Ae5gZvs2+PiMP4YQ0iFS2uiK/?=
 =?us-ascii?Q?Wc9/mn/sWGdDYnbrZnIGLA20tW23oNVVIsda6nmUQNFQsL9U1ymWGlWj/k5y?=
 =?us-ascii?Q?9lL2l+W4DUtcruvMivso6RJkCQyWxr/E00nBmHVRMVYforWSXIWLxhYrIVzw?=
 =?us-ascii?Q?FG3YOsdo3lQJ3+HV1cTCuuiSDRLDiTmjR0Tf0PbEPP6QHUe+OP6FfWvh8Oe9?=
 =?us-ascii?Q?6T7jTlucviAScjRbsgcMxLH7wHP2OYtajwiugpCkqzuU76cxXQw/thzUcwns?=
 =?us-ascii?Q?XSPRq85+7Ke2i11ASetgMylWkNHMImVu4cylYtEnohLecCU4XQeObXJGJ9Mk?=
 =?us-ascii?Q?4yOeZ5zBF4j1a84i42InB26sZy/q2t53GUyyBz5Sn7ZvfyB5XX96NiSfhDUc?=
 =?us-ascii?Q?cr7UmJiuJg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 6facc684-a9e9-4b8d-7893-08df505b746d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:03:03.5329
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kpdG09ZhHzISOMUtaYRK+EJD3ZIs/S5v9dnrPZpMohSCffIl52d86o0fx70q3wrBxK53MpARGSvsDXuBecLJUYkUY1HQRmixNeBNQz8A104=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10666

Hi Cosmin,

Thanks for the patch.

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 01 December 2026 22:03
> Subject: [PATCH v4 11/15] counter: rz-mtu3-cnt: cache direction values
>=20
> Reading registers without the count being enabled is an issue as the
> ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
> with PWM operations.
>=20
> Cache the direction value on every read and on disable, and return the ca=
ched value if the count is
> disabled.
>=20
> Since runtime PM is ensured to be resumed if the count is enabled, drop t=
he pm_runtime_get_sync() and
> pm_runtime_put() calls.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> ---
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
> 4b13716d6cb7..0213042525c7 100644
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
> @@ -186,6 +188,13 @@ static void rz_mtu3_set_phcksel(struct rz_mtu3_chann=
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
>  			      struct counter_count *count, u64 *val)  { @@ -318,18 +327,17 @@=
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
> @@ -472,6 +480,7 @@ static void rz_mtu3_terminate_counter(struct counter_=
device *counter, int id)
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
>  	priv->count[id] =3D rz_mtu3_get_count(ch, id);
> +	priv->direction[id] =3D rz_mtu3_get_direction(ch);
>=20
>  	if (id =3D=3D RZ_MTU3_32_BIT_CH) {
>  		rz_mtu3_disable(ch2);
> @@ -821,8 +830,12 @@ static int rz_mtu3_cnt_probe(struct platform_device =
*pdev)
>  	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] =3D U16_MAX;
>  	priv->ceiling[RZ_MTU3_32_BIT_CH] =3D U32_MAX;
>  	priv->ch =3D &ddata->channels[RZ_MTU3_CHAN_1];
> -	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
> +	for (i =3D 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
> +		struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, i);
> +
>  		priv->timer_mode[i] =3D RZ_MTU3_TMDR1_PH_CNT_MODE_1;
> +		priv->direction[i] =3D rz_mtu3_get_direction(ch);


This touches registers and depends on the parent being resumed during child=
 probe.
Maybe probe should take a pm_runtime_resume_and_get() around the read??

Cheers,
Biju


> +	}
>=20
>  	mutex_init(&priv->lock);
>=20
> --
> 2.56.1
