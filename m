Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060308;
	b=IEJdohFHWLJgQ6ypYyZA+EvzwJkh44f9VDSKDykZM+jaBy9BzJTZlpfxP8Rf8EAMtEWW
	 JFAGYDu7uKh84UsmAqua2hO3z24m0Q8XI+RUAG6R4eVTDAElq1IUSorkSgX4rgH/vLHSo
	 W6YxmLtm4cocVI6XMu/1pNGuk2JmdZDqzCd2U7oOijU76lRKRnFeZPnPgsPkFdTFdu7Sm
	 PLfuDcNyWqu7xuE0FbXv+DhlPWHXQ2ub+I1rRQXlPS0ruoFWA78FMSa3T7y34ZdxGqE1F
	 C99QhHBgXv61nPiaeIC6UjOiMq4QWFwv42eRsMGiyaHlG66/mV/rGzSgixOTlLzB7pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060308;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FnG2TGIX0XHv2zNVGbcwS8G7lswVGZweTXybPwwH2gc=;
	b=w0Wd0VZ7kuGzIpoLm7Fht/TR9LJI90RlKOrN7vZEjhbFo79fdozBF/duWnB+Mm3TMQJZ
	 kr/nb3ViD4lvM6D0KUzpMGrETZK8gfVdJfl6MLZn69SbU7blN3lHsIJxsNYH63B2W/IMs
	 UNN4++ocLMFXhcJbXQdudjdYobZRGwi1n8HvYjRCR3ZsECitJ/7/HbnbN+Ew16aSCPJRL
	 wnMNcTkqsphxMvBk9imbm3ood6q6SACiqmQMOogIzxz3djcWHLigb9CF53BF+QQk4LjZ7
	 koTu6Kf92I8s52akdQXIfega4LTAs195seCCZtusYofehrTXXzFn5VFQPldFo7/i4og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q9pSZP5C;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NhFr8IhV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01117606A335;
	Mon, 30 Nov 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01117606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q9pSZP5C;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NhFr8IhV
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkd061969612;
	Mon, 30 Nov 2026 12:38:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=FnG2TGIX0XHv2zNVGbcwS8G7lswVGZweTXybPwwH2gc=; b=Q9pSZP5
	CXWnx7zOHC00cUgR5Y8rRF7HxNATEmok6uZkSmcL25A7gLgKk8nyI9N5m4yUMyRK
	jzWluLqS9PX1s+d6D+67qj7on/uLGD3z3+vSLo2nU5eAG5sAi4fz8qaGKuwBZmkr
	TSsaF31SWLgsY+nDfNjnxrEBvXizR4WO56oCL8WSQ0OJ3IW+wBjX8PmZyDjAqoKQ
	TH3UOFhGCwv20ty/XlQjLbgJ1wqds8a5aFK9qbeeOwOjJQYw4EkDND66xYmwl7xm
	SH8B2+hf8UGi3b29wep2WiQ7+9q4vzBz6r1vcAKvB8eHrIGfiE/OOZ4AJ6ODoeDI
	cMsyzs9OI8+qQ4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=FnG2T
	GIX0XHv2zNVGbcwS8G7lswVGZweTXybPwwH2gc=; b=NhFr8IhVmtmdAva0IAcRs
	y8+sXlDUtqDwu3cuvu4rJ1Uls0jF5UwgKS7S0+S4ZNrm49Sp+IkfFDhKfJoNLN6R
	lX2wbfp3ifhnA22OQHwMuI4WPzgG7xMeiuOiXAt29FQ73ffNTIICgXE8lIL18uEY
	LQgHOOwbSKrgNckxnx0Mjp9Rsmh47kdusFfqgrUkqj4cnMU+7jXhzB/Q5ueRqCUu
	Qgzw8zOEKlkrGAwNFO72RiCfhYOvawkB9Pg+23NqPj5hFwwwAUqL/Cd84o4y3+QW
	xSnP0R8kwbmPb3eCR93ll7+rPZQ8XU7gsM4B0UWNYjf8l+hA1xveh1QhRdANSBBe
	Q==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72j11-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:59 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9kgs4slYv6M9jTpxw5U1w0porW+J9aAh8JdtVdCuzhrGFy2xSQmnnEMt3bIKLVVDUH7/+UYbJGFGnID8H3dm/zKdj95/P2GLgq5dPU9bFILQXNeonLP2W2R+GIRX3D88W3k45jDYXGfJz8z4BaMgOoenvMplmgQ6FHbtAPhTZS8DO+uDPFrZ/B1QSrJnxjZqm7XbyRlb31IqMkAvalIUQP3fUh6vnmg/2URvtnUWHsr3txT5GbjAN+gfu2Bz/nQDpfoVCQA1rQOQZOuqDTIDK34sS7I9WanYWf3U1iM3r3sfFujS1oy08ujgj2kUL4NOumEHWHzWvQKxmLxUWejAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FnG2TGIX0XHv2zNVGbcwS8G7lswVGZweTXybPwwH2gc=;
 b=l2AMw2xmBt1L7+mAhihvEKdnBSbBtsz79Sw+QiHdQq3UaQ93ZV/MNGMmbrZ5hNFU7EqJHQ2eZ5R2H/7zGoh0S4ureIOdvpi/EX+FBqKNlyULBXVIuc8viQD2Wly9+OpyNhFvqFyQnDGXGZAMsnWqdo8U2yiXD1nHiQKWEOGXb+ox8VQYdsCXZNsraHvwZgw+2XUkAN8pe4LJi8GSVNM72RHa57b3oaguMzTXC0/8r+x0jN1JpX/b6FI/xxiIM7tm8JfR8McJa/KhHhlvCxMQwUPtvt0aOjxf1XBoCjcRISX8c79HGFVyCmqcsYTjH+uuHPp0j/4yqJOpydV10fePcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:37:53 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:53 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:08 +0000
Subject: [PATCH 10/16] iio: frequency: ad9523: drop unused channel options
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-10-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=3244;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=ixUMNXCDBz7IZFMde95aywN0m+iqxNf8mptRVqaUnB0=;
 b=p2RheBMfZPqkvYgq7f4rgjBX5ccKHnnzAdDWRUI8vAeBROf3nfmRGJ5cWsLgmUgN81BzIPUf4
 dp+5npHi4hDDCfa3xBLa0m4NEMfa2dj3T/12mSJrvGfdqhHg0JaBI70
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0044.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::9) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bc5a11e3-3e0e-4cde-9f16-08df4f08a934
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 SjlcF8xucpzAZ0Ei3SY/xs+Iq6V6rqyxvW8imn298Tl25XVTxiuIKV4S4dIOppWOhHEl2F2KQUxGNoKZxUTu6kPORZcvJoeZBjd+fMRw+3+YLic/gTJ6oy/0U+nMangBfpj9NlY3yfSYd9UzSZ6GLaDYIsRweSKbR6xsEPfbqnsEWeMa0DADVvzmnzG4o06cbC6Wo1fqkM7iWwud4O3MECVvaTQ93+l6Zu2LPq+yCzJs8bZiuqUmpVoFiNnRyfJzXnM2+74HszYV7X7OJXxjYruJr43jOSisQoXA4D0YaMAl8wTX6/wUpBv2Kt9XZFja538sv8FbJepVzpZCARmn5sp2BbEcTkz5U6IFdhrNpESr+Hl/EC1YyQsrXUCnMNa/W8rGRw3trimYxA9M+mgxUvFlObX6H3ss402KUwzCeObqCt1Iz6+JZzyE/cyIXqLlnO43jpdQyuhPijrXVlWKsmrfcC8JfymmmZkPXT4eF92zAVkSfmgJ9ro3saB934FtUxnE7TP/TnOhNPBuHIo+mH8vYXuj8mEqcIvAd0b0sOUltD/eA86DYl8sXqxyD7inwEfCG8uK2EPY9OLgCrzAnjDyBYBjX7Y7cHUD3jIBu590CH96fqbKVVqyOQIYl51EsfMsN8HfSQOQuXwmLoP3Z6VoIP9I61zchaieTYeMGG4=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eUtwYUduQmFmamJBdUx3U2NSTTlvQVc2RE9VS3M4MTlVaVpQR3pkTUdBVEZx?=
 =?utf-8?B?Tm1OUkxKVHl6UzVYRWZOMFQ2elNvVFprZElrUVlueUZzMCtLeUR5aXNUUjg5?=
 =?utf-8?B?R01tSmUzeS9qM0dsLzRTQ0wyTTdlTHB6N25LeHVWZkJqWDB2aEx0KzE1Mmh5?=
 =?utf-8?B?R2F5a2ZPaG1RcGczTWpJcXBETEdhUVBXSUduV0pQcTN6emdITlZWM3dKUW00?=
 =?utf-8?B?bHg3ZDRNNWhvcEVjeEhvL2lraENSYmZNQ3FPMlh5ekhXYjIyYTRNNEJyWXZu?=
 =?utf-8?B?b3V4c3JlY0JQeFlIbVl0TEFhT01CYzVDaUowS1RxYUxJUkhMWnJtYWZhdEZ1?=
 =?utf-8?B?MExiTUN3aEpjNHdIMS9oMlB1Q3dKdnhmUVNUMTdjc0sxMm12d3hzQkhSM3RD?=
 =?utf-8?B?dWNjVTA5VVVZMnpEam14RkVaY1o1Q3dMK25DUGd0Ujc4ZkFoZzZ4bGgyRUpj?=
 =?utf-8?B?RDVpRTMxMDhGRGxIdCtKaXVvZVFrOW85UHhQYndkK3B6aW03RTZjVWROQWh4?=
 =?utf-8?B?NG5pellPK1hGUFVtZDNuZkczVUY3Z2NXbEFKVUV1NFVFVDBUSHFwMm4wRTY1?=
 =?utf-8?B?NVJFc21wS2FZMFJFWnNLTnltNnFHdnRGQk1QRUYvWnpxZmlCV3kra09yY3lX?=
 =?utf-8?B?eEZOWExBdHA2MnVHcU5jQ2ZqRFRUeFh3V25aU25Pbks1R2hLdVVoUC9aMS8r?=
 =?utf-8?B?dCtFem9vMlVoZDZRLzhHeXBiQ25HSnhQT0srMDFWVy9kUTQrVVVTSW1UN3RG?=
 =?utf-8?B?U3cwMmZ1aTVKb3JEWjZETk1GVktOK0JIOE94emU2c25SVnlKNi9KZHBPcjhI?=
 =?utf-8?B?Sm1PTmt5cnZFRy8zZmxEOU13NEFwYmljaDV5ZzNyb2ozRE9rVkxxZE9hUkRT?=
 =?utf-8?B?WWxtQ0d5dmJjWUJ2TVQrcGVRTS9yWW8wYlR0SVNTZ1REd2JYRmdCLzhtWE5C?=
 =?utf-8?B?MzQ1SDNoNHdpeHh2amtjNzY3bExlWnFMQ3U0QmxhWmUxREZoZzRnL09na2RL?=
 =?utf-8?B?aG9kSkVOWTNla2RLQzV4M3E4MnhjSHVVWllhVjY4d1djQ3c3b0VES09DSjRz?=
 =?utf-8?B?ZGdiMWNYUHJTWjY2SGNaZjZ2TXZMcWlvUEZKTTZ1VUVjOG9qQjUzUDlpQUl5?=
 =?utf-8?B?bzdaY1BpZy9GSEhXQS9mWkt4YTVXZGt3UmJSS044UEt3K1dGUmVVMi9qeno2?=
 =?utf-8?B?dzZtb1VERmdiQXREOEd5WERqNC9UeGZ3S2FWOWZZNzlROCtKelkvVnVhTWtt?=
 =?utf-8?B?bTZZc0EvTWNOdmxZREpqR0Q4ME4rM3F6MXl0UEVXSGlKb1lBbUQ1Nnc1QkY4?=
 =?utf-8?B?U3VVaHBhQ0RaZGVDd3p5OVM4N1IwWUwvbHJia3hMNVJuczluVDM4UTlJWm1T?=
 =?utf-8?B?TmZXSDIxc3VUUFpsZGtpTTIveUFibmRQbXNoU01RVXBRUHFWc2Yxd2FSWVJi?=
 =?utf-8?B?NXg1WGdjZEhQRTU4dk5tSDJiRVBMZjZLSWxYT3lDUHo1L1lpZ2xIeTdZNUd1?=
 =?utf-8?B?MytJd0xjbjZ5RHlVdnBWVklXdUZTTGg2VXg1S3BPYU1WRjRoUEY1SXRDdUU4?=
 =?utf-8?B?c2JYd0NJZ2F5MFhrQ2F2Qk05L1lsZFl5S1V0OEZaWUphRGtLSHprMm5ZRmd0?=
 =?utf-8?B?a3hDSVU2Rm1lK05ZSTBMOS8xdHlaUCtuM21iSWQxdEVuUHIrbVdlRTU5UDhr?=
 =?utf-8?B?VmZEYXFtSTJ4SndtamFPLzNBYTJ4MmRFZUZ0clE4dU5hWkNLOGdjWkljUGZE?=
 =?utf-8?B?Z3RqZnVoQkZvWExrcWEyNUs4akJwWWRIRWhjU0lYY2xLSXVNRnVRT0NuN1lS?=
 =?utf-8?B?dzZoZGpYcVlzcDdIR21wYUlDZ2VOY0tBdGVWTTFzSUxMZnNQWEJwOG0wZXQr?=
 =?utf-8?B?TFp3dVJRQm5Qdkt6WERlTDZsS0lHRTV6cy9uS0pVRVhpWUJkbDFhWGV5VGZr?=
 =?utf-8?B?YU1MM1lkRmtaeWFuRTBiRlhjVDFVYWpPaEgwVUpwNFRkRS92V2loQ0FaeWhG?=
 =?utf-8?B?TWZHZHVTWkZiMzRHT1N2N0JpUGZPcEVUbS96TVpNQ0NVcEJzbjl2N1RBcDN0?=
 =?utf-8?B?YmV6U3lKTU5xNnJ1ek1DQ2ZQYzhpNHcvdGhkUnc4N09TdVlWcUlGL1pKckt2?=
 =?utf-8?B?bkNEempwTXpZd3BnOVFKTm0vWkIwWlMrc3p4bG45NkIyNDgveW95MW52NHpi?=
 =?utf-8?B?Rjg0ckhQV29jWk9telpHRjhEeTRzRDk5aFdVRFlPUnZReGNVdFFMeWN4bVlw?=
 =?utf-8?B?akpBaXRTQUZ3Y3V5T21FVkxtRHBLN2VQZDljWXVMNzliMlZPY1pwenlvQWRs?=
 =?utf-8?B?TGIvc2tpb1JuaDc0SnlqUFg0NlVscE1WNk1hdmNCbXM4TGM5dkYrQT09?=
X-Exchange-RoutingPolicyChecked:
	kWnXqU2tj3psjGJDd/vF2gCVNNIt72qEae+O8H+I/vDUJOv5jS+4TjJzWx3njNcQtgc3r3j22+wKlMa83WEOECwtXKsr0QoRURSXu0tk/z0L7KixcSaSa+pzdRnhbVgXrX88lMuqkVIuWgOav16y94GsvBuAfqFBLU1okNDl36DSoMuA1FYrRfyTMGwiAnVOdB6CAZSIdtWqjBPPMaABzHwEaG8rYeP1l/GmdoD79CxDp04PILbaJ3zadyHhaBIPCsPZpBH6wJr8G5zSmf9nWWoPZptw4ka3z+lhnIWwYzHSBB1jGe/gq35bYgvgxazPfko1dea438QduBfSsZ3D4w==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc5a11e3-3e0e-4cde-9f16-08df4f08a934
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:52.9662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D2xLeo3TZd9KEeV4CRcpMKt1lh5PVnurmfqtUxSHaNNz1l8AnW7vrPu9DM7JCIV4Ec9hRT74J9IQpQUBO5lTFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: KVJvuDUIEYORciIuUYb6AZx7vnJPA4AC
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db477 cx=c_pps
 a=6NHOJSrb2DrgGhcKreW8mw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=hOTsOgDUh7ZKjlKcOSUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXwsmNCNr+eCJv
 KkeRY13uELg6c2WzWScJyPKQ6QR0qFronBDpSAWtf8zHvEWpXp/5AWIsbWmCBdQCheChOvSxC2f
 7HaneFsXQaFRIzha3VdS/YL3BUeFDj3aHc+xavt9rsydLhEIYH93Y+VOUtXzpfVosgAuzrKz1Ez
 NgjO54utmQUAuxYAOjlfbzQ+ik2SSPdwziwwVIC3xFNXIHdm0kXll8eXgYZpZ0E7TjRHlc/rqgB
 3ot4JdZBdRW7OuRajT2yEQYzFJUWDf1gWvF3z5qIzYukPptRW41tGlLa1xgdkIMuY8bgJN6/G1U
 CymgrVrTv9eux8wQGQiJsRUh9I3pWvLGQai0Jx4YWaiLg3/yepNLTu9UV4TxGz0R8uLSeyDVsc/
 181pbyqL2z9Wwe0SCL4Cv1hea87gByOyh5JBb8dixqBjJotkWTo/iDctMxYnQbvdIFwRebykIGj
 Sy44gmeYycKmI5qblIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4fDNDkSTWvQh
 fXyvjh9ftsHD8fgz1crEnWe9Es30Tc2k3CV+/cdj7K9kK8xCGHLKT0HoQpMxtzdDz6AiT6MXIk3
 3K1WjR9Y7SrVtV3Bbv3tyjkVGvqieWumJlY+RSPTX+FvshgjUH3f
X-Proofpoint-ORIG-GUID: KVJvuDUIEYORciIuUYb6AZx7vnJPA4AC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

Most of the channel options are only available through platform data,
which has no users:

- ignoring the SYNC signal and the lower power mode of the output
  driver.
- the clock source, the divider, the phase and whether the output is
  enabled. The driver selects the clock source when the channel
  frequency is set, and the frequency, phase and enable can all be set
  at runtime.

So drop these options. All channels now start powered down, from the M1
divider and with the divider and phase power-up defaults.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 32 ++++++++------------------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index bf6954e8c099..66083af2be4e 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -264,28 +264,14 @@ enum outp_drv_mode {
  *
  * @channel_num: Output channel number.
  * @divider_output_invert_en: Invert the polarity of the output clock.
- * @sync_ignore_en: Ignore chip-level SYNC signal.
- * @low_power_mode_en: Reduce power used in the differential output modes.
- * @use_alt_clock_src: Channel divider uses alternative clk source.
- * @output_dis: Disables, powers down the entire channel.
  * @driver_mode: Output driver mode (logic level family).
- * @divider_phase: Divider initial phase after a SYNC. Range 0..63
- *		   LSB = 1/2 of a period of the divider input clock.
- * @channel_divider: 10-bit channel divider.
  * @extended_name: Optional descriptive channel name.
  */
 
 struct ad9523_channel_spec {
 	unsigned int channel_num;
 	bool divider_output_invert_en;
-	bool sync_ignore_en;
-	bool low_power_mode_en;
-	/* CH0..CH3 VCXO, CH4..CH9 VCO2 */
-	bool use_alt_clock_src;
-	bool output_dis;
 	enum outp_drv_mode driver_mode;
-	unsigned char divider_phase;
-	unsigned short channel_divider;
 	char extended_name[16];
 };
 
@@ -1000,24 +986,22 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 		chan = &cfg->channels[i];
 		if (chan->channel_num < AD9523_NUM_CHAN) {
 			__set_bit(chan->channel_num, &active_mask);
+			/*
+			 * The output starts powered down, with the divider and
+			 * phase power-up defaults. They are set at runtime.
+			 */
 			ret = ad9523_write(indio_dev,
 				AD9523_CHANNEL_CLOCK_DIST(chan->channel_num),
 				AD9523_CLK_DIST_DRIVER_MODE(chan->driver_mode) |
-				AD9523_CLK_DIST_DIV(chan->channel_divider) |
-				AD9523_CLK_DIST_DIV_PHASE(chan->divider_phase) |
-				(chan->sync_ignore_en ?
-					AD9523_CLK_DIST_IGNORE_SYNC_EN : 0) |
+				AD9523_CLK_DIST_DIV(32) |
+				AD9523_CLK_DIST_DIV_PHASE(1) |
 				(chan->divider_output_invert_en ?
 					AD9523_CLK_DIST_INV_DIV_OUTPUT_EN : 0) |
-				(chan->low_power_mode_en ?
-					AD9523_CLK_DIST_LOW_PWR_MODE_EN : 0) |
-				(chan->output_dis ?
-					AD9523_CLK_DIST_PWR_DOWN_EN : 0));
+				AD9523_CLK_DIST_PWR_DOWN_EN);
 			if (ret < 0)
 				return ret;
 
-			ret = ad9523_vco_out_map(indio_dev, chan->channel_num,
-					   chan->use_alt_clock_src);
+			ret = ad9523_vco_out_map(indio_dev, chan->channel_num, 0);
 			if (ret < 0)
 				return ret;
 

-- 
2.56.0

