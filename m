Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422540;
	b=xeXL+BRYEsPwzsvqohWMMCdyKAQdkbyOoapb8DJGrGASsvRQPwCb8iuQrGMeaGqhw5bF
	 fhj/x8u640BnMDg7tz1PgC0VTHLjk2jizaLqV7QaaaUbE5t/1+M2djuNltJQ2n5FxYLHg
	 I946jdDHD7FY177krm5wz0iAS/JeWXmfpMbWEZc9KDgM7+MVIvrlSyPChU1tB/IxNHEBj
	 NTis5kW1QscSxcPo+tsTcqkL3cU7ud7L1/0DtAqV2AGMO4Knb9qb1L5/ogeE1oGkOEFmp
	 j9BEaa7ct4eMOGOlal5hW7hR/i6DWV5VonvdEOQkLSBx7SAScuclgYvrRkdU2cGcN1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422540;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=;
	b=0xql88f5kTc5WTn4DQo2jLr7Q7MRCeoFx5o7neeAa1WIIebA1WT83ehfzYO8B3752QQo
	 JXNuh70thfL+JPPbCubHpGQGofa5LJwFWYtUKxVtFmeIYab+AOrwDpKQqlXiUMSJzh93l
	 VybVmY9j3jvLFBdoSlR4gMnBxxD4bSDH+9mncPrCVQ0gHDtB/9K2ZWbBN11z85juRPkMa
	 0Gaxvsx8BGDDCcQ/KgPdlUQxGMWlsq6lRJ2mKv9eSyidax4TaymrDTnWoWo0/J6HQq1Wh
	 az5gHk4tXl4w6ibxuxdgK2+qskXKQhrwzaGnCF0HoTclRhfwvQWmd3c4KZWrvSPxoYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="jXUzm/46";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PfB8EE6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C704606A31D;
	Wed, 16 Dec 2026 12:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C704606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jXUzm/46;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PfB8EE6u
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBeq1s3454093;
	Wed, 16 Dec 2026 07:02:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=; b=jXUzm/4
	6ET2IZXD+V0Q0e2PrXy7K/HS+QeyVw/zXUXu6kL//zESoifwJclwD/Y9NoNqUbxe
	TTOLl+rQeEzfpGlNDHckndCIlMis1K+v9IBq223uO40rjNy2CvrT/+TpVCyS29Ip
	J0TWOOWypTf+l5wu87indjeL9gyWYfb5+sEhH9jVbPcjABwnZ/29TkLKelkhER2U
	4V2bSwJi20d2nbDFFgdHh0Yxa9aQ0XveaRE1I0iB5oJQw2doy0MOmYQrfOz3BWvI
	gIepLoaaNOKkVlMfJp/7obK9a82TJO6jT58asYEfK61jKLFXRroAfqmAfuqgryhx
	AfSYfJgtmEo6sbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=JRBTO
	qWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=; b=PfB8EE6u1Ci8X/LSp884M
	1LaqV/LQQxYihfG5QLPxJQBX8gULPwTleKD5ydIommJFHg6LIcDMBAjFS7ucAMz5
	nbiFZHkF9YRAxzq1pPLnBR7/s++tprMuUl2wiqFttmaTq0EadOnpMvZBVuOc9XTk
	d8tncZU0QOlqdczYWfUz2qhhU7e1vUGd1KUDSvPaf3afRmKpgtzN8owEAHHBg/IX
	0v9Ht/62ac7NrhOsdvbkFf7EvcMjX1OBrk2RSgoWT3gFoDIPSSJqcqzCorh9dpF2
	nTKk74LiGzHo7XetudjEWMLreWB70XUY3EaNFV7Bn2cx6Qv7KabcISEbBKYl4guQ
	Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011024.outbound.protection.outlook.com [52.101.57.24])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaxp4mns-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:13 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZNl9tPi+/qSyscPNLcfzMbxitN1NTfVgC68PI9iDH1d9MwgyFn5U3wLAHZaoe5VowQPBB9LaRCCswiO428VAC5c7suO/pYizHGfZ+zkN/loTHu+c0KQG04UDvAgRWYAfkSsU2vHYY3s2C33aLttYMZLbEQddGmWcPPip3U+zFUcfWRiExlGjdO4AFxEi0sW62nFuQrENUgHLpeksjE+RYRmzw+rCYDzQhEsxe8j3lYVqqR9JAP1qPdaDQJajmEubVQ5DKgVyFxQF57o0XIS1Y7VQak51jDLho9xzqR+EDJIyKrbQCZQ9CbrjFvXU/6sLb4OAc20KF5GdhZ8hdOaZ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=;
 b=sxx/1kPFRNxc5Ud6Z3lZ8tS+1YnoewmY3a0yNI8j2jAiSgaDEWkL+krNeSbcJa90xGUEqclo7ZVUXzioRUhKxwNBkjHVRRIJ9U+oMzQc2FlQS64Rw07vd0JJHHXdRPIEuqulTgBDE9hcEZmR8b1ZSbul415qttEAxuGT5VR5BDRJQXerpo2PWFpe+Xz6S8UL6YSNbsaTXqWU9MmiwDL0FqscnEUqj8zoBv2oqEJdkEbYibLOIHA6656Z9XVHnr/J8/PVoyEc9qqGOmm3ZcbUhdUudeM5KEyDuxMoatAzuWt6So0hBMYEZTznrhJOJyDTNnCx8fQrkYXaHUufxLr9hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:11 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:11 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:47 +0000
Subject: [PATCH v3 4/9] iio: adc: ad7793: use spi_get_device_match_data()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-4-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=5545;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=D9zTGN9CjyhtzaWx7KYYbLRy/OmHL/CVucp1sHbEdK0=;
 b=fU4KfdYxr3PGfGSoIBpELig+yzJ5KNlOpRfYh7277V84oytoo5pBPsU2ENiUv5ftj8Luc+u6x
 jd8W0tjXzcZCIRGQfUkQyi9P+O+WbiXbaXTtwI4A7pm7glUslApfmY7
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0026.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::11) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV0PR03MB603233:EE_
X-MS-Office365-Filtering-Correlation-Id: 40b01cde-271a-4558-542f-08df5b6c6a5c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 Q4oztex96bz8erR1y3l+PjocsCOCw3/VnAfBPEVeKYMTzDPcS6IuoPcteIPMualRVMMICrOONiFBv1SXDsvhbLHp3SHZ4JgdRL0yOQfyW+efkWYThLZb041kLCFH6oPvXICYNWrSX2DXLzdJF0v1o1/6BrPBv75dwvpe7KDAfdzszJ/SXhqPSTgjkJf698SsUz6tZC+9X6AszQoh9O2TV5ZTcOYNwVMJ/uqU9M9MTKBLSRK+WX2n1VEHyLrwGspQE8WX6hRDgIZQkQcQKzlYx5N7Di0LYnrXF8l8pTLqFGhbPvhuDaHOkiZ21XC6s2SZrSGhunxcGn+OqMJ0ih8MfhHo+p9CxgePXw3Yuo+wvDuY1tOzQlg407jp/x9OeAwNVkMxl8Q6hZNbm4cIAhFUUq8NrGgZxSCKwxTVIaZmIa7df6O4RF1TVDWwXDT2KizVgKZ87Ng6k24dhTed5kabnb929CQ2CzoFEpyblPRWXVRy30C+YSZGLptkJ2sPHLKjETbATrVboMso3mWWG+iHvU86GTxhfJQZ7ZSzlrqW0J9RoPqnjF5ZZyGe1XZJgYEAN1qxPBY2eMDRqmZ2SEhnrk8A4KLed3MOk7JIrBa9v07ixOVwsZ9tzj9VtosySnGlPJ2MVugP2vDDI34/mD3TkbRyjHfU66/qRhc8QS3/07s=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Tzh1c0tVUHc0UG4wSm1RL2FYTHlhVjgrWFRwVm9IYVVubkRJSkNQam93QUdv?=
 =?utf-8?B?TnBnZDVBdVdMNnFOVW5QOWdLR1NVWlRjSGNYbVRYUVhDSXQwVmJBUE9WU2dh?=
 =?utf-8?B?RTVhWnBGclVRbVN1T1ZPVXdJUjJVaGRqTWJvb1B0OUk4ZjVobWdPKzJJaWdl?=
 =?utf-8?B?QVBRakdVZVdHVTJkdytvVDJFT0VrK205OTdaVkhvcGtXQW9UVVZQdWMxMmlZ?=
 =?utf-8?B?aEZSL3hxR3NKWElmblkrWGJhMjJHdjU4OHNwTnh1VU1USXZ0MGZwV2h0bkgw?=
 =?utf-8?B?OVp3OTVNWXUySEpGYnZFZlc2YnQxd05CcHAyQmhRQnBhcGRhcFB3ZWpLcm96?=
 =?utf-8?B?dU0ra0ZIdDZySnlDV3lISVgrL2g2bG5VOUY0aDNRV3RHQXdOUXNRa1B3TTFB?=
 =?utf-8?B?dm9nVk5IV0tRVkRXcGpWTUkvUDhYTms5MXIxY2hydllOWG9TSHRlTCt5cDFM?=
 =?utf-8?B?bGp5bHc0QVJwYUU2djdoRndwZmZQSml0NTNmcUtXR0gyLzlmc3pVZTNrUkM0?=
 =?utf-8?B?QWtKL2liT2lObjhQa0JUdkpJMkZTWFZPRXhqdmswd3JoRDRsN2dCTUtvclFm?=
 =?utf-8?B?OThTUEI1SFJLU1NXcFJ4WE53V1N5U1hDcmlGNXFydEVRQ1JXMnJEa1BEK0pY?=
 =?utf-8?B?dituSzd4YXdONTlCN2ZpekJhdlVlbzczeVQwM3lDZTZ2R1NRL1BXZU81V2Q0?=
 =?utf-8?B?M2pianVpOExEdWkvNE9mdGRXTFFkU0tiSkR2RXpvZzRtL0VFenNiaVNIUTlq?=
 =?utf-8?B?OGF4Q3VUTlJwclpoS3dPOXlKZW01U1U2VjY3UUphY0tQWEYyN3hxMFhUMFcx?=
 =?utf-8?B?SG83aUgzWTZ5M2V4RVExNkYzcmR2N1AwQTJjUzQySUJIUjZHdldHZ2dHeWhn?=
 =?utf-8?B?LzkxTTAxV1pWTlVFRTN3ZWhRMWtMVE96U1VnYkt4b2IxT3AvUnZRSWh1Z1lv?=
 =?utf-8?B?cVlBOFVNM29vTmpwei96UTBIdytFRHg5ZTh1MTRaelBaYXkvSHlnSDdmemlE?=
 =?utf-8?B?RERibDZkb2lweFhhc1czb1dPek5YM3lDSTRMVXVXbkk0NGtqSERlQURmNkxw?=
 =?utf-8?B?bFBXL2ZSK1dtVHZ5VkZQOU9ESFVJdVB0Snc1dTVIT3Yyd1pYWnRCdis0aDFz?=
 =?utf-8?B?enFSTkoxM3RuWnU2WmRFUEdWS2pEZWRqeUV3SkFYSHptOGpsQkJ6d1lxUlZs?=
 =?utf-8?B?T1VuMWprT3pOZXo4all3ejlUS29RQjQ5bmNFaEkxQ2M0V2pYQXJ4TjZveE1G?=
 =?utf-8?B?VnZSZW9abUhqYlI3eDVwZ0FZMElpN09LdHBjYkRvYVRWODAvclBZRDNzMm9U?=
 =?utf-8?B?aVV6ckZnbTNnQWVDeEN5OEV4T1E2TGFFejRBQ0F4WUFXV0cvNzFnTlVnVG9Z?=
 =?utf-8?B?dmkvQUJTWVZUNStERE0wWjU2TVVFN3B5ZUJuR2FpNm5ubmtnSmN5aWxHaHJ2?=
 =?utf-8?B?OFdKRjdPb0VJQkVyeklqYU5MQi9aaUZ4dnBYajZYL2VKV3NmUEs2d0NEb3pH?=
 =?utf-8?B?dlkrdVZSSHBXT2RDQlNnMkpUUjdsa2J6QXJtcHh5R3FhT08vek1JRlM5R1J2?=
 =?utf-8?B?eEVmSXczeEw2WU1KVHlsaURvQ1lVMFAranBDc1V3NHorNWNDcEpORkRGaTBs?=
 =?utf-8?B?dEY0MmQwRFdZUWhGSEI3aStBeGo2WXVVNmVxUnk5UkVDMytsSFc2V0JoVXVv?=
 =?utf-8?B?Mk02VGpxaEU0ZlcyVGl6ZTB0blNpMEVWRlY5T3haRkhEc2Z5UE90eUhVYXZX?=
 =?utf-8?B?ZE5MZjg5RkdUbmNLTjI3QzhXVjkybHBQQkJmNWx5VEprUDhlSUhRNWxTT2Vs?=
 =?utf-8?B?enZRdFBQWVdqTlY0eTYyYkx5RXNUeG1ob3BXY1cwaEw0OFU3d0pFeS9YWkdF?=
 =?utf-8?B?QTlDUjU4azdYRFQvejVnNGtuYWYwQkl1dHBPdG5wQUFkdENxYS9XQ0M1MWIy?=
 =?utf-8?B?ajZNTE5ORkJDVHVHMHd2aTBJeS9ZQkNvdUI3OWFxdm0vMit3ZDgzbndWQTJJ?=
 =?utf-8?B?ZmR4RDJOR2tlT2JlbnFYVUdCOVBIRDQ4aXdMWFZ0L3NGZzlvbXloTThYMUI5?=
 =?utf-8?B?MFd5Ri9iV1NhS01pVGk4Q1NKUU5OMG45ZFpQbk5ndkh4VFBwYnBJLzg2NHhv?=
 =?utf-8?B?eXJPOUJpVk9VMVJKTXQ0WWFvLzVaWS9waThJbHhXWUhsbWZrR1dXTXVaRkcw?=
 =?utf-8?B?c3JKanozOGFuZHpzc0x6Tlltclp3TXF5aXhUYStLTlRqdndCaHdWN1pyY2Fx?=
 =?utf-8?B?cTRXYXAvQ2NjdUQzaEtUcTltQzNadXl5MTdWLysxR2JsaW9GUmJvY21YUjJu?=
 =?utf-8?B?YmNuVG1jcG8xK0haVGNiQUVxaXdZbjM5dXdKczlHR29kMVdXaXpyUT09?=
X-Exchange-RoutingPolicyChecked:
	NvFNrYBOg9zEbpHLuTp+E79DdJ8zDOxgzVtwNnECAcqbKZ2X82wT6yWiD5EFKe2KZnfVYZUru71x8nYGeRqfyifq0eE+H8dDR+5voI09AXI9a23G3UgPRLLKGwISSlZaAvKxtbwkqpEWSWy33vm6U26Qq67h4UUUDOLnuLm0AVPmHw95r2G95VrGfkEZPU4nkCmS5QUsiG8cRkWrZn4QoI6QMJS9kTliX7cNRqLFucBYi7y7S5x4ghtb48uYLckNwrEZ+jsnELB7N/gDEmDf5OpmlYMMJ8Pc0TIKKdoO9wUxvds7nlpcNCNcnyOqC8ElgT6vTDY1rNXW4Rk4hl0Bbg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40b01cde-271a-4558-542f-08df5b6c6a5c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:11.0640
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k30EyLU0DgNrWr1Qwk/TM9Y5DKRCtWZgEky9bCjvrxr+SfMhCpZ+tfa0F57yTj2oZrUto7fsJZ0LtIQEqfOTOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6eQ6d8uxJ1o7
 qO+624j99YGGS4cT7U6HhUYFnBjCxmnXfX7mk11JYX1nuHdj99uREQGvuxc/ggIBBMXY11I8/cV
 mptJcVgMiO2gB2rsxzwS8bdlKWiQ0KOBCEUlRUoW+KMLpHQSLobo
X-Proofpoint-ORIG-GUID: Er9hz3F9EHbeahr2BwZHo2lWa9-WSvwS
X-Proofpoint-GUID: Er9hz3F9EHbeahr2BwZHo2lWa9-WSvwS
X-Authority-Analysis: v=2.4 cv=KMnPn1Fo c=1 sm=1 tr=0 ts=6b227dc5 cx=c_pps
 a=//qFBHKSfAsNB7iC0FeI3Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=AwgszGiu4DUZJxtr1TQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX756q2wL1sMWQ
 riKqmGZ/5KjUI7klzNDmjRsODc/I3FVceXsb0/ulOukja0BgUeGutM9ky7DnO+m5uzC+EBOTxKj
 RUnUyysN2jKwNEBGIZZiPZfl16Vl41IcXNf/pox9i4/ZrdQ4CZQ5WUM3V6ePwu/32RaeFB33zPP
 j8EmGHDFDPoZi4X/47iGTIZbIQEpi6Cg1oxuUJeNoANbSeQuMqDWCd7dzElGt7ywvqlt+D9Bh0+
 rs4ct8x3x20+tz9Sx46DQkZ88DyXipt23bxM/qlTzL/xje+av4NVv/NIraxgLV3yLAKWUEJE6UA
 v9KZqZdAFso9t7b+45rGKYAtf7I2C1NqPHhfH+nBntjSUhoF0ILRiSQ7MhcbJu2J6SwAmz9vERB
 2/0G59PBs3zQNjPCkop9NuhSxJOBLpE9XD5nn+LvJiJ95weLyGUfhsJQj0SBnpyWopxgJ/jBZg9
 6Lb+V/AXHqGlj4iVvlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

The chip info is looked up by indexing the chip info table with the
driver data of the matched SPI device id, assuming spi_get_device_id()
always finds a match. That is not guaranteed, e.g. when the device is
bound through driver_override.

Store the part name in struct ad7793_chip_info, point the SPI device id
table entries to the chip info and get it with
spi_get_device_match_data(). This also prepares for the upcoming
firmware support, as the same chip info can then be provided by an OF
match table.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index ea1714cd973f..3d81ee4e1347 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -140,6 +140,7 @@
 #define AD7793_FLAG_HAS_BUFFER		BIT(5)
 
 struct ad7793_chip_info {
+	const char *name;
 	unsigned int id;
 	const struct iio_chan_spec *channels;
 	unsigned int num_channels;
@@ -675,6 +676,7 @@ static DECLARE_AD7799_CHANNELS(ad7799, 24, 32);
 
 static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 	[ID_AD7785] = {
+		.name = "ad7785",
 		.id = AD7785_ID,
 		.channels = ad7785_channels,
 		.num_channels = ARRAY_SIZE(ad7785_channels),
@@ -688,6 +690,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7792] = {
+		.name = "ad7792",
 		.id = AD7792_ID,
 		.channels = ad7792_channels,
 		.num_channels = ARRAY_SIZE(ad7792_channels),
@@ -701,6 +704,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7793] = {
+		.name = "ad7793",
 		.id = AD7793_ID,
 		.channels = ad7793_channels,
 		.num_channels = ARRAY_SIZE(ad7793_channels),
@@ -714,6 +718,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7794] = {
+		.name = "ad7794",
 		.id = AD7794_ID,
 		.channels = ad7794_channels,
 		.num_channels = ARRAY_SIZE(ad7794_channels),
@@ -727,6 +732,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7795] = {
+		.name = "ad7795",
 		.id = AD7795_ID,
 		.channels = ad7795_channels,
 		.num_channels = ARRAY_SIZE(ad7795_channels),
@@ -740,6 +746,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7796] = {
+		.name = "ad7796",
 		.id = AD7796_ID,
 		.channels = ad7796_channels,
 		.num_channels = ARRAY_SIZE(ad7796_channels),
@@ -748,6 +755,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7797] = {
+		.name = "ad7797",
 		.id = AD7797_ID,
 		.channels = ad7797_channels,
 		.num_channels = ARRAY_SIZE(ad7797_channels),
@@ -756,6 +764,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7798] = {
+		.name = "ad7798",
 		.id = AD7798_ID,
 		.channels = ad7798_channels,
 		.num_channels = ARRAY_SIZE(ad7798_channels),
@@ -765,6 +774,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7799] = {
+		.name = "ad7799",
 		.id = AD7799_ID,
 		.channels = ad7799_channels,
 		.num_channels = ARRAY_SIZE(ad7799_channels),
@@ -809,10 +819,11 @@ static int ad7793_probe(struct spi_device *spi)
 		vref_mv = 1170; /* Built-in ref */
 	}
 
-	st->chip_info =
-		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
+	st->chip_info = spi_get_device_match_data(spi);
+	if (!st->chip_info)
+		return -ENODATA;
 
-	indio_dev->name = spi_get_device_id(spi)->name;
+	indio_dev->name = st->chip_info->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->chip_info->channels;
 	indio_dev->num_channels = st->chip_info->num_channels;
@@ -830,15 +841,15 @@ static int ad7793_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ad7793_id[] = {
-	{ .name = "ad7785", .driver_data = ID_AD7785 },
-	{ .name = "ad7792", .driver_data = ID_AD7792 },
-	{ .name = "ad7793", .driver_data = ID_AD7793 },
-	{ .name = "ad7794", .driver_data = ID_AD7794 },
-	{ .name = "ad7795", .driver_data = ID_AD7795 },
-	{ .name = "ad7796", .driver_data = ID_AD7796 },
-	{ .name = "ad7797", .driver_data = ID_AD7797 },
-	{ .name = "ad7798", .driver_data = ID_AD7798 },
-	{ .name = "ad7799", .driver_data = ID_AD7799 },
+	{ .name = "ad7785", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7785] },
+	{ .name = "ad7792", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7792] },
+	{ .name = "ad7793", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7793] },
+	{ .name = "ad7794", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7794] },
+	{ .name = "ad7795", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7795] },
+	{ .name = "ad7796", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7796] },
+	{ .name = "ad7797", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7797] },
+	{ .name = "ad7798", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7798] },
+	{ .name = "ad7799", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7799] },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad7793_id);

-- 
2.56.1

