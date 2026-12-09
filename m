Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823413;
	b=u9mNX79Tu4axAzXN3VnYGs4HSTwmxxqOdbWD+fCG7nxE+PQRr3pbmraItwqcuJMZ+gj3
	 ddZseo0frN1NJWWBl0lQ8sIEZ2mwCbK+2JJKMIAOCvRgvDtsVnazQ9gYqRR34tEjnnqqb
	 TCQm5x2+ZoGeJ9ftKiCDeRuSYq5eZiJ69OLWdar50HKWYb1hffllQKaukxmlrBGLYZUM0
	 Z78y/6W8MyazsIVhuOot5vQrE7EeV0KzlRa42zjkjXEk9tzCFKToI3BUAWUtk+dkX2u1/
	 1adqItzWkQyA2M+HsrsR/VWSQU/FyVZJNEBdUfbuM7OJuGz5BrZV5WSPpsjhvDCSvfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823413;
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
	bh=LQDvTJonDFjmbC9M5zNJ9rcD9C0IArCHAxTtIkkp0wA=;
	b=kXfIvupMSbOnJpQoIoQjodm168qozeOxdamKS7gqBUdN65mqphaEun5hg1g8a6S7DjcB
	 kT+uOeQLHP1WBXvog1UMwC/YK9nMH0IlrugbTKPds8g+XOxo4CTAaLuNGYrjiCbkpycTc
	 Ka4ebeWwRy2ZZ+QfHfFU0NxDw3MVRTi7NQ1yNk/bR5FAXAnHlGQML2x/b+3bxLmGIwbkM
	 mPi0p30IOGAGDoLBCCyK9flDzIfheCVMrVYXp7pBmJweBdj/3LCx7Rg2sANChvWcCJ3m1
	 neZOgOL/XfaiLuG19l92nlM8qcKJM5OktK1dQDhZHQCatpKhtqOrRz6ITDvaOzUqEGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KMKTwmF0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010053.outbound.protection.outlook.com [52.101.228.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A186606A31D;
	Wed,  9 Dec 2026 13:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A186606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KMKTwmF0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O86BCT8tVWqMEJBS6sfK8uZMmbmBarNE9F8VayS+uqao37B2XjKjcGLm+4Z9LQnY3frfMbR4ITEK1E1fjD6R6/AvSN1xGzUJLdDOk1vqWBnPjIDZWe5PGR1yIj34VF+iaOLjrkgAhu1IQHJrSE3j634z7+Kv+LyGysXNk9kVlHvedhLuLH57KnXWosqYa5ZUxZgaPfZsbSknzcmjXB7rqsdy41KwwSoz1L4wgTm2v4u5/llBXUqeYOT2ZCYgQ81/inhk7cWDejuHTV0QpTUBTr2nb8foptIzf1Yw6qyNDV5FYfTWpZYZpxG8l/DD36PS+YacEOnztwx2U16NO5OLpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LQDvTJonDFjmbC9M5zNJ9rcD9C0IArCHAxTtIkkp0wA=;
 b=Mws3x7mrz1sk7/1w8UQLclovswPaj9jC55FkBK6/B5+KzAGdEll4KLAY+bW9T/hBDEZaRo6BSigYjgNrgCM3iEg0IPX6pIdKCAUmx7INRkMvvaC8wnmjXv/OdcgFpCUbAsda3DiAQg1RLRzN3A1tMjKnajiW/VlL05iUOuAp5ux8DppDg+ZDIoZGC/6mDvy6BQ9RquiF3gcBira1tI6CEhcVtEjzfxRGkYcE7bVMML69nrtD06D7T94fTRnWkAJVU1zPhXPNuL5QO7HLRchdS+ZX6oJAr5yMCtX4KAYlWpCYzdyGcYNyYs4aumz6EgQNIeZ0D+EguHBxw0RiWscrzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LQDvTJonDFjmbC9M5zNJ9rcD9C0IArCHAxTtIkkp0wA=;
 b=KMKTwmF0/DgSLNx+cnRs7DkJNIS3ASt3GxFyBU0NxtGSRx75KRE/a5bHk+W/iZw4ud/KhARrAx+JDXEpmIde0YTYQghH6v0VlrIuAxjWhkrLOKnDRM+zqmZPANH9AdYOx9NPjyUYxjywOh/XhRZzo9b7a+Lfl5WFpelVt1xsS1Q=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:36:50 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:36:50 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 14/16] Documentation: ABI: move cascade_counts_enable
 to obsolete
Thread-Topic: [PATCH v5 14/16] Documentation: ABI: move cascade_counts_enable
 to obsolete
Thread-Index: AQHdh9UJTDspzal49kyrDavTvlpO/rdUtO+Q
Date: Wed, 9 Dec 2026 13:36:50 +0000
Message-ID:
 <TYYPR01MB66034AA7D282CDC8CA018ADD86552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-15-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-15-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: d24ebcd3-404d-4225-ee86-08df55f97ae2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 z3bvRwSSDd5hinnVJET7uQHNQayPflvB3duoa5b8dHA4dv6nu4ePI+U6e7ot7K/R+tdcJL+p+sxB8wizGJciVUyealZ5LVJw7DKfrZZKAUTrCzpcOSoi4Vy4uBkLF4qxWs5O6xdBYMR5CeyMhPzvi7W5Q0Jm382na+zcFaf+SiSpsQrX60LTP41036hysZNPRTQN+1VupMm9aDEQCUeGELmR3s5mOwyxE3udyNJgCxOxz96uxVhp3mZN3a1v/JK9qJTeKdY59INo73c5LiniothtSQiEPbZWMuZrhp8rFOllfct8qijQsxxR161KJlMIZk6gd3Cfrg7j+j/HoaAOXF9t4KOhbQLzg1bGQ3iBy3airdEMV86hj3xW66Z5E6wTEw6/bhym81xMOXTgy+81GnlAmlCcMtWBFMI804aFsd0bpLREkZc4WYOR5OKieW0w4Voim8XktKhZGqrrZvShzjDT+crvaoWd4SsKVYLGYvFhiXlPflHTk9WX+WfO0OSwzK8fHBNV8kJjgClFDKZaP+dvkr3uDlUgAw6lJhXcTy5VorhIsmBhl46F4Ke/Ss1MRnJmp6Wxxwrc82C5aUfEyVUoUrTUzmkDfZB3Qg+QnzqcX/rhCHVwwzzPqRBMicHeQhB9Rm6jqG6K6DTQlJmh4/keuVOZQ2DRtgxaoBF2tcbOHNE4PJ9G1kKAg6ReR2CRus/7FFDW5voZzoFTLojtnJuezoxeAKCMYmE+ikAJEOE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?+JWci3J7ZRdBZW+fW2dXAYpYWQxMYqRp4lf/DCrJbHnxoCKgoNugGDZobZdw?=
 =?us-ascii?Q?uRLYfMT7eXrU2dDtBhd6OXbfTK181Q5IeV5KSZGjk1v6j3TXJyh5yDLJtaUi?=
 =?us-ascii?Q?Cs8I1cvYf9P9ZpM5bGJ5ZbXTmuxW5QdBS+Pc8p8XVbl1SYPluLSTM8M0jctp?=
 =?us-ascii?Q?hEO6tAn3u3wgnD/3ktkqqrsAAOo8V2Oc22OavrKoMnb55lhTJC+jIlAangTd?=
 =?us-ascii?Q?Dr6Zwao0Ku56q/08R1QZUvBo5p4LYSb+LXqCR74JNIXYsqS8KScgHiF1SgKv?=
 =?us-ascii?Q?FM5tRNnL0ANUFJ+CME/PDDvpn/7h70F2h6wnS9rw/V/ALoZ+58/3GwgsShDx?=
 =?us-ascii?Q?tqMqGkYW+72SOHXbmF5MV1e6hy8ly1vrjeoQSUtQtD+Xq32T2UL5jjEBy4z/?=
 =?us-ascii?Q?2T1ykMr2BGi9ODq/zGFOdGv/v6n76grJNB4FsltlslNWivbhv+PUVhSUpSOM?=
 =?us-ascii?Q?8sCj6MaHnGtv8a/t5fTftYx7VS0/EU5U8M+KNH4Yt80apMm1Ige7+yzRTkvh?=
 =?us-ascii?Q?pn4E9EBybXhVfpX/Fs/EBv93HkskEdUyX1uE4BlgBiXPwta5qpLuKUwU8GGX?=
 =?us-ascii?Q?m86xvF+ddUUMd0Zheb9k/Vyo+qIvYQ0OYuFAGGDC1EzJk9gzbSAjRFTu4Ltv?=
 =?us-ascii?Q?pSi2rR0H7VJmG9xGjOrq+F8ZSgZ0qG8GiKEdnI1oJZywb/fI0EqPCKxsFKgx?=
 =?us-ascii?Q?HG5DPdMG+lwMh6Ykd8cJPyqsLPNrw4K+/9SgV8SQWqDlIJRMYVsfhHDOKCg9?=
 =?us-ascii?Q?eoZuHAa5dYhbvI2Utt1xgyhpY2o8qCxMhYr0C86URQnH2he87Ssxr8pBEBA8?=
 =?us-ascii?Q?8Hh8hdocmoVaUHjyM+mhOlt2l8lYs2QtEk41G8u50w+xn3KD/jGrGXbVBwdm?=
 =?us-ascii?Q?yUHvmFL1EulTxiKBAAcuOegyYZMcECqRlyp5g7H/GGOZvzxxaP3U9kshxwqg?=
 =?us-ascii?Q?2YHiK4q585KJfleM3Sp34X70SmkiUCdBc6LNgNnNp1w/7SoylTYyAID788h6?=
 =?us-ascii?Q?aOLSEW+0JNrK8XQ9bfSGDy9lqzP/jIuwD0txVIEMN4P02arw7H/EPBAwVUJB?=
 =?us-ascii?Q?9uChgU+0gbisqFahr3/NS+yUhv9X+pcYo+00bdP0TBLmLIhRYZX0W3ctG/4p?=
 =?us-ascii?Q?HYfAZu+4TvWinKaGKu1oYGvoMqMIzg08vC9hllrseqwBSslRVR5FbQeDrNGN?=
 =?us-ascii?Q?bQ7jHT3zfPKu54FL4WofmV3mUmC/BlIxqq6NXWvB4uGVJ0jyiiqTtvZH6yCB?=
 =?us-ascii?Q?NfN9KmjpVeFMzu/e3CDeMfE0ExHYMnVvT2nFVoDF3AQcEVo5nzQR7GwK2m4W?=
 =?us-ascii?Q?7W/aursQm5NvDnzCBf/I0Ws5Zbqob+lCurC89NeCrhn4Y9wHwWDa3K+TePfu?=
 =?us-ascii?Q?D6sySgh6GH4RIDZTNV4oRoqXFw0vK7BLiiII7HhCvgeZkGQwtj46yVjqE0dH?=
 =?us-ascii?Q?UJVXUOygk8B2wyEhbMnR6r7MnOvKo+oca3gPU+2iat9Ht/PLQfXeVmCD5sVm?=
 =?us-ascii?Q?7ATYvmJ0BZG1f4x/WrRpWJRqVaNp4P3VCAbH74t+hOI+RQu1ZvZ1y0NmAj9h?=
 =?us-ascii?Q?dBAcdK3FJMpnYqmRjYPyuWBS+p733UXxlMbzba45dt0vXSrx9ZAOe0tn+WiW?=
 =?us-ascii?Q?vR5v1XUgAChjCqfBClBzgcTky1QvyHVTbtdP0sFYubdWWQW+C/PPPqGHnRw4?=
 =?us-ascii?Q?S5pAVmAR0R0xwWUqWX33m0/MzyoJ8BiLWGDeCdJzhyuZyMOzzoJNSr/oWVVW?=
 =?us-ascii?Q?vKqKl3RGEA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d24ebcd3-404d-4225-ee86-08df55f97ae2
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:36:50.6288
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OZexy65niIIYq4h0uw7fL85UQqu4RB419lIArjrZyWBg1OZ12C7cZhhLbe/pQTaGjV+zZVtHNLPKos7TBS6P/G2NLtb6FRLfvFAv3w4F6Ik=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 14/16] Documentation: ABI: move cascade_counts_enable =
to obsolete
>=20
> Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver no=
w handles count cascading
> automatically, so writing the attribute has no effect.
>=20
> Move the entry to obsolete and document its current behavior. Keep the at=
tribute for backwards
> compatibility.
>=20
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju
> ---
>=20
> V5:
>  * move cascade_counts_enable documentation to the obsolete ABI
>=20
> V4:
>  * new patch
>=20
>  Documentation/ABI/obsolete/sysfs-bus-counter | 10 ++++++++++  Documentat=
ion/ABI/testing/sysfs-bus-
> counter  |  8 --------
>  MAINTAINERS                                  |  1 +
>  3 files changed, 11 insertions(+), 8 deletions(-)  create mode 100644
> Documentation/ABI/obsolete/sysfs-bus-counter
>=20
> diff --git a/Documentation/ABI/obsolete/sysfs-bus-counter b/Documentation=
/ABI/obsolete/sysfs-bus-
> counter
> new file mode 100644
> index 000000000000..7a7d1cc515f9
> --- /dev/null
> +++ b/Documentation/ABI/obsolete/sysfs-bus-counter
> @@ -0,0 +1,10 @@
> +What:		/sys/bus/counter/devices/counterX/cascade_counts_enable
> +KernelVersion:	6.4
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		This attribute is deprecated and has no effect. Reading it
> +		returns the last value written. It previously enabled count
> +		cascading, which the driver now handles automatically. The
> +		attribute is kept for backwards compatibility.
> +
> +		Valid attribute values are boolean.
> diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentation/=
ABI/testing/sysfs-bus-counter
> index 3e7eddd8aff3..6781ccf8f4c0 100644
> --- a/Documentation/ABI/testing/sysfs-bus-counter
> +++ b/Documentation/ABI/testing/sysfs-bus-counter
> @@ -1,11 +1,3 @@
> -What:		/sys/bus/counter/devices/counterX/cascade_counts_enable
> -KernelVersion:	6.4
> -Contact:	linux-iio@vger.kernel.org
> -Description:
> -		Indicates the cascading of Counts on Counter X.
> -
> -		Valid attribute values are boolean.
> -
>  What:		/sys/bus/counter/devices/counterX/external_input_phase_clock_sele=
ct
>  KernelVersion:	6.4
>  Contact:	linux-iio@vger.kernel.org
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 857ad039c997..08126e4b7f98 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7020,6 +7020,7 @@ M:	William Breathitt Gray <wbg@kernel.org>
>  L:	linux-iio@vger.kernel.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
> +F:	Documentation/ABI/obsolete/sysfs-bus-counter
>  F:	Documentation/ABI/testing/sysfs-bus-counter
>  F:	Documentation/driver-api/generic-counter.rst
>  F:	drivers/counter/
> --
> 2.56.1
