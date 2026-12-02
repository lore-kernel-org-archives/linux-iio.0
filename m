Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231199;
	b=g2DX8WFxodUid+CqgUwwrUbEfPBvvXUtw7nKIgEodC9iKnAKCqJSzYoNR8cMnoAVgdr+
	 QzDoO32ucpR8Yf4AtZDbAbzXaQeUHIEKUT6AIKo5qfyESekDAmCmSCOfpqQZfqpBjwvWg
	 3JkZWJtUeuOBLEKl+WoGAp5IZP4W5HMMmc5nkpkOOt9UwgOrpXeB20MVgtfQY0OjWhKbQ
	 A1VimuFyUpiBNfeo7uZFE2raZRbOytKXxxPTpufxv/wfUU/jA2YPKEBAwj7maDOfYJuHA
	 MM10rv7l3UNzkSLAeChhMBheUjJ45EUPiBTllh5UGnq/CWvaJduQaFiIGr105x7oR/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231199;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9oqQcQrNZY8GcfxWorx9mZ2+XEN5k7pB0DTe32hjjcw=;
	b=LaEQRkWH8Kkyxn6S0r5k5PCZVndjvdRXTA2tT/xeuKVICRpQUtlDY9HpovoC4pokbdmI
	 olYEoUrFftxYihzD+GhDtNY0gUuEHklVOVv9wySaPzKQIMiexa0pgC2Ky6HsiW1qsU1US
	 6OS80ppaeLwqcGFIL12hvwgE/9ZJ6kGwkoncF0nLU/rxU6dJNm6llmsTVEcbmJUofy7Jl
	 u4+Irc37F/78uu5GPzj2YPrv5rBG/lf8rCqef2vbe41NnBmMbfbmi25nSp4Ltjk8UaWR2
	 Y4wvc1kaOGfBayEZEdNfrWPMrVi/mQUBbRIf+WBDT5D4DUNRo+cNFJir8TFGRPTWs6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fZUl1W4s;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=CYB1YMVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C3A606A329;
	Wed,  2 Dec 2026 17:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fZUl1W4s;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=CYB1YMVQ
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H1E9i3026572;
	Wed, 2 Dec 2026 12:06:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=9oqQcQrNZY8GcfxWorx9mZ2+XEN5k7pB0DTe32hjjcw=; b=fZUl1W4
	sWEjmydMNeb7M1foJkP/POAex/I2BB2+ROtdvAm0ktoQ6fCLckqmFXsW95wPA2CJ
	HvuoRIpdMr6prSZsOTyHvfM0DK33Bdn35aEfoF3tqytCpXz26/KkJpnrkpz6els2
	I4EBYr6tW5uPQMj7Tg2MPXl1u1Q82KoceEt4rKa7tBlj0l8wMbRy2A1XLtdHFAoc
	pymbdkgKe5TxJZH3In3L/TAZ7g/iHoSSP6qumDAncoQTVBQDZjkudbV8MW1vqtZh
	qyv+ANYcwpJ+zMV08F9Pv7CqmMLJMQ9phJPThya1Dtipy1H/j8KyRz3GZ1f21rZd
	0pxCoEqHaryA4jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=9oqQc
	QrNZY8GcfxWorx9mZ2+XEN5k7pB0DTe32hjjcw=; b=CYB1YMVQTWzP3tv7VYRqL
	Zlo5bYhlrMOmcCnKq6z+mb+P+8JSyyp2o0pfHCQCHLwXH2ZkXnSrNoMewFQ9a2cw
	ZWxjq8IgvKgINhOMdqmVDoBNBIBX5jEUFhhLqL32s1wBgz8VmmJz9wF6o+U5hG4o
	kSvhxFcA8G1TF6052tH6cztqcNx9lZkRhs6Kd4U+fT7Rt4S3vL8ErrIqO8YZMi5C
	4j9P+QhiEVlYoVRjCJBjp2zG9gthGkTFTlwfAcg+43jbtioQ6nwwzE9muPP6Pu8K
	T7Rh3k1B1OMjIisD/flbZO+kX8HFYv6vSn5dDV4xtpY/LumlfhNsIjnLP9gjX1/u
	g==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxqhkb-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:21 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=afdtZNSg+W8ckcsTwl975q5Nih0ah6BriQ+FC1zpoaDywEo58aUMPMgOLt1KfWIjRvTj6qfqDYeuIIQHWOlk8NyNLYZzJg63TI/zUdAgYn3ZLVw1wgRV2hjf8l2nIRm/xA6RqNFvrnvUGTZRSHqCihVfnSCyW11EQ7ZxN5tX+R3T1FwxcmDSlyIvuFXD8WrSXqDdl1ma9e5KAsuRN/coZDANF/LRE8+DZMLV3TkETsMut5pQKlUxmbR2EOxQiQqeQJh4FY+KA76XVO9LJnyhgQ3AgYmCqWjHRmCBoDbTr2u6rUg9k6KjTHSXl7t/+eOt7dElIr1qjSrEKE/ofpBWrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9oqQcQrNZY8GcfxWorx9mZ2+XEN5k7pB0DTe32hjjcw=;
 b=Vp5RW2NSio0fLzwSykQEKCXfzI9TVQOKTBTDooxMg71zUxqWvTHu5ZYX0c+ArMPs9AcOTr7B3d/VpUOXEKg/sYxctebn6TOhHCvIOvPywDG+Ll1RTGrKAyVJDpi9zfSidWE4iyLiCI/2Gegmh1oLXDsI6Y1E0OVyK7orAKbgJZze9HQePd8q2oMWnRzKe8kxSCWqj1RAeyc91Hs/NxpN+tfQnXKhz+bL+Q9LQTFWiLXIQFlGwktbxUlkLaChtSgKfgPv5mRIQrPlUkI7rncAk+F3RNN/A/1v/yTmjBR5r+NXlDFuGmtQwy68+dN62ABvpf4TyTPky88O3azf325ygg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PR03MB7280.namprd03.prod.outlook.com (2603:10b6:8:12c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:06:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:18 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:40 +0000
Subject: [PATCH v2 08/11] iio: adc: ad7793: move platform data definitions
 into the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-8-0fd64abe73f4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=9852;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=FrjyMnR5/N9v2Lqxpmu+d1zQ4qODmS1kzgf/WmXGtDg=;
 b=H1qM8sW859zXJLBkaTBeuWByTlPHyqilXBg3FsDh8nHje3XIzU1fYUyBmgEXJuMtBBDMj4SkD
 F6yin9VPLHQCyeNEQF8QPhP9maHKdxxUm5iZP6dWQ3GQwDxpxlV7Mip
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0038.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::7) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: deb4068d-f03c-42e0-7d07-08df509694bc
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|56012099006|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 RLyf9suhUCaiIMFNRtdf4PR1hoiButmUpnQy5L04EYQs+k2FUkXbn5zYmLyot7MUjeVg2aBzdKOdRpkSt3iXssS/R9MPD53bs23qg+1CYQeZEsOpR2sAZRz2szcrXU1eEp6CKrB0vzb34N0dqX+zTt13XjU7NU/YHLN4lNvt6ZJe0QqLUNe8OulyPEgFUQrKRfdUMw8YvRSiy8XaGSjV/R0CpSw+wLrQWBUrFCjgDa7Mxa8Y6RUu8SmK8gVSHN1SzLBzUEI1PZM+gsqhpFluVr/SNSzlCBbtvcAcYQ7N341mm4YAEJihf5l5btibgS1X20XqxZJaXML3oC027c/2zGe2vvVBCbEf0dz8hWH194ltnxzJ6H8oQz1mkYJ4L/kSvFL+FBO60F/pbHlssmJsNgxb4modtK0s4MMdtY1Ls0HGVpzJ/kFGobpqLF/3lDLZUdMlxupmZhp4Q2sVGydxid1W6+01sownQyPlo3FzDb7O8wARbjImDCUEI8C37z78Eed0H0+NsfGlKk2vkOMO/kXiZSb/rImX19Nz3oF4QBuwq0tH9XyWtEfFSjd2eYkfmtBxRelUJDNjXH6tvCHxKC+z2mmZnGUUnr0yVpvqd0Ccw+2IohGQp77GC5s1761/
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?RWxqT2EzeXlGUmROWGJ0NmxPbVA2Y29FTkNsakowQyt3M1VkaFM0d0wyRng2?=
 =?utf-8?B?Ri9iaVBpbEVDb2ZFS0k0cmdBM0o4OXFGT0RSM3ZBNXlVclgwc0Q2RWc4eHRP?=
 =?utf-8?B?enJHZ0Q2aDQ5R0J2VzFXNTFKMUxHZEFBKzJIZms1NW5TUWNNYktNL0NXRGY3?=
 =?utf-8?B?UUlrdGp0TXNnMnNtbmdjSGhZOXJOeVdIUVBiclowMzJhT1VITDZPOUJlRUlQ?=
 =?utf-8?B?U25BZUVuVFp3VHozL3JCQmVNK09JTDZVU0tDc00rb013QXRJSmRVc2FkS3lO?=
 =?utf-8?B?T3RjaUQ5a2lQUW0zVDdJVE5EQUp0ZzF1UXZya1p4RmFvUUNpZjlRU0lhWnRo?=
 =?utf-8?B?Y2dpVXJiaHQzcFBBb0ZseTltanNjakFrRFhlRHY2MzE3YlgzNnRzanF4S0tO?=
 =?utf-8?B?NjNwdWxqWjNNRXorZ3g4T0lMSVV2cCt1N29BUm5qeHZoQUhGM2VMR2pqcnk2?=
 =?utf-8?B?ekRlVDhaa1M0TWZSZlpmVVAvSGRBR0hDVVROUUUvMWw4VUNNTlFWZUhhR1Nl?=
 =?utf-8?B?UG1sbnVPdUxjdENZOVN5Y0hwcWlwU3NDK1hsNTg1L2RvclluM1d4Z0YvVlla?=
 =?utf-8?B?dnlEZ1FQVDBUcG9SSWZOQlgvc0Q3dGk0UzlFNWFrU0R0cEhicmdTdTZvQndQ?=
 =?utf-8?B?MzZwb0NSL2lWdnQ5RHY1ZlppMFZTTnlGajBESnh4K0tveitGckhJbk5OS0VE?=
 =?utf-8?B?T0VzVWlOeXkzb3BwL2dtRW0reHh2QlYwV1M3NUtxTlNMS0lObXhNOU5rc2hu?=
 =?utf-8?B?STYvNit4QTZoT0pnOVRZM0dyMFlZZFFhS2J3dnFFSDJydEVtRms3OFJCKzMr?=
 =?utf-8?B?eS9KUHhnNjIvNHgyV2E1YnpsNzJYUUtDQWYxVzBDSGY2azZ5NFhyMnE4cG81?=
 =?utf-8?B?SmJvY3RJT3pJVDlFOUljN0lsRDBHNlVwTlZ4QmhTZDBsVDQxQ3ZPTTlTT0Fv?=
 =?utf-8?B?S0Mzd0JWUkQzWG44b0FvWmphVXdnUEgzU3laanhCaS9UdFdqaWpLVDc0MVcw?=
 =?utf-8?B?Z2lzZVpFb1RialljY1I4K0xXSzNYOXoxRXFRQzZ5Q29FZzhBMlU1WEl1OFVh?=
 =?utf-8?B?V1dBQUFTMWhoVVhxK0twNU4rSXNBTHlEZXkzdWgxUmJsaTdUTXpkQ3c4YUkz?=
 =?utf-8?B?dVRxN29BWkZDcW01SVlrZVMwb1JaV2VQQ3ltbXRaMTFDNXVEd3pCYkVwdlUx?=
 =?utf-8?B?TDFpK2xOSDYrblhVOVBXOFVnSEJFRm9xd3lMSXY4Sk5KL1VOeGd1dzBZUGNm?=
 =?utf-8?B?VEx0bWdUQTFtb3VCeFJrRk43bWVjeGp4amswaHRWQjZKR21HenNZZFNCS3FX?=
 =?utf-8?B?Rm5zSW5LQ2FQN1ZGSTVpZWhyMFhyUXg1c0dCZTQrdWpEczdlZVFQYVJNd1By?=
 =?utf-8?B?ZjRNVWZCN2J5dWNwbi9wTzErbE1WSDJEbnBISE1qRXNDQ3d0a2hneXQwaGhN?=
 =?utf-8?B?enB3elRGNjhpRk02dUtEMVhSNFI4ZE5HRjBnaXQ1NnNyZk5HN1E5ME1vdTRL?=
 =?utf-8?B?TEpQSG53Qy9panhzRmVRT3RuMm0xTnZxb3ZyZ2xwTmtHWVBmWHNGRDUrRitm?=
 =?utf-8?B?TzRqSVhRN2FOeWpZTWVzNTZCNTJVYnA4Rkp0NEtJMFAwMjR0a2MvUlI1TDlY?=
 =?utf-8?B?WnlaU3Erdm1PNi92eUE2RzdSYSsrZUxWWnkyUU5MTGY5R0tqc2hJYnZ2WDZJ?=
 =?utf-8?B?U3ZadWVZc1l6eithV2xSRk5iZXhwMjhBN2Z3UVpJWGtqMHh2YWNXYXhTcXdJ?=
 =?utf-8?B?eGJYQUNUOU40Y0NoS3pHb1VGdndtak00dWxVMkNZQ0R6NUZzUTdLK1JKdUJv?=
 =?utf-8?B?RVlCQUhhd21ic1M1SHh0VlloSHNVWVhha1NlZzdhYVVFM04vTnhCYUFvejJq?=
 =?utf-8?B?Rk01WU5CT3NsSHUwemNJcVgvVHVlWHlkYlpNRjV5bXNIUjJQNHplTzdvY3Fz?=
 =?utf-8?B?NjJYS0tDSU1iV2lpOHR1NlZ0dFJDdDNtVWFmNHBDVUlIZVpwcmJtYmY0L1Bk?=
 =?utf-8?B?WENyVXdxUHp6SXdSbGlNWFlDVWJlQXZkTVpxNEh4VXBpZ25tZG5IOVhCTUZB?=
 =?utf-8?B?eVh2YkVmZ1hJc1BsNnJNN2d3czY1OTFTem8xYUQzcHZKN1ErWUV2QWNidkRB?=
 =?utf-8?B?SXJxT2pXVmlCTjFCSGFjWmhEWU93cktOR3RhQ0hlZVJOa29qZ2NCMUNOSWc4?=
 =?utf-8?B?RnpJaWY3YXc4VCtFNlBZYS8vZnkxWEdNemN3ai9mMSs0dUVwaXVsUk9YajNt?=
 =?utf-8?B?YTh2cmZ2bWZ0SEhjZlowbkpDd2FKOWRLZHlEbXlyMU5FWi9NS3pxS1NISFpG?=
 =?utf-8?B?em9uVGpUWUl0dTB0OG01eFMxRzZacmFyVVV4MGlCWExzbEwrcTdLQT09?=
X-Exchange-RoutingPolicyChecked:
	OJQPGBZYPu37JTfZr/Z1EcfX0nT70+PcFVzB+IzUjj6KeTNt/HsixK5HvqK3+SHCDda7jwyiKWGTmbN9fhKcsvQhGUjExETZirLBev23UA+DWNOtSzk5GvXeEsoU4jTH+Cj/3DLeOURAZFu7vm7QOK3vqWxdXdXzEM5Um2tNnSZ1FB6J/kLt/f/FUShJ+hCwk0cxh4LvgipkJ+t395aRi0kpTxUCx7q8PsH2reHfrXqn8WgO4t2WAiW3bVLM89+vfrNPmKWdNWCKLk92mLOPNqyx6KxmP/J28zikoZ5sh3K64M4d+IYMaeb2FdksYhYHYZFLwPZpsAYD9560prPWZQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: deb4068d-f03c-42e0-7d07-08df509694bc
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:18.2284
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N/uswZQu4MImOOOhTlH4Dyg77SJDltvO+qOTOq43UxpZ32Hh3xXEKWQ3rsl/F/P5V+EJZpGX9huXVT/4GFZjgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7280
X-Proofpoint-ORIG-GUID: FIh0O7SRjnuKVEeKy6ggigqfXsLw2k7G
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b10500d cx=c_pps
 a=1t1hxDBgkqdAqWWjFE2LMw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=j5yyP2Gbos0Uq_e_A6QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX7+Tt8cVV8lRH
 4kIV609Xn4oSZNW2gT3NZ7MdTdbPNtrc8dfymMaUEMoBGYia/tKrjwRpIbHeJFRkwKVzS50oyny
 Rx6hRak5y6R6/w69QqHU/qaMUvvgxmqcRjDioSyaPiWZcPCwSOPR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXxM1UGsPEKMUY
 iDRILW9od9oF1Pu5b0Rf2dtAXcRRcjTDsSXjFqoICda3ygdpQHl0f71IXtXrepE9GtagCKAY8/A
 k1JlPUs0yTXZNCTmQdTL4U4Fdda1k4hlTpRZGifmOOSAspHho5ghTtDK3szEm9AM38kc4TjGOjd
 ZydEGljF1UXFyYGy3tomZtJvaFFkpVE/tyDJ/QhSs1bjs4cETrnxzokq5lt3e/oKwm+H3YDK8YW
 I4/fBcaAfX9klLbKkW/uNIJtskG4E8w1fDWDbSSpk+g0ejKVzknLDMi3/2wQVDQnBMm4PpTrOa4
 ASTpIwpe4tHSwO/TbVUPsS1hfAmaus9raAwpm2LZiT0kLVjf4/FFR07Gr0gAKEaGt6BFkdfK5G7
 kplJ+w1MJGUyHnr+tZTp/kRHcccaMzn3QSedCKlmuIt0jkMNLskVLtKu3Ap1FENudfSbnfv/5t6
 eUDQDYd0/bTif4P7TEQ==
X-Proofpoint-GUID: FIh0O7SRjnuKVEeKy6ggigqfXsLw2k7G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

There are no in-tree users of struct ad7793_platform_data and the
driver is about to get its configuration from firmware properties.
Move the enums and the structure from the platform data header into
the driver, where they are still useful to describe the configuration,
and drop the header.

No functional change.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 MAINTAINERS                          |   1 -
 drivers/iio/adc/ad7793.c             | 102 +++++++++++++++++++++++++++++++-
 include/linux/platform_data/ad7793.h | 111 -----------------------------------
 3 files changed, 101 insertions(+), 113 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index ccacded39c66..9a7e289c73f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1738,7 +1738,6 @@ S:	Supported
 W:	https://ez.analog.com/linux-software-drivers
 F:	Documentation/devicetree/bindings/iio/adc/adi,ad7793.yaml
 F:	drivers/iio/adc/ad7793.c
-F:	include/linux/platform_data/ad7793.h
 
 ANALOG DEVICES INC AD8366 DRIVER
 M:	Michael Hennerich <Michael.Hennerich@analog.com>
diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 03a1f8d6e222..275ac576f898 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -24,7 +24,6 @@
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
 #include <linux/iio/adc/ad_sigma_delta.h>
-#include <linux/platform_data/ad7793.h>
 
 /* Registers */
 #define AD7793_REG_COMM		0 /* Communications Register (WO, 8-bit) */
@@ -140,6 +139,107 @@
 #define AD7793_FLAG_HAS_GAIN		BIT(4)
 #define AD7793_FLAG_HAS_BUFFER		BIT(5)
 
+/**
+ * enum ad7793_clock_source - AD7793 clock source selection
+ * @AD7793_CLK_SRC_INT: Internal 64 kHz clock, not available at the CLK pin.
+ * @AD7793_CLK_SRC_INT_CO: Internal 64 kHz clock, available at the CLK pin.
+ * @AD7793_CLK_SRC_EXT: Use external clock.
+ * @AD7793_CLK_SRC_EXT_DIV2: Use external clock divided by 2.
+ */
+enum ad7793_clock_source {
+	AD7793_CLK_SRC_INT,
+	AD7793_CLK_SRC_INT_CO,
+	AD7793_CLK_SRC_EXT,
+	AD7793_CLK_SRC_EXT_DIV2,
+};
+
+/**
+ * enum ad7793_bias_voltage - AD7793 bias voltage selection
+ * @AD7793_BIAS_VOLTAGE_DISABLED: Bias voltage generator disabled
+ * @AD7793_BIAS_VOLTAGE_AIN1: Bias voltage connected to AIN1(-).
+ * @AD7793_BIAS_VOLTAGE_AIN2: Bias voltage connected to AIN2(-).
+ * @AD7793_BIAS_VOLTAGE_AIN3: Bias voltage connected to AIN3(-).
+ *	Only valid for AD7795/AD7796.
+ */
+enum ad7793_bias_voltage {
+	AD7793_BIAS_VOLTAGE_DISABLED,
+	AD7793_BIAS_VOLTAGE_AIN1,
+	AD7793_BIAS_VOLTAGE_AIN2,
+	AD7793_BIAS_VOLTAGE_AIN3,
+};
+
+/**
+ * enum ad7793_refsel - AD7793 reference voltage selection
+ * @AD7793_REFSEL_REFIN1: External reference applied between REFIN1(+)
+ *	and REFIN1(-).
+ * @AD7793_REFSEL_REFIN2: External reference applied between REFIN2(+)
+ *	and REFIN1(-). Only valid for AD7795/AD7796.
+ * @AD7793_REFSEL_INTERNAL: Internal 1.17 V reference.
+ */
+enum ad7793_refsel {
+	AD7793_REFSEL_REFIN1 = 0,
+	AD7793_REFSEL_REFIN2 = 1,
+	AD7793_REFSEL_INTERNAL = 2,
+};
+
+/**
+ * enum ad7793_current_source_direction - AD7793 excitation current direction
+ * @AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2: Current source IEXC1 connected to pin
+ *	IOUT1, current source IEXC2 connected to pin IOUT2.
+ * @AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1: Current source IEXC2 connected to pin
+ *	IOUT1, current source IEXC1 connected to pin IOUT2.
+ * @AD7793_IEXEC1_IEXEC2_IOUT1: Both current sources connected to pin IOUT1.
+ *	Only valid when the current sources are set to 10 uA or 210 uA.
+ * @AD7793_IEXEC1_IEXEC2_IOUT2: Both current sources connected to Pin IOUT2.
+ *	Only valid when the current ources are set to 10 uA or 210 uA.
+ */
+enum ad7793_current_source_direction {
+	AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2 = 0,
+	AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1 = 1,
+	AD7793_IEXEC1_IEXEC2_IOUT1 = 2,
+	AD7793_IEXEC1_IEXEC2_IOUT2 = 3,
+};
+
+/**
+ * enum ad7793_excitation_current - AD7793 excitation current selection
+ * @AD7793_IX_DISABLED: Excitation current Disabled.
+ * @AD7793_IX_10uA: Enable 10 micro-ampere excitation current.
+ * @AD7793_IX_210uA: Enable 210 micro-ampere excitation current.
+ * @AD7793_IX_1mA: Enable 1 milli-Ampere excitation current.
+ */
+enum ad7793_excitation_current {
+	AD7793_IX_DISABLED = 0,
+	AD7793_IX_10uA = 1,
+	AD7793_IX_210uA = 2,
+	AD7793_IX_1mA = 3,
+};
+
+/**
+ * struct ad7793_platform_data - AD7793 platform data
+ * @clock_src: Clock source selection
+ * @burnout_current: If set to true the 100nA burnout current is enabled.
+ * @boost_enable: Enable boost for the bias voltage generator.
+ * @buffered: If set to true configure the device for buffered input mode.
+ * @unipolar: If set to true sample in unipolar mode, if set to false sample in
+ *		bipolar mode.
+ * @refsel: Reference voltage selection
+ * @bias_voltage: Bias voltage selection
+ * @exitation_current: Excitation current selection
+ * @current_source_direction: Excitation current direction selection
+ */
+struct ad7793_platform_data {
+	enum ad7793_clock_source clock_src;
+	bool burnout_current;
+	bool boost_enable;
+	bool buffered;
+	bool unipolar;
+
+	enum ad7793_refsel refsel;
+	enum ad7793_bias_voltage bias_voltage;
+	enum ad7793_excitation_current exitation_current;
+	enum ad7793_current_source_direction current_source_direction;
+};
+
 struct ad7793_chip_info {
 	const char *name;
 	unsigned int id;
diff --git a/include/linux/platform_data/ad7793.h b/include/linux/platform_data/ad7793.h
deleted file mode 100644
index 7c697e58f02a..000000000000
--- a/include/linux/platform_data/ad7793.h
+++ /dev/null
@@ -1,111 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * AD7792/AD7793 SPI ADC driver
- *
- * Copyright 2011 Analog Devices Inc.
- */
-#ifndef __LINUX_PLATFORM_DATA_AD7793_H__
-#define __LINUX_PLATFORM_DATA_AD7793_H__
-
-/**
- * enum ad7793_clock_source - AD7793 clock source selection
- * @AD7793_CLK_SRC_INT: Internal 64 kHz clock, not available at the CLK pin.
- * @AD7793_CLK_SRC_INT_CO: Internal 64 kHz clock, available at the CLK pin.
- * @AD7793_CLK_SRC_EXT: Use external clock.
- * @AD7793_CLK_SRC_EXT_DIV2: Use external clock divided by 2.
- */
-enum ad7793_clock_source {
-	AD7793_CLK_SRC_INT,
-	AD7793_CLK_SRC_INT_CO,
-	AD7793_CLK_SRC_EXT,
-	AD7793_CLK_SRC_EXT_DIV2,
-};
-
-/**
- * enum ad7793_bias_voltage - AD7793 bias voltage selection
- * @AD7793_BIAS_VOLTAGE_DISABLED: Bias voltage generator disabled
- * @AD7793_BIAS_VOLTAGE_AIN1: Bias voltage connected to AIN1(-).
- * @AD7793_BIAS_VOLTAGE_AIN2: Bias voltage connected to AIN2(-).
- * @AD7793_BIAS_VOLTAGE_AIN3: Bias voltage connected to AIN3(-).
- *	Only valid for AD7795/AD7796.
- */
-enum ad7793_bias_voltage {
-	AD7793_BIAS_VOLTAGE_DISABLED,
-	AD7793_BIAS_VOLTAGE_AIN1,
-	AD7793_BIAS_VOLTAGE_AIN2,
-	AD7793_BIAS_VOLTAGE_AIN3,
-};
-
-/**
- * enum ad7793_refsel - AD7793 reference voltage selection
- * @AD7793_REFSEL_REFIN1: External reference applied between REFIN1(+)
- *	and REFIN1(-).
- * @AD7793_REFSEL_REFIN2: External reference applied between REFIN2(+)
- *	and REFIN1(-). Only valid for AD7795/AD7796.
- * @AD7793_REFSEL_INTERNAL: Internal 1.17 V reference.
- */
-enum ad7793_refsel {
-	AD7793_REFSEL_REFIN1 = 0,
-	AD7793_REFSEL_REFIN2 = 1,
-	AD7793_REFSEL_INTERNAL = 2,
-};
-
-/**
- * enum ad7793_current_source_direction - AD7793 excitation current direction
- * @AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2: Current source IEXC1 connected to pin
- *	IOUT1, current source IEXC2 connected to pin IOUT2.
- * @AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1: Current source IEXC2 connected to pin
- *	IOUT1, current source IEXC1 connected to pin IOUT2.
- * @AD7793_IEXEC1_IEXEC2_IOUT1: Both current sources connected to pin IOUT1.
- *	Only valid when the current sources are set to 10 uA or 210 uA.
- * @AD7793_IEXEC1_IEXEC2_IOUT2: Both current sources connected to Pin IOUT2.
- *	Only valid when the current ources are set to 10 uA or 210 uA.
- */
-enum ad7793_current_source_direction {
-	AD7793_IEXEC1_IOUT1_IEXEC2_IOUT2 = 0,
-	AD7793_IEXEC1_IOUT2_IEXEC2_IOUT1 = 1,
-	AD7793_IEXEC1_IEXEC2_IOUT1 = 2,
-	AD7793_IEXEC1_IEXEC2_IOUT2 = 3,
-};
-
-/**
- * enum ad7793_excitation_current - AD7793 excitation current selection
- * @AD7793_IX_DISABLED: Excitation current Disabled.
- * @AD7793_IX_10uA: Enable 10 micro-ampere excitation current.
- * @AD7793_IX_210uA: Enable 210 micro-ampere excitation current.
- * @AD7793_IX_1mA: Enable 1 milli-Ampere excitation current.
- */
-enum ad7793_excitation_current {
-	AD7793_IX_DISABLED = 0,
-	AD7793_IX_10uA = 1,
-	AD7793_IX_210uA = 2,
-	AD7793_IX_1mA = 3,
-};
-
-/**
- * struct ad7793_platform_data - AD7793 platform data
- * @clock_src: Clock source selection
- * @burnout_current: If set to true the 100nA burnout current is enabled.
- * @boost_enable: Enable boost for the bias voltage generator.
- * @buffered: If set to true configure the device for buffered input mode.
- * @unipolar: If set to true sample in unipolar mode, if set to false sample in
- *		bipolar mode.
- * @refsel: Reference voltage selection
- * @bias_voltage: Bias voltage selection
- * @exitation_current: Excitation current selection
- * @current_source_direction: Excitation current direction selection
- */
-struct ad7793_platform_data {
-	enum ad7793_clock_source clock_src;
-	bool burnout_current;
-	bool boost_enable;
-	bool buffered;
-	bool unipolar;
-
-	enum ad7793_refsel refsel;
-	enum ad7793_bias_voltage bias_voltage;
-	enum ad7793_excitation_current exitation_current;
-	enum ad7793_current_source_direction current_source_direction;
-};
-
-#endif /* IIO_ADC_AD7793_H_ */

-- 
2.56.0

