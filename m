Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206430;
	b=RaolR/BYLHgNpif+y4SXhd/QBTWCuooZusRsf+40HCmVRtEItu2pm906bM0P8yjXo7PO
	 zT3CfT6vYlDtZ4m4H1LU5qrCTky9udPgJPPZuPImB4bMbO+kG0/k6T4t6Mwmy/bptGZBi
	 FGTEP8I111qTdOjRz9mBMrUcBa8FolXKSDPTY5fIkV2sALl7YUSKGAyYmDkICy9M7j0VR
	 JltQTdYqLCbw60CWjpmWXtQct44vgU2PVEvbXnW//M0G6P5Uc/piHfQryrbPv32fNOaag
	 Sni6Iokbv5CxaVKvH/VGgw3ky224X9FQ5tb/Noxz5VKWhGuDNLyNriT/DuJtWLqTsIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206430;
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
	bh=XY9CtvWXrebpXikeyq6etgGJ8+UYKI4NnGFLncrysRQ=;
	b=lkIp+GjfFDsKvGY/pyRZr1jVEDheiFrtYCSmI08iBmThhHFzDDygMGGJhYBGwVh+JdVw
	 LUlERQaRBduMyCcfte3l8RxBnGxGC9sPODShCzMEXKMi/DRWW7aixaeIzbNjqG1c+DCqG
	 1Fg1JZbJlintYDnoQ1gEetf3g32otdYHXH1iwrMKNDhRKIlc2GJZt7g3OocCOzMEzcMjb
	 qIc5FcynLUAXGKNLi9/R0xGNsizOar1gy4JbEQFITaVCfpCYw9U/j0Fz0RN7CD+uXPGWK
	 L1HAeb48rHr4fDfSsRLF8rB4QIYlWPiJEb1L1lj+1X1qdWJ+cx2XBpTP+9FEMKRshxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QEW+nyIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.26
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010026.outbound.protection.outlook.com [52.101.228.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A01606A31A;
	Wed,  2 Dec 2026 10:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QEW+nyIW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RtMmNxFNqAw1l7sLoDlIvHOwPo7XSH+OUbZ9rwmAwjQ+ttA8NnUznkriDhRaGNMwAyaLs4PBygRY+GA15YVzzDiZkTEXHxUb9SDdkLWeDLze2sQa+cBKmk6wOsqLhvvQ8wWMhxQ8w2PjXVh9CAL+pKipPhyclpnSR80CsfcYxkVSqGbkMbTLx9pBQyz2O/x5YxdD6lbQ3v0xZk3JJ9YcWk+mwShD81cl7OtPkZQehJoW5eWXKGLvCeK811XiAxtbTxnVO9oh6AL2FbzQ3GMiSZu6jeyuj9PxqCEregUE4kBYOpuy3Rya9uvjRELokONozeEHXjgEL94Q2/QyxsEN+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XY9CtvWXrebpXikeyq6etgGJ8+UYKI4NnGFLncrysRQ=;
 b=RXGOCq4ZQAZtXjw1xxV8QPqC2PfGmkns37GhWpnCOLCKWg03XK7odUxoeQ+2DoP9MDU3hJOxP3kBx7bGhz4st7Rjck6uWTiwHR7co5J9L7nsKNzzJUYsDi3i55wDOOSzhcTDUHoeMSRoW05rfrtB9pOmAQYhvqzptn7xTR5aiRr0WHvOQppaqbgwMFctsMbw7ABAZ7MUvfZkQBJLuljBbbcWuCNcrP9JueB1btW005+pYPvlZJ0PmqCL8ytTBTD+/uocn/Lh2mK5ypWEXaKV6i0JyJycmlZvKiZlvYcFp2Xdqq+zIs4gk9nxXB9H7qreMYyeyoDRXA2+S1x/5Iws7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XY9CtvWXrebpXikeyq6etgGJ8+UYKI4NnGFLncrysRQ=;
 b=QEW+nyIW3ukVcNSRY9rF4Yg6IouN94NKbQ7GWrQyH/vg559p2oDvUpHZfOkFnMkNQijR5KaedC0eF82XIjg0m/7km4I7fVGpP7/BbEqOM//AafTx2r0+kLblA9/ig7CLHa6JgaI6WxcL8QFZkXw4+yscXI4A9lrY8LKDOKJygAY=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB12980.jpnprd01.prod.outlook.com (2603:1096:405:1c4::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:13:46 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:13:46 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprecate
 cascade_counts_enable
Thread-Topic: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter:
 deprecate cascade_counts_enable
Thread-Index: AQHdgd/6YB8DqWT/AUGg6FqaGZPavbdJh2Rw
Date: Wed, 2 Dec 2026 10:13:46 +0000
Message-ID:
 <TYYPR01MB6603697AF7B16C14B139A122864C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-14-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20261201220257.647022-14-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB12980:EE_
x-ms-office365-filtering-correlation-id: 1aed6041-f52e-4b13-feb5-08df505cf3de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|5023799004|11063799006|4143699003|18002099003;
x-microsoft-antispam-message-info:
 BXsWPhxWmmKCLVUmtrL1eaH1+hrre53MV/VFvl+xfZeJi9NFboYem8aWHaU6xCoxJjshU0v76CrNcgYsaW9Ck7WhsQ4YYR5oOjKlueEhLLuBtZl7MNJPpjxY/jHklHsh+1oa04SL6kfGsH4Fa5+epYXTBZAYE9YQMhDqDl9Nrw6O+qapVYpfy75yw0C3AmrToZvQDNINzcuzB0Vm8nbEPLxBqcJ0XLzpYuxhCt4HhgxuIWmKi1lvViSjuC5OQiZE85EompCduh3ryfXENp5lirIeL9nEP18ZYyxgldiXPX7617j0OKMlfFWSSNFFIm30PZz4XtdTN2lYlhI9EbsXADYmN+aGj2r1rgSzVLSkVSjpRDQwsOBpLYW1TO4BHwppd9cOviuYhZS9mpRJp6SPZpz+LEX26wDgz3Oy4hpqz1Jhv4iuvPK8g7T9UQ5Hp9g3BQDNBbl+jmj/Eye6sWMWFGO349z2fD0qDUMbgdDxVj86270Gg75usKCX4NDnCP4bhP00IMqtsmVg5s/+cnuKJcBQKEHklCxNwIVrbziQuNh+TFdEsK0o3Cg5qMyb2mX4pf28OHJ9Dx88wi6QzAebM8hlk4XGrdcamKXiDHWM0sageOSalfiNQ2Xjy/3cAMQTvNBvFn7DurhAkxSTbJ2Cks/WrKx7iGz4J4taTtMkMXtOXiJa0RdXer1YGDe73dVRVdo7KSSGUCGPLjtox7cn4wAjyRHYGySuvoLVlXqgMpo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?nzlv1rdcAwK+Ouo21oGcWdfFPyXfv1hb2HuYmguXVELf+wwe4kTxx3j0EG?=
 =?iso-8859-1?Q?ajMVK4MZ7xfAGnaW/A2GyEJFCvml6g4ns5lDprfK1EtV/89oODLVr33WeI?=
 =?iso-8859-1?Q?7f5gyZsn+UxOXIS3HHDYtko+s1hVpQQG6hJXJPntpqA6fmqqxMRhnpr24A?=
 =?iso-8859-1?Q?NkDHSnS5ovJjJ/nNVaOM4zEOwFodWEQ0Ac3nbhrkisuwAuHYEfp+9y9A7Q?=
 =?iso-8859-1?Q?J3bE/DzZZVJt3tFQZdAHIkazeue+8LMwPFSchjNjVsc3yl+vcmHCaXJ2fY?=
 =?iso-8859-1?Q?e/OAsoNf8fC9BeWcSqNBeiksiNZdE50gMgCri9Xs+97EByyvUGxMCnzlnk?=
 =?iso-8859-1?Q?epeZ1Uae/0GTfsZ/No5QhcUq4dUBv1fbFKmohXTv+YgjrVoZjAEIX/+VA/?=
 =?iso-8859-1?Q?Q/QWc7Aaw75r53uCJI2SDdmkqybsjyST+tvoRtf5uPAa1P4JNg1cN1dAop?=
 =?iso-8859-1?Q?Kd1qE9cvzpp93rIRJQy60Ev+BZHOKrQIaavj6sCWgGbF69LXHL02/A3oBi?=
 =?iso-8859-1?Q?jnh7iq9gmujEKy9sIxp/HiWmohpo+trH+1jlLU0mJQWhHoSKRw+dRRg6Fg?=
 =?iso-8859-1?Q?eIQ8G9xkZNVLsdTVNhLD/cwrzfnUSoky91eIXBN4VOGa7feZqRVw4DvuPc?=
 =?iso-8859-1?Q?iZVbe6zqv0i8erLBZjVKOHk94kTRCJ3AWtiP9ad42zth8DfsUAtkWLlYnW?=
 =?iso-8859-1?Q?E4eKsl7VGtHdeu4VgKGwf9t+nuk6hRx7gxpfzx16c5H0MN+uxSwlgNsjiZ?=
 =?iso-8859-1?Q?mKoD2GjgQ1nmjCnp+L13pWc4HsScxrpbQdHNxfAjl0mG3qS/SE7e6/tw4B?=
 =?iso-8859-1?Q?WWS34Rq52RjRm5aoz79t8U/DRj7ncF6SUo1TDF84l/Vzr856mRzJe324ZX?=
 =?iso-8859-1?Q?ITDuYltojEIwwdF8PLSaFVI9LoPi1nj+nROd/e7bG3a+uRvefEpM+gown7?=
 =?iso-8859-1?Q?iYr70b94tpElhaoSS95lkAxBOyU+cs2zDrxQ+LvZKs6TcUxevGZxyjSgA7?=
 =?iso-8859-1?Q?ioUv28IhhwxImurqYBrYVLIr5IU2LBqoHZhm6//bRUCzmO5TyjV+QrCWnc?=
 =?iso-8859-1?Q?zBO43qa1Is/bblEJgcZxPVCKMItKwxctU9EppRXaNjVWO2ViZKuJw2miUz?=
 =?iso-8859-1?Q?oMsWYZ+ZrNT5q93N6IhoFM32pthKVQX3cm60ljkLCoV4G9YYEptJQygm9e?=
 =?iso-8859-1?Q?APYMnQhoh3Wk9LABwBWkUsFuBDQaX/qFXURTNwXoEaO1de+gml+hrilX0l?=
 =?iso-8859-1?Q?JCXN/FHLwRSTyyJCDDrWExNofn0koka/f3pzWnNEe+uqzAZPN1l4A+2nGH?=
 =?iso-8859-1?Q?gQh0AS85atpx3jGw2x7u5I0QyKm+ZEAueC6+Nq6CCiCKPbqNM9Mp3oUwMp?=
 =?iso-8859-1?Q?sgl+Tpt2BNcSEY3C3ozdfN80IYSjMlqPlCGSuPMgfeFln3jm6+gucxDMuT?=
 =?iso-8859-1?Q?cv8Csw6ZhbbipoyCXfiVd6ebzYNIPMUmIGFN+rEFM0+1wjy2B4RxJF0x6x?=
 =?iso-8859-1?Q?4aUGOr0KSxSeJWAi46K+7Bw7xmqM81jztXsY3dYXuqmXrcahKGn8W7iA/H?=
 =?iso-8859-1?Q?y1lj5BCrlC0mSxBPObETm6jav1NhmtUvF28218xw/1Mf6ENclHJ121cHcD?=
 =?iso-8859-1?Q?86sFkzY0e1dmutwZn64PsWsr89QdNMIbzmmZ4clbCmU7tWEEvaPCJRu6GM?=
 =?iso-8859-1?Q?XuWMCP1/XdfpZtgnzcCaqceiQX5HwEK6YyMpHte/lMLXiSQCS8aDederu9?=
 =?iso-8859-1?Q?1L3XBH3ESW7wl/b66/uCib2klYs4n0vrxUzR2+m7HSfmlATzSE/xfn/anH?=
 =?iso-8859-1?Q?gDrjsf8u0A=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aed6041-f52e-4b13-feb5-08df505cf3de
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:13:46.7997
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ip+Ogx5NiKIcpOEgPgr2BpJZ21gnloI8WBqsl13hY2qor9jCGpO7L9QoeoJUqHyTBMHjJyxsaFmyO1s81rSsFMDTCRvWp+II7Vubyi3vKrQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12980

Hi Cosmin,

Thanks for the patch.

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 01 December 2026 22:03
> Subject: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprecat=
e cascade_counts_enable
>=20
> Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver no=
w handles count cascading
> automatically, so writing the attribute has no effect.
>=20
> Mark the attribute as deprecated and document its current behavior.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> ---
>=20
> V4:
>  * new patch
>=20
>  Documentation/ABI/testing/sysfs-bus-counter | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentation/=
ABI/testing/sysfs-bus-counter
> index 3e7eddd8aff3..d0498f4a2e4b 100644
> --- a/Documentation/ABI/testing/sysfs-bus-counter
> +++ b/Documentation/ABI/testing/sysfs-bus-counter
> @@ -2,7 +2,10 @@ What:		/sys/bus/counter/devices/counterX/cascade_counts_=
enable
>  KernelVersion:	6.4
>  Contact:	linux-iio@vger.kernel.org
>  Description:
> -		Indicates the cascading of Counts on Counter X.
> +		This attribute is deprecated and has no effect. Reading it

cascade_counts_enable=A0now does nothing.=20
Not sure entries like that normally move to Documentation/ABI/obsolete/?
The driver also stores the written value without ever applying it.

Cheers,
Biju

> +		returns the last value written. It previously enabled count
> +		cascading, which the driver now handles automatically. The
> +		attribute is kept for backwards compatibility.
>=20
>  		Valid attribute values are boolean.
>=20
> --
> 2.56.1
