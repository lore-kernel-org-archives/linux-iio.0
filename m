Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060264;
	b=UtKOx2wb9t1vMXdRWuFF/OgHc387REfe9e8pp//Be9HLJ93Av6/8IrJeSgFBNbU8NrEc
	 Mxx4crKu1IWzZqjz2gFAhlM9hX0O1ulakBLPY3/V9FFo9oWfMdsq8FXNa3g7ibJISmduA
	 8tPNtMP/nhRjo7nb2qQvwYrB+OHFQLBxZ4WYMQhUu68bajxrD2L+MiAL9fUKZOfkPcz2e
	 wzOQqzlsN6ArwirKzPSaidhaOWNotqZwTy0RUOg5yq5bjfhzK65a9uEmPhvGgKz4M94l1
	 X/DU8q+Gxv3xswhB1fyDO11e1eEiimW7p9bkdd6Psi5OtvQU12gVGDkWoosphHywuwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060264;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QxclugWP7d4e5XeJaridCas5yagV10OCmM6MOrI/6A8=;
	b=v+39yvcrcXq1EG7/t4gkCkrTHeT34Tgprim++u2E0VfEZZuPNME5aNubAhqGJgcBRgV7
	 eOavtOd5ht/8huMIw5QsS8OmEkwiIEz4pbw+aTi5awniNlg5Yp69F3I0Kv+PGCMGHZlam
	 kcVRzUTKqFO5kKaagSymmGxZDa+wYCYkHIhiRDq7Q0EFzFdQnzVaoTqTbPdqVZkU+vxa0
	 kseT9D+MVQs9AAlnBOFwQiGbTA7u6XwAk82jdpl3UbVkcsrsXJ5p/tPiVY0yiDuH9IHue
	 NK/wzq7ES3jNPdnKZQz1qYwD0nvjueDWWjTj1K0AkuWWzutAXKieC7Sz8m3MCCLfdYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dojETj8L;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DP7AbVN0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B8C606A329;
	Mon, 30 Nov 2026 17:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dojETj8L;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DP7AbVN0
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFlBS44019762;
	Mon, 30 Nov 2026 12:37:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=QxclugWP7d4e5XeJaridCas5yagV10OCmM6MOrI/6A8=; b=dojETj8
	LZC2iJH0wZvbnj/+UuST4Cjx5it7M4DIQvX2b4YrkVhFLuBUkLT2FJLjgIVmjk8F
	/FJwtJBbhC7xZEJmsssbHKE3LQrWg4x3rWCB9IND0NFHzCoRqiY/04Oh/KXM03vV
	zdiIrvJaLBgKoGVW0Bt+L2G49LEK74i5+JA2bcCtUydJtRzNtJ7zPVMoI93HXPSJ
	YCxoNH8bMn5Jcs4b8U9PVP/hY9cYN6OgXp+xgRH30UHiAbBlRCBj7bR8dn7q6trL
	DSshRSHy8tzDfakmLGHLD/ydikZ7r6e25GDMkLoMTtLC46q6VKDBOdO9Nh6FzLL0
	rN47Hy03nh55CQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Qxclu
	gWP7d4e5XeJaridCas5yagV10OCmM6MOrI/6A8=; b=DP7AbVN0k3WyueKLKCKMM
	QXrSlUXDBuhhtzrzL+RklYpxniJGXXKifntFlzcFuhpOglUXoXCiZCQnSV0f/bql
	L5AN72OlaEy6ipvqp0O5r1ciUli0yYzIHGdoxURIfdd8NwO6Rwf8IJnz0fqQW9qR
	owS/oIpiLQ8JR4rHk7RMB/jbS47OuTrk3bUMzUe/WxY1K6DeeWmanuUURdvrUKWI
	hQ8ueQvn/fB3mPguKpawp0MpXj+0JAbnAJ0F3S0XaeewomGRpLU8gyEaw+v1V5Jz
	EaXURcV2rrtwcBkAZxqoyBBHIRJgaJ+UMDlnGuq2U0Pn9mytIW0wUPppE4E7M5kf
	Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j8h5m6v02-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:32 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WACTOWnzRl2NWRIMb95jqtkPoFDeO8BZCr51gxux4jYd3YaGFtgzseUCH1Z3cLHfG+sqivAgDDBHQnFeHffibBma4/vNrSjHhWgaxQ86KeDnGh0+OT6Y6X8PfUYJq9SKJgFR+qNp+WNezoqmSTFpnu5Q8muirwy0XBBIkektyARizxuWY3inpq5CWC+EY13cpDNJ8ZtdT5oUems5QzeM5pt8+RH+9Bud4ZUWCP+P4AmlMqtEFlq8OSImutnrHvFr3PjgGxRw26cFmeio01v3+J8X4U2QPvqVjjauo0hAZrDDlG+Qomi7pPFsEq1YO8BepGWujm7kxzJn55y4vnCYww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QxclugWP7d4e5XeJaridCas5yagV10OCmM6MOrI/6A8=;
 b=mp8fmWyfTPe5qlVZGazvDu+BYIu40PD4QEnIzTT2Qv689u8px5Whot22DIyyuwXD4BDOsQxqkkLDZrDDwe2f3m2PmEPx51mbtlUiLsindfb7cnxahyMv3st/ZsBLkpBLNZt6v/vgqZ8M/CYn+76thTcQ7MQm4enTjfCd+sLtfbOEUyCGFPfZljkb0xgT5iI0I2F12fDM7GiDABK9E3j9PlUN1pSRKD0b3QGL4RT5EqyhV+n2PWwWMcZVuTsgj0cqn4ItjeueTHMlA5tU6TWJjXy+m5e3kWG9fts4l7ydRDANKT6VZeaG1O7Koifv0cGMl/YPp7w+jsb+nd+JZYauWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:22 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:22 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:01 +0000
Subject: [PATCH 03/16] iio: frequency: ad9523: fix the M2 divider selection
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-3-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=2075;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=624cE4fFM+NiN0+Q8LmvsqBGkTUPk4shybAIYrXmFA4=;
 b=//VFgHlQFjkRpwQHl0C0HJmS1RhKJw98VUkYRMSNxLt8NcTrYonlgweRbnwFWLTRtCamCWQd/
 GjrqE8dFfvCCSaeRmUpn1BNPlTeMRDpY0dajRjcjkafotxDP/5Hs+S5
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0205.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:56::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BN9PR03MB6138:EE_
X-MS-Office365-Filtering-Correlation-Id: ffea42ea-b4b3-401c-a0d1-08df4f0896f5
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 Z+FTEesRo17aNiFmHpr8iTzoKw5BoAwvdex3nGwzrCVry6HXlKPmyIcfmQb0cQ0RBvkmaz89uCguhEOzoZEWd045JDwjyv9gx0FlNJpDQOPssltb+xqKNZ1JGDxEbqg5fThYC1hjptosseJGLCs0rq0lPnGPZPZWxg/8LP5qUSIwczJsPj8/LbF3kelVCTk3E2hYKnSPOSlgTpe/7yn9f+QsGsPg2t4w21w/XSUy+8lJ/9ZH3o409WWYyIzXiM5QNc5ViprvClLmfNB3L2pNjxyUjobBADltkHTZ8WPRzd9g4ghZq8plIeVTjYkc85IKBMr4EQ9mvIDxVI/pUpGOd6IlJKsmD5ModpNvUdMU9X3K3h1GdM4i004rBIcG8Fl6wDdv31Km0gtfD5IlrfXwlLd6AHPXaXdkUGAT8XTqHoI/8kKOtiwPwZDLy1kskO9T+/FonqBCXxUd6va4Gz+mIoZ3vWjY7K+IGaPmboyrbbbGmX5U4tgZAnxFS9t7BQhj90ol9cAnK7PBVejxaBwITHuPwoP6TpXzJNdyb+6+Ii02CmBW5bbmqvWdvlrKBLrGsceAUPHtyN6rBLR+gJ/MMHp/VUSEM8+Ychuz1zbbXjFhA1armLyNpUgoUcvSKJNtmEll8o4nCYUyi8J8Gtlrfehzt3VY8RNOmgaOyX2FmDw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UEVUVXlFYmltTTVxRzBKMm5CN1hvcDFBcm5Ec3RZekV6enZzbFRzK3Nic25L?=
 =?utf-8?B?R2hYeUNnclRJdGsvNUo3aExEQ25LOEcvUWVkME5uZHgybU0yM2RNT1NGSjla?=
 =?utf-8?B?dCtXZGI3TEFuSUE5TkM0ek9qT2p2cjc2VUZybEhjbyszb0t2VjlMYjNhNE9X?=
 =?utf-8?B?bStHM3U2ZDYrNkd0cks5dE9vTlFNSVl0N3hHV1RZNDFGK2VGRkxNSlJOa3I3?=
 =?utf-8?B?ZTkzaExLbk04Nkh0bEo2R2dmbUxCRTZjalRqRm9PQnlnZGVXOGtYUEpkaC85?=
 =?utf-8?B?c3ZCNmtMdE9xSmw0aHJPRUJjVUg4Ym0yK1UzOHNBSTBTUWlTazBqSnM3R05y?=
 =?utf-8?B?RVQvVVBiRkVwNnFPVXdHbnBVRU90TnVJZmFMWi9zb0NmcXdlb2Z3aVBUeUtm?=
 =?utf-8?B?YmRzemF0MitjV3BWajZZdW5mVEVrUkxiQ0F3NHMwQWp5SmJwc1pzOWxBa2xH?=
 =?utf-8?B?ajVXRUduNGt6eVBxbmRQYW9MdHdBSTM4WFFUZm1nTE1qcW9mNE9SSld6VTd1?=
 =?utf-8?B?WGdBTmdmZVV0ZTdVWGc1bk5jQ3pOTHZJbGRLNHlpendmU1VLM3Mza2hYdVhz?=
 =?utf-8?B?bGdCb2RidWljc293c0xCQXU1aWhSL2NFVUlTcEwzRjE5Wkd1aTgzOXpGZlhM?=
 =?utf-8?B?aXE5dVhCcHVZaldLcDdIRWIyWWhWb3lrU0lRR3dGUTJEN003aFFxb2g5YmJ0?=
 =?utf-8?B?TWwyaUNRdHAweVF5ZUJWenBYcHBDY0dkMy81TjNJV1JwMnRHWE9OV3NNKy9J?=
 =?utf-8?B?WGhWUkJnQk9pdXFLMm9OL0tQMzMva3JoU1p3SGJCamtEanJuOU8vSGpDOGxQ?=
 =?utf-8?B?cVhTbSt4U2NjWkl6bWNlUG01UHpHaUhlRnNVTXlMbEFmWlgyaE1GVVRKZDFz?=
 =?utf-8?B?T1ZUZWNZYStRZ0tTSnVpZ0dzWm80S1MzTEpUa3BvZDdodDFhd0VhdUZWbkdR?=
 =?utf-8?B?NDBQOUxhOC9hUndkSzVFR0xhYjVWenpqUys1bkErZS9YTTQ4dUI5b0o1blNs?=
 =?utf-8?B?bXN0VnMzcHp4cWlyWml2OVYwUEdwK0ZiOGFQZGNCdFhnRy9yVkVuaGg0bjV4?=
 =?utf-8?B?NUxkZHo1dEwveFlqLzNUeVlTYzhETEp5M3Q3bFVJT2wwYzIzYTMzbURhSmpB?=
 =?utf-8?B?ZXYxeXI4UklDVEhqOEVFbkkzTUFqS3E5d2ZBOVlRcUxZcDg3MlErS3VWTkYv?=
 =?utf-8?B?U1A4MERpM2Vzb2I2bzNQVTl4UG9GVHlGbkFMNWwycVBOZDQrbmhYNk9LUTJz?=
 =?utf-8?B?Y1JVMGFzdHFMZEExYjhKd0NLYlJCam0yNFJteDVWUU4rQVEzdFcvNDlpZlJo?=
 =?utf-8?B?VkNTTWZPMHVwUXJVSlE2LzlETjJKZVh0dk1wOVlqOFd2NENGMUlGb3B6bGdW?=
 =?utf-8?B?N1NBdlhiWUxxV2IxdkZ6VHFjUGMvNjdkZ3VJdit6dkFVOTRzNzhNb2NzRUEw?=
 =?utf-8?B?QjJXeWVyNG9rcERNUm85a3YwQ3pKUXl6ay8wYVhlMWNHaHFWV1lpMGpuVjNP?=
 =?utf-8?B?VXpzWGd0bGdVNlJmVE11YnJleXN5bER6SW5TdlNDVmNLRHIwU3pNbFR6YSt4?=
 =?utf-8?B?YmZRUkhsNWhyYnFYTXRmeDFZTVdHUlljSzF3YTgwYTFHS3N3UnFEWXBBa3d4?=
 =?utf-8?B?UmRmbGhuR2JKL0QxeUJCUkJJQzluTlVJTUVMWFhNVWpHekk0b2RvTXpJemJs?=
 =?utf-8?B?UkF0ZFNMUVhSS0hEQjZrT1RudU9HclZ0VUVKbjNXTjVjRzhibE1mZFZYYVZp?=
 =?utf-8?B?ckFQc2pWOFRTa0hNcFAxMXFXeGVpSFUyMXI0L09Oa0dqcU8vaHB4bEZWNndl?=
 =?utf-8?B?bjhFdENoRnB4UEFrY1RPSytRb1NubzhiaWdZelRWS05wTFRNeDlxMTQ0ZERh?=
 =?utf-8?B?T2RFZEZOZE8vamtwQkt5MmhTa0NHbTdoUkcwZ0d1U1BqY29xRzhvRGRrQzlB?=
 =?utf-8?B?R3hmbTkxTk1UTDVieE9RMk5vL0JhS0Y1ekFEZzNTdEF4OER1V1hzWm05ZEJu?=
 =?utf-8?B?SFhKeVU4alZpMzVXdUcydHhCTWg5a2xsUnQ0TXZNckVpRGNoUVVkU0wzOU11?=
 =?utf-8?B?elZSc09acGxkS3FBR1BSR0lwSGxrWVR4aFF5R0xwY3FTQnNxbWt5M25mL1Qw?=
 =?utf-8?B?WXFuSXE2dEVIN2ZSSjJTR1I1VTN3dXdwbzFUYXRBYUlFVTVURE9FcWNxQm9u?=
 =?utf-8?B?dGR3L3NaQjJyQ2xHZlBWMlRSL216ZVRXNmFJYktCRHVyaE0rVG9mZXhsanE5?=
 =?utf-8?B?VXNmUlZkVlFDVG12VTRLTC9BMXhxMDYvUVhEUXRNaTEvTHdBU3RKWnl4OWNB?=
 =?utf-8?B?SFZ5Z0tyRkJmMVI5MGlUV0FKQThaMG81djgwNTRsV0ZqaWR1eEt3dz09?=
X-Exchange-RoutingPolicyChecked:
	VZkxMPvhy5eJJPMtPHV333jWmJ46MW/YnNoKOZGzVkbz3dLj8BsjK59u5fbKK7vlLSHjaC6NaV7U6yVSzfBIo+bBO6hS80vGxUZQe0yzkXGm+Zv3DgqRKw/nA7PFWyj3v4JmjqivuNlT3dtNTrBO3d8+EO4406pwIkCD3SI2EocjFax4nu6YWPO02gvf8tUPTDtTKLEdsOIk93kPVoyn0pTjdmbZ9p7389s3r4lV4G5E4CBJLg99TU9FJpHxlKHop2tFQuqRMu/gTus5ykcJNFQgv8ZnwTH9SnbXFFS/dEYs2adyledL8JZJ4zT3wdhPlzonI72VVcLkK1NV36xfjA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffea42ea-b4b3-401c-a0d1-08df4f0896f5
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:22.2320
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 57JFX6CDyr23wJf1Bt8PbTxOQjgZb3EvGtL6nkdfDRSTSG11TL/RofJ/QS0yc1eN7VSZy8yuCKLdZqKdUMgVkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Proofpoint-ORIG-GUID: YESK0mOIO_eaa7FSKlDCmYnRCk970ONm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX8H7G9mZ6hflR
 6rMksaECPJZ72qkmk+I/n+QRcpqzhXJx6JaiCnV6jVmHO3ObHdpjbkhH/IoNtujf4QaAvwYoend
 JV/n5eOjmbLJ0xoCDPFOXyy+6nki0rE44V1pu5pb2s9w6YG5Uh5v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX/AD52+eW3onK
 SGK5LjZkoaet0JJcFfW4Q+tD7Un+vilMxE+p4fMsnc11YHsp1JSuoYopcWn9RG3mkmrZm4/Cn18
 8CzmnkK6eMr+5aNVBxCDNORCSEFeT6IY8eRpSJSRcGAdLfKL3MZvxhqRICGuHNcMP71sLMCc5W3
 SxtwLrzQR1oW8o/rDJeybvdN6Ao/FU6ppVyuHFlJis08qUP/QqMl/c1KfaZJ2sqONEDW6/uneoQ
 WZJB9nAvHH1V6Ddzu922v7WfrHMASYmiUJiyTXmLmA2ga0Bs6DqtJRjWpiebL+ZoL4MrYGflXmN
 DIb64VK1/ocCxyetvWMqtSAxdAsF0NQChvizgyCBWMLpzedrKJF/XowIulQur6d/mVLV6uer4yp
 u1KxJErWDE1G0xO3efQ8sA7fCNR/DOTUsrFPKbKP6URSbu1naJZzV0t8PxIO7H7ae3brOG8BamW
 VSN/XUss6vC+y6kHhtw==
X-Proofpoint-GUID: YESK0mOIO_eaa7FSKlDCmYnRCk970ONm
X-Authority-Analysis: v=2.4 cv=HJ9WhYtv c=1 sm=1 tr=0 ts=6b0db45c cx=c_pps
 a=miuBlqXM8bFb40OTON37XA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=95OGh_6Ug6AWkwo4eYwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

For channels 4 to 9, the M2 divider is used if it looks closer to the
requested frequency than M1. However, the comparison is done on the
largest multiple of the requested frequency below each source, which
does not tell how close the resulting output is. For example, with a
3000 MHz VCO, M1 = 3 and M2 = 4, asking for 500 MHz selects M2 and gives
750 MHz, while asking for 375 MHz selects M1 and gives 500 MHz.

Compare the output frequencies each source actually gives instead, and
only use M2 if it gets closer to the requested frequency.

Fixes: cd1678f96329 ("iio: frequency: New driver for AD9523 SPI Low Jitter Clock Generator")
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index aecd94db28bb..e6913ef36fb0 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -415,6 +415,13 @@ static int ad9523_vco_out_map(struct iio_dev *indio_dev,
 	return ret;
 }
 
+static unsigned long ad9523_chan_freq(struct ad9523_state *st, unsigned int src,
+				      unsigned long freq)
+{
+	return st->vco_out_freq[src] /
+	       clamp(st->vco_out_freq[src] / freq, 1, 1024);
+}
+
 static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
 			      unsigned int ch, unsigned long freq)
 {
@@ -433,11 +440,10 @@ static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
 			break;
 		}
 
-		tmp1 = st->vco_out_freq[AD9523_VCO1] / freq;
-		tmp2 = st->vco_out_freq[AD9523_VCO2] / freq;
-		tmp1 *= freq;
-		tmp2 *= freq;
-		use_alt_clk_src = (abs(tmp1 - freq) > abs(tmp2 - freq));
+		/* Use M2 only if the output gets closer to the requested rate */
+		tmp1 = abs_diff(ad9523_chan_freq(st, AD9523_VCO1, freq), freq);
+		tmp2 = abs_diff(ad9523_chan_freq(st, AD9523_VCO2, freq), freq);
+		use_alt_clk_src = tmp2 < tmp1;
 		break;
 	default:
 		/* Ch 10..14: No action required, return success */

-- 
2.56.0

