Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422600;
	b=QL6qk3xxnLnvy0G7hsuX8f1F8JM2TrJQVrN71V87AQ8hv3YjPel5lXz8AvA4jp7FZLTD
	 24fYU7+bzdkp0O63NvVDx+OPXQIEWj1u5qCwqjhcDM8le9dfHg7BX5ECqiQF2L16s/ZdP
	 FsI7plt+v5x4cozUW/nhrpfx0wezwj0rkzveNNKrYqP7n3DzE3oXeNvqaQKNsCkvAv+mQ
	 RqbDSYtt41ol3Vnvv8v5mNfpwPkoo5HzYLMd0cXRIB5xeKCnzrOQzc6y0deNAMF/BtzmE
	 ljzGid5NQMZVDxZCNR+NxzMUD5WuufA8eckFfzOGc+92Q9hiOdWecF+sVhDClNkikaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422600;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1qW+6uodVSDVDhBU7tANAe/D2FIvRTEzJteVNqMpB5A=;
	b=xLNSJ2BDlZg6DShdiK6tYsuDLgSoyVF0GIoWl5Nj+/mMmPyALU1WlR9asX9Gz2oKJZ+f
	 T6PT3ZRZiOdDtusmxuP7tzKIOurrVQiA1boAV/PhrEYWDnGLynvZ58UPBniiZFh58N3rQ
	 KkS3nU08lTEpbKOYiVQt3cBJuS25eB5d0osODiUvSGMvonCjJfVsOG/nVgWAmuiuY1y08
	 MxDeYuwe7hi+TO3g18liprT+afjcJK6S3PodflxzrX7H+/yv4MjqxmD76ep8e7Yhz53lY
	 BP4USHIdyOKWMyNMZGwR3nquqS4hmFpOK949Tg9vYPbZn+RmPepGcZZ1dg9W/zar8+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=h94Yxgmj;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=J438LJ+K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A38D606A31D;
	Wed, 16 Dec 2026 12:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A38D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=h94Yxgmj;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=J438LJ+K
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBe809425743;
	Wed, 16 Dec 2026 07:03:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=1qW+6uodVSDVDhBU7tANAe/D2FIvRTEzJteVNqMpB5A=; b=h94Yxgm
	j3FIclDZgR1eKcEdybVuKS/xczcbOOPXvHoK+qdlwOO6yVItC9s2O9u34BzUIPYY
	CaK4Pl8+uoLLU7y7BaE+gOdEYQT162lt07Ch6UnPCsU47NtyAGsXSrzeUFQha7yy
	rxoSV2Dio0QOE6AmlLbrF4O2om+Fgyv7BIM/7HBWYnE+W01Qwn3ic+mfzMkofeeW
	F1axn9ybMJ05GGM8qRpCNyYGRsHtehd3XSQ6xdTMg4Tp5hQqFS74YIJ+TC2rebfs
	uDZKCPIbEJwZ1iILhnB+EfreBwOhNXaEciJAwiZLSdNeTmnuL6uYxnzACHYE+qr9
	yrATyEB3swW1e0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=1qW+6
	uodVSDVDhBU7tANAe/D2FIvRTEzJteVNqMpB5A=; b=J438LJ+KD0+mg+Ct5kCS0
	duk4EIyBlyITSQyWdA+j9TDkhzaMwj98oRzKocLiBHyPVFn99E+crPAa/jYlCoV0
	aRYsUYG6S6i0fvJNRDNP+SU+wzdfLA9d/XRDGk/I6YihisIqwMKsJsEh5Ci2pQVV
	zMALRMbcDKkCIZ/WPjj266+VirBYjP41W7ZzwijNaFU6YPe0WGs3gVaS3vWYoJli
	AlI8o8QpG+llJFMcTuw3E0r7DjcfKUxLg4D+UTz0UzllVLKlvDXadraJPmL4CnJF
	f6eGkncB+PkySr8Kz1V91L7vWZ9e2d3vaG/pIQmJgYQZ+2iF8AE4uDICkmJCFAzb
	A==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011037.outbound.protection.outlook.com [40.107.208.37])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfq8bh-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:03:07 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B542f87Q0GQQDFi5BFy1TV6sVKCH+XAvoEZm+EeWJmoXGZ8smZv2D/AqOfLVZNy+xJMBceDW20cHb+RHFqX+YHOCLn6+9oV1OlrLTr923rx7p5qajhZPYQ/sNJgVXqW4AK96zE5vxi3SvWgpMJnZuuQlFk1YFvhpWqkGf1VY7LECvsb9cg/Cln5g8vC6niJpn6k7OklLAuGAKrxaUCNiwrJtVOebSrFqH8RSfmmEyVLrUzKjKVz2aO3HWrDaG8C2M7l+yjd7b5Tc9vy8NLUBD3i3M8jzDwQsYTOqdbIB62kMpfVferTLDxmw+89j9VW7q4aYwsYfpN64kN5XI4n/QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1qW+6uodVSDVDhBU7tANAe/D2FIvRTEzJteVNqMpB5A=;
 b=dX00AmJANMTbVf1zcOjwwT/jRs5lzXZzgnVbYvh5d1eMPxP4i/BbQoD/tw8zUWM6hrtIov8ei/zxMW6p29TLr5lKlUEl5sqCT+VTgOnRWJVs8X4cQVHx4F4R3Bp41L3aVopn2o0P8+b/ifdI8RPojOZCT6xUMpEzvgCDIGMxJGkrwuv2oJRuCLX/vsxBj1YccV9tCtUNrz7xknMgZS1NbS9V4BP6rFwrRrjN6+JrslBwNrFLpfVbDH9sZ75r4ZiIom4V6qYEib9rUgs3GKIe+Z3xz+YSN4fwHg1Aw/3Zczf5ShSd7kxtC00BIFsn6bQCW+3y6GDeCB18bB958ylqlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV0PR03MB603233.namprd03.prod.outlook.com (2603:10b6:408:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:02:26 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:26 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 12:01:51 +0000
Subject: [PATCH v3 8/9] iio: adc: ad7793: drop burnout current support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-8-4c998810324f@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422508; l=1774;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=tiwNuvzPwB+6jONLuCjpuYeAO2x7duMQs3UehiA4p3w=;
 b=0PkMDUpqynVmCvsgTu2m6g2GLz9XN2H8ZGuyd+k39GHBG40Cj+hP8YpM3QuJxVuxuwg4l9S2u
 j1cCupB3G/cC+k+3e/aW0TJShUwHOxIlnvaBR/tojQviJ3zhmeCU1Tc
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1PEPF0000EF56.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::744) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 10aec2c0-2136-4da3-7ed4-08df5b6c73af
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
 So5wA80CGagc0uCuWQTNIAW+Co+FG+Kilm2UME45PFk4Asd+oO8IhINdXPs4cFV/arvSZPa1Chul2+DUuG/Lc4/Np5AqPQy6yXt8i8mdkhd0PqgM3qmXX/Vmb7G7F7Lz5/EDXqPmFvBbI2HP0fWhkwIOwp/sLZjX9tWoDWxcz3L0sOXomHrQVdWv+rngEIOTVcmpcSg2L66b9H3nSLPb7IeVwyc++V3CbRhBDUTbKTB1Va43X9L1eZQ//NOwGpJrGk9w2MdDjFuzAjkgyy//ZyvXnVySAPPiJNF1BqSivAoyY6AyY8MCR9foMs3cn5dct3lBFUylqgiDSchGZLZjKaAHCSRkPerLyisJVn4q1w2N978HtAzsmgES0/IcCFDOgceuewMIaLw7VyodCOJTummNTrfhia3ZJokPtW6HVmWtId5fqiQ006qmFETwpUvSL/fKGDkNRUilRsFrCZ5oUYa9tCt12qN3hpzzfuPDQ6Nfm29tmC7tu3LA2BaKFPK6oD1CgolPqprJ9C+kRoDVS6QWVo9fB5ibJyyOUk8jNnfqH/AYSrFSzF+WSDDvV7AsA7Rfz9L/5JpGVNfFN9mKshHXIWWoywOsUYJGKJZo9wKEvq4hM3WYUyacJX3W6Dya6TzNNj8zmDF45x5W4qFhoMWOyapOpA/87lT9WV+eraw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dm5wSGV2M0VydVlZamdxc3pWWnNIMzdhenFJaFZodDNwUlBEcWtTY3E1Yjlk?=
 =?utf-8?B?SWlVNDFZUWJYdFN1Y0lqRnZsdlVqZm1TSTVtRWRic0RjVTQzT2VJUUJRcE5T?=
 =?utf-8?B?Tlh1Vyt0eDJtVThPTWpjTmU2STdDM0QxSWdoeFNIOU5DSHJwS3Z2TmtRa0JW?=
 =?utf-8?B?b3BreDcyZjJ5Vko1Q3ltOUNVbGYrd3YxRnIxWWpiZERGUEYzZnJ1WXR4ZWdY?=
 =?utf-8?B?Lyswd1FjNy9oVGhKa1MweHp4SzYvS29weU9sUldUZHJKRENsN1lqWlZ6NTFa?=
 =?utf-8?B?aXlLMFNvemgyQTNuTVZ5b1lhekhmajJHZTY4N3JLQlh1aGN6N045QVE3Yi9D?=
 =?utf-8?B?YWNobDJMQUJQVVB4MFZIUCtXSDlrSlpIL0Ewb1hXdWUram5WWllIZWhGNTl5?=
 =?utf-8?B?eG5CaUpZTFNHbjJOSVhwTHpCQXVBVlFJZllmTmNlYUMyZUxQd3czTS82cEJF?=
 =?utf-8?B?SngxazFadFBTT09sSzE3MG91Z2pxbDRHN3hxazdnSFhpbWtFVzlZejNIUVRm?=
 =?utf-8?B?ZjVFdzlCaWxVSUt4Qm0wN2xsR2hWcFVjK1B4cHJmZXVwMENjNmRubC9vMjdB?=
 =?utf-8?B?L0VnZWVaZm40dDlCSCs4VXltUjZSSGs1WHhOemVPMnNZZW94YWVtZ0FvcC9K?=
 =?utf-8?B?ZDZMUGRYVEdnbmgvRG5zbjV3Z0doUzcvc1NXbkYzWnE2Mnd1bkdVbHhQbXMx?=
 =?utf-8?B?dDdhZUNZejV0Y1hrSU9iRGtZK3dnM2s3WDNqRWVwdWVVb2RIZHZrdE1zTVlN?=
 =?utf-8?B?ZmpuZHd4OTdtbmJyci9PVFUwbVBZaGJuSjZRa21OYmRwaEd3T0RwSCtFU1ds?=
 =?utf-8?B?MS9NVm02bFNFa2EzdG9kTkhLN1piTHU0TkdOcGFybkkrVjNMck54cVBMcVZC?=
 =?utf-8?B?NlVQY1ovV3NDb01FWkE5TWxBYTdqRmdVcHljQ0VFWDlzbVZDN3pMbEZscVl2?=
 =?utf-8?B?NXZteERBd1UycSs2aTYzdDVBaFZPb1N2OUFLWit0MXBhVzdFVk1MdjF5U0hW?=
 =?utf-8?B?SFhLODd1WjdMY2ZWRUREUDRXakY5b2Q5ZzlBVStXNkorQ2k1QUZhSUdsZzd0?=
 =?utf-8?B?eGI4SFNyU01vaERMZHEyK3JybzVxZDFRUGtmVUJ3eUxNbVBhMklNUExDVTVx?=
 =?utf-8?B?eGhMd2Z2T0dXMUlVRHZuZUJFNm9KSENvaVBwK2lCWU1Zb3UzQVg1a1ZPSlpw?=
 =?utf-8?B?aEZhYXNYZHRGMGRvNFVIK2tISUVKeUM2ZjJDaWhGSmtzby9iKy9MQjRRUmxL?=
 =?utf-8?B?QkszQ0lwQTZPRXY3YjYzdFFQalVrRkdiVkNQZEYwbUpmZE5ScisycjNZTWNV?=
 =?utf-8?B?R0JHN3JWUy9qeWc1SzRPZVU3WlBYaXc1QkJERHc3QnVsSDZpZ0xJckZXWVI5?=
 =?utf-8?B?OXUremJzVGUwZnE1S2FXNVI5cWNMQVhKU253N25KS0hITmtqK3hBbVAzTENa?=
 =?utf-8?B?elY0WUJCUW9XMHFER2l1V3ZYcVVYUUJKUmdtY05aODdzaUF3OUoxSy9oYjZ4?=
 =?utf-8?B?V2h3ejAxL05lRkdVZ1RnQWpIQkhPcStxUklHV01rV21MbEVhZE9TbklEbm1X?=
 =?utf-8?B?OU1aZnN3UVdnUnVwbUtrQmErRktJMEs3dXdhOFdQV0NkS1d5K3FRWkU3cTFH?=
 =?utf-8?B?a1JUaURUZWRGY2NkUmxnelp2ZWVsSlVjVlRwUHZxSG9DT3JRcStQdkFhMkl6?=
 =?utf-8?B?OWFFZFBhUS84RlFiUHRPOTdOcnRQTEhOUzlsT3g5UXZtblh5a1VwQXBURXBP?=
 =?utf-8?B?c2M0WWs0RXJleTBlQ0s3bjF3R3ZxTlllbnhWQ1NIaFY3WXdXaTFqb0ZKbXZO?=
 =?utf-8?B?b1BFdU9wNkI0cWViT3BkL3lRS0YzZzcxMzZqd2JJWE9Sb3IvL0dyTTZOMWph?=
 =?utf-8?B?TG5xblVnc20xQjNueDJ3TDV5blYxdS9rZFA5OFZKRWRQVFovbEtwTnNnU3NL?=
 =?utf-8?B?bnI4UGt3Z2xuRFFGSk5HTzljbU9JMGlscGg0SGdnTm1ROVBvQllPNnBUMG8x?=
 =?utf-8?B?M3hXbXNWVmh5WVhoam5JdzIxeFV6N3VuK2hXaDhidE5tMHVSOGwyZUlnbVV6?=
 =?utf-8?B?bHpDVkhxTko1T1FSbG1iZ1BEV2xSRUZheHZtQ3BGUm9ZYUcwMFI3MHE2bCtj?=
 =?utf-8?B?TzN1VXBzb1VaMmV1YXNidlpYMXVOSCtGczQ0NWh3Q3F3dzFvYUJyQm5zcjlO?=
 =?utf-8?B?aGtQSHZ0UmdqaVhsZFpiSWZncU1naHZ1V0tNaHhicDZFWTBsMk9pVXgwVFFZ?=
 =?utf-8?B?R1AyUUVJeXNFMng1SmNwNFVQbHVyY3A5SklnUkJPRWlSZ2JrS1djZWs0aVlw?=
 =?utf-8?B?Q0RhTFVXQkJiMTluNXpLajZWcEZQRjJjaFZxRGRCV2xPaGFwTGFoUT09?=
X-Exchange-RoutingPolicyChecked:
	AstGUJzXOOdpTM5f//ne1WdbFLo3mQf/bhyWXyWi1BPS5X+ZI0ymR7NGi3q1mnm3tQsQJXDIqo4xHHOv+DsxGQRXewWk4+6VGWy41FG6OCOZfpMhJqc2BVQUirfHJSzLM0l7CgeFckoVu9Fu6niSIeTkamKiWRGIl63e7fJOzNaX44twT1sOMUZwQ0b1jpWHu/uA4HUErqGm/XeJAWsxAhap25sCjwbuBS/ZeyiSr/ew1AOBzmzAvBtN7SOjqOoOlkjqQ21XCfkf/Hu5ua+FLID+BTWuZxnjupEfE1oDNKoJ41aPlHyl/eBBHonzqKQ9bLLvoPj1Hemy5hESDwLrBA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10aec2c0-2136-4da3-7ed4-08df5b6c73af
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:26.6349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rr84fWmOzHcXWxo33SuBlHuo4p1vr6eVI1R+GzvrgrOKbqYI9O6zt3iYvZ62dhv9Nb+LHspgSJH/f7FtskRxaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB603233
X-Proofpoint-GUID: OcG9oHFROJu2lJStya7D7C5CXvhzvLcP
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b227dff cx=c_pps
 a=9z8yexD6E2gW5LInT/Y/IQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=EumQmTSmxy5rOTnnCFEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OcG9oHFROJu2lJStya7D7C5CXvhzvLcP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX+mbFLi9zilTs
 3XlifKPLGCjHoRYlzebCZqWBul4nbznVnKvplTjsoAoVwTNenoDML3QOhE8bQpaJriVELrT9WSI
 RRx3Zn9jocqIE8x7rYtyfj3qXlq3Xw8bIRCRcMA1AJvbCuEtrJpyuI2yhpiem9lbTm5Qb33na3O
 WFGn589rt/53I3RsgyiD29OsSc9eHDakIxaLWZF4c1ceV28IbcoRr+MrcszL/VKgZs9ubF9Vk8j
 TH5ayIigoXMB5qWXzA4pFXKqsZWX8ALx7NCDz+F0MBiIusLa7864INI7+B3Thd85YscGTe/Cmyj
 +MYUGAZEX8Uz7CZOV+2teEQ0PcUq+1Ez/xSnuc5zDcn6MIIMqT0iVVb9dLLblPrs+iUdsze0GHK
 QCJ6b1ntzXVEszm6HENB85DqdgOXNLzC1SYOj97M+V9eVUuus90r5xHCly203aXOAXdVqUpRwWl
 4/JLQOc0phzQvH690jw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXwR3Ily72KpYE
 DDxoTVJ2/gBuLQtx4x+MxCPMjB+UZylD14uRheJu3FQ3z1RRaizZOXBzmCvQOXGuwA/TxULWXxt
 F2lLvEZeFi/2hv6sEwIWtQcp/HntjaPohvYIfmgOV54VXcbPU80W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

The burnout current sources are meant for diagnostics, to check that an
external transducer is still operational before taking measurements.
The datasheet asks for them to be turned off during normal operation,
so having them always enabled through the configuration is not a
sensible option.

Drop it ahead of the firmware support. The burnout currents can be
exposed through a proper interface later if there's interest.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 79e9acd2e023..d0f1f4fd14c3 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -216,7 +216,6 @@ enum ad7793_excitation_current {
 /**
  * struct ad7793_config - AD7793 configuration
  * @clock_src: Clock source selection
- * @burnout_current: If set to true the 100nA burnout current is enabled.
  * @boost_enable: Enable boost for the bias voltage generator.
  * @buffered: If set to true configure the device for buffered input mode.
  * @unipolar: If set to true sample in unipolar mode, if set to false sample in
@@ -228,7 +227,6 @@ enum ad7793_excitation_current {
  */
 struct ad7793_config {
 	enum ad7793_clock_source clock_src;
-	bool burnout_current;
 	bool boost_enable;
 	bool buffered;
 	bool unipolar;
@@ -402,8 +400,6 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	if (cfg->boost_enable &&
 	    (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
 		st->conf |= AD7793_CONF_BOOST;
-	if (cfg->burnout_current)
-		st->conf |= AD7793_CONF_BO_EN;
 	if (cfg->unipolar)
 		st->conf |= AD7793_CONF_UNIPOLAR;
 

-- 
2.56.1

