Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060314;
	b=BDf4c2x0dsocbpim/r7Baa5G7q8fXXE8DcDGHiI8f787shdXXAHNfgxa5bhKydgIjoqv
	 n6zpiPLGDCFfK3fAl/oqdZ6qW7VqmxAyW/CPFJcj1ZkC04thCaRdo86jzf/PLjx+TsCUD
	 CBli1ihrikH4JFz1fhIVg/KQvRlw1kC+njUYVeTJXQLepJg+vfVvXQNQNwa65tgzCqMO6
	 2lRZnfPI43GUPZJn1al1/+jLlHw4XuXzjv54C/FZM8TghlEQMs2JG6R7+v3WdkEkXXp4V
	 Pdyq8SLcbb9RhWEL92FCJwZY7Ap6ughTJlUYrus+yxhsCINKGQ3K7Sa6mp5MtQ1qvow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060314;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h309/KwL/xrssWNd+0K8y1pcCs+t1jxg4LSOpyeQUYE=;
	b=jYvICxXRngwCHituPgim5M6r4/iGO0cVV8764HDz0vtLo9AC8TtBn7w6AmSvFOy3rDwt
	 Um0VX0MIqyH9EMVhEpTiY1iKDgLbq1uAZaMnX4hDiMOverKGgqITFKNNz5ZVW/MSphohS
	 7fL+oQ2hKYc1+TlXnHQjLc3QLVOqCtFWRVYXK4RrUHP5beo1V7OInK4bzZeiVSQsi1FxC
	 oA8qsD25NNGJnXXaCUhbZw08KoPLp4CgwDndsombfJmFXkcvCJyWFL6BlQ7/v8Kw+eH1G
	 coW2AxO+GKmerqfKGfhgIThI6mtQ9weEaC/8XNShO9wZDKkpwoAAS1ik7c7rOwxFpBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BstzHPDu;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TGDbkS0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8892A606A33A;
	Mon, 30 Nov 2026 17:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8892A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BstzHPDu;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TGDbkS0r
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjQab2968116;
	Mon, 30 Nov 2026 12:38:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=h309/KwL/xrssWNd+0K8y1pcCs+t1jxg4LSOpyeQUYE=; b=BstzHPD
	u4GIwE+jxXRUBkEH0cPBD4Cr8lYhEOiye8KCTxSoUGeCT/OFYh29uTvqJlR1sE93
	5L5ofVwvuTqANWH9bL4KGoHexzzswnP5NXifoi1iBIx8OElVDJeol+EhvDf5WK/I
	+p7ACrhMspGNgbWWZt2j+THDlwAJNlBy7BJkDeltvbnO4r8Bv9BIeNObEtTSKy/J
	YQdG+kYzZfvNjVfMBoob7A6J1pasvuWAL1KWV1MNgnCwm8RSk+mDtNDe3Oh7felL
	gXLgTUmkAHJjMTuKEQFKvQ4C1WVSWExkFtUJlCR46sIegQtf8HIyosAvIJDDUFaO
	Zo/QdZrSvch3Blw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=h309/
	KwL/xrssWNd+0K8y1pcCs+t1jxg4LSOpyeQUYE=; b=TGDbkS0rZVRnEewXRKElI
	1BSl6UmOlZs3n5VHEb1e1Iz2NtwZta3SOhjnNlNV4OP4IJC/kLat9i1IzvECKN8P
	+nRsw4uaQQYPoXGrwYYYokV+k8oBLcwbCVZ1stpa420qssEsEw2ZZiuB1aVPTlj7
	O2AUDKbz9OGyDe3MvCTUE94j3Z6BHG+q4w4tzFor12Hz9JBEEk/PTKMhSBkyRBLM
	8QXFFHCMoEUVttgB+vQJLs9G1SVyzXDTwagybFt3K8GTyqY2Ll3GRAVfRgbFVG0e
	kTikT/hFFGl8TaAgA6jwxhR2wruHvMboGIha5IWH1C5ECPWUMeeo2RXFydEM+KTx
	Q==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012028.outbound.protection.outlook.com [52.101.48.28])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8hvm5fn5-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:16 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TrpROOVK9ezpRFstPkb/aEvORM+krv3a2cr310GUUorDgtf6iRrS2BAwxaUumaiZvPfx1Mr/o7iugMxwUhHPMqAnR+Qdp3zDyApRONMkCIRaiDpIQbx5PuE0Z5029Hx0ZHFH6fQ9Urfqk6jj8OSJYTBCn1MpbYtcXOzYpKhepok9MEAZYUUdSBRotm5Lig8qr8vv8pyMqkdV2kFQknZ4DwEgbVUGB6YoMH2qi2wMaitGm3YVysGs/d/OQlHZCany6ULtZRDxLZwl1+uORQA4ZiO+shCAGA0yW0fxtUIkJfS6B3MgofLVDEq9yvsnMoJrJwNsTTpwaXsa1GKIZZGhxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h309/KwL/xrssWNd+0K8y1pcCs+t1jxg4LSOpyeQUYE=;
 b=tGPo+lWXZxVLP6sq5VMCNdDEpKGh7j2nHMVXUVpxxlUKVvCxmeyYRwjU82poOZ2U6gdseTh2C0HP4/M9XXkpeK79cJW2dKqH1YfuQLAEk7pxIQ6rUeDKs3wpwtwqtUF1GXZ4o+2rzyAvefRilNgqKMnfrJeQtK4LkpCRfqxIAvVRi06LD13Ml4aojDBsLynFUVVEfjtfA5Dv1dXWMFOEFYGn+zYMk8nB9lewICzdAtDrSBRUCdPVvabZEp+bRuP17bxEM6qGaWaafS+XWAw+DGxZeNrDxI6jxVWQc/W01Zu0tu/PkB591G5Qcbiq3/2avX5U1+/ZTwkk0B5bZSz2tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:38:14 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:38:14 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:13 +0000
Subject: [PATCH 15/16] iio: frequency: ad9523: split the clock source
 selection
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-15-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=2380;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=KCwtvx9DytN3+w0BYh0kmu9PRoOevZv8XzcGZ4QRv4c=;
 b=dHOBnm0jh9YXwER3ZSoTZhiCi55TePtLp2beEKw8NwUWJBknmg0NGh17hZSltn11/bOtcuGOH
 PeabUoFj/soD+b8TICndE2vlhdvLp7jxQOAYPdwri8+LYf2hWreFQ0L
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA4P292CA0014.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::7) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bd10e4a5-bb1b-400d-a58b-08df4f08b5db
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 NM7O45mIdtCUfbf2ZX7mycsOnHMMRDj+2OgwpYjnHm+jPl0HPvZxtOT4+Npu/Ju4pXQ3ZWmvQ9MnwUTfj+Ed3YAEUrOUuc8olOL4Dknq4Rh8toMi21nuRQM4L2fqJVSqmu2LnmMirHryhoI2VF5MHxxVBzmX9/9yTRHqvcG3q8c7lhQWVKDQfVjXQExPv/xQTv2cW1uJ8W+lNg6Gvkvs4FR/4u1+tngxAcBYXDFh7iyI3/qGsRrQaxfzsMfU/bJ/Ksj/U7svVZz/471be9G5z91/D2sRJAIwKSWPbsrol9un7AO69ltakoli8nl1P8AGjASpKLrZ3HAzwxDAwr3Nvkb6Y9cHxtBhN2YzvJTwYPQY8renEZ6wZjXtGMRMAgajIzVSXZQ5aRvpn0X6XPfuShPrdA7gkPR6cBKuxmQj6Vp3lG1D1u2MraH/fUm7LkQ+K0QAE5h5n/+kl82yjZFwIxxDik2LTzx7svz6rdGpuRQcD7stEHFtHbZfVEUHNfrL//1dJ1jmTtrEJq+44NwPpYOm0fX4WncAX2qC6P/NYJ/WSXoPnqxTYy1fxY67Rl+Ihe5miRHu3f9K51GsFhGxP5pLgsmPaKALAd+eirjMyRCGpsmCWvqDx1qDE2Al0nSnNw+M4PJxkE7NxRYCGPWzdJoSpLaQOzLasWwcJxtUaOI=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?WTM0ZlFSVGRPdnd1Y05sZ29YZE05N3Z5WjdzVHdJUkZuTUdQRTVqMHZod2V2?=
 =?utf-8?B?S2s4V04rVUNaZnFJNTBZai90d0ZiOStLWmdoYzBYdzZ6Rjc3eDNhSXhaNi96?=
 =?utf-8?B?YWNkWkFEOEJsd3pCZHVvVXJ4emRRNkNqZDFzaW9ZVmQvajVyM3dSRDJ3NE5R?=
 =?utf-8?B?NzBUTWZsRGFtbEFmMlpac1hnb1p6Ukt2NnYxb0pSWndhaHROZ0xYOGJlOGlW?=
 =?utf-8?B?aVFKYVZvOUFkS2Q4OGJXdTVzUW4rcDNLT0pXU2FzNUhwM0l2ZW80V0c1YWZR?=
 =?utf-8?B?TFgyK2Q4dWlpbGZFVHBnSElRZS9CUGJjMng5OWVGVVJMN0M0Q0JkSG1zbXcw?=
 =?utf-8?B?RnRRVi9TNm5WcHBiVnZhaThVeUVRaVA2ZEZFQjV5ZzJTOC93d09HZWR0QW4w?=
 =?utf-8?B?a1BlQUpzUjhGVVZ6WW1GZStGZ2d1OG9aMlpjMjdrdndVQUlDTkJucy85OHMr?=
 =?utf-8?B?TnRRTWZpZlFPRjNCMGwyNlZoZVNuWVBnK0FmOWRMaE55TzI4bHZHVkNmN1BO?=
 =?utf-8?B?dmk4emMxNEhqYXI2S2t4aHBYT2VPdTM5TTlHSUJlVjc3SW83ck8xVXZpTEhp?=
 =?utf-8?B?Q2VHTjZMSHRzczJyOVNUT2JwSXVmMlBCa0Y3VmxCaU4vSStuN2ZtaURXeFdC?=
 =?utf-8?B?UXpWOFBqTHdhdWREMUJQSlF2YnhZM1hLOXFNcFFTd21ReFBNUWdCQ1RpSWhB?=
 =?utf-8?B?QlhuY0xRQzUzY1Y2UGVaME1JcWVBSStWemFDTkVhZG1CcWlyeXdneTZlNnpL?=
 =?utf-8?B?K0NBQ3RhVEZEdXRGcVhyL3JEalBtYVNySWYyR29PY21VajFYb29nZ0VDdWt0?=
 =?utf-8?B?RnBWTFcrU2txSmdKK0pLKzNwVjFiWURXKzZVN3Bac2FuM1lhSVhnWnVLQnFu?=
 =?utf-8?B?VzJLKzdPSVJIT1ZsQTZ0RXhhdlkvbFMzYXJRY3UwTk5icmFKeWw5RHBlc2U1?=
 =?utf-8?B?TTZOZ1ZiSEJSdEllRVN6UmdMekZ6NlRHR3lkSlhFRjRqZzZTWHZ0dXFCQ295?=
 =?utf-8?B?d3pvQnNHM3c1Q3NQLzVDZ1h5R3dNTFQrTzRPNkMzb0pkSkZKNC9uSE5zQnlq?=
 =?utf-8?B?ZzVaZFRjMGZEMEsvU3k3cUIrbnZvREkwVDY0NGVpNXVCWm51ajlvZ3RLUFRu?=
 =?utf-8?B?cFBENEZtTUtzcFM4aG9LR0RLVkF0TXJZWklsNGkvcXdickw1LytLQU5KT2Zw?=
 =?utf-8?B?V0liT0xNOTBqNzhDb0hXS3NMcWNrbUJjYTYyb3pudkhPU3E3Vjc5T09IdUo1?=
 =?utf-8?B?cmc4ejgyRDlPRVBDUTVIdTFibm5sYlZUd2hsbFNBODdtYWVqMHdldDIvYzR3?=
 =?utf-8?B?Wld1b2t2aXhERlV6ODMyMG1aNEh1RmFodmxNME51WFFyOWQvWUpxK1lJYUtu?=
 =?utf-8?B?TVhjMWh3VmM2ckpocXByeTJjc01VS254NU9hWTFaRk5OV3Y4UnR4OUh3WjhE?=
 =?utf-8?B?Q1cyMmpGUXNURnFKUFd3NVN6Q3RKc2tkVXJBaXNQNjk4bG02UTJmSnRpb2tR?=
 =?utf-8?B?bTdLYTdkSXFrM0NCVmJPUVhZTm1kcVkwNDhtN1FXaEgyNnZkVkZaemF6NnhF?=
 =?utf-8?B?UVN0VGRwMnB1ckxxcEhYZFZUODVyMlhHelBQeCtMZ096QjlWZkEvRGt0MXRZ?=
 =?utf-8?B?ZWdqTDkwSW1jeTBuMXJVdkdxWlZHNG9YYVV1ekpCY2UzVFFiZzlvUkVXcnR0?=
 =?utf-8?B?Mi9QV2RUejJTMzZFNkpHYzZKNFJwRVBnOW1hemIyQnBNN3d2TC9ZL0FYcFM1?=
 =?utf-8?B?Mkk4Yzd1LytzOVhMT0NsSGwrVG9QZXhjTjRUaDBMTmd6UnRtRm5OTzBGZWtI?=
 =?utf-8?B?ZWp2SktScGF4dFFEVERVK3YrRGdjT0RtelFRNC9hN3d3T1VSemhjRGl0UkZS?=
 =?utf-8?B?YTlTT3J1eUVhbG1JT3BuSnFHMUxpQ1lDd2cxakcxYkVoRnVYRVJMMGdwVzZJ?=
 =?utf-8?B?c0l1WEdwMXJ3cDViYlovQ3ZuZUYrTFM0bnd5d25PYXdTMU1nak0yTGlBTHJX?=
 =?utf-8?B?OHdzblhwUkZOaGJIS1p2OC9PZUlTVHovVTRweU5nc05DZEFCSDN6bk9TbEZB?=
 =?utf-8?B?LzEzK25UalRCa1lEWWtwRjU4czhQSjN4dTUybDNIVnl5Y0RpUjV4dXlkekF5?=
 =?utf-8?B?UHpxU3FHNlliOHVKWTl4eWJOOVY1cERNRU1mTmM5NzVpN2l5TXN1SlB5VUNW?=
 =?utf-8?B?TUVTd0IvMHFGTmZERlVjVUxIS3F3M3E5Z2J6b3JxczVkb0x3elgwZWxHODJQ?=
 =?utf-8?B?Vm9TVm5kdGp1RHkrQWZNd3ZsNXhoZmk1eWJUK1lYbEZaQlpvUHgxK2VzK2NH?=
 =?utf-8?B?RDc3Y2R2eWJycDV4WEVYc21uczlqVVF3MDZkNzVhMm1sWTNMZWNtZz09?=
X-Exchange-RoutingPolicyChecked:
	lpt5S0UORuzQtHE0LQL1uH4bpkNC84wAc1mwVYfFqP/tMC6tuiq9NihOIFWOspz7VfwlstWqSHLp0+e6NKbRVOTNh8wtIfJfr1qohBjyozsTgvP0FKwD6L8qW9zf2WxxxqUmCsv5vsC3apmflNZx4EfKlt5pMAe/RMKjv9dHHyTeqapVzQ6D1fbSpr0a9E5wrhATWuZJQOGx7rqmXJgtxgLWCvW7dCFXGP9POuqjSDMmjBGvezk7uUpd9u0ZwNsmVhEjkEB+8cHqlQEcvx5xR7yy314o520mnhYyletemvJ+moWcFPOvQneEpy9RaPRcee3ASkvtL7ulwNO4RnzKSg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd10e4a5-bb1b-400d-a58b-08df4f08b5db
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:38:14.0544
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5GQflZk5z2c/40W4mgfvh0+5FfUVCR0RDgWsIXNbwa1vQLC0tKN7wky9xFjpvzTHfoUPIMWf9fUekAB9l8EJEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Authority-Analysis: v=2.4 cv=eLGGH3p1 c=1 sm=1 tr=0 ts=6b0db488 cx=c_pps
 a=4FhRDsKUqNVV+vA+egT0Jw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=spqK4mJdnWUpinMKPUkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX5LjCAJ2oDn6k
 /eaZLpMDgdW8NapZu1jXSebbuoS4pHKsnA4YiwUhZjUvuJc94DsObyg7o+7VlsjNUBLaOyv89BL
 XvRGd8iR9dxrf22SEGP0+xjuM4T5cwX2XVrnFckf8wU/uNbJoA1h
X-Proofpoint-GUID: Dy8HYDyMzlZEpgKonL1Wiu17YwMQv2Pe
X-Proofpoint-ORIG-GUID: Dy8HYDyMzlZEpgKonL1Wiu17YwMQv2Pe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX6GAX58elEndT
 YBZ7fv9q198VsX19dbSBcqhfb8Q+BJdRh3yWoMEx9nmze8/ZuzcdDQ3dpOU5VkbPpAyjg9KKFrm
 jTzBp2JWJe6KPGi+vMsG/LnWsEkBBd+GWvtGQ4krW0UGEWiylVz6BeomtuG6AJU9wCVun+uYeW0
 2li2TMVxrDYPjF/XiEJGTaIQrd9+4EwTac4pWhQVbFGu18Sh41GROKWxRIK1XNatCr9aTDY6AUw
 z5Ug2wM36FFwTR/TwGFxialys1Zc0073H/9EmP3CS07QdgqmiC57qzefjlZBUnXO9tYb/kbiFqM
 XzyRlzr88Ivx7zXTngBIGjLIaxGmfdsOFokBuGZvB86cFz+J4rNWZ0knQ4q4cUAki648EMT7uUg
 64XIho4HnCFLHseF4ruj6bi6Mw4CtFKqtZuwmoIm0I7s9X+X3zG6oXrfgkrnfZkahvxJDkOb9a/
 5uvLK1lBIrL/LrMaH2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

ad9523_set_clock_provider() decides which clock source a channel uses
for a given frequency and also programs it. Move the decision into
ad9523_use_alt_clk_src(), so that it can be reused without touching the
device.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 216b1a92ce1a..d226ab897b14 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -554,35 +554,39 @@ static unsigned long ad9523_chan_freq(struct ad9523_state *st, unsigned int src,
 	return st->vco_out_freq[src] / ad9523_chan_div(st, src, freq);
 }
 
-static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
-			      unsigned int ch, unsigned long freq)
+static bool ad9523_use_alt_clk_src(struct ad9523_state *st, unsigned int ch,
+				   unsigned long freq)
 {
-	struct ad9523_state *st = iio_priv(indio_dev);
 	long tmp1, tmp2;
-	bool use_alt_clk_src;
 
 	switch (ch) {
 	case 0 ... 3:
-		use_alt_clk_src = (freq == st->vco_out_freq[AD9523_VCXO]);
-		break;
+		return freq == st->vco_out_freq[AD9523_VCXO];
 	case 4 ... 9:
 		/* M2 is powered down, so it can't be used */
-		if (!st->vco_out_freq[AD9523_VCO2]) {
-			use_alt_clk_src = false;
-			break;
-		}
+		if (!st->vco_out_freq[AD9523_VCO2])
+			return false;
 
 		/* Use M2 only if the output gets closer to the requested rate */
 		tmp1 = abs_diff(ad9523_chan_freq(st, AD9523_VCO1, freq), freq);
 		tmp2 = abs_diff(ad9523_chan_freq(st, AD9523_VCO2, freq), freq);
-		use_alt_clk_src = tmp2 < tmp1;
-		break;
+		return tmp2 < tmp1;
 	default:
-		/* Ch 10..14: No action required, return success */
-		return 0;
+		return false;
 	}
+}
 
-	return ad9523_vco_out_map(indio_dev, ch, use_alt_clk_src);
+static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
+				     unsigned int ch, unsigned long freq)
+{
+	struct ad9523_state *st = iio_priv(indio_dev);
+
+	/* Ch 10..13: No action required, return success */
+	if (ch > 9)
+		return 0;
+
+	return ad9523_vco_out_map(indio_dev, ch,
+				  ad9523_use_alt_clk_src(st, ch, freq));
 }
 
 static int ad9523_store_eeprom(struct iio_dev *indio_dev)

-- 
2.56.0

