Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231173;
	b=VCWoDCrQT4wENXxFvlPxhO+ty+KsFYnwkG+idx/USyfG8eZE0EnP/J1u3enp1jjtaD+M
	 10jHmGDufphqK38dLq4Ws6Ntsykv946HIa/IBXNOaRA1cpE/6jDQuru4sdd5cnqBIVZIu
	 lF4g/6p/X2q2UcG5CY6HmAhRli9F7KBhJtP71edQo+Cp52dOvndTshQPpclGpfAhVzJFd
	 A26xmqyhousqtZk36/2Y/zY83FcU6AULzrIST7Uktf0/5bIf49RuNgz8+uupQtvAvacYx
	 KJI11oJl+XenBwRWbHZcbXsEmMXRHgBZvzTp5tph0TBxXa8uA3MS2RTaXOv6OrhIXxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231173;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y0ZOC2yiKDcsddcoaC1PoZ8+fgMj/QrMIQstNhcHr70=;
	b=mc0bZHlpecpnxAsqdUyZrOzgs1zX+nDhO/aN/0SG0jfnVo5Jqv962SDZCTiaLr4NIrhl
	 phto+JiE3vitQjYdSwFIpR6S1zyZiWiWY099cvJl5T60IVGjarUDhvqn3HuM/noJcYpuv
	 x23pukthLUb9iEy3jmdgDaUPziL/+O9AaZGxYg2ifIMkLLxnbVKMs/Tlc0pf8cIgu6nSg
	 r6tcZmnHZj0h5G4syALq5MyoW8Yr1l5F7l5DyQgg3oEGbS3xKWk1wgP7foyDmHU+TwIg3
	 CnmSKC+41uANHbosEkf/EbtkfKShuvSiXd9Bq7tJipjc89MBz2uCoSE1aGV4P9AU+WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Tw0rkWeY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="Na//ipmx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE233606A337;
	Wed,  2 Dec 2026 17:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE233606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Tw0rkWeY;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Na//ipmx
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Gxt9L1555129;
	Wed, 2 Dec 2026 12:05:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Y0ZOC2yiKDcsddcoaC1PoZ8+fgMj/QrMIQstNhcHr70=; b=Tw0rkWe
	YNA3nNPP3AsseDElwtYE9hjARhqsX3eQVeWj/5Zm2fT5KgCaQeH+1JLOeC8yL5fN
	4UUz059+KTZ6Z5LSexRoHwILZAUlmKAsCsBfC9N4UfIxWPs/5b504qO8Tm/Sh7hf
	JbuOUmYV/cwTn3MBnFEzwSnHh14O168QuNbO6FjOhmZJlGbCsMZyQTFHjTgStbyE
	fSweGmv07sTguoR8lF1oX3S3vVFUSrIpM+ghjRgwev/mKxfAlDppbJ62qizZaBlL
	cfOZkAITUxRcSg5dEvdmORcYFns5HREFNT4Td2sya/tRTb6JJ+YGDZ2KrqBZjseK
	ZJoXGQZQOH8CzOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Y0ZOC
	2yiKDcsddcoaC1PoZ8+fgMj/QrMIQstNhcHr70=; b=Na//ipmx60y85IbCV/EHv
	b22G4MTzXl1oWjbqxtIzPExn8L1VLplLzsHRpqhXS1O0ROqSNUn5CsSU4bz6O4Uc
	pJpiWiWXnfygfSg3Odesix3//mKQ6dU/OWBxATCspTN5f0/vKh8qSGM/9rmMxvrH
	Isvxwliht+bgYGGptjqBodiqkbLcr/aqlOFchCDFDJNS8NtXgM50Uzo8GoW3P0rn
	+Wm9QRIqKS82gPnKMBcHYVX7rO6CAewiTy5tGJCqgLiSC8hXZH/Revd4pISCkZxe
	zULnKMyTJVZ8cjbs0Mr100DPL88sHXZ9TxmQOgtYmvkhE2WgURUCoiSv+FgGCmqo
	Q==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010021.outbound.protection.outlook.com [52.101.193.21])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a3c5w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:05:51 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uFDXtEPwqKYXqxSVJXsoKcoiH6gLf+AhqJjy4QJQ+dGh3h14QrR15ZVtCsNK+2b88jzVES/PH16IzOd0mm/u+WmUrLLqVtYIELhK7jcim295iiOWW0D8dc9GXRqk+QgQIEkdkrOhYPIFcMmKOsDgZRSANzgTouEneiKTDdbMmiHxgx218JcyfHtuhm0U5QXbD1Gpps8KKt+HSOoO5jW7A1TofqhrhGwiH9wa0Sc5DhKeF8SRZ1koTKDri8bxPPrmIsIE9lOUzpFME0Kf2MyPRyQdHRmqq7qcG9ynedSVjrC0Y8WNTRKylumMWEl1NNCBVYnfnZXUq4zvtvIwgMvBlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y0ZOC2yiKDcsddcoaC1PoZ8+fgMj/QrMIQstNhcHr70=;
 b=SvE+NfonVad+ObaFe1hlJi3n39g+n7k+7p0ldKLf8jARPtZ1YVBA24AkzIZ0iAw8rNrAzfoBeSIz0FTdwDgPJyjLvX0oUY1DjJcwqHFd+8lyKD9R6r1r1nQ8vj8peoUUy3UkY/zlYirmo6YHWcVbofXrGjYI0j4OIym7ApmfsDjehW1VJCN2cTXhQch8Cr0tJDs2pw+Avv8aW2eETu3jZrhy+90K2PFAg0yckYLEZiLy+QAjrDSVNY4ZJrOIEHTiugx+mPSBPfDAGYACpwaK2hoktFfeZDK44yAiH/VtuECVdM6jct82y5RdFBMTAA9TrLk92O91XdV3QaX11udblA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:05:47 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:05:47 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:33 +0000
Subject: [PATCH v2 01/11] iio: adc: ad7887: fix on-chip reference enable
 logic
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-1-0fd64abe73f4@analog.com>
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
        Jonathan Cameron <jic23@kernel.org>, stable@vger.kernel.org,
        Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=1402;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=u0QYQl9Z8VwOiL9iZMrfT+LfRG23c/PxYFQGDyp/RS4=;
 b=XgfXra10c6pm0fjaxXwoeJZt33hYADfiE0f6GC5wxOmSTj1GYBdatfeb3/2ttz5lkj/oRoM1d
 PtTUTGK2Cl8DE9sobmfUeptEnN/bAm7IXn5pV6bhCe74GkKM1vscsyK
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MR1P264CA0023.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::10) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bc1d3c98-b339-4027-7a3d-08df50968251
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 /H/4NMrBQx2CF33mp9HQMXngR+WD9tzP+hqKHoDWQ6clymkVTX0bBcoz+b3CU8/hKmO0+mxbMkdGEhxQExLxWjoVNkfYRU3lyGKfjVUZ+v5f46XRQeE4lxPWOnzWpIMEypAYSSdpphpU97NAEzOYz13gCQYFF5OBVwYzBGkImvgICh6oyCSySdcEm5Nx6fIT3KSsCbSTwIsePF9r4gdZLpnj7wEG49I0kfQAwYkCOhMbLHJr/bc2mnQnIsD33hzZQz4EdUt51rGlDYhbZwVYEs71wPZmhVZ6xIQA8+F1gQ4vwo9/ugqcu3d+5wjIGpjkgsZ2chxp6v0RjYHbiwa6h7X96Icui2shz8xc8CAYjqxd7y6NpNDUBtK6gwXMSJaDPQl4lIAdnt7uX+PIS3CXW9/8lX+zzkLT+8+YH1m67huKt3ZdVXJhqqb8Dd2mnVGDCV8Pq3GGdo3khMX/LPk4Oh1OsZnpOua6MVlnpfWi3H5sDH1+mGZpbxMYia5wXhXI7Cx7QCqZqE1yHhqFcJG1MHt/WDTQAOtwJn4APyBBiAYtwCjZQO5jAiOsdkb1l2xJ4ybEfsI/+GXg2M/00TNynPNE22x9P3FSatogfffuTOiu1CVBo50jhBU491xs/E4m1xu5HIwODkf+mKFnDolaiNWKL3suU+UCAda5+6QCWJc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?Z3RuYmtialg2YTVXNlpQSzU2ay9lK2ZadCtYNy8ySTV2ejlBMktyYnQxbWRK?=
 =?utf-8?B?dVU5cTdjQXJCbWExYzZENFJtTktqaHBuK1ZGbjQwS2IxaUF3a3RXZXFyT1Vx?=
 =?utf-8?B?TmJlQUo0VWpqZGI4Mys1d1EvN001Z0I4a3oxSVdDYTM3OFVSZWNib01aYkpQ?=
 =?utf-8?B?Um5FSURucE9weDhqWkdOTUQ2RXR1aEt5Umx2dWF2WXB2UE9FdHFxeU1rVlZ5?=
 =?utf-8?B?UWkyc2IwUG5IRjNGcFFKOXhwME9ad0Z4eTVGOUc5aGNPd2lqM004andyVU8w?=
 =?utf-8?B?TjNDUDZoV3lsT1l6dU15VGdvakh5S2tzSGpsYk5uN2xkekxZT2FZNFVXYk1o?=
 =?utf-8?B?aEptSlkrVmJlK280em50K2MvdVBESTRHVjFZcXRoSkN1VncyaEdTUGI4ZnZI?=
 =?utf-8?B?NkJLc1cwWDZZZEt2UC9BVG9sWXArVGlOYVYwWSthQXZkakFjNEFHRjY4NnZP?=
 =?utf-8?B?dktJbU1DVUJCVWJkemlhYzVSNnlUbm45RFVTVVFOZmI4MXR5QVh3RDhPTGNa?=
 =?utf-8?B?eGRDei9LL0hLNkNTUG5qUUs1QktLY3cyWTRuUDBYL2U5N3dlazhoTzBSLzFQ?=
 =?utf-8?B?MkxKWSs1UHNkSStIZlNJSkpocVBoUTZWSGE0TURuWVRLcXhGMzJ6M1l4RW1x?=
 =?utf-8?B?Snp5bHcxMVNrVXBYRmt2clh2aUg1c1Y4Zk4rNDdNOHNpRGNFOTVZT21ZNWg1?=
 =?utf-8?B?bTFpSTg3ek1EbjUvRWliK1V3Qy9kRUtvajNabEtPb0NpOTdzVmdzOUFVRmZX?=
 =?utf-8?B?ZnZKQTNmWmpqcTNYSmtEcFFtTEhzM0I4Vlk0aUdJa3IrQVJCTjVkKy85UjF0?=
 =?utf-8?B?dWNmWkV1VXlJQSt0aUVOQVpyd2RUR2NXYUk0UENMUFY0TUlrRDVsL2svOEcv?=
 =?utf-8?B?SUM2M1RaZE1BSWxIcmthYUhLdk5LQ2svR0s5bWxmRTVPckpUT3lxLzZESWh2?=
 =?utf-8?B?VlVsTWRlTjl6c1h2NG90dTh1cklzeVI1U0dWUWJ3OWVwRjVrSXA1M0UzcFMx?=
 =?utf-8?B?RloxS2J1WU5iTlVnb2l1dkdQK3pmWFpZM3l2T2t5NklLTWo4QlFHbi9pZXBP?=
 =?utf-8?B?VkFXSXQ5SE1hN1ZkT054R0krU05MY212dHp1QlpqWk42OUJQa3Y0UGpVcklO?=
 =?utf-8?B?MmZldTRyakRUbnZVMWNLYkZ0NTVLekxFR3pUcFlvc2xhVW9ScXozMmtWRytk?=
 =?utf-8?B?TEhGTndMK1NRM3l5aVl3TG10dGdMVU1Ga3UrcFR3YlAwUjV5QW5OSHdLcERX?=
 =?utf-8?B?aUJjMXBkSnVhNlJQcjFNSExRaGZiMkhvbnVQaHJlUDVvdVpxSmdlM242U2Y1?=
 =?utf-8?B?U2pBNnZkNlBBQVA0cXQzajVZcEtpdkF1eUdxNHhFdGZKc0xpTTFxVmNheDJj?=
 =?utf-8?B?UFRoWVB0eS81Z1l3eDdqb05tVHU3eG5PVVM4VGJtLzJndWNjRXlMOXUyUkNm?=
 =?utf-8?B?dGl2bFU2NlA4R2VDUVlxMi90b3dRUEFZVzJkaVl2T3BmeGtETzUycmdmcG9P?=
 =?utf-8?B?cXR6d0FZekdtQnV3YUpIczZVTmNyMmxGNHVYbjlyWWtsS1pOZFY2K29LMHBy?=
 =?utf-8?B?MVNBd3laSTJoNkNrTXVOQzhMbFVCRkNySkVFNkZQLzBGYmtENmg2elNpYTFV?=
 =?utf-8?B?cXlobzA1UTNDNGwyc2pEUkdkUUZlWk1lWlVaNnhmWWdoNXNvNE1pWnkrRVNh?=
 =?utf-8?B?WlpJMFlkTG96ZEhxUzNFNWluL3A1WHVNalFyRmszNWpXTzFRejZJVDU3blAw?=
 =?utf-8?B?Mjd2MVFYM09zSDdCaDBKeWUyUGtIaENaT0xrejAwOWdQM2xVdmdKTUg0ald0?=
 =?utf-8?B?dkk3UVVDbm5WQUlBUXhWK0R2OEljdktUdnlhckN3bHJRS3JaZzZEdjYzU0sw?=
 =?utf-8?B?VXc4RUFNeVpLd2k1WXkxbGJheFBtTDhFL3B1YXFQd1p6Q29FQW1JQjMzY0VM?=
 =?utf-8?B?d0hCLzV2clVTbUJLMnJWRjBaOHptYVpqWFJoNVVHOCtIQUR0bm4yOHRBZ0Jj?=
 =?utf-8?B?dS9EL3JkRkR3cnRudThTUDFFUUoveXhvbnlUemNibGw5dWNRaUVKUGVYN0xF?=
 =?utf-8?B?ekkwVkRwMFRzc3FWZmZDSHFlRFA0dVdoRzRYWnRVdXoyM0VLMkVmVHNYQUdI?=
 =?utf-8?B?bGY2amhZSC9JZ0x0a3NtQkdhUVlmNS9DRW9DdjdqUVNubDZPNnZCcG1jZFMv?=
 =?utf-8?B?RlpXMTdCTWptZkd4WXdCbWphR001QmZRM1VZNThsVjhXRFBXaFBvdlQ1eDND?=
 =?utf-8?B?SzVzUUdUV1RFVllDczNnUWVna21pb3NFc08zVlJTSFNxelA3Tzl0TlhGTHQ5?=
 =?utf-8?B?bCtoWmNMdnF0Mnd2N09tVlF6bWtMdnNWLzNDdnNqOGljaDU4bjg4QT09?=
X-Exchange-RoutingPolicyChecked:
	Bp6Xb8vWVPnNC5sXKud+hQTWHiQnd6CdxSdcR5qiuYhO4a0W2nlftQC8gOI+XJHE01ogMBZwZc/j9Eo8xQ+AnBMzmhgwv4jB2TldjYYWSoB1EierEwYa0QtBC40Jh4OmHrssWSF2ZRxyceLljoqYfFuxuG/RxUj66ywKO8S90FpQ8vgdk17+YYahvQSly3wzVVTwlNCX1d9A0vpRvT3noaESz2bNhmw7EGgOY4+tBIWrZo4eN4WKr7t7iIEqfb6vd9yzOtB5LKY0MZjRQk+9sbm4l8+T4O1HzOlS5j4zMMXfCtKJsc9NxfxXleAZ5R9QyMxORubSpH3UY6PGhRHGPw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc1d3c98-b339-4027-7a3d-08df50968251
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:05:47.4031
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QdqJ5ot6HMZQUgO7ltzKs12o6Yxyx/KOQoCrToRyR9v/E42g/+TtEZzts09hbfJ3yIEr9/Ibuf2Zp6bq8bIyBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b104fef cx=c_pps
 a=up4QpmAGzzRqrgyk5KT4IA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=SwZPq4ZGpETAgr4qFxkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX2Etdzr74gsfo
 iZnrNAPc9c7h48vm747HBalpEtuJrt3o6DEtKh52v5u4XHUyimXw4PGt4wAdor9BO4OWai0CxZK
 /GazaeU/xzEE9ZTXxwwo0FeZuZ16C6if/o5FjAKdyqXTYZro7jwqVHJ2BrcmQRMsj97dz+TijcT
 ZF0s+PPXCyFc5LhrAkrg09BhAiTCAO6PaeiRyLuF0nsUshwfGbU/eA9UFUKGdDAHd4oYSTd83xW
 gufAFFT8oMavcCz5IBmbnXMNM0mUweOL/Mb4xThC65EOdIDOAOtC594BL0aCyVeae+NQ3RHHkAv
 PSar0iBk3LN3c8Vw//jcXAf3VlyttcGiT7TnR7cgKuekVCvskcvUY2NK9HB4XM6BbMm3Fib3Vi/
 2ryRzZ+LKK/xgDOxJCRursP1BOQcwUcMtPKRH85GFNQkAetCF3rzSYFn3BySDDpyxeeFM42bzuQ
 I0uYfYWO+vnB3SJpELQ==
X-Proofpoint-ORIG-GUID: LxPTX_KdXT_OdMJ_BeABd1stdq0SutiA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXzXBqUsP83It5
 bnElNn0KEgagRat0hqtqNxfZi4H/T1jaCz4t6BuhezD4tZXdgC7roIyiFER4imIoInubs7Dytp1
 IilnoRpWiplnDLWK5vclWQILxqrJlYYvpzc+XcTxNRiCpFHpQcj/
X-Proofpoint-GUID: LxPTX_KdXT_OdMJ_BeABd1stdq0SutiA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1011
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020068

The REF bit in the control register disables the on-chip 2.5 V
reference when set. Before commit 5483b8d5015b ("iio: adc: ad7887:
invert/rework external ref logic"), the driver set it when an external
reference was used. That commit replaced the use_onchip_ref platform
data flag with the presence of the vref regulator, but kept the
condition as is. As a result, the bit is now set when there is no
external reference, so the on-chip reference gets disabled exactly
when the driver relies on it, and is left enabled when an external
reference is supplied.

Only disable the on-chip reference when a vref regulator is present.

Fixes: 5483b8d5015b ("iio: adc: ad7887: invert/rework external ref logic")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7887.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7887.c b/drivers/iio/adc/ad7887.c
index 827d0c2598ba..980e6a303047 100644
--- a/drivers/iio/adc/ad7887.c
+++ b/drivers/iio/adc/ad7887.c
@@ -271,7 +271,7 @@ static int ad7887_probe(struct spi_device *spi)
 	/* Setup default message */
 
 	mode = AD7887_PM_MODE4;
-	if (!st->reg)
+	if (st->reg)
 		mode |= AD7887_REF_DIS;
 	if (pdata && pdata->en_dual)
 		mode |= AD7887_DUAL;

-- 
2.56.0

