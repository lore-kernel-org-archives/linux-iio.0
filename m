Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257384;
	b=F02pexfSAmy5y9kqamjGpCtjmXr3Ynx61vc6ZYdPrG+LjD6rMJ5RRhio1LhwjT6F3Gwd
	 5KCN3YhntmcIXdD7fJM8o41Ajd4COdp72Vbxiq/Ywk/7rwra2si8+wmOAfyLC9ne45Ncr
	 68aKbKcDlO1d+C982Jp+8EncZ3i2RocTapLDM2NBqjh7Yrhb1e9b4Tyy5yHEbAo3ieYZn
	 xkXjH2B6dmHUMAWZOj0EjWJXS5x24oUewICaQhqi8ndvhXycd0fcDBqRgYaSzfOP1NDVZ
	 9vN2rAahDBciGgcHe6vPilUd7Hnna7p3XL+OM46aWz3pZR5be/jiLflsYotvdlEG4sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1VA0RGF16jJilDc5Jy9CKAFiNCJ820k+UjiadAay+Zg=;
	b=z3p/a2Qd11EdKP3VXfLzSYFAFdP3T4bOUdr9z0nNqES6JqJHjv+SzmLvFFb900hSCiAe
	 e8eL/dciTDy5ABXq4sbTKJ0jmoWT/Wkz8YHB5CghpSUEniWZbblLHRGKc3bizvPP4+u7f
	 TEBhWnm5vWsIYk4plpqlK1ZypGW2bLjGEgUI/QGhPOxEdM3Zfyue5V2mF+3UFcVRG83Gc
	 GBCwZaEOHLWT2SMe/0iKzjdidv/JCLBkBRolqsnu6xR4asHVoNOOV/2rVqiCMICVhk6i2
	 pfwT1gYsFcmfGLYQ1KksfuagSudGo/E8Pu5BcULC+oYfDEIGX0FOgczoBu26aPSxtfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=tzRxN+tl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.62
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012062.outbound.protection.outlook.com [40.107.209.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D8A606A31D;
	Mon, 14 Dec 2026 14:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=tzRxN+tl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qbHpHxKal4JAGiyQRL9hGhdTeM1o2G7g9AxGJwD5pOFpLqlfdclg7M/KzxtuDbSZQXx9/pk/K7+QT62ckOtoTeGgHThqx1HQQQMJKnf0ZttUSBz0fiIMr42+riCqNfCZFwL1slHqF8Kelnh93S5Lf6DA18wBAJEHKLqo7HjzFMOpd+6n0EPXZGj16zI2uGasO7k4mo36KCG8yh2CjZx4/pHzI9gUFtbLKcm1H+WlkRbQtUmT3PhBrz5fD5A1NtRniS2M4uc6ixKhJfyGtXTt47Q/snOW9B+9NtCrqAsUhk23eIZ0enwxD4jRRjcfzO9dBQCM+cIqBXe6mwYHwLI5yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1VA0RGF16jJilDc5Jy9CKAFiNCJ820k+UjiadAay+Zg=;
 b=k1h+YwIKWEJtUUspknn+aFcjwlwT/BFcyR71XoutIa0q4q/9wE/81/MBnVXIVLMLj5bkyTUATUgsDwFoeYJW97h0XR2ZlKWR0yZNPH5FR6rmeme6/U9v/yI+vJIt78fvqIXOvQjoPhE2rwc30FjO6z2AzV7hQ7I8/c0uOSQaHbxE+dteLtrbK5bDmyO8xYFYg60H1iVd8AjSo8oQvKE1Q5Lyp6DFyf2X/oeyWWsRHda0is3sSyrG2nscrP53mwTCGhJ1E30lZUYZnby/p2Rl2gdOVquGFnRNoFP+xuVrM5SAy2ifykcP+EwYOhuKpW8oWdXXbOrLaYNvvIaK7S1ROQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VA0RGF16jJilDc5Jy9CKAFiNCJ820k+UjiadAay+Zg=;
 b=tzRxN+tlWAdh78nzREUwarlktyMy7p2slj6H5vEBLdDwjLm31EKRiq6Jr2So5UdN2k6InkhFR7iew/dvvKzY0tIvX/vI9OECA+7F9p2PMK5P4JOTNsGyaS2xrNkZjAtBwmo84vZTOBUWU+EAptxQYRIMPHlTpA1W/KhqiDBNFeRVaB9JNXCPBbjzPfhbfHwJXjXdXWW7c9P+wVCi9dCwdwFBfeDs6qA5KUgcd2LU+Cd0B5hwMKcNzyR8/mOzVXDqdS9fQ9n6AhyudgN4Op1jO2SkEKRYVmadq/7REWhF9FtsWqaQD/S77H1eRbkF9M5E+IS3V9NDvvzfOYy0f0erlQ==
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16) by SJ0PR11MB4861.namprd11.prod.outlook.com
 (2603:10b6:a03:2ac::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:09:39 +0000
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52]) by IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:09:39 +0000
From: <Ariana.Lazar@microchip.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <linux@roeck-us.net>,
	<linux-hwmon@vger.kernel.org>, <nuno.sa@analog.com>,
	<linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>, <robh@kernel.org>,
	<linux-kernel@vger.kernel.org>, <andy@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <neil.armstrong@linaro.org>,
	<Marius.Cristea@microchip.com>
Subject: Re: [PATCH v6 4/4] iio: adc: add support for PAC1711
Thread-Topic: [PATCH v6 4/4] iio: adc: add support for PAC1711
Thread-Index: AQHdiLOmdVvgwxnB7k+Ew8Ih6ug6vrdbY+cAgAE0JIA=
Date: Mon, 14 Dec 2026 14:09:38 +0000
Message-ID: <c52355740e7a0450f94ed54d25f9afeaa4bcd49d.camel@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
	 <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
	 <20261213194632.50c06b92@jic23-hlaptop>
In-Reply-To: <20261213194632.50c06b92@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR11MB787425:EE_|SJ0PR11MB4861:EE_
x-ms-office365-filtering-correlation-id: 2a45e0d8-cab2-4741-8b8b-08df59ebe456
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|7416014|1800799024|56012099006|11063799006|4143699003|38070700021|22082099003|18002099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 WgMn0Mb4NoZefQ25nZhrJJ3svrNYEDm3VSBY7dgsiRvPILqoK/asAx0Ns615ZPTtRvUfwnafHdSDmGZsqOVRoLo6KxKZjEQOiEDEUUOeKpHjSWI/tPa2RyzCEtjAhYRhAyqq1Qf2xxDuci3MR6ulCs7oBfsXgGdX9W+fsDHnAhG35EBADorIDV5BJ83LVpO9rp6kyCGl7tS8uCtHazhh4rDpj3QXxWtDQS07m2+3c19abYSfbabg0qoe2FRroBWx/o5DaIfkR7yJH4ouNuBiFmRpI4fxdBWsRFUHrHPXCXZY06OFYLtgis+2jbSKE/ohBBESs8cRhrcEs1VJa3lVgBJQpN5p1wqNSpEElMjvnmqVpThYv+56ZswtqzN+uoMfP5hBsbqM/+Zp5jsKg3e4xyils+docQnR3UT09HC9XEwAHSvUCKHV1KmThdoXwDwmJs5IAwXp1EgMRpGoI+XR+4AyFjcSw2jtdKH4GRATx9ekxV0+8up3gVmKPr3iqXA6vIxjrkn1GqKkQN2NjzN/A/1uP9FO3v7MrD0spNu5bSbz7+4e5iv4pD+PpBG0v7AwfdnkPOlGnUjFp0/8Kl/Y+qDc2DMF23SA+bzlUB/JTBX39v5OnCma8c8la+mz1xXHBoYbfTiiA1UcutHL+l/SigWoDWhuaozgMzkvB9Ef6PU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB787425.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c3k5akxqeE5zQldCQ0pDRG9qQm9WRkVHSGlhR2NZeTRiZXlMYzJ3czdOb05z?=
 =?utf-8?B?UVdUa1k0WGVrNXh5c1ZrUkROcGRkdnVzTnloSjREODhpUkNBcisyakhqd2Vm?=
 =?utf-8?B?c1l6UmJYK3FpVUd0SERiMXJMRHF3NHE5ODFLT1ZMdllVQWxCV056TzQ0MjZz?=
 =?utf-8?B?OEs1NlZSVk1RZklBaE00QlN0dExVYzlFMkdpUHpEYnRiT3Z4MkhSeVhnakl6?=
 =?utf-8?B?cUxuWGRxTlRrbmxiYW44WittTzJ3SmVQWjRIckQvMThhVURnYzcxNGhkL1pB?=
 =?utf-8?B?b1JvTVEyTjNTRkkvdVRQQnI3emNQWE4wNEVXY01ZSHlSbTRQZWh1UEw4V0Vj?=
 =?utf-8?B?VkxJaG41U2w4NTh4Zm0raFNOeXNoNDFESXdpMUZjMlJrb3dBdTRqU2tiaXNB?=
 =?utf-8?B?R3FtdVpRUDNkNFQ3aHd5M1ROeVhlSnJxMlVoNlJUY1k3eUlkeEtjVU56dnZW?=
 =?utf-8?B?dGhHeXdsMDVHQ3hmZzh6d05zZWoxT0FuWHYxWTRqRDRBMHdmd0piR0RQcnBp?=
 =?utf-8?B?UHJYeFF6T3ZqL3ZVSDJBaDZYRm4rMlhyMWtmOUZYd1JaVDRWTGdJelBxRTQx?=
 =?utf-8?B?WjJ0eWdaVnFyaXNKbzVmbFhxMGYrbzM5YldiaXhiampVaW5CQ0JkWkpjVXB3?=
 =?utf-8?B?MDV1U1R3ZDZnbmViMkJ1Y2lvZjJOMGtIcnFyRW9NeG10ZW16WGV5cGdXRE44?=
 =?utf-8?B?NEREU0cyREpaSkFmRWNZL0tGaXpHdXdDSnFGdTNsNFR6RkMveDFibCtmeStH?=
 =?utf-8?B?T00wMjNLeXU4S3YrdmhCVjV2OU9pRHV5NE4wV3JpRForR0I3V2xEMUFsOWtx?=
 =?utf-8?B?Yk1ONGdpZ2M2clpFY0tiejhwWHVyNHBkYmw3SHhSa1ljb2FEb1E5cG9iRVJB?=
 =?utf-8?B?TEp2d21BTzdkTFZtYTkwZXROMnNKcktWMEJsRnFGbFlCU2w0anZpYlZCWWxS?=
 =?utf-8?B?RTZZd21PTEhWa2JMTUZoVVh3Q1hyR2VGTVV6U1psQTBTWXBnMHB5RzVRZWNS?=
 =?utf-8?B?a240MkYyd2JxRTNqSUN1WitVVGZRUWZkanJjbnNKbXdzNjlXSG0va1NKMHFl?=
 =?utf-8?B?UXZYQm8rK3FCTDBWdTlWSUltbXo2LzFVWDZZMlJvZGdVRDd6dHNXelpJcUU1?=
 =?utf-8?B?VG9KWTNTMlNBL1hZYnhyVkE2eEZEc3A1U3BsT2tyYUdEdjRsTnAzajd2eURW?=
 =?utf-8?B?NWlzd21sR3duQWl3dXJrTnNoTVV2TnVxdHpQOVdkYkkvWkJibmorREVWNTlX?=
 =?utf-8?B?a3pESmZRV3hHY21LWERqeSt0MzJzM0trRDRGMWtNcitta2xOaEQ0MDJvU3Er?=
 =?utf-8?B?UHNXTnpuc01GQ29MZC9vblpiZTV1Nzc5SlpKN0JnaHk4SXlueGVHYXF2bGdY?=
 =?utf-8?B?V2diekdQZWx2NmJpNElNM0tjaUN3N1gycGZ2eENNUHQ2Z1YrVzd0L3doQ1Fx?=
 =?utf-8?B?SzhLWk42MmNuZi9rWm5tVHlJSFN2dWZyZFowZGxqM1U0RWFTdmQ5M1dBbUxX?=
 =?utf-8?B?V0c2WlowNFhnOTE5M1FmTlR0M2RWcTJGbEVWUHg3MnBKY1kwc3F4RDRIRCtC?=
 =?utf-8?B?ODdaeDBYU1lyQ0lhaForVDExQzd0NGdranREUHdVcWtrVXhQMnM0bUNIamhD?=
 =?utf-8?B?WmlQK1FSN3lidXRaWVZUNjdIMnRNRUpkY3hxREhoNDhSTk14MGFvUTl6cXRx?=
 =?utf-8?B?TVAyemxCS3k1WGE5QjV5YnNscFRDdmdwc0t5VmIzcW5nWU1TdE9jazZYR3k2?=
 =?utf-8?B?bGV1emxzenZ4N3lweFM4dkt5RFhjRCtzSllVWFJWWkx0ajdmclFTUXY0aGpk?=
 =?utf-8?B?a210YXA0SEFKaXE1Q2xNYnFIcFg5dHhrRGhuVTdMUmJCRWxLL1k1NVBBcFk2?=
 =?utf-8?B?RllpVHlpRlA1TnQyRWQ2YmU3b3RaUW1oZWEvdU91T0pPWWFnQlQvQ3F3TkFz?=
 =?utf-8?B?KzlNd0lzMWVLMThxYzhUaXV5cDhFZUlualdIeGREejVtdzRhd2pIVXFSeWtu?=
 =?utf-8?B?bUpUcWI3c21yT0UyRllVZnVzenAvYW5DTXFOUFErMG4zUVBrQWhpS2J4cXhq?=
 =?utf-8?B?Q0JmOFkwUXNCTEJtd3dMTURLZ2h5a3dSaFlpalgvaUtnR2k5ZENkS3BnRWNv?=
 =?utf-8?B?VnN1R0FQL3l0QXo0eG1aT1Iwd3hvekY5TWRoYnpQRlB2RytlYURUY2RmVXl0?=
 =?utf-8?B?TFFMQUQ4ZTAxQVloYXdkZTBCUVN6UXVoeGZMVnNkdmpMWjR0K2RlcVdlSzl6?=
 =?utf-8?B?bmRMQmVBRkkrb3FhNFNWUmpIcEptbmdpS2dxRi9WbGdVanhIeVBZaWZlaVFw?=
 =?utf-8?B?RHhqYXczbVZlc2M5YWtSVXBZY3U2d2RFZUswVUFHVVlKbnZZL0ErTFUyNjFM?=
 =?utf-8?Q?1FSkP8Q/fqzqXBbo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <65FA876B7096D245979249727D91F054@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB787425.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a45e0d8-cab2-4741-8b8b-08df59ebe456
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:09:38.9517
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g5nw9KfRc1TadI/X7/Z8qGF1aUf3jOf2Ts0eiC1DZWXF+PNSKrcS5SGD8XYih688VwUiX5rfoKncSKFPRF32CzxXMluGlFeR+12mwwmsqnY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4861

SGkgSm9uYXRoYW4sDQoNClRoYW5rIHlvdSBmb3IgdGhlIHJldmlldy4NCg0KPiA+ICtzdGF0aWMg
c3NpemVfdCBwYWMxNzExX3dyaXRlX3NodW50X3Jlc2lzdG9yKHN0cnVjdCBpaW9fZGV2DQo+ID4g
KmluZGlvX2RldiwgdWludHB0cl90IHByaXZhdGUsDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIGNvbnN0IHN0cnVjdA0KPiA+IGlpb19jaGFuX3NwZWMgKmNoLCBjb25zdCBjaGFyICpidWYs
DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHNpemVfdCBsZW4pDQo+IA0KPiBJIGNhbid0
IHJlYWxseSByZW1lbWJlciB3aHkgd2UgY29uY2x1ZGVkIGl0IG1hZGUgc2Vuc2Ugb24gYW55IG9m
DQo+IHRoZSBwcmV2aW91cyBkcml2ZXJzIHRvIGFsbG93IHNodW50IHJlc2lzdG9yIHRvIGJlIHdy
aXR0ZW4uDQo+IFdoeSBkb2VzIGl0IG1ha2Ugc2Vuc2UgaGVyZSBnaXZlbiBpdCAnc2hvdWxkJyBi
ZSBhIGZpeGVkIHByb3BlcnR5DQo+IG9mIHRoZSBib2FyZCBhbmQgY29taW5nIGZyb20gZmlybXdh
cmU/DQoNClRoZSBzaHVudCB2YWx1ZSBjb21lcyBmcm9tIHRoZSBkZXZpY2V0cmVlLCBidXQgdGhl
IHByZWNpc2Ugc2h1bnQNCnJlc2lzdG9yIHZhbHVlIGNhbg0KZGlmZmVyIGZyb20gYm9hcmQgdG8g
Ym9hcmQsIGVzcGVjaWFsbHkgd2l0aCBzaHVudHMgdGhhdCBhcmUgbm90IGhpZ2gNCnByZWNpc2lv
biBvbmVzLiBUaGUgYXR0cmlidXRlIGxldHMgdGhlIHVzZXIgb3ZlcndyaXRlIGl0IGFmdGVyIGEN
CmNhbGlicmF0aW9uIG9mIHRoZSBzeXN0ZW06IGNvbm5lY3QgYSBjYWxpYnJhdGVkIGxvYWQsIGNv
bXBhcmUgdGhlDQpleHBlY3RlZCBhbmQgdGhlIHJlYWQgdmFsdWVzLCBhbmQgd3JpdGUgdGhlIGNv
cnJlY3RlZCBzaHVudCB2YWx1ZS4gVGhlDQp1c2VyIHN0b3JlcyBpdCB0byByZXVzZSBpdCBhZnRl
ciBhIHJlYm9vdCwgdGhlbiBwbHVncyB0aGUgbm9ybWFsIGxvYWQsDQpmb3IgZXhhbXBsZSBhIGJh
dHRlcnkgd2hvc2UgY2hhcmdlIGFuZCBkaXNjaGFyZ2UgY3VycmVudCBpcyBtb25pdG9yZWQNClRo
ZSB2YWx1ZSBpcyBvbmx5IHVzZWQgZm9yIHRoZSBzY2FsZXMuDQpUaGUgYXR0cmlidXRlIGlzIHRo
ZSBleGlzdGluZyBpbl9zaHVudF9yZXNpc3RvciBBQkkgKE9obXMpLg0KDQpSZWZlcmVuY2VzIHRv
IHRoaXMgZGlzY3Vzc2lvbiByZWdhcmRpbmcgc2ltaWxhciBkcml2ZXJzIGZyb20gSUlPOg0KLSBw
YWMxOTM0Og0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzBlNmVkMDA0ZjI5NmNkMGE3NTY3
MTFkNTU3NmQ4YTZkODEyOWNiYzAuY2FtZWxAbWljcm9jaGlwLmNvbS8NCi0gcGFjMTkyMToNCmh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9kYjVmNGFmZWU3MTA0M2ZmNmEwYjJlNzVjNmU5MDVh
YTM3ZTY1OGZiLmNhbWVsQG1pY3JvY2hpcC5jb20vDQoNCkJlc3QgcmVnYXJkcywNCkFyaWFuYSBM
YXphcg0K
