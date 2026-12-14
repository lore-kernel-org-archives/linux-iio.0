Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233065;
	b=LJzz4My7SIXZ0sJTvq5DCOq+kTU9plj+TYC6QqcNjYMAdWpBEucM5dZkoFa4ihnCwJXa
	 gXsKMBbT9TOca5ZipxmuHagzsGpq3Cx4Dw9lWmr2DqK0KTp1D03fLdBLXADwQLt9onmx/
	 VWmqSlg/VtBYy9Xb89p5IZ1+FX5+RvKgSr88Ld34TEwd79eAKaU1GFozFMrgh5nWJsbg2
	 bVN1OZ3U57bkoalBsbqlLd9KJ9Y53UL9gS8syTzfQ1KJwS7rLCqFxJxCJC8FZ/iUtK12n
	 g/eYF2zVCzUIuaY8lS/WmYFljLf4NGsxLhmCS2FsLuXLsj954vXPlY8A0EblavtxcbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233065;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=ltrjCsvxDH7H07E8olcPFYstfXArGiLIjwmhg22so/A=;
	b=1zm2C9yLmvAkX7t8ND5CthBd0e6181zaAwLhai+VUTlQTboMGjjz3oj5ZXa0OVeVpULQ
	 UXBzN4dp8Mbe3+Wpd66Pa7KyrdoCey0+HMglUT7KU7mb3pD69wevCSa+T6xtYpoJ4k2kT
	 1U5UOc+ibeTzhSO0oBTTKiqNLANF5gsg0NoR3a8xrhsCwtMd8BP6JxclhVZ7/NMH5EWZi
	 IFGVfAKiIswmUTcXXGRC0iXqOeGzYZ+oyCUBGPYP0+n35vpaNziaIEDOykUGHFrfIS27g
	 keKUmdeC+6vTDA4pPLRVV0zFDYRJMAHBoVMzY1zglkAvuKnrG2hdfXJ4v6byx+ZhX8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=duEfb6n5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013066.outbound.protection.outlook.com [52.101.83.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133EC606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=duEfb6n5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vn+piTBUjvNYHMPFMouICc+mDG51mvBL0hSmdtd47hHoiDhHqxkFQGRQkxZVVbsrWlra9lUmlQE7iyXwk/4Y/+998Sg4w56koRUpYMnehcRH/TqFaQV06y0qzq9nl5CBr+mUpm0F47+qrbQnOCRzA9mvYqRdQTZ23Q22cBpQAsUJ+I2wTkbzDSTAd38zHmh3JSF1bNGHD4Le6GeA+KD7z04jN+Et55BMrjIkOfQKnUDqj8oyykDF1ri9xB0VX7NJIanLSElUvHlxq+EawItWpQ+xwvcNBd0mD5/An4ir+OXYQDyRUBfXQ2sZt9ZpxZxGEUBy4BOrpPmfX3BeztfH2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltrjCsvxDH7H07E8olcPFYstfXArGiLIjwmhg22so/A=;
 b=PiQTHttvdEA9o/2CpIrD/a8SCWI8F+1WKF9LskrHlnAy09Aff9NyEtZ5fsQV7UE0sTURxYR/LY0xTweOD8BUP/K+29gBA1ijH/o0veVohP3jwpM1LvTITYwstPBfzhP2u4O3LCjOXwu+NcYrUN2HHbOXOG3qJKXK4Fv1ZBK6irYwuBDt0g6rTiuXw++ua8+xGZclweeCApcKhwu3hmLL7Lo0T8jpHRgi1R7K7zSS1GqfhVEqpeOiQAilPEssaU+9PddTVVQYAz5XaBylYEbKMQbtV+/3TFMyZgnzefap2qKtWXyRkIdFRXqg4NmD19RRpaKMZYQ9hgPpckCRbV/ZXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ltrjCsvxDH7H07E8olcPFYstfXArGiLIjwmhg22so/A=;
 b=duEfb6n5Op2KiGzVKl1TboShcVA3AUX1WNmbS3TU4mthUq9379i2r6kXyWGr6wX40nNcUIoAgwKNS12p5VXAmpjTmZy+Ld4Z/5QT9/Wugx5anzATmayrmoLg/CrepLRGABN9JBAmJDpGIYgrsHljHzzDKJor4c2ziXs3d9jKhwgMtrD9bvqS8da2vQw8OJREFzAS1+TxGwyOWYYf4XMid3RhvQMBKoYjkMaUUAlzfsY+HyV5Zf2CaoIUeKTJKq6lqp51qr0pyZls9Q1mrplicOtiAqVfElKFMAFNu5pOiYqtuN/72r+CbWIJUmef4HBGKsTILWMPuvV1zjXfwNcBvQ==
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com (2603:10a6:20b:42f::13)
 by AMZPR04MB290137.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 07:24:22 +0000
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb]) by AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 07:24:21 +0000
From: Bough Chen <haibo.chen@nxp.com>
To: "yuanfuxie@stu.pku.edu.cn" <yuanfuxie@stu.pku.edu.cn>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?iso-8859-1?Q?Nuno_S=E1?= <nuno.sa@analog.com>
Subject: RE: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Thread-Topic: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Thread-Index: AQHditr941A5/5lRaUWQoQu01Kp5Nrdao3oAgAF63ZA=
Date: Mon, 14 Dec 2026 07:24:21 +0000
Message-ID:
 <AS8PR04MB8820C7BA8150B1ED9B7346AD90502@AS8PR04MB8820.eurprd04.prod.outlook.com>
References: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
 <sashiko-outbox-266431@kernel.org>
In-Reply-To: <sashiko-outbox-266431@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS8PR04MB8820:EE_|AMZPR04MB290137:EE_
x-ms-publictraffictype: Email
client-request-id: c938bde2-3530-4d3c-96d6-d0b913b34460
request-id: 7bdc775a-3c6c-46eb-f7fd-08df59b34603
x-ms-office365-filtering-correlation-id: 7bdc775a-3c6c-46eb-f7fd-08df59b34603
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|22082099003|38070700021|10067099003|56012099006|261026135527099003|261102123227099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|18002099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261021135927099003|261021123027099003|261021133027099003|261021121427099003|261021130227099003|261009223027099003|6133799003|11063799006|4143699003|4133799003;
x-microsoft-antispam-message-info:
 cnF/IjBIm+eYzl+lozNz6haAlsJ+KrXX+8HpPBVCZkTBzZ+Xdw1I/U79Kd3nTrvjADIHBdxIXzrfLObDn6GLwi1CV3Wu5aUeMJbDO4uGvmv/sMNaSNt4bwDw6fEFr+bJRpnApzQMrzUPLQ45isPdD8T9xMZrY6Ttj1eKGe3i/VRiwNSa+C6MsOQlSdUSb2iScfuvGMEnZ7q91rpRAIABZnjGF8G2RRMrZp62Q12cCbVlv+qtzeUnhI6tub6vzRk7Sj4aI2aonVxVuWy4DC6FpP7v9g1m1GL0+LOWtQqAtLTppJHj6cO1oOfEzJ/yqffXZTAW7uyMm0jwkRUUlUDm2m032xlF5MlcRiFDRpXqGhA/RZCvWAk2chMj+LpzuvAY0bckjIL+O84BBpRKV1PaeBqvGe64oWtk+PxfItdkLLKfOGdHZefVYEyWz0eeXRfzGu0YA4ot4GWm7MXV05++diz28GUEL/5LRh3glZb2CzZwKaOAOZgJAL/rqSdzmECCd5LRKw8Jhy2DSuEnJQJcUl8GqJ48y2RDuQFFk7Wb5LfKIGJ2Jns8kc2JrNb6e1ejkHHEQHd9g/De2eoQs2kahMLv2qw6gLCZ1auWkjj+rxq/HmUeEQGtOzCIG037UwocCS0kkbKkIfyCNsSrsS1a9xYZvWockgbIDEcO/BMZzGk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(22082099003)(38070700021)(10067099003)(56012099006)(261026135527099003)(261102123227099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(18002099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021130227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?8C/Jngd2SK1Z45TpKreJ5QLWTNTJQCjftariAbzQSX+Q/5YgksVr/AuUKZ?=
 =?iso-8859-1?Q?wo+2O3DA3YXBydlrCfK3uq7t6uUCkCNLzldGDUfnHQVU945Q407dCSJ/Er?=
 =?iso-8859-1?Q?5aPvEd5IQk+jTlomXbxu+W12GsK+ZzJJC/iJYX3pZQyJ5UcHExniBIDCyB?=
 =?iso-8859-1?Q?qT29qAPlirlyE6jwYP630LleBbhsTHgSGffZ26mEZIjbAQF6jweh3GCRiD?=
 =?iso-8859-1?Q?eCSX1vpKA9/l05igC037UtzcPTSu0xwbfwVZscPT6T31pMDwYbL/sFGxWz?=
 =?iso-8859-1?Q?GqX4krO/qrkP8OusuGJIzoQW/aZxKZi2r7UM1I7RDfUa1sVehXoOm3AlnI?=
 =?iso-8859-1?Q?DfetKkhszGjLdQSN4RafErfJbUBu1ckyPdzDiK9TpHMnI3vTPJmY8vjQXK?=
 =?iso-8859-1?Q?iDbmVCDjQ0PW5endE5PUZW366rpHbSR8tcGuah1Vcp3h+lyZb64FT1+9Ei?=
 =?iso-8859-1?Q?AgAWUFalmCZtF5SiJQ96TjmcYAqO7vDJ2tBniaD1XqijmaQtaOBhwPQWOH?=
 =?iso-8859-1?Q?3lwkDkGw0jFifbakrCXS4TEM1jALYRzYDuAZyXm3OwrZHCslVSJMUoHH+w?=
 =?iso-8859-1?Q?GKDKVTdvUNhiEXJmkNDePeEe5V5DKp11VlhL8v5/RIlwGh0dVUNNjHL26g?=
 =?iso-8859-1?Q?g3hfSJrZpMgB41AdKX0HSVL6RU+JkpRluuNXdQ0pqI9hW3kDeX1g5pE3h+?=
 =?iso-8859-1?Q?ZP63CzkvMegxm9ZcJJO1semAbutKByZCetOTEarADJ4AbzcTgGcyL33T2E?=
 =?iso-8859-1?Q?gULHOHQKLPgQbnH4Tk/BXZqaPGNYPZwWh5qzDhYqJ3m7MdxnaQO1uLT3iC?=
 =?iso-8859-1?Q?7e8HZQuP+jyelPXjcM+new/SnmR/vTAGSNfnckN0oQlTQKR1qltcy+nyUq?=
 =?iso-8859-1?Q?Uo3/8lNUqzBQM0YWU/eptJK0iU92DyS/wT8ZNSzVNwWxYa+lEoTFTFJj2+?=
 =?iso-8859-1?Q?mnrVft9RfhtQPlbXLJbNkyxvrazMyg+4UtLApTR8myZReTAY44UOYoiY2r?=
 =?iso-8859-1?Q?V2icmATMvZr5687eNzfUOX2CxjwE2aJ6o4Kxk5pd4sgxl5UwvtJ0N8ZBSV?=
 =?iso-8859-1?Q?LRXIc5Bqm9iHTOawSxXeteog83Rj6JKksAjOBH4s7Bl/xaI42tEjnGmZNc?=
 =?iso-8859-1?Q?TFl3ez2BzMKwPNiwmXNW55ENVel4VeG31NPON5g80K2qVJhcavMD0cVJzF?=
 =?iso-8859-1?Q?aQ4HymkFpZciEueTz5BU2x4VN5/W+uoEj9ozkJO8+TI+JTooRPPHRHutIo?=
 =?iso-8859-1?Q?Nl5psQdo5k0wuV3pqIbgOIC8SFPIWLmZHd3QlNZnq4c/JHpVPZFhRP5bha?=
 =?iso-8859-1?Q?yJpQ37uXMsYIsSU8WVnMRg4CiDPnZdB6M9HV5Fh5GcLQWmbOOQDWTe1fk4?=
 =?iso-8859-1?Q?PfMN9UGsilN8hYHKV5UHNTBehbEr/EPL7qjxh4nzE16vRD9TF3ZFzz2peK?=
 =?iso-8859-1?Q?2/rungm5VhIyAKqwqBq+frhY+HxIO9FMEMuG73vahVlC8VliTFhP8Tvaxg?=
 =?iso-8859-1?Q?hUYIRdbNjeChGKRLr7aN40PPE7LHJiCqxMQuob5S0tiwYBo4/kq42v/8Cx?=
 =?iso-8859-1?Q?IV577WwSki2U9zZhcDto7hRaXYG3G7lMfpZw4ctajcC7r3J3t16vHPFUXM?=
 =?iso-8859-1?Q?dWF/gVsiV83iYSJGdP6EqRLwHvHeFq9jOVjLJF+1WAt+03L4ZwM44j1oSn?=
 =?iso-8859-1?Q?j0g3dDStyvEtyNbg0Q4h1Y0KGda7BtECqwl72wv1hFiXP+jdHWoP46iHZd?=
 =?iso-8859-1?Q?50it/HZyISSmvLaEJAySv/mp9f2+lGSBe90W2xKObacX5N?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8820.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bdc775a-3c6c-46eb-f7fd-08df59b34603
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:24:21.8501
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ieh157eSHS8OCJiOJ+xSosphi5EKEahbLo+A33uzKmHhDk9rbSBr9j1o8OhJO/KaNHhFHYgOu4XnqUm9mVcGVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB290137

> -----Original Message-----
> From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> Sent: Sunday, December 13, 2026 4:33 PM
> To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Cc: imx@lists.linux.dev; Frank.Li@kernel.org
> Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization an=
d
> calibration race
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to
> consider:
> - [Medium] iio: adc: vf610: vf610_adc_calibration() reads ADC_HS instead
>   of ADC_R0
> - [Low] iio: adc: vf610: commit message misstates prior
>   reinit_completion() call
> --
>=20
> commit 457c8e4844dbd21e0001db247f00114f4d6b71e4
> Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>=20
> iio: adc: vf610: fix completion initialization and calibration race
>=20
> This commit moves init_completion() before devm_request_irq() in
> vf610_adc_probe() and disables the ADC interrupt, reads the status regist=
er,
> calls synchronize_irq(), and reinitializes the completion before starting
> calibration in vf610_adc_calibration().
>=20
> > vf610_adc_probe() requests the interrupt before init_completion(), and
> > vf610_adc_calibration() reinitializes the completion without quiescing
> > the interrupt, so a stale interrupt can complete the calibration wait
> > early.
>=20
> [Severity: Low]
> Is this description of vf610_adc_calibration() accurate?
>=20
> Before this patch, vf610_adc_calibration() did not call reinit_completion=
();
> info->completion was only initialized once in vf610_adc_probe().  The mes=
sage
> also states that pending status is cleared, which reading VF610_REG_ADC_H=
S
> below does not do.
>=20
> > diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
> > index bcbeb482e7142..1249a8ecc1edb 100644
> > --- a/drivers/iio/adc/vf610_adc.c
> > +++ b/drivers/iio/adc/vf610_adc.c
>=20
> [ ... ]
>=20
> > @@ -302,6 +303,16 @@ static void vf610_adc_calibration(struct vf610_adc
> *info)
> >  	if (!info->adc_feature.calibration)
> >  		return;
> >
> > +	/*
> > +	 * Disable the interrupt and clear any pending conversion before
> > +	 * reinitializing the completion, so a stale interrupt cannot
> > +	 * complete the calibration wait early.
> > +	 */
> > +	writel(VF610_ADC_CONV_DISABLE, info->regs + VF610_REG_ADC_HC0);
> > +	readl(info->regs + VF610_REG_ADC_HS);
> > +	synchronize_irq(info->irq);
> > +	reinit_completion(&info->completion);
> > +
> >  	/* enable calibration interrupt */
> >  	hc_cfg =3D VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
> >  	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0);
>=20
> [Severity: Medium]
> Does reading VF610_REG_ADC_HS actually clear a pending conversion
> interrupt?
>=20
> On VF610/i.MX6SX/i.MX6UL, VF610_REG_ADC_HS is a read-only status register=
;
> clearing VF610_ADC_HS_COCO0 requires reading VF610_REG_ADC_R0, as
> vf610_adc_isr() -> vf610_adc_read_data() does.
>=20
> Because the ADC interrupt is level-triggered high, a stale COCO0 flag lef=
t
> latched from before calibration will immediately assert the IRQ when
> VF610_ADC_AIEN is re-enabled in VF610_REG_ADC_HC0, completing
> info->completion before calibration starts.
>=20
> Reading VF610_REG_ADC_R0 instead of VF610_REG_ADC_HS would both clear
> any latched COCO0 flag and flush the VF610_REG_ADC_HC0 write.

Hi Yuanfu,

I prefer to use the V1 patch here:=20
initialize the completion before requesting the IRQ, and leave the calibrat=
ion path unchanged.=20

The QEMU test demonstrates the initialization bug under an injected early I=
RQ, but it does not=20
establish that a real VF610 can raise that IRQ during normal probe.=20
Please make that distinction clear in the commit message.

If a real boot or firmware handoff path can leave the ADC interrupt pending=
, I'd address that in=20
a separate patch.=20

Andy, Jonathan,  what's your opinion?=20

One detail for that follow-up: VFxxx RM =A78.2.7.3 says that :
"A COCOn bit is cleared when the respective ADC_HCn is written or when the =
respective ADC_Rn is read."

Regards
Haibo Chen

>=20
> --
> Sashiko AI
> review =B7 https://eur01.safelinks.protection.outlook.com/?url=3Dhttps%3A=
%2F%2F
> sashiko.dev%2F%23%2Fpatchset%2F20261213-b188-v2-v3-1-
> 1a1887f93b3e%40stu.pku.edu.cn%3Fpart%3D1&data=3D05%7C02%7Chaibo.chen
> %40nxp.com%7Cccfe436f96b749912efa08df58f3cebc%7C686ea1d3bc2b4c6fa92
> cd99c5c301635%7C0%7C0%7C639327476308289657%7CUnknown%7CTWFpbG
> Zsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsI
> kFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3D24VNYI%2BS6Dd
> EOJ0pL%2FKR5%2Bri%2BqRwyAuC%2BMigfG63HVk%3D&reserved=3D0

