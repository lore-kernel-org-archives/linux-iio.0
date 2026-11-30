Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060305;
	b=CXtlp7f9hpKwoGSb4azUq6n30m6tizt+kzlEhDTvm9kk+z3GJvYxKS+VxU+KmLYYgNxt
	 fgkvtDF6tlcUtmG30/euS3CN83VgHGhlj5nZVmWeUIuhKxnoYz70KpSBsGgxqpSrX0mC+
	 c54tRxyPSWs7cKkjsO9TxiUm0cKlhCRG+P+VHPYsnGkJJv06kcYPcNkxTQmvSkQQ0d9Yy
	 NZW05ATpwog3AGRkGA+z4Ss9dVeKLwGYfy2Wb8dcjx1k3BR4WrTZ8wvCjg+a17K99UCTP
	 O55M78CJm3aMAWrRnZGAq55pWV9syeoTUrBSdfW1+1J9xwIlWrgpueLz4b7IKVryBfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060305;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KgHW3cZpmg2WKXQGmGaY6emcUAU9Ez4Z8Ct/4phH9ys=;
	b=hplTuHhrmMxnOj+w/IIRCsgg9eVKAHLz6GBHl7Bk1znmnKVp+n1QvDMgklu2Lcz5EByv
	 LLwLq/ZSUrYZggexdn2FGCl3pfEbTE4RAcUH0SNBAQinNDQ6qWdcdgXoHkJV1SPbrGgi1
	 LMWzBLxjzRx6hvc5lKvYjYm0cwcCF9cY8rAS3v7dkivWxwggVvYYdYWdyqsEvXnwf7tGI
	 8f7eIvInyx9L5yE+keFGAgB/GBkp4zvFKZiyvuCmxf15wP/hCu78S0WFgekL0b/f7N/JA
	 dpZgbcJsKZgQEVcYgCJhQo/WYFsRI1fWagmSwkVWBydi/cwJsB3V+gm6u60C9m+Jfkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="fk0H3e/r";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=S90eq0FR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD0D606A31C;
	Mon, 30 Nov 2026 17:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fk0H3e/r;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=S90eq0FR
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFj3xF3857407;
	Mon, 30 Nov 2026 12:38:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=KgHW3cZpmg2WKXQGmGaY6emcUAU9Ez4Z8Ct/4phH9ys=; b=fk0H3e/
	r5eHcXAEHQpviCjsr1xvmxPughxCvAPIaaBHygbUtPDZ5O2gvmCd2OZQRdUvMrLc
	+qoHKGwX1i3SrsorNeagjQaqVsEgqmVouKEiHwsazIoj9oaGsj51xU7barsv6L4/
	VBjxenDRat3YmLRtDyrdasl3mN8ELMNigoQUrf3Gq9eC62MPWONIJERGfZpVXSjd
	Kl/Sl72BqlzXZCZMgr/C1og2I3dwrRT2Jh0YsBMBXda9QKw8HxJfDZhEZHGyik8z
	iwvdaKmf07ahf4wh2xpKPQdXzNeI3KRQqn2zw63pNTXyl/p3x1NgPjvvb8avaT/+
	41IntVIJ0XnywMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=KgHW3
	cZpmg2WKXQGmGaY6emcUAU9Ez4Z8Ct/4phH9ys=; b=S90eq0FRcTrfxyAYdoWVy
	HwI3avo007Q3Bw+z0I79mSHOaXrhbGWqBqOIupo87Rcz+nH+3saycJCOdXfJfetA
	C4KpSsGQjaByU2msW931kRiI2Vw2QDNJyOaUfuml6pdFdYv+vNs7idTtk6G8kOnE
	gizVOGLJklZbRb8XT2FOjKcmBeCGISL3P2kbIrS5y+jCckg+7nJTt280meMnX88D
	gCkiMHQ5LABdT/IJvfElS5HFXgyaUbPe5gLHI0xvNoOsFogl4Xkcro++y6KbI626
	mzy4fLns48QIeVtlZKLFCSO3HbLyvUW/xrOL7EMp2CQ8eqYZdc0seGQVH4eTv1eB
	A==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8gen5ser-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:08 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pOn4BCHbYcXkf7emxR2kKQC2k3gs4m32+NPOeVwV+PDwPO5sEhYp0dCd5P7SSpsy1xs/aF30RLDWsGzK5FvUYvyJw6q6K6uEpvMe5lOKqPjXUPWSIxxqd9HRYXnpbiBvtDOiyxtu33nV3Nrd7lbYIM2ylMQQu/CiI5KTbkz/o/8STdtOtPUErculvwWQIG1UgUUTJv7uBJ4aL87zTsJB2WDapoRL29HxALoF4UOz2rcQqRH/yA4eZZZVbuvNTnmauWQhlku1l4HcXZkbS/sgw/UJ74V46vWyUig3ZagojQbZ/tNmhEfzcsAGQR4dGHuuSBKtYkBGe/GpOX9dZQUnRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KgHW3cZpmg2WKXQGmGaY6emcUAU9Ez4Z8Ct/4phH9ys=;
 b=wyZfwOkA4GVNNoddux+LsGNOXPjDnsRqdxSUzim1T7PE5ChjUO631xNfyHix79nVOrkQ7+VvphZ+rFAlde/wY9WEi2dB8AA5QFh0ADNluJwIS4R/yf31M285LrDtIzO99MuWCipmSFSKSNz79JA4qS8HXE3xpfLJRyZGyksRm+Fb0nFuMpnFJo5jDVPif/nnfcfSELc4LXBacyxDZRWS4sfgeQ1m+yDraxbIyVFF+MO7QFn+kkVvfo8lTgvBd04S18aIH/kODagv/YkEmBUMiKfOU5ErT6Hu659qojohbgdwos/nOQmr6gZAdF+CenbNxuuE8QVFuCujJXwwvyFUAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:38:05 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:38:05 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:11 +0000
Subject: [PATCH 13/16] iio: frequency: ad9523: add firmware support and
 drop platform data
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-13-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
In-Reply-To: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=14829;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=yXhSCSFcxqhRk9m1uY3lCA9ifGeUx2dyPiwqSRIvf+M=;
 b=x3wVFRItW9ldC5ftcAZM9WgSOBMZA93RvROCwzpvRx9prmqTk9U6wYzcWQvWl3yx6Pfg+i7lf
 hFX+hR2xaBHD0cUGH+qq1eAJlaHNHewDRWQF//a6o34GhyvknlP7AD0
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0067.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::8) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|FT1PR03MB055788:EE_
X-MS-Office365-Filtering-Correlation-Id: f7ac50f4-e989-4ca9-812e-08df4f08b0ae
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 Fi3Tj1wSSZXLtAfijrOA3PcdNB0IquFHVSxWMgqoOEi1MXFVjSlg3ENxB7iRVcM7ZksVpdqoS2AmSUha6vEMYRykbxf1+QjCF3OAXvCpP4EFfPO6OZpqlOZFdgebOOcBoxba6nOOTe/0nRupqPpL13Tq8dtEAqtcwhrfDlWnBNKQwpILlhS0sJVepgoRY/N1p0BKEXOi2sIMRpwgxKNNoXTeKdbgsZ042475sqKUyX8GzoUJWdIE2dNral+5zmd3FUyNYziujtIrsgS1wAmPSN0MKzJ8rCnrFhtxs11wsrpxWmuk6TdQ8s/A+ZqMW1I1x46GXCv3zbI0EKW9STBqbWqxCK1QB4DIuZJfN4a3CfoS22SO2fr2ro9xiwGIHQOSFie6YNQa+ywvNUvr/LfwKIwP5QitptB2uqWYozE2M0w0lPKPK7XGEFh/XEwucwE3CMGRAqau81iDIy5u7X52M/tIz8zDmCFbPpMDI9HQGpPQY3gNO7axg2uTV+ToLudAi8Y3eueCN/8/2G1ph4ICgFZNKlpP6NUbovI3KKfNiRaYokjNEa95WXwDh23NsPQieE23J6itxY/5Ma8hDRUlSrGaRvmFyOHCER6vAIzE/SU4aDm5kFBdGfhzwuZQ3e/No42lxZmfx8KQQ93kboRrXz2aKNL6jrvLxjbYxx+EgAw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZDFpejNURS9ydnNOSitUYmV4ODZrSlVNMWVwcVhZV2RLNlhWN3NHL1ZIdEFv?=
 =?utf-8?B?Q2w2cFYrT0NralBxUnpLMGtZUEc4ejc0MXlJK1dVZUFGeHhuUzE5WnlqZUQr?=
 =?utf-8?B?Y0NFVGhtNUdxTUpZckxBNTAveFExWUUybC95aDZWakVHS05oOHBWc2I5Vmlv?=
 =?utf-8?B?eVNHU3NWNGtEdUVXanNEQ1gyMnFIZTFUSUEyazhXZUkrMncyNjMzWDhSWVF5?=
 =?utf-8?B?aTJZa3dPVDFEWUNrai91cnV4STdzNGlZNStSV0w1Qnp0bVhxMmd3Y1dSTTZR?=
 =?utf-8?B?a0NIa3BySmFzYStDOTIvRTRncjNGUDN3NEJ2ZjF4SWl2Uk5OQWNjeGkxSHBG?=
 =?utf-8?B?SjVLWmlObjhkeG41V01yWkVlSFJORWpma0UvSktMMVRORmZadWtUOHNUL3hE?=
 =?utf-8?B?aXRCS1NZNzdiOHFiQ0FxOXF4TWxBMW5aVzVOTjNURkFZUFl2dExQTmg4VG9M?=
 =?utf-8?B?Sk9SUXptSzZmRmVpbE1wYitSTjVlVlVKY1Q4QzAzRE1aWi9JclhMZC83QTVp?=
 =?utf-8?B?WDhUS1BVNXNBRDlvNEFjNmx2SkplM0JuSTAvMUhDN2JqNzNoVFp3THRVbGZH?=
 =?utf-8?B?SEVKZXo2V0dHQkcyUXhJeHFiUERSa1AycmhPQzFwdWcyNTQ0eWpLVzhDMWFO?=
 =?utf-8?B?UnN5SzVST2x4NjZtUG9pV1YrQVkrUGpIZmQrV09NalZ2SUxEM2xob3U2VnZq?=
 =?utf-8?B?dTF5Y0R0RGtlMGp4YUVSeGlDREx5OExld0wwd0wrUU13WmR4R01pU0VFdjhj?=
 =?utf-8?B?SEhvRFgxWUJQU2FHbTRIcWtvVU9zbHpPTStVM1BKT1I1eDQzYkJNekFkN3c2?=
 =?utf-8?B?K0Z0Z3Q5WCsxaXZtN2pSV1BXRy9SWlFhZVFqMnhqWUlzaG9YeDZra1ZncEM4?=
 =?utf-8?B?Q3lxSTY1M04xa05oSUVQU1N1RG1rV2hFQzNCaU90YitlQ29iQk9DRXZEZzM4?=
 =?utf-8?B?Wm9TcXVSdkkzdzcyUGFFcVJ3aHN0TkMrVUxIV3J5akR0WWdWRk1iU0U5SlFR?=
 =?utf-8?B?ZWFLelhzQ1pPNFgyQXZmWEo5Wis2RnFPWnZTbkhJRVJHbGpnbXZNOXBySk5F?=
 =?utf-8?B?TDFBTnUrdG9ZMEN2QXcrd1duaDgrcEhWTjBENnUwcFZMWS9QY3ljdzhtZ0RN?=
 =?utf-8?B?ZVY3MkptdjJ2SWNSMm5MS0VjNHk3RlVsK2FSYWVSWldjU1ZjSkFjaG1EQmk3?=
 =?utf-8?B?T0ZpQTR2azQzVTlhQmgvRnR3ZDFBVlhRZUltMDZFZHJrTDR0T09QNzVoY0w3?=
 =?utf-8?B?S2pEekhnYlBqNFArNFBadndPbzdYU1RhazlEcStFZ1FldmtvK0xZTFNscWFr?=
 =?utf-8?B?ZVhVSVZLTGlKRHo5dUxrSWlDWHd6WFQ1VjIzd2hCbUQ3L3B2VTZ1anZkK0ln?=
 =?utf-8?B?WTd4N2NIZVhWVlc3ZFNjelI0c0twNDB3V2pUb0dsYVBrTEsxa2luS3JrWDFx?=
 =?utf-8?B?ZGJsTzZGWUI5eU5yNFNWVkRPcDVxUUgrT0dIcEFudW9ZY3pUcEZJNmVodGZR?=
 =?utf-8?B?OUJjalgrS3J2Q3c4YXRIUVZFQTJtU3pFQ3JlM1hJdlVxKzNVYklUR2kzbmh1?=
 =?utf-8?B?QUNCeUFiTy8wRWRmbjNxbS8wRHVnOEViZWhPTDBydnNZYjB2QXlKeTJNSkh2?=
 =?utf-8?B?V3FLUW5vMDlVNnRTZ0k0TlYwaUxDSVpXbjE4R3FnZFR2N1J3bUFDd2pPR1Vk?=
 =?utf-8?B?RDlOOStJU0hHUU1zdG53L1BYd1pCeXkzQjljMk4wcXhhbnlRekFWaGI1UU9z?=
 =?utf-8?B?d3NDREdNQ05VRDN5NTF5OFNHa2srbzVjS1luKytGWkYxRktFVkNXYk9DQ1kv?=
 =?utf-8?B?UFA3R3Z5dXk2R0pabURoR0pDMlYzd2d4bURuTDdVUWg2S1g1VVJQUFI4czlm?=
 =?utf-8?B?dWFkVDQzL2YwaWZDMFU5cWxTemprQlhwaFJhditUQlIzdm13R0UxMmNvSTl6?=
 =?utf-8?B?UTQzM3FGQkZPaUZkWW9iR3BxV0pWODk3djBHYTR3bGl1MmxjQ21zMTV3d1Zp?=
 =?utf-8?B?eGFhaSsxYk44M3pCY0dINXJMN0R3emZOeE9HWGF0cG1UQ0dKanhWa2NTcjZ1?=
 =?utf-8?B?ck1VWndNYkUvUUJJNDlTendSSHNCUFVKdis5ZjlQOFhSMzdoS2s2TmgrSWNy?=
 =?utf-8?B?Vmt3UVl4QmZQVnhGRWl3RGVEdlJsZGdoOThKbEp0aURiZGcxRVgvMXRZcEJo?=
 =?utf-8?B?djhYbzlNVCtyMy9SbGxRQ0VyKzNQWndxcVoycWp0UnVyYmZOMVVUNTNjay90?=
 =?utf-8?B?YnVXSktvMDEraE9LQkt6alJ6a3lzTUlBNzJzVzRqUURuVDVZYUY0QkoyTG50?=
 =?utf-8?B?NS9mUlNXNTh1RUJnOHdZb3FncVdYNWFuNWFlN3lXUEpHUXFsN3RDQT09?=
X-Exchange-RoutingPolicyChecked:
	WD2ZdBijf42szqGtLZAIRtYwDv9fKHXQgCfIlKCgtaZ5K4ohMoQc2Cgl/YEyYBcds0bNXk8N2G9M1EYA5KPKFKHpJ0jIYGnkgy515LO9LrSRg1YJSmCfPhOvxqoNQy9yPSZhh1akvpcZeODqrbEtcbMvlRFbdpwGnEkpvd9/wZUVHDv4r55scsgSZAo/Ctas/heULSOB9m6EjPm+puKcM8nrcX+s5SXsZ5ve9CKfxW+Ji2s8J8SPW0ZPoFpbjvMyQvqGRo3njxP7DcfPJ10PKb+Y4XgzlnPbClnFAiJ/VtDWI4DuKPUzvaVNn6DCw4ZqGZzINCiVSCc/p8QYLfD9Aw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7ac50f4-e989-4ca9-812e-08df4f08b0ae
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:38:05.6625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FEzyIsDmtzr7CYxqwDhvx6sANfktd1KGVBo+i2Dnq1mlwfe5yYqGWZ/4LDvVtMvHnRDia0A7N63+128X+fkPkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-ORIG-GUID: IFgPGrU1fmIDuVvrOOlHv-Eq7elPpACx
X-Authority-Analysis: v=2.4 cv=LrIHWXdc c=1 sm=1 tr=0 ts=6b0db480 cx=c_pps
 a=wsTBi80DslKxnI1CMYi+3A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=cMGf3KtFX4MeSWo3Ab8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0q/tZVa6EPVk
 r8CgcAvYiacPI7/TJtk6zVp1QbPLekihqpy4IhHOF0CHCzAOdbP930fdBOPJqlQfvdrOOPeX9Bh
 RNPx+E8HM781lGLqMYKqO2EIB6Z2Iwb1M8wt7liXqGZINfYuwDk2
X-Proofpoint-GUID: IFgPGrU1fmIDuVvrOOlHv-Eq7elPpACx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX1MsHY9ktoz0C
 uGzx/qqpuCYt9myLBMOvJPL4cwx1FNQ8235H2dxF30r6LsAAqTw7EnpsssyfS46UzvDkwJtlyfY
 PfgLfOHrXxbmO08ytlLJAcA1vEnXqiUeKoKOFDFHZVOH4uhEomL/G/TNoO1fKiiPOFtCka/ZKrI
 IbcOVu+JeBtvaG9UOaJ8N/G9NniX7YgE5lWY87T5u3ZpggomPJlbRb5zE59oarLElrCHsygNKcH
 NB3CGub6OWcDQlohXqPXE4WSpH5MkHOY489iC8FNo3mxiUpcLZubDOa4y4ctAFri5DKDeJKhMMN
 QFlegPBov393NtvEHMt9qgm2vodjMagomsXdc/V8UOptroce19FB8NwVA4/41mBcPmCwZsxgj0/
 PxfoeTcmbAYRugr/rq0MY5WyRxdOnyc2KRm0LjE732whHGezSFBlMsRRxgl44C7ZD68zi0n1td/
 5AVq+Ip1XVIz/6B+l0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 priorityscore=1501
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

The driver refuses to probe without platform data, and there are no
in-tree users of it. That means the driver can not be used at all on a
modern system.

Get the configuration from firmware properties instead, following the
new binding, and drop the platform data support:

- The OSC_IN (VCXO) frequency comes from the oscin clock.
- The PLL2 dividers are computed from the M1 (and optional M2) output
  frequency. The VCO frequency follows from the M1 frequency, and the
  feedback divider from the VCO frequency and the PFD frequency, given
  by the reference divider and doubler.
- The charge pump current and the loop filter components are given in
  physical units.
- Each output channel has a child node with its driver mode, polarity
  and label.

While at it, get the supplies as named in the datasheet instead of the
single vcc supply. The option to override the IIO device name is gone,
the standard label property can be used instead.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 341 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 321 insertions(+), 20 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index dbf29797130b..f0caaae4d39a 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -5,8 +5,12 @@
  * Copyright 2012 Analog Devices Inc.
  */
 
+#include <linux/bitops.h>
+#include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
 #include <linux/spi/spi.h>
@@ -15,6 +19,7 @@
 #include <linux/err.h>
 #include <linux/module.h>
 #include <linux/delay.h>
+#include <linux/units.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
@@ -237,6 +242,12 @@
 
 #define AD9523_NUM_CHAN					14
 
+#define AD9523_VCO_FREQ_MIN				(2940 * HZ_PER_MHZ)
+#define AD9523_VCO_FREQ_MAX				(3100 * HZ_PER_MHZ)
+#define AD9523_PLL2_PFD_FREQ_MAX			(259 * HZ_PER_MHZ)
+#define AD9523_PLL2_CHARGE_PUMP_NA_MIN			3500
+#define AD9523_PLL2_CHARGE_PUMP_NA_MAX			(255 * 3500)
+
 /* Helpers to avoid excess line breaks */
 #define AD_IFE(_pde, _a, _b) ((cfg->_pde) ? _a : _b)
 #define AD_IF(_pde, _a) AD_IFE(_pde, _a, 0)
@@ -265,14 +276,14 @@ enum outp_drv_mode {
  * @channel_num: Output channel number.
  * @divider_output_invert_en: Invert the polarity of the output clock.
  * @driver_mode: Output driver mode (logic level family).
- * @extended_name: Optional descriptive channel name.
+ * @label: Optional channel label.
  */
 
 struct ad9523_channel_spec {
 	unsigned int channel_num;
 	bool divider_output_invert_en;
 	enum outp_drv_mode driver_mode;
-	char extended_name[16];
+	const char *label;
 };
 
 enum rpole2_resistor {
@@ -323,7 +334,6 @@ enum cpole1_capacitor {
  * @rzero_bypass_en: PLL2 loop filter Rzero bypass enable.
  * @num_channels: Array size of struct ad9523_channel_spec.
  * @channels: Pointer to channel array.
- * @name: Optional alternative iio device name.
  */
 
 struct ad9523_config {
@@ -356,8 +366,6 @@ struct ad9523_config {
 	/* Output Channel Configuration */
 	int num_channels;
 	struct ad9523_channel_spec *channels;
-
-	char name[SPI_NAME_SIZE];
 };
 
 enum {
@@ -382,7 +390,7 @@ enum {
 
 struct ad9523_state {
 	struct spi_device		*spi;
-	struct ad9523_config		*cfg;
+	struct ad9523_config		cfg;
 	struct iio_chan_spec		ad9523_channels[AD9523_NUM_CHAN];
 	struct gpio_desc		*pwrdown_gpio;
 	struct gpio_desc		*reset_gpio;
@@ -883,7 +891,7 @@ static const struct iio_info ad9523_info = {
 static int ad9523_setup(struct iio_dev *indio_dev)
 {
 	struct ad9523_state *st = iio_priv(indio_dev);
-	struct ad9523_config *cfg = st->cfg;
+	struct ad9523_config *cfg = &st->cfg;
 	struct ad9523_channel_spec *chan;
 	unsigned long active_mask = 0;
 	int ret, i;
@@ -1022,9 +1030,7 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 			st->ad9523_channels[i].output = 1;
 			st->ad9523_channels[i].indexed = 1;
 			st->ad9523_channels[i].channel = chan->channel_num;
-			if (chan->extended_name[0])
-				st->labels[chan->channel_num] =
-					chan->extended_name;
+			st->labels[chan->channel_num] = chan->label;
 			st->ad9523_channels[i].info_mask_separate =
 				BIT(IIO_CHAN_INFO_RAW) |
 				BIT(IIO_CHAN_INFO_PHASE) |
@@ -1057,18 +1063,303 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 	return 0;
 }
 
+static bool ad9523_pll2_n_div_valid(u64 n)
+{
+	/* N = 4 * B + A, with the A and B counter constraints from Table 45 */
+	switch (n) {
+	case 12:
+	case 16 ... 17:
+	case 20 ... 22:
+	case 24 ... 26:
+	case 28 ... 255:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static int ad9523_pll2_calc_dividers(struct device *dev,
+				     struct ad9523_config *cfg)
+{
+	u32 m1_freq, m2_freq = 0, r2 = 1;
+	u64 vco_freq, ref_freq, n, rem;
+	unsigned int m;
+	int ret;
+
+	ret = device_property_read_u32(dev, "adi,pll2-m1-frequency-hz", &m1_freq);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read adi,pll2-m1-frequency-hz\n");
+
+	/*
+	 * The M1 divider is 3, 4 or 5 and the resulting VCO frequency ranges
+	 * do not overlap, so both are given by the M1 frequency.
+	 */
+	for (m = 3; m <= 5; m++) {
+		vco_freq = (u64)m1_freq * m;
+		if (vco_freq >= AD9523_VCO_FREQ_MIN && vco_freq <= AD9523_VCO_FREQ_MAX)
+			break;
+	}
+
+	if (m > 5)
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid M1 frequency: %u Hz\n", m1_freq);
+
+	cfg->pll2_vco_div_m1 = m;
+
+	/* If not given, M2 stays at 0, which powers it down */
+	device_property_read_u32(dev, "adi,pll2-m2-frequency-hz", &m2_freq);
+	if (m2_freq) {
+		n = div64_u64_rem(vco_freq, m2_freq, &rem);
+		if (rem || n < 3 || n > 5)
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid M2 frequency: %u Hz\n",
+					     m2_freq);
+
+		cfg->pll2_vco_div_m2 = n;
+	}
+
+	ref_freq = cfg->vcxo_freq;
+	if (device_property_read_bool(dev, "adi,pll2-reference-doubler-enable")) {
+		ref_freq *= 2;
+		/* The doubler output must not exceed the maximum PFD frequency */
+		if (ref_freq > AD9523_PLL2_PFD_FREQ_MAX)
+			return dev_err_probe(dev, -EINVAL,
+					     "OSC_IN too fast for the doubler\n");
+
+		cfg->pll2_freq_doubler_en = true;
+	}
+
+	device_property_read_u32(dev, "adi,pll2-reference-div-factor", &r2);
+	if (!r2 || r2 > 31)
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid PLL2 reference divider: %u\n", r2);
+
+	/* f_pfd = f_ref / R2 */
+	if (ref_freq > (u64)AD9523_PLL2_PFD_FREQ_MAX * r2)
+		return dev_err_probe(dev, -EINVAL,
+				     "PLL2 PFD frequency too high\n");
+
+	/* PLL2 is integer-N: f_vco = f_pfd * N, so N = f_vco * R2 / f_ref */
+	n = div64_u64_rem(vco_freq * r2, ref_freq, &rem);
+	if (rem || !ad9523_pll2_n_div_valid(n))
+		return dev_err_probe(dev, -EINVAL,
+				     "No valid PLL2 feedback divider for a %llu Hz VCO\n",
+				     vco_freq);
+
+	cfg->pll2_r2_div = r2;
+	cfg->pll2_ndiv_a_cnt = n % 4;
+	cfg->pll2_ndiv_b_cnt = n / 4;
+
+	return 0;
+}
+
+static const u16 ad9523_rpole2_ohms[] = {
+	[RPOLE2_900_OHM] = 900,
+	[RPOLE2_450_OHM] = 450,
+	[RPOLE2_300_OHM] = 300,
+	[RPOLE2_225_OHM] = 225,
+};
+
+static const u16 ad9523_rzero_ohms[] = {
+	[RZERO_3250_OHM] = 3250,
+	[RZERO_2750_OHM] = 2750,
+	[RZERO_2250_OHM] = 2250,
+	[RZERO_2100_OHM] = 2100,
+	[RZERO_3000_OHM] = 3000,
+	[RZERO_2500_OHM] = 2500,
+	[RZERO_2000_OHM] = 2000,
+	[RZERO_1850_OHM] = 1850,
+};
+
+static const u16 ad9523_cpole1_pf[] = {
+	[CPOLE1_0_PF] = 0,
+	[CPOLE1_8_PF] = 8,
+	[CPOLE1_16_PF] = 16,
+	[CPOLE1_24_PF] = 24,
+	[_CPOLE1_24_PF] = 24,
+	[CPOLE1_32_PF] = 32,
+	[CPOLE1_40_PF] = 40,
+	[CPOLE1_48_PF] = 48,
+};
+
+static int ad9523_lookup_loop_filter(struct device *dev, const char *prop,
+				     const u16 *table, unsigned int size,
+				     u32 val)
+{
+	for (unsigned int i = 0; i < size; i++) {
+		if (table[i] == val)
+			return i;
+	}
+
+	return dev_err_probe(dev, -EINVAL, "Invalid %s: %u\n", prop, val);
+}
+
+static int ad9523_parse_loop_filter(struct device *dev,
+				    struct ad9523_config *cfg)
+{
+	u32 rzero = 3250, rpole2 = 900, cpole1 = 0;
+	int ret;
+
+	device_property_read_u32(dev, "adi,pll2-loop-filter-rzero-ohms", &rzero);
+	device_property_read_u32(dev, "adi,pll2-loop-filter-rpole2-ohms", &rpole2);
+	device_property_read_u32(dev, "adi,pll2-loop-filter-cpole1-picofarads",
+				 &cpole1);
+
+	/* 0 ohms means the internal zero resistor is bypassed */
+	if (!rzero) {
+		cfg->rzero_bypass_en = true;
+	} else {
+		ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter rzero",
+						ad9523_rzero_ohms,
+						ARRAY_SIZE(ad9523_rzero_ohms),
+						rzero);
+		if (ret < 0)
+			return ret;
+
+		cfg->rzero = ret;
+	}
+
+	ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter rpole2",
+					ad9523_rpole2_ohms,
+					ARRAY_SIZE(ad9523_rpole2_ohms), rpole2);
+	if (ret < 0)
+		return ret;
+
+	cfg->rpole2 = ret;
+
+	ret = ad9523_lookup_loop_filter(dev, "PLL2 loop filter cpole1",
+					ad9523_cpole1_pf,
+					ARRAY_SIZE(ad9523_cpole1_pf), cpole1);
+	if (ret < 0)
+		return ret;
+
+	cfg->cpole1 = ret;
+
+	return 0;
+}
+
+static int ad9523_parse_channels(struct device *dev, struct ad9523_config *cfg)
+{
+	/* In enum outp_drv_mode order, starting at LVPECL_8mA */
+	static const char * const drv_modes[] = {
+		"lvpecl-8ma", "lvds-3.5ma", "lvds-7ma", "hstl0-16ma", "hstl1-8ma",
+		"cmos-true-true", "cmos-true-complement", "cmos-true-hiz",
+		"cmos-hiz-true", "cmos-hiz-hiz", "cmos-complement-complement",
+		"cmos-complement-true", "cmos-complement-hiz",
+		"cmos-hiz-complement",
+	};
+	struct ad9523_channel_spec *chan;
+	unsigned long mask = 0;
+	unsigned int i = 0;
+	int ret;
+
+	cfg->num_channels = device_get_child_node_count(dev);
+	if (!cfg->num_channels)
+		return dev_err_probe(dev, -EINVAL, "No output channels\n");
+
+	cfg->channels = devm_kcalloc(dev, cfg->num_channels,
+				     sizeof(*cfg->channels), GFP_KERNEL);
+	if (!cfg->channels)
+		return -ENOMEM;
+
+	device_for_each_child_node_scoped(dev, child) {
+		chan = &cfg->channels[i++];
+
+		ret = fwnode_property_read_u32(child, "reg", &chan->channel_num);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to read channel reg\n");
+
+		if (chan->channel_num >= AD9523_NUM_CHAN ||
+		    __test_and_set_bit(chan->channel_num, &mask))
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid or duplicated channel %u\n",
+					     chan->channel_num);
+
+		ret = fwnode_property_match_property_string(child,
+							    "adi,driver-mode",
+							    drv_modes,
+							    ARRAY_SIZE(drv_modes));
+		if (ret < 0)
+			return dev_err_probe(dev, ret,
+					     "Invalid or missing channel %u driver mode\n",
+					     chan->channel_num);
+
+		chan->driver_mode = LVPECL_8mA + ret;
+
+		if (fwnode_property_read_bool(child, "adi,divider-output-invert-enable"))
+			chan->divider_output_invert_en = true;
+
+		fwnode_property_read_string(child, "label", &chan->label);
+	}
+
+	return 0;
+}
+
+static int ad9523_parse_fw(struct device *dev, struct ad9523_state *st)
+{
+	static const char * const osc_in_modes[] = {
+		"single-ended-positive", "single-ended-negative", "differential",
+	};
+	struct ad9523_config *cfg = &st->cfg;
+	struct clk *clk;
+	u32 val;
+	int ret;
+
+	clk = devm_clk_get_enabled(dev, "oscin");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "Failed to get the oscin clock\n");
+
+	cfg->vcxo_freq = clk_get_rate(clk);
+	if (!cfg->vcxo_freq)
+		return dev_err_probe(dev, -EINVAL, "Invalid oscin frequency\n");
+
+	if (device_property_present(dev, "adi,oscin-mode")) {
+		ret = device_property_match_property_string(dev, "adi,oscin-mode",
+							    osc_in_modes,
+							    ARRAY_SIZE(osc_in_modes));
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "Invalid adi,oscin-mode\n");
+
+		cfg->osc_in_cmos_neg_inp_en = ret == 1;
+		cfg->osc_in_diff_en = ret == 2;
+	}
+
+	ret = device_property_read_u32(dev, "adi,pll2-charge-pump-current-nanoamp",
+				       &val);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to read adi,pll2-charge-pump-current-nanoamp\n");
+
+	if (val < AD9523_PLL2_CHARGE_PUMP_NA_MIN || val > AD9523_PLL2_CHARGE_PUMP_NA_MAX)
+		return dev_err_probe(dev, -EINVAL,
+				     "Invalid PLL2 charge pump current: %u nA\n", val);
+
+	cfg->pll2_charge_pump_current_nA = val;
+
+	ret = ad9523_pll2_calc_dividers(dev, cfg);
+	if (ret)
+		return ret;
+
+	ret = ad9523_parse_loop_filter(dev, cfg);
+	if (ret)
+		return ret;
+
+	return ad9523_parse_channels(dev, cfg);
+}
+
 static int ad9523_probe(struct spi_device *spi)
 {
+	static const char * const supplies[] = {
+		"vdd3-pll", "vdd3-vco", "vdd3-ref", "vdd3-out", "vdd18-out",
+	};
 	struct device *dev = &spi->dev;
-	struct ad9523_config *cfg;
 	struct iio_dev *indio_dev;
 	struct ad9523_state *st;
 	int ret;
 
-	cfg = dev_get_platdata(dev);
-	if (!cfg)
-		return dev_err_probe(dev, -EINVAL, "no platform data?\n");
-
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
 	if (indio_dev == NULL)
 		return -ENOMEM;
@@ -1077,7 +1368,12 @@ static int ad9523_probe(struct spi_device *spi)
 
 	mutex_init(&st->lock);
 
-	ret = devm_regulator_get_enable(dev, "vcc");
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies),
+					     supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
+
+	ret = ad9523_parse_fw(dev, st);
 	if (ret)
 		return ret;
 
@@ -1102,14 +1398,12 @@ static int ad9523_probe(struct spi_device *spi)
 		return PTR_ERR(st->sync_gpio);
 
 	st->spi = spi;
-	st->cfg = cfg;
 
-	indio_dev->name = (cfg->name[0] != 0) ? cfg->name :
-			  spi_get_device_id(spi)->name;
+	indio_dev->name = spi_get_device_id(spi)->name;
 	indio_dev->info = &ad9523_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->ad9523_channels;
-	indio_dev->num_channels = cfg->num_channels;
+	indio_dev->num_channels = st->cfg.num_channels;
 
 	ret = ad9523_setup(indio_dev);
 	if (ret < 0)
@@ -1124,9 +1418,16 @@ static const struct spi_device_id ad9523_id[] = {
 };
 MODULE_DEVICE_TABLE(spi, ad9523_id);
 
+static const struct of_device_id ad9523_of_match[] = {
+	{ .compatible = "adi,ad9523-1" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ad9523_of_match);
+
 static struct spi_driver ad9523_driver = {
 	.driver = {
 		.name	= "ad9523",
+		.of_match_table = ad9523_of_match,
 	},
 	.probe		= ad9523_probe,
 	.id_table	= ad9523_id,

-- 
2.56.0

