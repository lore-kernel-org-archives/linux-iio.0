Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798454085;
	b=nIMmYWN/2uex4zzKXysMIhyewIp+SnBiY0M/ycOl9KyVPQym7oNhRHCuuL9MxlCyxhUM
	 pwo5B05Jv/or89kgEtJGYcAtT04GyPBPY8eg0BVutN4DnOHa9NCUfffwwH95KpG/DSTrL
	 uDEzulg4QejL2sQaiwFUvVvzEAh1oYyGxILn3XZSrH6WIjqlBLBw+9CMIP2O7lrVMZWuV
	 f1Flv31jGscB1jDwB6ot8seEpZDoR9em6IbXOhiDC2R8HbOSGKp8grXcd4ucdcpQmlKdb
	 0SST6qmnJB1knkk9GX2VxP3t0OwHfhsLavdjnY1SPRGfV/KdbxsmRjdaKkh/iAmNWDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454085;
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
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ns6DbmDdetmMpuMHUSGmbVPBBjuoXNQR+SeBd5bWUpw=;
	b=HSZeqK1BsKcEVpvA/rMYU1jMqQCjuM7tKXxj2CJerlFiPhtPyn8RcA9YmtkyKvUbWUOX
	 HLKKNoUE/J7iJhQDqFTb1bcLrAvATadoRjUn6Lu/Xum7nuHNH3i0TLQTLWje3Kri6Wcrk
	 NuvD+96SLH9tCp47r5MqtjUZp833WMCaMfg1rNnwDjUS8YwLmNGvyy0CW+B9I73AfKXnn
	 fI/hDMeJp5PoCuzvU9mmqaDaAEkekYo7djr4/GpRo6RMOaDKhIVuKjoLcfwD5WeVZexGm
	 6BUp5GEjAJ/hXa5ho3BWSIZKN6PujJ+tDH422yWbUz4dckjvRMx9C42AfbSWP6gkrqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jvGYRZJY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QCs++zi9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A726606A31F;
	Mon, 28 Dec 2026 10:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A726606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jvGYRZJY;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QCs++zi9
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p2Td277122;
	Mon, 28 Dec 2026 05:34:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ns6DbmDdetmMpuMHUSGmbVPBBjuoXNQR+SeBd5bWUpw=; b=jvGYRZJ
	YkfWC6zgnoWHPWA63Fiuvs2557iq8iFbkfKlfSVR7FcKvTCdjSsc8zLvTYip/FpP
	dNatMBsmgeHWpA1tJlRCw1Ex5lr60yuRHQh5dD/WQir2IoXVmet5MZjZ7hMCpn8x
	F3/X152Wm9ArGSWcasA3GKxBWlzegSxVqE76GqzrRVsJ4d//oSo1igGg0eFj11gs
	bliut1j5luB6+LLYg79GU08uXhlEN31SJ1maNfINZQy4XhDToWKqckCI8HC+tUhy
	9ftBoKv45/4uZGSTWYp/BNZF2Bn8Af+77JzNSrDowSNrd2AcUE/x25rAVioE1RBQ
	5QsR9E3nyKgRn4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ns6Db
	mDdetmMpuMHUSGmbVPBBjuoXNQR+SeBd5bWUpw=; b=QCs++zi9tKyCOHsJX3LEy
	Sk+yUOTaeisr1m7mGj5W8vUHNc3LuQ40Rwg9RM2LsocbVA0qbdsOECd4CNNjbKip
	LzYh/J2aBlroKixHSnA4PmbWYLwQAMJ9E121PR1n00VAery6SxkVurTa6HjzE1gU
	7/Gvhg5/y2U29vhIuN8ROwuihNgB/6mBjJLOEyn+rDvjGHbn8oWirk6rttiSJ0kF
	Qh8RZwnK7/RnPFQ7UYOrM8ezfqcLjCseruYVwxdMkjkZ6Sw8OKgTX5uh1eCVIh3p
	TPKwfIw+XMcfxWriH0wH+ekVFAOPDuFbfz4mlouWAgNTl3je1YzlUmHBVpX98Bdi
	w==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010035.outbound.protection.outlook.com [52.101.46.35])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jtvsj4me0-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 05:34:28 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZKl5kfexN3eOIIPHf8GtA6agVGfIIBrZiQks0rZwNfMUUUXDnYRbu8OBOlPZanzGOqhk0wyBAd/RjP51GAmr8fqNeHaamrsQMVIoi3RDOdq/+HTi/X16OM8/1pM6SUnOv7ZOt0HiWCnQad0iLYOIFse9fbIrCvq2B9rWoC+aD1OcY52ZfP3Cj5isYDDnYxNp5bJTnhVn25KVKyRLdmgbRsShiDbONnHp0EwSghKk+esP9X3o2gGYLirA7eJ3xaCNv0FwZT/TLM3rJYnVZjeuqkG75DPI6b31M7K8nHwO+j7BIXmMuqtKWENyDo5UCpqjuHokO3NgtQGQiYdjKZX6PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ns6DbmDdetmMpuMHUSGmbVPBBjuoXNQR+SeBd5bWUpw=;
 b=qkYkbWkOUboZWOLEloC/7gRKB1EgoG7wKuL5/bA4fTD3Jo3F7xggmfJpLOUaf1rSWXsh+wcUgtjtjtXQ5fYPHaTz6IEVuQp+Nj8iUd1tg8xHMw3G/z0pe4MeG/NBe3Ogw4U51y2cVQNKYvVG7oTYucLl9eKJvUnqc5Azhm3W5TF3kbSgO+YRPj/FIeBvc65/pZKpwXS6rT8uXJgdqpitdOnjnUSWion3LExVFU+QODowv+Nxl/hmYudX1tBGzR5Skq5yDjvQZcyfrsOYaXj/wPqgbo3gPNYgsQO5Z0fNHW086SgVMUAQ60Bo5BuVURZA/6i4DiiKldqVMUGiwDfI1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from DS2PR03MB8418.namprd03.prod.outlook.com (2603:10b6:8:32c::19)
 by SA1PR03MB7054.namprd03.prod.outlook.com (2603:10b6:806:33e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:34:24 +0000
Received: from DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b]) by DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:34:24 +0000
From: "Tsao, Bruce" <Bruce.Tsao@analog.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: "Hennerich, Michael" <Michael.Hennerich@analog.com>,
        Philipp Zabel
	<p.zabel@pengutronix.de>,
        "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        "Sa,
 Nuno" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        linux <linux@analog.com>
Subject: Re: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Thread-Topic: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Thread-Index: AQHdj91gGguz3lJbSEy783HcYOykGLdl/Z6AgAxKIJ8=
Date: Mon, 28 Dec 2026 10:34:24 +0000
Message-ID:
 <DS2PR03MB8418FACD86BA870006182F1FFB22A@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
	<20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
 <20261220143035.3c3a7291@jic23-hlaptop>
In-Reply-To: <20261220143035.3c3a7291@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR03MB8418:EE_|SA1PR03MB7054:EE_
x-ms-office365-filtering-correlation-id: 3873bc31-9ecf-4087-3830-08df64ce2406
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|261223233116899003|366016|1800799024|22082099003|18002099003|38070700021|10067099003|261026121527099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 oJCfkUc76FCva7STu9zM8yOTvJ99FbIH8loQQ+mloYIGHb1pmiyjhRxZK5BImCkJGpE6hM8c/fgMoDlaZOeank+dPaQF8G0Vxizo2wJPsPQsBdShUKw/FNM2m6SH4ad3aWEAB5OORGo/2JUA2CyRpS4bV2MnTTwTel0HRXu8BvFtcfJwLQflN50WDCM8S9YRYBmxtlkDnzWteGOeRF/TYHsFmf271WkNZvEfeIGJ9wdUNz4hMZIRZ9iuic2vuvMpuzsS3CdtIrjjhjj58nX0ihBYAA7EAZZOEmlU+4ApQmNER1aqLlCf6RIy9O4s30IAK7P+hbLUzaIYNMVITswEBxqXdNvmsxqCS88EmhP5Q8w9FlMZ7u0vphgSh7uKOm2OC+4ABfMnyyBcgqnWzMPjSY08ZEh5gj1EJ9zQJR0mn5iNnhOwN4wEz3iYNqVX77D4ZeOY1kLi14Hyp6VtSbSYObOaJji5XnQOl57eZQdTn5m9ZKQDc7EMlCIp1E3abkFH1rb46uJb/voXktCQJH3vqOzivStzcmFQq65AVaWtvhz//5gIzzkNXceBhGL/lVMngrYh+HrxgbMPRI4QPLYHxOw/cUlocQG87SGVAb/oUCRzTh6RD6mxdEle0Og0pMgjQGNW1f5viOoMereJR2kNzBdJAP7+GS653iR666D0GqJ1SojiY6TBhrwxvRONX881
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR03MB8418.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(261223233116899003)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7QFPNn4XmOIzSBZdEB2U5eKhtlONOy7recqKvrABeaavOIRZAHSs+xSJP4?=
 =?iso-8859-1?Q?Yq3uQZtSfc3D58CyrxN41OjRuUD25FOSsPWZhwkifYvs4rF4OF42HY+gr0?=
 =?iso-8859-1?Q?VHKtU6JoDVsqq7Tokuh+WQD1soGyqnr/XMAZEMVzfdowyvwH/1qTBoU3fM?=
 =?iso-8859-1?Q?8xRzk7qTHa6rmYqkIXSflckSQxkJnIkW2ExMdLOkZatiK17/hMaAE3rR1u?=
 =?iso-8859-1?Q?UXz9BAQBvS6rzPljbgD6qzajwEvh8uBbV0pfES6YuUPV7oIvD6cJGyNSnH?=
 =?iso-8859-1?Q?xh6jNUZDro3aGs/569dB0mDsCDRK/0GHWhP+970XMRdYxBOvCozXIE5vSn?=
 =?iso-8859-1?Q?mp6Bp22Gp1dOr8AhD0wPlxqvodcs3GKgSbyXAfOKDLvDrDlRblUWpKKMmK?=
 =?iso-8859-1?Q?vohPZr3Iu+NkATXmkgkFz/MxsiACtBWBMBpKp6CeGiuCwke/sEhxqfPk72?=
 =?iso-8859-1?Q?AWL4Myr2yilcBJj3mnfOpMB9vi+3q9XB/2Y/CNhgpY0f/MrMjTLjMPsIZ8?=
 =?iso-8859-1?Q?8JtOWb0OfZdFYpYrv7Cvj8BRN/aOuW6bVzH619in2wCr/xWpXXPQaoX9A9?=
 =?iso-8859-1?Q?uCbon8RK5m5Bb1xV3q5N1QH2nzwc54wvf/1JnwVMX3uqhKf74/0gmkYDyv?=
 =?iso-8859-1?Q?oM2Abt9W3s54UDmOj5MLxwC/KOT+Uv+qm9hb0DYHiXgyYwIKCO9a9Wz8LY?=
 =?iso-8859-1?Q?zfPmwb/LJsEBmBD1ZcyersISXa4+1hC9aPffW99TWGcRlrBv3T8bxd9sPv?=
 =?iso-8859-1?Q?bqNpbHfdizbaDW3jZ7gdg9NPW5aA8bUp85nBAf7oXFspwGTqD+srgULfyW?=
 =?iso-8859-1?Q?i6/ttVuVNwlYMwe+z0ZQucx4mVPh2qeL8PDIlng3Twv9s1hQVJCGI7qM0F?=
 =?iso-8859-1?Q?J+Btl3b4FZr1Xvq3eOv9v8/ffLUJS2tbGSZOdy6Aqf9z0vjqx4AOtXeadB?=
 =?iso-8859-1?Q?5bAffqcHLsO8pjMs7Q/fUfOSMZKEei33yJdvEqBkxvsUG5tvVZr3odbRd+?=
 =?iso-8859-1?Q?n+v6VUzwGZUWbFAlN+vEfdN66+8zWvIbflAJ9Ftp0qeBRJTSkWtFur+NFh?=
 =?iso-8859-1?Q?1eqPWWk4N6AZauPsPCifswl4b80ONc7Yl6lMk53mv3Am0JmFW6SrEHTMhd?=
 =?iso-8859-1?Q?MkoHRYHtwoAM0kzzsbX7OE4PgTPPASBzBRxYQ9h65oobIuMyKXhrb8JIPe?=
 =?iso-8859-1?Q?ee24x9xTrSKKJafZn74zsgy9Aj80FcFIpxkFLfnvGbuPd7dwjBrTiCMPru?=
 =?iso-8859-1?Q?1u1rcj1dgsQigUFGpNAvtwvdLi2wC984jz9XnycJiIGCHSo29DFpiZ/QAL?=
 =?iso-8859-1?Q?ZL729SVdJW5Oc++qSh9tMxLj9EiGKy0YvAqGAkbuosCSe274w6/Z6LIQl6?=
 =?iso-8859-1?Q?YSg5CIN2l1xOWLsOwDT1JLamI8R2X9PGF5lKTxD5qtsEjiqeuDMDJSp4wj?=
 =?iso-8859-1?Q?sCVS/z+ybVKmddSQedmkzxG3yWxFPSpmfvT+ZNk9t7EqGBs5gI6+ehWzFs?=
 =?iso-8859-1?Q?ZCAaYoDRSwpE8meHlcyKIWqiTdKYLg0Vkl4YyXa8hB55M6zDmw/IBW6jPw?=
 =?iso-8859-1?Q?NbPI6a609ZqSGRsUlFjmdR/2MQg5zyTDd7OpuHUOAFabBLUbm33wPQx/Iv?=
 =?iso-8859-1?Q?OawI3MrD5tNhNzrTdk4VuOd6HIAKB6kZikOeNs1wkL58juX8lQlKHLsj0E?=
 =?iso-8859-1?Q?hu6Kj6U6PenKDBMyrKii2bG/+kg9lhfMqa8UJmaOR/6P3SN0/MeKK0MpiV?=
 =?iso-8859-1?Q?HJ4wagUjr1bQLu43q7IMdTXx3nPT0OVzbCVC7eo6Rw3YtXQ0hFflX4gil3?=
 =?iso-8859-1?Q?EZ755XoJ3w=3D=3D?=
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
	aoJtKgTAvwnLxmXtKHHmwdwbexuU4yj4MVb/8bkUuXA4tHrF66PgBaQZlhpCAbtoHrCoXOufJHyk8VD2azyghviuco4AAMYI0wGyVsSkTBZctmlnK0FA24e7c7YKd4ZQBIjFMoJUwpJ4tVXegv2PHDm6857rrdSSIHu19ihcH1uUN7xNrzRSI1AeRe1/JGvIVW3kS2wDBbXpdl/ONYLqXFvF9vZ5VmfWxHlQzgxJvqRJQjqNt6J0CMGEgB8sXS/MUJUxPkYXQR0oCkyfg81GhvawpBZizFDEf2aPUPIpoo5rCh2N1w0mQ/4qok2P5fOgdGWvma2fPtub+KrPz+YSHA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR03MB8418.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3873bc31-9ecf-4087-3830-08df64ce2406
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 10:34:24.0218
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bmqts/GlkqWsfcf4TuS2ab6gcGwmFRrjcWhwEvO/STZkX8rq7AmJtqmcnypwTa+eNu4cuLSBY5AtYsR7a7VO/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB7054
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfXwkLSUUeyNoOH
 GAdcGAu744ylNjpzF7wQeVxopE7p0i9f1jI7y9z/Nj6q4cPXqBiUacbUNez5xki0SuFPmru60bT
 s6+jm6UvTARQPSNhmDryhrY31q+jf6dLJJC32AhdGubhhayMavBY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfXxKAiILb6L7ln
 6V4+P4Rd6F3GKHrViXhYy/M+EgCThbg2PxEwSOVkG3/fuy77mOQo3dgpPxATSpDeHorir3CC9SF
 CeyIaBwM1EO6fj9LKacuXT248u4nUDSVdYmDSMjzAIgLzBzV9gdMHZ9S6NL1AoKgEqm3nwYA7zb
 GO/g1Th2AGRkHLF9tNikMQNlFbdoNCrw7N0BVA54GACeIVXeictGpoc1RIcbspTKSWIoGkpgUUZ
 qBnTdjh7VLM0of/+2Ozb56tLfXHUh45DyYlBIB3xiQy1roXjw9Zy+81lIMqprlIUf0PQgrcexhH
 hxANAlNrffXYU8R3x+Js+3x1X+qMnWEVqIRXnf36hz8Ar9hD3i4vJmLQEqL/PSqXGLgDZojrBaX
 t4fxYw0Ty7lET3+L7RIiXoZTxl1a+e/v9jwGHXYGHONeEy28o1uthtOrZqdc6oflDl+hAmuYdGa
 eHS+wDXYDe1n/zYup8A==
X-Proofpoint-GUID: e21XNwEYj0zIGaSm6iMBxtrzJGAomnVG
X-Proofpoint-ORIG-GUID: e21XNwEYj0zIGaSm6iMBxtrzJGAomnVG
X-Authority-Analysis: v=2.4 cv=PPuaavqC c=1 sm=1 tr=0 ts=6b323b34 cx=c_pps
 a=DTw/Ji8TAQQrvHP5vDPzUw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=N--XFCr6TIEc_64PeIT2:22 a=VwQbUJbxAAAA:8 a=3O2MRBdVXJN3WbaShyQA:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 adultscore=0 spamscore=0 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280041

On Sun, 20 Dec 2026 14:30:35 +0000=0A=
Jonathan Cameron <jic23@kernel.org> wrote:=0A=
=0A=
> Andy raised this. Flip to the reset controller approach with fallback to =
software=0A=
> reset.  If it turns out there is a corner case this breaks on the older d=
evice=0A=
> (would probably be a path to getting that hardware wedged so software res=
et isn't enough)=0A=
> then we can strengthen the Kconfig dependencies to ensure we have the res=
et stuff=0A=
> available.=0A=
=0A=
Hi Jonathan, Andy,=0A=
=0A=
I looked at this for v3 and found a case that breaks the older device,=0A=
so I would like to check the direction with you before I send it.=0A=
=0A=
The existing AD5758 code uses the GPIO flag as the line level, not as=0A=
the asserted state. ad5758_reset() does=0A=
=0A=
    gpiod_set_value(st->gpio_reset, 0);=0A=
    usleep_range(100, 1000);=0A=
    gpiod_set_value(st->gpio_reset, 1);=0A=
=0A=
and the binding example has "reset-gpios =3D <&gpio 22 0>;". The RESET=0A=
pin is active low, so a device tree written for this driver has=0A=
GPIO_ACTIVE_HIGH.=0A=
=0A=
If the AD5758 moves to the reset framework, such a device tree goes=0A=
through the reset-gpios fallback in drivers/reset/core.c, which passes=0A=
the flag on unchanged, and reset-gpio.c sets 1 on assert and 0 on=0A=
deassert. With GPIO_ACTIVE_HIGH the assert drives the line high and=0A=
the deassert drives it low, so the chip is left in reset after the=0A=
sequence. The reset calls return 0, and the software reset is not used=0A=
because a reset control was found.=0A=
=0A=
This is from reading the code. I have not run it: my board has a=0A=
vendor 6.6 kernel without the reset-gpios fallback.=0A=
=0A=
I asked about the polarity in the patch 1 thread, and Krzysztof=0A=
answered that the meaning of the existing reset GPIO must not change,=0A=
while the new device should use the true polarity:=0A=
=0A=
https://lore.kernel.org/all/20261228-rich-opalescent-yak-bad6e8@quoll/=0A=
=0A=
So for v3 I plan to:=0A=
=0A=
- leave the AD5758 reset GPIO handling as it is today;=0A=
- use the reset framework for the AD5413 only, with the software reset=0A=
  as fallback, and GPIO_ACTIVE_LOW in the binding example.=0A=
=0A=
Is that acceptable?=0A=
=0A=
Thanks,=0A=
Bruce=
