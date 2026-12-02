Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231221;
	b=O6qDimN+dFmrr3S01mvPCjCtL6goTwZeqBnD50/kB/UzvFpyhIyrSHQRTAUkflCgt+CF
	 8QANkqdWunJuDtDLqoG3fTBJFzBSPW8xX0zhZrNL74Uf6P359pHkWCsq3xcVF36HtTR45
	 C+BhUUTBBlXfz/UBr7rvNzS12Kf6ijja5s0gxTHh9jsjI5jUWrwb4Xwdcc1nH39e19hWx
	 yhnqMVO/KWrGg8BgQZmrIAKL5Zf51UIAviHTynXFhLogNtuk0n0HvHfjEp91mvnl/Pn/9
	 M2IAJ1jOpgJFbnW0QZ5l2cOXmRkdTM4H12BtqhLoRPV0gdpuKUqrgjlo7LS3WPr375Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231221;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UhruXFZBajrqxOs7F73L9A3yWlzpMSFcNj6pfKikE5E=;
	b=zPbP7yIRjtdt/doaxViL3gg7aBb1y38CGm8VmPEkgh+taNTr0F0g3vNdPm73s8a+hE2t
	 KbGvvJ9EirJmqqvFiQML6QCTFTmqGh8EdkWE+YUgrodp47UnQSwtjXj5E2HVsovyl6FNY
	 VHKWUQ3Kg61sBiIVaapU9yaNH54uENtJSlCNWlYlpjq3zAw7cI80CFjU9mhBLJ5CUfPTW
	 vEp2KEV3pMruQKgj4NPw9Kgq8XpOPZN4ENpACSWZMPus8a+oqtHT194j0EcCMMtCuDsNW
	 VPDZSl0WIkgcLcGL2PDxVShp+aADG2RD1gTgD6qdQe8cm33b2E1PfTExT55HXYCWTDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=c7TWQQ6x;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Cw354H4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D186B606A32E;
	Wed,  2 Dec 2026 17:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D186B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=c7TWQQ6x;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Cw354H4Y
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxeYp1405492;
	Wed, 2 Dec 2026 12:06:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=UhruXFZBajrqxOs7F73L9A3yWlzpMSFcNj6pfKikE5E=; b=c7TWQQ6
	xAb1+f/a01NDY33ypy0zmNHFcRh2v6uQzyb0GnHw6b7rxNtN5aq65ZrwNytAa/AA
	Tj5tucT3wA+Cd5R8CUJ6r76YLYLmt9FssH37DU3CAz9FEU9wZDFZfKHZCJdaDZbG
	FwN1LS9RONNwuHm2m8Hxn0asKij3cpV2WwjLd49LM7fig03xZYLJ37bEAl+uPvOj
	3lmUwcAw+uA1Z8SFQUlQ9yoow9JkI69s0+ZBEyIxs5SQ+R2m2+bFKkFdwx98spT8
	RcXAvmTICaEvPfhlZ9gOIM4ondk3Q2XRk4HlR/vD40Kqh5orkSbXCj5At3Nkua2U
	ZHnfdg6eH1IrF7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=UhruX
	FZBajrqxOs7F73L9A3yWlzpMSFcNj6pfKikE5E=; b=Cw354H4Yszj8Q4hTm5Ea6
	zvddbhZE/pSVTtz/cek2kYAJhjwtB9FfR/Dy6hvVMhtfqjCz4BEsbnmO8eFwT1U0
	1IP9hTBcP36HIkpw3W8jzUjUKy6O/mfbAPBVockQpnTzNInc0cXdfH2Cy0rNrw0q
	0IAiad5u0U4NU6vQSuqZwL50ZNeSV3KnLhQNF7egTarn2iJTN7mGFC++9p61wMaI
	nivPK7LTQkwEhnU2uqpbOg6jYpEhsi05qwq4922qosaDikNXEW3MKdSqUBOKD4n0
	0LNnqEFHnDmQ00Tz6D6qGxU1qBaobKDZZIr3D4Erp7DKPXg2WQpte8iI9HnFJ1X8
	A==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011028.outbound.protection.outlook.com [52.101.52.28])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9xm7f9e9-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:25 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IRDRUEuAy9ni+mNDYkcLvqiKMDqxcxdfV0/ijVdcdZWBa+Jxe2nYeWS59/RM0Rn7BFHv6tXXkRGeA2JU6H7UedLNw1nCS0NTO3QhCLNQe/ZTDmJEeFsSyCULGtfsU4BQTDLHFpzBMZmVC3bXxtoE6L4hvQEa9KmSmOCQC5PuROJWRe62QmXypH77HdfD9RZrhrt0tAw2jZ1PBB7FklkRJsr7RlS6N1vCTS6FupoYjMUNMl5WM/DnWYtTbTs3EHUpl4jwy/Q7TDS9ucz9uUdYgAaz7r98Age71AMPyPH9i1pcTMUn5EZKd7ACCJRPu8zzvuaJYb5HhgkCSxTqu56x5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhruXFZBajrqxOs7F73L9A3yWlzpMSFcNj6pfKikE5E=;
 b=C0RpI68ToGKaXs9isuPus9ginKdiinw4CHrPgyHN0qJGDm4tuRYlnqpX5URnQhbhII9Uf10wzv8JZLi2UJPe7qKVr2DxNKmovDUVO5nxm4prtD1+NCF5lZAWEeUq6bVOtaj0s8J4XTtiFPk/FdxtYqttWBN+yH994x7VUclI2GbXftrNtbdtaBZ8rKko4d5z4Corv4aDCzucC2N2s05b7JPhgcjJ4NTnwCdOA6iQkawGiaVajHGL1E0eeJ+i0vLAqR7R6K2Wd9l1YunStNZ362xcMm2dxrDq2ScZmVpSAl2DR7cChf/DS7DhlS9s/gcTAL0alL3TW5DOKbnhXgIn9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DS0PR03MB7280.namprd03.prod.outlook.com (2603:10b6:8:12c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:06:22 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:22 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:41 +0000
Subject: [PATCH v2 09/11] iio: adc: ad7793: rename platform data to config
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-9-0fd64abe73f4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=6074;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=TczMSuZjBChSVIF4l1qTi0BxV2HtUg0VeVi7acZEQ3c=;
 b=jav6CPEz4nQC3dB37K8Gl5AcSMO8775f/NkyvRizBR0bi2RNXqd90NE+mSbUwWs2tc6hyCl1b
 BUGIOmuq6mvDuAQGRGxS59IH4JU6rP/88SHbp9dzi0xn4NVXZDxELQU
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0028.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::15)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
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
X-MS-Office365-Filtering-Correlation-Id: 5e521b44-3c20-4b58-3404-08df509696ef
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 IWG7Kd0qL63wGlHfuM3TVEBhiriq0o3jz+nIWFlS3x6a0K2MK5dFdnPNjm/OyeUlVTpuDjqQRUL+75KjQOTiQUmI6O6phAf/eC5/NwtqVbFy7KQdYAMzaH4nlOOnfbmj73DZXIEIwmOWBxqE72qGB2Tahq/6MV3w5FZNFjajHZ5famkibZizrw1EaH3OFsfNZUqL+gUbQG6xTBSi7AHQyhVy/YfLaJL/d2VN5BKHAoQXQYzqoopUryRCkT+IzF77w37s9pSSOlV/JEVcjNkwMfhMeEzynnDn3sFPEqLr89LsWxBUbVoZFKr7Lmn+78tYb5UKZ2k09p1bypzoaJ29Tgb21/oqwxlehl6HxAEwzBARSSeIGyUet7rrvk6DNv8eL/ibqMBgEoiRTtAaNCvYD0LcTdiRmFA0Y9AjMyb9EFCLCuT8R2DSoYC8rFK/sbKQIBcRZqfhzKJKT+2SzzQrTRe56UG0F4NG2g1W0hEKmlwU3luxBaKUQOOzfd/71A9KDv2Z72JQ0TZFg6WL0A9f1THeqPAfcNqihFumzDvtURK1XuPQXdDlLJfqZ7rHt5C1i7eLzBZhnxkySzgLnKC99s9iK/SVOz7F2mBx6iYJBtzk7BPb8eafmtFJAJ0sTl26bnQUmU/eKjGozrnZX8EO619prC3awPCH7qCYfRIbia8=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?UjlGNWNjVmk2c0x2bkRDOHRMQnpuUUdQbVBuKzcrd2VqMElXRW55MVU2RXRD?=
 =?utf-8?B?cnBLdGxpV3N0djMwNkNCeGRYdzU3cHFNaWhla1BXcnRSdGMxUWhoTGFrUWh4?=
 =?utf-8?B?ZXJKQTFPK2czclFHOGpvSTMvYk9ESVlxbWpVakNhT1RHZWZSbm9hUVhCR3JL?=
 =?utf-8?B?STZuVU8xRlc0ejF1dlFnNldueWpFd05zWFhLS3NrN2lvZ3ZhSTFsKzAvRXBV?=
 =?utf-8?B?ZERENXdsNG9iMTA2MnZKc2hqRi84eHF0Q3liN05SRkYra2F3R3M4ejhUWHNz?=
 =?utf-8?B?eXNzWSs2eHoxcXRJaENNcjVTeXRLVG8waWtOcUEwOWpEUDdHRGJiSk5ETWxI?=
 =?utf-8?B?OUxjYzgxTFlIbnU0NnZ0UzYxaVMzUXQ0bnBGRE1IREM5QnZIdUZNd3RXaGs4?=
 =?utf-8?B?cThlYWpJK3dJQmlJV1pacHpuaVhSUXhFaUN3bnczMlpKSVA3L28xQ0VwdnMr?=
 =?utf-8?B?MlE2SWdJbWw5S0lFZlNud0w1c1BVOGdKcTBsZ1lmT1ZHd09taW9BdXRTRHZk?=
 =?utf-8?B?d1FEM0dwM2l6Ui9qRTdDNVFGVHY1WlZaTERQMDVpSjdFcUpEKy9NNXBKWkV0?=
 =?utf-8?B?Rk9MKyt0dWtTY1Y1RGpyMDhPYWlrRjUycG1FeUJJMmhUc0tXeGdBeGpaR1pt?=
 =?utf-8?B?MlFLdnozVW43eHV4QjUxanI2Z3dmWC9IN2FRVUxKKzdzaDZNWWF5S0xya3Zk?=
 =?utf-8?B?bXd3OCtxbmdPL1N0aWVpNDdEUHp3cUwvcU55RE11V0psWGJ2YVZXNjZMbkIr?=
 =?utf-8?B?NXNUYXdtVHpDaEkrTGdySGJTUVJnaGVDRW8zYWtncHhTOXZvRnF4NDd5cHZK?=
 =?utf-8?B?MWRiOFJFZ05hNzhuUkNDN0lvbGwyYUd6aHBZWHdLTGpOeW9yOTZFWFNzK2ox?=
 =?utf-8?B?bWhUaXdzQ1pVcUJEU0YrUkdSREg1NWdnSkZxaXJrSXNmVk1FYXJ2dUZZeXpZ?=
 =?utf-8?B?aWVMUlJYaTkvazhrUExLeHM4TnRjOHhOa2thanVURXN0OTY0UEY4RTJwQjBm?=
 =?utf-8?B?YkhOYXpnV1c0R3NNTlFDWUs1cEJibWplTjBVYWVXc0FWbGsyOHkyVHNsVFlB?=
 =?utf-8?B?ZkVKME9SYmdwZHFqcWwyenNRZzNWOWdRUTZlREZ1WTRvSCtkTjlzeVFvOUNw?=
 =?utf-8?B?VFNCWG1kdDM3M3daVlMvYWdDaDBOaGlzelowVGdwajNzamhFWWtNRDF4Y3c1?=
 =?utf-8?B?SDIrL1Y5bVo3Zm1tUUFoWjRxQVV4c24zckVEVzREMkl6U1FzallTZDQrR044?=
 =?utf-8?B?UnJYTDE4MWpYcUQ3cU8wTFhhTUQxZFMwVVVKYWVwOWs3SnFoemtWZzdJRmVP?=
 =?utf-8?B?WHJ6RDVZZEJDaVVBY25rRzJlOVhlZDd1V2FzcStCUUE5cWhhYjZvcit6NlJy?=
 =?utf-8?B?Q1Q1eExMMjZFUVFTMS9rWS9HakxTN292ZC95WURUTmR4dyt6LzVzQW1pRjJ0?=
 =?utf-8?B?TVhMQWVES1Fqa09ZYUZRT1ptbVdBN3gyODI2YVNMbkFwL052SU9EYTc5ZlRP?=
 =?utf-8?B?dXB4MDhOS2grZ3BxU2U4QkQ3Tzc2c0hDbGJqZFNZMzVia0RCZll0NVlvVzdo?=
 =?utf-8?B?K2hiZDZNU3NINWpzcWlOdlRONDBNLzM4eXJ5dWRSN3Y5Q2tGZk9QVW9QQjVT?=
 =?utf-8?B?azZEZzRrQm1LWk5pa3NyK2tocWx2QWxmUjNqY1R0MWhBOHhYUSttTHFLVlQ3?=
 =?utf-8?B?K3Awc3lJc00rRXlhUndlRGp1QjI2TEpteFVoMlJTNDlCRHpmUkhabUdKSFNr?=
 =?utf-8?B?T1VFTDlzSVpBcW0yTVQyWFBFeHBDMjFwT2gwWmN0NW5rV0h4STNyS1lwNVhJ?=
 =?utf-8?B?RXFSK3ZoNVdEc1VFQUVQcWQzQnRuT1BUcVpOdWc5Q1VKNHR1T3UxZDZSb2ty?=
 =?utf-8?B?Zkt5bVI3TWs5TStmRGNzQlQydi9QazNvaFFFZGQ3aXZmd1AzMEtoS2tVR1Q2?=
 =?utf-8?B?dTg1cEFqSGRGSW9tSUI1Y1JheENScUV3SWVzT2xxUFYwSjN2VFBESitLT3Zu?=
 =?utf-8?B?SWNnb3hTZWRvem9TbkFxdGMwVk9uUGdiUUpkRWplK2ptT1FiaUxaME0xSDdV?=
 =?utf-8?B?SzZ1SnJiQ3JSVElRWlNLWkU0YmZLbGtwb2prSzlBbUswMURWeXFvTUllVGph?=
 =?utf-8?B?Q1RKaERtaDJYcHJUTWlwSlF1Syt4ZUJaNnAybnJGQ2Y0ak1yNS9OL2dRQzl0?=
 =?utf-8?B?Q1FsV0FwTURSczR2a2dQSTZnODJzc1lCMFZtS1BZdnFnQ05WVy9tSXNYdGpW?=
 =?utf-8?B?THlkeTVtZ1hUWktwakVPK3dSQnUxTGdGNzZ5ak9BbUtjSFVSbk1FVHdHdWZq?=
 =?utf-8?B?V09oMEpIbWdmWFMxWGxHdEM4ZjZhWnM4c2lIdnFTUlBIMkY1eTlIUT09?=
X-Exchange-RoutingPolicyChecked:
	EOJV7kcvV3rwqRjEQO6JJoc2u6lck5gI22p+xSbgl2V3EUhpXC0WIZ++b3sMqgxaWp4tiHgSdoGEfovOy9HTNtJi98Khus3VnNujeJvJgw37RyQblNWuDPf4mhji40KG6auFYAEvaRcXHUVnuihNe2c5kSp6dwdUH2LFuBF9CZNrSQaFHqTKshak3QxKeTM+84xVbHFw2WPQ3Lp1nEmV04ew++dByO/KulnT2QBZTFl5m2/XCkgJd2Cm0iJglVa7lpIM1vam5xFKIECwiruBT5BfvvIcUjUTalawuZdq/4+0TmpGUwstcIjPAW8Qf7LlUDStBvQYRODPeee31ymERA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e521b44-3c20-4b58-3404-08df509696ef
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:21.9676
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nqF8aIjnrN+IYbbSuT3KiTWwH24OheAYPyec3ePbKNJ9m3fLcD2yBZJSL2QftRHTN1aCk1/WeeAZ210VcMwtnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7280
X-Proofpoint-GUID: 1bJMljo3Azoe-JjH89zL0biHvcmrVbbH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX34ZkvNBwM0mc
 8RRZEnlP7XmW0qtAYq/BnWW1WbpArikcHjv+7a+7jccuQjVCRBVPV4QXh6z8MUC+43Xs7pTL2FS
 xBB/q/iSzHV2/GcBdwRXd9mtrH4j1OBjm3BfHITZETw9FqVTrZN1
X-Authority-Analysis: v=2.4 cv=FqiQbGrq c=1 sm=1 tr=0 ts=6b105011 cx=c_pps
 a=GsI8iPYaTsLAaW3Q0Q+aKg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=Q8-jNwgp-9x3E_6NlBEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX1CsSbRJ5OkIV
 Dr2AYRtUkoMUPBfuB5JyGYjzKapJSZAvdKgeVboh/JEfIw/5Bovp/GvO3xNhixrHTtaE9N9isgr
 4msMimbMvn5LtH+4RM/b1VSA75/7jwAPAr90I04ENoPV9/uD4QUd6DYg2GsoNDXKKkbULSHgRMm
 +/FMMvnboIEH0IZyC9EabOw3eNxkTrsYLS9X4MYgd2NaF32iB8pTAeIi5b98pyvk0UjbzQr+WiZ
 ZD3DCWFCgvN4J/la1rNAuUz3VKDRDKMLlAuU5oi2uhPh4ifXWrFGNI5swx35iLt+saia9OQ7Q5g
 5K64EP0mNAAGWepuWYZj1v8+SiBQQQGAp5SNvCyFrIF5+OJSTpPy5v4SikMBcpTH+1ZJd4ARCOv
 phgw6hrGHaH+BQsx7lQiMAr6JPpb0FnAipceZT3YkVkVnjeqFoNq5oPP5Fe65DA3wFxQqeg+MEE
 lVnOxuOuczrs09K8mAQ==
X-Proofpoint-ORIG-GUID: 1bJMljo3Azoe-JjH89zL0biHvcmrVbbH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 impostorscore=0 suspectscore=0 adultscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

As the configuration will no longer come from platform data, rename
struct ad7793_platform_data to struct ad7793_config, and the pdata
variables and ad7793_check_platform_data() accordingly. While at it,
fix the alignment of the lines touched by the rename.

No functional change.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 56 ++++++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 275ac576f898..79f8614e649e 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -215,7 +215,7 @@ enum ad7793_excitation_current {
 };
 
 /**
- * struct ad7793_platform_data - AD7793 platform data
+ * struct ad7793_config - AD7793 configuration
  * @clock_src: Clock source selection
  * @burnout_current: If set to true the 100nA burnout current is enabled.
  * @boost_enable: Enable boost for the bias voltage generator.
@@ -227,7 +227,7 @@ enum ad7793_excitation_current {
  * @exitation_current: Excitation current selection
  * @current_source_direction: Excitation current direction selection
  */
-struct ad7793_platform_data {
+struct ad7793_config {
 	enum ad7793_clock_source clock_src;
 	bool burnout_current;
 	bool boost_enable;
@@ -324,36 +324,36 @@ static int ad7793_calibrate_all(struct ad7793_state *st)
 				   ARRAY_SIZE(ad7793_calib_arr));
 }
 
-static int ad7793_check_platform_data(struct ad7793_state *st,
-	const struct ad7793_platform_data *pdata)
+static int ad7793_check_config(struct ad7793_state *st,
+			       const struct ad7793_config *cfg)
 {
-	if ((pdata->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT1 ||
-		pdata->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT2) &&
-		((pdata->exitation_current != AD7793_IX_10uA) &&
-		(pdata->exitation_current != AD7793_IX_210uA)))
+	if ((cfg->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT1 ||
+	     cfg->current_source_direction == AD7793_IEXEC1_IEXEC2_IOUT2) &&
+	    cfg->exitation_current != AD7793_IX_10uA &&
+	    cfg->exitation_current != AD7793_IX_210uA)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_CLKSEL) &&
-		pdata->clock_src != AD7793_CLK_SRC_INT)
+		cfg->clock_src != AD7793_CLK_SRC_INT)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_REFSEL) &&
-		pdata->refsel != AD7793_REFSEL_REFIN1)
+		cfg->refsel != AD7793_REFSEL_REFIN1)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_VBIAS) &&
-		pdata->bias_voltage != AD7793_BIAS_VOLTAGE_DISABLED)
+		cfg->bias_voltage != AD7793_BIAS_VOLTAGE_DISABLED)
 		return -EINVAL;
 
 	if (!(st->chip_info->flags & AD7793_HAS_EXITATION_CURRENT) &&
-		pdata->exitation_current != AD7793_IX_DISABLED)
+		cfg->exitation_current != AD7793_IX_DISABLED)
 		return -EINVAL;
 
 	return 0;
 }
 
 static int ad7793_setup(struct iio_dev *indio_dev,
-	const struct ad7793_platform_data *pdata,
+	const struct ad7793_config *cfg,
 	unsigned int vref_mv)
 {
 	struct ad7793_state *st = iio_priv(indio_dev);
@@ -361,7 +361,7 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	unsigned long long scale_uv;
 	u32 id;
 
-	ret = ad7793_check_platform_data(st, pdata);
+	ret = ad7793_check_config(st, cfg);
 	if (ret)
 		return ret;
 
@@ -393,19 +393,19 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	st->conf = 0;
 
 	if (st->chip_info->flags & AD7793_FLAG_HAS_CLKSEL)
-		st->mode |= AD7793_MODE_CLKSRC(pdata->clock_src);
+		st->mode |= AD7793_MODE_CLKSRC(cfg->clock_src);
 	if (st->chip_info->flags & AD7793_FLAG_HAS_REFSEL)
-		st->conf |= AD7793_CONF_REFSEL(pdata->refsel);
+		st->conf |= AD7793_CONF_REFSEL(cfg->refsel);
 	if (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS)
-		st->conf |= AD7793_CONF_VBIAS(pdata->bias_voltage);
-	if (pdata->buffered || !(st->chip_info->flags & AD7793_FLAG_HAS_BUFFER))
+		st->conf |= AD7793_CONF_VBIAS(cfg->bias_voltage);
+	if (cfg->buffered || !(st->chip_info->flags & AD7793_FLAG_HAS_BUFFER))
 		st->conf |= AD7793_CONF_BUF;
-	if (pdata->boost_enable &&
-		(st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
+	if (cfg->boost_enable &&
+	    (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
 		st->conf |= AD7793_CONF_BOOST;
-	if (pdata->burnout_current)
+	if (cfg->burnout_current)
 		st->conf |= AD7793_CONF_BO_EN;
-	if (pdata->unipolar)
+	if (cfg->unipolar)
 		st->conf |= AD7793_CONF_UNIPOLAR;
 
 	if (!(st->chip_info->flags & AD7793_FLAG_HAS_GAIN))
@@ -421,8 +421,8 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 
 	if (st->chip_info->flags & AD7793_HAS_EXITATION_CURRENT) {
 		ret = ad_sd_write_reg(&st->sd, AD7793_REG_IO, 1,
-				pdata->exitation_current |
-				(pdata->current_source_direction << 2));
+				cfg->exitation_current |
+				(cfg->current_source_direction << 2));
 		if (ret)
 			goto out;
 	}
@@ -890,12 +890,12 @@ static int ad7793_probe(struct spi_device *spi)
 {
 	static const char * const supplies[] = { "avdd", "dvdd" };
 	struct device *dev = &spi->dev;
-	const struct ad7793_platform_data *pdata = dev_get_platdata(dev);
+	const struct ad7793_config *cfg = dev_get_platdata(dev);
 	struct ad7793_state *st;
 	struct iio_dev *indio_dev;
 	int ret, vref_mv = 0;
 
-	if (!pdata)
+	if (!cfg)
 		return dev_err_probe(dev, -ENODEV, "no platform data?\n");
 
 	if (!spi->irq)
@@ -915,7 +915,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
 
-	if (pdata->refsel != AD7793_REFSEL_INTERNAL) {
+	if (cfg->refsel != AD7793_REFSEL_INTERNAL) {
 		ret = devm_regulator_get_enable_read_voltage(dev, "refin");
 		if (ret < 0)
 			return ret;
@@ -939,7 +939,7 @@ static int ad7793_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	ret = ad7793_setup(indio_dev, pdata, vref_mv);
+	ret = ad7793_setup(indio_dev, cfg, vref_mv);
 	if (ret)
 		return ret;
 

-- 
2.56.0

