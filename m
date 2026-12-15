Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349484;
	b=YYaUXmM8PAB8tMr2caXicrGyWFaW1aOX/waQEaMpkrYBLcb7lWI75FHtqdZYpeceVaiD
	 7N45ePEhV8ZCtf0CJyCAkUuJb9W87zfo8gwglMYCPyyn3e+4QwizK+aLfUnpAZk4uGTyN
	 7o0TqR8tTu+fpidbBJyDlbZgM7So9qVT8QzAT2M5Fbgq1OlfcSFPcdia/PaZAT6Y+VplN
	 dNaxbNCFlTG+QQ4es2agnBmKSPvUWon3iAfbXF5d7xQxWUptAYzdH88f6hTMqUC12nr+A
	 g8YSBG6FcEivuFFOfU5ac4rgGmSUTlni7g7CRx51zaQLXEx9oNQq4oV6I7A+ImARyRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349484;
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
	bh=6qIPOLp/VFyPaSXj5HUjSZiJLAyydTisnms3rXTw8UM=;
	b=lvicVkTABYNjrhUBtGBPm2GtNGFMWEG4vhpZ3rvpeNSaiBwz+LwOyesZaBBlRTAYzQdR
	 iDaqjgALQPkZyVchW3uUefJF81KIXuZpiyLJisBbzmwwWcT1KkYUl/+boh0weAcVUEVyo
	 tymxNSnSKqqmbn/8JQDZZ+f5cgIV2josKW4E4sq7k9y5Uou3st72R605g7PkLyrod0eaG
	 8lqCe377aSIWUcDyd5P+dvFclVIwMDo7ZT8KQ65RP5vixfHQabdmE23oH0fEjD+2yqzLx
	 0EY8iVMmkpqCdB64Q53hvtzQP+1Y+63lYINte5v3/eu2/M7qPYLjGCyuukMxnGbp06A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZvxEJxrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011069.outbound.protection.outlook.com [52.101.125.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFD3606A6B0;
	Tue, 15 Dec 2026 15:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFD3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZvxEJxrV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RvrxNlEjz7x/G7edcGEB+6VvNfn+06MZ5cP7UrNi7xuwmLpW24uOiWFKpPqHDdrj1EM45ePiGc+UTRLLyDMLo8sEhFUScdZGR5aI4HPxo4p4MRqhMMmnYfguByG7xPSG9/AU8NPxn5+8jlYJ0a7FVDp5NBRj/pBJzK+Ge92+Dhzlc3fdxwkRzHIyf9EfdGT+GjyqzShDDjcXVg/u65GEqdAIxMt6nKIGDcGGi35fIgQt/PgfE0RLdYGJTQOH3Y9y+FMk9CDVQb9J/a3oqaifWK0H0FHCvZC9qn8dTv5Ww8tkqfjqWBzU7396nI43SI3FBaMLA09m5vckU3aGT5TJ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6qIPOLp/VFyPaSXj5HUjSZiJLAyydTisnms3rXTw8UM=;
 b=mQ1AxEZIi6l+z1AS4v4gYUZhjyyi0K9WQkqdyNFOmGBct+rULoJ4RU6I4VDoA9DU6dvQsVhm7dz0eNhuMlvDDrACuY7tygMiKc38U9x98+Lsy7DCEWxGN7TzJ/1ytNh6iVTJwW242z8Eu3Wui+MquBZIPTtxpEwDo9SyaSuvKwuaYZ37hMLxzB7iLdtkaUwDshfdeavDKaTXxrBahBY9X5K2g5koFifhjArjiF0UofUTQb8ywV0qXD5UJbMlLJRHlixq1udKHVu5Q+kasy3AA03w2ZFhp+ZoY70vHWw09eFRJ+0/k3aCUbrpGxceujo454BwOZCKDkewq2/Gov2kmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6qIPOLp/VFyPaSXj5HUjSZiJLAyydTisnms3rXTw8UM=;
 b=ZvxEJxrVKpFDp/NiDV4o3TTHJiMLTrErzCOiTXwgjBYlf6WwyGz0Oq3/uXiysl2rtPH1icrhUjjg5Ip6Drn4bDrpmo4EqRT3qEt16ILFIBaPLcsr3jNji10dxSTsRKaQDmxk94+tDEWYr9qOQrQdVyoH/YauBq7u4dXAxGPf/vI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYTPR01MB11066.jpnprd01.prod.outlook.com (2603:1096:400:39a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 15:44:41 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 15:44:41 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Topic: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Index: AQHdjJ8uUka3oHIyA0+sBPHHFDF29LdeLvUggAALaACAAACGcA==
Date: Tue, 15 Dec 2026 15:44:41 +0000
Message-ID:
 <TYYPR01MB66038D7460877F2241762003865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <OS3PR01MB8667098DB7B679AECC993A55855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
In-Reply-To:
 <OS3PR01MB8667098DB7B679AECC993A55855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYTPR01MB11066:EE_
x-ms-office365-filtering-correlation-id: 456ab7a8-a0e6-482c-599c-08df5ac2559e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|38070700021|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 ffC/+Fxfkw2fTKW7b4/Nd8FC4YWX6KnJMcpF6yRSBIrwc/CLzFaHVkE41DIYjtLqvirJ4KVrJzoyrVJhM2o8D1AFoY5RY/PJtS09RjdY6zu0Sb5iRxnIBdHTXcM2U6dSbs0oAzuj4v/guiQk0W9WYWJc9CJYuEvzhclDhmOEtJWMOojHZtDtHVU0wzE+FhAAt8lGqbh9mdpZl9Sk9Yqce8x9WiglH3a2ae+obl1NSwkMHK9n6VNgtnyCIjm64KFJP6AOTYBMOf7mi3XyKGf2PuPbC8ICWugDthvGohuoo2/VmzydgToKrgUv+GBUBPvqQe5ntLKQ/m0E4WRPPrllAOQTuhfqWBkBQHR+xmQlROlxwW+GhCFnC+dFv3k6EtkxZ7ZqWSDE6civD7itKtDaH+nd5Scm7HEQIa905JAoacVpGLZik48l5Y7qxQWz+eGMcqnzMv1xcsTLubCOyvCnO4M7SUgaZlLs3JVCqDIrZhnR08gAIqocMTg+xFynt8irG/KaPDXYWnsgcml/VNIj3cx8tYCPCpNnwjsBwT2FkkCfSb+t3iYCS3n5epIxQOzgOfjzXqiHtcSojOpGxl2iDTNRdu48ZJ2Uu5CLgitZ5vVAMnshOIXef4MWHba5XecSHdB6YTmkJhnWAIVajL3787Rwcc5+k/CK5hgmSd5OLzWqn4cFD4R1mw8A4cW/70SNY85pkcIxdKygpNoD9LWLXk7rBJRfHWV5wlrhidrBtR8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(38070700021)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?U5ydo47eWGeSD1B8S+GKBYO8GtY7d6SwLnS7dEZQJUHknhjFkKd2cuLjHKq2?=
 =?us-ascii?Q?bC7DgNTnFFUAZUooc86Pw0SdBwwuVSfvWy5JMUWzneUbc3W0yFgYdA1L6I+t?=
 =?us-ascii?Q?rvbKB+z8Ly3BuSKU0xOBQ7QLSCTM6g8LAE1qyGoN25/yiqWieZS0Vzd0uC/N?=
 =?us-ascii?Q?7OMr7nFxRMSQ1p2JRJ2wjJb29Rpia7pgrKlZ/44fW0m5JbLGJwTsHyk7GppT?=
 =?us-ascii?Q?FVdiD98Chqdck+jn3PYkYs7Ri0ZQAOyVfN8NWF9o1FDxA4hpDTQyKeWTC49O?=
 =?us-ascii?Q?m88iuCxjpXCW+J8atAcUGivLo2j2kUdm8NSpWDJHXmGs1/5Ga+lRpJoKumgZ?=
 =?us-ascii?Q?fFqNX1BIqf02dFSQqW+Bb4XHCp21mAeOcSNl+VK4k1+8f0HnSHJ37Dh/XcEk?=
 =?us-ascii?Q?xJP1RdoypILq5keCU55oehb4mNTVdMlpjxKg7VxXGA+urdJCZlE6cHP9rJb6?=
 =?us-ascii?Q?AhmKs93aKXz6tTbhWmEMmWmONmxm9qeCnvGoP3NXKWGLb0uzExgwywNHiY1k?=
 =?us-ascii?Q?Quzta3KcbrL2ZVfUqMN8lHmwadXrSEyGtN9okbZmTY2MUmzZBCyJb8NiOP+v?=
 =?us-ascii?Q?Cvh71fBBKVIh6jGjSFSceohB/LRLc43O86Jl2ap+4Btm2/Y6IrYgcTqcpLWq?=
 =?us-ascii?Q?dguxA6KOr9w2En/FijAOGcNyxt1Zdua7/YWvTHLjE5onERbEpMQrHv6KWJgy?=
 =?us-ascii?Q?dwiV99XvkHhKDQbhMPv3Y5mpO1eqmdK4lblGInb8NHnLxEgeEU0daJRnmmpj?=
 =?us-ascii?Q?+494l6SBgQOoUSdX3duBEC9HFIFtGsgEwEAET9F0vz3rtnDe4vkNYEC0+wQH?=
 =?us-ascii?Q?bCZ5NVIeptwBOO1+Zktqs/nHvRuxme2e9UmBUk/TgVlbvCsENTnc8BVkmXjo?=
 =?us-ascii?Q?6Wyh/1A9PUojOOsfrvmay/47ttTEtVXsEB+cH2xwur4lYM48oOZB8XnVqfjB?=
 =?us-ascii?Q?HXJitHNsYVXSST56WyCiQBxAF3WsuolGZLdTx0gZO4hWDq02plUiw1eTdwe/?=
 =?us-ascii?Q?H7ILt4ugxJfLV9sHZ/rORBootoOnuNfHCZYpJWh68pgA7J2xVoX5Xi6y/yuP?=
 =?us-ascii?Q?RPXN7uMJP5E9Yo1LBzL75bu5MPN0xCUNu55fcTpHyzvZM8zpEcL7BDB5YR8N?=
 =?us-ascii?Q?C5y9iykJfGIpPBUsZ8JeBpe5o1DFFJ/O9yoGaXN9W7fGqcNYYQKELANmT0sL?=
 =?us-ascii?Q?IQaMLXBq8jR58uGePIa5iZn7fjp/BS+MQlRFK2+SqEQvem9O+qEGi7rwqnHb?=
 =?us-ascii?Q?4dRnjzymb7hPxnzrKqC5FUKJlqYLx2sPreogUraDPzLpc1d5t2FcFHWCtCGT?=
 =?us-ascii?Q?6LOG9jGLjB81kXWOczRowwM3TFGkEXZGjum4sr6+7zzGlWoDhHkEU5WXTce9?=
 =?us-ascii?Q?QuFTmKQg41VTppwAePJawDj+AwXlmAhBgFuUIWUgzDXJYSzPr9UNF7y5qXVu?=
 =?us-ascii?Q?2lawKSKRU5keKtpH1ibPocu47gUSvUTTdle/10v4KCamlIcM0DA5VW6fkilE?=
 =?us-ascii?Q?1iuGJaLtJq9nN0kpjoj2RiI0P1dudkfEfh4ozYyqwexFsbAKOMLR0XnOI++y?=
 =?us-ascii?Q?aIUKTFnDFM92h+fIQmr3K00WGzHnmUmXgsdzpe4trK9PSh6MHBDKJNBZ1d85?=
 =?us-ascii?Q?nO6fL0NOaETgOZbNZBXbYI5wxgfgp36k31VeGP+yQswWnxwUlG2O/sVFq+o0?=
 =?us-ascii?Q?5ACVK4zCMOiGjey5X5X2Fw3Yjt87fzhZsGScrReUMs07uBMomkvQtogzr8CF?=
 =?us-ascii?Q?n9xWMwB1gA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 456ab7a8-a0e6-482c-599c-08df5ac2559e
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:44:41.6039
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g9YSWKD42gYM0mYABoUqywepccNN42Ec2/M9AK2/Z6JCgsXJv0CYMu/BijFnJKNggy1ufu5AxBh3kV3Ce2YhBGGz/VYdYWN7vSoBT5V+6oY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYTPR01MB11066

Hi Cosmin,

> -----Original Message-----
> From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 15 December 2026 15:35
> Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime=
 PM handling
>=20
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> > Sent: Tuesday, December 15, 2026 5:03 PM
> >
> > Hi Cosmin,
> >
>=20
> Hi Biju, thank you for the review.
>=20
> > > -----Original Message-----
> > > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > > Sent: 15 December 2026 14:17
> > > Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > runtime PM handling
> > >
> > > The clock is already managed by the CPG power domain attached to the
> > > parent device for all supported SoCs.
> > >
> > > When runtime PM is enabled on the parent device, __device_attach()
> > > temporarily resumes the parent for the duration of the child's probe
> > > and drops the runtime PM reference afterwards. Runtime PM usage by th=
e child device also
> keeps the parent device active.
> > >
> > > As a result, explicit runtime PM handling in the counter driver is no=
t necessary. Remove it.
> > >
> > > Signed-off-by: Cosmin Tanislav
> > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > > ---
> > >
> > > V6:
> > >  * no changes
> > >
> > > V5:
> > >  * adapt to the new unbind patch
> > >
> > > V4:
> > >  * collect Reviewed-by from Biju Das
> > >
> > > V3:
> > >  * no changes
> > >
> > > V2:
> > >  * remove struct rz_mtu3_cnt::clk documentation
> > >  * remove clk.h include
> > >
> > >  drivers/counter/rz-mtu3-cnt.c | 46
> > > +++--------------------------------
> > >  1 file changed, 4 insertions(+), 42 deletions(-)
> > >
> > > diff --git a/drivers/counter/rz-mtu3-cnt.c
> > > b/drivers/counter/rz-mtu3-cnt.c index
> > > 5df777a38a72..2a5e3bf6ceb9 100644
> > > --- a/drivers/counter/rz-mtu3-cnt.c
> > > +++ b/drivers/counter/rz-mtu3-cnt.c
> > > @@ -6,7 +6,6 @@
> > >   */
> > >
> > >  #include <linux/bitfield.h>
> > > -#include <linux/clk.h>
> > >  #include <linux/counter.h>
> > >  #include <linux/mfd/rz-mtu3.h>
> > >  #include <linux/module.h>
> > > @@ -76,7 +75,6 @@
> > >  /**
> > >   * struct rz_mtu3_cnt - MTU3 counter private data
> > >   *
> > > - * @clk: MTU3 module clock
> > >   * @lock: Lock to prevent concurrent access for ceiling and count
> > >   * @ch: HW channels for the counters
> > >   * @count_is_enabled: Enabled state of Counter value channel @@ -84,=
7 +82,6 @@
> > >   * @mtu_32bit_max: Cache for 32-bit counters
> > >   */
> > >  struct rz_mtu3_cnt {
> > > -	struct clk *clk;
> > >  	struct mutex lock;
> > >  	struct rz_mtu3_channel *ch;
> > >  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> > > @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_ext[]=
 =3D {
> > >  				 rz_mtu3_ext_input_phase_clock_select_enum),
> > >  };
> > >
> > > -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > -
> > > -	clk_disable_unprepare(clk);
> > > -
> > > -	return 0;
> > > -}
> > > -
> > > -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > -
> > > -	clk_prepare_enable(clk);
> >
> > This never check return value, so any register access during Failure
> > will lead to external abort.
> >
> > So
> >
> > Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter
> > driver")
> >
>=20
> This is a commit which we really do not want to reach stable because it d=
epends on the runtime PM
> behavior being enabled in the MFD driver and will silently break the driv=
er if applied without
> the MFD driver changes, see 3570928befa8 ("mfd: rz-mtu3: Enable runtime P=
M") in next-20261214.
>=20
> I left Fixes: out intentionally to avoid it being picked up by stable.
>=20
> > After this patch, still the driver is still using
> > pm_runtime_get_sync() up to next fixes tag in patch#19.
> > If this API fails, any register access will lead to kernel crash.
> >
> > Not sure, Maybe move patch#19 to here so that all the fixes patches tog=
ether??
> >
>=20
> If we move pm_runtime_resume_and_get() conversion earlier, we will have t=
o adjust it to cover all
> the runtime PM calls. Then the following patches will remove all these ad=
ditional converted
> runtime PM calls when implementing caching.
>=20
> It is less diff churn to only convert it after we've implemented caching =
which removes most of
> the runtime PM calls.
>=20
> It is too much code to change for a theoretical failure point.
>=20
> Runtime PM calls for our SoCs end up in the CPG power domain.
>=20
> For RZ/T2H, the PM domain implementation cannot fail.
>=20
> For RZ/G2L-based SoCs, it can only fail if rzg2l_mod_clock_endisable_help=
er()'s CLK_MON read
> doesn't see the clock enabled.
>=20
> If that happens, then there's something wrong with our clock implementati=
on and it would affect
> other drivers too.
>=20
> Either way, until commit 80dc3ff40fb7 ("PM: clk: Report clock enable fail=
ures from
> pm_clk_resume()") in linux-next, runtime PM clock errors weren't even rep=
orted to the caller.
>=20
> So this does not need any backporting realistically.
>=20
> Let me know if this addresses your concerns.

Normally fixes tag should be in the starting of series. In this series it i=
s at the last.
How patch#19 can be backported to stable? That is the reason for suggestion=
.

Cheers,
Biju
