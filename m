Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623405;
	b=ApKnq0eBf4MAdEeMrwkkgleD3hUj9KSJY3bmnUhXLDKT0W6eD7zAKmMQCritNdKv0bET
	 m+DaQJK48CWRVGXC8C15gFH9hxv4TU8lbfiRO7YVH23k3FHeDqCZP2GpZUTsbb15XXRsq
	 MdeBRcJUGafOuTEKeQAcZ7D4Av4+gPgdPTkyxROXgnPpzUbURHaJfoKu3xWQUYb7d6ZA3
	 chJALkl2+iYjYkS3iM0+Vk3c3CRGLrBvQDwBubcVFYPi3pZDHR9KGXp0l1YuWDQqPopvh
	 /xq4DGY81sG1AsSg4lcgpKZ0Row4bLpVghXBhvx/y6ay60cz+wZ9LhKrcNs/KW6UkyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623405;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2e9ZbLuwv/XIJoQOQ432rvMjzf8oTB9AsLHkvXPnDdI=;
	b=ojKcywdhTpD48rMKxMjwrlDFyyyEdKyOTM7nPzd5SmO4lfbStqdAdMfSRuJJ4vvM2Hi0
	 ZuzdlPHEQw4z47jzMPmKFtgPxh1YAX7Uh4DWFOLWC9xNg3bm/DfQjzJuJNRk69dFznmkI
	 c4AQY0GCuDeSZkRi7A1oNARkaWKY4pMmW2LDahJDx8pHLf+eflFt8gcS6gLJ4/j9SCVAV
	 jdOe+io7i3NKfjmSQQLti4up7p1P4dOAWnWbtaJA01pTxmWvDBFyg+Rtct/ok9wkh4D9L
	 /I9OYk0gnk/l4U49u6EGV0LGDAWe3f2WcbXYdbn/DsymsmujoJAIm6D2XNWv2EZDTPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Svrun2Ff;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Tt2rLzhz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32986606A31F;
	Wed, 30 Dec 2026 09:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32986606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Svrun2Ff;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Tt2rLzhz
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6Y8582608845;
	Wed, 30 Dec 2026 04:36:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=2e9ZbLuwv/XIJoQOQ432rvMjzf8oTB9AsLHkvXPnDdI=; b=Svrun2F
	fXmtfruFe6QA5vWF3G1ZDgITmgkWzmuM0iv6gTxJb+It0hB8Z0SHG/MTSceP/VJb
	cgE08hOJCwGDAOPsqfdey9tHAvZb71aEfZfS49ZuOjMVjEEbQ1a2zscjSaZ+tJ2T
	26e6F+BHx2asaHKHytjW7kOxleYWQFf1uIu9C6bGtMNH4/TmEJtxPDI33JDVPOU3
	eQmSEkVT9ivIAQpm0pjOrJoclSjD7IcO4fMiIDAjp+RYpBjDCX0PBDvxO9A65s4I
	3AUAkJmxJTzV+WVGxEzENK+vpq4QSaavX8gHTtyQsMwZ4lDQmhPAvCElecpGja2e
	NkdobmSQESSCGGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=2e9Zb
	Luwv/XIJoQOQ432rvMjzf8oTB9AsLHkvXPnDdI=; b=Tt2rLzhzzp/136ZG4PIca
	nqUMzeyl4m0vdi5VmFWnqv7VuqiI6nBioUWxcyVzAnZ8EM9sYQjx7Rjc+6t63tyz
	ji0n3gLHyjQHOqegVEtuMuFqvF6WtIV3xXYkEfPoeSVQoQTaMprFwabH3TL8xXeW
	hvUD75kGNlkN+axO2Q+aT1fRDlnROZumgNzNdSmgUOXw5DX0Wp8NIakOd8IYwGey
	sYY/KkZZB63JGs3glB6JYPxyfh0KgMhtQKEmctkFjhOemC9Xwi+Rd9jTlqHR9cSV
	55qPllJMY/Xp1C8HYKGwXdtrs/dV/mc8Imvrd2Y1MRaj/Rj5HSGygs++dB0ZzBMH
	w==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012045.outbound.protection.outlook.com [40.107.209.45])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jvn80a7r6-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 04:36:24 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MCN+Ze9ffcp/pSOgAP5DxbOq/vuQmJiWQ7+mtgAmWY+kzdyNkOymca7jIdgCxVZgJpMqkq3UxS2A6UtoHj1/NKSM4CiuPCyNsH8FJ5wRAGhDskzT7V2vFktmrAHuQITh1p5DM3yCqx8O0c4+81X6vAb8iflxsBvGXkF77t85uHGu48QvS+uY/G7ZrPJhLEU4WHfvGHUM3lx7th6Nh94U959rhfkgRhMt9qbOl/2UMX2enUGlgOHIpqhupe7msgBZUJ959oqJgdDKNXrPZ0Z/Vrrtv625PZFrdgann1u2JESphCVJZrYUZmODjX6F/C/fkm05cB0fokCl/YAK9DSLpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2e9ZbLuwv/XIJoQOQ432rvMjzf8oTB9AsLHkvXPnDdI=;
 b=oPWGPvVk/WDGOYO+ALNfIlxlEtF8nIYAzkZUuu09ad4WvihtmVIM8JKqBbTYfBz8i9IlB83CRl3jaSLToY5CEV39afT+gW+fOP9t+wolPUKS8/XBrVI9BJESD/wiQ2++1GduUK/6ZI6pdSwcYwMlMZ6gawv/HTXegOtgehgLx689LOyArGtLe4VLda6VuvPUXNKJrWnTrYkfs8oyxuF0HDpzpjLM9ckFxbtak5d2KiUJ3pHuwKFgnZDpLoyS/9ewxpE3pB098RTsHEnyxC3Xch21AN/veJiXJpwAAm7wAOsDSedDhFWejXztJe30MH6fyUAn8Zw68iDCPgQA1011PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from DS2PR03MB8418.namprd03.prod.outlook.com (2603:10b6:8:32c::19)
 by CH4PR03MB124634.namprd03.prod.outlook.com (2603:10b6:610:50f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 09:36:20 +0000
Received: from DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b]) by DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b%3]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 09:36:19 +0000
From: "Tsao, Bruce" <Bruce.Tsao@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
CC: Jonathan Cameron <jic23@kernel.org>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
        David Lechner
	<dlechner@baylibre.com>,
        "Sa, Nuno" <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        linux
	<linux@analog.com>, "Tsao, Bruce" <Bruce.Tsao@analog.com>
Subject: Re: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Thread-Topic: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Thread-Index: AQHdj91f8EcD7YNkDU+QjG+8afO2+LdlvLKAgAfZBsqABmaeAIABZaF+
Date: Wed, 30 Dec 2026 09:36:19 +0000
Message-ID:
 <DS2PR03MB8418439428831A601FF9806FFB20A@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
 <ayewFRGLFZkoKcdq@ashevche-desk.local>
 <DS2PR03MB8418A9A20ADE5F36464DDDDBFB25A@DS2PR03MB8418.namprd03.prod.outlook.com>
 <azOj8u9aw9cu1GUP@ashevche-desk.local>
In-Reply-To: <azOj8u9aw9cu1GUP@ashevche-desk.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR03MB8418:EE_|CH4PR03MB124634:EE_
x-ms-office365-filtering-correlation-id: 489fdeef-656d-4c4d-5cea-08df66585c1f
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 T4abnFXBHHxM3oOlAYr3GU0s3nml36QwOlJ4it4YOL8YCEVlR8u7aV14iUP/0gs3wpFy5aP7VON5dXdFkPFGToTj9q4nFTMrmbOigroTvn15zF+Gix2UhzbVDsvIV3qKfuz3KTgRkkUJ9uQ3u8st9DWbn7lSAMtfW1cxN1E2Aqu8P+Yekc3cIoaLOi1oRkd15yd2WBaUIR1OC0B0xygmp+hXaruAI5Oqfm61wa73t5UugJGa64JDsTcp7l5ZW7g09HrHGg22ERo/euFN65jIY1jz/S1RzotAFTfTJXyYDGAz5g6RYFOjUv4TbJIjiEe8/eo3j/1aG3b9GuTUQODlSsQcySS1ewGJBNUqH/TIDanXPX+3PJ0CLitdBEul9sZ31Z9Vc0/FsJMZeh4wVunALXmGyVuWVfmzWUVoeZo2jXXCq2Xi51sf+12woX7LM+ZrcqOoy7w1ypxNFg3G+XxB6XgE0fInjxpl8bYRDHJFtT1Nbk0RJG2nyMsocomci9pRH/aahV0CREBjQ4PvHYfIu3udyAXFmvqmcu8Q7H4GaSKi9kI+SsBWCEbr/W8PiNPmSmWHzERXqePiJMg094c+waxz+E64RpOARm8/9/6jSQfOZiq8GD5Xwmhu6DNXz9CToMYVyxetN5hQQQS0sIVKIjCMIBpAWcG6gqAV5CYWJfitKwftXjRWFdSIN4CHx614bPcv6ZfPViujM4yeSiwZGoaorssgeQZtvH5pxSMrSvY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR03MB8418.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?0pYLTtmBnVmXjGHtrkzG0Y0Lg7MzFnpmWj+Fdyfi8g22zgI5ztxKGix73a?=
 =?iso-8859-1?Q?rz8eqrbvznNVqtz62G801ToNwPhSBeht5MTb/OvaZhZJ5I97RQZCYCGmig?=
 =?iso-8859-1?Q?56Y/Y8FHmStKCE6vNUkjPHePxApcsEY5CNDe0qPZbmQDAo+oTWfTLclG4y?=
 =?iso-8859-1?Q?HZF4IsSOyFH+t/O2yJzhaucUaM3oS5kRI+cm0XOWM67EFGrEy3qtV3rxfi?=
 =?iso-8859-1?Q?rcpXZFFFKMifOyGZ8nKMrgPDJIfVRu9ptbuU77WdlX2E674/bzxtwzIMKx?=
 =?iso-8859-1?Q?tlpNB+53XtZLx45RxtwsmnLXH9VrvlPV9Ihdu1EsBNdxy/4IXBdODNfbPf?=
 =?iso-8859-1?Q?sPn0Pghx5upu4kPqUl0yiObpdTHVHZNUAIHQAOoUdsfghPE+EqKU0QiYSx?=
 =?iso-8859-1?Q?GzPk9r9XN5nQF1UnXhuDoLHtdh7J8K+o3ZvOmcezR7MJW/bHG0XvAzlxRz?=
 =?iso-8859-1?Q?RO0cPi2HIwSuIf7oSiMoUgOTWmEQIIaB0QettJFwm/2AuUvYqVk73SfG6O?=
 =?iso-8859-1?Q?l51jwKrHGxVXRsXi7wfzN7si51EklXoArDBOjqswtieVbSMjjLFlb9UQcf?=
 =?iso-8859-1?Q?kihvaTkOno0bTxqwXZSJlxaMzUvVgLvkz1yAC23rZLJTrGTUBWV4bfoPNF?=
 =?iso-8859-1?Q?JzAQNULoIWnChd7khbkdwevbyFe3GJyD/WECIBMp+cfy1aqAOlDQEoT6bv?=
 =?iso-8859-1?Q?unpnPBw8wz7KrGxVcEDt8YCLJ9Ws+Gz1V/LmNQSM8V7mgAGEIVK6eVFfp7?=
 =?iso-8859-1?Q?J11MvReKU2o7bu4gPgoXrkMe88qN21saE+rco+7eAisI3UHOc/zouyf2vc?=
 =?iso-8859-1?Q?mtnT5Dg5Ow3OzYb5xoaVQ7qewzUB1ZVrWSPsII99X7HU+IyI508L/9Axuy?=
 =?iso-8859-1?Q?2QEkT9IBherR7mGzt6rlmg10bLbox4bzp5/b0eisdW7xZdRYBqNAiIFuXG?=
 =?iso-8859-1?Q?BHHYn9X0+zGzf1SCVzONCEM710E91Exgcjo4qufZOmyPBncNd1QtVU+Qzm?=
 =?iso-8859-1?Q?ffnXXHHHpfERogcgZaiMy3A0kpV0VrQORdoOgZAVKANruoxv2zngxK3T8S?=
 =?iso-8859-1?Q?tgrSYGPmSpi6EUnzXXdTMht8cOM1MvXPP9ppQHu44FShoDlI4hogQiPNYt?=
 =?iso-8859-1?Q?C5KXoEptxo0iecl1c7IBzk+i65z2v2I0Xh/vQpIDBodAZyBC0hgL4f3gKP?=
 =?iso-8859-1?Q?PiKJbBIZGRQpR1pEpKhOmex/88npV0ryrh86Mw7OTwP5cWhYKF7nK9uLQ4?=
 =?iso-8859-1?Q?Hzly5Ks1XmT132ZB46c9tx/7t4eLe541qzLhR9TGvd/DHhBcRRimICBvM6?=
 =?iso-8859-1?Q?wN2wOaAkgil6bMgLZ1e2Ft47L85iW9Ahof/MTXjaMwQIrYvHWG8/5V/GS3?=
 =?iso-8859-1?Q?JmWmKvgzHNODk1viDiZadk9pwvK4hMnlut2y3Oy4uWCEWe+zMT4DqdHIIG?=
 =?iso-8859-1?Q?EUsB2N1w7RP9cj409aBUFL4kclwkwS8RZFuf9NFU88nPSvnFCXrKHtugbi?=
 =?iso-8859-1?Q?Xfj+c02Bfzu9e9zwM2NDEyAZRGpQQmpNySekQejDXXHjkGwx9PpETFl47y?=
 =?iso-8859-1?Q?SsKZjoLuewggMX4qtDr77+bJ9Zy7Ebynpn8IYKrbkXtA57hVwYg0Q5wJRD?=
 =?iso-8859-1?Q?8U047AeaNzQ76W3+x8Gry9Bn7BYMSv1giqxvNQkoIVBeQ9yuq/SOt3yJle?=
 =?iso-8859-1?Q?D/7eQrcipQDPudeOIE2zSjX0MWvVlidNmPDoZnbxzNfiRJCL9WtFYxrPsy?=
 =?iso-8859-1?Q?HQfsbNpAd32urc14xTH9yg+v+BNgslofwp8sOjRwtL4AcNLRtuWYKqNeyO?=
 =?iso-8859-1?Q?uGJ397Mb/A=3D=3D?=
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
	YA/R6a4YzutmYK5FteQ5fzPhTbgxrgcim8JcmviyyHBwGY/2Mni2M0xBuYmbjIW10x3BgtyIpsOWoviZnCInPaJcwrOUeHItQPDzJeRGJjP/5tBRg/RA1J8kBTsAqscR8Nj4NniD341II0CZfT7vDPqm/DKAAQU5B8W7Tk1hTq3ISfuOh55IsaHxMvxQwbnJ9FkymHG2bQuK9JLNnQtF/E4Zl1Wu929r8yISn0nfH3IMzDg7zAJUuvXP6pcmDkuVuNZYWA7n62zZTbPI+A5OhGwTaVNgwJqlwY52T0UuNYXCdCyv0jxSny1nQ4xhhU6OgvkrwPHta7/S1iDzCViiZg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR03MB8418.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 489fdeef-656d-4c4d-5cea-08df66585c1f
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 09:36:19.8043
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P977f4NMJr1dxyh+w++qBfjEKf/FIFrfh4t/8sea/ynXE3aPScktgrpZKi+lLzWpcOu25GdazLql1yK3XATOQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR03MB124634
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX/rV5u9CCtM/L
 W9Mtiu++uqXBVK5wYYh986tKS18Lw/jSW50EW35VsyqeYusVx8nXPtQ+URzjgf6Sk83YdOZ6UP1
 B1le0MJnzYG4ClPo1CdiynHzyr/Dn9cgpLYZVJhZs5fU2v7Ndn3U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX6nwlNdfd6fPK
 0+PaE/0giBZsMkaz2vkBoUZdMElC2yyitDyJNnALfx1v2pJuYDvd2g5TUqrMAYMD6KLFubkM4UQ
 poSZEq9EhIu2irLjGjpxImRYEjOftjIaBSYH1wFPFBwiyuPf6sJN/go4CkGl7xUrNTci74r+7J+
 wKdGmAT/s6QPqrifGpNBudOb2ak/QoM/Y/Bpvk8ip15R7WntAqB+0xFUHP72e57me7K5jJuNzbf
 qF5kKHFmzrhIw/93R3ALwOs31gBP7mboHHn2OBvrh/cQ4apcSPh9m2Okay3K39+v8L+Dq/56JcT
 6CDCAg6gkZRMHnzdVa+Vz66b1RbehZFe4jBl4paZe2sDhUn/Vmm9d2mrcoybm4lYmpy7GzJxTBT
 NVqPYT/q/JwlHPcaMKg4TNOClMXW4qdeiE4t9obaWsUh5giZJiHAVBbzlCmiLm4fpZFqNDw/+bP
 iJRcHqlYd2TLbmYTsvw==
X-Proofpoint-GUID: coIxQRDojhWSBmxh9KMAQy4UYKsUDbkO
X-Authority-Analysis: v=2.4 cv=PrgG/AM3 c=1 sm=1 tr=0 ts=6b34d098 cx=c_pps
 a=7zLNS0vNT/Ole769MsF7+w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=ugNRTJOwpmtT476g4l8T:22 a=sXzKGqaI86ESu2nnI1MA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: coIxQRDojhWSBmxh9KMAQy4UYKsUDbkO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 spamscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300036

On Tue, Dec 29, 2026 at 02:13:38PM +0200, Andy Shevchenko wrote:=0A=
> Hmm... Indeed, the needs_crc is incorrect in this case. Perhaps better na=
me=0A=
> would be has_crc and use negative conditional as you started with.=0A=
=0A=
Hi Andy,=0A=
=0A=
Thanks. I will rename the flag to has_crc in v3 and keep=0A=
=0A=
        if (!st->chip->has_crc) {=0A=
                ret =3D ad5758_crc_disable(st);=0A=
=0A=
Best regards,=0A=
Bruce=
