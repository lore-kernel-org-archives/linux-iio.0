Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060283;
	b=2+KHSqCSBHRx5z5ha8dUeU/3IBQQe3tUhSxRpPAUYygnHFWSSJYIE8fyfnmJ9onZHPAG
	 jjfeXOHTav2PJvSBJSv78twxG53crYV+oHBVzGe83XtdLIvNGM3/C6B0JuWeCs7jxJEaF
	 64N9NtwUar+dyC8U3cA0I8F7qPRmWDcH45tU3vg20xlDz9jiaoWkenZqkxB+7sK3oDure
	 EekU9AUh0k77VY5SKJG/QyiaHYFK2bOLHfhgFlm3Cc6fSXy6W6stB7bdLHoRw/PUnAIMm
	 i9GhMesVEwWHlFdzW5RE1ALrLtBZkBmBpk7IaqYk54UQyXgezEnl0kmqfK0RISTxyqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060283;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bxArrrXTm38Y74KV2iYVtSNveqBTp+ZW2GTJqICbtpA=;
	b=hPGMUr4sfNzXSURXu9/KIaZ5OCshceVL/rXg1wKrSBWLLLFn+z3xbgpNY/vOuiHTXhys
	 o1ZpQ7b16H5VtY1RNufDSEvvR50ZslDu/CFLN4ry8eteW8kxQopc0tVCLkJNhM5VQFpLY
	 C30LccB2K2Bu3x5gQElWqrE/wyKdF0emxBMurWRd6apTRiPJuGBc7uvjvIFqwPAvuP2bj
	 nHEWFY19OJmTLGxX88RX6vGS83EPSWCTMUu9a/uT7FOpLknOvYtNzvI8WjH1/p610bOWl
	 83GP4s29wifEkAbv94HAhdlm1m7R3QMTeXGaH4/x+tpyNjEFE79uPjDqIPQqNxztEpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q3JfFz6C;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LqZ0+lA1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45738606A32E;
	Mon, 30 Nov 2026 17:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45738606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Q3JfFz6C;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LqZ0+lA1
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjiQ41198399;
	Mon, 30 Nov 2026 12:37:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=bxArrrXTm38Y74KV2iYVtSNveqBTp+ZW2GTJqICbtpA=; b=Q3JfFz6
	CDg43EHGyxkqP5mV1jAllTKaALTheuzOUDOc9rVuGcKWheF8Egesmrv15RhpvCXp
	1H3E2ijLOGG6aQS43Pz9LL1/olt3uNrKD8pUU/MszLvPMPLgd0orhg12b0toyBA/
	qCunOnLV+OCe1eSe2R3CwkctJgwARV/7Z1dA38v0aZxfo92wv1kwj3pYU1MiYaek
	x+7xHELtnhGLg3X3A5Z56wuAzgVuPkcfPFfyGTUW2kC1C2tQDH8qqBvO8+/ZwS8h
	eCRMqgfNt2560mFmAuuPF0PQCOACXEERhDZ7ycu021qhLr0KmS9uYet5HG5TLGyg
	pYB5qpiAe0RcPxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=bxArr
	rXTm38Y74KV2iYVtSNveqBTp+ZW2GTJqICbtpA=; b=LqZ0+lA1Y0bP6iw/0Qtce
	ATfdlexJ6lwA8UHokIsmMB9ecTO85eQ/u8FooC6c4fgTxSvFhoWwS1HZAOOiUSaO
	hMy0dkN4WlKk1ruOXj1EshM4dz968cGS4wyKKNcHkC4FLa2hFwwlGRrkrzIPnqDR
	OHFVtuwTgS8o4va9LHKEVlsPUPV3G9rO/lx2THWjYit+4syBbBidYwMq1CS7sC9p
	dfu5OKQ/r9RudThYD3ZDasCr0hBFD/3bMMdKbQCnpoUOlpzjjqa4Gwhmyxk7eA+m
	p7VEhnNxcXAiDoNENwwfy/YQjAAXS7OOgz0qgfoedLUercxkq+88DTWutcHznCcc
	Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010049.outbound.protection.outlook.com [52.101.201.49])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8e5j7f9f-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:48 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sDi8hx3UaMZnnhm/O2rcw8QV0AlNpswm0F5kZVAM5UctWXUnzonW9Ts/LMzFNI4cEWu2BMOrwPGiY9uczC5xDlJuWzdewX1CIbTmg696TtrJiJjb4P6tX+ufzopkWIX+QzwJR7RshT2dzPA7K5k09fakCk5TKSxqOjSZufcea3obnZtmsuLRs2HeTPgOHCXXQrGCZ5OM9fZTpIRJ25Ek992Jfo4Pcp4VdyZ0ZsQGzVO85Z9FkAqd6EppxwurbLN3ihLpyIt7mtwCgWPVvcoT4zB21egXd89WDbIaKZIBKflkULErcNd6ZbOGSROLiogpYrGceA6MTGLUnf9GzwpFqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bxArrrXTm38Y74KV2iYVtSNveqBTp+ZW2GTJqICbtpA=;
 b=J/svkn9jr/JlJpdcISVtvoeHHDSAjLv8s7/3vCD8oC4d/+1206DYteB3tEWnTCiWZbWu1l56dljuZahRvwC7CnHyLhvnUncK9ALkQwk5Vc0deSZhYL08wUIhnsDWr1IwYV/CoyeEt5H9TE+Cya0JleauV6mc9PsyLdh3E8GUuZrxVRPBVrDLbDc+oQELcH1gNz9uiWgONPn0aNO+d1rqfWnRSmXfuNycfxeNi9HS21PbAdc0n6FCH+9YXpSKuRh+Jhtev+gPSgFfxCgmErEUNSSomzSqypOMuFlWo4lO9Lkyg1uXfOjgXWt/EA7OkPbb0RHONV/YmAN4yCIj39LZcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:37:44 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:44 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:06 +0000
Subject: [PATCH 08/16] iio: frequency: ad9523: rename the platform data to
 config
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-8-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=7918;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=K3HJ+Ch1bpPse12u+93H6PTQS4q97Gyj8babomAMuWE=;
 b=JeJILhdKUzqpBp07thJ3BPfBqL1dv0Obj4Ghp/cmQvyzJTrUBBiF9l6aInVlb0SXqG9kXLe31
 09nUtbxQx7TD43acf2M6YTw3IP9RrDo98ZggCsh+/Nw6VjG1tZKCOjm
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0037.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 02c84515-be05-4a3a-fc44-08df4f08a460
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 r0SQWzihui2/yllcdfY9gSzvcxuQwdh3C8rSwrNwj9E7oYORo0acQ41rEZb0cOtrTZJogGZ+AbqwQGKYVQ+DLqCVCAfvQed06tyLHYTX0e9pxx4fsdnF3uACTMXkDSFz7OmMBjT5IwiurimO7jKpSZrTjGljj19PHSlOIlNyROtnrcrRSjcoOwuGByNhqku4Ai1F24knixZe1Y3CZ3SNV4A8oEwklq/0jwwD8TubyIIKwokAPz/47w2DorWvdrk33FLh6SQtimczEGHmjmev88vd3kWOC6iFDLXj7Um2ODdzbZzFBFMnO6w6SzP+XgpYKe7nQlHvm5FTdBHljH/TmAMAVaVekT0q+AA1dmNZin715QAeaYu1q6xW7DYHpijbr/5Vnj2d9IbiW+SIzRpz9J5HTfDzkYQpG9oNKf69exvvfo8njuySTEqhRaPBwHesCcqvwi6Ky/f1dIp7V31hfOQuB1JjZo+C8tbe67QPQmRSH1x4bzm89opZ2oloZGcYDl0xVD84aubkVO33GJuDS+MhCGEzeXC2jvXBOzVmNvBuJm4yQb+OYoCFGDz1Ndtfx6w4WULVdPyT0UftnSOv2js5jEPf/QuOo5dAPAG0FpEvGl1s0bEVuD61xtsbSl/V1sQY8rVTkLF083TYae89/OfNYOwAczYbYwQt1lDAMPg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NHJrek9GY1Rkd2QyWVdPSThlUzQ5LzZITEpVc2l0RDJla0toa3pHaEswR0FV?=
 =?utf-8?B?QktpNmEwSmlRdjQvSzlqejkzSVJtMUZSWVRKcDFEdDVTSDVNbnZwMlo5Q2d5?=
 =?utf-8?B?UU9LWVd0TGhRNXA4dUxlZTYrM2V5UGVqQWNEaVhDcjZROXo5Um8vNVVUL0h6?=
 =?utf-8?B?SWZrSldTMktPK0hxdVpJWlBkOG4ycElLWTRjUjRsMXM0WEJyblRncEduYXJh?=
 =?utf-8?B?Wnlrc1hQdThTdEEreTBLMnhiK0ZLUitTT0pzV2JqU1hmb0dQM2lnQlJtVCsy?=
 =?utf-8?B?eXU4T1RKV0xVSzRHaTVKNGVBT2RLeTN1ZlovclF1Qnh4TUY5eE85SU9wRmF6?=
 =?utf-8?B?OHd0TEhBOGFpbC9ZdHNIOXU0SzQxaHI2RERXaFl1S0cwN0xIYlZiUllFeGRR?=
 =?utf-8?B?L0paa1B5c01Hc0l4MDVMb21WMGhocDhBK2RRR040ZGlCOURia2wzcC9VWHg1?=
 =?utf-8?B?QmE2MDB6ZzZiSThJYUhrS3hIVG9RUjRpRWpHaXd0RmJ0RzU4OHplQ1NxK2lJ?=
 =?utf-8?B?MzZEZm9Cc2JFZlZ4RWdzT0k4cnJ5eGdOeWdXRzYzclFrc05UYWdhcUVvNzBw?=
 =?utf-8?B?ZlNoOWZtU3R2MGFmUEgyMU5wYmswUm1kL2NQRjZtWjBxTFRYcVZZWGxKbzh2?=
 =?utf-8?B?dXB3eFZTclNLSXNJZWREQ3FGTmxDNmtsa0VJMUJxN1p6RGgrUE5XMUk0OHN0?=
 =?utf-8?B?UlgvUU9PUWozMkpnV2htWGV0VnhjeVo1WHZnRmRXSkgzZ2cvbjFTc2dIOGJW?=
 =?utf-8?B?dm8wUGw3WWF5dVNpTWNYaytHOXVSRFNHaXJWWUVOaWJGM3JLOUNKVVJHTlQ2?=
 =?utf-8?B?c2MwTmxFMVNDcjFQVGFReXRnbFFUUUovdUhBVk1xMXBNNGU2M2tVN2R0ejkr?=
 =?utf-8?B?bCsxMVg2WkUwczh2UVIvNGsxWCtqaWhjeE0rMmNHcngwSjdHV1R5R1FZamsz?=
 =?utf-8?B?aFh5UFF4QndVK3R1ckhMRDM2b2xJbkhCTThndDFPUEROS2RUR21pempnNHVn?=
 =?utf-8?B?bjZoUVp2N25MYVdHampkLzZGWU16dUY2Z2psak03ZWdqQ1VpMzRKSDBZWTdw?=
 =?utf-8?B?WGJGK2R2ZzQ1NHo5dlRZaHhPMmVsTDZ0RlNSMU1ERFFFLzFYN25WYnF6Rmov?=
 =?utf-8?B?Wnp4Mm5GMFp3UFQvRGJaM1F2cWZ1U2hDbmZGUnNqdnlqUmhrM2JMV0ZGVG9y?=
 =?utf-8?B?NXFrdkRPQ3pKZ0NJK2lkRnFOVzJnUkZrNjFkUThPd0ZEbi9WNXZKcGJMNURU?=
 =?utf-8?B?eG5RQ1dOWk5NY1ZwMW9ZVk9vWHlieFJFMDFKMUp6ZkFpbStCK0MxT1EwYzM0?=
 =?utf-8?B?ZytpVTFPSHJnOS9wcFl5VEV3NFVER21mVEE0ZUR3R3ZaaDNwdmt5UFo3bkxr?=
 =?utf-8?B?eWZ0OEdaYVpvNk5oeE9iV3FETytjamxXZlpKL1h3RDVEby9PODRpMjBkMG5G?=
 =?utf-8?B?M25ETjRuaDFjQ2JLYlNtazFlYmxPL3kvSmxQU2VESjhRWCt5S3JmOXFNd3I3?=
 =?utf-8?B?anpSYUszajN3RWxRM0pONnFhMDEvZDgvbGdZeVhlNDV5MUlVemlmRk9sbUlU?=
 =?utf-8?B?OW1FdHZLZ0tnb0oyZ3JOQUpMN3ZMZGoxdUlFY056NVpBTGtSMmZ4R21IOUt1?=
 =?utf-8?B?VjVjOVc4MUhqeXMrZmlETFZGZFF5SUttTDc3VzdRSlY5UHJ0bHVuc3NLT0RS?=
 =?utf-8?B?NTlhL3hQQ0VSVWl4aFovNSt0OWZSQjhRbzRUZlRmcG9lalFiQUR0WDJmQ1FZ?=
 =?utf-8?B?VnpPblJzVDRIWXNzK1M2TDlCZVAzWTUvNWI5QVhOSkZjSVlCQWc1RDdBU0Jw?=
 =?utf-8?B?ODZJa2lrblJyYnB5ZDcrbDd2KzFWeFRXYTRWcHJXS0wrdVNEUjMyNDN2Mm5U?=
 =?utf-8?B?UFFuQlZDUFdYdXpuNmx6Vmt5UTRVd3hyQy9XQzVuRjV6U29iT3hKR05HUGdp?=
 =?utf-8?B?a0Z4NnZBUG5IUHgwTThkSExpTGovQjBkQXY3NHdxOSszbzdVVkFiNHQ1TldM?=
 =?utf-8?B?WmxlYTJhVWNtRXpUcElmQmRPNVExOTJSb0ZrdzF6RkpVMDREVk9LRUZWTk55?=
 =?utf-8?B?QUxIOGxzenRaY2cwaXlaRi9yNzFueTRJNTlidUxudGNQMm1rN3FxalBRRHV1?=
 =?utf-8?B?RFNyN3hwUUl2RWova0RKUmpPWkZZc3RwbU8rVE5XQ0NzQ2M5MlRqQmRYc2FD?=
 =?utf-8?B?MlczK0dRMVdSa01NcDhBT3R0K2pPQ2xjU25wRmxocDVjS2E1dmRFMmlsUVYv?=
 =?utf-8?B?aDFCQTFCYTYvYUVZSU5aZ3JqRHZFRXd0UzBjUHkvTmxBZFF3SWtXSXBPZEt1?=
 =?utf-8?B?bG9zbjZ2bU04V3JpUXFkTlhIOXF1T0k2bGVFNEFWZHpvL2tRYkowUT09?=
X-Exchange-RoutingPolicyChecked:
	ChXhIC1Ovdre1aUK2YpJ1CV1UGEZQVHKNXNDPYmomZMvNBIaCdG1F3aUNQeCzDVYomOkh2DqUe7WuXvmgvWSjcUMq1hcAhB4slAVRW3NZDBDcddp53tSFVpZhJUvXyiRj2WgwDVe9OJAYnADi18qe1F6qEDRvAx8A+H9YRFJZnGroXoDFPC4+P0SuzRtqIolO1GQKowfMynwOno6BNWA+A0VLLp3gC5t81+iajOpF6VFxeWMADXn+B2BduMpbsoln+7toughMmzuCaOesi1tHdpYKpAXfnT5FO9CvMFrvBORFIiEK/43jUReWD/mUC7fv0Cj/9MprUmHmwQB/9/ijg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02c84515-be05-4a3a-fc44-08df4f08a460
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:44.7453
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: erhdDT+2bR28uCDziSf0sV+YjetoY7wTLHLks32Fn/hW/n4J8vbUR/0XMXuM+qi7xwz7pMPQ/oR5qZFeIIwS0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Authority-Analysis: v=2.4 cv=BN4mP1QG c=1 sm=1 tr=0 ts=6b0db46c cx=c_pps
 a=Gv32SYzo0qTo49aZOIuVGw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=xbq3b9bRePM9-L78WXwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX9/cUrX+02lIk
 C4EXpibma4GquowEXiWa9HWLhkCbLGqcMye4sDTOv2frgmdzylFgFJJWVPAAX8NVH9AGy6MTnhE
 q5hB7IYJx0IuaVjTBxNsYezJsPObrrRNErNwIovbfnx9uClexLET
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX9TvL9JpJcdJW
 s04rPbUf0SCAzM+30WX0OrxHW8Zt0kIFuPcnlQt0cd5iH6vt5RUZuWVKXPzAGR3hJTUukXa1UV0
 Nn8kxyjyO2YSatPtQqHpCkyszJ4ju6xmDru4q3P+o/VTzv2VPQfgsVdO7YqtiUZuIjJw4D3nEcf
 RgUqZh/oD69Jia2o/CzbkT3mQzoKk6BH/HuurRyrzcrgtOhR77vkVoaGH/ThzL38ZzrLnAySxGZ
 RyD6PlU0ZSWAR68JKdsTV2EpeOMTIreNYY8PTzTP9lA4czrKH8Tv5xpcujkWmPkBQXu6sSdwJyH
 1kPNjuKil4IKAzqSxKSYXf8JKJ3pHYymAbEbi5GTqJqByH4jbAcKEDjt1IMTzGZW11coZWuK/I2
 dfrEbAz6H5MXXZG5tLd5myX4rbb3KFiYo67CwQoxGTlMduF1GIn1GFacmE+e0mAEm1uaATUXqTX
 V4bKo5O/M/MnHJRwA7Q==
X-Proofpoint-GUID: JtGLtSLX6Y3SVfMfPGRNVJHKEc-qQX6A
X-Proofpoint-ORIG-GUID: JtGLtSLX6Y3SVfMfPGRNVJHKEc-qQX6A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

The platform data structure is going to be filled from firmware
properties, so it is not platform data anymore. Rename struct
ad9523_platform_data to struct ad9523_config, and pdata to cfg.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 76 +++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 4fca7e36072c..c3d3209b5ce4 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -238,7 +238,7 @@
 #define AD9523_NUM_CHAN					14
 
 /* Helpers to avoid excess line breaks */
-#define AD_IFE(_pde, _a, _b) ((pdata->_pde) ? _a : _b)
+#define AD_IFE(_pde, _a, _b) ((cfg->_pde) ? _a : _b)
 #define AD_IF(_pde, _a) AD_IFE(_pde, _a, 0)
 
 enum outp_drv_mode {
@@ -336,7 +336,7 @@ enum cpole1_capacitor {
 };
 
 /**
- * struct ad9523_platform_data - platform specific information
+ * struct ad9523_config - device configuration
  *
  * @vcxo_freq: External VCXO frequency in Hz
  * @refa_diff_rcv_en: REFA differential/single-ended input selection.
@@ -372,7 +372,7 @@ enum cpole1_capacitor {
  * @name: Optional alternative iio device name.
  */
 
-struct ad9523_platform_data {
+struct ad9523_config {
 	unsigned long vcxo_freq;
 
 	/* Differential/ Single-Ended Input Configuration */
@@ -446,7 +446,7 @@ enum {
 
 struct ad9523_state {
 	struct spi_device		*spi;
-	struct ad9523_platform_data	*pdata;
+	struct ad9523_config		*cfg;
 	struct iio_chan_spec		ad9523_channels[AD9523_NUM_CHAN];
 	struct gpio_desc		*pwrdown_gpio;
 	struct gpio_desc		*reset_gpio;
@@ -934,7 +934,7 @@ static const struct iio_info ad9523_info = {
 static int ad9523_setup(struct iio_dev *indio_dev)
 {
 	struct ad9523_state *st = iio_priv(indio_dev);
-	struct ad9523_platform_data *pdata = st->pdata;
+	struct ad9523_config *cfg = st->cfg;
 	struct ad9523_channel_spec *chan;
 	unsigned long active_mask = 0;
 	int ret, i;
@@ -959,22 +959,22 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 	 * PLL1 Setup
 	 */
 	ret = ad9523_write(indio_dev, AD9523_PLL1_REF_A_DIVIDER,
-		pdata->refa_r_div);
+		cfg->refa_r_div);
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_REF_B_DIVIDER,
-		pdata->refb_r_div);
+		cfg->refb_r_div);
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_FEEDBACK_DIVIDER,
-		pdata->pll1_feedback_div);
+		cfg->pll1_feedback_div);
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_CHARGE_PUMP_CTRL,
-		AD9523_PLL1_CHARGE_PUMP_CURRENT_nA(pdata->pll1_charge_pump_current_nA) |
+		AD9523_PLL1_CHARGE_PUMP_CURRENT_nA(cfg->pll1_charge_pump_current_nA) |
 		AD9523_PLL1_CHARGE_PUMP_MODE_NORMAL |
 		AD9523_PLL1_BACKLASH_PW_MIN);
 	if (ret < 0)
@@ -1005,12 +1005,12 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_MISC_CTRL,
 		AD9523_PLL1_REFB_INDEP_DIV_CTRL_EN |
-		AD9523_PLL1_REF_MODE(pdata->ref_mode));
+		AD9523_PLL1_REF_MODE(cfg->ref_mode));
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_LOOP_FILTER_CTRL,
-		AD9523_PLL1_LOOP_FILTER_RZERO(pdata->pll1_loop_filter_rzero));
+		AD9523_PLL1_LOOP_FILTER_RZERO(cfg->pll1_loop_filter_rzero));
 	if (ret < 0)
 		return ret;
 	/*
@@ -1018,13 +1018,13 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 	 */
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_CHARGE_PUMP,
-		AD9523_PLL2_CHARGE_PUMP_CURRENT_nA(pdata->pll2_charge_pump_current_nA));
+		AD9523_PLL2_CHARGE_PUMP_CURRENT_nA(cfg->pll2_charge_pump_current_nA));
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_FEEDBACK_DIVIDER_AB,
-		AD9523_PLL2_FB_NDIV_A_CNT(pdata->pll2_ndiv_a_cnt) |
-		AD9523_PLL2_FB_NDIV_B_CNT(pdata->pll2_ndiv_b_cnt));
+		AD9523_PLL2_FB_NDIV_A_CNT(cfg->pll2_ndiv_a_cnt) |
+		AD9523_PLL2_FB_NDIV_B_CNT(cfg->pll2_ndiv_b_cnt));
 	if (ret < 0)
 		return ret;
 
@@ -1035,11 +1035,11 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 	if (ret < 0)
 		return ret;
 
-	st->vco_freq = div_u64((unsigned long long)pdata->vcxo_freq *
-			       (pdata->pll2_freq_doubler_en ? 2 : 1) *
-			       AD9523_PLL2_FB_NDIV(pdata->pll2_ndiv_a_cnt,
-						   pdata->pll2_ndiv_b_cnt),
-			       pdata->pll2_r2_div);
+	st->vco_freq = div_u64((unsigned long long)cfg->vcxo_freq *
+			       (cfg->pll2_freq_doubler_en ? 2 : 1) *
+			       AD9523_PLL2_FB_NDIV(cfg->pll2_ndiv_a_cnt,
+						   cfg->pll2_ndiv_b_cnt),
+			       cfg->pll2_r2_div);
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_VCO_CTRL,
 		AD9523_PLL2_VCO_CALIBRATE);
@@ -1047,8 +1047,8 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_VCO_DIVIDER,
-		AD9523_PLL2_VCO_DIV_M1(pdata->pll2_vco_div_m1) |
-		AD9523_PLL2_VCO_DIV_M2(pdata->pll2_vco_div_m2) |
+		AD9523_PLL2_VCO_DIV_M1(cfg->pll2_vco_div_m1) |
+		AD9523_PLL2_VCO_DIV_M2(cfg->pll2_vco_div_m2) |
 		AD_IFE(pll2_vco_div_m1, 0,
 		       AD9523_PLL2_VCO_DIV_M1_PWR_DOWN_EN) |
 		AD_IFE(pll2_vco_div_m2, 0,
@@ -1056,32 +1056,32 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 	if (ret < 0)
 		return ret;
 
-	if (pdata->pll2_vco_div_m1)
+	if (cfg->pll2_vco_div_m1)
 		st->vco_out_freq[AD9523_VCO1] =
-			st->vco_freq / pdata->pll2_vco_div_m1;
+			st->vco_freq / cfg->pll2_vco_div_m1;
 
-	if (pdata->pll2_vco_div_m2)
+	if (cfg->pll2_vco_div_m2)
 		st->vco_out_freq[AD9523_VCO2] =
-			st->vco_freq / pdata->pll2_vco_div_m2;
+			st->vco_freq / cfg->pll2_vco_div_m2;
 
-	st->vco_out_freq[AD9523_VCXO] = pdata->vcxo_freq;
+	st->vco_out_freq[AD9523_VCXO] = cfg->vcxo_freq;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_R2_DIVIDER,
-		AD9523_PLL2_R2_DIVIDER_VAL(pdata->pll2_r2_div));
+		AD9523_PLL2_R2_DIVIDER_VAL(cfg->pll2_r2_div));
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL2_LOOP_FILTER_CTRL,
-		AD9523_PLL2_LOOP_FILTER_CPOLE1(pdata->cpole1) |
-		AD9523_PLL2_LOOP_FILTER_RZERO(pdata->rzero) |
-		AD9523_PLL2_LOOP_FILTER_RPOLE2(pdata->rpole2) |
+		AD9523_PLL2_LOOP_FILTER_CPOLE1(cfg->cpole1) |
+		AD9523_PLL2_LOOP_FILTER_RZERO(cfg->rzero) |
+		AD9523_PLL2_LOOP_FILTER_RPOLE2(cfg->rpole2) |
 		AD_IF(rzero_bypass_en,
 		      AD9523_PLL2_LOOP_FILTER_RZERO_BYPASS_EN));
 	if (ret < 0)
 		return ret;
 
-	for (i = 0; i < pdata->num_channels; i++) {
-		chan = &pdata->channels[i];
+	for (i = 0; i < cfg->num_channels; i++) {
+		chan = &cfg->channels[i];
 		if (chan->channel_num < AD9523_NUM_CHAN) {
 			__set_bit(chan->channel_num, &active_mask);
 			ret = ad9523_write(indio_dev,
@@ -1146,13 +1146,13 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 static int ad9523_probe(struct spi_device *spi)
 {
 	struct device *dev = &spi->dev;
-	struct ad9523_platform_data *pdata;
+	struct ad9523_config *cfg;
 	struct iio_dev *indio_dev;
 	struct ad9523_state *st;
 	int ret;
 
-	pdata = dev_get_platdata(dev);
-	if (!pdata)
+	cfg = dev_get_platdata(dev);
+	if (!cfg)
 		return dev_err_probe(dev, -EINVAL, "no platform data?\n");
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
@@ -1188,14 +1188,14 @@ static int ad9523_probe(struct spi_device *spi)
 		return PTR_ERR(st->sync_gpio);
 
 	st->spi = spi;
-	st->pdata = pdata;
+	st->cfg = cfg;
 
-	indio_dev->name = (pdata->name[0] != 0) ? pdata->name :
+	indio_dev->name = (cfg->name[0] != 0) ? cfg->name :
 			  spi_get_device_id(spi)->name;
 	indio_dev->info = &ad9523_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->ad9523_channels;
-	indio_dev->num_channels = pdata->num_channels;
+	indio_dev->num_channels = cfg->num_channels;
 
 	ret = ad9523_setup(indio_dev);
 	if (ret < 0)

-- 
2.56.0

