Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348894;
	b=ItjLBBd71/qVldcB0lVtrPSh9cYfEGk8rVk8RTq0AvZB89dA92C3cDv0QFD3EFWP3QyC
	 lAXzxmjirIsefaCeAL3ReBjspqxIfavPojTUCkMndQBv+uB/mVLkkV7/6D1SQO5cFuhJW
	 Kcb4py3T59hpSLfjwFi8x4fyJX5tGIfWZN8fBTVrR6FkAH3vdHNd7j7B7ZHN8bxLsUH2c
	 wnuVn65Dkm9viUc0IYxzgRsJ9wE/QX4F9ckZMmcicnW61XjlLVpzl3XyIbCsgXquV3yWO
	 f7MQcQrpLgAXifrFDi4l8W9hPCS6sgVG0b+pi8d7C76JzJKk7Lqkos4pFXEZlgsflvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348894;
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
	bh=ltLVl4SOOVNNej4KQdmiPZKmn722bgPNUiQD0tFRluQ=;
	b=A3P1uNIUu7yCG9840jLcqWW4vgldc8IxfXwwxOa6w6klKjaunHnQTc69vESM8/hSG83X
	 z3+a6fzEmwWVQ2NPyRPLMyrAPBMYuZlbg/A52gA0epGeyNKPT8HPSVwiefLbnezP548XU
	 iz+k+42Vz33DnAKnfMODvWyALnKpc8eLzGOvtUZznDvpesHtMAk6bLv7DZe5BTDRJoDWg
	 NU+J49IfKBiRssH4qvfq7vhoSeWlqwacKTlCdCBcNTHHxLwMa+KA1rS5UWoCQFvZ1HmEw
	 n6J35Vh/qwbpzISe5QyO2V750lmxwViGNsW5q7RWI39MXQGOPljJaXW/lWsz+0oJugQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=I0lPbHzB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.31
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010031.outbound.protection.outlook.com [52.101.229.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080A9606A31D;
	Tue, 15 Dec 2026 15:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=I0lPbHzB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YOfd3n9xRavLMbqXcZ05vgEtOwzkfLzoXi1yLaN5KG9vKHw7+/ayrX/4wNiXmrOSdCm9aZFKPIQjf0ieqRZKe+ZTl3Xg27LZEmTUlXAsDN2qBTd40V1Kn6ipQeJg5XSZTrBL4lqxZ1oHUmWwioQkDDWmhSkKaBneXoxnXK100qwQJOG5jbK7lpIGWG3u4EsxQlrZ0AkpfCzggDSlYe9+Cz8yrdohr0Kk+Owy0pipqP7CLxpNIXJmTwKrp6noLEa+8TjjV8N9U1sKmNEMMJ7RAqcETmYI1FvfAHy1MCmIQdfndEBLg/TM93hi9LSY+l2FkF6Thwhkdxgx8fZgOfSjYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltLVl4SOOVNNej4KQdmiPZKmn722bgPNUiQD0tFRluQ=;
 b=cAvrMtsfdT1R7teEX76D+viGwQvMGb0RxxcIczqMT/sXMiWAtxJVcSmCC1yEP7clI3p3fqzBcp+1nsKDIDwGICjyopO4ze54uJpRNeCYM7pxcgalJPiLQuWHMCErvygM1SQAcsUNOD2SEOCm1I5ZnwxRvrTN8YEHYn/v/S67icmVBxa6KQ/lDHFXzZ0ZMtq9p3Z62iG90KbzDSTI8jdYHfp06JC3i8v46Q+mieSYFI4hz2djddAA17J7GRkqGzu9cRDoNkDBgBlnJqsUzOdV8zQad/9zaYBDt1K/48BNCYACxiDUFgVnZVKpu7GqPtEsY7eLKvyBOwVY/4B5FvbNWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ltLVl4SOOVNNej4KQdmiPZKmn722bgPNUiQD0tFRluQ=;
 b=I0lPbHzBuhFO0GBWaE9/x4P/ZolL3gpxyTKKdavWSatenr943l29ZL0UInhBPz5vaUlzJl6ExeRPhc1MqlB1EhwvMAi7AdQ7JeTj98GanMhFOXpgR+HH7BjNqd0QuuzTcAgWqXXZlUtRHf3EvBjIlIqc0Qeyr+e6abTkJ97MUjQ=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TY7PR01MB13705.jpnprd01.prod.outlook.com (2603:1096:405:1ee::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:34:50 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%7]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 15:34:42 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: Biju Das <biju.das.jz@bp.renesas.com>, William Breathitt Gray
	<wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Topic: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Index: AQHdjJ8uMvSYjBYzfkyLYWYFJTbPMbdeMWUAgAAAegA=
Date: Tue, 15 Dec 2026 15:34:42 +0000
Message-ID:
 <OS3PR01MB8667098DB7B679AECC993A55855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TY7PR01MB13705:EE_
x-ms-office365-filtering-correlation-id: 612dbf8f-7c18-4d70-30d6-08df5ac0f0bb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|11063799006|4143699003|38070700021|22082099003|18002099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 ipKIc7L148TNstjKvkuV94k9I9CF1J27hUuaZbq/+9kA87EwgrP7lxHQgodqbIXb2Qx/Ddk0QdkDvrwrc7gSENPW52b1v93qdy943GdTIw4PZIsvKGQOtOVbjU/b5M9GyfYOYjaOBZPDxGx6M9Ka+XJCYHubLfGtmtn+p9oCIyOPqP+IDaJMGZVmLG/a0+nccC63tIuthE0LPl+6HdGqifszeLtYaRQ2YKQGQNHocTzo2U8tIdpqznH/3rVM/nbPIB0NGEN4v72dNUQ4uASGVVorTRi5fGt/+hV1fegQejGqo8TR44hi/gT6VNBWUaxOVc12uAh4jCIDjmNnVsJlSbYgGMztVXs5v7H2PPHnHg0wIXCQ7/PqE83RuszjAqjPD3yNHNaEPjYHJB7cEMzdiJ1dvJtBm3F4pdwp8ID+ig/uduGga8DcfWXWiV7MPeeZ8iqDt/yAym1i+DE+PtuHfufBaxfcemoMNRJxETxgJY45SYFlclp/2pBfCp4Ra1j7v1Uf3My3F4SSXiuEBnKJ0xSxRYAZh2ddU0jD/avBLJwswkkcxVj5EoqLAvGkbmaXGXj6dnRFJET+n053pcc49hOd4wkH66WsVgp8HXPK9oI2bIsXzgURez+rMxGykEKN/U8GiVxOkZRriH3e5hX2sDBwd4VY49GUZZk7tQR9FhkV3RxWkC0C9vE9/9Vn/ppq0JcyuFLzZWdNcqrnloFHER63jLbNX78ck9O6GSNGLAg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?aLlZv9v+Zl7CU6Sqi3BQwqJSrPSfndcrV0MIfDIoFYm3OSmzoY0H3xVbXTpM?=
 =?us-ascii?Q?3i8/xbk1rI1vn+VH6FEPPad3eNWe55P28VErGFAFD+idGqxun/FpIizPjkmj?=
 =?us-ascii?Q?MKu3uWO7C10fSCLv9qqEsTbIOf0/5c4NNgPt7k3o8opbj2b1umqo1DWhdAq1?=
 =?us-ascii?Q?XuEiLhgJSeEGA7iZ9LZBl47sHPytdDHRXKXPk0kq2D567cd/tl+QCiqa0cnD?=
 =?us-ascii?Q?tjSf4CxVyLrklcv9xYw+x5oqTndDq6yr5J75DxDU1o2GEYD/oB5LNasPnX3e?=
 =?us-ascii?Q?kHKswbGJJlOGCJSHKrsdiKirfm9DUflDSFaWNCV4RS3nm1LRYSgT4Safgj7P?=
 =?us-ascii?Q?roZ8d85FZ4TLTn+wMzTVRPBuRqAuZZFn/r3EVFFr4El8RAAI9kgX56qZ8OCv?=
 =?us-ascii?Q?XaVfAAy0NUON0ZkhDND0krpNJsUQYFdoDZsqEmIzs4BCKD5zJrZY1NgnvF2K?=
 =?us-ascii?Q?VbS2VqAPGxE4HERnh2ZCjFmeFUjdP2/oz2uOsTK1lT8xPbI9PDg+7qln5jDf?=
 =?us-ascii?Q?iZR0PFpKWbp9BD0yh1qikjQtrF8Adw5IolGuqQcq5QYJgK/jJShbsoh51uHE?=
 =?us-ascii?Q?eyaNTbD1yn2LY0EafkvQ51r8mkcQJNi9MmemEIM2dEdB7JSGOHt0O4BO4lWa?=
 =?us-ascii?Q?DRPEgKecFI6cDqvwRax8k0Cv6/EYPXnkg+SPJh7UcNmRw/n8nlIpPR3j9RnV?=
 =?us-ascii?Q?FxknU+4TMLpwxoDmV6lImvR+kv7z2+zSyE7IejX5+dmXvtp6Ltm7rx2lt7uV?=
 =?us-ascii?Q?X1wYbAckGKkBOynkTeX+uRyyw52hFGlXplPNBr5bIxcbQ1UXgCIMcY2V1J+1?=
 =?us-ascii?Q?2aRtP4cdj8Q8Ck2yod2S0KDmf6LcPxpwMQfUWe2unaU6cVEsdAeAnGsUKIfJ?=
 =?us-ascii?Q?QrRCgo6nW3i6SvucyiYgGZFaqvMda3awJkGjj6tKvNB25nfNQDQgfptmVYsU?=
 =?us-ascii?Q?tPOcOUx5bPoAr8xtuRsEkZp9US8aioYt2V/v1GPxxAWHSnms3ZgFPQe7Ot7N?=
 =?us-ascii?Q?BKfyZyY1kGjE3QCuFYnGxEhErkl8v+THyrCEYcOWXysJr62z5t8WMmwbY/uu?=
 =?us-ascii?Q?DJnqMMqt9nfP0EOIXFQd2ElIrrJ79tahDkEyLl7PecA53to4iRcPJ7bnfGr0?=
 =?us-ascii?Q?My6yInup2XnOsitoKGxw/sBTuJ7QJxm3tOiow1JzY2ThSzeeBCf//UIHYFDv?=
 =?us-ascii?Q?36R6kxluTkyQLLcOqyaws/6kjLmXR9dji15988mKCDIhjaTr6WmtpxaCDQEg?=
 =?us-ascii?Q?kVTimmSJtF1QpX/uyg717K58ZJbaYoHUs8SZcxMe8L7ZzE7odyf4t4lzpv1q?=
 =?us-ascii?Q?onEuC9P/I1VvPsuDrF86cI45TvEfLD0M0gSMIVsECC95x9fpEbFGplwJ55Rj?=
 =?us-ascii?Q?NY35MppdJmCuxSed9hyGIVbWh8vmVdZq4CHpxD9ZAnPQN5d85ADW9v9dyODH?=
 =?us-ascii?Q?zKLwxWOTsFL7cJ6CD+WgFJmyNX9+G4iPKgDo7g7tRtB4PjbcXflAvjtPLhmk?=
 =?us-ascii?Q?iWiNkPP44bpWIwkNzdyQUCqdVRkWyb6hLFmFP+3SXotQqQYs9DyaxwU3Cckz?=
 =?us-ascii?Q?c0caxPq7qDcnGoUi7HhAATgXOX9FNuc4S0df0SVlQBuQRdMsE4p1gvrNQLDH?=
 =?us-ascii?Q?evGFwqpHDvPtHNqzyEcRp8QgNCanUAKZe3yh58QGhPpsQsmGoZsAwjl44Sqh?=
 =?us-ascii?Q?4Q5G6iUeQstxDN8mUT22W58ZMqfZjnXGIVbtVaerQImngN60BKbKdEa1REiM?=
 =?us-ascii?Q?hehL7t7TI5jkMCW3bpdT1UxJzl16cKgMBNGuNu/Zd/b/Nu3q8nFD?=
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
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB8667.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 612dbf8f-7c18-4d70-30d6-08df5ac0f0bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:34:42.8828
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0rd0ut4pifi+nVmdp+JM979ziA7MncNoMZcDEshZd4Es69Sb3Vpky+4Hf6BXtfcp/mZCw+Kq0ePiAo8j7IuSFnVLAMTTYQBY5y0FB5FdOPX2h52CET2aeGDI4Rm2uxSo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB13705

> From: Biju Das <biju.das.jz@bp.renesas.com>
> Sent: Tuesday, December 15, 2026 5:03 PM
>=20
> Hi Cosmin,
>=20

Hi Biju, thank you for the review.

> > -----Original Message-----
> > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Sent: 15 December 2026 14:17
> > Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime P=
M handling
> >
> > The clock is already managed by the CPG power domain attached to the pa=
rent device for all
> > supported SoCs.
> >
> > When runtime PM is enabled on the parent device, __device_attach() temp=
orarily resumes the parent
> > for the duration of the child's probe and drops the runtime PM referenc=
e afterwards. Runtime PM
> > usage by the child device also keeps the parent device active.
> >
> > As a result, explicit runtime PM handling in the counter driver is not =
necessary. Remove it.
> >
> > Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > ---
> >
> > V6:
> >  * no changes
> >
> > V5:
> >  * adapt to the new unbind patch
> >
> > V4:
> >  * collect Reviewed-by from Biju Das
> >
> > V3:
> >  * no changes
> >
> > V2:
> >  * remove struct rz_mtu3_cnt::clk documentation
> >  * remove clk.h include
> >
> >  drivers/counter/rz-mtu3-cnt.c | 46 +++--------------------------------
> >  1 file changed, 4 insertions(+), 42 deletions(-)
> >
> > diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cn=
t.c index
> > 5df777a38a72..2a5e3bf6ceb9 100644
> > --- a/drivers/counter/rz-mtu3-cnt.c
> > +++ b/drivers/counter/rz-mtu3-cnt.c
> > @@ -6,7 +6,6 @@
> >   */
> >
> >  #include <linux/bitfield.h>
> > -#include <linux/clk.h>
> >  #include <linux/counter.h>
> >  #include <linux/mfd/rz-mtu3.h>
> >  #include <linux/module.h>
> > @@ -76,7 +75,6 @@
> >  /**
> >   * struct rz_mtu3_cnt - MTU3 counter private data
> >   *
> > - * @clk: MTU3 module clock
> >   * @lock: Lock to prevent concurrent access for ceiling and count
> >   * @ch: HW channels for the counters
> >   * @count_is_enabled: Enabled state of Counter value channel @@ -84,7 =
+82,6 @@
> >   * @mtu_32bit_max: Cache for 32-bit counters
> >   */
> >  struct rz_mtu3_cnt {
> > -	struct clk *clk;
> >  	struct mutex lock;
> >  	struct rz_mtu3_channel *ch;
> >  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> > @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext[] =
=3D {
> >  				 rz_mtu3_ext_input_phase_clock_select_enum),
> >  };
> >
> > -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > -
> > -	clk_disable_unprepare(clk);
> > -
> > -	return 0;
> > -}
> > -
> > -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > -
> > -	clk_prepare_enable(clk);
>=20
> This never check return value, so any register access during
> Failure will lead to external abort.
>=20
> So
>=20
> Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
>=20

This is a commit which we really do not want to reach stable because it
depends on the runtime PM behavior being enabled in the MFD driver and
will silently break the driver if applied without the MFD driver
changes, see 3570928befa8 ("mfd: rz-mtu3: Enable runtime PM") in
next-20261214.

I left Fixes: out intentionally to avoid it being picked up by stable.

> After this patch, still the driver is still using
> pm_runtime_get_sync() up to next fixes tag in patch#19.
> If this API fails, any register access will lead to kernel crash.
>=20
> Not sure, Maybe move patch#19 to here so that all the fixes patches toget=
her??
>=20

If we move pm_runtime_resume_and_get() conversion earlier, we will have
to adjust it to cover all the runtime PM calls. Then the following
patches will remove all these additional converted runtime PM calls when
implementing caching.

It is less diff churn to only convert it after we've implemented caching
which removes most of the runtime PM calls.

It is too much code to change for a theoretical failure point.

Runtime PM calls for our SoCs end up in the CPG power domain.

For RZ/T2H, the PM domain implementation cannot fail.

For RZ/G2L-based SoCs, it can only fail if
rzg2l_mod_clock_endisable_helper()'s CLK_MON read doesn't see the clock
enabled.

If that happens, then there's something wrong with our clock
implementation and it would affect other drivers too.

Either way, until commit 80dc3ff40fb7 ("PM: clk: Report clock enable
failures from pm_clk_resume()") in linux-next, runtime PM clock errors
weren't even reported to the caller.

So this does not need any backporting realistically.

Let me know if this addresses your concerns.

