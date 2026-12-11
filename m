Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008280;
	b=QYTL266PDIEsOEDYQxuFOuQDXdvFbzOjgRCyvg2NuDEbzuKHBwwl5rhnkc2v0fFVLbdS
	 fAr1vSVxa5dxc2/LJyE07DtQZcUSKZRjayOObWWhB4thlYhXBScC+D0VozBdGQNJslZri
	 ozReAncv+QLXaT8aU3dgqVtt5eOjtx8nWdcVksukpp3WSxHkkmXmOdq6AnFSyX4d0Ykun
	 4fYNewVSTpHYdN4G3M4/RAzgbTH+7kp1pV5v3CLeXJHfXkGZY5eWovptGnyrYE2dVa41r
	 E4k3BJVhaJLlFLl7+Ch5Yde0Zcs2o0wIu/fkWrtrF29qxVyTwGa8O0/QSd2Cn4u4s7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008280;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+OIBEE95Rqjom2GN03ueaDrj6LTWPUDWVVd/gw0JVWU=;
	b=MGKJVWTn5iw0df5BRPxSj00dQlUs3FFkqyloP+PImwW05ZEvLKDpV48U/1mSIV/JOvcC
	 J+zljJTXx79zBdUEM6WqbsBH0uqW7dBhkhlwc8HB4iZyhEfOWoHybl/1t2Z9x4m2PYaly
	 7t4c4wwz2NZqMiCgqLHG4frU3yTB1GLtYdk7g2BH2oLuQtgrjdcSuLKYgP9rAtwmpueEb
	 aFUdc0lc/p1W4zoQ+ILX5LmJnWYoWMR3Oix/SziRfudnOrP2eI9YnmzoGlbfErbvxavcv
	 s7UtS4o4afql77KzK24+6dAnoQqCAKdzo7BbKUbFtfj+p1gBqXmhJT7l/RCr6KT27LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=LAgiD1dx;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fRtYO6MO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE93606A32D;
	Fri, 11 Dec 2026 16:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE93606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=LAgiD1dx;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fRtYO6MO
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0NJQ030119;
	Fri, 11 Dec 2026 11:57:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=+OIBEE95Rqjom2GN03ueaDrj6LTWPUDWVVd/gw0JVWU=; b=LAgiD1d
	xlIL4+oIYhRtMgwc5uFkd6n5wi20ya24cBYJIQ4ACuV3b/jCEIKnunuzvg684xpL
	cszHxGcqmJK7ipe206nmabJgdHxgALKG82oFJJHX68zGMKUZBIojRYelXVWREJN4
	vhEJOLNvX70mhCHBrO/koIW5sKVckNw8e9vEWbZvROhNCmdklGNHIy+fZGtrdJc6
	Uv6x6TxluVCG75ZxdRzRWw3xBIe1KK8XO3hHzvpZEQgKtrJ15XAEMsQc4tRetCtM
	MmTBR+lCjCf4cQch4/DYegpPvXjDhXh2lEwhDn566jJiNSSf5ybhR/izMQ93bq1e
	rSUCIcbVyBOUmmA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=+OIBE
	E95Rqjom2GN03ueaDrj6LTWPUDWVVd/gw0JVWU=; b=fRtYO6MOuMOcvnL7oDD3F
	FlLYATIx8XejUs530G7cScht0YPbTcXyBksoObsGPO59NtK0eE83yr3lWpJWlGaR
	TcqDKaBACZCA1Ksr+55KrH1dPOKjcY845E0iS2N1GopoX4ciFSkEivpXmTuISEKk
	b0ptb6lFiZlIW7gAn5Qx9/p+t/ibUqn03UdAU+94zgMCH28G7k+bIxEimV7bUSbV
	83/Fdl5YBxYT+b+csUVnQRvuNni9kfQeXV5JWc9z9erF5wzYg8sN+jKu1xQ4mqB1
	dVOJylO0Aoaj0gFm11EkyMfppm040wNtQbvdVySEu2qgW9KSTxHYQg+T+MvgBJwM
	Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010059.outbound.protection.outlook.com [52.101.61.59])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jg86c3b4d-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:57:55 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yC7JWJAg4um+KfRZZEMvXr+4zC1+zRkCtlN6rzxdIdrhqyqI9TGGC/RoCsM5WOnvDcXFAMD4R4BWmVNSkkLDH518IzA8aumPjT3gEqzmDg4fqRou8Cu6z4gPpqezGmguUD2HpfvKOdR5jpM4SI1PtWVRTj1esfm0M5uf2lwzJnJfPWvI7/Fy5w+Ne27c7OP3WQO5uKMlIUDWqbXBeFRQrNseNxUxvIJnM6BSdJ0VToOW9qLpLzgCzP802W8jMF0kG0GcEVxmgCa4N5WnVhIChePiI/CffDZOpBCtMlqM15TgYE57aggxX19VUbTPHwYf75mXMqySWm7bkNkMe5PYfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OIBEE95Rqjom2GN03ueaDrj6LTWPUDWVVd/gw0JVWU=;
 b=JZV4WdFRheC01oqnismnSzWmko8UeymvHQIQ77GaaDboVnGV3hCazVNDFGj/vBGbLaumChsSL/6FXi797tXSLH2+r8ronY2TOQ9jiA4+LnR/FYw7RilTRJwd3H93jMKBuSgj2Ieg3wU+/w4itK03LPhxb3BLFt0u/dvvOSBRQ00sCWc6gStijGoiN3erICc61ojuDPJB6mkRyqF+HzAtzQgyWNe858KmKVgljt/rByc/J6WZGfEF5udRsPf2jXnKel7EftmUibtB7Ky6EDNgQC7p6+m+EpkcFY+pVHDUDqTdcNNK1in5RCBsCVlTh1CxcXMT8CrEgexV+CZBjLw2tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989390.namprd03.prod.outlook.com (2603:10b6:303:2ad::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:57:53 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:57:53 +0000
Date: Fri, 11 Dec 2026 16:57:48 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Marcus Folkesson <marcus.folkesson@gmail.com>,
        Kent Gustavsson <kent@minoris.se>, Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>,
        =?UTF-8?B?VXdlIEtsZWluZS1Lw7ZuaWcgKFRoZSBDYXBhYmxlIEh1Yik=?= <u.kleine-koenig@baylibre.com>,
        linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 08/12] iio: adc: mcp3911: Use spi_write_then_read() for DMA-safe SPI writes
Message-ID: <20261211165748.f480625ac0629581@analog.com>
In-Reply-To: <20261211153035.4095032-9-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-9-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0190.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:57::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MWHPR03MB989390:EE_
X-MS-Office365-Filtering-Correlation-Id: a47b87a8-8317-4739-7db7-08df57a7e54a
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|22082099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261021130227099003|261021135927099003|261021133027099003|261102123227099003|261026140227099003|10067099003|261022115727099003|261028144727099003|261026135527099003|261022113327099003|261026130827099003|261026121527099003|56012099006|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
 yB9VqLqgrgNV/4SiMhjOurl+YtmYorg/4TSQyx4bUXUn6YtS80198BSXPkEs9f4YybOHBF9clWJBhbQrriKrLfAFu8/Y3D1MkvolfYS4DDJPue8Sggi9HsYMVILwGhtJsVe5UkWAKvyLth7qtrvCTYFrn3L4vhO5NJWmLGWylMmpmWCPTiYvAYp3qb9VJrto4QPQjXEouyPybsxdAUQ06jzIqppIf26YLQBJkiEwi2i91NBnw5pkDs6EHNHSU1OOkOTwoxfukYpEXy3OtRk2oQVjtAiAS7e2GMwa8zE1+tQVx6dmZ8kVjBUyntRlR7dQ97jMMYYx7RLt3W54GdSYJm2wLPVPL7MjWTpdCenZBl+N+itNjOLggUO02W7EMFihMu0e1UWqhgMMULbcAPJqA/MWkVZQmNDfpeHxlqlJvnW9G3pbluW28Zh/KBOnQ5s1Sk9BGYY09Jj8uCCh1YMjm4uezrT8YDGGngwu3CCzxy696txJJ3rm9XFpfPJnfuvaSt+S2JTRWePRPqTbKO1TAaWCu6N1tRrpI+SWd2gc1b6DhcmHWvGmS65euC7pIhlIw9LoctxIsWmkUD71bhK+6oO77lMrTAWI1SM8PREuhyQ=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(22082099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021130227099003)(261021135927099003)(261021133027099003)(261102123227099003)(261026140227099003)(10067099003)(261022115727099003)(261028144727099003)(261026135527099003)(261022113327099003)(261026130827099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Q0s1ZU9pc1B3bEQ0Z2FwV1pKdGgvTThxK2xYV1hWSW9mZWpTbWxkS0J3YktR?=
 =?utf-8?B?bUMweEo2NWF4REMxWkFIcXBhUXZZZGN0b0IvT3FoM09nUjFOeXVmaHZpV0ho?=
 =?utf-8?B?SVJCOGhvWks2eUtoaG1pT1lsS0FWem40QllvUXJtc3JRTzd0dENZdE9EbDZS?=
 =?utf-8?B?U1Vxakd1M3pqMTBNWlZZSkFmVVBuU2ZUb0lYMjlKZFZQZCs5MHdwM2N2WVVm?=
 =?utf-8?B?bW11eSt3RHkvcmhaZ0k3SW1EcG9sbnNwZDF5L3JoNmM1MElQM0krZVI3dm9i?=
 =?utf-8?B?ZHI1QkU5QVJjeXhPSzNCaEg4TUtvMklJN2hVNDJ6aU9pWDByQXVCaldqUk9Z?=
 =?utf-8?B?eEYxNFoyUWNhYXZtQWtZUFp3d0tqUExSbHViV3NOZzRkbU0reGQxMXVaa21K?=
 =?utf-8?B?UkI5QlhsUEgvVVlNOVNrU3B4WW52V1QraFRTenVJS2JEUnlsb3pSQmdIbFM3?=
 =?utf-8?B?RWxHaWJxYm5uby83QXk5RWtzZVFkRFpWeG4rUFNvcjNramJpVWh1cDVLTzhE?=
 =?utf-8?B?elNhY0xtYW9rU05ETzVYelZwL0pkRXhUb2ZzaFo3OWQxdkRpSkdkbWFwR01N?=
 =?utf-8?B?VjdLUHpycUM3emp6QlBGUWxudFBoQzIyNUtMeWtsRFptc1NGM0FVYVh6Rmpo?=
 =?utf-8?B?WjVtVUFpUy82UVA4U0M1WHBUOXQvVEdKWUFZSTRBSktBbitvUGMycnlETTNN?=
 =?utf-8?B?b1VpUVprMk5HNE4wTm5EMHBMOFJQS0U4TkFSS3U5cEJWRktMQ3BCeXhKWTBO?=
 =?utf-8?B?MkduTHJPUUkrSjRyaDJYOTM4YzdaK2FxRnJlaXdnRUszdXhjbmZmRE5va0JS?=
 =?utf-8?B?ME92M0NtOWpjSFEyZUlkN3ZnVERaQ25hbEFkbXFTZDBYV0xCVGNUN3JtaFdp?=
 =?utf-8?B?ejM2cFN1cjQralFjN2NvbUJEVTVzV2hyUDJMS2thWW11ZUlibzRpQ2ZqaFRU?=
 =?utf-8?B?QzFUT0N4UXlDd01PSVRCbTI2QitnZGdXL3d5bWxtT1FKTk9JckJyUlFtcGQx?=
 =?utf-8?B?UXdVQ0xBcHFrOG1VZGJwdUFRSDBxMUF6VmpHSU5RbkI3UnpRQ3ZsbXUvMkhE?=
 =?utf-8?B?WXpxdEtNNkErSXozS2hRU0QvUG9HS3FyVjFYUXFObWtnWVpISmV1Tm12MURW?=
 =?utf-8?B?T29HbUYrZmhjMjQ2T2pta1F6RTFjVkhqMHFVeDFMMVlqYTV5elN6L1Z1YTg2?=
 =?utf-8?B?M0hTeFFXVksreS85NkV2N1REamVaR1ozMEN2elBDRC9rdXhzTCtiVFY4NGhW?=
 =?utf-8?B?RGYrT0V1dkZiaHdlMVRJSWErbWNOaFJGRldId251WWZtMlE4NVVJeHRZeUcr?=
 =?utf-8?B?RGZjRTFMY2krdkJiM05wRkFsSnhlR2t2NGt6QWJLdXB3dGEyWC9oYnNoNUpn?=
 =?utf-8?B?M0J3MFNMVS9KU2hUVDVJeWJpR3RjU2F2RnU1Ulg2OW9OOGFxa1BSYzI0TlBN?=
 =?utf-8?B?ajNrd3U4cGpTNXRZRWp1V3FKb0lCOVRuZDkvNmtYUU5YTytFdWF5cXdXTElY?=
 =?utf-8?B?aDcvVG5zR3QvUWp3dHNwY1dNc3VlTThBNTZXN01PdUIrRXU1QnE5ZzVJNmND?=
 =?utf-8?B?TlBhN0Y0ZURjTzJuaDZ4SjB5SisrSi96T1cxTmJtN05JZjZYTEU1UVYxS3p0?=
 =?utf-8?B?cXk3d2hiRzN6dy9CbENWdFNJUVNrVmVXdWNuekpFZnJ5Z3FYTkhtS0lXZG8z?=
 =?utf-8?B?dTZRTSs5NFU5WWRwclI0Yis1ZmgzLzZMK2l3WkZUYTF2UzRzanZTdTVaZ1Bj?=
 =?utf-8?B?SkhmcXQzWkJUZTN1blFhRFcyWFFpSVFqQm5DMUVSRlpjaENwaThBTGhqQjBa?=
 =?utf-8?B?cS96eXlZUFNkUGhRaUNyQ3Y2V0UvM01rUER3V2J5dVNGSVhMQ1V5NWxtd1ZH?=
 =?utf-8?B?M1U2TDB5MDkwTVFyTkRzNmMyOFN0UVY1Ti8xKytVQysyNDJlYzhPaHNEVTcy?=
 =?utf-8?B?cGRNSWxLcms0V1U5cE1ONkZSVWowZzRCOXVmWVJIa2V3Ymw0ME4xWHR5QnR6?=
 =?utf-8?B?b3JSUXlyZVVMSVVtdlFvbjlNdm8zYWgzMjd1SDlRL3BtYUtnU2pBM0ZFWTAx?=
 =?utf-8?B?dnRKRzNzMWtVbUw0NStvRUQycVVKcjNHOUZCREFUNWlMM2tlZTBGK0cwd2lT?=
 =?utf-8?B?cGlmQXpLa0xaaXgzRmZsNmZkL1k4c29kWGJpdzNYWGpOODFzRXhFTWJwUHE5?=
 =?utf-8?B?K0RkakRrOTBUd3JnTDM0OHVzRnNZelFjbmVxT0Z4U0xlTGZMRkxiSmpjbEZG?=
 =?utf-8?B?WW1tWkRJeUVVNGJvQkZEYUM5ZCtMZzRIZS9UWGQxMVpZcVVSckxRMmRiWFdt?=
 =?utf-8?B?ejJ5L2lub00yYnBFV2l1Q3ZCVmlTZm5YQ3BjWFYyVjFhMjZhYmJvUT09?=
X-Exchange-RoutingPolicyChecked:
	ZxIPCYQybGnl0w8w47/+kOPIRix4UEfPAi2K57rgcZLTH/Gtv2NIhJloqodHRqb6Sl5TJ489HykwxCkA5LXtKH+/i6/k8At9zWopY9Z7VlS60ubl7k8pykbcJpXP3qpGz4Rq/qKWSsXOICoa77N4uZ68wwhMDaNdX6Pe0lIZrB5K6eqIGbB30FG5GPSBWw1/V6VvbpgAmmlOEBvhDKxCmAFTPTzfvNJgbFLOBx6gYq1mv0oXvhLaGKwUXb3LXej+DNQHeVsopnO3cvVSO0ugR44OVsQbsUM23T9bgYyIVGnW/1s6oMQSWxEO5yBewxA268UQbEm7pZ3RjeGuEQaiqg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a47b87a8-8317-4739-7db7-08df57a7e54a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:57:52.8880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gVmsaucbNCQfEz0JVdFashEQYrgHAdGa30rIW/FRyzFfsdD7VT1LHEaAFS7vIsYBzkX2SnN+r2Y1T+mBalsN9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989390
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX0jF2nx8Rf3jJ
 uFfAQclAkoyCnlKvOzZkraLelO/AzCbgQnKto7pecmsE5sPjXXeMjjxnf5EFJws5y9/MT1g4dJs
 zfn7NuyVfpm8wF3cwKDbM1ehDBlFGWq9cu3OUu9TYwuInsBrPl7T6hPxE9qWXNAByxBHMHKj2hT
 Gm3vvGsyPtKk5v2phKIfzhgua4axqTsR6bLtg2OaVfN0zTeH7//4gFGG94Yum48qptOLCPdBuB5
 1i0S1J/XJE7YYwEX7pyCpIPuBJZ0wq7/EG5B59VgzDGxssXHE4aQQKb+nx+hybmdl/76TybnY60
 3Yf512AyafFaFEHrYVMu47ttg256dD0bDOo3AYqcI0RoC2ll2raYBUG5JkkwuGVDXRXEJWdUI/g
 ReQpQ+b92U0DlLqVrL/IBrtqVKNDPsHNs1jkPrGtFrfsvuY/8aqS864nEem18xuzLGmnyxvKYmP
 ugOHQQnEDtFPwuy3p2w==
X-Proofpoint-ORIG-GUID: pS8EJGj74lybsixItwKabeixblsoYRRX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXyvK/UUU02EXH
 QLfZwkq2lov3IDEzWQxiOIKVI4AEBbpAbGCfb6MBkfRleD5bOnVnSIrfKvzvPT+yDUKouZ44E72
 cQaz9c5l8okF6Kvwfx8pL3Kct2zThdfKH5grMRMo7yvPB15yULkj
X-Authority-Analysis: v=2.4 cv=fqdJ914f c=1 sm=1 tr=0 ts=6b1c2b94 cx=c_pps
 a=PV4nF49JPTCcgS+SffkoNA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=rlgviLXXLaJavi3jpVUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: pS8EJGj74lybsixItwKabeixblsoYRRX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:22 +0000, Lee Jones wrote:
> mcp3911_write() passes the stack parameter &val directly to spi_write(),
> violating SPI DMA buffer requirements.
>
> Use spi_write_then_read() with a zero-length read instead, matching
> mcp3911_read().
>
> Fixes: 3a89b289df5d ("iio: adc: add support for mcp3911")
> Closes: https://sashiko.dev/#/bug/linux-16f4c2df-3e6d-4a9e-8366-019c5659fb1c
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/adc/mcp3911.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/iio/adc/mcp3911.c b/drivers/iio/adc/mcp3911.c
> index 90167930f913..8c8cc47d0a69 100644
> --- a/drivers/iio/adc/mcp3911.c
> +++ b/drivers/iio/adc/mcp3911.c
> @@ -157,7 +157,7 @@ static int mcp3911_write(struct mcp3911 *adc, u8 reg, u32 val, u8 len)
>  	cpu_to_be32s(&val);
>  	val |= MCP3911_REG_WRITE(reg, adc->dev_addr);
>  
> -	return spi_write(adc->spi, &val, len + 1);
> +	return spi_write_then_read(adc->spi, &val, len + 1, NULL, 0);
>  }
>  
>  static int mcp3911_update(struct mcp3911 *adc, u8 reg, u32 mask, u32 val, u8 len)
> -- 
> 2.56.1.987.g2ec0ab4260-goog

