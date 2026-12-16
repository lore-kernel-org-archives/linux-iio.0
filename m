Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420180;
	b=LufBNDTsf5CF5y+oimogreRGQ5cyN6fEXGanWHldshhmEopUQw/6FPi85XXku5Ijr+AP
	 pXYyb8SY65UQl34NmzPJevBWK2GWZWjbUGVTOu/dzwDb3f2LJCkBYl3vCQsF+mgccKNb8
	 tIXEs03JOJGDjhrfDFjl0H4TBHs2ps/n8QlIrNtpz1qWa+4Xd6gVJV5rYZa9KcWJxmgkt
	 r5swN7ApOoHBRkciK0r+FmC1J5D1TsMnpA/pQMD2nbkon1PkfSqS0STnNMMDbcIRMcoPb
	 M4Uy3HjLDQa10XcVkpFdLZUJV2YFtr3wKAPVSxX/NMZY6SrqRTvXoMA9N4mQHNIG4EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420180;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=;
	b=U1sOmVTl5yQlLR7UcPybC/BZ+JIee5Gsp0ZQT9jWSmRSXF72pQ39fU81Cl3nbBa3WcVr
	 rqVNCnTKeaYvXQrqsJfJqXxXat1Elkl8uDfSZSZhjK4Cn3fcY1dkVYaIljxAGNhPrdKWW
	 6okORWvlAqT1sUZqwEl8FVT7DWA4n+K19VStyE5LJB6ObrWIbrHU2Zk2QTk5m1Ciqhy1h
	 56aif8nkBgr7n92naA4iAbsnykayaX12E9UsLVFI1FeZtI+omc84gMPAst8ISl8HNRf4L
	 4+u/PrbFx2y12Ir0iVRAk4UTJ+UW4r7o5KqaJhYGJS+h5lFA5rOLn25sqP+h9tXMVbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="KDS/NSPY";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=geGG7AKn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163C3606A320;
	Wed, 16 Dec 2026 11:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KDS/NSPY;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=geGG7AKn
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG89KtX1795098;
	Wed, 16 Dec 2026 06:22:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=; b=KDS/NSP
	YE4xVzS1LwS58nZ+0+lC5f6pGX0QtSSfnoEGf9BgUdTFqZI35EY1pC/q56SEq4D5
	9oY6e2PQJBitHa2zwSM83DMB7RGHOSEJh/AwHMAz/2ukBZDvB2dd5TrDe9vlMafy
	iBFDLDS+FMJJHLaEbqBHdnx9Bp7LKvVFaw8kQPjgM9MlNjxqdBqXvZIqPP3Neczf
	BhhBVKl02Cm78660RZM45/QhVgcLYAVJS3CXI/hiZXJtHoCMKaK+WlpmCpqvTtAW
	dnsHfCqL2Ckaoof9iZzH7oqdfSU+J5811VWWIfH7sALkkVhfWdx3M/aRn7XuAWKg
	cnwcDlEMK5gcRuQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=JRBTO
	qWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=; b=geGG7AKnm4/92DWi+tUvp
	SKmV3gE1yd/Qc7c0oIn8ZN5sqOrlQSc6WED6fi9WTKRx8oTFOz8iEx8j9JdFFdEL
	GNSZcACzFwBZktbFnHsvEog7S6FweOfLETcDXH2j8sxbZadaOKFevzTikbCuna6R
	/KIVjkFcnMiqTZ4R3sr59EUuhJxxgKpjJL3GdtW2olM4tvJOmsFzJ+N/8QTCxxwD
	N+H/llE2E1a1gGKf69V6Y4X/ugJ41Gqy1WLvFEtpA9F3M4i8vMKq6tgquyeVThEu
	STigvMI9bkcfBRB1ET1eUWuxqWzylGcz3Zwe2x9bxs7F2fhPhrOvP2eBda/nCrjx
	A==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012010.outbound.protection.outlook.com [40.93.195.10])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvty2x-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:53 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nMsqrPet1ZTIVXXwGy2HeTnIHkPI2NqLocav+zVuL9JPpHNS8BXy7DjvwndizzCR0Ez0ASNJlTGyqloFvbFs83x55JkBXl0VU+nOlpOCDeubvOC+dofTvwVChlq4Jihdh9E5JV3NOuiMqsgDmTXfTT7/EBl0uCon15PbqjLVfGuFpl7DvCfSXDb3uq9zWK4sOiWnWIa5dCJqFfXQqy95fV5bH63K5bVf5FUPe/5EePO7qN7PJASg50X97KfrM388dEKPEgw6tAw3jC5bcVlQ+80PvqeFSnR+l6LwrqVuzZDkO10l8QwKNKlccZ8s6zvaoLa0CKxKglekR+njsRmmFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRBTOqWQoA9E5A7stY6l+GI1fX8MaXDk8DAFjoTRZkQ=;
 b=RjI4V8B2HuYDbsq3mqnDIK2ohLozryyTQzCMn1Cv6bn9kNmUI52enAJmRkmto71T7CnFwKpPVIogIrzqjwiyNMSKWSmPXNVChgr2I7fGkIRzwHbZpcyk0EconB8AFUZ7Ts+4n4X/hK318o4L7gxipkNFZsxWU5fBNWzSm8SQ6Ox89bp3vP5ek2NK1d68h5Vc0RElFfyvYp0QzFGTZLRi9tL7/XeMyeJNdpi/E0CcGZsRo4y7y/53O+FMzu8tIq14uTLfHyYIa6RTsn/HfdUn6tlB4pzMdRQIr6sR1nSjPyQxwpAkxPWxq0J0AFcJv+aQ3a17A8VMLhTnkNj/Z1BD6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:50 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:50 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:34 +0000
Subject: [PATCH v3 4/9] iio: adc: ad7793: use spi_get_device_match_data()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-4-e1f7fe5e40b4@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux@analog.com, Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cameron <jic23@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=5545;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=D9zTGN9CjyhtzaWx7KYYbLRy/OmHL/CVucp1sHbEdK0=;
 b=O9Wle/eaKNHD9c6lUM6iVCGW6XK8LTNx4gTYPS/m1Rk9kSwZ5dHTj6m7NEL9cVqAzIPrVO4Cs
 siW/H1hseuMA1i/GhhI6Yh/QBwVU8RsJV4lhKj5SfofVIxT5rCYK/k/
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: ZR2P278CA0060.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:53::20) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: f64ef06b-ecd8-4d2f-a27c-08df5b66eb2d
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|56012099006|3023799007|22082099003|18002099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 B563duVhpfUjl/v1r46R0MsJs+jv+aio9kH5hGCnYvmOHNYCyEw24P4FMsbjNH76I9V4Q4caZi/NRSifpScXGtc4BwQjQsR8YFL6OAXm/rC7jTrJXhG66vQvB1AF1FSP+zuE2rR8X9qvCrDRuPSIRF5o9uM6/ozlNkuxiroOzLcSzGCJQ6FGW6tGeefnxquOyA/tmxO+qF//6uaSOyT3GTAIzn1EXKrrHu51xDXu25aDb+zYn7kuLLk/YowVCKMKzNe/s5HpmIe54bD0O/e4CjNaZoZGEjt+QSyA27mVN27BZiJCGdjwR1cpOakQ8/ZInDIXkNE7zbktzPEUonYR663Rq1Z2hcO//thpXYG2510w3vWs0fY2jaRCEPwtc1rH1xIU/FcEFZ8DPidJgumREX4kb/nJLkP6Qqi24SX58EzxKBRJ8+PraSA7U6y066XvsmOT1NvyBk2xMWIKMZ4Z0sbbXSxM8+gVq8HKJRqVeHHX8V18zgZoVksZ1Q/AarmTVn3GvDNrHzyOnpn2uznG/x628YOAY6bbtVLARt3T4WDM6YgKvm+Z7v2EEW+XB5m3Xd/z24w5Kfs4mXsTWWu6iZKUn6YWHeCMKX6AjVD19in9T1UrWdcyabgjGu8hEBvr5w/SBKs0oRh6Gn5voTyWuS3JetkwhLy0LuzqPvrRbew=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NUtFU3QrZlE5d095ZklOWnBEaW9UTjBTVldRNjQ0ODJBRVp0QjZ4MFhHaGVl?=
 =?utf-8?B?V2RibjBCN0hzbS9vNjkvYWNLYUJzODZPN0pOb0tTSERzc3VuL3NnQmdMMmR0?=
 =?utf-8?B?WGlNWkNRcDFWdDNySzJEOHpBYmxmUEVWODR5anFDcUk5OWVrOFU0dFRHaHIr?=
 =?utf-8?B?L2lQZVVJcG8rb3o2c2RsY3NSZlBrK1V5RjM1bHNkMnZJOFNUK1NZNW4wZVZG?=
 =?utf-8?B?aWZnSDc3dFU0NEY2Mkx0QTBlSlFNc0FUY0hOcHlnTUFYcUhOa29KSXpSNHNy?=
 =?utf-8?B?Z2ZLNWVLOTlMUFlZWk5IYWtrSTdFTlQ4Y0pIWEdQb0ljSVhDRUYzZUlBNk5i?=
 =?utf-8?B?RDJ6Q0VpcHVnWUVmYlpmM3V0Y0gyazhQVGV5YUlxVElWQWM5VHFYMFNTQjNk?=
 =?utf-8?B?T1lFVzhUalg3WDh4elBBR2lja0xDSVh0cVZrNUxSZy9YQ2ljaEM0a3NpbStV?=
 =?utf-8?B?K2l5bzRuenFhSm9OT1ZKODRkT1A4cUJvemdQYmlveFhIeXV6cXZrRXd4VU9y?=
 =?utf-8?B?SWFiTTlhT1g2TUtERENZMjFHTVlGekw5QnBmNXF6N2VYNk5CNkhpakFuSk01?=
 =?utf-8?B?amVQZGdWTXlMTlFremY1VVN2MDlvaW4vNWpTaDJLSFN0a0FFbDcyK0NwUm9C?=
 =?utf-8?B?VDJGT1FqWUpIc0FuZDZ1dVNHNEs4YS9GV1BucytMeE9XS3l3NTBqNEVlN2k1?=
 =?utf-8?B?Z1MyWnpZb3hmeFRpdWFiTGYzeGxNR3hLWkgxejIzWnpLMDJWakdXcXprTWhH?=
 =?utf-8?B?UVE3ZkM4Ynd5ZVJ6aHhMN0Z4MkZIdHVDMkM4Qkk2MUFwUEdaLzc2MmJ4QVZS?=
 =?utf-8?B?NjRvZ0UwMGk4cVdtRHFKV2V2Nm0xTkI5V3ZTalVQYUJuU09ydFVkY2VkNWM2?=
 =?utf-8?B?VE5reis2dUFiZ1FxNzBPYVhFUVJ5S0hZVFZhb09xYzNRdU5NZkhZYmhSRmJB?=
 =?utf-8?B?ZEZkVml1eUhCTnFXLzZhU3ZjTlJzMVFBOHNQQXlYZGtTdTU1UWtlK0lWOU1K?=
 =?utf-8?B?bzRpdnE1YmFsSEM0MTMzZCt1L0NDdnhPbXBJZTYxS2FKTDlCN2dYekdObjBC?=
 =?utf-8?B?TUtxQTduUm92NStGRWpZNFBtd2x3TlBsRlRac2xBKzY1eGZFT1RibnVYWVVW?=
 =?utf-8?B?N2xlbnpRTFdDRHZiOFpQU21rYjFKdFBpSjRwdTkwSkRqcVpUeTBrekVGb2Vp?=
 =?utf-8?B?eWREak1iYXpiY29USjJXRXFxMXVrRlpFTE1Nd2ozcG8vM0tSQjVsbFl4TVJs?=
 =?utf-8?B?WTFaczVHM28vWnljcWYrcUl2YTJyYjRuU1F2ZG1XQ2RsNDlUbHZuSHZObzFB?=
 =?utf-8?B?SE9XSDhFZExZM1VVcXh6ODV3c0JSZGpRRGJ0Z1BFSjc1V05yWTE4VFR6WlFI?=
 =?utf-8?B?V1M5dkEyQURRdXB3eXowYXNRc0VTOVhHQmlJNGxRQjd2SyswMFp0ZngxbXkr?=
 =?utf-8?B?NUR5akZITnhKeGlWcVBPZExqdkhQTXBKdTdRVXJsQU9OTEU0bnIwcDZlOGRQ?=
 =?utf-8?B?SlprUTJjT3JWbnBJZkwzcERTRTBscExHemNoczZTQW9rQm1nOUZhS0tBMEpq?=
 =?utf-8?B?MWhoRldtRk9nVlNjYS92ZXBXcjNlczVwaHl2SERYcy9XcnovRlArL1RsNmRD?=
 =?utf-8?B?ZkM1ajhVMGRNUWlzOVU1elFyeU4rN0JETk42MHF3UDZ6S1JjcmlrT3R2TlRt?=
 =?utf-8?B?QkpydWtkdUNuOGRDeURlRzZKbzRUVm1JL0YyNkZ1dEorQk1hZUxRVlV2QTFO?=
 =?utf-8?B?Y3lNT2dseTZVYlcyMlVJeE92Y3Myc1ora2VVejUvYVNYaVNOc2NLVEtUaHNl?=
 =?utf-8?B?QkZBeFdzQ2ZQcDhaMnk1QmYrR0N1eTNWWCtudjh2SWEzSk84c25wc0pLaUhq?=
 =?utf-8?B?Tk9PNXhweFc2eXFLY1VKczV6Lzd6aEFRWitKNm80RE9TOVlvUmVQSjZCZ2pO?=
 =?utf-8?B?MWJiMjVyV1A0emYra2lOS3A1bHk3WGpUOG9aM2pQSXh5UkU1dXYzeHVGZnVq?=
 =?utf-8?B?N3hPOW9RS2lVUVRzK2RnR0lSQkJtQjhFTlJ6MnpqdUdUYzJRSXZmanVTdGla?=
 =?utf-8?B?bUxpQy9sK3FiTFVMNGdNN0liRnZWVGVwWHpYekpqbzByY2IwYTlnMTU3dTdz?=
 =?utf-8?B?b1A2MVF1azEyUXNoSnRFQnIrMEp0Q0s4YTNxc3MvbnkvNGthN3JlWkVKTU9H?=
 =?utf-8?B?bE55SnpiOTNuVGdHTkZxRlFkdWFobW9ZQnFjVVA3Vm0waTc2WVNrVzB6Sjkr?=
 =?utf-8?B?NjZ3V0dXU0sxZjhOQVViYzVLaTR5YlZ0bG9mZ05sNXcwYktlQU1jS3MvbG9y?=
 =?utf-8?B?a2RKZ0FSMGcvYTNRUU5kb0xPaDhUaVdtM0hpWTBPMGIvNDgrQ0MzQT09?=
X-Exchange-RoutingPolicyChecked:
	iWjjlZXVp8Be5S044hGwSjMVWJS1ABiyXXArk3/K9f9Z+LqKfkdoJtGVFArZP+U2zXgzdTwDzMpibXuFq/+JqEPQAl91NWHyE+bInz6t8UMzl5ZD6YEzYWcUMfAf9rZQ0z78ad0p8eooMztunDBEa20V8axGHSLVb84jHnmb7rZoTfSoPZ7LMhEsFIQBPKrL8KjuXGfqDIS20xOEqjvrgaF/Kvqu1ma2+IGyt3vFPe4sCF4bvcSyjnhbFGdO4tufvnm+dvQLxAJ3tEMj/RZ5K7LoEh8ULdq/32/f0Y5FTM0cIfq5/gFczAY0aAULJiqj72paSCrY9gzjrYOEqqLkWw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f64ef06b-ecd8-4d2f-a27c-08df5b66eb2d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:50.1327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cazMY2npgSPs1kjkTFkqzFs8vK9RsP4iKsVDbC44n+6GHaogcQ9QnwHlcW5DgouWTSpMN/+4JT/bdPe+q9xN8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX6psnita3Udwi
 VFg/uHoZXwO467CERmgKF2IGbTsmMeP3YYlVRC3kgTnLkpthdpI2Bmtv58qMypYyyp5rRSSWth1
 3wCU0a3O56rtjvm9xDrPYR2NsScvH7aYHgl8BQ+XhUYykWDNxrWH
X-Proofpoint-GUID: OdSEDSr9rEUJPLWNZFotenOwKu60MzDB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXyKg4N007bXLh
 C1TtiRx0He+aMKxYJkQotmKn8iXi6KfpiCZsr/YWHLaL4D1MUSKRz8UDhRiQwavH+isiv9mqfIA
 gf+elphac/weTwnFxJmOwkXaUD1D2tktrub2vhxAwsUd9FE1Kwn4uGO2/11c22MHPy58AUtlHY9
 7e4R27O9k27E4X/lyPFuS0MHgyzZhSZgKXPWIFOFZzfZOw4qt5jI/rx6TiQ/fPaa0u+mMTZIqXC
 shdL2gzqxC1GPmfWYJ53oK06zTuYTERAJFu8OIsr1VqZ2RqPx0ZIQl/O3H+edXtpXJUFtz9j0PM
 7ZAL8pH8CKXpCCMMIlblDIKcE9srfNDWWt/GCacJsvX4Qf5mlW2/NlQ86WJVvBieWLI9I1YbL6M
 GxWRy/zubcB2gy4gCvTOJFgoLi5G/rQfAU3dkk/tPJHgHJE3XNtDh3Rks9xXOgFBMbckNWzgflc
 qDI815+/PlcTXy+qEBA==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b22748d cx=c_pps
 a=78/F3YNzMekUCeQDO2i9lQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=QyXUC8HyAAAA:8 a=gAnH3GRIAAAA:8 a=AwgszGiu4DUZJxtr1TQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OdSEDSr9rEUJPLWNZFotenOwKu60MzDB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

The chip info is looked up by indexing the chip info table with the
driver data of the matched SPI device id, assuming spi_get_device_id()
always finds a match. That is not guaranteed, e.g. when the device is
bound through driver_override.

Store the part name in struct ad7793_chip_info, point the SPI device id
table entries to the chip info and get it with
spi_get_device_match_data(). This also prepares for the upcoming
firmware support, as the same chip info can then be provided by an OF
match table.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index ea1714cd973f..3d81ee4e1347 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -140,6 +140,7 @@
 #define AD7793_FLAG_HAS_BUFFER		BIT(5)
 
 struct ad7793_chip_info {
+	const char *name;
 	unsigned int id;
 	const struct iio_chan_spec *channels;
 	unsigned int num_channels;
@@ -675,6 +676,7 @@ static DECLARE_AD7799_CHANNELS(ad7799, 24, 32);
 
 static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 	[ID_AD7785] = {
+		.name = "ad7785",
 		.id = AD7785_ID,
 		.channels = ad7785_channels,
 		.num_channels = ARRAY_SIZE(ad7785_channels),
@@ -688,6 +690,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7792] = {
+		.name = "ad7792",
 		.id = AD7792_ID,
 		.channels = ad7792_channels,
 		.num_channels = ARRAY_SIZE(ad7792_channels),
@@ -701,6 +704,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7793] = {
+		.name = "ad7793",
 		.id = AD7793_ID,
 		.channels = ad7793_channels,
 		.num_channels = ARRAY_SIZE(ad7793_channels),
@@ -714,6 +718,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7794] = {
+		.name = "ad7794",
 		.id = AD7794_ID,
 		.channels = ad7794_channels,
 		.num_channels = ARRAY_SIZE(ad7794_channels),
@@ -727,6 +732,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7795] = {
+		.name = "ad7795",
 		.id = AD7795_ID,
 		.channels = ad7795_channels,
 		.num_channels = ARRAY_SIZE(ad7795_channels),
@@ -740,6 +746,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7796] = {
+		.name = "ad7796",
 		.id = AD7796_ID,
 		.channels = ad7796_channels,
 		.num_channels = ARRAY_SIZE(ad7796_channels),
@@ -748,6 +755,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7797] = {
+		.name = "ad7797",
 		.id = AD7797_ID,
 		.channels = ad7797_channels,
 		.num_channels = ARRAY_SIZE(ad7797_channels),
@@ -756,6 +764,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 		.flags = AD7793_FLAG_HAS_CLKSEL,
 	},
 	[ID_AD7798] = {
+		.name = "ad7798",
 		.id = AD7798_ID,
 		.channels = ad7798_channels,
 		.num_channels = ARRAY_SIZE(ad7798_channels),
@@ -765,6 +774,7 @@ static const struct ad7793_chip_info ad7793_chip_info_tbl[] = {
 			AD7793_FLAG_HAS_BUFFER,
 	},
 	[ID_AD7799] = {
+		.name = "ad7799",
 		.id = AD7799_ID,
 		.channels = ad7799_channels,
 		.num_channels = ARRAY_SIZE(ad7799_channels),
@@ -809,10 +819,11 @@ static int ad7793_probe(struct spi_device *spi)
 		vref_mv = 1170; /* Built-in ref */
 	}
 
-	st->chip_info =
-		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
+	st->chip_info = spi_get_device_match_data(spi);
+	if (!st->chip_info)
+		return -ENODATA;
 
-	indio_dev->name = spi_get_device_id(spi)->name;
+	indio_dev->name = st->chip_info->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = st->chip_info->channels;
 	indio_dev->num_channels = st->chip_info->num_channels;
@@ -830,15 +841,15 @@ static int ad7793_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id ad7793_id[] = {
-	{ .name = "ad7785", .driver_data = ID_AD7785 },
-	{ .name = "ad7792", .driver_data = ID_AD7792 },
-	{ .name = "ad7793", .driver_data = ID_AD7793 },
-	{ .name = "ad7794", .driver_data = ID_AD7794 },
-	{ .name = "ad7795", .driver_data = ID_AD7795 },
-	{ .name = "ad7796", .driver_data = ID_AD7796 },
-	{ .name = "ad7797", .driver_data = ID_AD7797 },
-	{ .name = "ad7798", .driver_data = ID_AD7798 },
-	{ .name = "ad7799", .driver_data = ID_AD7799 },
+	{ .name = "ad7785", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7785] },
+	{ .name = "ad7792", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7792] },
+	{ .name = "ad7793", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7793] },
+	{ .name = "ad7794", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7794] },
+	{ .name = "ad7795", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7795] },
+	{ .name = "ad7796", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7796] },
+	{ .name = "ad7797", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7797] },
+	{ .name = "ad7798", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7798] },
+	{ .name = "ad7799", .driver_data = (kernel_ulong_t)&ad7793_chip_info_tbl[ID_AD7799] },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad7793_id);

-- 
2.56.1

