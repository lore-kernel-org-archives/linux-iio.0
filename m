Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605767;
	b=K0Uh2FT4kusoygQCuxRHoRGiZR9fTs0v2tD2gwl2gTpaBcdaCU2Crxq4u2TkwE/MUW+H
	 GDpSVsaNndgL4NnSHLiQadaZcThD4J7ouGfmNiab9u7FvcekFLTKL7f77XJEKYWfZyhi4
	 VpCTXIP0p6pe5X//mfnq7AiFgvQUp+df4SAzeh3V+twK7icQ5Uzr/yd77m1HXfEcgVEZv
	 +03RraZHDofWh3UnVnJgJJC8385riM4pc1g6l1LBX0tbBryQLhWbMHbEUJVgfo6Gcb7Us
	 GKtmveCP30CHOMRtbCsV0sP+26SXAy/hn37C8jp3d6qB3Th9126pgNAK664bsMAcXXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605767;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9AG6qPIfW1dtRrgnkGN6FvvG5/h/6UlCJxF4SAuZ+VI=;
	b=c54FEDcphFqdGB/TVNUoQocqsQAWQCaIrIhXwgdxQd57YSvxmLFlcLURq2vD+ygoojrV
	 F/XNAAWfNgM4E3N2VyBITS5qKlNy6ZVpgwCP/9AXG6G0Ha94DMRFXDxZn789uDnjfyne1
	 YETIe/RgHk000YhsAeyLGt9PNxX2wGwTadlpYRzbCYDHXWynDk0aXp67ejVn5gJio+wI/
	 +eAVL2UL4BE9vOPaz9I1rZehZ6EMiuKJ8pL7ISyupAYC5xa7MrxqX+D9OUESL6cyOcdrt
	 avvdEFgJ8ao0tE+jW8pip+RKK7cR00rAybhkwWQzXGawS6RNo0mKOMGM7u/wO1A6rqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tdk.com;
	spf=pass smtp.mailfrom=tdk.com;
	dkim=pass header.d=tdk.com header.i=@tdk.com header.a=rsa-sha256 header.s=selector1 header.b=VmjNtvlW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.178.134
Received: from mx0b-00549402.pphosted.com (mx0b-00549402.pphosted.com [205.220.178.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC65606A32D;
	Fri, 18 Dec 2026 14:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC65606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tdk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tdk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tdk.com header.i=@tdk.com header.a=rsa-sha256 header.s=selector1 header.b=VmjNtvlW
Received: from pps.filterd (m0233779.ppops.net [127.0.0.1])
	by mx0b-00549402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc3rS887271;
	Fri, 18 Dec 2026 14:55:49 GMT
Received: from fr5p281cu006.outbound.protection.outlook.com (mail-germanywestcentralazon11012006.outbound.protection.outlook.com [40.107.149.6])
	by mx0b-00549402.pphosted.com (PPS) with ESMTPS id 4jgymhefmc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 14:55:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHCnE50nbFyS6/v47ii0EpBd3kRv4/l8LsmSVIol9uBurUKCjWhmgPhxr0wzwaaa/6blHTGDFhnKqlnEnE+A+1OP6O9YVYBqjl6U6PEmdDgUfkqQk1xOy1D0n4G8F96apidq89P9Oy714WYCOOUt2mJaYxlbeltZKiaRD0AdjCUch/baC2N9d9fAgpgQIvqvgvcoB5cBlT5MbgCs3x2m9s3Z2g+CAKMDVantVhsYWBQVm3Os3j7MAQn0+7eW1AS9IxmIopAIo8ddYgL03pkyv7ZqNhL08LdCe51egOnttr1GVCZhrYXa7UufWapfIUM9sdRyMHJA6zJu4MJK997gsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9AG6qPIfW1dtRrgnkGN6FvvG5/h/6UlCJxF4SAuZ+VI=;
 b=AD72IQN0GmsV2P6SaB7EPf8JF6KpfMRUD89I3xLQ0QQVUsY8DEaZMgVF9ytzUBUXa0D3+YWk7MSi4Yv1Bd9pHbyo7HwMJpye9OPqxh5gP7suPFY/3NN4u+p3RJ8hp5dWkS6pubTQwegvcj5ZPMAXmI6ZyXWshHQbOGr7e3U7FaJAyA86gvv6FzWMCO25aK10x+LKGVQzZWprszVZZdjqZo0ULa+ABhAI3ZI1FCQNN/lyu1+fSAjdOeUeSoACduOGFGyoiKeHtbvo6iiMm8ta+oevbg7+ts0XigJrqMo2AujSbGcqAeyC8Kx0N5dYhZ25g8AN4UUAK1YM7WvmiTeYGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tdk.com; dmarc=pass action=none header.from=tdk.com; dkim=pass
 header.d=tdk.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tdk.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9AG6qPIfW1dtRrgnkGN6FvvG5/h/6UlCJxF4SAuZ+VI=;
 b=VmjNtvlWq1au7uaEOs77lbWSQq0gy2nyz2yI4nZzv5Fge/QJTKlBNPUlD2wD96LuqcmdQr9euF68bE2QX+8+exgXnuuf3w8JM2hR3DAqt98vNiYvjLQYNvXGnRI3eoTdG1JGDM45a/LqhbulsbnXY7A9+L9g0eSwsdT/1Ri8Glxk3NhRGNztoGvLRtMEYpeOdlNSyq1hLal/I5fa/c5q+nq2tEOzC9ADHgbZQrF8fdy6rSqvZ5OQiJlQK88wWXv50GiaHUd2JN/mKn6UWUdqciHhcvlzDBLyK+bBOaVuMDLXv1yGDSkLMz6bRKaopPG5dgsVhWuwosgUqJHOvAfDfA==
Received: from FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:62::7) by
 BE1P281MB1970.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:31::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.11; Fri, 18 Dec 2026 14:55:40 +0000
Received: from FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM
 ([fe80::5b9c:5d9c:df1d:84af]) by FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM
 ([fe80::5b9c:5d9c:df1d:84af%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 14:55:40 +0000
From: Jean-Baptiste Maneyrol <Jean-Baptiste.Maneyrol@tdk.com>
To: Batu Ada Tutkun <batuadatutkun@gmail.com>,
        Jonathan Cameron
	<jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>,
        =?iso-8859-1?Q?Nuno_S=E1?=
	<nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
Thread-Topic: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
Thread-Index: AQHdjtkaf5ElHQkfnk6xcGVVRHEY8Ldi4VWj
Date: Fri, 18 Dec 2026 14:55:40 +0000
Message-ID:
 <FR2P281MB310319925EB01493D684B770CE5C2@FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM>
References: <20261218101759.13255-1-batuadatutkun@gmail.com>
In-Reply-To: <20261218101759.13255-1-batuadatutkun@gmail.com>
Accept-Language: en-US, fr-FR
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tdk.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FR2P281MB3103:EE_|BE1P281MB1970:EE_
x-ms-office365-filtering-correlation-id: fd349aec-5a64-476c-32e6-08df5d16fb8c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|10070799003|19092799006|366016|23010399003|1800799024|56012099006|261009223027099003|38070700021|22082099003|3613699012|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 SSHNcEwrg0hT+KHHKLoDKNrPaiOustgr0Rbnw23MnkFXuSUJvn2IBFAYKW8hkGm7JjbUTau87+RpgeJFAw9wdNV0i2hlgropTaFH2pLE6SnUj5LGfFaPodeDaxDsS2hpmWTckpHH1L+HinHaE0cfkZmGLsFcz6pGQfNsREDVfxrw9iF7bNyBJ/hSEc1C2UYonbQtEZ3NVgpdzlYX0pw6avwI02IloSwi2rxHA4RcQHR2o+qe8t9nMqm4yGbfUUMiX8yBS1FXFffGa6T2Lo7GivQYVjWW9QRu1iG6C+1RxhkLWfGBKNGXeJFDBti5u2WVjdpGodx1iQbaIsl3v0UgqSzagIkOT3BnD6+id34sd1qJPrbb/e1P2CzxqlbU1ZUCrd1V7bKUW4OcMnr+klXYZLz/urgouDoBLHv9FYXDte0aiuLl8mQBK8q3h8zm2sY8sAEoNyM+txFPGnIUaa2ofbJVqTMoS8qLCaGC/Et7WDjtnALn3qPmmcgK0GipLqTaI1Zio6rqu4rjp8LsQAWEFP7Va3vM4k6lBBlMEZhjA9ahmmSUWI8Kc9t8//dKmq/zc70bndBADBFou1e29/dc3WhFlLeC6CD4250kPzPLYqiBuy3lvqLz3fmAgdaoWCUfUrOEvVaiGM6VIrh28DWmIiR3e/FHbFa3f3GR6LjDB2GDsczMuzBoQzmnrcC1docJe+88cQrRQUZDzgbxbvM8jghA8SNIxsG2+s+A4OKRZPiV1r/HIlMU3TADJNByjuWW
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(19092799006)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(38070700021)(22082099003)(3613699012)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eCzjhndouvxvhhVPPp/ltYb7bfplPsJJ73JSjxHxfnU9tGJtEugk1/7dY/?=
 =?iso-8859-1?Q?35wZ18puwPbnA/IxgHK27p/B7K8MUA9f1jbEsU/gxAm5L0WO2VTdA0BdM3?=
 =?iso-8859-1?Q?MZF+rPB8EWr4djPV2Y4OHAbnZhluseiw3DvtuYJs5PdaQA4aX+MXF8R3X9?=
 =?iso-8859-1?Q?eFGo+yiXBDoX3Jm2khWaKm2RPSfwFjoKREN7LWWqT6qYdzotRnfyc/JHAV?=
 =?iso-8859-1?Q?07QC8xvVCZ0m61R+g3eqhhOrdy4z2/5Dde/rNBiw/x3Is0OJl7mBkOZpwV?=
 =?iso-8859-1?Q?vJNTkIy+pRuJebYA+mhrzANuo3x330W9TPDMNRdh9fPcsGlQSC2DQ2m/Aj?=
 =?iso-8859-1?Q?IPQVvQjUxa+MCnbAPI+P7lQdItN81pIbWIOh+XR5HGPFHBp1ApbWCgWTxT?=
 =?iso-8859-1?Q?p4vh4+ESt3N1ENqYihZiJXM5tBYgvOgzURA7e61ERFQKdM+DF16Bpf7zTM?=
 =?iso-8859-1?Q?QpHITkoCrSA4Fg4eOpn8H+JuqTEuApAU3ItIYe+Bd9ry3OwkPL4eJDSDvp?=
 =?iso-8859-1?Q?P/PWaHKO2fqt+KihfTo8Unz4GF7kxAl8mCGcWH9AE98GkwfRdZY7j7pTVP?=
 =?iso-8859-1?Q?VIzZ0WuW4rzzho8SKm2WlqhkGUULgPmDWs67tZKV0J/mSO0iGi9QBxm3Yl?=
 =?iso-8859-1?Q?4Y42w/h8vGQpEVzG9VsrtU97ZDjw9B89vM5vP/kNzSO4YYEXWXOIe5UD8B?=
 =?iso-8859-1?Q?ozGXCH+DOxGG3OQm3VGOVKPrl1A5SnN2aOw+XlN8AtXWcYv/b5vewd1FCp?=
 =?iso-8859-1?Q?Rt01hCPPmR5Bed06Gc2z79uyzVjoMaEMdxuSDDtLBuxN1ufwU1xUn7DVL/?=
 =?iso-8859-1?Q?oTQ1+r8Jvtz91ycE/vI79knAQyaU75GTrKb94ONCKH8ixuJxJ9kpcML8Mg?=
 =?iso-8859-1?Q?z+MYwmN75AKZkxY7qvhIBDlnokmJQjC/pQzhWYa+rckT9lB+cuRVnXmQwJ?=
 =?iso-8859-1?Q?l8jqix/PiKNokxAHgVAfdGKPaql1Hz2oeWIhkvdnVTQy0U0TFzZU+bnA+Y?=
 =?iso-8859-1?Q?ZHA+h3Ck0Adr9NGU6mEaldz6aQHjUCWu0190qK4hVqOJgkAcnCWsdYJea9?=
 =?iso-8859-1?Q?IBmkAXTVbLaZToMEkqGbmJU8u4C98C2YiDzcxwpQjBZia8Rtw/pvMCfdF8?=
 =?iso-8859-1?Q?ge+j9R8kjtrWJScrnksFy7rOM28ASYzcxZwPWUMyG281jPuWmbbxZUqzYi?=
 =?iso-8859-1?Q?NyxNFUUaDNVLcxiivKtF5Tzed5wq0erju6+h0lHyhzsdKJ6Kit804mssS9?=
 =?iso-8859-1?Q?kimNRZcrHSiEYmf/p55QcKO/KY/9vvA/XiMB+67DEjq9OSyRo/MSQ8zoa/?=
 =?iso-8859-1?Q?FkGU6pZTqp27h/65+V5iSW3YwwIDtK+AasBoCavC7Asj1fgBu5sS5EakLO?=
 =?iso-8859-1?Q?llk6MsvE/6CmraJWcNOdnQQToPCSbhB7qqEpl4DpYyoS1fiJbmvpPSATpn?=
 =?iso-8859-1?Q?10JQtaJeoW/iqrSNgfOaEQrFSxsXdsSeR/0kx17ij6QaeDauu+Uj7KzLP9?=
 =?iso-8859-1?Q?33//C9CPaORsu+YAR2Ut8EPl8qYndMTk09P241tWDmwBkuuV5TkTGbX1UP?=
 =?iso-8859-1?Q?L0r2WQWagGIkzYCgjadbSdEPRCKXuqV7oLVgfIo+Zl7GiNBTCZjO0REabh?=
 =?iso-8859-1?Q?WyFniYQBKiFSLgP26Y0HdMmIRSM9EKLREieteS6VvDLW8QFURt3lC00BTA?=
 =?iso-8859-1?Q?U7nr2BIBgwTi9CwOC5iQ2eAtkCfvofw/Uk5Y1hyaYsXshBBtRZ/rtfw2WO?=
 =?iso-8859-1?Q?0YD3iQsa23wUh0wg95vUQ+fR5VIq2pPr8RDj0v7FgXzIgm9yGONK0CHQMu?=
 =?iso-8859-1?Q?dWdAfEqmb9iI85csBH6fR/J3I+u3RgrU9iKNYoR0U+w6QME4vQlkjM7DRJ?=
 =?iso-8859-1?Q?HD?=
x-ms-exchange-antispam-messagedata-1: EkRLRQLYfXn70A==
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
X-Exchange-RoutingPolicyChecked:
	G+ISZPs0Y6ZeXkvjEDc2OVLxN+RFY+znjcZ02HRmYxGRW2OujUqyVXHcYuSwG44dAOwCN6/wkAhpRPl9S3UuE/JAR+LbXS7/bwcr+MfJ5903BGh6R5qSzqzBUNEq7AtnyNKBnvsM9Z78Sf/O7W9L44tX2EHYeQj7If2tfWihlXALpfMCoF9m9GtrAQ9RduDDjLNS4wmTqRrFJp2WO0+rUvjlkw4/dMWhyqQ7AAybsutZ589DMtD5TEHsdljCDpg1SogqwRP8TOjkGYcY2AwMO0e7NPmeEmtM2XQTGJfXkSdLAqxvkb1qvkIXbddIk/nGi4BDbxsrR8grsk5HCMsb8w==
X-OriginatorOrg: tdk.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FR2P281MB3103.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fd349aec-5a64-476c-32e6-08df5d16fb8c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:55:40.0726
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7e452255-946f-4f17-800a-a0fb6835dc6c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rexLqvcKInfFOQ6gsIBbkA3/5zxFUMaFcE41U9uIW06ZLbodjTvKIEK+eDNWgNiT/Vi+zEVwAnLtjkhcx99Jn5/fW0jKEKpNRb80afHGPso=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BE1P281MB1970
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: i9MUA7BWvlhV5JO5PEFruAEOTIYeqGID
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfX/7535qQg7xO7
 0H3blcdXBZa75wKDanDi0Zp5Ktk+ud8iccNCCIe77wG04wCezvETL1EiVFk7hgWfUw5FKTNrxUJ
 4VAPj4+oejC2p+ykxw9J/97FTCESF8zYeR5FeNoCxTN/bxk7nqDc
X-Proofpoint-GUID: ZvQu_AYhScgVWMOvCNIrSnJ8r_KVstV6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OSBTYWx0ZWRfXxdAeai+/bsTs
 Fv6nUYPvOzdf7qLhLaRKbqoBp8LlJtQ/vsf12gqmqlfQWKtW8DqxPBjsrGr0XX/sP7LPv3Iom35
 wvHr/6QVSPvMoG/cJlqFa5f05X93GWYkaflwqUlPPTYfKLKT1PKC477WhBg4HiY/TSaVjnnZSpj
 Rhit7kBPUAQl7VywnipAh7V1LZqm6ngq7KzHSdrYSVhV+gRRDxSrjDrpL9fyFaHjDEnoZCDmsZC
 jwzePsXnO1stVCQEy/5nv2YGQ+sLm4DwqxG622UCN8AESRXZq3dFj2ZVuYKT/x5FlsoNVvqEu4+
 02AWiTcedWk1+MYJOsUK428YT4waJ8rN30Pp55b8Vwh3Y4avugrLXMkyRGt5/0k+ga3brPAkEKr
 DONNWkW2N6MrC8ncM+4qlOEO56O7jmwt11kH4PwjXUzcxa8AqloPVXF1mSipbQs8ZvZYGoeZKdM
 0le2dk3LBjD1hd+TLeA==
X-Authority-Analysis: v=2.4 cv=S6hMU4sP c=1 sm=1 tr=0 ts=6b254974 cx=c_pps
 a=7AjyV/po3zt6/MkOXpYVgA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=Uwzcpa5oeQwA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W6z64dnQKVPvYeLC5f8l:22 a=NpUDEC63da1vOGE9rZHW:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=In8RU02eAAAA:8 a=CPuM-Dv5Hh2EtPrlleMA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180059

>The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()=0A=
>but does not select IIO_KFIFO_BUF in Kconfig. This results in=0A=
>an undefined reference when IIO_KFIFO_BUF is disabled, or built=0A=
>as a module while the driver is built-in.=0A=
>=0A=
>Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to=0A=
>satisfy the dependency for both I2C and SPI.=0A=
>=0A=
>Fixes: 7f85e42a6c54 ("iio: imu: inv_icm42600: add buffer support in iio de=
vices")=0A=
>Cc: stable@vger.kernel.org=0A=
>Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>=0A=
>---=0A=
>An LLM was used to find the missing select and run the build tests.=0A=
>=0A=
>Build-tested on x86_64, with I2C and SPI, each built-in and as a=0A=
>module. All four builds failed before the fix and pass with it.=0A=
>=0A=
>No runtime or hardware testing was done.=0A=
>=0A=
> drivers/iio/imu/inv_icm42600/Kconfig | 1 +=0A=
> 1 file changed, 1 insertion(+)=0A=
>=0A=
>diff --git a/drivers/iio/imu/inv_icm42600/Kconfig b/drivers/iio/imu/inv_ic=
m42600/Kconfig=0A=
>index f56b0816cc4..c7e4fce939e 100644=0A=
>--- a/drivers/iio/imu/inv_icm42600/Kconfig=0A=
>+++ b/drivers/iio/imu/inv_icm42600/Kconfig=0A=
>@@ -3,6 +3,7 @@=0A=
> config INV_ICM42600=0A=
>        tristate=0A=
>  select IIO_BUFFER=0A=
>+  select IIO_KFIFO_BUF=0A=
>   select IIO_INV_SENSORS_TIMESTAMP=0A=
> =0A=
> config INV_ICM42600_I2C=0A=
>=0A=
>base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112=0A=
>-- =0A=
>2.43.0=0A=
=0A=
Hello Batu,=0A=
=0A=
good catch, thanks.=0A=
=0A=
Acked-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>=0A=
=0A=
Thanks,=0A=
JB=0A=
