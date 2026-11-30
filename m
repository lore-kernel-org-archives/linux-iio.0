Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060271;
	b=mx6/ZaFd6hCNLY7AnTNMSjz8RhlZ3Ljjl3t6enowWkygFYl7ivlBR+vi6lq9x+WXpAmB
	 tdK04oAzbm1iF0wsURXMsEnlEImxeILiC2a0LoRkBrJM9d28rb/i+Pu8p7K6Q4pUdgttm
	 DdKqo8NMQTyeEvISuylOpuVz/5eJz7kw+8u/YP0aFtTi5OJrUVGYjxcLVAkJ3+gWspgTq
	 9eF1aeCpWJm6TYAicsKDVRv6SSuT0RLLz/JLABgLHVTPDTTk5ZB/iitScbAsudYYM/oZl
	 zVvnJ2h63roOfR0z0habPpYP29he6Fabc+q1Z84krkY8eRHX1IbYUjlTT7rTJzsTSNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060271;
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
	bh=mDLZu1EPbZ103KoqxmiSIX2n5f3mtAB1ALWjQGAL534=;
	b=q0MWj1rgAT0++BK/k+xua5/6sZuhKKdNApmq88sZHCkRA5njyKz+CMniSWDLEzJTBKQw
	 hhJXUB/M2z4B+yYAjFUbPLMTLSmkEyoqiKw+2sQSiGHDp8jkM8sA3J5rcHTrCiDjmgqxk
	 VM951xj1BCpvlXVTiVfB9ZzSR0wdxR0mfh2vuDWbZfUkpUe+geV7uql1qGtBTEsrjQoTk
	 e113cfEH3yEO+SW7dAJfHJKGjknZtXBwh8+uuq1qHuUh/zFgTOD03S8KArsSmYPZ6D3UE
	 l/qMrT9+mPVjooueOmjnDJ7xUFDNJFlmC1h5sKj8MwtcSXqwBa5Nm6zu06rCeC7lqrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=F2AvcDim;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZPnmuyDJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BFD606A325;
	Mon, 30 Nov 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=F2AvcDim;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZPnmuyDJ
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFlBS24019762;
	Mon, 30 Nov 2026 12:37:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=mDLZu1EPbZ103KoqxmiSIX2n5f3mtAB1ALWjQGAL534=; b=F2AvcDi
	mWzAapvGNoK1utnc/RRkic2VssZnmtFrvthmhU6kCAHeL8+Pc8cdRSWCx1sB9fJV
	NsFiJeu9E5mtXGPCdGIqRmK2zW8mQAHpVWJW628UHlSX3aZQAWc2uyD+au3sRywh
	qOvrmVRlhP2s0dZsPLQwQ/OLdql2N67qU2k4o53zIjL4t6/xIRZKbzRNMAhMua0t
	5yw2B0sPSGbqWsPDMn9nljp0k3hZzpU1R0Uox4aJiWQJ4J3XIfSzju9L+bPtlWcq
	M+NuUXeV5WlggYd3SMXB48c+gPnrvZ0rHQNrntxT0QerbiiuNQCeaFURIU1OUi2M
	/rOsgh60LxpHv9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=mDLZu
	1EPbZ103KoqxmiSIX2n5f3mtAB1ALWjQGAL534=; b=ZPnmuyDJtkxKcNfpmrlVC
	yxbxLdcub0VjmPbANJ6X7s+j8iFedHdB2xPo9bUZta6CFDB/Pg0noAzu84HvbN4U
	h+jRuubSRCq/QvqlQv9pu0010kf51SrjcJF4br4a5OpfYhplqsHR5Bp+tZNfAA8H
	S7lgFJzlUjUkIxqHC3CWqc7N9NKYlx8S15ItjVdTmLpBf7Wvz7106KvNNP+1YE1g
	TTZQ7r0byDXQCcOTWZ5XilDvp/x2IXEy0Xw321lgCYVvGuG0iyOokb1nRoDtD9Y1
	aNgJ9BpJWCCwTKL8t81DZk5u893AwNRnpMjtYyYgX+jWC9of66I38ky0nTjZPqEG
	w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j8h5m6v02-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:31 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AQLLoK6hsEjmC5jzky83sX6j+j2DuyWqAc5jf+DZFWNKzXLrRXAlyfUhwDzTkc/LMo9FlpZ7rkEEePhZNXFqGqbWAieMnGYgzXCA9jRS84kWst8n2BUGWdvj+k7eFtt38usRHCmd9vOP8e/Jgq58JsQ27/p666puLDhl1QA1AQmoehrv6ots8+4Rq0merb+L0+at0HBeImHvYf8tVPGktuMgyrOaF1tEfjHXDDmWHeY+luq6KzTMmOKkWa/nQkC7zYpBoQMdSBCDqqErNm95zJ2QAVpXK8wOGNuv+oFKsHz81bsfeB5BOI9z38Xisupmmfa9cfUG7RSSN1ttunBvrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mDLZu1EPbZ103KoqxmiSIX2n5f3mtAB1ALWjQGAL534=;
 b=fzOb+cJ9HdtxhOpa2xp+fDgObZL+QjnFqrOOMPjGNzL0VHY5ijaFxpZK/a8/IXj5ZJPgZzITEQZFEuxdzrgdif3WmSXGytrvQ6+3Ghl8/NLxBiYNjHn3WbIG3g+vrYNMB2KMNuZxUr3UEJaKIgWhkKjLeO6vcRgyRfgNBgawIF/7vzXkMDaCC+hZEYf+aVlTHgVCDFwtAwNZ6e3AdBLKlcNlmoR23f7nWp310YYne3w6gGDcP/HtoMH8be1KPwQwHWRT4cpwNQEjyOjvnarixP/AvJ5to5JDYBUMtpFsfkNjEFpvSnKBuqY2N0UExBdYINSpiUdYMr33JVuDzXholg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BN9PR03MB6138.namprd03.prod.outlook.com (2603:10b6:408:11b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:17 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:17 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:00 +0000
Subject: [PATCH 02/16] iio: frequency: ad9523: don't select a powered down
 M2 divider
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-2-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=1367;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=rU5V2EqADPUNLgiogG+29wQor0RTaF/aXb78L7iuqiA=;
 b=IlVTVYgZqP0+XDpF68vLgRdyrV2B3BbZXxEXPbIbAbZyjA/lTuUHA62RUkPPJyzW4KdFWz6jL
 VnEmJxXZ1q8A+W4KJHncjw6zvMYpSIdRb29eoamzcEheKgWCJkBwTNP
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0217.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:56::16) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7bf9f4bc-c2e5-43c3-8328-08df4f08942c
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 0cPgwJeUW0HYppxNC3GmdG08KZypx2faDYf/F3U0xE+k5dE9pxmLz53J+qLx3TtYsZlFtqV5dvigwu0G/ZDS6XIYT5gaD64b0s7msc6jqHP3hMxj9m2i5qQ0wyOLj2+iu7if3dRLrQsTEaAxe5WYcYXo+2IzA0Sd0BNRLXLMS6AcQtJiMPnmXJS4gLJ0oY8dLUSEnGQvLbJBnYnwakW6PiQloX0UGU2pgI2zat2MqcAeTnxm2Is2OhX7uDAff/sruqWVY6a00ldfb2H7Hwb0maG5Q1Xc3Xm6EKTSvmbpxvFfB7jHWR+iQDWlqfRS9bBGEaen8HyG9A4dGn+H7fdrrF/oqF4Oz6/2rS/prEWcqEFzeqj2n/Lc3btzAs/J3TM+6igM2jPjPAzFhePwdEXWCdpXniVX/bJGelFjnycuq0B6J9lHUAaXOBfKYvCj88Gr8T9EaeAKsjDyABbm/rldZNp6KQ4bmajmY1Rsa7oJnoWFYSpRdk8zeYoHWtAgzTTkRkmYpZUKarQNWURTDW+vE1U2gZjo2aQFu3+Jr8iLcIXhGB5Z+DWcW5onO+WQY867OUIY00iYXkUodTrwq1IULcHxF8kCANq6/ikBgZyAoiFFMNSxSsc23A1MoP7OArj3dktnnUHO/3yBqDHJizHhGrbE8HSSQ6guAHJuj2MEGyc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?dWFDelNrVjlncFBTMDZsUmJBVGtFUmZmaCt2ekx3em5uRTlYbE5TbGV6Tld5?=
 =?utf-8?B?Y0s1Q3hzTm9YR1BTdURhQTFmNXR3RTJ5R0dOTjFpeDUzWGJlTW5kZEU2SHNZ?=
 =?utf-8?B?TVRTU01VVmJONzRrQXRkS2FadHgrM05HUFF3SjFUUVN2RnVnNlNremgxYmtP?=
 =?utf-8?B?UUF3dzVtY3hsUVpJTFV4c2xOZERZR0J0ZHJaTE50SnJ3MWZzUEduOEYvUG9U?=
 =?utf-8?B?RVU4WGRKbk5hNVVFN1NpMHR6WVVxbndOUEk1OUY1R3UxTURXOGFuQWNlWTdl?=
 =?utf-8?B?dDhVY21TUEFGMlFwdkRtanl5NnBDMkRaYXkzQmlZSjFVNGVUUHJqVk44WGZq?=
 =?utf-8?B?aDRZSGxWSWRrV1ZxNGdMUXhpUlZMVW1lSWJNSlZoUmliZ0NHQTU2bFg4SnNY?=
 =?utf-8?B?QWN4dTNJS1FocFdZZklkL2xyaEN3MXVsaGNEYkNhRC9wcXJXWExQSzZzbWpu?=
 =?utf-8?B?YlJMOFNyb3FGdmNmaEdVNE5CR01JYlMxUTF4YitzSGROYWpZUXZKTGlsS2Vp?=
 =?utf-8?B?MmJMbkVocEw5MS9DRzZSdVJTeEJjT1pNa0VTd2poTHFYdVJUSTB3U0VFRGJK?=
 =?utf-8?B?WEJkTEp1TFdnLzRRZktpN3F2ZUlranlwWGlSSnVGdzVWdG5kQTNjcWkzOFZn?=
 =?utf-8?B?U1NPaHJTMWttMTJZd2dKWTd1TXV4Z3FZYURCWTZySXkvckRkYTV4cXJ3UUM3?=
 =?utf-8?B?ZE5NbjREaFE1elo0V0VqOEhYVXF6REVMblRBZnJVYmlrMkVTYzh6TXNQYnF6?=
 =?utf-8?B?R1daS25PKzlrS0FLQ1RPQW9qZ1U4TFR5WHpsQUhVcDkzZ1ZmanMrOFhuUmFD?=
 =?utf-8?B?cmovZ3RyZnFWWG9LZFlDUmlhQ1pJU28vK0lzcUh2ME16SEtFbmxMQ014cytv?=
 =?utf-8?B?L0Q2NnJ3M3BaNERmekJaNU54RWdDVnRDVHc1OWt3bEc5RWVFOG96KzNSZEFl?=
 =?utf-8?B?SjJWcVhHZHBBN0dodzFCdHFWa2dKa2llZ2ZXbHJtK2JYZ25rYkhxQ2VLZFNF?=
 =?utf-8?B?SWp5RHEwM01IakxzdFIxQmxPZWd3STVQQ2pKemlUUDRtWnZNbE5IU3FidmlS?=
 =?utf-8?B?ZVhDb2wwMGhwbzgvakF4V0NTbFpNYXFhMXMrcTE2aTI1eGF4cEhuaVlOTzA2?=
 =?utf-8?B?a21TN0NuL04yTkxveXpPVStScDg4VS9zYTZuaU9telpzR2lQK1dDZC9mcy85?=
 =?utf-8?B?eVdzL2NQdXF2enBNcDV0Sm1VQ3dyaXRYdnVCRkRsS2oxb002Mi8rK3NsaHZI?=
 =?utf-8?B?SVpjbmUwZEw5UjN1Z0V3NDBvTyttam5nK3RqWFBoR1k1aUFIWk9rVSt5UWR1?=
 =?utf-8?B?SWQ0MXpLYUpzWUZ6WjN0SEppb0JTNkhDS1ZHeWFyZmFIT3R3MGlrUG9NajdS?=
 =?utf-8?B?WHdwbmtpalcxeVN5YUc3MVFUQytvazltek1OZTk0am9UN2ZSQVhTQ2lzbW11?=
 =?utf-8?B?WmVNemdzQldHUGJvUjEvYVBZdFdaMnlUSGY5Nlk3dlhOK0llcnd1VmpDSzBE?=
 =?utf-8?B?N0hYdUxveUpTYkk0eU9vU2pDQ2NqWWQwTHlBNEdOVnRvR2ZTM09EekNPT0Qv?=
 =?utf-8?B?V0dxbXRJTXY2K0tibmxSZlJzcms3M0JWSThhTUJLb1lLeEdXdTE1V1ZJeUdq?=
 =?utf-8?B?MkFZTGRHWmVPRHJEeXgwVW9EdWdDdmN1dlhTSExQRUVzUzdCV0lGVk52VGpJ?=
 =?utf-8?B?eTJJM0c2MkdRMmtjbUNSWUYrdStheURCUXlmSnFRekxPMklEb3FuWXA2bEsv?=
 =?utf-8?B?WW5LTmE5SWZkdXJRY290S096ZzN5a2QwQ2pjK2tGWGxLa0lGc1dzUEJaMjBh?=
 =?utf-8?B?Y0JHSTI3VjlBYUtpdmNQTFZCdjdGcDVVYUVqTmpOUWNWQWZWeitCdEl6eC9I?=
 =?utf-8?B?MWJ5KzVjT2Z5eFE1LzZWOVUxbVdsQXNwVGNKYnkzNU5kK0U0bkJWY3V3TDJo?=
 =?utf-8?B?S292MllnWFhnYzNkbVptSmdCcXdqUGVGaU1WM3FpazVudDlXQnJaZ2FGaUor?=
 =?utf-8?B?ZnVNa244Ui8yQzUycEY5bmpjS1JjZDYwUkRJM2I0emc4bHp1bmpVeGx2bU9i?=
 =?utf-8?B?QTJjQTNDT2t3Rk9aK3l1SkNPbi9FRjBvN3BNaHlOQ0dkQWZaajIveWlFcHJX?=
 =?utf-8?B?TGNUZEZvTTJkZWErQWJTWWNiWncxN0c0NDNaQVQyRy9XWVp6ZWYybnNYa1dM?=
 =?utf-8?B?aGY4ZWVrTDNjU29wakFVUmthdzdYbml1S3FCVHBrK2xHREFuQnpUQVFaMkVh?=
 =?utf-8?B?ZzFYVENvQUZDNXdDTkcrK0ZZZjRVb2VQaDVMRlM1L212QnowNjRBazRpeHpn?=
 =?utf-8?B?eW9EOVJlVDM1QmNkNGhDRVhiaDRVdDZPSk55NU9BWC9Ib1lIVjd6UT09?=
X-Exchange-RoutingPolicyChecked:
	nnIFO7XJU3P2h8FLNIMRJNtJPJlN8QJy7+syGoIvYFLw/zmMdvqbe1IHKEpPcwDqXh+YNgiNZc96KfM5khbTaT1FBGdXbC8M/c817HVQPDFUqb5mxeHDAG8gzHaTm08mMQE0v0LAPtIFZo1Z5ON9KDiZm7jSFQQxZ9zNTiiEVrhEI0Z8GX9JCmedbfzRlfw+uHQlNY1yG0WzqIS29NX7ULOOyEuMQ+wHoJ1THaaBpEyX1CqCnYPl2dbWFJ6vcP+g3wO7e9P4d8qTTTqrq0J7CsaI+YOBX4zwJ0UQIclgvxdcjl77TJBHjYks99YujaPi1HO7CtLsFW9oCO2BzbMG6Q==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bf9f4bc-c2e5-43c3-8328-08df4f08942c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:17.6352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: umfVjl+hNXdQgjSaKZFkJZwSY/vLbri6TY7OGqdEaLSTQIOJK0mvis5PY5Nz0+WksJWB/spo5bHMemmneJW97g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6138
X-Proofpoint-ORIG-GUID: NDJI_wCGlQ9uZLlLVJIDTGT-btGUUxfy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX1bl+MoaAiKyu
 HPBDDafkGCgy0UarXcwcceKWnPioypVAdE+qgdlwS1fHAzYtnXBK88P+NPI96zr8nyjgeAw43gj
 8INRJToYIGIZwyiN21NPJih7S5O28lzjI67JAHFlAe58Aeqvjz8v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0zqAv1Vh68VS
 JyLw3XeowRSaZpXt+4ZQpV9SDRtc/MIBZBN/msFDQVFtpSRq2MGtC4A4lH5pktT4ROMgln/Di29
 yojq6c4Xr7LWNhSvMZAxqm+2JE8E55fbJ2wsY7Gu09pzluQmjLPHQX8vPez+Q6pWM17QXP8oDdR
 1+O5OMeHn5PdSWhaEtdsliNvJ9GNmwdKVouI2XrQ/MJx4zAcddCS2kWSGW4m+3yE7+Kb9mfVEFB
 srnG0LeygntariCpL4bknfNH5Sk6pPT6Vk9ERg+YsKhYd2SQv8uIodeAiqt9MynSn847s/2TEfK
 +/ntJ96X8kugKkvIis+pDIV5IjE8W/eShcI48vBdKkLQutlOGaxtQbyxwd3SF3kN4a5EsK75fgG
 /qEd1ZQY4zQDBoa/DKCO0qO4iX5G2ddwf7vnKgghj8j8SLPZCYI+JhoaxyjbLF/5R74oEZbndKW
 x9K1Os5GGTrOqouocjw==
X-Proofpoint-GUID: NDJI_wCGlQ9uZLlLVJIDTGT-btGUUxfy
X-Authority-Analysis: v=2.4 cv=HJ9WhYtv c=1 sm=1 tr=0 ts=6b0db45b cx=c_pps
 a=miuBlqXM8bFb40OTON37XA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=gAnH3GRIAAAA:8 a=_RjRBqFykOWHIGhoaiwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300070

For channels 4 to 9, setting the frequency picks either the M1 or the
M2 VCO divider as the clock source. When M2 is not used, it is powered
down and its output frequency is 0, which the selection logic does not
account for: for any frequency below about half of the M1 output, M2
compares as the better choice. The channel then gets switched to the
powered down M2 divider, and both its divider and its frequency end up
being computed from 0 Hz.

Only consider M2 when it is enabled.

Fixes: cd1678f96329 ("iio: frequency: New driver for AD9523 SPI Low Jitter Clock Generator")
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index b0016317a7ea..aecd94db28bb 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -427,6 +427,12 @@ static int ad9523_set_clock_provider(struct iio_dev *indio_dev,
 		use_alt_clk_src = (freq == st->vco_out_freq[AD9523_VCXO]);
 		break;
 	case 4 ... 9:
+		/* M2 is powered down, so it can't be used */
+		if (!st->vco_out_freq[AD9523_VCO2]) {
+			use_alt_clk_src = false;
+			break;
+		}
+
 		tmp1 = st->vco_out_freq[AD9523_VCO1] / freq;
 		tmp2 = st->vco_out_freq[AD9523_VCO2] / freq;
 		tmp1 *= freq;

-- 
2.56.0

