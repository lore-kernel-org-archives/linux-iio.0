Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060251;
	b=UIAdpUunnORNeDZTjb3eCkLQqvi9mw68L4jvEavVL+JNnibggbrArBzIQ7YIVXCyA/Gm
	 fL+TdSaOaH4oORjwe/tBNCnfzFDyIcd5EWq3V3ZvSgjqns7yWVp8kzHf7FwohhD/l7LbT
	 uZ/OzK6dKwhjLmzyCvLbxaBy8co11vbYS8qA+WQ4zoVBNAkxlnrIN2t03gr8ilp2IBmhE
	 0vIueP/7ZRbV8g54/BE/Li4p88aC1lm7v+OwfnQL2+Nb1kj0PZRePWW63TnCfc6bcR4MH
	 681LQ8EG0d8vL2JFEcksroYTFLdGjLfVqydx/7vWGB0Vdte7eSD2v7/N8dyiDufYUmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060251;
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
	bh=RqhlKKhRdSQr2TTaCPZcCj/5BPxuMolGa+8HI1YgqVQ=;
	b=YqNMAms0qfxABz5uN14uCpIYK1ExECLWbFxkzsMiDHYTYZ89FY2XTRfH4hpBRd780t9u
	 7aP3MMKshiyDMjCDSx1dormq49gch/rv3ZXFjFCVHEegMt8IZWEYIqgM3aZdzFV/D0Fhh
	 I487OlpL5QNEOo6siukouIv038ibVjwOidnz9wFiKiFWnSC9NvUe/VkfxQyTxFu6dLM2W
	 KgbT7BOEp70nvaqwT2RHakcePIOhQjKGqL7UYlowLBuem9gqmM6GMrMWf0L4oRAI9YOvW
	 P/zZfrC5fZlVASAlKH7X76ymv8Iqi+5GjD3TeaXMC7LnMh/ncOBNTkH44zeYfhinX1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nKZN3+vr;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=MYWbN4nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF66606A320;
	Mon, 30 Nov 2026 17:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nKZN3+vr;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=MYWbN4nk
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkbPk1969601;
	Mon, 30 Nov 2026 12:37:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=RqhlKKhRdSQr2TTaCPZcCj/5BPxuMolGa+8HI1YgqVQ=; b=nKZN3+v
	rQfzAN1WVEk99xIsclERv2fMQblYtT3WUP19pcVYhdITIlsJTddbzKZlAP2U3y0U
	+SR9Axrb6Qq/aMjloGgmX6SsEDXw0Z3CHCRbUJnELwYpBkRetvFZ7IOkkpsBLogN
	mjslz57HmgKDSlPQBAYd1Dl3QzIp+KK1cCRCKcmrYuUEMiMROfYinu0r8unLsDCg
	ShyodAcg+3YCilIzYK//qZCcyV3l9TjaRbyS4LKJBiTJGFAEqpz+NztzTgkCijqW
	SSHr6e6Tq494oj0BeMHHIxRRjI0OfPYVmo8fmJWDK+vc+tYfVnBU5Z1h09l5Rsuz
	ngVAfKwPtlclcxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=RqhlK
	KhRdSQr2TTaCPZcCj/5BPxuMolGa+8HI1YgqVQ=; b=MYWbN4nkCLACIgZTao1qP
	qodZXBLb0ehzkPVMtrlEefpQMt5zD/MMbk4eB2EUSotexXhq9jYXJhVlVPPNte/o
	QG67O+HxWT+60n5p16gy+mfHz1/ETxjauT8phcfYb/+gA5x+TXf5xzarkB9wSDeN
	06RvyFCev/fCZxr4sB4IUTewSn3yWaSAGu45az+ayLcNjLPJfi0XULB9xv1lg9XT
	HlhQZayo/EXgfhZVMBDkkTtjW0WdME6AhMPSmntwkz9lLP5Ax+MDZp3fgiXTl9Nd
	4qwt0xUu1rrnHfbk7TpQ86copInMjy4xhSLUmzpUrbXU/uD2LlqwP/Zx9lP74v22
	g==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72hxy-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:15 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifnVIdDwk02Mfzbd3gZ9jOGt95HLJuf9OgNk8Gf+h0TfTPd047Ig9+DQwP7uojhCyHfsewgIx+nyeSGPSPoKvgD1LNWNSeFdf1t5YWghM03gYZnVCLRioNfJLrayeAoVwHWRZHOlS0MiiHXLk0O2dXP8K2HcKmOk3EUUYgZ/bRoyVl6KWAGQr+FCzGh068C3I4kbF0uesnM3AQdt1A8LL/bokAWUjen18YJs1Qq3Cq1VYzZR2aSAE+71JXJUG9HgBljLNbjsqcAC88d+1Pqts51szg2+bKmGTvrOhtwdt9TDgkla96f0+bltLP5hg/4+X5jt4Dez39uXyVg/WqV8XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RqhlKKhRdSQr2TTaCPZcCj/5BPxuMolGa+8HI1YgqVQ=;
 b=ZYjjgkR8MwZ/7d1PSgNo00DKrGo8xwjN4wzIPAopEPEbsasJOOz8xCx4hOsID8saas0S0cj1tYB35348p3LmkldI/YleQsUV5cUreMGVGBinabNozwUq4qQ8r0sjxr8HklMQwooQyXQsOLu7rgjcNv0E32ycflJW7hi9iDGC5G46D/BGQZppXoE+3CIt/O5LAgVK4K1TP8MGsIjPJtNDIWirRT9HkX8Iq5bX7SfYlU1mNc2EpAgyzbOAOr6+GSO/BXpbW+VHyPHAfTtldgUozhsJY0MsAAVrprwgO4xSQEhPqAnMOB/tnA0QeZ/X0HRRLcTjqAEULmKkAmRK+AD5XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:13 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:13 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:36:59 +0000
Subject: [PATCH 01/16] iio: frequency: ad9523: fix out of bounds access of
 vco_out_map
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-1-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=1475;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=MvIs9w3yvi/+yBJiDqqZLF9RGm/zAa4pVVusytvEQGY=;
 b=QY285nYR6DmkgMreWEQfJX7rIO0fUcReJom5YnctmtoyIjMgDJH8rIwTr4tc3y1YQVnnfRKgv
 qC9ShWU0vVIDdqIn6mHu7NnSdVWcy9Uwkci+8CAwLOYjErdXRYyacwq
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0127.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:51::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 8d4c770f-388f-4f48-5ebf-08df4f08917a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 HoJfOzd8QqEoKnBBaqbdwXZ8H32u46a/bYphJ63/88VxnKKqcpW9EwIFW0g42iYdfUVqy3MaMcSe/r+ANFSPwPJvz3mLAS2VzqMVyBONF0QFLcLFB80eN1qXYClLlVTL1XK3ieHPvS0SOUErlQNhobOf/9mhurbYkIkS2Xfcj8FXImw8MfnR33vtZgYoSQtj4JmfYHfD8ZQ1DTr7JeEt3XR+Q4KI8Sjwdo+vvPLB92AHiqWWrkGpnopIgI6R9FvpGlkg97r67nMEzfoqc8Oh/KFj81hfcVVv9hl9/wLVwnQ5Pehv4W5VeliMSVkIf14lM7FR8cHPIVoZD83HvuVYzVddsoAbl5NsMcpFNN3fobGz1sHuarZXpGrUYGa7Iql8HNgRnHDszm4mKpYh7MastFfUCKAksSfIzMp74RHwNYhmgMiXDodM10J8Bs85sSK2ValbmhPJ7SvRDNWmZjMW8+yHSpsHuA62q4hNe6ATNpxtG7fxJYDv0RhfX3OLn7mJMKe/83qaDH0s+4WTC3GP8B87BldM7u2dihfrBECogN2sKT1ldNeHbU+LpshZBeWu3INXhowWiex/FmnU5kWsRa5xK79ChGgs2ugMDQIDWjhdiH5G8CxvaEjQwhD2cchq9hP5FPoxyDJgYFut3OO2Kw2Vpsx2TuWGmgeCTJfoz7A=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WDJtK2ZQbjkxMnVVTzFHaWJ2NVQ1RWQvUTFJdkJhNGdVcnRnY0UzNVZiVmty?=
 =?utf-8?B?ME5YcURxUTc1Qk1td3NBVlRnd25GN0QyMWhGRkI0cWtDcmo0alRRbVVpbzd5?=
 =?utf-8?B?dTAzbkNnQXdPWnhTbTM1N2hKMzhsVTcwOVEzd3htN1RwVUFvQU92dWd1Lzd0?=
 =?utf-8?B?S2ZJdDhzak5pTGQxemwvUE9CdGF2WnE3LzdEaHkwK08xNWJYSWlzZ0wwdmxI?=
 =?utf-8?B?N0h5M2xFZmNNei9uRm5aSnhZa1IveWpxd1poQXM5WTNKM0VISGh3UC9sTE9N?=
 =?utf-8?B?YUZSQXJ3NlBiWTUwUUtxbmRYaGNrUWc5VDV2dUd2WXZwVmpiWTZqMDgrU3NU?=
 =?utf-8?B?NjVvcS9melRlNURxZ0F0bzU3NzFWUHJDbEZKY3lyUFZIdndZYzVGQVhodzR4?=
 =?utf-8?B?Q0VNWjcwbXdEd3A0d0RSN2VHMHd5N0hhaHozOEpIMjQ5Q0R4dk00azJ6Ykdu?=
 =?utf-8?B?S201L3hBdUtQV1Jid0J1WWZmKzErdERDNjNJdGx0aXdOZTA5WDBEbnBELytq?=
 =?utf-8?B?Y0NaQmJSeWdHbkJBYVJlNzlhc1FISmpKaXk0Z1ZOZFpVK0JwYWNiNFJucVcy?=
 =?utf-8?B?SnAyaENiLythZE15cXpNSSszQk9mY3BMUDdadFZpdXlMYnBydWRqazJvWmVw?=
 =?utf-8?B?VklnWlpLNDZCVndyZ1ZGVktWS0NmOEN4U2ZCWWg3eW8zMmFpeFZzVGU4bzBw?=
 =?utf-8?B?aWJqbTFiaDlacFdVRThhRkJ1eXlFMjdNUzIwKzhEeDBKa3R1MUVZRktaaDQy?=
 =?utf-8?B?N01RR2c5bExxVU9QR3F1bkNCZ0pYYk96OS9HZnZmZkU0YjVmMjBaNXlaVXRp?=
 =?utf-8?B?T3d6YmMzSEJDdUdYNXEyTXNyYlg3ZDAvNjdiS3lpN3d5S1R2UWVUY2t2bi9J?=
 =?utf-8?B?dHNOazhNb0dzMU9Fd1hzbGQ2bHdyRVJHOFJSM3FUcTU1bklmblZvR0FWS05J?=
 =?utf-8?B?SFZsQThYVDd6bEhEaDRkQURlMWZmbGlmbUtSYVpxN1lXdjUzek1abmNCL1dT?=
 =?utf-8?B?TFRia3ltZ1VtamhlbGJBOUo2QUF2OWp1ODZicTFHbFV1VERXTWV4bStTUlQ3?=
 =?utf-8?B?NW9zOFRtSko5dWdBOUlkTGFpU0hSV3ZkTlJzNW1hWndFa2lJUzc0djlQWE5p?=
 =?utf-8?B?dlUyeDIvdi9TZGpwRi9NQVZBVVhXbFFGbkVQbkh2U0pKemhNaVByM01OMUtC?=
 =?utf-8?B?RjNhcUd4WW1TVGNJUWtyRFM2ZFFESWhvWHVvMEdESXZ2dG1pTnd3NEJVaUI2?=
 =?utf-8?B?TzFtZXJwMDhnTWNjcDlHQ2g1NkRvMkpSeVdyY1FLeitqbEhoM2M1Q3lUb0JM?=
 =?utf-8?B?a2xra2w4UlRrMGE5dEtLVGZxWWtXWnVJc0NSUXcwYzlLUm80OVkvdE5aSlFC?=
 =?utf-8?B?M3hSK1RxK25FWTFQZDFuZmpsQjVZeVpFQlh3U3Q2Zit1MUZkT3laZ0x0bzBi?=
 =?utf-8?B?ejJXUEN5SkpVVVMvd0hacW5vRVpJL2NOaTR5bUJ5cmgyV3VxM2tLSVJWTDZt?=
 =?utf-8?B?ODZ3WUFDQmFRZjhzR2RNSC9yY3AxdGpvbU5lVUhJNkYwbDRRM0ZaVVpMN2xT?=
 =?utf-8?B?ekFBRklSb2F1SFVjeGhnU1hBMncxTGJoeUcxRm1mVGpCMnQ4Rmx2QkpheGJS?=
 =?utf-8?B?SFdmbW9sdjk0Y0R3UkpmaXNmZkZCbk5YakJDcHgxY3NOZ1BYdHJoQy9LcTNQ?=
 =?utf-8?B?c2NIME84YSsxN1c1NUkxY2VFczZOSFVzYkdsWXh0MVlkNE9LbGMrUGQ3TWtF?=
 =?utf-8?B?SWZUcmFSN0VQZmtHbWxucmNPMEE0NzQ2eE5uN2g1Y1FBQVc4cGdXWkFkZ2NJ?=
 =?utf-8?B?WldKdWNRbUFuTGFCRS8vS1FPSGlxbGJjQWJRbWNKcEd6VnNhTFhydjl5NjFz?=
 =?utf-8?B?cDFJZGc1cWh3R1hqaFpzclUyUkdnZ1E3NWl4d3VpS0psQVFzVnpCUE4zTUNo?=
 =?utf-8?B?T1pLSDQyMlRxWERrd0NZQTY5cFV5cStmNWZEakNlaDVFbVAwcFk5ODMyQ2ZX?=
 =?utf-8?B?dlR3akE0UmNiV0RqenpndXo2b0M2NHRKNmFTMStLaGFjdUVrVWZlVXJnQ1Zr?=
 =?utf-8?B?emt6SWRpdWdKRi9iNmNPS0ZkN2JDak5ESEtSVWNxeWxVcjh2dEdpSzJNbVRQ?=
 =?utf-8?B?eldXWFMwWW4wYmE1VWxDVUVNMnNZclRtNHRKWUtGcUxFRE1VRXowKy96eEta?=
 =?utf-8?B?clNBckhiNElxNittOFNKV3lQNTZEQ2F6L20rUUNlWHR6ek9zemVsQVljUWY3?=
 =?utf-8?B?eVdrNUMzalAwbVFjbytYM29ab0tyK2hSTjJHd1R6SmYzbEo5UEtEa0JiVXlJ?=
 =?utf-8?B?REloa01FRXRHMnlXT3o3RmVqU1BOVG9ZeExiM1p5QWdJRkc3ZFVUQT09?=
X-Exchange-RoutingPolicyChecked:
	e8LZJP8hJMYNqO8PQjEp68G3sFLiQuApAgVhIlj5Ll/ENzg/DyDxV5C2M/ihO0T99v1xAmGO1P1iSo3Xn9NgzeLuT1jdG0eroHyKB92SIUeV5bpLVmIVJtVeWvNRzMVvcTmTLZ769LCGW+2gcxtmE3v/S22cKCjLCKNZ8+29j7IZoCniGq0C958CEhgPa7Xo4eHjKViv6J03p9iw2xRlH1s2JrlVLnTYc8L6jcRarvC8twfUDH3u3V8lU5ciyrk1OMhw91shTXG3py8hMJfKpK8ABrH//kebBiy4X9mEucUnGiksHF5RnKJVAIfbVeOQknOmKLU9TN2uFbFztcAFTw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d4c770f-388f-4f48-5ebf-08df4f08917a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:13.0225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s4pG9UDecuBNdSsxAQ6834tDnGMsIc0mSAQIyzzXsPQ5pA00a3AkGg4p2RjLMCyGXd+gvVUaQYLPaXJAJs1h0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Proofpoint-GUID: IskViFLrBN9z_PtTeKaBYjMrUqqE73RI
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db44b cx=c_pps
 a=dnat/ZFdcaejr8kp+uhwWQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=hj92J6HDU3dAOZyMiNwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX84J/xK/j6ciW
 RNkBX5ukMlnYjzHGmpb1DhqGbRXcr4klY6iEN0fPtCm3yK9xlR4TcTPVUhaYwb9sxCGhg2qxLW0
 xlHd4iD8BmWIVd5sSPb4rVKbM6Gf0kAQk5TIx3dB6bJIvkcpvwUgtiz0sO4r+IOfSXwAubKczlO
 MJfmCRbt59YKZ3dRbmsKo2JC9isBLTUXyMkbg1zX5+77o9HDH6oxKZ0UYkm6Gmne3Jm+4Ps7z2D
 C5SbMoVzvWN2QDo+D0wuJ3KGI92JLo8jVIHhii9pn5+9tQ0seqaPQKH33AA0xk9QKhwf+tBLFNL
 hKaU8N9fvls/Vk7KWPCDGbIYVR15gMs2eUCN0M2oajEXrGcuCtVsCKQZfjNjiUC1v7WpQSnb9bR
 eb4PQHvU0vmZY355vAgOb7MgYFUUWMjQlqwwMKXzIgHhjP1jFrVi9D4mATIWEMeOwHVxo1mYR6q
 /L27WqDr6R1l9Y3RzNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0DL2m3b0HBQN
 zUHOxf2BkWFHCfgYEh+7QECdp0SBtdJNua1sXbcaTaZh71ticF2z4bqFAoa1jDjf4llDqR4lEeX
 9CPq0/xW64N0drZU9GqMFsLWyjTwiJa6/539CeUU6OkLd0LJjCZO
X-Proofpoint-ORIG-GUID: IskViFLrBN9z_PtTeKaBYjMrUqqE73RI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

vco_out_map[] only has room for the first 10 channels, which are the
ones that can select their clock source. However, the frequency read
and write paths index it with any channel number, so accessing the
frequency of channels 10 to 13 reads past the end of the array.

Size the array for all channels. The extra entries are never written
and stay at 0 (AD9523_VCO1), which is the only clock source channels 10
to 13 can use.

Fixes: cd1678f96329 ("iio: frequency: New driver for AD9523 SPI Low Jitter Clock Generator")
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 1e393f40a8c8..b0016317a7ea 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -237,7 +237,6 @@
 #define AD9523_EEPROM_CTRL2_REG2EEPROM			(1 << 0)
 
 #define AD9523_NUM_CHAN					14
-#define AD9523_NUM_CHAN_ALT_CLK_SRC			10
 
 /* Helpers to avoid excess line breaks */
 #define AD_IFE(_pde, _a, _b) ((pdata->_pde) ? _a : _b)
@@ -274,7 +273,7 @@ struct ad9523_state {
 	unsigned long		vcxo_freq;
 	unsigned long		vco_freq;
 	unsigned long		vco_out_freq[AD9523_NUM_CLK_SRC];
-	unsigned char		vco_out_map[AD9523_NUM_CHAN_ALT_CLK_SRC];
+	unsigned char		vco_out_map[AD9523_NUM_CHAN];
 
 	/*
 	 * Lock for accessing device registers. Some operations require

-- 
2.56.0

