Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426705;
	b=JIWYzD5AxuEpOCkDjEe/a37QUPY0c24fY6oYrxDDVJtEytDvYw8z1junnIjzsjOq8ToT
	 +LMsgClHCg7Lb6PLCrTHFUQAdnVGErQ662yyp0e4kU6W604hx9qucgd0EwxhzYR4jjD05
	 3YRgTVJC5PF4qK2OAcgB/7lAxneQiYCuBy1vzFDdE0+0YjQCuWZfUiPiQpR+F9nlOrqQI
	 VlHo9oSKXUgMM3O+5VYeJiG4ZJ4c6zJVphi6eoMpqRh0KsqXSZpk3n4V4Z5GTtC4L/rxF
	 WBuBHs2Mo1i1e01aDToVeYFiCG9aKhg8qx/bBnVHeRnd2+Bdy1MNik7LImd/AG1tIlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426705;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fRjYuCa1F97cOdUQ7sZC76L7wOMBOCAcp4JhibYPQBs=;
	b=XHu54rzRvz9OwVHUsrlOrzOnPaQK6M1ViIwSsflXHLPWg9gK9vZXJ3bBbKI84HRWqCJ4
	 mQGTxTy9ZkyNnIHLf+DSvSSqcvZhkYCOQt5JR7yMpObGl/UKxaZtRIIAivscdgOqYPtTT
	 tigr696OIXGJnYDKiPBaWJcxfGp1KnBqMm/Da9TxZbL59LCR5NoKn31MckOsUyXNjlwBd
	 IV6liNmMJ2pxCu6D/cyD/EieGt4+0NSOSqCMnXxdTm5pdd9QspsZnaN4aq91eeO2teUxJ
	 KZUkJF8pmgxB6oXnObJjER9+a/3+VOxrFylzlCFlR+6zACNqrzw/F3/DRxCQbBtLhww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DH2CcVy+;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Z1+xxDnM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29700606A31D;
	Wed, 16 Dec 2026 13:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DH2CcVy+;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Z1+xxDnM
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdNEB2069937;
	Wed, 16 Dec 2026 08:11:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=fRjYuCa1F97cOdUQ7sZC76L7wOMBOCAcp4JhibYPQBs=; b=DH2CcVy
	+UJdXcHBChYQPD2X+qgUjDunTxpgBalL3dzSjCojLlU7/WqGptOYXWn0R2RdDgD1
	71AZBQWBFkw6z+dmc+i9Zgk4LY5WRMv6j07vXjEYU+ncHcqgoGfZpvpBhpk+/P2L
	Uf+o6TfMCxxLUYNxUMaAUFdPlhyCadH1s8anHobkbbmOdEn5K9N+hUQgKRlSxYmP
	rQPrY0z1AzrwdDMbJVOv0mLze6sq7mwEfiZcdffy1LZz0BVKXdFaR5uHmVPHEdkI
	Q0hdP2vRF9pOg8l2c4eleZa8ecgySOU5MwE+ZP/z4D6B0eHP1msYYX4iOzkso3Qc
	UONqsXVyEUQ7t3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=fRjYu
	Ca1F97cOdUQ7sZC76L7wOMBOCAcp4JhibYPQBs=; b=Z1+xxDnMJgHEerJtInD6+
	XETf+Zi3fMBn+5i8N6Zh81HSa7VN/HlVPrj/9qVsW7npPggsuzZGZ56ExJsEFNsH
	RmmzGHySJeSt/VvX3nzdWluisYe6lmapVqrmmWJcKk/IxWz9PKHPb5k8eOxPtbme
	oH9VgUVfvMgWkh8lDFzcQ77cPbRTxqcSdiK9Pd7xtBAIkgKjoBnHLNQ5BXaffU96
	uHU+RFCHlec4LR+kuR4ubyHmY+t9JgO6c0vG9TCmbLZ7Nh3oDNhrcMv8/DjzYDdt
	aSDOGkpDAaglaUlDew62PozFe6bWhUprulT3YZ3l2r4ZtC7ZBneGN4X5ubM/kwti
	A==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013064.outbound.protection.outlook.com [40.93.201.64])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8h7y7-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:11:31 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JTw9bRveGUTq36WuhSizwOd6jQzm8bzSbS/bNGUJpRkuNJnBvj26b7SYDzL5AlNxBHiqd7r+jYmmT9HYa3w/lVGoqjnxV8ivaxQFnLklCAEM+Odc7A10vP9/0r7yDqP+2Ez3WhcsqC/05Z1DYoijLoHpLzvGoKKIHIOWZFaGlpUv+ZhUQZcruomSYITLeCFP8opv9l/aJWO15uNO3buXyYaAXsgy6VXaS+n5wyUFlVyL2WpiCxbqqGpA7iqvHXS+e/CkjKED9HCAVNyS8/JQUsF0q8FPVgoAtFyFvoAPFgQV6mgUS+Za7Xev484NdXlgc4AD4D8fTqMa+su1QZFntQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fRjYuCa1F97cOdUQ7sZC76L7wOMBOCAcp4JhibYPQBs=;
 b=nqh9VBCaYhSAmMBz1OL4ytU/UgJEjWgnvWdFePSIRajDY/+m/6ziCrHyvty/oqzYMxbhvNykUT1ybB6yr4c5+a/HjLEIqHMxs26FJ5TbEx1290hz8T8De1fs/gei2UjGnZ8pfRDilZSEMZflX+yJli5zAK5M+NPcoYy6zuiof+nSp3GqXiFo91OQh/HRwny6wtjlOxfi0lkI1BGRgzcDcCa5k1tCQuQbFEj4qsFth3hNKD2EhJZGxUO0IJr7TGyCK+OLbiIZLSqgaBgZCYvZa7SgJPhZQVhk2IHTJyEwiN+bd0FrrWcglrT+Bm2zzei+oOdkdJ98cxaZKUSYYuI9tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ0PR03MB998628.namprd03.prod.outlook.com (2603:10b6:a03:40f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:11:29 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:11:29 +0000
Date: Wed, 16 Dec 2026 13:11:25 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, George Mois <george.mois@analog.com>,
        linux-iio@vger.kernel.org, linux@analog.com,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261216131125.5121c628170d304f@analog.com>
In-Reply-To: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA2P292CA0022.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::11)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ0PR03MB998628:EE_
X-MS-Office365-Filtering-Correlation-Id: c2c8d52e-c617-4997-f64f-08df5b7618bc
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261021135927099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 CrbsZeeXE46y+WdOEpx/anVfcbWFtEUs+uG2ickSszaKBMI/u66qcW8by77NavxxKhkRTzB2hRcUOKD4NWJfeCTVNQwM/fWfUC42dDJ59q84XHBYls/rfuyy630S96kdPAFcHIbtPla+B/UO60edNiaTJ7fIqJy9bWY4kqTHd2EAK2ilABpT9II0Z0TXni9HCiBnnMD2VcrufMZK1Q1hfWG7129MWI/87AbWD8jQdYfAgGIs63j33LQrQepjxoKJokTv1NO8q9ghHEkbuAJkFj8p5cUMbmnc+8Fco/ej4NUaz3l7KyUUHWjUkjjuEBbCl44Mx239Cbo9+qXPcbWScHPg4x0OU+1PLwgaaW8LB9Fkft7t8J3AV4ovSSc6gGwqZsy0UEumFtT5ptMhhyy5tk9LZnIRTnR6PbhCicnMgw0qKbDa6rf2qoAzlNcWBaVYwtI7xRmTnIYFbHyYUAsuoDjhlxuIQgYGOtdQgSzvSEkkbyU5n4up2IX7gjQ6tVMhRm8OofSlyFoHCH2WTWXzws0oHunrjuVtII/A65PzhQfJ2eFRcxWWEkfJ9sbk+i9LBYESz7XGfBFNh57z4U34MDCx4QK8+sXob8QQSPbFlDaov0HJb2PhRtqxWAAnjzFrf0xkpcQdWkbO1Odt3gnzV9VADftZ1w/7IHIoYmjQVo8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021135927099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OFYyYVBNckd0K1BGOWhHSmxVRG52aE1zWVU2NUJmQ2VTbHdNdktuS0U4UFFo?=
 =?utf-8?B?MElHMi9EVXFFbUNmVzJ6YXh3WmRTaktMUWswL2FTalNmdWkxUGplbUxydzly?=
 =?utf-8?B?Mng5d01LanB6VnRiUTU2SCt4b2t5TkFKeDU1WHVGZVJSVitzNjYyZm53Q2tY?=
 =?utf-8?B?U3VuNUpKSmVOaVNoYmlydTFUcHZiQXBxS1EyYWNCVVhFTHFjTk9wdmFJdlYx?=
 =?utf-8?B?VXh2Z3YvOGVRZGpTMS9od3BsRURhMmx0cDR1OTNQM2trRk5seDNjZWVGY2Vj?=
 =?utf-8?B?R3NMbnhzYmlwSEFsT0YvZU1mWm5MWS9UVDdDam9US0hFU1pUVjJodGZSdlM2?=
 =?utf-8?B?eFRwZ0lFSlpCKzVhTDlxTy9iQ3VEL0swOFUrRFNPYUpMcU5LMW5EUjV5MmFZ?=
 =?utf-8?B?cEN4czBIYm9rcHo2b3VFZFlDbno2Vm5nOWxIYjhIdWxRZld2OFFvMFVhcFlQ?=
 =?utf-8?B?eW5lUjdSUUUyK2xrVitZVFN3ekRxdWJXUHJpT0UrVzAwWG5VWDJydlMybnJk?=
 =?utf-8?B?cmVHMkpuSEt2RGtZakVqRE9INGRQOHJsWkdQdVI2b0lnaDNocU9ac2RxTzdI?=
 =?utf-8?B?VWxvczZHLzFIdjF6ZVdNbUJsSWFDTVZmY2JqdHJqTDhYczBka2I3cVJkS2VI?=
 =?utf-8?B?UUhnYm1nQXdkVzlacVJLTlZCVXlFL3FqUy8ya1A3OC94MUNmaWMzNmRBOWE0?=
 =?utf-8?B?ek1oZmsyd1AvN21yZ3RpVVdMdzMvS050bXBYNTl3VDZmb2F0N2txRDB4OHhG?=
 =?utf-8?B?dG1RbmZkVEl3UWNkeGZBREwvQ2U4bmxoa2l3aWpHVVYrRXRFRWdMMFZhQnMz?=
 =?utf-8?B?OUdRUXpZZ1JxRC9KMjBzU3NORXVwQm5Oc3V4WE8zK3dEUkNaTWdPeTN6ZlZo?=
 =?utf-8?B?Rm9idUR6eEJxUGF3R1JiQ3FRYXBCOHczSXJyTGxFQTNXVGhZOUJJUGQxMFVP?=
 =?utf-8?B?YlZNZnJVUTAybEFzbUp0THVFYjN6YWFTT0NURVpjdWVFNlFuTzlDWDBGM1B3?=
 =?utf-8?B?dHNvYlB3N1E4K0VWS0g5WFF6dUpmNWN6QitIYm9ldG1oYjBXVi9zWGhNdFZB?=
 =?utf-8?B?MUl6c1EvUi90OUdmcThmVlVxam9kQW92VlQwMW9mN0Y2UzhqSzdZc3QwR0Yz?=
 =?utf-8?B?cjdlOXdQYnRJNWVkc3E1cEtZQ29DSVptMGorMHJFSnVYTk0rOTJUMWpGcktF?=
 =?utf-8?B?VVF0YlppdVZCbEdrN3pVL2JFMGRrVnZGMkR5bkg4ZHVyT2dLb3pNZ1VOVkk3?=
 =?utf-8?B?aVR1RUJjbzNaSk4wUkNDQi9wbGthb0lqNXJEUXNDcHhsZEtTWXBqdS85dTIy?=
 =?utf-8?B?WnREclhvWGFBTmtVd1ZyaXNYTVFnNU9wbEp1bFQyVEQ1VWNKamovRnNXbTcw?=
 =?utf-8?B?eDl5OVMzYmI3MGlsKzRpSmZYZzhFazVpc3Y3bE5Fa2QwbDltcHdUSnFtQkxV?=
 =?utf-8?B?WklYVG1XTXJneTB0QlBxOVNPZ1lWa3BhcFNvYmtRUGVUY1duMkg4YmtqSFVp?=
 =?utf-8?B?azFjY2NxUmhISTNYWE51cXlzSUdPdTZFMGJ5cGJ6cEREZmw4NSt4K3psaGUz?=
 =?utf-8?B?UzREUXZZRnl0SFZCVEp3T3BYSFdySUtyN2k1aUI1NHFqZEJHa0lkRGxwWjFX?=
 =?utf-8?B?MXMzR24vSStFb1RFVmg3TWpHajlzSk9RZ0ZBRVlsWkZmejBGVTdtZEszSEJY?=
 =?utf-8?B?U3JmZzdJd0lXbit4bng2UzFQcWM5cnBwa0VUcVlydHUrenhQVUw2cEtNU2JV?=
 =?utf-8?B?VXJ1MVlNNGpuSElyUThqUUxtcFpTWVFrNEREbFFiR3VpNmxOUzRwZ1J5K2V2?=
 =?utf-8?B?MnQwMW0rMjkyQTV6TDErNm1qb0V0ekxTSnRoUWkwbDRRYk8vRmIweVBRTFVK?=
 =?utf-8?B?ZnFuTzN1QXpRVWVNVExxTTlSZ25kNkxyVGQ0Z2p3bTZvSFYrbHRUODZ0VVBr?=
 =?utf-8?B?RjBsbEMzclRlYS9YbUYvejU5Z28xNEFka1FNME5ZZjh0c2hpSytaTjlIUEtV?=
 =?utf-8?B?U2VhTi9pUEVsZjBZVUJOaVVhNlZ6a0F6VEEvRVR0K1lEY2dqcU9xUkVqVWh4?=
 =?utf-8?B?bDJtbTFEV0laYURjeDZYVEJRMUJyNUl4d3N5V2lXYm5jUG1JcVBWNytvS1FL?=
 =?utf-8?B?QW1EQk8yVTBmQ0Z2aHArajg4VFRnb0g2Q3hkTmcwNkJzb1EvM2VabGtJVGt1?=
 =?utf-8?B?MDFvaHJJTlRmT2w3N1h2S1c1Q3VyZ3liTlZFMkgzOEdSS0VOTUZ1Wkl1Mmds?=
 =?utf-8?B?b3cyUWs0NWhHWStqQmRpVVBPMG9qL2NmNDFVZFJ5MGZqQTBhZG8xUmQxajBF?=
 =?utf-8?B?eFNJaWtFaENLQUQxTXl2a3N6K1Ribnpkazk4VktuZE1jWjNJN3NhQT09?=
X-Exchange-RoutingPolicyChecked:
	ThuUMeIFZdKrPgrhkrQto+ceOLwweZD6+OPFnbHhQNV6YyyoxDA+NniSkWiIlNL5crP5iNxDCMrg996kmC5JeJ6DG6/uTvAA2Id+HWC+zOui7Q+OBg5NDJA93jM9hdH+qzvEnXYwm4dyWFUfHaOzD8Nl01vE0dQtwsIlx1dgmIbiWxhDGwtX4trA4A3FC1TAWQA99huOTgIAUWtqhhY9z0+CsV7/c+pVj8olv3QgdwhIgUNvQJtJTAeKip3qbmfu7mbnrjJhHXxQpe/CZuUlcN9OZnM+uxh1oQc2lPzk7yKfpry39OzQSnGo9n3hTTllxi6uBedrb0VKn+Y+xlfAOw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2c8d52e-c617-4997-f64f-08df5b7618bc
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:11:29.0574
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8bKc9rHD9cw/47/ky6SVm00liXRYuG+Lo3duDjsZBBhoa6wxEDeD8oqqyRz8VIrOb+P7BhKn+fZfXaozEcz3ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB998628
X-Proofpoint-ORIG-GUID: UsSBdHOBIMkdTtHOD8NMkuaw1QoM8_XJ
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b228e04 cx=c_pps
 a=ff0lUGClKvTotTGlvMT8aw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=3CWwmHpWWMdW56ZOOXUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXztishqMLgHWW
 NiY7KWthrMfeor90pzR1N4TsMQ25S/qgo83s9K4C5mbZW9tw3MYLst6/JfXe4ztH4xYLjZjyKjx
 i4B6HaJxNzb8aHZ+/VH2kqjwKmn2ei+WPkL0jUAo2Un/m6JQqmFZZY2IwqrviLp1gYObZBy6LcS
 B7HT3vz8F2/kw/2xhenTxbuYW0nWFCeOtP5dv+0RPy2z8LGOBeHjJBj4fpbKPFahs1b/vVs2tgM
 UcudY2pG5P3wH31pxSE2V4KyYPSbgv2G3018hPylLiaoKIhFo7j6I1GromqkxycVB3qaT+5TKgU
 pCNsM+mYXguzSCo5rmk5vM/7e0L9O6GG0++gjjJqsPe/8x94gr2/DRnXyBrqEd/ehqxgou8tGTX
 37agr8K+ZcNpPedoVhwW21KJsSCAKHfzUQ3gBguDgA0qG3JyVrlPL1mbzd70DBxvjTaUFaa2bVx
 poLocTTg0i31OzUYoHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX4ZU/bbtdLHc7
 j7sC7MG5PZivLwSmfQdYy/KvOmB9bg7bkpFrG3ApAaEOc6MK2OLwrO75ZIjI+mKXobvUROOSXM8
 0DcxFdSNQ0w1hrQmkCKD6tOJZbIAPnpGy+6uX7UtYPgEDXZtM1Eh
X-Proofpoint-GUID: UsSBdHOBIMkdTtHOD8NMkuaw1QoM8_XJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, 16 Dec 2026 09:51:25 +0000, Rodrigo Alencar wrote:
> On 16/12/26 00:47, Jonathan Cameron wrote:
> > 
> > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > +	{
> > > > > > +		.name = "calibphase",  
> > > > > 
> > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > second user of it though...  
> > > >
> > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > Then, maybe I could have it documented under:
> > > >
> > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > 
> > > Also meant that maybe it's time to move it to a normal channel attr
> > > mask. Up to Jonathan though.
> > 
> > This one is 'natural' enough that I think that is a good idea.
> > However I think we just ran out of space.
> > So we'd need to add a new set of info_mask_* and the available
> > counter parts.
> > 
> > I don't have a particularly clean solution for that.
> > 
> > Can either go u64 for each of them and have to bounce
> > them through bitmap_from_u64() to use the iterators or
> > add more unsigned longs.  I guess the first 32 lasted us
> > quite a while so another 32 bits should take us through
> > a few years.  After that we'll have to just add additional
> > elements and have some.  So my preference is use u64 and
> > have slightly more complex core code and set with BIT_ULL()
> > for the upper bits.
> > 
> > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > no impact on 64 bit systems.
> > 
> > Whilst I have been assuming we'd need to do that sooner or later
> > it feels a bit mean to make it Rodrigo's problem.
>
> I would not bother. However, read_raw() and write_raw() callbacks use:
>
> 	long mask

Indeed that's a problem. Not the first time we get hit by something like
this. I know it's not very encouraged (new typedefs) but for things like
this I really think having a specific type would make sense. Then we
could change this one place.

Since your series also touches this, It is the same story with clock rates. If
we had it like

typedef unsigned_long clkrate_hz (name does not matter much)

Moving unsigned long to long long would be much easier without having to
care with all the providers callbacks.

Something that would be future proof would be:

typedef struct {
	DECLARE_BITMAP(bits, IIO_CHAN_INFO_MAX);
} iio_info_mask_t;

But bitmap would not go well with how we normally statically define our masks
(I think it could be done with some nasty/tricky helper macros though).

But,

typedef u64 iio_info_mask_t

could still be reasonable, even more if with time we have
helpers/accessors in core so drivers don't directly mess with it. That
way, it would give us more freedom to change things again if we need
(without having to care with a ton of users - assuming we do things
right of course :)). 

>
> as parameter. That would be a massive refactoring, unless new callbacks
> are introduced and the old ones deprecated. Maybe that would require a
> separate patch series. And I suppose it would need to be done carefully,
> for instance, instead of using val and val2, I would have an "union iio_val"
> to cover multiple formats in a single type, rather than having this integer
> breakdown.

I mean, I don't see any other way right? Either we do something
incremental with new callbacks for a new info type (even if "raw" u64)
or just one massive patch converting all users to u64 followed by
Jonathan's suggestion.

What seems to be clear is that this is something we'll have to handle
sooner or later.

And FWIW, if we end up in the "big conversion" train, I can help with
some of them.

- Nuno Sá

> With all the above, that might be too much for now.
>
> > 
> > Of course, maybe I can't count and we aren't there yet.
> > 
> > Jonathan
> > 
>
> -- 
> Kind regards,
>
> Rodrigo Alencar

