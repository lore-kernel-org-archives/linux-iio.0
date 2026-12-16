Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797433014;
	b=B3xP9ti5ESq/F0DSCTfY4eXLm4B8ved2GtHM2ItkhBUK9d6A2atWMps0Odi9mcumiosM
	 7qrjC9LJ8paaRZQQvejJ35ImtfF6x9XMMxpcx/9iIWF1RHZKiJKecM+PZrjTq5OhDs1wr
	 ipM7zp5rw4HnsIOR39UCQpO/bawXrfth6BfDXo+BOOKsxnqjqnTFEMGhDGFdQ6s7oBAFc
	 BagLDbz0fFUP0yaxsHaOupTU6/9ekxXOp5FOLYf4L/H8T6DlEcwsJPI758HPve61wQ+kU
	 5kYE/sK6xR4rv5bbXffvLJhBe91MYJdXRyFYctmffWIuvo6Lh0LaVxaKNCaZh6klNig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433014;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dO3WXnUi/Pa15XP+KQtaq4rAdnF+G4nZnKZ+3OdcU4s=;
	b=tsZMaFBrmQ8MXkbKTwPWY2EDj+b8G3R26EmKxG/fBeZM0Bu9QdQsdOOAFCl4gW2SofMF
	 /74fdM4zsRQNCFly65BilWjL31GYhorOT6OR+2Zn/GnH/ku0esJMWr2C9uSbTGup7vHkn
	 lIg70rfHkKS4Pw125bJwemed+xKwH1vetvpzgH5EJHqyWKE2XqGlIRdgUUObsBAT64YFh
	 dH8e4e01ybiJZG1gVl9+2JwsFzZVjVrW9M3/3SIFfSNCsp9O5mvkXf0TYQsuaYTeL7afm
	 M30wHMQwlbyhFb9MT8ejSL5FdJPb+JdiKIW1iKU5q+LiKMSqAxbyPnepq2f5+r9uM/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZvqoX5HT;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=YhqLiXuV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E04D606A32F;
	Wed, 16 Dec 2026 14:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E04D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZvqoX5HT;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=YhqLiXuV
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBedVs1240821;
	Wed, 16 Dec 2026 09:56:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=dO3WXnUi/Pa15XP+
	KQtaq4rAdnF+G4nZnKZ+3OdcU4s=; b=ZvqoX5HTLr5BEFjEM736mNTfr6iil2ds
	qrUVd3Hne/rkWyRCX6CjOmuychTLgcgnZyaHhQtbk7GJnNtSH8z822CVqlmog8d8
	eIVYmLPab7YVZlh1bLJqbD3uh5pqhWOaqygup4iR4rAiUpqSQ61MadPJZoiCT35i
	yD7QB7H7Foqg/7Z2TawuBSmqTEMinpGWytF0I0Sn3wpjYj3M1q7aH+dcQg6QAUDr
	IOq3OXV23IJaEuCQJddGp2OFn6Kt2YqJR8ScLdbTpAjOyYdA1XkJDj+VMyQqshFr
	9cGjbZ23Fu0GYwAmtJA2lusjco3HDpdEe5bmHmvFABon9GhO5uLuuQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=dO3WXnUi/Pa15XP+KQtaq4rAdnF
	+G4nZnKZ+3OdcU4s=; b=YhqLiXuVq+mWIf4sRvZwi/AOH3aQWb9nAtIq6/vIXvD
	NPuurvYhDjQPxU98tXHJF7RHFZnuNhmbmiq9UXCRR9p712SY7AxViYYEPhnEhqAW
	2wbtQ6+puQQm+TGmxDn8iXxCXEmBLteuel5Ow/DlLrCvlo9USDT87wnkvc4EhKfD
	91XHkBjo5IJvpAPoSXXFAw3ZZKfrrAT2bPemluWPR7YinOdoiTgF0IEqwI0TBhCu
	IWLiBraS8iDrLsjKuLHTzI6xP61KwtPKJ3BFd0a8/0gQ3VsDrcZ46tlbM6LvwKyJ
	U8xKHHYtuUAU5j/XWFLLDhGsXHtAURnx8ChtvAn/dWQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5waxr-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 09:56:52 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YMjf/I00iUQpfSFf9ArKqAKciYWwVAGzwxyiBf24KUzXw6Ovg/5sl7wBsBnP2CnaQeL8tXD7vRiDU2gEK0KFpNxKQ0I7LuctXJ8d7etqKkX+9NHkt3dSV3uXW3wFxpaYwrbxtcuQIY2Zrz3n1CS0CRt4bJr2aEdnZbhwvSJoQBR1rqBlSB91JWxMW4RIbCCqyyh/yn375t7sQ1+ibWPIg1vRcBBz7NwLgGRD0koLyNqWabVgms/ly7Lrek8j5jwPK+XPo/Bpc8F2oqovlnhIQqyYVRQlZ1Vhft1vjCB9/k4473SsMJQRJx7FhoxIKpZ1jDUXTHzILTW33PEw3OQMZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dO3WXnUi/Pa15XP+KQtaq4rAdnF+G4nZnKZ+3OdcU4s=;
 b=ZE5NncOExpe/jUqYnRUBEDBLoMlBadYTXh36hTwm+KVgJ3KAySam/LJ/Rnlr52kXJu0oq4NM3i58oTwntcZ3+29dCEXXGoA/EBoxSYS9Zke9l2wTRjr3fogNpSbJr6Rac9xSn2GvSfTd7oBKrNev2h/fgWbx+dAtQLv+jsIo2tLq+6TuuCCZJ0Aw44Pm79uSYsrT5WPwX1U9ztySNuu3PagEA0y/j8h8rb1PWETluuRqyfqCGMN7n59IiYM4weuquVbxeo0yn4sW0INM9yyTgZVpGQYkg8rKW9+WdNDNeYbNc55hbcDUDwMjfxkyV3REVvQF56DXg2oIDi3gvERCyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH8PR03MB989579.namprd03.prod.outlook.com (2603:10b6:510:40c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 14:56:49 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:56:49 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 14:56:43 +0000
Subject: [PATCH] iio: adc: ad7405: fix missing BIT() in
 info_mask_shared_by_all
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-fix-ad7405-v1-1-46be84152820@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrE3SqSJxFbEopowF0iIScXfF8
 svL+y8I7IUDVMkFng8JsswRlCbQjXYeGKWPBq10QZoKFFnQyYm2L43KkXKTMVl2xpYQT6vnuH7
 Buvkd9nbibnsrcN8PGRABRnIAAAA=
X-Change-ID: 20261216-iio-fix-ad7405-1543e1aef4a7
To: linux-iio@vger.kernel.org
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, linux@analog.com,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>,
        Pop Ioan Daniel <pop.ioan-daniel@analog.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797433006; l=1175;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=Uvnid52Sy7/r8fEsbHMvJhjBC/Tb8SE1/rnPQJH1/2o=;
 b=8/uVfn9Z/Voqkc03Bj2rEWfnRk4PbBuwAsc8DsFgsPoTmjY34QSO3tviA31doloBQxTUCv2P3
 JGbz11LLEDxABLuqNHWgAqFImTxRNgi4IpW7IpWZolQFH5nFRPnQdRi
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0064.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH8PR03MB989579:EE_
X-MS-Office365-Filtering-Correlation-Id: 402d5daa-748a-40c5-7a4a-08df5b84d031
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|11063799006|18002099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 HWyOA6SlciLbG/xjCCeB6w+NxAbe8yaUbJ/HDlCxdm/PEBegkNGotmpt9gcH0JaRjyxDMuSSjduvS7pPxK9oEZ1qAyMZAu1V7VnMooolOYwV70+h9m1VwuIIyj15AD85H2RFr+JROPBp4ERcrGq2WUD6xNZZOu4Mza5MUsQt7QlTcpg49mCbiObg+3IaCsby9poJHvv1T8r06vn4jFUhVcYOVJJV3dE6WT9hZZpUxhx/ZeGvsLWG4Q4Ocq/hmmQlldqY3Kdt+3dziSrEIva7RZ/wHu4U0iaPTs1glMJKf5MzKZnmXfwx4z4E7tjdfBXOI6+emon+mz/YFy18Ff5eZ9FKGVJ0DnCiHIvZ5G2k2EmNz+5KaI3ytOS3I6Dk8RYF/7Z7w98yCb213RE1ec+FAbUDR0EafMIUFYvowAEmkc/l7LqGUWH8bHXy3pCLjCVuhO3VlkwrzvV3c8TTBXLpOXqn3NbATv9WZwW53LaDa62iY4efSAbwJIP7Pe1uzTfYVgBp649C004czumtHQ+RG+Se7ZNzIrS8MDYrTkLPenA54F5gtxXLoBoZRxiDEFCZ2E1b6oiZiXsZjpxEX5Phf2nxfCq3uI60XTegiEXIinD9OElLOIQC1xhYl/bdeNQxkxI13auc0v0mySiCabhVXPGNvrwbZwz3DZwIMHfvTIo=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(18002099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZDRHa1JyZ2FyYlkzYXdHUTlnRTBEZURJUlV0d2FCQndjSEw1L1N4cVNJdnI4?=
 =?utf-8?B?ZHBQY24vNUNmSzByRHBFN2F2aXNiNGFLeDMxazZQcGVWNDRVV0VNNnR0Tk1j?=
 =?utf-8?B?bnhtWnpycW1rN2lIb09CWjRoVWNJNEdxaXVTc1pQdFRjck5KQ3kzVzlnYTRP?=
 =?utf-8?B?QlczSVlTRDhEUnpuODB0dXpNTnZKc1JDako4SE1jWTJaMEpSTklibDhaQ2s1?=
 =?utf-8?B?LzJVU0lNa3pQK1JWN3lIWXlpc3hrSGRKRXk3M1VIMkxYRVBpbDZOcnM2ZFJG?=
 =?utf-8?B?b0dPa29RSzgyNmJCSklBdnhEWkhJc1RMdDJmQldSL2xYZXpSMjE3cE9zQ3Ro?=
 =?utf-8?B?b2RvZFZpTk9HUmJtanhyUGd2YUNXNFl1NmxoWE9rNHdkditYSE9HZ1hmZG1n?=
 =?utf-8?B?MDZVanRtRkV2VFh3QWFSclMwTzI2clFxaFRFa1Rsck4rVWdZQU11b09mTE1h?=
 =?utf-8?B?Rkh2K01vckFaa1Vna0xKalZ3NVVlZ3NwTk8zcklOM0tkVWo4eWVkM3NYMERu?=
 =?utf-8?B?b2FCNjNlYktGTUl1ZkNUOWNnWXh6cjlqS3pxRjBTV0lyTzR1Q3ZPREVsbjFs?=
 =?utf-8?B?ZVI2WUQyY3J6dDhFNWQ1L3YycDl5MURoUFlaeGRxdXNjMXRDSUdiUkRBS1lL?=
 =?utf-8?B?Mk9ZeEZxTmxDWmlFVUUxUCtvZlpQVHNSQXo1NVpTL3l0L0Mwc1Y3SDZSNlBp?=
 =?utf-8?B?UmNvazRVMzNaK09LWU53Y0ZFNHJMMGQwVVJqL0xHRTV5dUh1cDZzNTN0WlZj?=
 =?utf-8?B?UmEwb0k2T0R0MXdIcSs5TjFIMVF4VVFIVDFMNlNjSGNydE00WlM0M2sxMzNS?=
 =?utf-8?B?aDdNM3R3ZHp5ZTQ5YjcwYVRMcHJPOFR0QnZHV0ozTlVtaWVudjVyMGJUVFNF?=
 =?utf-8?B?b3RiMnV3eS9rUzVsNm90WCtZNnFjTzFNTEdaZGUvSnFvbS9sdEJuNmR6TzJh?=
 =?utf-8?B?NUdQbHo3bEsxVkIvdHRDNmtNWHVIeVFLQmJkd29PYTBsejJjaFQvZGZWT0VD?=
 =?utf-8?B?T3d1eWJYelNNN2JYUGlXV2lkQVRWeUI0d2xFUjBGVXhZT3B4Zk9IVFFZQzlV?=
 =?utf-8?B?VFd2Q2Zid0drbHFKdElUQS93cUFDZitITC8yOXBpb1JJLysxb29ORGpKQ3E2?=
 =?utf-8?B?UnFFU1V0UmtsZUdIK29BSlh4RlZybGVVM0M4enNlckc5aFBYZlZiWmZrajZx?=
 =?utf-8?B?TmxSeXlpSW02OUZ0clVjQ3FzajVBWXNiTEZ5YjBvRkFxbG1DS1FqeWNvK25p?=
 =?utf-8?B?UXlKbjh3WnlqTUhIeU9uUFl4YzhQYXlvcFNKcWJseUlsQVY5SkRGbUx0S0Uy?=
 =?utf-8?B?MWowNGY5UFBSVXlKT3lwcnF3bDNXMFZJeWY2cHpPUDNHRzVpUHRoWG80Zzk4?=
 =?utf-8?B?RFNTenViTnVXMzhxTC9aWjFRb1NlTzZMV2xzTFM4UDNPaVhhUGFyNFFUejRM?=
 =?utf-8?B?cDh3RjlJcm9Ra0YrOWxxbmJLMElzMXhHOC8yYVJ1bm1GQkc3T0ZSYldvSEhh?=
 =?utf-8?B?dFcwL1ozMUVIbEl3Z1VyZytDMTN4RmdXUDZEcyt4RGFmQ2RMRTB1M09EM29h?=
 =?utf-8?B?WFJCQ1NhbGtlTHRjUVRvTW02TGI3ZEI5ZXhhSDBLTVkyZklFWXo5ZjlpdGE1?=
 =?utf-8?B?YmRKbVUzMW16RXpmKzJRKzVGS3c4MjBwTVJKMU14TG1QOWpUMHVtV3A0UTJq?=
 =?utf-8?B?aXBpSXlOcEhTU2hJUmVBbWhUeGsrRmVQc3Y4QUljdElDUWNSdnRlR2duOEF2?=
 =?utf-8?B?cHRKckVYL2pPUFNRZ09hSkZST3NyYlYrcjlpYit3RXUyNnd2VytTWjJhWHRa?=
 =?utf-8?B?T0l2WlJzWXNOdTVER2VHdVkwOWdJeVFnTkljOGtJbFVzeUhKa2Q5K2tSbUJr?=
 =?utf-8?B?citGaEdhSG5UVll3bzYyUUw5cVE1MjlvVkUybDFUKzhHMUwvcTZRZnJja0t4?=
 =?utf-8?B?RFFKcWo3MmY4bi9VVTVPYk5YaHBrREtkT0RlWGlZYzdqNzNrWEkxMml1eXJR?=
 =?utf-8?B?a2MyUW1BY3VBcEtxL3JvMElVZitTSktlZlJ5WGdZWWZ3V2U1eG5pYkQ1cHFG?=
 =?utf-8?B?Y0dZdWJmcFpDUGNaVWRDUWxudHdzT1lTcXFWN0RsZTNycDdnNm9OWS9aRmZv?=
 =?utf-8?B?WURoZEEzaDl4Y3I2NXc5S3FuYXN6Zlo5ZTRSRmRnRzJ5VWp2K3hYaWVlUkpL?=
 =?utf-8?B?dXhmOVc1cDVvRW1NUEdIVnRRbDZUdFZoMzFKSUs1aUQ4cEVsR1FBY2RTVVFq?=
 =?utf-8?B?SGRjdHZsTURUbWNCcTJHMlFTRjFIU3VIMGthOURTenQvWGVWNm9DbDNTSm9B?=
 =?utf-8?B?T094M1N1RmVSS3lXbWk0WXk3aDNBWVpjSkRJWEN6elFnR2xQc1VQUT09?=
X-Exchange-RoutingPolicyChecked:
	G/nypSTFFU1E8Y2w76u95lG76oEeaAJ87uNrhdw/FZMzYzx1L+FvxIFQbLV1LGfbxtV/hqimEHE1CQcfy2AZIDCsmZcSmUEUZXPzcPWrQrtMEIxzT2xjqI4N4ubkX4ejFDEwuZK+p/EXPaFhi1cLFWBoq1oRFpuf3vwsH+ZdaCCkZZz/gB5sjcw6IpCHNo8uwUm/+irb/Z4+kdmYODD/zOHpee3O7VU9XYnWzIzL2AKt5U7OsXDVKWGPa+Aqo9wRoU8VvV13SjcB4KWUxtI2FpzumpbdSSvCroIzD9ipqr5DLfaB94hkqyRVl5smjt45wmhDhxz3I+XEg56YKqGyTw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 402d5daa-748a-40c5-7a4a-08df5b84d031
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:56:49.7732
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P2ZC1Jf+ztIFDMYA4dTY7DueofK5rTL6ifnoCDkMrbyGd6qYcZrORcGNiK3KY4cAddYijMDWXBC5jmwIpM47dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR03MB989579
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b22a6b4 cx=c_pps
 a=/9/UiQo4Js8eZu4DIT4oEg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=XnnSNzXER2It0FnNt6IA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: x0ZBVGQMpmAUx0A65QT_jZuQ8l8PXDyw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX5ajVFP3n20uk
 1Xpxxm/J+Hjao140jw9VBwA7irJyg3DEfV7iCF8t4+U9n3TFGL/gjGbDsuXHQtMRZPZZTo/5x8H
 ueAOPl6T8bkRTNNOBMA4mjDV0FYZHqrfuOAI0M+ean4tMPT4hnXk5QCn8au7LsCO4mus8xTuj71
 eT39lhhEJJeQjcFoRg/0qC2QIo6d0PZPzcXm55unVe/e6NJ+k3uMMyJ0avS+5rYQsPOPhNc3Prc
 9qIba/4n/1uP1Qv3DDuguej7/JJtLNXDTTa3d9nxRBytDvyZ50x9NY4TfsK11zXu4Np4T8d6OXa
 UlzyJy387JP/sn7wEhYA6jjqlagQCagR/u0LeBXWWzvnnJcz0WPCX9KM5nI/BjCa5w/V0aIhE3S
 krhgPuBPkx979bhix9x7PtfzYV28itnU2EyXVx6sJiLYUfvKpMqkYDMGOROw/qi0bedTU2yJXZt
 uYKHXgFPe6JJ++8tz4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfXxddSUxR8C0/d
 CQDibmN7cccVkhb989fXKVnP95c4b7AfnR14SvUiWwiz4R+F6PpTNj3KGsz0jRYedpIMwZn1Xqu
 p5/v3m6FdPNCgyqpk/4wsqo8PzbZIPoZyMQR63JyUrlqUhhpMVyo
X-Proofpoint-GUID: x0ZBVGQMpmAUx0A65QT_jZuQ8l8PXDyw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059

IIO_CHAN_INFO_SAMP_FREQ must be wrapped in BIT() when used in a mask.
Instead, plain IIO_CHAN_INFO_SAMP_FREQ was used enabling ABI not really
supported by the driver (and not exposing the supported one).

Cc: stable@vger.kernel.org
Fixes: 6a533f56b020 ("iio: adc: ad7405: add ad7405 driver")
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7405.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7405.c b/drivers/iio/adc/ad7405.c
index 4eaa272a48ae..4b2259c0dede 100644
--- a/drivers/iio/adc/ad7405.c
+++ b/drivers/iio/adc/ad7405.c
@@ -122,7 +122,7 @@ static const struct iio_chan_spec ad7405_channel = {
 	.type = IIO_VOLTAGE,
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE) |
 			BIT(IIO_CHAN_INFO_OFFSET),
-	.info_mask_shared_by_all = IIO_CHAN_INFO_SAMP_FREQ |
+	.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_SAMP_FREQ) |
 			BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),
 	.info_mask_shared_by_all_available =
 			BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),

---
base-commit: 17b43afc6bae2d4fd5d736db060fd156db1557a2
change-id: 20261216-iio-fix-ad7405-1543e1aef4a7
--

Thanks!
- Nuno Sá

