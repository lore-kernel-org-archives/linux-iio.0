Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231193;
	b=OvbPZyzTbcQt8Z1RGks+Tq+DcoJaxgpsyjl4s1A8lmMCLF8yHfeVZX+Z1/+p3u4z9/1j
	 sfBN/4cDmc++FKUIQCUoWpdu+sQQmdkzKWvkNdoEaQpS8iONbdkxPzicYmxrLY/kPTlvg
	 x4pVqMf14uLBBbEpu0UlHZ3hop58nqmMQlgImIMDN6WMxuae2+mu5b05OIZPiyKtHoyIq
	 LXPk5q3tp3eF9QlHZ5uS0qZo+YCm2JUJjnd1MgPUIc90N6gMbvThhsX5UYPTUpPOjp2su
	 yYaBHnplT6aY3ZKv2ZMkvoE3i4N7TPkyDiUA1ivFJKo1Gt9BhUxMYgSNv6rT/SOGsmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231193;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YtktoZF+ZUov3QcSgVbQBF+g5W+UwxAD1OhhzW3raLg=;
	b=oQt18ZWIie9S9XnISEQM/Z3gq47o2Ba6Bo1pZYt1gC8cx9kUmzBz8R3uXR+FGCU2EwJW
	 Ohr3LuubUDl99XiC9LWIQ3x7r4nNYj2b+p1do/uTTW+oXMWzQ0r0VJ1/ukG+VhLMiho9J
	 HmQJqsIYvOkxkNzH2ODZ1soKklF0AfTG0dSuvv/e4PskhQjv7LL+g6kKqCAMg8R09kYNb
	 7dyAH1t2sHBN4pV6cHRp3Tk/BdT3ByxcbUbWxO2O+PgEDtSwEgRmlFoHL2Hj47q2ADnZC
	 Iekun6vvUc8qt6Al8Dn+cWdPK54kJ+RW+K7lfmTD1TJFpeFhtvRD722TCF24ttPos9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=enjX7q8x;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sFI7PEZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C32606A32D;
	Wed,  2 Dec 2026 17:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=enjX7q8x;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sFI7PEZP
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxnRB1554833;
	Wed, 2 Dec 2026 12:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=YtktoZF+ZUov3QcSgVbQBF+g5W+UwxAD1OhhzW3raLg=; b=enjX7q8
	xfoYnAhfpXzjKGKI4HGLiojZPA3/Wb8mt2D0rULuR0rRXh2xFURjc3C+SvtUiLK+
	XWGHj78UW3FBPHa8qS0sJDgQypS9LdZ7R6vGBT/1o2Y5PGnWgzpti4KF5w3cT8WU
	1zm6WV0v1+7kk6Ec7v2K7dy+nuj9TMiNfyklWwtxjK65gEA53iHx1lL85rbOKvyx
	sAC3fAFjqTmyaqqnnZmwStlfsnAPU/JKBk9u/jxA5wBkndgG3dMLpJ3dv6iH7Hhj
	NrCWYrMelpgDAErTkKoaP8sW34eaBYZm5rO8EOvBj+62wgan3NTiVgb0HvM0BW61
	xLAd9zh2Kbfextg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Ytkto
	ZF+ZUov3QcSgVbQBF+g5W+UwxAD1OhhzW3raLg=; b=sFI7PEZPmcdiOp2to9Hl2
	ErB7CUp52rUh3H94d1kzYxJPg6sfHQOKnr83luhFSpiVLMYikNhKH4IDisE/WgJu
	u1+F8nw9BSQvgNvDBaJkgTbUuP2+ZKyldCYwGyJSzkRRZ2IBu8PKPp+IRrtfeED7
	lQDkfgnUUkcqF9hKUBefblH3Ony2lJuoTkvBrMcbT2N7bLqO9Z227r/Geyx5dExb
	5P4oCnJYVEntjhZWUCTArkQXY15pRnDbE4RXDqJYoyIartMK/3U139DqBmTrl7jl
	gTTaRmsTfmsOTwpoBs1+hUIf0Br7nqddwklcmS8lUl/ihLWMkrtLUxQ3RFmipcsZ
	A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011006.outbound.protection.outlook.com [40.93.194.6])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a3c8g-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:18 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q99QXwxcu06mC4uLxvHHDEYWXILV9cwfCiix9q655wYx3BSsTB4w8LOttkEIM43JyXdzPkQFvxlZdJ4meljKjYVJf70c21lza15yWmORJ9nRObi5p0wByQnG9h2YoHwuSr8iitISjtCB4sBmsS/zHoTHElTpWe1kvDF27RO+dwWRErgTs1VvDlj/QeARv9mRHHGzbg1+3EqPfhaMkM3ggUldRK0GeA4e40ybu3RnDXFHaAZNoqP3hNSMCk87Zbm9VZDaWFrqeUhAtMPElkuDDW7b5yOX/f/7LIh1GSTuWdFtsphvV1HAoiKr4ofM8wSLcXv6pnA+etiXH4Ry9xynmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtktoZF+ZUov3QcSgVbQBF+g5W+UwxAD1OhhzW3raLg=;
 b=BiBpenyg9Jxhc5btnqiVCUJLcG+w7nx330xTrWNf8wmYFW34pdEmdEibxN3TRA7q1VNadbyJ4svrp29enhmv+5NkPuR+xzesBYzCJz4WohdbrsVNOYM9jUkpXbMZ5E5bsV8y+lVnEWq0daLgo2amTdBSNdm1xhAgW/WaP/y0WizV64PTrm48pyDq9lH2KUBSrjVi34MF8gaJ6dDH759OxcY4dEH1vrFmubJpvQS0Zj7BHcZp+J4kQwv/QDN0+QPIlEiI7b0C4GTJmpml76gj+MMzqxziilEgMtwIK7cSLEgX/FJHi3wE30UGp0uE9Yh9usDGPDRRslRbl3IGRjQRyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PR03MB7280.namprd03.prod.outlook.com (2603:10b6:8:12c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:06:14 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:14 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:39 +0000
Subject: [PATCH v2 07/11] iio: adc: ad7793: enable the AVDD and DVDD
 supplies
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-7-0fd64abe73f4@analog.com>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=1233;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=McLSnZwqmj1u+4U5OsdUfiEL/A93UC9y+9y/nskjxDk=;
 b=PgUR1EAnMPNZippuuXHyHAhdoQO5rwyyBQ24W4PfsnoNRsOKbA79zXSB1/hZBLbB9Ya+uPwsK
 T+YY/N7NVyJB62actRcGQTLl9wILctcREG7WvQitmbU8Qijy9c4EXRd
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0028.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DS0PR03MB7280:EE_
X-MS-Office365-Filtering-Correlation-Id: 16944673-2c72-4480-21a6-08df50969236
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 RKShUq0AobPAN1sOwDQzMrnW6uovc9F5UmhaGv44+hjd51J9LHS9/7Fill+q0xt6sCk2Mg/1okfsTdadpNKCgQr+ZjC9gB1OFHcTYLeZdkYIrT9zIxzYxHVx3U+LvCBu0XphaoGsJ/rwCxQ0AKp6rAOVw2naOvV4lkzc4+KFNtiV5rtmbJiAQvvpSLkvna9kAW8fTQ4G1qBhjBIlpVPOfae9o8nmErJFy+lUGToYtSVEuJxyO0WPxSolkMLShSyj/NwZbiV8azBexCaizbnGS0NQRrGrOK6BQUWcWzbGU3Pb2I+tqweQ+rLD9IB/geY7wPbDzA9iaxJwdv+UaRCETwxb+kYoUc2OFNuS0bbM2ZswLzl6CSXKWbteP9ZwAWpJoGV2w6ccCemqwNFPNi+kZQF8ZEUazpgcRK0SrFT5DmEiLCbjwguTG0HdxOTewdk1CtxlZzn134xFUHHFXwIlFcVCV0+EupY6GFOmYSm7/66JCGF+7mkypdiJ3pR3Wfsza5sSIfzNW8WQOQn+CC+uBJOipe2Du0WMSHq2G3C5UoG+Z10N4zBGr/5ORVGLJraueXWW2lmWBnpQdGjoDfcI1QGHosdsy2UB3hIMc82zNJusXFOyZ42kzhlwCooBTSR9myXk7vbyggeRW/es32w21nd9yP4ec1wVmRUYEI17Y+M=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WkxTK296QldhWnF2dnh2ZFdnVDRzS2NJWXJlOGFNKzV3c2FKY3g4U2VTRm15?=
 =?utf-8?B?VHhNS0pqSjZGRThzd0tUKzBlMUhsR1Jhc0QzTDVXZkprek1QdGpvUVc1RWJs?=
 =?utf-8?B?c0tBV0dOYjdyN05CUlVXSWRxbmRIS1R1QUI2RSs2dm5EM0NOL1pRVXd4WG1M?=
 =?utf-8?B?elNpenBLYlJzbDZhKzdQYTlqUlozdjU5bWFqcjZFQ3AzdU00SDRQTnNGYVI5?=
 =?utf-8?B?RGVBdldHVHBET2t4MmJhMVg5bFdxMEJWUFRzeUZ3NlRwZUpRMjYzUFBWcG5M?=
 =?utf-8?B?Z1JwMkxialZ0a3BiZU5nQVhQaFZGdEpqbnpqWHh4ZXIvcG1FYWx0THFpbTNp?=
 =?utf-8?B?V1FLK1E1OWlrUWhCVGMzK3FMWkVrRjVyQ2ZsemlZZ1I5Z0luSkpnMk91L012?=
 =?utf-8?B?MTd0WitZZm5NUU1MSGU0dUgwVTZnUUs5aGRQRmhYZjFieHA3dTZwVE9Ld1pl?=
 =?utf-8?B?YSt1N0x4clh6Ti9ydnczNmVpVGd0VGpUbE1FelZDbXRGY2xYdzBPTzJ6ZkZW?=
 =?utf-8?B?dzdURlBsRXNQRUdyTkN0NmlDbFFOazdES3V6WmdjSUt2UEcvdWlVWkcycWJt?=
 =?utf-8?B?QTNzV2xyTmtHR0lTNDJtMUl1NjNjZTROamlzd0F0cncwbElwaENvUUM3ZnNQ?=
 =?utf-8?B?MkpZd2RMY0xsN2dLc1pXM1BPTmNZbG1CRFVLNldwL1AySW40ZGd2bitLSE1k?=
 =?utf-8?B?S3dBNHRPVllwQlY3RnhGczF2cFY0aFUyOC80NGN0YkdMRXUrZ09leTVTZGx3?=
 =?utf-8?B?b2hqU1RCTm5lRkdFcFdoR0FKdjYyMzg3UWJvamlKOHpJZkIxc1hwRFZCZ2Jt?=
 =?utf-8?B?c0xyM2ZwdzkyZVhoRUk1ZzZLZ1BhQVlSQWhFcGswYXBRNDM4OHRiWDNOZWVk?=
 =?utf-8?B?NGtkalpKVTFNRGF2dnQrOWM2aktYaXNqUTB4NkhCdU9EMjNrc0YzSWp2V3VZ?=
 =?utf-8?B?bU5MUk05Q0dkVXdOUW5mY3oraTNEZStuOEhQYkZoQ1BPcWtRTWErbEh1ckE1?=
 =?utf-8?B?cEVmZWpGdnlraTRiME5JNHdabUVuU04ydWhBRUd6c3EyNERZWmtpaEZMU0to?=
 =?utf-8?B?aUg3ZWtCdHJ3WGc4Rm5td1BGZlBPbDlpOFNVZnUydGRiVndQTEQzZnVjMDVM?=
 =?utf-8?B?YTlONzRjUmpUYktpZzhLekpRc0RuODViTC9lOTVtUVRBemZueUtScXQyNnly?=
 =?utf-8?B?djR3cCtUdE9ocVZpNm5Ia3NGRFd2T3kvcDUvTUp0blczS1V1WFVZWnh5N2pW?=
 =?utf-8?B?Z3l5MjdHZVo0SEM2QTVHNHY0RFBiRUhkaVNQV2l6SUE3ajZHNHgrNzRrbUl6?=
 =?utf-8?B?b1hHOW5NMVd5cFJYWkRaNHlETnVHOEZTbThGelA3QVFxdlhvT2cyTHYvZERQ?=
 =?utf-8?B?bm5XZEFwM1dlQmxXWVNsWHpRR1dFVXhmMEZxMXg3SG1qQjA1aDZ3ZjVRazZS?=
 =?utf-8?B?dzhKTk8vYW83dXhXVkZrZ0tyMEpYZkhvV2hPcUdFQ0N3aFRHay9QOFprUWxI?=
 =?utf-8?B?NDdGTzk2Wms4Qit2SVFBR0k5T2FZQ200MDdEVzZmeHo5bEx6Q3owZ0FBSmxE?=
 =?utf-8?B?NjNJMHI0SmdxT3lHWDJ4dGJtSnVsaTdNVDVsRzVFM1I3M3ZaU3VtNHpxeXpD?=
 =?utf-8?B?SEYxeEJYRWtTaTk0a3FFRjNzbmRxdklwV1VsTHhqeW1jcGJjbXNYVVFXUDdw?=
 =?utf-8?B?QmVIbjhkMWtpM1Z1cDc4NUtiR24vTVdoRjFMSnRMc1d0MEJaRTlKek9VSS96?=
 =?utf-8?B?cElzVXZQOWlHL2dqaWQrcHJqYTVVNjVSZGlUM0dKQjBLSmpGaU1jcS9NOUww?=
 =?utf-8?B?SDRZSWp5VEY0bDRVVyszUmZmY3JkSE5MMEVHY3R3N3JoczM3OTIxaU84VDBr?=
 =?utf-8?B?a0RIL013L29kQzg2ZHJlV2dURG44WVdvUDd3eXRwQWhsOUltQXBxbDdsOHcz?=
 =?utf-8?B?THNCNFUzTzVKS2IwTGlzUlhiMXg2eVVodEF1NDhzem4zVXNYWDRydkg0RCsv?=
 =?utf-8?B?R0RGTmVSS2xPMG9reHZBU1ZocUlzdnVob2tsY3JlVDQ3S1p2RGNYZjY2am1w?=
 =?utf-8?B?NUNWSEw2VGZPRkVIcmtVOEtLTUJOUWQrcS9Fd0V6TEwzM3l1WkE0Q2YvUmNq?=
 =?utf-8?B?aXk2L21XbTRvaFJCT2EyWitnUkQ4YXJVNXRCRlczYkt0TDZLaXlCWGVZd2pX?=
 =?utf-8?B?MkFORGJ1YlpTdk1obFRYcUVjak80TnZva1pBYW1Qc1ZlcGxQSWxXbi94eWFU?=
 =?utf-8?B?NklSb252dytvL1RKN0JxWEhYOXp2VlRFNlR1S2gwQ3Y5Nm5NZVE1bUUvb3FR?=
 =?utf-8?B?bG53U0pJQk1EOWQxemtLS0hrNkZxSm85bnZmNVBlSEJPekFOa3QyQT09?=
X-Exchange-RoutingPolicyChecked:
	Yv/OauiU3DObM0EcMRNBDpItZjc039/zfOhyZuR+3RkSH5PaO9mlWXnCu+OnKBt3+1TFCoFgSnA9jDBYSeuzzOXtgXzJAAKDYvsnKVjPEo5O1Bv76De6ZEmWEo8yllCNMojOLjgwfrJR8jQhVaUfAKK2VjVmalM5itATbJrXRDTEDmJfnxvs2XvOwCX2rZ7ioXaVtMmu8hXcnuEOsXyBWrKYlnKQoaVnDA8zljsX5B9IWCszRImOs+YJ1YITAhqV4YgGDCq6jR/gtJlS17r6tabRcasgwiXRcXGQH+tKR0hhLPZe3S8MIb95eS1mFJIuD3+CTLtc6RCrUpQMWCkpmw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16944673-2c72-4480-21a6-08df50969236
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:14.0121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +kbPAwSoAnulFElyeYz5fNm9CD3S6F9pA9hDRa29IJDlFTfyzLptbTzmMCU7GR21Oa6RfYJ2P/Esk8cGFz/Iuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7280
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b10500a cx=c_pps
 a=rfO4B3dVWuFwsna5lJbweg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=gAnH3GRIAAAA:8 a=jJUGarkHXj_S4Y3IUMAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX1sWJsqVtZ5hA
 kZst+JJH7izf0aKXZ1pbl9T4EslgieLi1nj+fOe3Km93uClJ+D7GB+20BQeYzjmmi7gn2d+gpjG
 UFiNQ29hFToCA4jQV2Lc37OVFJ7XIR7ZOJVGPjAt4ez0N0zXkxQ1WJO1zFyeRyRbG77inN7PmnO
 Fhb33PwWQDS06dgvPefX84ea7ShT7G9JoB3xnIxvzkXavekxpUrMnWCMLJvB40Fw1A1F/3maLpI
 X1vk66nzOLuHFV5OQwQE/ptX/m2fp7qBA1yE/MDOb3hj0Qhk8/jipDtHav7cXURdyZpHU67oAvm
 2djuAzLxsDp4gK4QhYQmzCrbZVvevEVhMQ3PzwTsF/S62gEhvLWmaMyGb8cwr+fiY+SNGBAXaSf
 I4F8dHWiVSzmUmRkRAOOhlwKKM53K3amYX2kl86rv9evcLBsM8sWKYWVdyYGdmNflhPq4pWH7AC
 jF4RubL1bpt7MVOwRCA==
X-Proofpoint-ORIG-GUID: EYV6QMyNF0py7TjVvbhKBx1kFmS9Jlgv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX5cElYgKE4FsE
 HCVdwPGDyH1Ht6e1mCrlq6YF4WBFDN2Bgu1MUYvWPIf3nhrTrC2Kb+zgctfZpljjy8IhsKFnBBn
 C8VWXVpXPJu+BI7Xf5MiAOy7uNeMQoh1qI5xjlINGcsNpYLCP7ra
X-Proofpoint-GUID: EYV6QMyNF0py7TjVvbhKBx1kFmS9Jlgv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020068

The driver never enables the AVDD and DVDD supplies, so the device only
works if something else keeps them on. Get and enable both of them at
probe.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 6a8f7212b6fd..03a1f8d6e222 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -788,6 +788,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 
 static int ad7793_probe(struct spi_device *spi)
 {
+	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
 	const struct ad7793_platform_data *pdata = dev_get_platdata(dev);
 	struct ad7793_state *st;
@@ -810,6 +811,10 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies), supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
+
 	if (pdata->refsel != AD7793_REFSEL_INTERNAL) {
 		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
 		if (ret < 0)

-- 
2.56.0

