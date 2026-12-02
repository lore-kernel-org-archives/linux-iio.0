Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231168;
	b=NsHl0pdTIIJUB/S+7vNc7HPwAz/0FpFenSzRex4fPxe+djieSwiWob4dg22bmwPqA88d
	 y7QQm4dxehuPr+bHr5ve5dJitT4plcNs2M0Wk3AjNbYSoKhwZ69LA/UbUYeY8u4/PDlIy
	 cyHk1XefcfCNdbX5gYlIC8XoJa8sWDeZMd51swqIOBUpTrJ1OzdAlIzeMXUftdRTd/ziZ
	 1HOWSWnmm1l+I5hgNizmP04rvriw9sAbZszEcB1JYM01SURQeQTKjSMSExTHRfXrC/qyu
	 cZ6cQLGsVOQyLZ7n2obm7TPXbHr9n3SAtxEacmgCV4/e6Nwm+4Qx7wEjK3QNPJltT0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231168;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Subject:Date:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3Ck3pli/kBSZuIXa3qGscpKm/CeGek4M6iopa0UNUng=;
	b=qL8O044UeZTP2Lcl1zer3fotyzC1oi4hW9HwJvSf1Zc/b90XHNVCT/R9a2Wc0y3etwLT
	 +tEN2hWxMq2p6BVjYSDwNtdplkaf6e9W7phPHEziqYXdr7RicTMJ3+M3Q0sdNmdz9BTTY
	 C2Ng7unG+sDJpyQAbo+5mPljL3I8EiwLu4myFxMa55R9HVPDvVkrlFVC+o8xR4hXsYT1c
	 pWoCI4N3DvzXpRotDVJ5NIK7AbfPQCvxx6gPH9c8Ua7yybdrym/kYc7/AFAAkkUIYneKr
	 ZutxFh7ntz3nu1mC4PWNaxT65JDTqWiPq2o1Irnp4SlcPSPTbkC1a+QoGUYwSJLfjEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nJ8zleiz;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Jo+EMECO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DACB606A323;
	Wed,  2 Dec 2026 17:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DACB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nJ8zleiz;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Jo+EMECO
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxBvv1227497;
	Wed, 2 Dec 2026 12:05:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=3Ck3pli/kBSZuIXa
	3qGscpKm/CeGek4M6iopa0UNUng=; b=nJ8zleizL6NZtEBrg1AODo11I1jE5FZI
	X+k/ytRqoE9YztpHyABTSG18TMlVNGw6eqyIaCvSLXfzK9JhZ0PetgIqkwVMTU15
	mY6/nwQR2p0+/Vs1rhx3GU6gvK1IeaTC2vwGuPZ459niCzLK9cBQCoU1knR0uIZv
	ZroMWx0Oo1qRJ9f1TtY8iHVEhVCdzHjiW7H12VadPkS/VbaZo6OBbM2eu30Ymb+M
	nzTMHymLfLP1FeIpK/3ncPnSc3IO/r5P+02h5QXbLe8+fH/JmV1yBdMOkKoz4Bsu
	iOQnNIITeVgddv2PfG86lZO/mvglXVtknOlkOH0v9UmEw3Y6/4GaWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=3Ck3pli/kBSZuIXa3qGscpKm/Ce
	Gek4M6iopa0UNUng=; b=Jo+EMECOZ+c2XwV+IjEiZgxTG8QcYKxPBIzjxIMcDoP
	gMwnEJXjLg1ugi75u8Tii//7C3ggBZrBTIaZ7Xni3RczGdRpZQt/uX8K36Ar7ZRR
	FMjy+ES1GM6lhe8+WNbwHoaLNJibW47T5PZXh0vx6RP477/eYOy2a7BIqVwcW7R8
	gv20WKuwPynDevRTXLHoYLFQhAVqqdc7dmaAMLij/3vbrUgUHAXfJmaH25f2ReyC
	MlQrMFnw79fV+eQZotnIeLQrTB+PWi33bXJs8L8WY1Oce2Ru6CvXCxG2dNaodxMf
	JtWwNKyMrCNJiutBrmgCH/s/ZZhINXyGTYGbOmBu6PA==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012010.outbound.protection.outlook.com [52.101.43.10])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jaj101frk-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:05:48 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W7/BkTdYpiDNwhvfTnXSbNnvmL5WmFIJ9+AGDaLgUYQ4Sq53faEZpiCBBb1YC1bc6LWsbkNcaUwhLMJBW0/UxhST621s2Q+L4LJQRW1wnJM6MDUMPoxS6+J752jvgPL1GDHU9DGI/751cYL5c0ueror3hETIVzED+ZvKDiwtIWF4kYN+ny+87WLP9URfpJkemaXnnG+hqM8D+rt3JHszhUUz3fOnod7H++cFORk49+BvRvMvbZWYKJpJK/ZIWw+xblsLlSAB5j0UFhhR5Giyt05VwA74QU7vkzgwHhkPcKcVvp8KFw/UHiwhki6js6VWvbHtin0flSss3koMrtvHYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Ck3pli/kBSZuIXa3qGscpKm/CeGek4M6iopa0UNUng=;
 b=wI/520wzfC/Hzi5axiWLUlOXBBUVthju5PXz+9h5xay/Z3FNFVID5msemyUPD9m3FWSm7AwA+nLifK8R9xJv594qwkk1uqIlPPPSFRT5zccL8VgplEX7lgIdRdbHsIWSJJSeIblWW56ShfDT8/Sl3X+qgAEnlxfeELfvjYN0n8uZ8Lpr0eIMDwKMVOaE0a1jwiWdz5/MLyPXsyjAfBJn+nvy0G/TIpPmiBU7It+IQJd7n4HcM4ruovvpim5GB6IhIOEG6wITezAUPTG0XhNQWj3OwSwDKwrrdzpVTPx7ZLAP6LVQBni3/kMJxxVgWaICh5HM5W9bSkqvx2utvf8Qaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:42 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:42 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v2 00/11] iio: adc: drop platform data from some ADI ADC
 drivers
Date: Wed, 02 Dec 2026 17:05:32 +0000
Message-Id: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4X07JrSAhJP/IfhsJQV1iAlbSUSw
 r9b0Ktze8nMvFV4ckxeXJNVOJrZsx0jqFMiTI9jR8BtZKGkKtIYYLaALcNAHZoFpgFDiwGh0IQ
 oSWtZaBHXk6M7v4/nW/1l/2oeZMJ+tzd69sG65VDP6d77WVT+1zKnICHPKDNlqWWTXyoccbDd2
 dinqLdt+wD6MMjh0QAAAA==
X-Change-ID: 20261111-iio-adi-legacy-platdata-63eaa0e33063
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>, stable@vger.kernel.org,
        Joshua Crofts <crofts@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=3904;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=F58pA4/jjoDVfhRuepkvAIWXx70JNbcN6EXlHvpk3VI=;
 b=fbBq87abnjGm1XC9dnCwoVym+t50NGbh9db4so0E7vnugndqPhwhU8yDJ43WyZpWaLDiL8Vex
 SWgzM/OPtEWBNanP0s28RhDyZCisjTQ4QdtBgA2RRWsqhKXdM+H1wgC
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0169.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:55::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MWHPR03MB989340:EE_
X-MS-Office365-Filtering-Correlation-Id: 7289c36e-4abb-4949-ab80-08df50967f7c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 fo8+PWgwwrfSqoo+tX7X+hhRncMYJm2qPcBgsrIQoSo999DLvIx7UbPLKdyrzzZr1rewBm3EoBmP0FxXAyXcXl03NVcnHEEEQsmldUEmazIY9Cadns1yf8N4XyZc7HhN4r6g/z+WNeGEg3/zqQ1x/lA1x4Jhsj61yMI8xE6+o6DadTpUr4EP6yfITf05C56WiI+ppuq2dzx6ZMfey+oQzp7GblvNBwBO1CAVDV6SKJaSO1eOgb3qQEo+7db32P0V9f7ODn4jKHbkE90hUJjL/qPZQaVDpRvR4lOC8K8vCNfUbsIz+4Qi0vKJGHUdd3C7EMaF3T81PhNIGSOz/wTyBKTsoCgx1GOLmt5ah0jGi647niDLCX7hZVD09tjfWXWyBTTCGMQoicnzTRObtJvOmy3vjns2ls5TYrpqqqUXyYwS2QQWW64ephvHFT7U/nLvfD0vbRFr18709CpP24o+buKZQV86BEDQL3+B7Ri+Z2sjnXkL8sU/ShmGMooOs/3BUrODW4M5D4EkBiB5HPZIpvg4pCN4+qPiG7evX0cQ0iImTq/0UlnDTKiMcU2gjFFkeYwg1UxWHpbnw5HrN29Zn4tbwzlQIqZxGJ4lsDItNCofXgDDpTFdMbG1JZzQER9H
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UCt1RGhrdm5UV3BxS3luYVc2eFo2NzEySE9CZmZhTStLQm0vWVB1MkJsTHhn?=
 =?utf-8?B?MUlyRU90TUt2eXNuMjBTbHRTYlExbHh0Yy9FS3RwVS9mbXp5anc3TnRqdmRT?=
 =?utf-8?B?TkFVZ1FTclpaVHJ1TEpRUHpGQWZMaE1hTDJ2YUJPK0JpbDZLNW1SMllzVjZw?=
 =?utf-8?B?QlNrOHhUUnVheU1BLzRKbWs1NDYwUW9RWDFZWFM5UTVrdTFsT1RrWXpvWHRw?=
 =?utf-8?B?My80SDZOZlFxNkxmNkFvdktMUU1ZQmtpclFZQlZkdElnOEJMVk96YmhpMStt?=
 =?utf-8?B?NkRoUUwrV3JOZ2lUdk5SNG9tQmxJQitvMHlabFVQNGYyNWVnblFxNlg5bjNS?=
 =?utf-8?B?V2kxSU96SHo2ZmU4L2sxaGJyQ09mQWQ2a3lUSWxrMWNoWkFBbFh2V0hOaFQ3?=
 =?utf-8?B?TFRPbVF4d2ExOEVoY21xUW1Eeno1T1FKS2E2M05oRjIxcndNSmF5MWxrZFAv?=
 =?utf-8?B?VUZObmNNVk80aUo1SEx1UUxZZG14cXYxVndIam5aZzFUWlllK0RFVldCbFNs?=
 =?utf-8?B?Z01UbFB4YTRFUHMrdFlOallLeFI3Ry8yNXpwaTZXby9mQmFnRHZJZSt5NzV2?=
 =?utf-8?B?SnhMRFFGTzdKbGYzVHFiVGtwdi85eVRadnFYT1UrNVhQbXZYMmNyMHFXMEQw?=
 =?utf-8?B?YWkwYmJhQ01iRXVxTnR6cW9NbUZZY1pFNytmaWlYbHNBZTEyVmlEcnJ5RjY3?=
 =?utf-8?B?aU0xSHkzT3M5MXdNeGxQTTRCQk5kR2Z4aW1ieFhLRG9JeUZhY2M5UUtLU1JO?=
 =?utf-8?B?MFNLeWhCT2V1NldLaWJwNDJVSDhkS3Azc3d0dmpUcnZCZ3c0VGd2eTBpblUw?=
 =?utf-8?B?OTd2SEtlcTIzYmxiZ2c0dm04WkRrK2dDWFV3STJjQkJ4SUNhWnpHaTVVVU1t?=
 =?utf-8?B?TUlYaG5JWlErYXZXWXl3TXg3RFBxRzIxVkR1dnVYNjc2azFmN0p6NTJpRU1Z?=
 =?utf-8?B?ZzVYbUdWWEhrRXVYOVJKTVY4K09iMGJzbGJUQVZIRW84SDBqc3ArVUovSmhz?=
 =?utf-8?B?NVhmenozR0lqS3FNRFJYTCt3eGlTZStUdW8rSTZ6UkthK0IrRndyMUtKeFcv?=
 =?utf-8?B?ZG8yb2lqMS9KY0g2Y3NCUHNkYWIxYWZ6cXVGcFV5RkppazNwdWtrZGNDRmVh?=
 =?utf-8?B?TDM3Wm8zZzFzSzBoQjQ1enRsQllRRXNVbTVmMDZKcHR0dGFsSGxLYkRycXlk?=
 =?utf-8?B?SHR5VkhLcEQ0Tkcyd0RnenMyUTdsNzJpd0pPZkgwcHJqSXFBMkoyWEplRjda?=
 =?utf-8?B?TVdUSVNsMTd2TUdXWndRb3ZVMFMvQUR0ZjhRdGwzaHkxcXd5aVpZYUxiWTVp?=
 =?utf-8?B?K0lPcjBrZWFjRTdTVGJocHpqL2RHVWpqejBuWlZBZHp3bHBwVTZoaTVwZzlY?=
 =?utf-8?B?eVdSdFlUQklWYzgySEhjUlBRK1c1M2xrSDhJMHZ0bDFCcDJvcE5KcFE5QUly?=
 =?utf-8?B?MnVsdUVmQmpYNUxPSmdVU0k3bVMreVhIa281MjE5V0RhZGJ6L1BjOUFlUEh1?=
 =?utf-8?B?MzFnR3V1S01zMjZ5ZjlXMVBzUnA0S1FsdytyZFU5NXdmRTNFZ3pRSURjNVp2?=
 =?utf-8?B?eXFmYlpOYVlGTU9La0l4d2h5eEdESUdsVFlyZXF4UjVObDliZU8xbGk3VldL?=
 =?utf-8?B?dVlNTitOTFRuS1BWa216cmxDQzJzOGllVkMwTGFDSGxnU3NTYjk4ZFd6Y1Nw?=
 =?utf-8?B?WGt4T1dUbk5SVVE2YTBhS3FqT2pqN3ZnVDlidGRQUVN5UFNjQjBob1pRNms4?=
 =?utf-8?B?bDU0MHVUVVhISS9ObDZNWXViOFpDY09HdUtKVW9HMUZBMVJEV0dsL1QxUzFU?=
 =?utf-8?B?YjBEQVBjK0tBVXZxU1l4TUxvSitBUXVnSnk3NStkV0Z4VGdFeTc4WFM2cTIw?=
 =?utf-8?B?U2gzK2hyNENLRE02SnBqTklSdE15cUNMeDIrb3pwNHZoUndreWNueHE0T1ps?=
 =?utf-8?B?Rjl3YlZQdC9qOXpnR250SFMxZ1llRjQvZE5tR1ZBbklROGJhQmhYNlNySEJn?=
 =?utf-8?B?elU2OFBsMTdGNzRHZTFQTEM5dnBETUE1NDN0Y3dza2sxMjRldlFqVGtZdkNR?=
 =?utf-8?B?U2RCVm9HYzlzOWxXREp0U1VwSTZHQXViakU5ekt1SXJ6Sk9RMitHcXg0SzVY?=
 =?utf-8?B?RXVPMG1vMHFEUGxLRW1BWGVlRjloUjRURFNJUTJJWEE4eWIvY1VGMGZqUmNq?=
 =?utf-8?B?cWZUWUNtYlBFc2hGdlg2S2k3NjNYcVZPUkQrYzk1cGc4NTZXRHNsaDBsRnN3?=
 =?utf-8?B?aHV2djdVdHA4UGxPVk5vMmlVajZubk9JZmhWNG40NG12L25XaWFpa1lSZXZu?=
 =?utf-8?B?U3dpeEtIcjJGRFFyMnlnc0NCRVBldHV5blpCZGo4WUVkbEFOQmlzUT09?=
X-Exchange-RoutingPolicyChecked:
	UTzK6F9M16eiTp6dO4ZG4P5YaWsDSQRGK/2/JL30wnsCrAp8E1RXj9iONUoz6ePN6MxxRpzXcBT+P5HF+4AVzNN3neCusilepNdt3XYo/S7MbkB6WeA+SzoLt0p6Up288ZKY1yVyW8hu7ejQEOEh8o5OD7Yl5Ub/i8wPkCxGOsT/5LRAmHpbhLOuAbMUD58BhKOY3d60nV7dTZ/Y6oydZWmQGslvNGl0jLyr1uYLOJhbYhEFiWLhTfJ0rZAtGftnXLybkLaPOQIex6dHMldB7R+IFYNflZeh56bEvWHRjsbe368OQICZ1Dvgd5lW4ZDAYFnuyDm6j3198U6t9fdwJg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7289c36e-4abb-4949-ab80-08df50967f7c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:42.5388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fwXMQ67GVzipNbm38PkVZQpujJGfEVN59Q4039nFfIB1Kx7wIwiHtWt++mN8nnsyeqgD9QdmVrF6eduQYA4mOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Proofpoint-ORIG-GUID: rYH895TUDkXH_POEXkt--1YcwwJrvurq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXwhNjDiqEHQ1E
 R611CwszsPDogKRIbpGsYsshRh6kXP0ay8wdgE9VrsuLyhjZ9JgKmWEpeupkV6jS2TeK9+6GAlT
 /oUEPRBMNOk6TYS5MZjr3RwIybryz4eNKqVWejfNKWGrNh4RAVMohetBT9AWaRyBdbhkWTxfJ8Y
 KQ8fSo6U6SbX23ps/VPDvkYrKKJaBBQ71q62EjA9wkCHVw5t5cBxTbCHY3BZW1Cg7zOR6OCozVE
 tZmu6YA2Ld8oMWDcglNptY86qk3dD6ygQvZLjt4LNsbaPDkf3guFHQ+lzKWmr9W4irpeHnbJxC2
 Ade99wnayL6+90aRLxu03RnAdgAI1ci7T1Ji1I+gfd78al6BVbJ1BIeIT8+xJdxMYl8Fl9KO4Lq
 tCGJ42px891HfsNZJjaJJ3K3W/QrLZ0+bE6nUbioKGGzl3DY+iThHprWhvy2pMDc3dFJWehfTrd
 kQGP2OlwASef1lsludw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXwKkGsnEXGaUB
 l9UEcuiF8zENPBbaATzSKAVuIiQd10Usdk3UGB5d6Cz13pgsXuIstq5aDi/mEOZ0Ub6mHq+Hb1y
 l/9VZQVzRYQDRkT/Iz0weWWFzTqyABRkePq/jfndk8fzLum9omIG
X-Authority-Analysis: v=2.4 cv=X53Hu2Te c=1 sm=1 tr=0 ts=6b104fec cx=c_pps
 a=a15oepxCFtbapkdjUscCyA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=bC-a23v3AAAA:8 a=gAnH3GRIAAAA:8 a=BOH5SZJxE-hqpb0qK5EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: rYH895TUDkXH_POEXkt--1YcwwJrvurq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 clxscore=1011 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

The ad7266, ad7887, ad7791 and ad7793 drivers can still only be
configured through platform data headers, and nothing in tree uses them
anymore. This series removes them.

The ad7266, ad7887 and ad7791 drivers already work without platform
data, so the headers are just dropped and the drivers keep the
configuration they use today when no platform data is given. The
ad7793 driver refuses to probe without platform data, so it gets a
binding and firmware properties instead.

Patch 1 fixes an issue in ad7887 found while looking at the driver: the
on-chip reference gets disabled exactly when the driver relies on it.

For ad7266 and ad7887, the code for the modes that could only be
selected through platform data (address GPIOs, other sample modes and
input range on ad7266, dual channel mode on ad7887) is kept, so that
someone needing it can easily add firmware properties for it. I'm likely
being optimistic and odds are it will be just dead code so I'm glad to
drop all of it if that's the feedback I get.

I also want to keep changes to a minimal to not end up with big
refactors.

This series was also prepared with the help of AI tools.

Changes in v2:
- Patch 1:
  - Add Cc: stable tag.
- Patch 2:
  - Drop the confusing platform data reference from the comment.
- Patch 3:
  - Same comment change as in patch 2.
- Patch 4:
  - Reflow the commit message.
- Patch 5:
  - Reference bipolar from adc.yaml instead of redefining it.
  - Rename adi,buffer-disable to adi,low-source-impedance, so that it
    describes the hardware instead of a software action.
  - Drop adi,burnout-currents-enable. Burnout currents are meant for
    diagnostics, not normal operation.
  - Place clocks before interrupts.
- Patches 6-11 (patch 6 in v1):
  - Split into smaller patches as suggested by Andy and Jonathan.
  - Patch 6 (new): get the chip info with spi_get_device_match_data(),
    which does not rely on an SPI device id match and prepares for the
    OF match table.
  - Patch 7 (new): enable the AVDD and DVDD supplies on its own.
  - Patch 10 (new): drop burnout current support. It can be exposed
    later (e.g. via debugfs) if there's interest.
  - Patch 11: follow the binding changes and allow longer lines where
    it helps readability.
- Link to v1: https://patch.msgid.link/20261125-iio-adi-legacy-platdata-v1-0-54e4c8830b57@analog.com

---
Nuno Sá (11):
      iio: adc: ad7887: fix on-chip reference enable logic
      iio: adc: ad7887: drop platform data support
      iio: adc: ad7266: drop platform data support
      iio: adc: ad7791: drop platform data support
      dt-bindings: iio: adc: add AD7793 and similar ADCs
      iio: adc: ad7793: use spi_get_device_match_data()
      iio: adc: ad7793: enable the AVDD and DVDD supplies
      iio: adc: ad7793: move platform data definitions into the driver
      iio: adc: ad7793: rename platform data to config
      iio: adc: ad7793: drop burnout current support
      iio: adc: ad7793: add firmware support

 .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 ++++++++++++++
 MAINTAINERS                                        |   9 +
 drivers/iio/adc/ad7266.c                           |  57 +++-
 drivers/iio/adc/ad7791.c                           |  26 +-
 drivers/iio/adc/ad7793.c                           | 341 ++++++++++++++++++---
 drivers/iio/adc/ad7887.c                           |  14 +-
 include/linux/platform_data/ad7266.h               |  50 ---
 include/linux/platform_data/ad7791.h               |  18 --
 include/linux/platform_data/ad7793.h               | 111 -------
 include/linux/platform_data/ad7887.h               |  21 --
 10 files changed, 578 insertions(+), 297 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261111-iio-adi-legacy-platdata-63eaa0e33063
--

Thanks!
- Nuno Sá

