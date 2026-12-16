Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422536;
	b=EWo10H3lE6QCLEkKvg1DuqaYKsQF+Myb/NDtwIOoL+tIEoSXxM9Z6Tn4NNWcY4mcaDku
	 P3jterCssGNk2Ur3rGnzpbQnHmeLevNZYqNmg+dlWj4DRhhXLc+snXly9vq/yS+apAi16
	 beoZ0jeLgrq67MaE/2hk6dIg8EnwQgK3aqDO+Ht5PupvL5YGVaXeY3y/qQXYgN7cGAQ9m
	 7D/0ZBNG0skjuoUuNYr1Sdnxv1V/ysJM9+pHIAzehF7inSdwyvAQw6NoiE/PE7K7N8gp3
	 D5IGIisGKEH0tholmHvnT785avdFApqgNt/enE8x/7gWmxWHhbosKUx1Nt/Hfd5q1PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422536;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=;
	b=BEeFl1XPVsHGXTdl8IceAFuVrf1ipNrgiQOcrYCAyht99EO18XeeroXNdK8QEHkIUV60
	 1ooeGsUWrTxUbIo8WeGIclEAal+sU57hzJqhpy7BszrFG57UO3YedN3TF4ThZxphCJ4ng
	 NrWRQKMxmDrTH/yWKPATjmxxKBQwhjcb96lN8q2nI4r2iNvifza8WjQGhV6OhcDrLGs7M
	 cZJy6kJbB5F1jNlhbuUZqO6m1dAaxqVRs2HHahuox/d0YAtFP1HiAzv+xP8Q6i/kzhTdh
	 txPCVxThHklRFSgsbBqqpAb5UCajdzmVIcjItWKLg1hfGwucK/k2Swb6qJVwv51CMhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="Iu88/Ese";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n4YnYLXp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67BD606A321;
	Wed, 16 Dec 2026 12:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Iu88/Ese;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=n4YnYLXp
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd4EL1092764;
	Wed, 16 Dec 2026 07:02:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=; b=Iu88/Es
	e3rUBdxYriUynmc/WxBW/TipAag+JHLlRqRWpFsOivSLH+fMd0LQ6+pZkRD7OjXx
	ealo91gFFSvk4xzBFa91+8U4NPWWuKkWmzadFAVFRBwZ+vWpoInROlk3Hvh4M5HR
	aemeY6RWrKmtsTSNIT4yWt6gYqQwOS4VBRrN0/STUoS7DTMH+dicgRc59pxmVGx0
	qIUGQYEkd62e2Ysfv5/B6k8NZ7iCGQeV5idg201Gz4etQjwEEXtMehH75OiJVRhQ
	jTZ1Qm+ZcsBKAJleSAL5GApVMy/KJ9azUYJWe2QX68R6b9EgZUTh2UvNRk0ZUdYV
	eItIP6xuPP/kGTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Si0fr
	tTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=; b=n4YnYLXp7SwbnlqRSG0C4
	shga9e4rDC7hiTmjXeWOxT4rsvTWxdoqH5R4dk8e2bi9coIWAF608iW3DsiS8wlE
	KMSG5Jyt2BKjs24TOQNaQXNi7kvGlrcI0Nl7kkyO7wqkx/gIfyd6wHM/kw2dD8ph
	55gsHxWVCFV+49b+LPPcvriPpTJQqvcVdqDkM58bbEDq/kkv1I+/py2yPI8lyba5
	/GzyQqm3o2snkKW3lJV4hRRpddP313/ckujnqpYwue/GQhpt8P/wkkNCUltAZzmE
	82TGOcjz1xUMgQt3ATWF4OGj7kpQqWJR6jDDpAYmh4LV/WfGuxLjqtlUOD1wFzpL
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c48ux-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:09 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ol77+2fEfTjR5V6RWwYw8hYVBCjGP4fqfByDxHtjQso36+AiR9EjjKh2CvSuOfRC3OF1pGG7FYVtB3THiqx2Hep8U8i49dxAGyfl2i+JHogjt7wtqJnT7omXoidt/uocmK5zA9LbwBY7puyDvLQcEReJ96TddTeHTOqWjBMHHqCnBVoyIXJF3GPHDcfq7OENh0vsIQMBEepNyErVC9c6eXs2J7Vj6KCyX/oJKw2WkQGCJhy/votwtfvsm6/jGNiTuUaE3PAkhucXvQW4eD+YLAM04nOUnEoYMXpHInbbcspnaKL2DNYQqkqqceGGdiU23RMC2JOv/PgVVGuLiNsrxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=;
 b=rKLUuML/0p8qerO7BTDhyuizIV1l1lqgp2HdJKUo+NVUpfRx3WwjQMxlCTNBxCwHt3HXSa0gpoYordDSoyx1pZsaF/s+5tpudYmL29/3HBBBkbm1emkXDJU43gW8X+/XUh+mQzOY4ORDKw7Lhtg8CBYHKWman6m2dI4mfd22dNNIU8agVKbDPZx9e3sT3MC3RZJImlOO/6bHyb8BYMQ6P/FTBATFIHw3WoXlBa1hPFngNXMSDu+tfu7teRqIafcK2ccTQ+ISaCWnzD46y6QEBwyRqdTsWn5Q810cpIxrE0aWfj2dtTYNCRxQnIHv3RrcSe7vAM1db88TdOZrCZIe6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:07 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:07 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:46 +0000
Subject: [PATCH v3 3/9] iio: adc: ad7793: follow IWYU principle for
 includes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-3-4c998810324f@analog.com>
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
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=1535;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=glW47VdPwPZ8X7GjezOvIPvlHyuw+Acv77z/B3wEAJk=;
 b=7+bCcf/jvkfmEMbTy076JY3koYa0/H2Ws7yxnWsml79EmpJj9r6f0so1J91EpWm2gbK1tQx2h
 aJri0Uzk8XqAbSx4hvBZd61tfrZJxZsTP/lnX2n4/DKAz4CjhqetVw6
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0021.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::14) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f53fcef4-baaa-4858-4cb9-08df5b6c6804
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 URML7ntO5E6W9qGIXhYHMYKW1AWqpH56T+/IyfX67ENCVpXaQ4yILOpAn9p+Ep2aJGFtR1DhzZNwz/m8XsEAWul9W0rDGLjw2SG67sBDuCRRrSz1bbGEbolw3tiL3YoWBwmpG8StGkDrrvbsYy4sj33lywewUwIppX3BVVid/T3K7gTB6u8/2xbdgeU7oQMAK0O16gYMM4Nlb/Jd09RzQBU53S9stVDSFoHM/t3n05iFA4ZR4GWgYhFLQO/y87fnAeglrm5OnPlCwQhX32zdcsT/7rrefD89v2E2lQDHXcF6tcDu8QXVxxv3CEDekk8tCLIf3ACewRQrVRheGfbDn7Njky/FmSRMfrdf0jvzPWT4OKa1v705P35Xhj5DcziE8T+8G2KjABGJcUMo785tcjeNRk4bUqJoiy/wDE/lp+BJ1vW9k3H+UhIOx68B8GBfOAFGuXxZkTQdAsW/+ejA5jaTrlWrTHDKy+9R04iQKDawJIY+bDhbGmZDL1+hiS4HfOrkDP1z9e/BojNyH5T4/l8kttenXhJI2OtcO7OmFw6gwdROZKxqJ+SBavB+8HWCGBMtXGMvWpVNP0bhil3fT4BsmCDaAYCiYmCnH0xWqe2QeS6KlywU5mUdcAJcSSkTsVgkdaSyV5f/MBaMnwJCcOXzIUUtPSktC9ixABGxHcA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UDF4cmRRbXNkSjBFN1owZ1BKVWVnbDhNVGFVSWVIYUdVZGgvR0tvMnNkTG1Y?=
 =?utf-8?B?K1huUU41YmtuMkliMGl6SjBzbHpvSy8wTnBmVVpJeWltSEtka3NER1RBZGR2?=
 =?utf-8?B?U1V3d3FiSGs3d0JrbFgvbXh2QkJRWnpGZ2pvU3RveWViTDFYaUFOSEVwVXBN?=
 =?utf-8?B?NlkvU3B3d0NxRFRSWUxlZzRUc3ZSd1c5R0VVZVRoOTBmMkNCbXF3UVhRaDQ5?=
 =?utf-8?B?cUR5YnJ4dnVaUG9reWtvZWVWUUlmdTJ0ZWVaNHZudmhkYVBKRFlYK1FtWTV4?=
 =?utf-8?B?Y1VLRnJUWk9pdTBrL29Ed294Q3ZPTnlsa3I4SG1lZVhOb0l3aC9nNlgrd1Z0?=
 =?utf-8?B?VDE1VEFkelNzYzZQVFVwTmlDNGZiS0VpUlFOaGQzVTlZOHZCSi94MndUYmRU?=
 =?utf-8?B?cGNCSWJIVDcyKzBTMWlIeHhvcG9ZZlBEOVVQOVVQMzBxSHJGUWNwVEFmU3Y2?=
 =?utf-8?B?UEZoeGF1dEVsenp6b3dkZHI5NS9zVkhJYmNYK1VUeEFLYTdLSWRPT2ppQnQr?=
 =?utf-8?B?dmFhL2JkajlDQlZrVTMyTmQ5TG1hOFhJSVZQYnliUnZXeUkxVzRNTVdUVTFK?=
 =?utf-8?B?Sk9SWFNHam92ZDA5YXc3NmVuQkE4SkYyeVFQeXltZHlsMnRtSUpKRVRpZkM3?=
 =?utf-8?B?S3haNktwU1NWVG93cFNWNGtHWXl1SE9RcEd6KzZFRDAyeWlaOFJxajV2SkNh?=
 =?utf-8?B?bHA3dzVsUTQrTjFNTnp6a1BxZGhOZCt1ckpKVVoxbXcwVGRUTU52dFo2Ly9u?=
 =?utf-8?B?WTIwWTdNalZEZHZZMEVqb1pxbW9vNUFRazJTNlA3UTV5RHlqUGlvdFM5YVVw?=
 =?utf-8?B?WHY2NjZyQ0dLblBid1NqVzh5bGtXKzVYbzF0M1ErRFBxOWlWcnZhcTgwSVhT?=
 =?utf-8?B?azlVK0M0MEhZQXJ1a3h6a3hiWDhyVm1reURUeU5LTG5rWWM5VWNCMzZxVElU?=
 =?utf-8?B?OGQxbGhBa3dvYXFDcE8xK1NFeWhVcExudFBpVFNzQjFoT2w5RDIwOVIrWW52?=
 =?utf-8?B?YWIwTllyczFTSDZ1MXBYMEd0RFNaNTJzNkJ4KzdVa0tLOUVtT0xEM1FSZTVE?=
 =?utf-8?B?L0loWFptUGlQNGRwTzBmR1NMUVBkeDg5NmRYRlBzNUtwM1UvbDFzMXd1OHh4?=
 =?utf-8?B?QUdnVVBpbXJHWDZ6dStnbCtEdW1UTEFJbXFuVGpFS2VuN1I2MlRkck1lTUp0?=
 =?utf-8?B?RjBUd212SURPK3RDWXFtRGptNHQ5TWtnMlozcEROcGdsT3hCdzFWS3hYV3Nl?=
 =?utf-8?B?bEM3VGNtam9ua29JdjRlWEpVODRvbjNYL1ZBeDZFY2IyOE50NG9Gb0ZUcWw4?=
 =?utf-8?B?TEtuUExJY1J4YkxEd1ZUWFdEa3dqcGIzKzVLOVkyRzdlaVljV3hrMnZIa0Zk?=
 =?utf-8?B?T2M3RGhObTQvOVBMUWdhdGZYQkZkSEJhYTVidUU3bUlSdWFNUDFENmU1K1ZL?=
 =?utf-8?B?UFNZSEZuRUVpTFVjeXk3dklnYTcvZlRrMlFPTmhpdlVpSDN4dnk1cjkvVm5J?=
 =?utf-8?B?bEV6dnhZZjRHdXlIZ1RPN2k4QytzeUxPY3RIdVB6ZmRmalJEVXFhZ1QwREJR?=
 =?utf-8?B?MlA1V1dXNzZHVFEwSXB1cVJZdFNKOGhQZUZianlBVUNnRFNTNVlZS2hrK28r?=
 =?utf-8?B?NThZbDRRNzdiM1djZnVPOTRURHFZbFpGTll2U2lyc0RGSXhUMENRL2M1dCt0?=
 =?utf-8?B?MnNJVEpFeGpFR29jK3Y4Q012bGh3NmxPQzNMNUVlc0k2MjJkckRlMnNlRnZQ?=
 =?utf-8?B?dmlnWlNhdjNnYmw2Rjh5bUU1VW43ZmxWakl0Q1QzZU5GdUIyL3hFN2gwQWtz?=
 =?utf-8?B?WEQyWlk1RGx4UldkRzhTcno5UW5JeFl0OC9BRFJiOUdYbTlqL1B2dHBHdnJ2?=
 =?utf-8?B?TmZ0dE9BY1hNMFFQWExJUXUxY1lwYlhGVURMR05HRTVDNWJGcGhuN0tXTitR?=
 =?utf-8?B?TzJ5V3pKd3dUVGk3dXk1RmhPRk9uNkkybEpONWxoL0hVN2k0Qjk4Y0oxSEpB?=
 =?utf-8?B?czBObmVpTFo0b3JWY0VzMVAyS3I2QUdJbVBjWWV3QUJSNDFIMFNMaVVoZ1dQ?=
 =?utf-8?B?Z201OUxFdXVFcDVrRDBNYmsrR3JwRWJDMlZSTE44UzhZaHpPTDZUV2VaRCtj?=
 =?utf-8?B?Q3FvQWVQR2piU1Z1TWtXM0xrUkl5Uys0QmZ2dnJoYmJJTy80cTdTUXVYWktE?=
 =?utf-8?B?RzRTV3ZxVmF0MHRER2NLTE5pYTg5UCs4RGI2d0Nmd2lzdVM5TlZxYVhvdGEw?=
 =?utf-8?B?TTROTi9ia1hwRFJ0cDhNSXVYOGxhc253WHpVWlpmSDhWNWI3cnFzVGFwRXlN?=
 =?utf-8?B?eUY0eEZhQ1h0ZGp3VlZpNzhDeEFZYndyU29UNWkwQ0w0dHF2aXA5UT09?=
X-Exchange-RoutingPolicyChecked:
	fSVsfVOXK+0IbMrHpZHWYumQ+hh6Nn/NdMA/DwQH4b5pm7G/vw0uG2Hti+sx/SIjfRrLqD/qXnYo0JTItCiiQ1ZsDmq/XPF1jW9FK1fA4W29HN6xDVQmpGeSjAjr3rJpFxDV2MYbd5BIyG7fOY7HvSEA3aj6ttbg/aFbYDoc08c4PV2R5bMHi7j5lICE8kxWpul1nYDc7oFsG+3WcMLZ67YuHYAc6KkEs8Sj+9T47Tqm8rJ+hsqar1yVatTUtY353YU0cECjzb147e3XI82lrbOxZE7vkNa7qWSYDeUeo88yO+ZtqdKyXXEdrRiDuCuC3GpAkNrXyF5J6l6+0e+1Ew==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f53fcef4-baaa-4858-4cb9-08df5b6c6804
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:07.1624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kXWoKdciPpR+xosDCbasmSX8+sikukoFEd2T22qIqfa2vPrSPPGUd9xFBwhBKWBMcZTKYFxg5HUrMJuRgEZDHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9IDWtm6UsKdb
 d7/w00QYCLac0680z0Fo0Dguo8jrhU5PQ7zXydf8eQy49UdnrajFaXBdNe/3aN7EJOLDiZTbusx
 ohRGV3FYuDkjRq7CVNebguLJN0Y4zQCVdp0NkaChH8KJ1xist6ASNBJw3dIIGqqJN+4td3cnNOo
 1l5CC9cSEu0OfTIU9W0KQr+8s5n7mfzVP68+UMA+gYl1fi3SehWbnSI3vlVohiiDlPOxC/zwPNp
 uLx7tdyRIqq5Z8+IXPulUoGvcq7k3QAoMVvUGMsztwI7rRl1lFN3tPoteieaAJHbXQI8cC837cK
 93l2nYihEuPL+Ds3sj09z7kjI23ETKXzdrKrBL37uwdMJTkiUzGhJZkydOxrydAP/R56/sO/Hi0
 kIgbIgXyNGQ34Lzf57KEXzD8yuTYEA+kp91RiM8l+omZE2+oYhgDPfgE03qPYGyEUCc1gsUAvev
 E5CN2NOhka80ZnvFAVA==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b227dc1 cx=c_pps
 a=YlXwlwCmDr4vNaLG4mezpw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=-ykClsxyt4zUESVXeroA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Zv6o66IxNLKRUcra6NiZ8xLhTa6gfE4F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyApkO9+RiJ6t
 54Pf77xqJsaxF8+eh4CtTUqsg+rNaqf58tzmZNr5vUN5/wIsfzwoGQ/hd7EZluChmB5ymo+WoKX
 2inkY2hjlItSKodob5IvxgMOgtweySIKxjJBAJwGZC3jRZ75kkeS
X-Proofpoint-GUID: Zv6o66IxNLKRUcra6NiZ8xLhTa6gfE4F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

Follow the "include what you use" (IWYU) principle: drop the kernel.h,
sched.h, slab.h and err.h headers and the IIO buffer and trigger
headers, none of which the driver uses directly, and include the
headers that provide what the driver actually uses.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 14514489ca3e..ea1714cd973f 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -5,25 +5,24 @@
  * Copyright 2011-2012 Analog Devices Inc.
  */
 
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
+#include <linux/dev_printk.h>
 #include <linux/device.h>
-#include <linux/err.h>
+#include <linux/errno.h>
 #include <linux/interrupt.h>
-#include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/regulator/consumer.h>
-#include <linux/sched.h>
-#include <linux/slab.h>
 #include <linux/spi/spi.h>
 #include <linux/sysfs.h>
+#include <linux/types.h>
 
 #include <linux/iio/adc/ad_sigma_delta.h>
-#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/trigger.h>
-#include <linux/iio/trigger_consumer.h>
-#include <linux/iio/triggered_buffer.h>
 #include <linux/platform_data/ad7793.h>
 
 /* Registers */

-- 
2.56.1

