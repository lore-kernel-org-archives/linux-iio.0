Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367362;
	b=BTwoXGRUfbgYZFXvyYKqvSYgdcFfJFH6YEInuqQYFmnpmloDGxhvIdnvPZ+nPyE+ntqo
	 utyyptDJUD7YRfX8Z9Bm4x3x/fjNL63aM1VyWBn6MprPTynaoopSmSRjEnTbrHAV38va9
	 cCWyMs+7eSnhM+EoP3jRMx/+VgwXpFAdg7xOLtCpANBGhDGO2fTpT7D/KfdnYnc5pAduI
	 X8FeiYlCTC0wL1/FLqLysVqHVzR6fxnYo9aTOwvqYN2fnY4oEgCj9+aZ2TBjgHV1c0POf
	 NAPKFpWnHDcYf6HEkBasR84Tn/yJl112B+sXE/L4NeG7TKFI1PUbD266JdJI+3p51Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367362;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oAmUa33drVXdm/LHgtAH4tpMBedN5344OKMNjYUafaU=;
	b=Fg20oroKLZk8DuCmYSU0SrwV4sLVjXbFuJKbXvU473sgaOawoE+7bw8ZljB3ZWqSlWs9
	 BheTP7mp7rpWWeyc7qhGs0YmNcASYznhZ/nSmjNZfZ7FvtrqgXNUiZjqdk4vZwH3Q4EkB
	 AHBFTMozvk6Y3+58rU17pn+NYbYpX+vPhpXxnULkxT1R1Ve6nI0MlT1eXklWXTYg42x34
	 PdJbBbnw02gNSGCRMaxU2ZLuJ+Qk6E2ZqmKaucWro3pr3HWJ03cmo5nso3I8gnmBz6z+7
	 OQNyYJYMorgntVo5Q6USWxwzuq6KJU0j4oJZuXUq5J/92n3oUbW3DzBcHEsqllcHdfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sYhXegE8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011028.outbound.protection.outlook.com [52.103.33.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1A1606A326;
	Tue, 15 Dec 2026 20:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sYhXegE8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u+3xMlSeYdzi+tyFG95O39FGFOFxdpjz5upyI5ty6/TpsOADe8xB0zOPP04z7p5Q2cWNxBezZ9bnymfxoc8hSj6g+P+W0msbNdLCmZjOXSpAFCnel1qR7udHYMdLLWsj5GaFLDyOZqKdNjCPJsJSTdstXTn613KzwviHfYt/KUl9Cz262O/L9mnCFMYIxY647I5XAbbrF+vQO4ZXoLIZoybgCzWJsAzf3KyRZ/nuZXyErLmN+pTqi7pCeB7nJfEjqnARsNs5UFvg0wwm35HDTY1Ph+hkgiOD02TI4IoOn4DagXEeEy2fU9IMhrJXhbWGM5l9JZIGR6iz2f5Mqgw3tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oAmUa33drVXdm/LHgtAH4tpMBedN5344OKMNjYUafaU=;
 b=zJa3qNGeyzDNEsvAFyL97+TrUwQTt+3WkTkXwbVuTbBIk1GQEJxbfsT3k6x5evmJAdqx12I7rfTY5Qc76E8uZe0qYtttlp2xlBJjkdA696Ntzrj4NM/wZzg2GYcxCMsKCwrLAct2ROA7p+IdgaypVex3eV5a3LBAG0qgEFR9GU2aJJcmPNm1f6VJDfFafRg8mTWq8F/xs0wbiJCyTLU5srvs/2aImsouhfI4G1fKLvD1Hl8LwDOXyzSjgKlYwLJ2zQ/OOg2dnBIttZWX50Ck5HCzT8uxAJw4xLbs3/GZZneQBHO8k+hQy695Y2E4DR/gwJzU5IgQqmyhKGXsAq6sVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oAmUa33drVXdm/LHgtAH4tpMBedN5344OKMNjYUafaU=;
 b=sYhXegE8qeGsU8Hp61t1zKYEFWsHos4W5Rfvr0solMaCCVZ4hBdTgKhzhLw+tj4ph0bsP9g+mRS4ZRdW2UN+w4do5tPm069ZxKeVmXCBS31BgzZ4mYRfNZsUYgwg1a1g/tHyIeoM5OusiDMQbyMsWyHTJpoiiXyKleHS5w/ZsUm57GYpJmL8scf+0WNxMjLAfdCTUhvi0rF9iKHjW70EDVNfZRjnvEtayqzYaDnwpmthlfqrm9p9I1jOJMOKvVZhkjAmrA7UW4Fh8HMS0aSSxiWSomh41+spcq5STrRWcxDf+2ficq/pI/Bah0gflx718jZZZ1vetwCsfTrDOjEX3Q==
Received: from AMBPR04MB759768.eurprd04.prod.outlook.com
 (2603:10a6:20b:75c::9) by PR3PR04MB7388.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 20:42:39 +0000
Received: from AMBPR04MB759768.eurprd04.prod.outlook.com
 ([fe80::a9c0:deae:4b05:e036]) by AMBPR04MB759768.eurprd04.prod.outlook.com
 ([fe80::a9c0:deae:4b05:e036%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:42:38 +0000
From: adam eldelbani <adam.delbani@outlook.com>
To: "linux@roeck-us.net" <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>
Subject: RFC: Proposed TMP126 temperature sensor driver
Thread-Topic: RFC: Proposed TMP126 temperature sensor driver
Thread-Index: AQHdjNSfwKq4yGZoeE24j1MQ/n2ymw==
Date: Tue, 15 Dec 2026 20:42:38 +0000
Message-ID:
 <AMBPR04MB759768300E16CC6302E715FEB4925F2@AMBPR04MB759768.eurprd04.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: AMBPR04MB759768:EE_|PR3PR04MB7388:EE_
x-ms-publictraffictype: Email
client-request-id: 855b3d21-9706-40d5-8980-473582c5c5eb
request-id: 3e81330d-a46c-4244-ca71-08df5aebf54f
x-ms-office365-filtering-correlation-id: 3e81330d-a46c-4244-ca71-08df5aebf54f
x-microsoft-antispam:
 BCL:0;ARA:14566002|15030799006|15080799012|24021099003|8062599012|19110799012|8060799015|31061999003|51005399006|25010399006|440099028|3412199025|4302099013|102099032|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?wOaw6zM22J9HqWHvU6WQRU3pFJ8Z2QJJ3H8A7HGv78dx8m+v3b27uxB2vy?=
 =?iso-8859-1?Q?wq6kM1NCLoRCS5j9D9gSmDidFOiHWvyNzQkN2HQnwE42IRVc6xJ8uLfayP?=
 =?iso-8859-1?Q?fdEuPE+R1yPbVESYrNxXwQAah7qSZFRVxBKSImyjy3iM2/uECT6h/OsGMG?=
 =?iso-8859-1?Q?+BNz343ifVDsTmjdwrtE5aGTKHt16dcpA8nbfE5Y+ir4+LtVHgJ3ufdMGB?=
 =?iso-8859-1?Q?jM3c9BwQ6d58AMS43Crj5PM4hUrQgd/yxWbeWNwRhjav1sYcSyGa3nM6Rs?=
 =?iso-8859-1?Q?YdapFiEMxaz+emwmfj3eBXZNyYdsQaVoKEwS/IQ8r5rYY+erqj7xAyZEwS?=
 =?iso-8859-1?Q?k2jFSaBv7cE1pRTOTj2G2fP1QHZfK9ZxAU+ht12PzCe+oYc4s3TrPjpQlt?=
 =?iso-8859-1?Q?G3yhsgsdyPs66tYTpfSPZSDByXxvqammZrMCSZ36mGF8OZrihXq+EGuCa6?=
 =?iso-8859-1?Q?qEFsix7ujDrS8jTiSA85XQmJ4xKLMKPupQLNiLPnMnaCQSw3jf+/yA0K14?=
 =?iso-8859-1?Q?tNx/4GS69ElvEoOv0hd/7oiEJYpzbCNXohtoCT5PclwvPlXnGVMTLuXFxv?=
 =?iso-8859-1?Q?Pp63XiVPpnrxpDGYQk2Y/Lv9gvIs2QOihhrNJcvuDoutl2wOXxc49RfvmT?=
 =?iso-8859-1?Q?5jawnkEE9qjmKf4Z3LsGWjs31VDy/Re8ECUByZt29sOjycfRRLYRM1RcB+?=
 =?iso-8859-1?Q?9HK4ISs67zi0FfFvIS1zC0P5qZ/24R/YYIiNbpl2G1sWloShZwIe2k8ZOH?=
 =?iso-8859-1?Q?ecVuwj4VI0ujmXF++dNqELd5s3zi+WTOzZAw69vNpe5wS47W5wUaaCVJyd?=
 =?iso-8859-1?Q?63tmFHhH4P/AtT6ajUrQaewgWTlqBnoLHUbNx3mees6cioW4oN0ClUIOaX?=
 =?iso-8859-1?Q?Esi7q1xEpIQxyxIGVx+nD5PM30/4iNGK1vZ32GFw2i9aj0mOjHjnzpK9xm?=
 =?iso-8859-1?Q?/S+XfL06z9pM9jHEGlxEqQLbLtgos21vnQ7WG1sz2DyZwPq/5VoMWJ4SRe?=
 =?iso-8859-1?Q?8FqLjO15psL66CbB+mQ/q18XD8jvWVlBOww5XqA2rPVIgwHj/GViS4Nxco?=
 =?iso-8859-1?Q?tg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?P83jFXDChqbUNrO6DSdx/AdlyJF0rf3Hz0Ll3VJ1Zw6A1dknmBSy8Gebp+?=
 =?iso-8859-1?Q?5VdNb5ok7QqajbkioE+N+le8+84CI69xDNuWu7f00wBGFOA0zUS6BR5lGg?=
 =?iso-8859-1?Q?6IXchmjaeVERcR2wVb+QfY9sljSC7wA7cnNHucRoAkd/0UTIIkInY3B/QC?=
 =?iso-8859-1?Q?gpKgmP82zScFpRfX6QspEWPlVJ3LQNljEJq2Dw4OZq01tPq4dRWzwEr+d7?=
 =?iso-8859-1?Q?ZvDZz9dIcPL6PE0zb9/JPpB6otLY9ewnKfgHGqsaOpLrXwP5ZSUy/w8grb?=
 =?iso-8859-1?Q?IyMD1NEQ3DbSC67DFScWap36NzyXyS1/81zo1D5cqkvyezoME4Q120R4Au?=
 =?iso-8859-1?Q?h75tO+OrSPpv7ndTQQdGzU7tNQAZfNsftZURMbqAvcu4S5QF+JkZzEnu1m?=
 =?iso-8859-1?Q?w0c+5azwRl+LO0CeFgbZG/AVArjBN6+zs1orlW4KQ7lF/iv3+7o0B3tBrW?=
 =?iso-8859-1?Q?HYfTL4gPScl0zasU9x+QWlNWAfwmkU4gP22z3Hp+WklGgXMkjFPRulC8I6?=
 =?iso-8859-1?Q?694wOybFKYa2MJ9kDsekYM/thFZNiQRWGiqIKh+GofGqX/HQqQ7zL1n7qx?=
 =?iso-8859-1?Q?yJvar3mMo64D7P6jmSbwLk98+ryXF2o3EwZdWDpZXUA0MmzgTCDUkikA47?=
 =?iso-8859-1?Q?YjpQWJqBRRDDXy7FW05lXujw7E2FxdsK2hArW5SvR/iJZDqnFtSJu6I8zN?=
 =?iso-8859-1?Q?axtmbZtr1lqeIm3WIEZI2WPk8S7uxYYJQK5DJRk7k9vhc4OnWenglv/vz3?=
 =?iso-8859-1?Q?spaB6JIiGRf2EvSKkEY3mDGRRiHNxidvPVdGCceAuLrKVDCu5lCgze0m+D?=
 =?iso-8859-1?Q?F8tF3KxchRdzn8X1asAuyi/p7KRnqIhw7xUiVNO+E6Jrcd7jjE2J9SFMQl?=
 =?iso-8859-1?Q?YQd4uAZXXPEa0aDVxzRPfVEX39AFm8Xpe2eL+gBeLFOkeTtVJp/mWYWgV6?=
 =?iso-8859-1?Q?fOmPWJfw/Ll1yY5IuxQAUhmc9zXS08EAm83ID4ophihQCY6ziLXl94+TMa?=
 =?iso-8859-1?Q?3BZI+yDxDggStRQVoZYcL+yiH9Rv8rXdXi9qKI2mech10TUhzxj+xh/ahF?=
 =?iso-8859-1?Q?GvJod0y5ob+q/4sSYbyOawEPkIBJA0TitXAmFcOC0HbBAVejv00bMd9X44?=
 =?iso-8859-1?Q?2KYE2FKC8y+KTqKPIkny3flh3n9xuw+SnCBB56OaOLb+sRRq7/EQyMTaGG?=
 =?iso-8859-1?Q?rDr8cE0xe0LMXosy/l+zYIa23xGtwy4w0AtfVCFILAq4xeVYa/XChkv1ij?=
 =?iso-8859-1?Q?Y4GyY2pFjFZ/pAkL9+YKXW7cjL+aUQ6CHfDBDzCobPA5v+fIl3cqZGvq+7?=
 =?iso-8859-1?Q?ELhF1nBvdnguP5z1ihnYoJsDF52xdHdxiBIDVYNeWpXOkjGI7yVjcQy1At?=
 =?iso-8859-1?Q?sFmdy3yRPK+jYcsmYKMlKdoQLTpkZI+E5btP/YPjEMDOiamjGWSWYvQ3nG?=
 =?iso-8859-1?Q?qPXLKFqLi25d0RK/?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB759768.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e81330d-a46c-4244-ca71-08df5aebf54f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:42:38.9005
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7388

Hi,=0A=
=0A=
I am planning to develop and upstream a Linux kernel driver for the Texas I=
nstruments TMP126 SPI temperature sensor.=0A=
=0A=
I have investigated the existing TMP117 and LM70 drivers. The TMP126 appear=
s to use a sufficiently different communication protocol and register map t=
o justify a standalone driver.=0A=
I am considering implementing it under the hwmon subsystem.=0A=
=0A=
Before starting development, I would appreciate your feedback on the follow=
ing:=0A=
- Would a standalone driver be appropriate for this device?=0A=
- Is hwmon the preferred subsystem?=0A=
- Is anyone already working on TMP126 support?=0A=
=0A=
I intend to develop and validate the driver using real hardware.=0A=
=0A=
Datasheet: https://www.ti.com/lit/ds/symlink/tmp126.pdf=0A=
=0A=
Best regards,=0A=
Adam=0A=
