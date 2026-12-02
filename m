Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192956;
	b=09MJZUVsECerJsiWuK0M76iVut+7/IrJNKbeqr7P77+HloGHByQbHKuQjOVFcRPJD0Cq
	 rvZEk4F1l45HnHY+PKoRl3ER8BgmHCP++wXte/gl7kTqU23/CPI/VRKZU0ranWe+XZcwW
	 ih00JP6suxzAWvwjqawKgb4GAmC8u+wzoN4CC4ZUfKP7TtvswbpVPZn1hsn/BYLvNl3yy
	 9LUHdOxOUb/3MT8VRF6e9w7C1nzwgTU8ZhYdGHo6dRB8Nb4y96TLkZM7lX2+IT9gMCqj/
	 0yqG8zLESCqI30sqxcOed+57zpI15Z4IJKpaUJMycqrqnAciRXRwv0hk4CnqfsBYqNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192956;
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
	bh=8hvuJGMQuLs0vQJBPURlrJfQvRY7POlqtILDr8Km8XM=;
	b=0jCM/5iSE/O3kzE/HZ7A1nlnSF+Ft+jB6zABOM6s1XV0GIXj86oRur7LqPhaViYfYLER
	 JXAqJ0HOZkBlHblXh5bTrd8fGb5IJ+1fllXdf5CX7hLCNL/dTmzZwj/UwKhAv6vmil2Rg
	 +Q1SuSafn14n+Xlj8ec1fvc8OFTvEiacTge1GA9wrV1VPEl0qTtRLUVxUzeBYp2xIpxjm
	 yqBdKtin5288asWVy+cV3SV7WBlqt9BaR3ymIX0s9ggU8n5veZU8TxjajgK+R0qGLKkr2
	 U/zFBiJOFvWe4Bf5jwG3uA+Hcv3e8zcRrHXGuryWBqbJzFxQFIjn8DkH4hZC84CHwIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=M8pGxkjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.42
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010042.outbound.protection.outlook.com [52.101.61.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DA4606A337;
	Wed,  2 Dec 2026 06:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DA4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=M8pGxkjU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h1YTnV0JgkA9Jcjj+5cGYB302RuEEsW1q/idHucPJbpZX8Tduv47ho/39dT++WCbecLME8cG8UlOLNOHALxK/71yJPVn9FCdGPRqQlPfsqKwif+TxHzRSXSwzrSbM4cmwaaoHqsV1lVyrqwCUDXZWt4wNUA0tiSXuEneuN3PXzzWelw1YMFQBhtEkCNHeQ/UZ4E8obZdx/gzG0zKg0B9B0bdLLV6XcTq3S1PW/fLGNycUpEHk581JGFksoJDjzLA2C/8QKfKNsFys+4Zp6SIa1mLyAjy13cNDBRr1vBQjaVFFfWbTN3hCHetmOQcfMgxNqjINkrrO+kur09juGJzCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8hvuJGMQuLs0vQJBPURlrJfQvRY7POlqtILDr8Km8XM=;
 b=XusBzljSrFq8E/qGSIru4TwYpEv5s4DL3mCfNA23RrA0V+3VOLMdH0QA3ja80XRHUSGKkBzySS2ifN5+Mey0bgo6k3JqIldWyo9pTbyaAjrXRl04jfPC7tQtSYKrbykzYXxZq3wCUoyShoMZOIBTs9ThXUyuVS1LdmSxldCEai8GpaLORnXh058yjAbqyMWGraS9ow/+kN8n00qQSNJ1aqySU/A0JZU1YnwTPp4xKUyzEzJyHac6eUE2YSKB5he0z9MLNjdynzmuVcZMgT1ogCQIu3LdMAmXbpUykNPhyd20+/QW0xh2szqdzOY2kFlVeLjZqNdz0danE3hut+qO2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8hvuJGMQuLs0vQJBPURlrJfQvRY7POlqtILDr8Km8XM=;
 b=M8pGxkjUOQepy1AbeScx4xOF2g7203YuZnayjnL74day0dwTnx2LHlwoRv+MSwSRlcBPT+z/HNuRH9b1pl4wQHBp0C7W4BO77ABPUyJJ9s+fVhfpRByPWVH7SzETQM8GasB7GEn3q4nQTkOnLDBY2wXt/B7gWWKtFE+duy4Pgrdf/9e5+i6yinXqgPl63U6ZDxgXI3tBXNhkEuhQxK1RpDdfN5Z9MDKwHGcfgLIyoJrWSUeNdplQ+GMVchAIu7DTikvBGooHxKoVoKOc9fL2D/OSl9OIaxIlcu9/wX0TO3Y1dIgEbJLaqk0pWsD69ktxtiI9rqcWEAd7OkhYSwTMsA==
Received: from DS6PR11MB528084.namprd11.prod.outlook.com (2603:10b6:8:4c7::22)
 by SJ0PR11MB6815.namprd11.prod.outlook.com (2603:10b6:a03:484::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Wed, 2 Dec
 2026 06:29:12 +0000
Received: from DS6PR11MB528084.namprd11.prod.outlook.com
 ([fe80::26f1:f8cd:f9b6:6dc1]) by DS6PR11MB528084.namprd11.prod.outlook.com
 ([fe80::26f1:f8cd:f9b6:6dc1%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 06:29:10 +0000
From: <Varshini.Rajendran@microchip.com>
To: <jic23@kernel.org>
CC: <ehristev@kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
	<andy@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <Nicolas.Ferre@microchip.com>,
	<alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>,
	<srini@kernel.org>, <marcelo.schmitt@analog.com>, <radu.sabau@analog.com>,
	<joshua.crofts1@gmail.com>, <jorge.marques@analog.com>,
	<Jonathan.Santos@analog.com>, <jishnu.prakash@oss.qualcomm.com>,
	<antoniu.miclaus@analog.com>, <duje@dujemihanovic.xyz>,
	<mazziesaccount@gmail.com>, <linux-iio@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 07/17] iio: adc: at91-sama5d2_adc: adapt the driver for
 sama7d65
Thread-Topic: [PATCH v6 07/17] iio: adc: at91-sama5d2_adc: adapt the driver
 for sama7d65
Thread-Index: AQHdJYBOJJ/T0meU5kiDFQ03ZnzLa7afnDuAgCL2xQCAh27gAA==
Date: Wed, 2 Dec 2026 06:29:10 +0000
Message-ID: <ba5925c3-4f08-4acb-bc1b-8e79bd74ad7a@microchip.com>
References: <20260806074024.531259-1-varshini.rajendran@microchip.com>
 <20260806074024.531259-8-varshini.rajendran@microchip.com>
 <20260815212113.65e60919@jic23-huawei> <20260907031716.0e5ceb9a@jic23-huawei>
In-Reply-To: <20260907031716.0e5ceb9a@jic23-huawei>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB528084:EE_|SJ0PR11MB6815:EE_
x-ms-office365-filtering-correlation-id: 15cac0c1-a207-4284-4192-08df503d934c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026121527099003|261026140227099003|38070700021|261021123027099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|11063799006|4143699003|5023799004|56012099006|10067099003|22082099003|18002099003|6133799003|261009223027099003;
x-microsoft-antispam-message-info:
 sj6vxUVNuqHjR+Ds9bi1EBwpsRoXFuVegX2Lwdqwcblpcb0ZTJq+s1OGkagss1DL9ItarlGk3q+23BvaDDlZaFxsbaDjx1vYLCSvNS+5smWpHCQF/qyzYwHcCSrbw+FRJDsOrvVKXojtoeT0xdBPffLDAdEGT5ifnXaHsslkIT5foycSoP2VMsty0FFyWBIyMkAb4XFuYw2WHIx+oZO40qtjZ8LV/D50sG8CoUQmcupwRWiLvH7WyFDkFtIi7EPA7Y+BRi+9bsW6ivnYU8/EDGEIJIraxNvONprHWX7tQACwoD5/q/XGpOLCWFP2cqbFsM1jerHT51pIHwvqjc3EEraTXRifXChH+rraUIVMIk+n69DyefAtm25l1o/EaCCW7sizmBZNqRba8D3vcKswn+IMMCogl+YOicR5pIyH0KBisq5bom2ef+yCM7haXLSEOk1n4z7qpqoL+tiUdvRO2Xol4x5rxmHwje2l1oPtOJ6mD/SGGIQ6LrQnyWPM5EK+gyhi1ddTwwhoJBDOJTx6ZigNsgRs9gA/yFYHJMkHGFiX3SHoHTMiXXugU6UypSTupY5IxS6Q4fDhh+rq3nge8TCUWr+dxpSuaTE3KoTcIRBXoJXUQxoMHl+7sNem4Gtlr7IW3+PA5W2X9K2CWTjm9ubkZiKw/tsg7gTqFR6+WRQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB528084.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026121527099003)(261026140227099003)(38070700021)(261021123027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006)(4143699003)(5023799004)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VGhUbkIyL0kvbENVdENBRlVZRVVYUlRDeUN1N3Jmc0swaFd6VFBOSnJ1ZHI3?=
 =?utf-8?B?R0krVVp2ZTJBWWswdEpnTGlsWWNQeHVQMVF5TXF4aFhYVG1rVUZEWVROYjVz?=
 =?utf-8?B?bFgxMGdteFRCQXYrSFBEbU12Y3JpWVBQN2VobmZZUzFtRXQwYWxVNzJVQzdE?=
 =?utf-8?B?aUsrUE80TFlzV0VnVDRVdkFVN0ZzWkxTei9kRTJwWW55NGZidWxTeFNIQlJH?=
 =?utf-8?B?Ym1iSlBGalB3c3Q2TFhwRlA3WHVzb21NTENHOVp2SWRQaVV3SGo4eE03dXhs?=
 =?utf-8?B?L2pKOE1BS3doVURERjAyOFJxVkl4eFVMMWNUdkUyQUY1c1pUaklCaFJCaHQy?=
 =?utf-8?B?WVBDVzB0Z3J1MDJ4MGt5TW9Uci9UQmprQk1aL1ZPWDlWV1UrVWI3NUwxY0dR?=
 =?utf-8?B?ekl0ZU9yekRKSlVHUjZpOGladitSaDM5VmVoMEROZ1orRU14QnRBVVJ5U2Qy?=
 =?utf-8?B?aUZ0ckdwdVFiWCtWSmRpM0FaaEZmQXJJNEZWV1VhOFNtOGdVMWdxY2NGeWFX?=
 =?utf-8?B?bFRHNjdxR2NyK2pZNjNSeURqL0tlSlltQk1SMHhGY042RldsWUlYNFJsRlNW?=
 =?utf-8?B?d252TmdxVk9FS3pwSzZQeE5CZy9Jc2Y4R3pLN3ZSL0NQRmNKTjRnWDJPd0xH?=
 =?utf-8?B?YkZhK1ZxSE4xc0Z2VW1pYjNpQkN2UFpKUzY1MFY4cEVsL1pDTWFKekNwUXBY?=
 =?utf-8?B?NXdGbTFFNGdZdGp4ak5jRHdEMHY3T3U4aGFERnF5T3NpY0loTVFjeWY1Z3lz?=
 =?utf-8?B?QnBrb3ZCY3N3cU9PWitjRzRYNDdqbFpiRGR4andNcFJydy91c0dsaUk1K3Rj?=
 =?utf-8?B?NVREMFhLc2dLTUR6N1g2b1lkb1VMam00Rk1YQ3lseitkTTRwRDBiQUt1QXlY?=
 =?utf-8?B?Vk9XVEI2WkhhVkRXNFgyQUtIMnB6enVwRkVEQldESjhRSHF2Mjh5VjNxREFx?=
 =?utf-8?B?a2puVzQyR1NEWlppTHp3Rm9vVnAxb2ZnQ0hscFlWVFh3dlplZ3ZyUzM0aE9P?=
 =?utf-8?B?clhzT2tKVmNiSmF1dEErYmZqdFpDM25yM3lFcDV3RU5LY1pxS3UrcnNXc1c0?=
 =?utf-8?B?UTVzUndvNitKVmt6T1R4TlY1QXJvMFZUQ3lXMDNYSjFmUXdqVU1WaWNMUlox?=
 =?utf-8?B?eFRQbm5rQzUvMHA5L1RNdVo1ZUJlZ0l0Y2diMjFTTjhldmJTQ3VYNnZEbkli?=
 =?utf-8?B?Z1lMbUlmRmh1VCtKbUVrRnVtTjZoOE1sUGdiSEZ4U2RlRS9RLzB6Nnk5ekNG?=
 =?utf-8?B?RnIwM3BvcTIyVHdpc0hZVEIzcUYrRDZHbUh0UVlGSjliSys2Y1Znemplak53?=
 =?utf-8?B?c1F6TEdxYTdsVnJSMVJlWlBMUnk2TGtPZ3IwclZYQzhuVFhjNWVkOGNHWHIv?=
 =?utf-8?B?aUVqSlZ6clZQempHUjJPMVNBcWEzRmVORFFJNFFNZDFRZ0MwTFBlVHRoMlkx?=
 =?utf-8?B?TG5jV1RwRDcxd1FYNnZhZWRyZ1l5dzgyZ3BTTGdyQ3NRZUFFN1JOUzJIVW1v?=
 =?utf-8?B?Q0x5aWhSN0cyeGxhNXVZMHJEc1BpK0UzWDcyejdsdjBRMlphSEFUTkg2dGg1?=
 =?utf-8?B?RXB0WXFobU5qcURVMDBvMm9WMTFEVzZKc09MbE9RUDIraG5xRFFmZEx6Zzdq?=
 =?utf-8?B?UkYzZDZDVDhyWFNua0xLRjRMRVhpWnREc0EySjFqTHlVcVhoR0JkbHdjck0x?=
 =?utf-8?B?RlpwRU5QOU1MSEtkVFlPaWVsQmdzT2xnNStTT3IzdSt1QWFCbXh5SG9vNWFy?=
 =?utf-8?B?cWM4eFpMMTUrNzREZy9aMFI0VlB2ZUYxSEhrcXdEUTJDbjVnZUk0YjNOVzBE?=
 =?utf-8?B?N1VuZXlTZUN2QnAyTitOOWIrdFVramx4RXZ1Y2g1Nkhrd2k1T1VyR0JOM0Vo?=
 =?utf-8?B?UUEwNExwb0ZOYVhDWmZqcXVLLzNmUWFxSzdKNlFEWm5qREhRRUxoNkxPcjh3?=
 =?utf-8?B?TFA2bmtVU3VDaDROU1p3czhIa1Q1SllPbk5WWXVUL29YRGw4ZkxXLytGdC90?=
 =?utf-8?B?a3l0WC9pZjdoR1ViUmtlUkJvWmpBb01HUTlBTVBFSDFSOURzQXBSaFpNK3pS?=
 =?utf-8?B?V2ZDOVhOWUU5OG93NlZYOFZUQTdrQ3M1OHJSU0JrNmd3ZkdXV2xzR1liZ1Vz?=
 =?utf-8?B?ZS8rdFNYajMyN2lDTHpkbGJsc2lROXE2YklBSzNQdlVZWmhRRklrZjQwcCtv?=
 =?utf-8?B?cU54OVBZbU1kMHFTb0VCSHZrWkZDUjRyTUtEOFI1L3d5V2hFSnI0L3djTUUw?=
 =?utf-8?B?d05Ka3MxcFU5am1heCtBeWxPYXpnekRzTm5md05LMldsVnNaMUtJOVByQ3Vo?=
 =?utf-8?B?ejI0QzU1a2pROE9qbzFWeWZvWUJBanYvSmNmTzNEOU1NVFJuTHliUDVKT2g5?=
 =?utf-8?Q?Pu5oOQAZJfTUDWL4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <36B5F582760DAF41ACC2805C98785FD3@namprd11.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB528084.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15cac0c1-a207-4284-4192-08df503d934c
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 06:29:10.3835
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QzdEygcrGFOoTqM0KMNskfiaWQqZnnoiR2jzZYtIWTBCchEJNgpwX6aXQNPYObJs/2Gx8RNQjlt35Xl93wKtTSnc+XUkFs7zX5vcO9rqHChXwx2ytvxL7vuBQFfdqWo2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6815

SGkgSm9uYXRoYW4sDQoNCk9uIDkvNy8yNiA3OjQ3IEFNLCBKb25hdGhhbiBDYW1lcm9uIHdyb3Rl
Og0KPiBFWFRFUk5BTCBFTUFJTDogRG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4gYXR0YWNobWVu
dHMgdW5sZXNzIHlvdSBrbm93IHRoZSBjb250ZW50IGlzIHNhZmUNCj4gDQo+IE9uIFNhdCwgMTUg
QXVnIDIwMjYgMjE6MjE6MTMgKzAxMDANCj4gSm9uYXRoYW4gQ2FtZXJvbiA8amljMjNAa2VybmVs
Lm9yZz4gd3JvdGU6DQo+IA0KPj4gT24gVGh1LCA2IEF1ZyAyMDI2IDEzOjEwOjE0ICswNTMwDQo+
PiBWYXJzaGluaSBSYWplbmRyYW4gPHZhcnNoaW5pLnJhamVuZHJhbkBtaWNyb2NoaXAuY29tPiB3
cm90ZToNCj4+DQo+Pj4gQWRkIHN1cHBvcnQgZm9yIHNhbWE3ZDY1IEFEQy4gVGhlIGRpZmZlcmVu
Y2VzIGFyZSBoaWdobGlnaHRlZCB3aXRoIHRoZQ0KPj4+IGNvbXBhdGlibGUuIFRoZSBjYWxpYnJh
dGlvbiBkYXRhIGxheW91dCBpcyB0aGUgbWFpbiBkaWZmZXJlbmNlLg0KPj4+DQo+Pj4gVXBkYXRl
IEtjb25maWcgaGVscCB0ZXh0IHRvIG1lbnRpb24gU0FNQTcgU29DIGZhbWlseSBzdXBwb3J0Lg0K
Pj4+DQo+Pj4gU2lnbmVkLW9mZi1ieTogVmFyc2hpbmkgUmFqZW5kcmFuIDx2YXJzaGluaS5yYWpl
bmRyYW5AbWljcm9jaGlwLmNvbT4NCj4+DQo+PiBUaGUgU2FzaGlrbyBmZWVkYmFjayBvbiB0aGlz
IG9uZSBpcyBpbnRlcmVzdGluZy4NCj4+DQo+PiBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjA4MDYwNzQwMjQuNTMxMjU5LTEtdmFyc2hpbmkucmFqZW5kcmFuJTQwbWljcm9jaGlw
LmNvbQ0KPj4NCj4+IFRoZSB0aW1lc3RhbXAgaW4gdGhlIGNoYW5fc3BlYyBhcnJheSBpc24ndCB0
aGUgbGFzdCBvbmUgLSB0aGUNCj4+IHRpbWVzdGFtcCBjb21lcyBhZnRlciBpdCB3aGljaCBpcyBn
b2luZyB0byBicmVhayBpbiB2YXJpb3VzDQo+PiB1bmhlbHBmdWwgd2F5cyAtIGFzIGlpb19wdXNo
X3RvX2J1ZmZlcnNfd2l0aF90aW1lc3RhbXAoKSByZXF1aXJlcw0KPj4gdGhlIHRpbWVzdGFtcCB0
byBiZSB0aGUgbGFzdCBzY2FuIGluZGV4Lg0KPj4NCj4+IGluIGF0OTFfYWRjX3RyaWdnZXJfaGFu
ZGxlcl9ub2RtYSgpIHRoZXJlIGlzIGEgY29tbWVudCBzYXlpbmcNCj4+IHRoYXQgaXQgY2FuIG9u
bHkgYmUgdXNlZCB3aXRoIHZvbHRhZ2UgY2hhbm5lbHMuIFRoYXQncyBmaW5lIGJ1dA0KPj4gaWYg
dGhleSBhcmVuJ3QgdXNlZnVsLCB3aHkgYXJlIHRoZSBzY2FuX2luZGV4IHZhbHVlcyBub3QgLTEN
Cj4+IHdoaWNoIGlzIGhvdyB3ZSBoaWRlIHRob3NlIGludGVyZmFjZXMgZm9yIGNoYW5uZWxzIGZv
ciB3aGljaA0KPj4gYnVmZmVyZWQgY2FwdHVyZSBpcyBub3Qgc3VwcG9ydGVkLg0KPj4NCj4+IEdp
dmVuIHlvdSBoYXZlIHRoZSBoYXJkd2FyZSBzZXQgdXAsIGNhbiB5b3UgY2hlY2sgaWYgdGhlDQo+
PiBzY2FuX2VsZW1lbnRzLypfZW4gaXMgdGhlcmUgZm9yIHRoZSB0ZW1wIGNoYW5uZWwgYW5kDQo+
PiB0aGF0IGZvciBjYXNlcyB3aGVyZSBpdCBpcyBlbmFibGVkLCB3ZSBnZXQgYW4gZXJyb3IgaW4g
dGhlDQo+PiBidWZmZXIgcHJlZW5hYmxlIGNhbGxiYWNrPw0KPj4NCj4+IFNvIEkgdGhpbmsgaXQn
cyBhIGZhbHNlIHBvc2l0aXZlIGJ1dCBmYWlyIGVub3VnaCBnaXZlbiB0aGUNCj4+IGN1cnJlbnQg
dXNlciBpbnRlcmZhY2VzIHNlZW1zIGxpa2VseSB0byBiZSByYXRoZXIgb2RkLg0KPj4NCj4+IFBs
ZWFzZSBzYW5pdHkgY2hlY2sgYWxsIHRoaXMuDQo+IFRoaXMgaXMgc3RpbGwgb3Blbi4gIEknbSBn
b2luZyB0byBtYXJrIHRoZSBzZXJpZXMgYXMgZXhwZWN0aW5nDQo+IGEgbmV3IHZlcnNpb24gaW4g
cGF0Y2h3b3JrIGFzIGl0J3MgYmVlbiBzaXR0aW5nIGEgd2hpbGUgd2l0aG91dA0KPiBhY3Rpdml0
eSBhbmQgbG9vc2UgdHJhY2sgb2Ygc3RhdHVzIGFmdGVyIGEgd2VlayBvciB0d28hDQo+IA0KPiBK
b25hdGhhbg0KDQpBcG9sb2dpZXMgZm9yIHRoZSBkZWxheSBpbiByZXNwb25zZS4NCg0KSSBkaWQg
dGhlIHNhbml0eSB0ZXN0aW5nIHlvdSBhc2tlZCBmb3IgYW5kIGJlbG93IGFyZSB0aGUgZmluZGlu
Z3MuDQoNCiAgLSBzY2FuX2VsZW1lbnRzICYgaW5fdGVtcF9lbiBlbnRyaWVzIGFyZSBwcmVzZW50
LiBpbl90ZW1wX2luZGV4ID0gMzEsDQogICAgaW5fdGltZXN0YW1wX2luZGV4ID0gMjQuDQogIC0g
dGVtcCBvbmx5OiBlbmFibGluZyB0aGUgYnVmZmVyIGZhaWxzIHdpdGggLUVJTlZBTCwgYnV0IGZy
b20gdGhlIElJTw0KICAgIGNvcmUsIG5vdCBmcm9tIHRoZSBkcml2ZXIuIFRoZSB0ZW1wIGNoYW5u
ZWwgaGFzIG5vIHNjYW5fdHlwZQ0KICAgIChzdG9yYWdlYml0cyA9IDApLCBzbyB0aGUgc2NhbiBp
cyAwIGJ5dGVzIGFuZCB0aGUga2ZpZm8gcmVqZWN0cyBpdC4NCiAgLSB0ZW1wICsgdm9sdGFnZTE6
IGFsc28gLUVJTlZBTCwgZm9yIHRoZSBzYW1lIHJlYXNvbiAodGhlIDAtYnl0ZQ0KICAgIGVsZW1l
bnQgbWFrZXMgdGhlIHdob2xlIHNjYW4gc2l6ZSAwKS4NCiAgLSB0ZW1wICsgdGltZXN0YW1wOiBh
Y2NlcHRlZCwgYnV0IGV2ZXJ5IHNhbXBsZSBjb250YWlucyBvbmx5IHRoZQ0KICAgIHRpbWVzdGFt
cC4gVGhlIHRyaWdnZXIgaGFuZGxlciB3YWxrcyBhY3RpdmVfc2Nhbl9tYXNrIHVwIHRvDQogICAg
bnVtX2NoYW5uZWxzICgyNiksIHNvIHNjYW4gaW5kZXggMzEgaXMgbmV2ZXIgZXZlbiBsb29rZWQg
YXQuDQoNClNvIEkgYWdyZWUgaXQgaXMgYSBmYWxzZSBwb3NpdGl2ZTogdGhlIHRlbXBlcmF0dXJl
IGNoYW5uZWwgY2FuIG5ldmVyDQpkZWxpdmVyIGRhdGEgaW4gYSBidWZmZXIsIHNvIHRoZSB0aW1l
c3RhbXAgaXMgbmV2ZXIgbWlzcGxhY2VkLiBUaGUgDQppbnRlcmZhY2UgaXMgb2RkIHRob3VnaCwg
c2luY2UgaW5fdGVtcF9lbiBpcyBvZmZlcmVkIGF0IGFsbC4gSWYgeW91IA0Kd291bGQgbGlrZSBp
dCBoaWRkZW4gKHNjYW5faW5kZXggPSAtMSksIEkgY2FuIHNlbmQgdGhhdCBhcyBhIHNlcGFyYXRl
IA0KY2xlYW51cCBwYXRjaC4gSXQgbmVlZHMgdGhlIERUIGxvb2t1cCB0byBjaGFuZ2UgdG9vLCBi
ZWNhdXNlIHRoZSB0aGVybWFsIA0Kc2Vuc29yIHJlZmVycyB0byB0aGUgY2hhbm5lbCBhcyA8JmFk
YyAzMT4gYW5kIGF0OTFfYWRjX2Z3bm9kZV94bGF0ZSgpIA0KbWF0Y2hlcyBvbiBzY2FuX2luZGV4
LiBJdCBpcyB0aGUgc2FtZSBvbiBzYW1hN2c1Lg0KDQo+Pg0KPj4gT25lIG90aGVyIHRoaW5nIGlu
bGluZS4NCj4+DQo+PiBKb25hdGhhbg0KPj4NCj4+DQo+Pj4gLS0tDQo+Pj4gICBkcml2ZXJzL2lp
by9hZGMvS2NvbmZpZyAgICAgICAgICAgIHwgIDIgKy0NCj4+PiAgIGRyaXZlcnMvaWlvL2FkYy9h
dDkxLXNhbWE1ZDJfYWRjLmMgfCAzMCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4+
PiAgIDIgZmlsZXMgY2hhbmdlZCwgMzEgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPj4+
DQo+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaWlvL2FkYy9LY29uZmlnIGIvZHJpdmVycy9paW8v
YWRjL0tjb25maWcNCj4+PiBpbmRleCAzNzU1YTgxYzFlZmQuLjg1YjQ0Mzg1M2EwOCAxMDA2NDQN
Cj4+PiAtLS0gYS9kcml2ZXJzL2lpby9hZGMvS2NvbmZpZw0KPj4+ICsrKyBiL2RyaXZlcnMvaWlv
L2FkYy9LY29uZmlnDQo+Pj4gQEAgLTY0Nyw3ICs2NDcsNyBAQCBjb25maWcgQVQ5MV9TQU1BNUQy
X0FEQw0KPj4+ICAgICAgc2VsZWN0IElJT19UUklHR0VSRURfQlVGRkVSDQo+Pj4gICAgICBoZWxw
DQo+Pj4gICAgICAgIFNheSB5ZXMgaGVyZSB0byBidWlsZCBzdXBwb3J0IGZvciBBdG1lbCBTQU1B
NUQyIEFEQyB3aGljaCBpcw0KPj4+IC0gICAgIGF2YWlsYWJsZSBvbiBTQU1BNUQyIFNvQyBmYW1p
bHkuDQo+Pj4gKyAgICAgYXZhaWxhYmxlIG9uIFNBTUE1RDIgYW5kIFNBTUE3IFNvQyBmYW1pbGll
cy4NCj4+Pg0KPj4+ICAgICAgICBUbyBjb21waWxlIHRoaXMgZHJpdmVyIGFzIGEgbW9kdWxlLCBj
aG9vc2UgTSBoZXJlOiB0aGUgbW9kdWxlIHdpbGwgYmUNCj4+PiAgICAgICAgY2FsbGVkIGF0OTEt
c2FtYTVkMl9hZGMuDQo+Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaWlvL2FkYy9hdDkxLXNhbWE1
ZDJfYWRjLmMgYi9kcml2ZXJzL2lpby9hZGMvYXQ5MS1zYW1hNWQyX2FkYy5jDQo+Pj4gaW5kZXgg
M2U5ZmViODI0YTY2Li5jMWU1MTM5YTA1OGMgMTAwNjQ0DQo+Pj4gLS0tIGEvZHJpdmVycy9paW8v
YWRjL2F0OTEtc2FtYTVkMl9hZGMuYw0KPj4+ICsrKyBiL2RyaXZlcnMvaWlvL2FkYy9hdDkxLXNh
bWE1ZDJfYWRjLmMNCj4+PiBAQCAtNTI4LDYgKzUyOCwxNSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0
IGF0OTFfYWRjX3RlbXBfY2FsaWJfbGF5b3V0IHNhbWE3ZzVfdGVtcF9jYWxpYiA9IHsNCj4+PiAg
ICAgIC5wMV9zY2FsZSA9IHsgLm51bWVyYXRvciA9IDEwMDAsIC5kZW5vbWluYXRvciA9IDEgfSwN
Cj4+PiAgIH07DQo+Pj4NCj4+PiArc3RhdGljIGNvbnN0IHN0cnVjdCBhdDkxX2FkY190ZW1wX2Nh
bGliX2xheW91dCBzYW1hN2Q2NV90ZW1wX2NhbGliID0gew0KPj4+ICsgICAudGFnX2lkeCA9IDEs
DQo+Pj4gKyAgIC5wMV9pZHggPSAzLA0KPj4+ICsgICAucDRfaWR4ID0gMiwNCj4+PiArICAgLnA2
X2lkeCA9IDUsDQo+Pj4gKyAgIC5taW5fbGVuID0gMTEsDQo+Pj4gKyAgIC5wMV9zY2FsZSA9IHsg
Lm51bWVyYXRvciA9IDEsIC5kZW5vbWluYXRvciA9IDEwMDAgfSwNCj4+PiArfTsNCj4+PiArDQo+
Pj4gICAvKiBUZW1wZXJhdHVyZSBzZW5zb3IgY2FsaWJyYXRpb24gLSBWdGVtcCB2b2x0YWdlIHNl
bnNpdGl2aXR5IHRvIHRlbXBlcmF0dXJlLiAqLw0KPj4+ICAgI2RlZmluZSBBVDkxX0FEQ19UU19W
VEVNUF9EVCAgICAgICAgICAgICAgICgyMDgwVSkNCj4+Pg0KPj4+IEBAIC03NjYsNiArNzc1LDI0
IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgYXQ5MV9hZGNfcGxhdGZvcm0gc2FtYTdnNV9wbGF0Zm9y
bSA9IHsNCj4+PiAgICAgIC50ZW1wX2NhbGliX2xheW91dCA9ICZzYW1hN2c1X3RlbXBfY2FsaWIs
DQo+Pj4gICB9Ow0KPj4+DQo+Pj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgYXQ5MV9hZGNfcGxhdGZv
cm0gc2FtYTdkNjVfcGxhdGZvcm0gPSB7DQo+Pj4gKyAgIC5sYXlvdXQgPSAmc2FtYTdnNV9sYXlv
dXQsDQo+Pj4gKyAgIC5hZGNfY2hhbm5lbHMgPSAmYXQ5MV9zYW1hN2c1X2FkY19jaGFubmVscywN
Cj4+PiArICAgLm5yX2NoYW5uZWxzID0gQVQ5MV9TQU1BN0c1X1NJTkdMRV9DSEFOX0NOVCArDQo+
Pj4gKyAgICAgICAgICAgICAgICAgIEFUOTFfU0FNQTdHNV9ESUZGX0NIQU5fQ05UICsNCj4+PiAr
ICAgICAgICAgICAgICAgICAgQVQ5MV9TQU1BN0c1X1RFTVBfQ0hBTl9DTlQsDQo+Pj4gKyAgIC5t
YXhfY2hhbm5lbHMgPSBBUlJBWV9TSVpFKGF0OTFfc2FtYTdnNV9hZGNfY2hhbm5lbHMpLA0KPj4+
ICsgICAubWF4X2luZGV4ID0gQVQ5MV9TQU1BN0c1X01BWF9DSEFOX0lEWCwNCj4+PiArICAgLmh3
X3RyaWdfY250ID0gQVQ5MV9TQU1BN0c1X0hXX1RSSUdfQ05ULA0KPj4+ICsgICAub3NyX21hc2sg
PSBHRU5NQVNLKDE4LCAxNiksDQo+Pj4gKyAgIC5vdmVyc2FtcGxpbmdfYXZhaWwgPSB7IDEsIDQs
IDE2LCA2NCwgMjU2IH0sDQo+Pj4gKyAgIC5vdmVyc2FtcGxpbmdfYXZhaWxfbm8gPSA1LA0KPj4+
ICsgICAuY2hhbl9yZWFsYml0cyA9IDE2LA0KPj4+ICsgICAudGVtcF9zZW5zb3IgPSB0cnVlLA0K
Pj4+ICsgICAudGVtcF9jaGFuID0gQVQ5MV9TQU1BN0c1X0FEQ19URU1QX0NIQU5ORUwsDQo+PiBJ
cyB0aGlzIGV2ZXIgdXNlZD8NCg0KTm8gdGhpcyBpcyBub3QgdXNlZCBhbnl3aGVyZS4gdjcgd2ls
bCBoYXZlIHRoaXMgZHJvcHBlZC4NCg0KPj4NCj4+PiArICAgLnRlbXBfY2FsaWJfbGF5b3V0ID0g
JnNhbWE3ZDY1X3RlbXBfY2FsaWIsDQo+Pj4gK307DQo+Pj4gKw0KPj4+ICAgc3RhdGljIGludCBh
dDkxX2FkY19jaGFuX3hsYXRlKHN0cnVjdCBpaW9fZGV2ICppbmRpb19kZXYsIGludCBjaGFuKQ0K
Pj4+ICAgew0KPj4+ICAgICAgaW50IGk7DQo+Pj4gQEAgLTI2MzIsNiArMjY1OSw5IEBAIHN0YXRp
YyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIGF0OTFfYWRjX2R0X21hdGNoW10gPSB7DQo+Pj4g
ICAgICB9LCB7DQo+Pj4gICAgICAgICAgICAgIC5jb21wYXRpYmxlID0gIm1pY3JvY2hpcCxzYW1h
N2c1LWFkYyIsDQo+Pj4gICAgICAgICAgICAgIC5kYXRhID0gJnNhbWE3ZzVfcGxhdGZvcm0sDQo+
Pj4gKyAgIH0sIHsNCj4+PiArICAgICAgICAgICAuY29tcGF0aWJsZSA9ICJtaWNyb2NoaXAsc2Ft
YTdkNjUtYWRjIiwNCj4+PiArICAgICAgICAgICAuZGF0YSA9ICZzYW1hN2Q2NV9wbGF0Zm9ybSwN
Cj4+PiAgICAgIH0sIHsNCj4+PiAgICAgICAgICAgICAgLyogc2VudGluZWwgKi8NCj4+PiAgICAg
IH0NCj4+DQo+Pg0KPiANCg0KDQotLSANClRoYW5rcywNClZhcnNoaW5pIFJhamVuZHJhbi4NCg==
