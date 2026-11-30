Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060258;
	b=fdhcQCBJ/eOrE5iLUxGe6TCRtC76HiK7HX3ksOqo39cnQusvLiwsoLuiEAiIQFe0wHjc
	 gEPCoXZ7pXsBu20Ax+44Abic19pX6aBJrgfRTCm7QNn46Ht97Mj48cnLfKDA96DdJDez9
	 7BTSNsTSbjq5nlFftg5i6+B7YJVzfsresACCpsbmQPupSUcw1Z438znuNkQBpgT6u/NI9
	 vt9pCGVGEB8lwSBvLok84E0JMaXQhSRmVt1WwvbNt9ePapdPVwPWnPtd/ouAkH0vl0Ybl
	 9EnetJ+n4jiE+0w748FgXzQgOsYIhX5J3mM+LbyipzDv5+TGWwluH9/Ugtt9D5zR0mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060258;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t/oYt1gkNo7f5MKVNOnbliOdfx4VmqedwYp3rqrL1c8=;
	b=Kl11NlX7l1t/THarkoRD/9VPn1WikLzARqn6hZ1f4sEBRHAYjDjHGkOCVAnUd2SPOJU8
	 rJ0l2V3rZuYXmdvC6//9G2kzjVdneqJRhwxTw/YeaWAruc0/mlVQAYLMIqnTfL3WpBqu5
	 KNBm3ZSQ3PZX4xnw+OeJFGX5KzVxXbkab+HAAQudKzf9LFxnY6mTmNytdGC4ei+Nfv6V+
	 LxnRumMUBK8ooVBVkczC/K5kZnpP/v/wWTtTdHfKfkIbs+uQYK+EkqZUxqTiTsFMt+SGc
	 Lwkz1YZHLu3wCgR54qPHqSE8YqJdL0z9pWOfIFT9jME5WnzVmTuLgVzTWIBON7Lqq9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BQBfRc0z;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OhiXrPn+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDB8606A32C;
	Mon, 30 Nov 2026 17:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDB8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BQBfRc0z;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=OhiXrPn+
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFj5AF2967548;
	Mon, 30 Nov 2026 12:37:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=t/oYt1gkNo7f5MKV
	NOnbliOdfx4VmqedwYp3rqrL1c8=; b=BQBfRc0zo8u1hjpBIZk53yNTzQgewPcM
	0AmU+vXEQQw9MsSIQM3Su/rnWcaObbmwEA7X8MlbTyLN/Cy821oy1fdcm10PwQHL
	YL8t4ySytXvi6PFswP+08KxInQUvmdBSND0HdtvTwJPHMUMtkMahwMIG91d5agEm
	3T9KSAzh8JVJ5uTzkloXYRQ+RpR+iSgNtvduAhPwZwmy6uoi28Gth4TzwCw+o0xW
	xoldALmgKKUzONimm/zetdtgpDRDcIfKIC1nGvXt3u43F/RWU4Af7l0ZUI2xCDxD
	YgmUyDNeaeYsFf5JFqcWttEma/YyOXYbHTIko2faVaQPaou+5CDlTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=t/oYt1gkNo7f5MKVNOnbliOdfx4
	VmqedwYp3rqrL1c8=; b=OhiXrPn+XL/8lIAgtPe1s0PuCIFRkGQA9do3Q7eTnIG
	S/IugdvrgmoCoj8GB+jiqqdN922P8eAd62H7+ckhlu7neTDPTXEP2A1vlLSfdFte
	qGJW1iGfKopWOFF0c6IIqwwn1f/KUt1yj+d1qL0RkDauoT2lPoE2h4LdNHVO+Yv3
	BzPgVfh7JDVGyuPIovubAqUTk4wXZ15MwgkEUHX5/qYPAiDhqD999yZf4H6Nmelk
	rNdSZGQRvowbloAYINjRd+VCvSmlhtscG3/AiTvKuqZ4nXXWMxJw/KZqM+ChOQFJ
	f2PPVfnslwZGG6LwYunwsxmDuVKsAf5qRlturLyvMlA==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011003.outbound.protection.outlook.com [52.101.52.3])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j8hvm5fhe-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:12 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V6MHwDQl2ByJWF0DD5MOFzaFRl6qzqFbi4AhnWeoPTRxlW91DhTxQwrbQ65FP/Tn9R96Dm6+44and1Ec5O/RXLwSvsVdi7eosky8idfVHiUDfVYh1Tt9QoRxWi6fReK+wQE3GUsMMPNSxKIHvKpGtBnezlliCSNRaUDTb/d43gkxyQk7tKCEl+E5lNrk60087+Wsc4Lbnwm6m026/v1M/Tyh6HIpHVMGmWTX0wALsd3iJDToWZFAAoZQ6IR+JbJysaYTL7pV59NBi36XVLbdMU97rbg84fgOBlysLSlSxgERnVZpWoiVF4KuvaJHqo/MfiFUDMaEPEFJWqOwTs/baQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t/oYt1gkNo7f5MKVNOnbliOdfx4VmqedwYp3rqrL1c8=;
 b=rvLqYeN2FhFSgV2KwX/NhqWSj9KyLRVzbb4/3qh6STVB/rn+vh4EAdXcGCdaLSyR5XHDeeoLCPDABO0DNSEfoHRSgt6O9E2C5rKuuKE8Fsa01lVV/FYHBLgg+pOiGr/eLO0nFOkeskQnt1enwL2CUcGyV7VXpLw4PZDgkAWGCZF+VqZOIpzS3WXz8ngqDe+77JRoYsG8JsA31rwxrR569+UDwzCSIhxPb1tj7+HUoGsytRVRPgAPnkOsdo90jfCfRJ1/oPyzPFFXBIUuQSnuJwTjT5wNJ4bDDi31zwFyaHM1xuWWfpX4MgPws+PQxzql+3L2DJMN0xIXdBKl3lKnYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:09 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:08 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH 00/16] iio: frequency: ad9523: add firmware support
Date: Mon, 30 Nov 2026 17:36:58 +0000
Message-Id: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBBA0V+RWZvE1CP4FbGgBmOBtF6J9N8Vy
 7O49wbLRthCGdxg+BAry+xBYQB6bOaBUTpvUJHKiEihyIJNV6Qqxv7EmJjyIkqTNiPwzWq4l+v
 7VfVvu7cT6+2dgHMP7MS5IXEAAAA=
X-Change-ID: 20261112-iio-ad9523-fw-31e189054b61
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=3254;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=7jZYmftUXI/z0tvqUjn4/Try45c1uhtY2h1M5xbwUZU=;
 b=JTVsWFwB8m4Zw24BeDKYA4Ik/B5j5/LtgbVNbweneVhpkR21GqaLMHCoBZrbZrlg8c49+CQsv
 +BEqEHXM68VD33fcoG9CSK5GHs02Y1R49ntcxxqzBsoADsAHicUP1kW
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0137.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:51::21) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ee8ccfae-fc55-4665-66a2-08df4f088e97
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|5023799004|261009221227099003|261009223027099003|18002099003|6133799003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 0WlHwCMFquOjXMnmYlRzljNws2zQM6P/RiI9KABTRlOhPUolV3Dw5Fu0Wq/pCSF14E+taoOteIpuv+hICVBZjfE+xfBQmKVUdv6gIBEmHtbo/y6F7Jf2q7uqqCMR/X337/12N2H4oC/QaOZgW25bTWgLIMKoL6718vdnr0Yss0tQYiBuXBw1QkXE23rxVTNV8TeU87rZjUiWEyU1aHp3jSxBS5u2pGRk1QMDRBAWmhyBungZPOM9B6HngqsbNSIkHI/+ZN77kUxXuXPUqEMfjpX+fGGj2uC7FWkfyMaaY+LseIsJjz1LMuRSfSYNS4GYYVvbMWBcoXxidH8k+91J/2A+c43xvsGbFZhup8vFjrHLD9D0zCukEOBGh6fBztGVfT40FuzqQVX3BvOnmNmm/h5rZgKgb812t/tcs61Kj0+bctdULaZu91XK765NsR5i9jN3jBOXW/FSbQDiz8ByWqv2iYwVBPOJKV3dO1nZzP7nDfIpK5BC7xBDPgRSzrnuiDYaqlJItiP0huKzP3cTD1iscLAD4PdR+EExPiimrgGTtWMlu7qs0GPi2zNzH8QGzd5AhqlGqlcgAMkaU4K+fW948voUYl8k1Hjm2Dp3yLcWHeXNQvxkzp8AX6cR2BafbarznwAe5NtH5KPOizDthGL9KExMEa86P96F7KYy+PY=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(261009221227099003)(261009223027099003)(18002099003)(6133799003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?V0J5ak9mSVZUeTBoMjlNV2NJNGc3U1E2eDFwbmZCak1EdWR4bmp1VXpKcFJl?=
 =?utf-8?B?c0V2ZTFoMGlRcWp5Z0ZqWjdFNVM0djdyQkkxdDUvN0lMUURwTlhvUjlvTUdz?=
 =?utf-8?B?eWwraWRSUXB4WW5wN2htYXpOUmZWVVA4MlUrUXBSUys3akpqd1VsUXBqMmxV?=
 =?utf-8?B?T3dJMkc4Z2hNZEREZ3E2LzFQNm9oUzBqb29JMkdtYlJkUWp2U3AxUFdVZkVw?=
 =?utf-8?B?NTgyQVpHelRWaU1aS2hFNVdOOEdJQnNvM2ZYNkkwOWZwdWtmT1NwZjdhbzY5?=
 =?utf-8?B?OGdnUC8xRzdPQzVOWDlscy83Q0Q3WWR0VzFQUzV0ckdzTXh1dnMyYTRYbFFF?=
 =?utf-8?B?TGVaQkNNbUF4RXZuSUFQWVFaWjlKeVRmWS9FVUgvcVhFOWlydUJvMEc1VXV4?=
 =?utf-8?B?eVplOHdpUDVGMEVndE1IKzVXdysvWFFnbDlqeUVpNThLN2FzV0E4UUw5WFNu?=
 =?utf-8?B?K0ZvTEhoREo3MXdoVXZSUFRWaUp4NDUxdzVDL2g4T3luNi9TZ0dpOC8wYzBE?=
 =?utf-8?B?MlBlWm5JUDArOXFPUTU5UTVSL2FWM3pkVEhnRmlkVXFhNEhyci9vSm9UZUk2?=
 =?utf-8?B?OTN1ajVDZ2ExSzV2QzlFeTRyRWZ5M1pReUI4MWF5VHpwc2pXS3lGMmg5TEFD?=
 =?utf-8?B?NGpWSmVwUjBpU1VwWUYwcHhxbVpSM2FSWGltWXZoeWk1ZlExNE9ObGpna0FG?=
 =?utf-8?B?VTJtbmpCMGxlZDdjRHFocFovMDBEdmgyaWxuSXU4UENoZm9sWk80cEhVaVVz?=
 =?utf-8?B?RW9tNXVoNzZwK3ZLcUNYbnV6a3lmelZIc1hyemI3VEZ2S2JaU2dIMzlFeGM4?=
 =?utf-8?B?VzlLRm5Ea3o3ZEJkWWtHN1k1V3kzSkxQZENCdDkxMFZkTWtNZ2VrNG9EL0Rm?=
 =?utf-8?B?RythbzBHZ3AvNnZ0S3MweXJ6eVY4SC9jZHNjbWx0cStWNklrNk45WFRhUERi?=
 =?utf-8?B?OWZIQ1RybGowc3l0YUcvN2VpM2NQQnk3ekU4M2ZoZnNKRXpYeWJaSGRhSHY1?=
 =?utf-8?B?TkVmRmZ2ekxlUU1qRFhaQzRORVIwdXZOV2JwemgxanRDZHBLTXNGMXJ5djh5?=
 =?utf-8?B?THdLY21pUER1bTFhRVg1eFFKcVovNXozbTk3eU4vdEoxL0J1OUJ3NlRQS2Vw?=
 =?utf-8?B?cWNsejFSbGZzaGFQb1ErZ2ZlcVJJdjBvUTQzUm9ZaTV4UHlXRDFGTS94TTI4?=
 =?utf-8?B?ZDlhY0ZVWVhOOUtNWXdZcDZYa2VqUURTNnlNQ1FGWWF4WHEvenRsakVjaWJM?=
 =?utf-8?B?eit4SUpmRkxwbkFWZU0xVThYQ2djRFBXZjA0VkM1RGZTbit5RERhZzlRY294?=
 =?utf-8?B?K1FCSXJrdFQ4ajNhcWsvSkp1YlY3TW45QStsTmttUU5MZXVmcXNGdVRxU1lC?=
 =?utf-8?B?K3FaM1owUCt5aUMramljaUpLdk1DOW02WmZoemRuTlBRck9ob1YyVFlxUUpN?=
 =?utf-8?B?K3NFTnluNHVuRDhWYzZlSnBYb3ZqNlQ3Tk9RT3R2Z0JYa09HMUVWN3NLL3NQ?=
 =?utf-8?B?U0FYeW5SNWdURWsxRjJyN0Z3NmNVdmhxZ3hVM0J2Vm5sdXJBN2s3Mi9KYWgw?=
 =?utf-8?B?SE1rRDRRMy9PVnhDYnJzbXZOT1NIZU1sbWkwTk5pNnEwekt4RGxFOFNJRTdq?=
 =?utf-8?B?dUFiM0xnNDdZN0R4S1g3MjI3S3V1dkV3bW5ZRklUVVBYR3dFUWFYb0k2ejBp?=
 =?utf-8?B?dG1mWjh5RzZGUEMveTA0ZXRDeHdCTlEyVEJIbzI3SnN5QjhvYW9UK2tmVHp1?=
 =?utf-8?B?NjhGT1l0Z2RmaHNCMUpqYVpDd1lWaHkxM1dKVDF2SkJEdGxINUNYdUt1a1dp?=
 =?utf-8?B?ZjJKRU5xOTFFQVZPMEF0RTFrTEl2d1o4WVRjT0FOOERVQitQSUVIdXQwb2JH?=
 =?utf-8?B?YnYxc05JaG1RQVdtd3U0VkpTd0VlUVdNY2lLNGJ3ZHJiRWxiVG1Ga0lzTjk1?=
 =?utf-8?B?OERGOW5SS2M2ZFNRZmphRk9vbHFGYUw3UmhHMVc0cHlRenpMRTVCT2wzTUg0?=
 =?utf-8?B?UTVieTNOTDdmVmNJcWdmaDY2VHlkQkhadXMxdk81RmgydG5lYnFQRjRienV0?=
 =?utf-8?B?MWdZNWpNWFRzb25WRVJvZlN0d3cwcnRJcG1yYXBDRm82WTlJN1diSU4vMHJZ?=
 =?utf-8?B?cG9MR1psN3hVWU1sVk0zZFM2eWlab0tQbnJyRm1UYVhENVZnRW1vNlU2TjRR?=
 =?utf-8?B?SXZMT2dVQVFOTnhHMithazdHRUVlTjh4bXNIYlAwVVk4OG9vWnYzOTU2N3pL?=
 =?utf-8?B?Z0tuRGdUcGZZVmtaRWJ1YVpqWTA3Y1NQclYvTWlKSTB2cmJiVTl6ZXlCclJh?=
 =?utf-8?B?eVlCdWZkQjRqOFR6M0psd0VFYXNVcXp1dnp6OVJpdkpKSytrNWFPdz09?=
X-Exchange-RoutingPolicyChecked:
	LXVhAVUmBmWl7nLtOufhIkT0QUiKVx8KnMduWQB26iI3pToBjjiG5rHlJVF89MYsRtUdAihK0r8AAsdas34QBwTdezDOJP/lQ6jlTbGWahmb/6lwcDqQVG0e43At8oWHSETEDwL185gLt4IdB9wAPXHyOEkLcVNJdN1mgGIgDLAXFA7VsLC4exnuuFJnms6ygvyKHidr6t1Tz+xAL49xF8mIHD7iAMacPWOozwmvBNI9gB4VCMJntB+K+2/QkKDa1kmzeCWOgq2/SwU0mxaWIUAKMWfBd8M/pCWAWNBW6S5IlDczk2cR9rxIrpwW4Ee+vkp9pv5UserLOfUI/rdpIA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee8ccfae-fc55-4665-66a2-08df4f088e97
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:08.3361
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AtZCfecebETXR8J/13Ot82MpH1ybZjbP5Ev6hY7L0lsGijneN+Q8u1J7Bpgc/Q+xHA/TIHkzMvoto54/btuUCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Authority-Analysis: v=2.4 cv=eLGGH3p1 c=1 sm=1 tr=0 ts=6b0db448 cx=c_pps
 a=n2iMVF0J/Egc90AivcUAPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=r0_uW1kjwr5LDRDd8OYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX8IZUsFpQY0c0
 V3I5ti5cUZMx9k8wZoNbVLxHjLoZy5iBk9SuvbB+zO+0LmRWfp3WXJL4mglAdfXaUl+InLfHVVf
 sibvSsUsf94SU7EX5R0Du5roYov2U6iEeTqrEuH4HTJUSnZ03FFf
X-Proofpoint-GUID: 1eNxE3aF9lZmsbyIliOxVqOaiAEyULkH
X-Proofpoint-ORIG-GUID: 1eNxE3aF9lZmsbyIliOxVqOaiAEyULkH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0wm4eCRCQgbe
 yLeyRCIH8RNeGVKr3eA3adlWuxmbq/9kAXQFcxGsZi4FCDSAfsNJzIAZPNJnVmD0+5YgU+5tHi6
 LDANAnebzaYpWM2bxqFFGhRzGUh78LYY9niuNOc/sdhfD8KJy2HnsGvzUaVTlk+0AKbl1nuZemv
 foXX7Lg1YamE2h6M5LmGU8zwBt/z1lxgtGgmtUahkY9mRPK5U2RE7oxvV0WbcEypBtNx2RJwyeX
 WjbFF/gIhkjeGAL1/v1kzEGizcn8gCGECms4aH71C0QrNbFtpCVBr8KEhvqsHqICn30oq6V33+r
 NOYtdJD9ig9ACBzmnxjZ623aVqGQiePbrLntR+Izz0XLcQ8cPOM1rGN3detDM3N8D12eaCLW3ZX
 /wNvTcu6HbX1xQR9BD7ls8AzyubYIr76+jzUkNNA07xr189jiqBv4n55NEaP0wzfchpjSDGTwS+
 dcLZSf8avZbo9As8k+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

The ad9523 driver can only be configured through platform data, and
nothing in tree provides it, so the driver can't really be used. This
series adds a binding and firmware support, and drops the platform data
header.

The first patches fix issues found along the way: an out of bounds
access of vco_out_map[] for channels 10 to 13, channels 4 to 9 being
switched to a powered down M2 divider, and a wrong choice between the
M1 and M2 dividers when setting their frequency.

Then:
- The GPIOs are handled with their real (active low) polarity.
- Following what was done for other drivers, the platform data is first
  moved into the driver and renamed to config. Options with no use are
  then dropped before the firmware conversion: PLL1 is always bypassed,
  as downstream users only run the device in single loop mode, and
  some unused channel options go away. Channel names are exposed
  through labels instead of extend_name.
- The binding and the firmware support. The PLL2 dividers are computed
  from the M1 output frequency, with the reference divider and doubler
  given in firmware since they depend on the loop filter design, as
  done for other PLLs.
- The dividers are synced at the end of probe, as the datasheet
  recommends after the VCO calibration.
- Finally, the device can act as a clock provider. In that case the
  outputs are only controlled through the clock framework, like other
  IIO frequency drivers do.

An LLM was used to help me put this series together. Also to mention
that this is just build tested! Given that I'm fairly sure this won't
land on v1, I chose to send it untested while trying to get my hands to
real HW.

---
Nuno Sá (16):
      iio: frequency: ad9523: fix out of bounds access of vco_out_map
      iio: frequency: ad9523: don't select a powered down M2 divider
      iio: frequency: ad9523: fix the M2 divider selection
      iio: frequency: ad9523: fix GPIO polarity handling
      iio: frequency: ad9523: factor out the channel divider calculation
      MAINTAINERS: add an entry for the AD9523 driver
      iio: frequency: ad9523: move the platform data into the driver
      iio: frequency: ad9523: rename the platform data to config
      iio: frequency: ad9523: always bypass PLL1
      iio: frequency: ad9523: drop unused channel options
      iio: frequency: ad9523: use read_label() for channel names
      dt-bindings: iio: frequency: Add AD9523-1
      iio: frequency: ad9523: add firmware support and drop platform data
      iio: frequency: ad9523: sync the dividers at the end of probe
      iio: frequency: ad9523: split the clock source selection
      iio: frequency: ad9523: add clock provider support

 .../bindings/iio/frequency/adi,ad9523-1.yaml       | 289 ++++++++
 MAINTAINERS                                        |  10 +
 drivers/iio/frequency/Kconfig                      |   2 +-
 drivers/iio/frequency/ad9523.c                     | 802 ++++++++++++++++++---
 include/linux/iio/frequency/ad9523.h               | 194 -----
 5 files changed, 985 insertions(+), 312 deletions(-)
---
base-commit: b70566610b48ba49dec636019da4d696db64b085
change-id: 20261112-iio-ad9523-fw-31e189054b61
--

Thanks!
- Nuno Sá

