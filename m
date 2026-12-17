Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519780;
	b=axx7h7HjT4VKbXDM+ZNtV7dg36Gf9HPv9P/ZHyRD1STPj2zJMXm7fryePYIBuMricR/9
	 +7aL7/s1R/8lxZ3eeV82ObfvvBew9I0Vj4Fe6pnqZJPSakat64Mpi1js8R0vAAVJBK/7A
	 afHuWq2U7Xs0qHweGdLXSLnq0RxUNg5BAqCkCsgx1Z62KRctjcFuVA46JQ9U1NO3kZ25D
	 sUDLfNV9yYaDfCavJ+Ccbdzdr9j/DNbYgdoSNTVQEUKpP48mXoaYzP0x08ZS2oL9tuGcT
	 WVjyWnvKVcKPLXgOhEVZ77pf3lr+ZBgdaHfSk9mo5K3F6wTGJ9FbQI5xmAnmdkPh4DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519780;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mZUzLHVnnzb4FLrnVsjWoenlPNDv5FfDF5w6MDatTSM=;
	b=WH8YbdGT+M0TKxiffGaEtD/lRvNzVrtCbZBmWRNUsZl0w/ZSPuHU+sxaN2wlP9wsLtZa
	 DQzkk6+2wIEu8wp0tfkjgjAOX69fFeLjMgX+YpqIoMP0ENFA4GYxgtHXJ0uDuhEbbEj94
	 yyaJ0lqs6xptDSD1C+xN7oRPKOh36VKw1dUUITASOZ0CF19iAIYVOdyNwXhHW4/8ufCWc
	 tDOsbnIH1mJhn+BAq47DwinmXyYN9cPuPF7px/rxbVOtS5D+3MdEFl5GQyje+Cl03/usr
	 8TS8nySFaKEJpZc5Z3ldMfHoi0U7nagJwYJW1dQEFFOy5IG4ZD4nHaiFsJcAEp3jp1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UbINAvS0;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RrxXK0Bw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373AC606A32E;
	Thu, 17 Dec 2026 15:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373AC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UbINAvS0;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=RrxXK0Bw
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBT1WT726953;
	Thu, 17 Dec 2026 10:02:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=mZUzLHVnnzb4FLrnVsjWoenlPNDv5FfDF5w6MDatTSM=; b=UbINAvS
	06FZ5dEyKm+6mLIOWuXvgjudz8eANH8SGgOoEslry12rdYVU2PbnMNARxtMhbNmo
	lYpokDtRuhxFaoK0VZHyJY29l+izgC1KSXphbLFI3BrHK+Wb5e3bq7IsuI0QrOl+
	hd4uXIoGDnBWGz9KSHU39Zx0oXpu6TJidCxEFVxM/hH34noinYXYCYHgHnqEULz8
	dLfwEmutdsSaHPxcNrn3xyPJ8JZWALVse9VyCFjrulKWiC/muoKFp9gq5n0zACix
	ADs5NeA6FxDuzys9ZGJg7hVcqaVDg4ukAqAegmEj5/2n3jlwRmC9RGpQKXQ5exXu
	tdX8En9h/DXPhdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=mZUzL
	HVnnzb4FLrnVsjWoenlPNDv5FfDF5w6MDatTSM=; b=RrxXK0Bw2Rxa5TuGnBQzZ
	uFvX96DLEufk5ElFOlQ4v6AXa8wQ/Ijmmp+9DV5ZYOuodTeC6fBFkNdisZbby3MP
	/p3hpAspIpfH9B3szJXxomrJyvz8gr2bbx1+6Y7uZnaJgpqNc3SG6yCW5WYAc8VA
	hnMl5BB6x6oFGvrLabxo+QtGYjDaUN9FkWzy5mQCwm2aH7XuTXgOKF83eAxdXwgv
	aAW/Und8XH+ef66o1PEyIXTPO9EBXXupTryhPZseQeGX2k8VgnJISqKaoCFYqwNj
	vpcKZ9A8HqQcCwPeIqnbx3H/VRrqUQnhKIXb27l3YQxVu3r2aQEbO2gfPuXM/F7h
	Q==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011026.outbound.protection.outlook.com [52.101.52.26])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkw1xnnu3-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 10:02:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lsdHIc07DMTDHDhgia2D1YyL+gN0CAYDrWuINzu0fvnioVKnsG5pBruNDPCWv4/jr57OpkfSVVuYuinMRSlsLebASKlSa03chm4DIoowj7NULafNcCP66AiAM4aUWYjfk6RLIyjMfMuYhyyFkwO6jmWuktwpC98pyTxGs3n7wfnwFi0RJTgn8wg4GjLuv3mSx60G/OEODWoDLux1Nj3w1rcZPf3F7O448myOewcXXiaYZhCz6vxFisNOrUw7TK9/g90SmqVBMEpWDyBb0+uS+9mXa4NfCo+xZU8UEuoVX7pPE/28O0KVOkibotz7HW9K0FYgfd8S9Y/bfgwUSWlWjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZUzLHVnnzb4FLrnVsjWoenlPNDv5FfDF5w6MDatTSM=;
 b=FYdsnZcFEoMZtjJxNnvUQX4zxzbPWrN8y71P0LX2lpqFQbLgEvs983rtEed98w7RXTwJi0cYQmLHWOtpfPohuyLzkSAaGt4DfzUp+cLAbJy5hTOWKUbE9EKFb3M7dmEZMq0XMZWphbBGLPkrdMcVGb4LLJB+M9vtt+PTfAp8VOvvjtIAa32QdhpZfIFD48d7i1guxz3vcPMHgXhIdciQ38Fy1prrjjw6JLhbh9A1B71VsewPilGk2Tj7eUISHlvhxDI3uhQXru/d8UvDi5SrCEGVMjOQYcYzQJUDb4U5D0O2SxyQ89e05eyhi9yhOZDgtb+VXxLSywtaUp3dxnwGSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by BY5PR03MB4999.namprd03.prod.outlook.com (2603:10b6:a03:1e7::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 15:02:22 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 15:02:19 +0000
Date: Thu, 17 Dec 2026 15:02:07 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Joscha Loos <j.loos@posteo.net>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] iio: buffer-dma: reset next_dequeue when buffer is enabled
Message-ID: <20261217150207.d773ad75835c4f47@analog.com>
In-Reply-To: <20261217140919.3562632-1-j.loos@posteo.net>
References: <20261216143346.f960468d65d8c272@analog.com>
 <20261217140919.3562632-1-j.loos@posteo.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0156.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|BY5PR03MB4999:EE_
X-MS-Office365-Filtering-Correlation-Id: 2faeb2de-893b-4f84-6285-08df5c4ebf19
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
 GlNBdl4Qbt2b6WurHs0BwRo7VkDrivv+uePcAQPhzQ7hQAlFRZ4G8g/qEFy3xmGlzfCvRPkdZQlbBtmmWG7yn+mjfgAV3NCPNIeBWbYmrAvmjnY5XeDKcQJDw7wCqXVzsRDjcjc2Xrf2EYWBcG+4JqYLO6UlHb+fM69NeesNWdaQgQbGwXv5TqfyveXbePCV9OsBRpH4oTPLeaGQbqRv3xegskcqD6oe+q0FcOnj/nYgBJrvHTQGYQ45WTkM9gdkdm2pmLW8KsJ2eV1DeY0jABp77EONAy3EJ8Rv3ScDZEYdA0Sx4fG3exwHp+dg2Km66vLfCantyh7w1f2uGFG40DOwVjEf2RGUtj9PJ2dRF+WA/VhlGnYdSyr2a9Yxb5TYfv6eDFSxqRoKNe6Zt/q/FV/AWSCjcdvkM2/C1T8SOV+vVZ3RfC67LiG0PdiFydmCxk2ppanDvMndq8N3UvXp2OdwzagKeq8Ia0RFHv38141ZDHO5YXLPffaRIX/N4ijw0Gf0QXqmah+fm3wippSKHcsV68fCpmqU1k7KgnOZsxF1DK1A4uapKhFFcPcKDzHcTRaabcdu5qn1Gupc1aZHfWzhvANhbFBw7YzpqCtioHZqwXTH1+I4B362aew2r+hpkMsATV3mk++xXCRyQa/jvsgZFBYZ4qrxZ6c55SiPgtk=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?QUZReDgreE5uZjRvVHdneWozWmhDUGlTLzBYYVUyblFINU5tNWxHZDhtZS8v?=
 =?utf-8?B?aTdGVkVSNkhaMmJrclhSWUM1NFdYN1dmUUU5ZVNzNit2VDJOSG1VYWZEZDVJ?=
 =?utf-8?B?WC9qQmN3enN2UkJVeDdOZXgrTlcwU0NGUXVEb2lkN3lTSGtvRSsyUkFWSHpR?=
 =?utf-8?B?L2VIclJmUFVrdzdmY3hrV05TZHZwUEsvZUduZEJLbjNwU01JTHM4a3phLzlI?=
 =?utf-8?B?RHE3bWFkbHcreGpnb0E5QjdqOHZWQUU0OXdvS0ZXTHo2VFBWQ2JOWDRidUJh?=
 =?utf-8?B?SzE4VGl5d0d4aWVWcG9jWXVFZXhJcFJvTUFKVUhPYXdPMU40RTlDdmREb0hi?=
 =?utf-8?B?bXpIbXJ0N0x4R1BTaTc5eHdGTkx2bithTGFDVXhzZXRObGV6NzJEZERISzE0?=
 =?utf-8?B?eVV4SlVXaE0yZEVTZFRKTUU5Sml1VHgxQXZtckJ1Y1laNXY1UnFsQmJ4YjVh?=
 =?utf-8?B?NGRxZWJZWFhnOW5GR3IyRUdMVytGb3QzTEFqV29QTm1yRlBTUE4xQjhwY1d0?=
 =?utf-8?B?bDN1Z2E2UndueVA2Z085SHBBNXFYVEYzWjBVM3FXeEV1bTZ4QmhNdEV5WUhQ?=
 =?utf-8?B?WmFzK1Jjcy9ieXF1TUlYNFF1aTFtUGp2Wm9RNkw2WFl4REVZTDhQTVp2N1FI?=
 =?utf-8?B?T05XZ3FlOEl2QkEvejFJMlNjdE9FR1BNazlhZG13SThNWC9CUjNuaUY1VW1D?=
 =?utf-8?B?SlUyRjgwM1Exc3Z5OGtNeGZIUng5U0EyZ24xYVZSVlpINjVsRFhsR25LeU9J?=
 =?utf-8?B?SVpOS01MY0JYV2xIbERFTWMzeEt5TmYvcTM0VkxaS2NOQ0lRUXpPcUdCT04z?=
 =?utf-8?B?bEdYQzZlZ0pRQ3lqZUVUTVpHaVBQeXFwenlodGtFcWZDd0dnU0FVelg5dVBG?=
 =?utf-8?B?RnY4L0toRVVwWHVCL3JQc3kzT1FyQnJoOXQyNXhNUFh5K20rUkFhRDJ2SXh6?=
 =?utf-8?B?c3ZEaE8wTFFpMWFXRjc4VHAyRUtjcjZaVTNlNVJlRFFWZWRCWWV5dTk3UTBw?=
 =?utf-8?B?SDZuN3pSZ0Q1RzRUOE1aSDV4VjBBMVBra01yQ0RXVFlKRnFVaCtWL0lDdkhv?=
 =?utf-8?B?T3FPNStOeVlIR3lkSUNXMUJyaFpycXllbVQ5WW1CMHU2TW5BTUFVQkcyQk94?=
 =?utf-8?B?RmxTZm1vRkRXcFFvWUlqR3RkMzZhWndwOWdhekgzNGFOTlNyK0M1UENwQ3Iv?=
 =?utf-8?B?cytwL3FFY1lOam1aR1BZQ2xPNHc4OHRoWGg0eEJVRW5ONXBuYTMzcjZrYi9M?=
 =?utf-8?B?MjIvc2ZRblFqNE4xeEUrYXdPYk54V0p3VVBwcldjMXlDRk14MzNuOERFYUsv?=
 =?utf-8?B?RlRBbjlJMWVqQ2ZUUlE3cDZReUQvVjlSSVVhRm1BdWZIa3JkR2JoOXgxVmQv?=
 =?utf-8?B?VkpoaHBtTENGZGx4Y3QyZVcxRndxeHhOcDZRTDJ2OE1aWVdzWUhDUFRXK1hk?=
 =?utf-8?B?WWlGMW5taGVwMmtRNFNnYmF4YURsRDNxekpLVG5zU1VRZ1dEOHNYRENPbk53?=
 =?utf-8?B?YW5zdStCWVQ3Q3JmMERBQ3FmMWlBSDlmclBvYnA2VzVQWUkrODJKK3VSbjM5?=
 =?utf-8?B?dWp3MWc4N3gxUGV3SURxS1A5OS91Z3ZEZ3M5RXFkNTZKMlRCS2RCUjNzU2pB?=
 =?utf-8?B?R0U3Vks2eE5pV20ybGM4VXU4cy9EdkszWnEva1dhQ1pVVk0rbVo5VXNBUGpB?=
 =?utf-8?B?N3YrbG0yOTZBSlFYbmlPRERPQ3diakRHdzFaelFod3NINEVveDQrK0NMTmE0?=
 =?utf-8?B?RXhmZ3ZpQS85TlNlQ0VrY1ZaNnQzR2I2TUFoRWZsTlMvTDcwcGVEQzNXWXhF?=
 =?utf-8?B?NlQwWXU3NWgrWHJuSnlOd3AyTVliQXh1NmdHMldCMis1ZUVvOFZjbmtsbmxn?=
 =?utf-8?B?dWNGVE0wcDJnK2VndWFxdXF6ZGltSUFWY0FCOUxaazJZZzBIeWVvbGtGV2Ji?=
 =?utf-8?B?Q2xvRTJwWEpEOUk3K09xY1ViM2ovNmdVdFVEY3p6VkFZTHpHcFFGOGg0WFJZ?=
 =?utf-8?B?S0lIV3VNODk1LzJTOCtHY3NyQVZNTDExTnNhTlJ3NE9DZHEvOTRiY0hXQmll?=
 =?utf-8?B?U0FHV29uN2ZSZ0dkMVZoZEluMmpvQjM0WFprVkxvVVJBUHhzcDBPV1hzeFY0?=
 =?utf-8?B?dFZCUHluMkhXbmkxaXBQakp0RjVUcTVlbXpIN3NaTFNyakFWVnpMdVRsaytD?=
 =?utf-8?B?b3Q2REFvQmRwemxjQnR3VGt3NkhsSnp1ODM3OUdYaDYyWXdheHNnd1kzSkQr?=
 =?utf-8?B?T25Oem01d2sxYzdFb3NIcVFtNXR1RkwwbWh3OHdKSklOZjdMK0NHWkxLQUJn?=
 =?utf-8?B?WnRQTHJTSUlWc2ZFRW5sK240blJodG5sY2twcjZyeEFDTHV0N0pHZz09?=
X-Exchange-RoutingPolicyChecked:
	L3ccAc/PIEmTJoHFnutUMlwwhiyurhl+KhnAx9q/2oSIehPOLVyqXB77MYW8Rn4ang8o0d0OTpeQSIbzZMomuQKRrxtDvU7SGng+RMYO0pO3LuBce4U5CsCDf3PTzJQBgro31akCEYe2uT7XUyB0bbBeIJpLU6ERjtzPGuD7mZCUpkpw9hwSWuzCYJAS2ujX1nJ/nPj3wuyyis0qTGeFVcXr2D1YAUdfXbve1FiKkDQXPsfgyZmgL9e2dxbI6rDr71daT8tgvyOywNehrF2DZFVooawPr5q8/6ZX8z+2JGuz8jY5lpqHw3Fl8MyYgD/upRWsJ2JbEcszZs4Rkr8fmg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2faeb2de-893b-4f84-6285-08df5c4ebf19
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:02:19.4734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iLFT8yLjdVtCIDNwK3CVOhHgOv1LTKcNISB8J5Deo5PjoVTWlovVzYOt8xFKcEb5zZsKhYVgp1tG3tiNnW3/rA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB4999
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX9jfZnPlXWsTh
 sU351UIX717jspo6DqU0NUTbs3nMPYi61hj6QYsNiZ1GP7lt4APWlFCdR5F4nT6gBWNJ/emIOnu
 4r3MjFFChWfWUXbx2Iqc7XT/PV0EBxXxqIg6xmxW4pYc9NMG6yv4ZL3xh7pIR/jGCMsvY0pTO0E
 cPKQBc9yjQRXNxsbPskxNTLixCdDG/02U4TtUYCAgpPJbhIHO/vgwbezqI5w9cRXDmBZxvju5DP
 DcRIMbaMRm0/JjUJOtYyiBgbs8OQSEKaqpynznv0V+Tx6x63Fo/1aSfMTR6pvVbdFBf57AQDNCr
 n/PJ2oZ38GxUlHwBvh4EQz49i3/WmNfIwix6MqGchWQVnqTysGKQBqk+Ci/JZpS3xxsjcWfnsSG
 EtPtKp71MxZHlGpztej1YGnr75fC3wVOCCeNWOYtDuNbV6/eb4JubC7U4JxrKOckWnZGiHzruB3
 +LeavMO9LqtAkmqnQmw==
X-Proofpoint-ORIG-GUID: o_gJtiopK0Z-ks2danEQt9akuIES24kY
X-Authority-Analysis: v=2.4 cv=Yv6a1IYX c=1 sm=1 tr=0 ts=6b23f986 cx=c_pps
 a=hWS9KTtKglmM4LJ/Q12dcg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=uChsZFC9AAAA:8 a=dVL8N-M866okDdK-sPoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ULtXvzFHYWHLyBAuiDia:22
X-Proofpoint-GUID: o_gJtiopK0Z-ks2danEQt9akuIES24kY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX7rMbGfPh9ddv
 JADtIInPhrOtESHyKhRdwX3Bm0Xs0/DmrI7bp/sl8FBwgxn8qbOD8d7AQ3stGfSBLMY8nJkQw/5
 XowYC1OwefnJqJVZaYW9yrTY478gO+sQAN/iXL9cBTRKM0aVjxg/
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 phishscore=0 spamscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170059

On Thu, 17 Dec 2026 14:09:33 +0000, Joscha Loos wrote:
> Reading an odd number of times from a DMA buffer can lead to a
> desynchronization between which buffer is submitted and which is
> marked as next dequeue.
>
> When the buffer is created or reconfigured,
> `iio_dma_buffer_request_update()` appends each block to
> `queue->incoming` starting from block 0.
> Later when the buffer is disabled and re-enabled,
> `iio_dma_buffer_enable()` submits block 0 first, regardless of which
> block was read last. The value in `queue->fileio.next_dequeue`,
> however, is not reset and therefore depends on which buffer
> was read last.
>
> As a result, if userspace disables the buffer while `next_dequeue` is on
> any block other than the first, userspace reads stale data for one
> block-read after the next enable.
>
> The fix resets the `next_dequeue` to 0 before the buffer block is
> submitted.
>
> Fixes: ee9ec4904695 ("iio: buffer-dma: Get rid of outgoing queue")
> Signed-off-by: Joscha Loos <j.loos@posteo.net>
>
> ---
>
> > So, do I understand correctly that this is the limitation of the certain
> > DMA engine?
>
> No, as far as I understand this is a core IIO DMA buffer issue,
> independent of the hardware underneath.
>
> Changes in v2:
> - Reworded my explanation to hopefully make the problem clearer.
> - Moved the reproduction notes below the --- marker.
>
> Changes in v3:
> - Moved the patch from `iio_dma_buffer_enable()` to
>   `iio_dma_buffer_request_update()`
> - Clarify comment to better reflect why we need the reset of
>   `next_dequeue`
>
> Reproduce:
>  1. Open an IIO buffer, call refill() an odd number of times
>     (e.g. 5), then close the buffer without an even-numbered refill.
>  2. Recreate the IIO buffer. This reinitializes the DMA controller,
>     which starts writing to block 0 again, but queue->fileio.next_dequeue
>     is still 1 from the previous session.
>  3. Read from the buffer: fileio returns block 1 first, which the DMA
>     controller has not yet written for this session -- buffers are
>     effectively swapped.
> ---
>  drivers/iio/buffer/industrialio-buffer-dma.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
> index 1daac23087a7..7bfde79540de 100644
> --- a/drivers/iio/buffer/industrialio-buffer-dma.c
> +++ b/drivers/iio/buffer/industrialio-buffer-dma.c
> @@ -347,6 +347,12 @@ int iio_dma_buffer_request_update(struct iio_buffer *buffer)
>  	queue->fileio.block_size = size;
>  	queue->fileio.active_block = NULL;
>  
> +	/*
> +	 * The buffer blocks are inserted in the queue starting at block 0.
> +	 * Reset next_dequeue to 0 to keep them in sync.
> +	 */
> +	queue->fileio.next_dequeue = 0;

Not sure the comment adds much. Should surely be explained in the
commit. But in the code it feels natural given the initialization done
in the above line.

- Nuno Sá

> +
>  	scoped_guard(spinlock_irq, &queue->list_lock) {
>  		for (i = 0; i < ARRAY_SIZE(queue->fileio.blocks); i++) {
>  			block = queue->fileio.blocks[i];
> -- 
> 2.54.0

