Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231183;
	b=ntBUj+YEZNtrwr3a6WcacYlD8itDvT2utVKk4yIx25rSjjvHxRmn8zATB7PnRwMhlGzZ
	 HEEzVYX6i4kNBa3eqlSgytksPYxcdmzUSQWL2SijaHPCMMRMmusbXoDRjYoSALZjm7p+Q
	 lo8skvQVcpuVv2KeI802tsN7/wB1prTw1PQOdYfhiEdGBmokWm5DqJ7a3x/bLIObGv1YV
	 Eaigwt4LdO0KrdBxBEHFtKHlESOJKNE+ZcSk9Xfd56GqUszNWdtQ+S7OLXC6ME2JqXTWN
	 Viq+0xPjLeRa3a+raeHnupQR2qQBy41SOsfdB5ie9qMt8Gkj4lOp67VF/d279wn7z3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231183;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5nv4imAWVQmAs/uDcR6dyhxl5bKvigGdyPjnCmqm6Lw=;
	b=FACeLbCmPimkS0dV1P2UnFelrfcLyuLOn3VzsDfqwBtWxjnjlyra41L1uYjv/6ky6Lf7
	 4wyYUjesmh441K0V4hJxFL4W1IqN8sg7/sSFLeDuraSenPAZBN4Qx2sigvgst7GyXx3iz
	 pk7PiUDDFuzY0qT48PKliVYCV5/26lFrnFqrFY8UTnoczyYD/ICg6T0bcRTCZRk4yVOMq
	 mROl8F8H3yOj4UVC97OmFGFCURCpSwMqJ3Bue1CqpAYkm4BzKJzWSHQkebp+RkUKR9WQc
	 /C9mZWQPwbgX0uON53cWjYvsZ+M5b7KmM1YBYHV03tl6f9Fxu/n0VAZ7qd7PyMMK1/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ScAAQExm;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mGZITC2z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C3606A31A;
	Wed,  2 Dec 2026 17:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ScAAQExm;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mGZITC2z
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H03O61373764;
	Wed, 2 Dec 2026 12:05:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=5nv4imAWVQmAs/uDcR6dyhxl5bKvigGdyPjnCmqm6Lw=; b=ScAAQEx
	mXopkNU2lpd52wUIbMBdkM748mED0XH6MyuTcUFcSc7tPP3Y7lMWiWTeyiqsfSVB
	PJxDHQ4mn4765sCAgWtUuePUOTT7gb7GUd9FPXisQ+hy3y4MQVJwFPhX9bNKbqgk
	rolxWLNzOu7bcvVW641RyBvDj+/rUnGlJKIMdy9XQLAk0B2raLjjP63tXGWKP0VF
	IiTG5nXRbTtdDOJvnEtwWJMiNLIC0WKPRurb0WOUI5cBttb/9gONUS/Uob3SsGNb
	evqYZEG2l8sqigrbj/LLrw4sOXSWCVsNI7y6A2TBbScCQHgIfWDU4rTYo4B6NYlF
	l2ipMg0/wHlc6XA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=5nv4i
	mAWVQmAs/uDcR6dyhxl5bKvigGdyPjnCmqm6Lw=; b=mGZITC2zMDOB0C81YR6ou
	zVzbLZ3ZkBKjb4uiKFzPM3E0gst7YvxL3ApgzLRfU0Ndqp3bmEkpSL778SW+vIkR
	Cr9aWG2/j02mAfP+NAYMuCVifJJ03lT8cMj9xB6lBG3B4kBEpsbhOS4YRfRFQ7E1
	IgE6yIbhHPZSZUD5ufGLDUpoXD7HAGQvLYrHkqdnt7DhSJ6C1QrFs3ok7Z2BZA5E
	TPrlUtjgZxZehnEaAwYNOofSwjZtB6SmcVn9KO5V3D6Hc6Cy0UKJqg/hJBFwYPtJ
	HyBQ2Y7TlDwY29g6VME8V6Q8ZncGSeXKdt/ID6qcymXAAqr+GCxPcSF4704hTZVE
	Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010036.outbound.protection.outlook.com [52.101.61.36])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ukvfxff-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:05:59 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybDNnB7dInaAlU27qETBCiLwDtAh4xO1OsRDRYD5O4wSiI14zOcwfBeT/67Tz3ojt6Oo/qpDTXcYoO3bbpDhQaIiquQV3CR7CItgt4pPk5BfsK3VqBs8ImuALb5wjrXqHkYhYSxeXcZQH41BZ18CXq6XMmjmBUxxPQa9ZljS6RL+hGd8EGR7UtuNJ+wJTKZ3PJuDDdJsLJBidP4FA17oNtLoiPTAoxvk2Y89j0r0CPJcXh4KeQxnCzPfCojDJBXEEyNkk5je9UESLq/ya2i7q3WPz+CIemZWOTuv+cg1HRsmQXLtAEdaq4+8eaIdxpV+1bMngRIzCW/eQZDG1cLm4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5nv4imAWVQmAs/uDcR6dyhxl5bKvigGdyPjnCmqm6Lw=;
 b=DZiw+Yl6FZbguKH5BCzsTl8nOplgk/pD4RGdOBNCoUSPpr15gTwKYje1/whNOzXcFKotZ5e0S/jENMMdsfAcKpsUR9KBtj27hthWiDFnCQtOV8YlienB7u5l5EDKHpgvVCeDn74NEJRAhtlyCN0lckuo16VEND0WoXzM8aVNRfbdK61oSgW4UERE4mISjzmAgTiypDSMgDmr6DXsKSWt+44HnRC7oDlmbqIynN9HJbsxMpEy3vAPV+M1yyGERwEtw1fNJ7euYKyM50fBz8KIgGgVZcNqcjDwaFFUxRzrxDNSuQFHgB5FPalg1ruTj9nChbTLu3Q/t5briSSfCSl+Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:55 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:55 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:35 +0000
Subject: [PATCH v2 03/11] iio: adc: ad7266: drop platform data support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-3-0fd64abe73f4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=5245;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=8zlQv3gAHJUb8AOcm/ADkAZAHi4ENPt0F/MQwQgACpc=;
 b=ncgN+dy0ZZhGlc0fRxwKntC6+dBlhqQjfGyULbKGr4AHKbB0j7A0H+hpK/1Zw1KfhN3vsjrrM
 0JhU1xfvYlkCKp0ndOzaKbKhq5Ph61LPErXjOpBO4p5+UwGGXVae84R
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0191.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:57::6) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b4194150-4681-498a-9cf4-08df5096872c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 0+d8Bo0sFjMLt5EWm4inbgDZQ1+LkYz6r6LwfeMMYYxxUMe+9hRdQvRCN38TJAeHX3VeELAHu6fkdLGOFTz/4QlGxMGn57oGyKyhAP/qrsKDpkcXF7WhwW13uBrF+9VPlPFrEoVRmHoRMACAajD33U7jwpj7zNNt+AQ05BEjdz2Z2aGkM8MXpYoR+Gg+XTsuKZ0Voz6AyAVtn0SE8MioaNaVmHKg8Yc9/d8SdFkL9X1RroGCglCNLiPaVI9CAlC1aamcmnJnMhcYaYPLcda1O9ALq2wePjd5tj9bE49oMzSXX0NiIcd/i9yx13MQcDIClphmsCVdZ+nM8v1lvzBLRI4qmAnD4sr2K1/HhN59zRPa8yzsaFZBYfSga3dS/fyEol1hoTY3dBeC3SfJmGuSwe0NNPcgID3Hzyxcf6Ihq+mPidl337ObMoHCihkFAPATBhn2n1AGs65/iCnPJz4PSwbdHUaawWfYJykQHgaoZ5Fzp4rHesfvLErRAuuJ7l3WarEUZJedsVySUsSgm07wEQA4glrjx/aNVEvaezqQuIKzmK5HaZM3sTCB2Y7M2g+JmLtjkhmZ1n8z28kyS3Fb5uhgHPrGWE4Y3rUueyMuh7bPjTJoiULcXrbLVZw4mMwZ2o1sFk8JXQciRph01b8+UTN6B5lmr/DyosH49nmVdXU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UXRwSmVjOHkyN2tpRFpzRjNzTDdycVJXaWJqcmFhQUx0S1ZCWTNXd0l0WlYx?=
 =?utf-8?B?VysrYUVGbWlqdVI0NWJab2VtQ20vOEpNclNqRG5ldmdFbUZmTGNlNWFCb2ZT?=
 =?utf-8?B?ZUdzeDN6NVFLdHJHVy9aMVR2WDY5VWhpNVFzZ2JWSERoUFdDVlpJbUtCcXpE?=
 =?utf-8?B?NTFJV0d0TjhRaHdPN0NCMGh0RlNQeHRHZW5OWkFvWlNrQXhLZE8yYllpeGVl?=
 =?utf-8?B?TmFYaXRqb0RWeWFrdm43bFNScnNweUc3UjY3c0FaT1JLUVBoUS9wMXJQbHZN?=
 =?utf-8?B?cUNNTXRWZEpOdlFDNDlkOFNvZE93Tmhxa0ROY0I5NVRoeHhmWUppU2JMS2dx?=
 =?utf-8?B?L01zRmtuajVLY0pMRUQ4d0phdjNWcEpGV1lnMjNiRkZVVzI4bW9iZHFTMnE2?=
 =?utf-8?B?SVBwMWFDcHBOZlRSL09GWmtldmFiV1B0OVl0d3A4Wmx6Q3dVNFdBZFl3ZVJ4?=
 =?utf-8?B?RFlaRFVvcmVwLzMydURZb3Fxc2RRUXVaMWNjUEFkL2RXTUxCbDJnaHZJTHhr?=
 =?utf-8?B?dlp4KytzMXc0VG8veDJnWm1DdlptQk94aVNyaG1GUEZhQ2Vxek90ZVdaOTlo?=
 =?utf-8?B?YWF3Q3B1YXV0SEw0MVZHeERxaDBsQlpXR0lCT3ZleU9FTWlBUkdzdlRBOGFs?=
 =?utf-8?B?d1NCUmVHQWIxSlg0bk53UzhURGttL0lPRm1BN29oSXRRWXE1SmJkU3g5ckRH?=
 =?utf-8?B?Y2dNY3ZUekNkREp0WjY4STREeURTRG1wRnBraVhBTDlybytXWHpHME5ib3dP?=
 =?utf-8?B?ZXlvaE1rV0NpYVIyR1AwK3dVbFRkYjlBaTdialVMQjRzRnQrR1Rlb051eGNp?=
 =?utf-8?B?OFlyUzZXVUdHNXQ2NC9mdDRGTEo4YmR5b0VUS0lFd1FqVEhYRE0wSWViQWh0?=
 =?utf-8?B?NC9pUlhVOFVyTUhRT1JkSXFCMGdKdmhvdjFpNlAzemR1RlEvcVNPRGEzV2NL?=
 =?utf-8?B?Z0FDTVZtV21WKytReWxwVTJiRTV1NlB5RlUwNGVRS2JrODB0aWtXMytPMFh3?=
 =?utf-8?B?amdEcWduRUNtNmFqa3hSL2pjZnBjUDZwYnVKTHQ1ODVGcFk4c21zSWd1TTQ3?=
 =?utf-8?B?cUU3L2RYMy92OVhvL09SdndrYlRtK2xOempSaVgyL2ZKcmlONHp0c0dLVXNW?=
 =?utf-8?B?WWJGTWFxWG54ZG5meEhqOFh2cVZESVVJbDhISDlKbW9zUmJReHZwMUVtdk5T?=
 =?utf-8?B?R2wwMVowVnl1bERXZjhxVEdYUGxSYmoxTFdScVNpVmNKWlZkN285VldnSzZ1?=
 =?utf-8?B?OVhZWlBFNWNaLzM3a2RzenlWMGRTditCZVorRThmbFdjOFY5QjBFN3U2Q3Fi?=
 =?utf-8?B?bVk3UnFUQUhCellsOXg1Y1FHUkc2MTQ2WGkvSTdHQll1M0NJTWFwUERxOVJ3?=
 =?utf-8?B?SEEzV1pacjZjbzhvNTJ5ZEFWZFJLWTkyRE41UHlnWlZ0Z0JXU0NpQnZla3dC?=
 =?utf-8?B?cE8yeGoyaklRdjN1M2d4Q1RwNDFTQW5Ocm1LcTRsY1BLVnQrWkRQOWxxRGRD?=
 =?utf-8?B?RlV2Wlpmb3A1d3h3NjU2MU80THdKNW02TmNJNi82dTZyY2dtdnhPRUd1N2t6?=
 =?utf-8?B?RU5PZ21LZ01pRzhmZjdBeXBxdTZoR0thUUphRC9ZaG5oK3FTM3dpWGN6NUZF?=
 =?utf-8?B?RVBoTHRPWnF0SUJKMGcvVjRYd1kzR0doWEpnQTBsdUF1eEhpL2hHZGJvVXZS?=
 =?utf-8?B?VnUzcnF3Uml6U2pyWFB6N1BuZFFWc3VZUU1OcHFvaVZWZzBjcGovbWJVRlNy?=
 =?utf-8?B?SXQzY1R3Uk9aeEpoOGZobDYxTzNtN1d0WWZOeXJzYUdJUGJtTHF2TGh5ZkZT?=
 =?utf-8?B?cmNvVkFCSmZ5L2F5ZFkvekxBOWdmK0ZQSC8waGVxNmdZWmtVVUFrRExYSnpP?=
 =?utf-8?B?cUpWZEZOK2xreUc5UUhtdno0cm9ZRk1vYkhPb0I0WVRWdlNZcU5YelorcjFF?=
 =?utf-8?B?ZERnVUc1Y2N5NjdhQ0c3Z2U3RnQyeXJDQTVuQ3lQaGRncWp4NU5lM2JtLzVy?=
 =?utf-8?B?UFdyMXRFRlNnNXdSWXA2eXZOU0dHMjhDakZ0eGh3dzJBL2hwSDhzdGNIM2hx?=
 =?utf-8?B?bDRmTDRzalpjckpWbWJrb2JwVkFYMWtkS2w0cThGUThjcFNRWjNLdjFkSnFv?=
 =?utf-8?B?TCtZWU5icnNWN3ROWW9yMy9PK3RjQnZmNjFvc1pHYVNzRTNOTndXc0M3Nytv?=
 =?utf-8?B?TEw4UDRXM2g5YU1OQnhmL1dHRVlpRElxM3BOa0w3UnU1RDZ6VHFFUlUxeXh2?=
 =?utf-8?B?d0Vhc2JLTytMNEdna3FmYlRuSEdDYUEwUjB1Zzh5Q2tGai9FeC9nTGVQbmZw?=
 =?utf-8?B?TFJvM2hPK0d5cTN4TjJiRTBkUzllY3cxcWoxL0hRMkhBQm1ybmk3dz09?=
X-Exchange-RoutingPolicyChecked:
	El0Pm5+mvDGCZwj631EccVBiIaTdWsmXYN4e4dGFnGXfBcSz/VOWpqUhv1lo3UTvFT3Pf/qSBU75njXPzXKLJIJ/kv+bPm6lGTUSChi3KFitQaPJXtCZAjQvkEvSyvsFmM9RUfMp8N5uYKH4hYmGJJxP70iEVBCkSksZn1vk8S/Gqp16zli0T18fQ7yYea3tYKPwzCphFlcJmlzZbm5ZZKDs9eL7vsoohRvLO+82BGwn1+CX18cWlAX/P92CKSZW//3ZQ+evbJt3rto6unxUCDo/tY/85ntND+DKMoRUPNomvmd9cL/WbD5/scInPzR+iTVZ858bkgTpyCRcyF8UvA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4194150-4681-498a-9cf4-08df5096872c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:55.4276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G49AFTdtyipa5Gty1JhRfD0LhLWakFaNHbCtlpvvZ5sGFADEjKz+arCf4oA/4flP8kjnQr4p4ePSEVMwPfT8uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Proofpoint-ORIG-GUID: A_idWXk1az0NlChROe5u7Xq9MdxQZVjD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX80I2ojQOgAva
 Odr2oaqQ4Q0YWuGN32FkTO0eYdQWgsbNYKtY06YvYLw3SJ5sieeSbe7DzT24VhMmHR59ylMwSgR
 038F/C1guBm/5HSR1ZDJwo/74lmSOmZKefspjXEC0kAg/e9CbAOHZBEfiKQLG35PmmZOkUjQk0N
 /qlT4AyE4KR80A9tJBCxW43d66G/Ylr1pxdQjbGoanGU2fLDax62v4oeEULvZX/IJ92AfvBVqiN
 Ap68U/WoVg3FYzmg93gG1WGCg8alSFulx1DTOPuecvWS+Ixx840PpQN7fMF9ky6KoCl3/rUgWSt
 QgMPcpHZRmkCnVocmFZJhH1IfJMSUdgPzjzfIKMkyN6ULbZe5mjU7vqV4f0rDIpgTMx79vEo+QF
 BJkXAV6QQjxNukChsDSEd9oYJL1+Zh6t12255bnWMHOKzcFR9XwSYqNO43eex6vJHUzqAPkP3g2
 Rrj1zu7o9lByCK6PcVw==
X-Authority-Analysis: v=2.4 cv=fpJJ914f c=1 sm=1 tr=0 ts=6b104ff7 cx=c_pps
 a=DYOzx0NG23oKzpQZkEOi/Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=gAnH3GRIAAAA:8 a=BiqbcqF4i7yEQ6-3qHQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX4K1vhaQygNoX
 iO6bFJaE0LozNRcONR3eyDzgLJk9ncT6CrLhHoyi3Hini3HnKD62wT8dAcjGqHjQYcTyf//PYHO
 TAl10rgSoaOkTEvzaKUgcK7/IynhBndem2yR3lm8GgZdj7HmkyrN
X-Proofpoint-GUID: A_idWXk1az0NlChROe5u7Xq9MdxQZVjD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

There are no in-tree users of struct ad7266_platform_data. Without it,
the driver already falls back to a fixed address, differential mode
and the 0V - VREF input range.

Drop the platform data header and move the range and mode enums into
the driver. The code for the address GPIOs, the pseudo differential and
single-ended modes and the 0V - 2VREF range is kept so it can be
enabled again should someone need it and add firmware properties for
it.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7266.c             | 57 +++++++++++++++++++++++++-----------
 include/linux/platform_data/ad7266.h | 50 -------------------------------
 2 files changed, 40 insertions(+), 67 deletions(-)

diff --git a/drivers/iio/adc/ad7266.c b/drivers/iio/adc/ad7266.c
index 594a070c3745..69e460dcc66b 100644
--- a/drivers/iio/adc/ad7266.c
+++ b/drivers/iio/adc/ad7266.c
@@ -21,10 +21,35 @@
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
 
-#include <linux/platform_data/ad7266.h>
-
 #define AD7266_INTERNAL_REF_MV	2500
 
+/**
+ * enum ad7266_range - AD7266 reference voltage range
+ * @AD7266_RANGE_VREF: Device is configured for input range 0V - VREF
+ *			(RANGE pin set to low)
+ * @AD7266_RANGE_2VREF: Device is configured for input range 0V - 2VREF
+ *			(RANGE pin set to high)
+ */
+enum ad7266_range {
+	AD7266_RANGE_VREF,
+	AD7266_RANGE_2VREF,
+};
+
+/**
+ * enum ad7266_mode - AD7266 sample mode
+ * @AD7266_MODE_DIFF: Device is configured for full differential mode
+ *				(SGL/DIFF pin set to low, AD0 pin set to low)
+ * @AD7266_MODE_PSEUDO_DIFF: Device is configured for pseudo differential mode
+ *				(SGL/DIFF pin set to low, AD0 pin set to high)
+ * @AD7266_MODE_SINGLE_ENDED: Device is configured for single-ended mode
+ *				(SGL/DIFF pin set to high)
+ */
+enum ad7266_mode {
+	AD7266_MODE_DIFF,
+	AD7266_MODE_PSEUDO_DIFF,
+	AD7266_MODE_SINGLE_ENDED,
+};
+
 struct ad7266_state {
 	struct spi_device	*spi;
 	unsigned long		vref_mv;
@@ -381,7 +406,6 @@ static const char * const ad7266_gpio_labels[] = {
 
 static int ad7266_probe(struct spi_device *spi)
 {
-	const struct ad7266_platform_data *pdata = dev_get_platdata(&spi->dev);
 	struct iio_dev *indio_dev;
 	struct ad7266_state *st;
 	unsigned int i;
@@ -399,24 +423,23 @@ static int ad7266_probe(struct spi_device *spi)
 
 	st->vref_mv = ret == -ENODEV ? AD7266_INTERNAL_REF_MV : ret / 1000;
 
-	if (pdata) {
-		st->fixed_addr = pdata->fixed_addr;
-		st->mode = pdata->mode;
-		st->range = pdata->range;
+	/*
+	 * The address GPIOs, the other sample modes and the 0V - 2VREF range
+	 * are not configurable yet. Keep the support around in case someone
+	 * needs it and adds firmware properties for it.
+	 */
+	st->fixed_addr = true;
+	st->range = AD7266_RANGE_VREF;
+	st->mode = AD7266_MODE_DIFF;
 
-		if (!st->fixed_addr) {
-			for (i = 0; i < ARRAY_SIZE(st->gpios); ++i) {
-				st->gpios[i] = devm_gpiod_get(&spi->dev,
+	if (!st->fixed_addr) {
+		for (i = 0; i < ARRAY_SIZE(st->gpios); ++i) {
+			st->gpios[i] = devm_gpiod_get(&spi->dev,
 						      ad7266_gpio_labels[i],
 						      GPIOD_OUT_LOW);
-				if (IS_ERR(st->gpios[i]))
-					return PTR_ERR(st->gpios[i]);
-			}
+			if (IS_ERR(st->gpios[i]))
+				return PTR_ERR(st->gpios[i]);
 		}
-	} else {
-		st->fixed_addr = true;
-		st->range = AD7266_RANGE_VREF;
-		st->mode = AD7266_MODE_DIFF;
 	}
 
 	st->spi = spi;
diff --git a/include/linux/platform_data/ad7266.h b/include/linux/platform_data/ad7266.h
deleted file mode 100644
index f0652567afba..000000000000
--- a/include/linux/platform_data/ad7266.h
+++ /dev/null
@@ -1,50 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * AD7266/65 SPI ADC driver
- *
- * Copyright 2012 Analog Devices Inc.
- */
-
-#ifndef __IIO_ADC_AD7266_H__
-#define __IIO_ADC_AD7266_H__
-
-/**
- * enum ad7266_range - AD7266 reference voltage range
- * @AD7266_RANGE_VREF: Device is configured for input range 0V - VREF
- *			(RANGE pin set to low)
- * @AD7266_RANGE_2VREF: Device is configured for input range 0V - 2VREF
- *			(RANGE pin set to high)
- */
-enum ad7266_range {
-	AD7266_RANGE_VREF,
-	AD7266_RANGE_2VREF,
-};
-
-/**
- * enum ad7266_mode - AD7266 sample mode
- * @AD7266_MODE_DIFF: Device is configured for full differential mode
- *				(SGL/DIFF pin set to low, AD0 pin set to low)
- * @AD7266_MODE_PSEUDO_DIFF: Device is configured for pseudo differential mode
- *				(SGL/DIFF pin set to low, AD0 pin set to high)
- * @AD7266_MODE_SINGLE_ENDED: Device is configured for single-ended mode
- *				(SGL/DIFF pin set to high)
- */
-enum ad7266_mode {
-	AD7266_MODE_DIFF,
-	AD7266_MODE_PSEUDO_DIFF,
-	AD7266_MODE_SINGLE_ENDED,
-};
-
-/**
- * struct ad7266_platform_data - Platform data for the AD7266 driver
- * @range: Reference voltage range the device is configured for
- * @mode: Sample mode the device is configured for
- * @fixed_addr: Whether the address pins are hard-wired
- */
-struct ad7266_platform_data {
-	enum ad7266_range range;
-	enum ad7266_mode mode;
-	bool fixed_addr;
-};
-
-#endif

-- 
2.56.0

