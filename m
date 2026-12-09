Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822857;
	b=rZ/MJXhihWLMSrEhwgRtx9oLHDR0sybPkNw44JK/9r5PeMg4d6Tg6dyvT9Ztpr8C63Gn
	 9zsGtF+bLhZhMiRThiDki4pHQXyFNPXJqh9xiwgt/BbBsqUp9bxzyS8u0AS6PVzrhfsKY
	 PCljd25q4xCRA+FHvELUH3tOODw1DWI6EwHjHG8R2FXucwSkNJKQZUUKSN1V9RSv5VqLM
	 8P4AZbOnAyn+4ykh5x3h01fVYPZ8JI53Z6VCx8Tc9MGDXjX2iqyF5KmQfOrA6l3TpNYKQ
	 BpKLqVKI2GiQ+IRho1GWycKuRZ2vIw8yMEZCN8iogQUGbUBrcp9IQdFv8euEuPS9GCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822857;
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
	bh=TkUWIb5GJNdph07JihOH1NgoiVT+Rt7JyNi4FE2PEbE=;
	b=wILdFij828fzMRpE9H6vSxgzUY6nCq6UbvVjn+AyKC+WJXxYgIYFmYrOOHULFq6C0uRT
	 aXkAM/fy1pRVcuX1GesGCS8WmI9vAKmoJbD8Fhr+d0t4qqCItIwuUmJnU7FTU4kTdTSh7
	 +8SViMlLnuLyktTYfrd0Ge1LKODPJl3R9Dq3W9AJ8SWaqJuVGAJL/ZMpQy2In1wWF0rzz
	 KfVBPVTSYf26uBWzANz++6sG91NrxG0KrE9tgbpwDKJF7XcGfPd2CIoioVSbWnzcGXFY2
	 k8//JgGiFyFNStaGJGtQvkLx+zpoWQmTB2euuVZFTkrW49LLR5fsC/XBK0cBudTrlOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=b6HJ3V94;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010038.outbound.protection.outlook.com [52.101.228.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0126A606A32D;
	Wed,  9 Dec 2026 13:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0126A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=b6HJ3V94
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uOXGSRiW8yi+DJ+/yit9xEph1WrFpmyZj+RqlS+VRPpcz2PRwZhcxeOFVmwuS0WgH5C3PJJPcvmnVHbgeqxVK8iIzqOElGdE7rxuDwzqn0MT3HFXGMxqu2G8JLzttIxF8NTW+0vWvQgGmVmYZEkkYiAhxmiy9cvMGRaC7iHd0sMi62qKpBPxfZuoHgqY2LOUF7eE6Dy1BeW/kd03B3t7XeQGiBZlY5igQqQ9FCPBomKZPxoZy6aE4ku3ScMIh4jmPF+4dI/3pbRgNebPGPsV2HM4/f9PSa8PBWytCnjaN/7wRH1hvpGnKqi6VjIGP/8c0Gxlkth/P65sERc/UI3RRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TkUWIb5GJNdph07JihOH1NgoiVT+Rt7JyNi4FE2PEbE=;
 b=moxSzJhCt4g6y9SgGy+H963ukJm/y41OCFaCDFUS8vkmmhlxYcge0EJumh5N3gaPxGBhVamNf8xq10vgH61J75NOnhpecUopkhJPTIR456aoR7tDG5nnX/8a48UXLjs2YXQoElI41at2CyESOg430y67ifNLT1xxOzVlSsERufXc3+wFeHqOIoTdC3do6iR1M1DOFaDDaDKPr8wie75JIMHZ8UPMRXBrKJ+BHgU0kvyH8ncNjpowvgttr2Mc4uhEED8ItO00s3oyqyr9j9urERrl1aKG3mug3dZG45ul9kgu3F1KFThx2PeWEvHDDdcNEEcL2e4OvSBKjoWtARv/qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TkUWIb5GJNdph07JihOH1NgoiVT+Rt7JyNi4FE2PEbE=;
 b=b6HJ3V94n1CFGplDDZa+9mT5Yeg8DPQ+EEfv0CrM2+azi7gBKba2+oWje4vDLMqq9Wigy9LBsNWxyVENtdIoaBsbVNUhcvx4Il+xSX8LLbWNDeCnM0ToXNenWvSQ/Ku8Z8YT3lolHE0xrPzrHlRelry0Fdk8tnKvDmq3wCNPTkA=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TY7PR01MB17761.jpnprd01.prod.outlook.com (2603:1096:405:38d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 13:27:33 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%7]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 13:27:23 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
CC: William Breathitt Gray <wbg@kernel.org>, Biju Das
	<biju.das.jz@bp.renesas.com>, "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v4 04/15] counter: rz-mtu3-cnt: read enable value from
 cache
Thread-Topic: [PATCH v4 04/15] counter: rz-mtu3-cnt: read enable value from
 cache
Thread-Index: AQHdgd/rAU40Rf/EL0GjUYgrXVhSCbdUqwmAgAAQDJA=
Date: Wed, 9 Dec 2026 13:27:23 +0000
Message-ID:
 <OS3PR01MB8667833775C84A5E5860D83D85552@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261201220257.647022-5-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209121827.186819-1-ramesh.shanmugasundaram.vt@renesas.com>
In-Reply-To: <20261209121827.186819-1-ramesh.shanmugasundaram.vt@renesas.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TY7PR01MB17761:EE_
x-ms-office365-filtering-correlation-id: 690679c7-a47b-491f-060a-08df55f828dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|38070700021|10067099003|261009223027099003|261026121527099003|18002099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info:
 2Y3/TJUornYKAF0SPvEFE/6eDYlDeYuE8YdQS52l7r9jItuNQBmrgbSJIKKNVnBMBcmoE0xkrXmS0W3caOFccwke02FeAs2tsWyAVFJtZxaInU6n/MKNWaRmHox0XAE/G8nVSjozqJHus7adBkNP4QHjwee0fjF84C9cAahgABfY9PvJBIddGSOvSa+4wWJu6RRAO+8l3OSLzdrCwSW/h27RF7cdpF8ESRVy6Vtu28Haodp1zX12+XsG69Q12MUQ6jDQwBbURmA1Ju6GWlWUsgVM0aJlmPCBFqAW2hQE5Pp46zG42Lq6vOZGkleQ48BeXeeXLcHkJfdiufBambVW8Vd259apcTDvkWEIHdUpkMG/5lHzBVI0Ipigokii1WRxaKfMSYRX1pIbmRKqOTapz4rQ2dEmtGpTISy1y+c7h+CdEBMkMQJoo174QjdGX35WOWhDv+2rjmOtaaqXwlCEX9FJDOjkIMjdO/iJXkJoogEV6nTKfkhipmzLe23QAG0Fshh552Kths1mEFqJWSI0RRsTpnX/bENX6dpgOzTRDpGDKrdiHCCP6ECIxyrBNIq/IaU1YwBkC3BNdxYKjnfdyyiJ/7WJV8BLLbiS6rJAcBCzfWnxpB3ItwqhsGxduzb1TpYzjb+4ZrRsjGw9zKdgAP7xSw1otD2ERTeLBrdMKjFNJmRUIwvADiZdz0ekADi2XmZBZ3E+ICFOjUQDVPQKWDuGsdgI/+4UphSKIPzaPO4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(38070700021)(10067099003)(261009223027099003)(261026121527099003)(18002099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?7aFndyft5rInfMD/aXAnMxYPT+t7ZiyGM7drIbYaDBIGgIeEoyN6+0VVxGID?=
 =?us-ascii?Q?7Y7gvCLM1lC5eL87nN0GzjRpMra0d+ETRkt1nYtkW/0G7zegKk3C+LsW6Y6O?=
 =?us-ascii?Q?wZc09D0WnlL06idx9NpeR2sBfQBA1sBWPYKt5ZVPP5isKQFn7Vbndtv6g59v?=
 =?us-ascii?Q?OmkhOd1p5igXijsP/JdBK5ZaL+0IUEFH9i2IXsC7hmR66z4o4Y4aLG4zOlMY?=
 =?us-ascii?Q?O43gOsMEkoSPVDXWdHl5jl52P+L2qmy3IJL9v1hUi87pgBHPjGsxEoZR07Uv?=
 =?us-ascii?Q?NQ/ekdn/VaHgAeL7UCpoi4Q3owsgjDO3cRmlN4NG9DC/LHQncr2AwyToqeQn?=
 =?us-ascii?Q?hgXdSqLPQiVSdIE/zjasKKvot62fpAFR0Go+DBa5UycNL6FN7ii8ckdTlh8u?=
 =?us-ascii?Q?2AF9DHfWHOv0OtyesF3JoRJl44jSTkFFNopjAzBFVcQAeQVszd3kC19EWQUK?=
 =?us-ascii?Q?IlvGiMfP+YIgx8rhX5WszesbkWrZYsJcWioUmJHl4G534AWcu1hOXAX7rIqs?=
 =?us-ascii?Q?sy5WpBsllHusIHuTt+zIG17/2aWsqhlLf7OUFdJET3s988zF5E+jOtGsq7l9?=
 =?us-ascii?Q?sEOVwQY7NLgbIT1OH9MzkXmc91AsXR+njk5WU5ChiGqo/is8Vv0UYC6uUsLB?=
 =?us-ascii?Q?HAtN4hUlNyKReLPBqw0nmZBrqukLZUfL577OyeaKuGGVf/Po+61A0dpXPVsx?=
 =?us-ascii?Q?I+u3kxk7Hgn3bBPev3GMX5pDowqD1mKLdd/mbYsfqqF4cORNRemRhHf4swv0?=
 =?us-ascii?Q?wEN+tLctYK+mZh2pY/feoLhpPJBMVCDrFkl0Y4zo3pZ7KRxcRFiqVdXu6sQ8?=
 =?us-ascii?Q?cL5X6m2sTCe4lHgWN3EhODcnLJEMQsXHlc8vaQajH2bFxDktqugYcOtLfApm?=
 =?us-ascii?Q?/N6ZyTFE4IML6lfG9v/oouNFSN94cmqfDeWKkt8aV/t56XcDkZm4iilpMwM0?=
 =?us-ascii?Q?ZjxX7ejG6shU7TqwmQuNVII+ll+wcDAydvDVCmMI6bYnF7lYiH2XOYfHxHO3?=
 =?us-ascii?Q?ZgHztJFWCEfqNejwjryYoSCY4AkIKdp7PPxOAfV7r+J0NNXVRr6DjlP4a0BM?=
 =?us-ascii?Q?OlFmLSoBIyNwHbNYW8U4ZiRw3xhus5aWD0p7DiE8smjQ4gXvfQ0xJIuzuGQF?=
 =?us-ascii?Q?/eYniqKatgw/VvpbkevFrr7FiuVdT8AI4dSTZ9aJ2NlflsAzWCgbxsKTNJ6S?=
 =?us-ascii?Q?+88VZ/Ay1p9d7td3RQBWHuSAFqbonkicYLRuqmfuqFGVf+EkwCUqz5X5eGNs?=
 =?us-ascii?Q?iDHRmEyBwMftX43vvC1QJg7+jKk6MvDvMOKV/aB/rtwYAYi0Ad8SCEJMxM43?=
 =?us-ascii?Q?hCArBnR9uH70Q2lPbzFilvhaZe8WNHYketY/CFm2SlBvvR9SLnvGK+xZblNy?=
 =?us-ascii?Q?VcEmNMDIIPFci6DfJDtZQJloQJ/MLKmruRR+Ont1f9qgj7aIBtz7p8VFEisv?=
 =?us-ascii?Q?Ct1Ywecj1IV5dG0Gsy/GuridcKrbjcAhkzU6RYYhprNgr4vwSJ9LYcMlU73y?=
 =?us-ascii?Q?lLe394SbVRgOwT/V33j1xTvDQmTCDm6iJBj+rveqkPltEgEPEVLq3X3d8lOC?=
 =?us-ascii?Q?BX7j7xf4hJGh0SoAliGtA6fqViJrqqf3jTgFenSVS7F/jiwZUoN4ATErbFSj?=
 =?us-ascii?Q?jhghJ3/XwUc9SGXWFTgWRz/zbm5aOwFZBgV4eC2hruL6kgkcxXsUZ3NOmMck?=
 =?us-ascii?Q?NGL91SIU2M4TVsHLvILDN4fB2h9ZwtJyxMVkZoYTD7YQ0pjiN7WSgdLlKzGJ?=
 =?us-ascii?Q?eBHTSfGXqkwMuhQIdBWRQkysOjN4haz6BKLJe6J5cPJKtCZL9gck?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 690679c7-a47b-491f-060a-08df55f828dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:27:23.5046
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hJ3HqM7IJAMa+6Dvt1fzlEs5GwU2eoFvEo8vdUJNuIwVR83b7xiyK52WsjkSWfSk+Qx0DiSMxPHgx5rNufQVQJvN1xljsxUyvPXG5wGFO6D3cxkmfKi7IYWeGLoRLSN2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB17761

> From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
> Sent: Wednesday, December 9, 2026 2:18 PM
>=20
> Hi Cosmin,
>=20
> On Wed, Dec 02, 2026 at 00:02:46 +0200, Cosmin Tanislav wrote:
> > Reading the enable value when PWM is in use returns -EINVAL because of
> > the checks inside rz_mtu3_lock_if_count_is_enabled(). Reading the enabl=
e
> > value should not be an issue even if PWM on that specific MTU channel i=
s
> > enabled.
>=20
> This patch also fixes a crash. Without it, reading a count's enable
> attribute while no count and no PWM channel is enabled reads TSTRA with
> no runtime PM reference held, and the read takes a synchronous external
> abort. Seen on RZ/G3L SMARC EVK with a next-20261204 based kernel:
>=20
>   # cat /sys/bus/counter/devices/counter*/count*/enable
>   Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
>   pc : rz_mtu3_shared_reg_read+0x64/0x80
>   lr : rz_mtu3_is_enabled+0x54/0xd0
>   Call trace:
>    rz_mtu3_shared_reg_read+0x64/0x80 (P)
>    rz_mtu3_count_enable_read+0x78/0xe0
>    counter_comp_u8_show+0xd4/0x100
>    dev_attr_show+0x20/0x78
>    sysfs_kf_seq_show+0xa4/0x12c
>    kernfs_seq_show+0x2c/0x40
>    seq_read_iter+0x100/0x470
>    kernfs_fop_read_iter+0x150/0x1c4
>    vfs_read+0x244/0x33c
>    ksys_read+0x64/0x100
>=20
> rz_mtu3_count_enable_read() reads TSTRA through rz_mtu3_is_enabled()
> without pm_runtime_get_sync(). This patch removes that read by returning
> the cached count_is_enabled[] value, so the abort cannot happen.
>=20
> rz_mtu3_action_read() also reads TMDR3 after its helper calls
> pm_runtime_put(). I didn't observe an abort on this path. Since the put
> is asynchronous, the read can race with runtime suspend. Patch 10/15
> removes that register read.
>=20
> Could you mention the abort in the commit message and add
>=20
> Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
> Cc: stable@vger.kernel.org
>=20

Hi Ramesh, thank you for testing.

I'll do this for V6 and also move the patch earlier in the series.

I'll also try to see if we can fix rz_mtu3_action_read()'s missing runtime
PM reference earlier in the series.
