Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823457;
	b=42bo3WfSlOiJoAi/qgRK9ENaMgl+iLXLFs6/DooRFEHk4nox62hgluv6VuuD/1ue+L/m
	 2BSMXEveNHIN/2Oo0vifBsRHYdGoLoj+Jt8fqCc6RaQ4D2DVwBolA/9ZA5/QY8nm3tQle
	 Kjc3TglvcGSYEnwPe5G7jtOSRvczQ8GQYIfVlsF5s1BMOPadqtcL7Z256yTvYDFfoAaxU
	 ITq6PRtgOAqvJfygHn1RTIjt5K2jbf39UUGCudLIfZ4hAyK0knMSm5Mw94IS++84MvyJG
	 Ql6aR6nLMH5BMJo4r5/qU3Uva5pcTSUCNu3WCaYPCYHNa5pLtH44NIbOX6dSc+m/GOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823457;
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
	bh=2pjzVcnCbBTJo62NCOXn4hOUNYmS2cxosTT0uMbExO4=;
	b=Rns0x+KomAdfTctzXUzumAa7c623TBt548rZw3msFyyAElXSP+Dh3p5KJmGYhSaMObgG
	 LycwdtrIReNi2a1unDpfrIRDMxu1R/r2J1/58xsrj31Jxl4hOny5su9yvqmKrJENeY6Kl
	 4mZxGR84k1l1Fj0QJQqvDIdrwl8WD/jSy6976Y5SzeXeA65vhqEoTw3kO/mSjekinunyU
	 14r7EfWi6qdzxpN70kof1Sg69XOjcpSmS/E5K37WiWoZAbO0Q5F0I8uCbSfk6e8KdV3xK
	 Xcpaw13BDtHaf7GrGISaRYea+EHTT9AYX+YHqYL0yD9Szt/XWPStmIg1Z0D9AQ/Qvww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ejBYUQPo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.41
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011041.outbound.protection.outlook.com [52.101.125.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79489606A32D;
	Wed,  9 Dec 2026 13:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79489606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ejBYUQPo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QHVj9JZUpdwuoqgYWuDzu7nq/3fB8nt26gSsl2P5IKM8YCtXCoqHfqaqeRnqGynx3pyKtMjNtrSCt6c3yaqFIJFZrf6an28eYbSIFuDsmBn2G7dw6wb7m5Sb6Xnl72BooWx8LTWrkIrHeFKyq2wC6bOaN1Hmi5nxIm9T/Upv/8qDqxRC8eSwsHWvXFt+yt+VWKUZtwBnl/clbH7FwiNtuQ+p79RSb39M7xgvvsqdQ22MBQeYwxtTyrv+XZQXH2XjKAp+U/J1amh2Cn5jQkQ0gtKGU4csDkekulgGLio/8THmbjSTVwgdPJ6pHkSOoNoe5TVCMZPLS5GRcocjh/MEmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2pjzVcnCbBTJo62NCOXn4hOUNYmS2cxosTT0uMbExO4=;
 b=S211sUzFgXxuBm4G4cCN12Co2VF1RWdy2XX8bAvctRdjhI8QcDfvY3836hyIWQUgc2yBDQ4f25DDP01k7gPsD45rh4zZHNJJ80XgmRMNAM29XnhQdWzrfvxvb07oy3NHNglVI4elRzpRaI8AAc3sDIuVddTUcR7wH4tBBxJuzP0jhoOZcJ+yFju81gNaAAKHbjYBOs15EjX4fDu68zP2IzMCkOS8AazqLIS7gQefENgNAOGubUCUKNay1oPUyiSyB+k1fai2kfepU/Q1cEM1aYx7vqo8R+kVoInsnpAJYNOpOQwtGRbVmGkaJ8U3IR9nsRJT64u6pYUcLQ4H9CdANg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2pjzVcnCbBTJo62NCOXn4hOUNYmS2cxosTT0uMbExO4=;
 b=ejBYUQPo6VmsoQwyf5GYQpyqvLGYbxvAy97qs1aGfXVg12Za9Lf0heoQGr/a0QxUnNZOd1jx34dd9I2lIOmxpr4rHJpv62XiL5buJQ3JYt0oBVq5XJq8Gm6kmXWB2U5OPelT3Pt7iEHaHbN3uc/GRmcmJVbzL7fsG4ZGcwbeQX0=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB7119.jpnprd01.prod.outlook.com (2603:1096:400:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:37:34 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 13:37:34 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: RE: [PATCH v5 13/16] counter: rz-mtu3-cnt: keep LWA in sync with
 usage
Thread-Topic: [PATCH v5 13/16] counter: rz-mtu3-cnt: keep LWA in sync with
 usage
Thread-Index: AQHdh9UJLFz/u6bVWEyX2tr1hDQnhbdUtQ9A
Date: Wed, 9 Dec 2026 13:37:34 +0000
Message-ID:
 <TYYPR01MB6603AC1AB247821214D2034E86552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261209115939.3587933-14-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To:
 <20261209115939.3587933-14-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB7119:EE_
x-ms-office365-filtering-correlation-id: 9134d0c4-820b-458c-ab0c-08df55f994e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 s6awaH5HKs+JG3RCRgZphzdtXhHM+xLYNzs0wCJqpM7nGQLaLdRdxubQvjHIYe88QObsrFtlNgQc1c0YMKqEBfLoQ0sgik9soDmSf4alg56WI1s6sUpmWqxxkTPqJjme0MrfgBi+12q5T3CsBdh/rHaydL3J8b1Ly8CquI40jFV2/iu+Yq9/Ie/+/mojSs+1d2yVBTNt8FQf0uU4bdSZxsqo92GP1i1qnuljrQP13cFFYffNHbmvbwUDGA6NOzncFVqD04yt/mFRBaQ2CXmnhjEOrFgJVguxtekzaHiSGenqm0gXBFHbtbw+Dv548T1hebC/1KkoD1H6euIe9/UrKE+/VDVLw68ilDrELkfZbEWt3Q0Uo9auffXJBlFIN8q3xOU9jQ7M3vFxwozFKOYYheHg8lbm3jhf8zqxZYktIDFaCna0Uq0Ox5I3Ojasyqkt1WQ7jaacQs8otCSh4nbuO4XJF8UN2PTRkF0RSFq7Sg1MW5MLJzHZMPKadpPSmXuhK4xl2U+s16S5iAOjDOBkhYHd55vEeD8ma5ZZ2DVBmgKBp94qowin/r89N0zpI+RK5T06WvO7dXJR7at5oqvX9Pi8Xjw05VuOFim/lG1t02KJLS3S9a5PMVoCDuOA06tauskrSsTfyBeXGvx5MckLYyoD+SEXY9LxWanzhCqleEYLOJgUT8DOQMS+Gz95EIRTkbC+QOq9qm4/NQXNpiiWp2u9s894bzgCK9ySRGYF6us=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?rj7q7SWbnCO9S3rO2xz5/2sn9+iLPYbHj63VYS1mCYP4+og3z2T1abYxWbrl?=
 =?us-ascii?Q?SyHS/40FbM0MfRGaYtrNQmIZBe291qOApKAUJuEfdUIlKglPalVVfQRkNlnk?=
 =?us-ascii?Q?bHJ5XEFYmPXj1cOzQyPj1IQ73QeyrwqOXuvyEth733RIF6xWR7se3/qoAokK?=
 =?us-ascii?Q?fiT/8Fi39hXCzyrme15YkuaKwms+tdlXuhpHOjLjd7aJ7AaDPape2wXRkMyw?=
 =?us-ascii?Q?BKgY/QwWPdidcjjXlL+Agu/Iq+im/9HHtL0VS5Qhcx1AhnCeIHTHX/EyNhKG?=
 =?us-ascii?Q?FDZ89ZCACaU/6FjUWahpT/yYlf9pZz6OsA1C+HwB1y7f3XdxoG27YRm6GniS?=
 =?us-ascii?Q?TLxnTc7KTBRbHZuzBkPT7S58O0tGOGxLWNERKiphvaSz4doKr2iTKGF0Nwmh?=
 =?us-ascii?Q?ulAR6SDc1NMR2IUB4mzH6HOXHS5kBTjK1uDzjVynIpbfIGvwKbIzakoO01bL?=
 =?us-ascii?Q?nnHMuyyYj98HlxOzLdW18HHbDjf2RoxGjyYecGqhzOBja7RZAP9ieuGMTXZi?=
 =?us-ascii?Q?YaIZwxKPAG77fK5pOGVrKih2bcfDb/raieLYPZs1i5KWOmdKwn+NQ0x5cg+u?=
 =?us-ascii?Q?YMoAoh+n6yJFC0PMAMDgEgpg7QbKKL9PWWTsejvxl536uDis7AghiKDhfZ0E?=
 =?us-ascii?Q?yY3YUQuIY5f3Jeke9ZMpoP2wHcxkW2dmZ1l7n5a2KRzPd5gTe++nKoSu5zrz?=
 =?us-ascii?Q?IpzajLh8CjZBo8VdV0I1BxQjekgOVGnrgeClUnIdCK5MwMrOKkqLGFEwSLkk?=
 =?us-ascii?Q?UEzZoureV1sJ1FL9IXHbNyleKxbOnIEc7VT32WM0jXyz5NqWxjRE2owtQOkx?=
 =?us-ascii?Q?KTEaOEBzj+NBpCBzNn8vX0z3xDn4AvWphzMl2kCkhrEfLdjNnkCFkMb+Xx0d?=
 =?us-ascii?Q?LWzwQdOdPn+b5Mv7TtIyYxAvXEDPOHw6qOGkiw3MblkdeY0o1838RDoaIrYt?=
 =?us-ascii?Q?iq8WdSjfWVeCxkSKGuMz8ZryoQFS8QWohQKg5anRsfg6E64kthK4BB6oMyYN?=
 =?us-ascii?Q?zHcn0XOsDKaf4bkv2lcUoGPL9Tty04E5YWE3iSAEPpNi0VrJJ4DZggfcTcOA?=
 =?us-ascii?Q?TdXFRCUoXmI3ijeiUaRQNhRDyE3p/ZiIb1VBj1T/Fdm0UZ25HxdtiQGACaot?=
 =?us-ascii?Q?7RAnD2ecez96zunQA/iE8961/YUl/+vDjY/VSrs0uohXeMsGnvZuegw3eQeU?=
 =?us-ascii?Q?SvzKHvlr7+DwBanhBW1w0+uAuhovlbJSfiIj8Pk/1DWx7SPYqd2k5cNrNmXY?=
 =?us-ascii?Q?oD9mhRexVTTbK/ey3ncFaUejyzt70Iy7yERpAfa+ZOV0YGkiVPkjkYve6692?=
 =?us-ascii?Q?lr3aZurk8vyFf1zsoZ+5lp42quEX0cthQRdnjNeLV3yvvAsdvsRzQ0XYvE3N?=
 =?us-ascii?Q?c4UaHv/QxSKu1WUuz1SNwKy9poJuZEW8/oshWQHCJlXjKq4SON/+TenwxZXx?=
 =?us-ascii?Q?RpD8r9m6hQg4U0QnOOSTWobxt1f/r1BFosLqYaMyphbvtiRQzEtI7JkaGCis?=
 =?us-ascii?Q?GmEK6oDTdxOZUhMJpOFhSxGhJkZYEWXPlyVa1wSl9mH+szpBXo7nSgWpMAws?=
 =?us-ascii?Q?jmTDkHWwC/Yoo2X2vfiR++3wsV60UTeJiJdnspj/oNtZehLPWUEl5gIP+98t?=
 =?us-ascii?Q?4bFL0UDlPtIsuTuIcmXaI3LSge4YRJ/rK3RpXJDZ8DsF0JitDxdrMVqK3AAu?=
 =?us-ascii?Q?+t05om2HMKN69GdPboHyGDvVyiEviGL14i16fnnR9EV4tjzdcnt4DHbcxxLm?=
 =?us-ascii?Q?BN8R2+uPeg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9134d0c4-820b-458c-ab0c-08df55f994e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:37:34.2628
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jJXZ8BDK9zW6k0Pg35p3i03Nj2CbNGLaxIbecWHyaHf9mMjb2r/TmJhew6FiIFO8WyctW3lSWFB0d9xIWjfPpPnDt15AAuv/ziS30Ra7i+4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB7119

Hi,

> -----Original Message-----
> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 09 December 2026 12:00
> Subject: [PATCH v5 13/16] counter: rz-mtu3-cnt: keep LWA in sync with usa=
ge
>=20
> LWA is enabled/disabled by writing 1/0 to the cascade_counts_enable sysfs=
 entry.
>=20
> The 32-bit channel cannot function without LWA being enabled, and the 16-=
bit channels cannot function
> with LWA enabled. Count and ceiling accesses fail with -EBUSY if LWA does=
 not match the count in use,
> so users have to write the matching value to cascade_counts_enable first.
>=20
> PWM mode cannot function with LWA enabled.
>=20
> It is possible to accidentally leave LWA enabled while trying to use PWM =
mode, leading to unintended
> access to the TGRA or TGRB registers of
> MTU1 and MTU2, which should not be accessed while LWA is enabled.
>=20
> It is also possible to toggle LWA while PWM is enabled on MTU2, as the ch=
ecks inside
> rz_mtu3_lock_if_ch0_is_enabled() do not check if MTU2 is busy, even if th=
is setting affects MTU2.
>=20
> Set LWA when enabling the 32-bit count so users can use it without first =
writing
> cascade_counts_enable. Clear LWA when disabling the 32-bit count to allow=
 subsequent use of the 16-bit
> counts and PWM.
>=20
> Remove rz_mtu3_is_counter_invalid() checks as it is now guaranteed that L=
WA has the proper value if a
> count is enabled.
>=20
> This also drops the busy check that rz_mtu3_lock_if_counter_is_valid()
> carried. A count cannot be enabled without the underlying MTU channel bei=
ng claimed as busy by the
> count driver itself, so the check is redundant.
>=20
> Keep the cascade_counts_enable sysfs entry for ABI compatibility.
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
>  * refer to LWA in the subject
>  * explain the -EBUSY errors on LWA mismatch
>  * explain use of the counts without writing cascade_counts_enable
>  * clear LWA when initializing 16-bit counts
>=20
> V3:
>  * no changes
>=20
> V2:
>  * add struct rz_mtu3_cnt::cascade_counts_enable documentation
>  * move rz_mtu3_set_lwa() call after rz_mtu3_disable()
>  * mention the removed busy check in the message
>=20
>  drivers/counter/rz-mtu3-cnt.c | 96 +++++++----------------------------
>  1 file changed, 19 insertions(+), 77 deletions(-)
>=20
> diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.=
c index
> 98f64c2cd6eb..8d17f596eb8f 100644
> --- a/drivers/counter/rz-mtu3-cnt.c
> +++ b/drivers/counter/rz-mtu3-cnt.c
> @@ -71,6 +71,7 @@
>   * @timer_mode: Cache for timer mode values
>   * @mtclkc_mtclkd: Cache for external input phase clock select value
>   * @direction: Cache for direction values
> + * @cascade_enable: Cache for cascade_counts_enable value
>   */
>  struct rz_mtu3_cnt {
>  	struct mutex lock;
> @@ -81,6 +82,7 @@ struct rz_mtu3_cnt {
>  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
>  	bool mtclkc_mtclkd;
> +	bool cascade_enable;
>  };
>=20
>  static const enum counter_function rz_mtu3_count_functions[] =3D { @@ -1=
02,44 +104,6 @@ static inline
> struct rz_mtu3_channel *rz_mtu3_get_ch(struct counter_device *coun
>  	return &priv->ch[ch_id];
>  }
>=20
> -static bool rz_mtu3_is_counter_invalid(struct counter_device *counter, i=
nt id) -{
> -	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	unsigned long tmdr;
> -
> -	pm_runtime_get_sync(counter->parent);
> -	tmdr =3D rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
> -	pm_runtime_put(counter->parent);
> -
> -	if (id =3D=3D RZ_MTU3_32_BIT_CH && test_bit(RZ_MTU3_TMDR3_LWA, &tmdr))
> -		return false;
> -
> -	if (id !=3D RZ_MTU3_32_BIT_CH && !test_bit(RZ_MTU3_TMDR3_LWA, &tmdr))
> -		return false;
> -
> -	return true;
> -}
> -
> -static int rz_mtu3_lock_if_counter_is_valid(struct counter_device *count=
er,
> -					    struct rz_mtu3_channel *const ch,
> -					    struct rz_mtu3_cnt *const priv,
> -					    int id)
> -{
> -	mutex_lock(&priv->lock);
> -
> -	if (ch->is_busy && !priv->count_is_enabled[id]) {
> -		mutex_unlock(&priv->lock);
> -		return -EINVAL;
> -	}
> -
> -	if (rz_mtu3_is_counter_invalid(counter, id)) {
> -		mutex_unlock(&priv->lock);
> -		return -EBUSY;
> -	}
> -
> -	return 0;
> -}
> -
>  static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *cons=
t ch,
>  					    struct rz_mtu3_cnt *const priv,
>  					    int id)
> @@ -202,17 +166,19 @@ static bool rz_mtu3_get_direction(struct rz_mtu3_ch=
annel *const ch)
>  	return !!(tsr & RZ_MTU3_TSR_TCFD);
>  }
>=20
> +static void rz_mtu3_set_lwa(struct rz_mtu3_channel *const ch, bool
> +enable) {
> +	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_LWA,
> +				      enable);
> +}
> +
>  static int rz_mtu3_count_read(struct counter_device *counter,
>  			      struct counter_count *count, u64 *val)  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
> -
> -	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
> -	if (ret)
> -		return ret;
>=20
> +	mutex_lock(&priv->lock);
>  	if (priv->count_is_enabled[count->id])
>  		priv->count[count->id] =3D rz_mtu3_get_count(ch, count->id);
>  	*val =3D priv->count[count->id];
> @@ -227,15 +193,11 @@ static int rz_mtu3_count_write(struct counter_devic=
e *counter,
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>  	u32 count_val =3D val;
> -	int ret;
>=20
>  	if (count->id !=3D RZ_MTU3_32_BIT_CH)
>  		count_val &=3D U16_MAX;
>=20
> -	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
> -	if (ret)
> -		return ret;
> -
> +	mutex_lock(&priv->lock);
>  	if (priv->count_is_enabled[count->id])
>  		rz_mtu3_set_count(ch, count->id, count_val);
>  	priv->count[count->id] =3D count_val;
> @@ -354,14 +316,9 @@ static int rz_mtu3_count_ceiling_read(struct counter=
_device *counter,
>  				      struct counter_count *count,
>  				      u64 *ceiling)
>  {
> -	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
> -
> -	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
> -	if (ret)
> -		return ret;
>=20
> +	mutex_lock(&priv->lock);
>  	*ceiling =3D priv->ceiling[count->id];
>  	mutex_unlock(&priv->lock);
>  	return 0;
> @@ -373,11 +330,8 @@ static int rz_mtu3_count_ceiling_write(struct counte=
r_device *counter,  {
>  	struct rz_mtu3_channel *const ch =3D rz_mtu3_get_ch(counter, count->id)=
;
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
> -	if (ret)
> -		return ret;
> +	mutex_lock(&priv->lock);
>=20
>  	switch (count->id) {
>  	case RZ_MTU3_16_BIT_MTU1_CH:
> @@ -414,6 +368,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_=
device *counter)
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
>=20
>  	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
> +	rz_mtu3_set_lwa(ch1, true);
>=20
>  	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
>  			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
> @@ -436,6 +391,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_=
device *counter, int id)
>=20
>  	if (id =3D=3D RZ_MTU3_16_BIT_MTU2_CH)
>  		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
> +	rz_mtu3_set_lwa(ch, false);
>  	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
>  	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
>  	rz_mtu3_set_count(ch, id, priv->count[id]); @@ -492,6 +448,7 @@ static =
void
> rz_mtu3_terminate_counter(struct counter_device *counter, int id)
>  	if (id =3D=3D RZ_MTU3_32_BIT_CH) {
>  		rz_mtu3_disable(ch2);
>  		rz_mtu3_disable(ch1);
> +		rz_mtu3_set_lwa(ch1, false);
>  		rz_mtu3_release_channel(ch2);
>  		rz_mtu3_release_channel(ch1);
>  	} else {
> @@ -559,17 +516,9 @@ static int rz_mtu3_cascade_counts_enable_get(struct =
counter_device *counter,
>  					     u8 *cascade_enable)
>  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	unsigned long tmdr;
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_ch0_is_enabled(priv);
> -	if (ret)
> -		return ret;
> -
> -	pm_runtime_get_sync(counter->parent);
> -	tmdr =3D rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
> -	pm_runtime_put(counter->parent);
> -	*cascade_enable =3D test_bit(RZ_MTU3_TMDR3_LWA, &tmdr);
> +	mutex_lock(&priv->lock);
> +	*cascade_enable =3D priv->cascade_enable;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> @@ -579,16 +528,9 @@ static int rz_mtu3_cascade_counts_enable_set(struct =
counter_device *counter,
>  					     u8 cascade_enable)
>  {
>  	struct rz_mtu3_cnt *const priv =3D counter_priv(counter);
> -	int ret;
>=20
> -	ret =3D rz_mtu3_lock_if_ch0_is_enabled(priv);
> -	if (ret)
> -		return ret;
> -
> -	pm_runtime_get_sync(counter->parent);
> -	rz_mtu3_shared_reg_update_bit(priv->ch, RZ_MTU3_TMDR3,
> -				      RZ_MTU3_TMDR3_LWA, cascade_enable);
> -	pm_runtime_put(counter->parent);
> +	mutex_lock(&priv->lock);
> +	priv->cascade_enable =3D cascade_enable;
>  	mutex_unlock(&priv->lock);
>=20
>  	return 0;
> --
> 2.56.1
