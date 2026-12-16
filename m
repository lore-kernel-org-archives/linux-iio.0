Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420168;
	b=Wfx4ZQkOtXYYWcJldb3qWxRGqQhChfVHwIfU0TbZYNBBw/CLg86+Z8kklMCKApqMRlR2
	 s0MQnfhFAPQls8MwzU+r4JQAHXQRVbEVNxBdlnW9dLWfv/pd9o/EU2WQpT+Xpv9kFm9SA
	 LJKhGeWAF1IXJUhJPMB9uo53MtZQTJsby4KHvySi9kxMhFMzuZXd2/IMZL52UdwyzUSgm
	 rkMk8cXr7YrGQlKwwSLxjQWzRsQsmoJVpULaAD2VnU/0B0zI7ZIjo6E0klGinUgydRUwR
	 XNHzxO9RCLGlwdIUbRskVoUOn8I5S1Mz6CS4dlXBVz1c7v3RM3bLWOR8iguAR0rM1bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420168;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=;
	b=YwdVtQiQfTTNNs3DOlXKN4cHPWCw/+DDEPeQaUJ09R/BBzCcsdSEE4TtnTD8xWG24m9V
	 wVEgdF5NPkjU3al7Z3ZXNReer5piNKW28eU+LPmMeVGIgZwGI666Jx/WQZ+9AcY64QFhG
	 URQeprUhFYd/jrVHLcncWSAAQ7ZCwWTBIfQa59KJmqO5e5HgYBmdcVBPvgHd5C8QIBcEi
	 dJYG9Qae6kRd8RBDKP3RPEwo/4iQdJBW1/CfrKudqw5D+EpuCsznlvTVS/3iYgFyfgYI4
	 homIl43faKV/MWemH+HrY+IZ+spMDLuBqXmu6RayoyNQR/hHMUdTeolAF+TPK8EbdZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="mzq/hqU3";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vSaIZ2mn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2290606A31D;
	Wed, 16 Dec 2026 11:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2290606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=mzq/hqU3;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=vSaIZ2mn
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AdxZ003237;
	Wed, 16 Dec 2026 06:22:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=; b=mzq/hqU
	34/MEeM+8rK8BiGYGb4RpvMjEF1WG7+wbnkzPP4jZXPGLXJRWSAaEJ5UfQBD8Hhx
	yfqx+gmFPjoWMuTAiZAdGYi35axYHAK/mxmRA6QEpXg2rfNtVMzuHl8vgZ1PM/a0
	JwcWB/luVuIpjpCmRzfk7l5ZeVWKmJJ83/a7w72J5zEkOPa+dKL8nvIBYOHQQp4z
	B1LF7kOYrKI9NaQ6mTbDQzIh5h9lxRpeHFUJJ1/HKNbh3nQ9ZV0MYwsEpXgHTLI3
	3rnjvKm59cHzFKICQl7sFE//UpHRyheZLcv/w6DympdLNXdORLGZasTqaUokiUWd
	lyk/1KFdk7ffPRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Si0fr
	tTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=; b=vSaIZ2mn0H+0EA4OTnlOl
	ruyWY0b1A5Iv8Ux06BXGpE8sh8LKlmhPN0kWuL4GdSev742GWaLSZCyDCVZyxWTf
	KASjoo6gLGQtig0HtLezw7nopIvlJ0SvTgG/zwu7lG+gDq0V0ezGdkFzXHvfUlgL
	2yZnmoCH92XY5qtOVkeT711llAVPSh1ztJuVn9Y2rhyxKiT3yN6NI0dAdsoutQ4y
	YRjbDOcNhyF4NA8jUo6eY45dWpqE8MXVVG9qJBu0AnNE6gto5r4Pr4e8r4RfM3sH
	831+12ftBz15+S8Gls58+08htgKaGB+ldLhTjC3Zq2x+MXzJn5zwUQEuYSHhEP8V
	Q==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013068.outbound.protection.outlook.com [40.93.201.68])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfq34k-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:22:41 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RAU8G2WJp5aj1rkHXvoHCwyXVwJtjdTLhvrs//4hILOf24zESMrXyX0c0Hs8iHbRG5PdaFw8o7sLL4ly/vlZY7nNXg1YHqGlRt9XUdy/0R1EsKKNWJDwdv85xF/vjNDA7Tk5P5TH3LIKI4qHjj7cQZsZYtS/mcpoiL7sRulUpfWeU0z4sQykwEQFujj92F3i9ASWzPvwHH6oIzqsu8XjgaFbEnqZBL4FBsAvZivo77S9366PHmXGlX2/YaHwQNzlR6WtmOwMJwH5zQH3DjLtYwqeIAZjbMXRVQToFWyeuM9oZRsLWaKirONftxO/7HWnEFH8AL7p0hEeahRKwXiMNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Si0frtTeWYeWGk/8N29ubvSGbeZ0/awyPCp3A6B3CZ0=;
 b=SUCjWz1QEyl9c8bqNE1vO0Ebi6soKeX9noc9+if0B6Tobd88yXWXp/FYDeZO0rHjGdwE/oBirYmO0zcDd8KWTPtMYkY714wklqvbWJ4UGenf7wYQOOwpSWE9x+6ocGZVgi0OsmKNvhq5W1xgSpU/NyvfExwSqEjKsrKvlCDEWlwJv/V4f2y8KCXOZ1amqNjcHbQlO5aKjEx7PyGRqDBxJmE11Mpt/Eiakp34yWKG7v9snrx6mnRO9tJFct3ncELu/geN9bj+QX7DhGm57QXtAPz2yAsd62ES01BMMWFCoWyK9a2Bik98X0YSy6SIDJ/+MPt0c33vkcvj+2rkhFYPoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:22:39 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:22:39 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 16 Dec 2026 11:12:33 +0000
Subject: [PATCH v3 3/9] iio: adc: ad7793: follow IWYU principle for
 includes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-iio-adi-legacy-platdata-v3-3-e1f7fe5e40b4@analog.com>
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
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420143; l=1535;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=glW47VdPwPZ8X7GjezOvIPvlHyuw+Acv77z/B3wEAJk=;
 b=uQxWfvT49zW/PcW5bNuTUvACMpnznGrsNNa3MBz5NMbo/6rKuFC6wNTx4KUjfnsGnABco0mkJ
 iNwslhm8th9CQgbhK8II2X5S3S4JCZk6VIT7V+uEGQLI3ybJSilSmHI
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0021.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::13)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d0293b4-1a1c-4a20-d75a-08df5b66e4b1
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 GF4UOZSuTA8ibKPQsxkGRHjcwPz/8JmSoQzlv5z3SIMqT8LQu0+bFndQBgNuM5dHRLVk6JJas70nR4w3p3RTiUpIv7pTrHFmKflXwccEkTbXKouWsIg7TO2vtr2F0ksDk1bSD1bWbwsHBKmQXjOonxLDTO14KCIM4I1FuZImmE+zSYYMW5oRUTq+qbD+onvxnlEQ6BbAVti9tMNtp6SBS8eFkeuIcKODwtcYMf6cG8MXRFTGO9Mk/c2S/3mCbopo8ZY5m8+yQp/XERL8DtcEkLqmm7cdOohhK3XH/C3qQKMk5ADcTJsUJVo7TCK71Djh6Zgnv0DoiiN+0+H4ZZ9l7FaD3ATlacWjRURs5B5TC7kZOmy0QBmpbiJNnBE0i6DZXgIQ8jwXkIrY8Hf9yu8ArmizAyzhERwEgN3TqNxv2MTDUlM22M3w80O9bSSj+I2xGSjoyPn3ukYL+8L9VcLrBRVSxG4UaVjqIyUQVoykS9aBZBTC+cdtq0gh1NhzzjfarXryvRHm6W8AUbfG6DT3axMHrRCubFAUiCWV4IRGrdsunboEVj8o0NB9ACUQFPuQ9lRKjy4Gjm2+oAmQQrjcjkE9P9qcRYqWzn9+wVzORbAlttSzXXWb7F7G/hoDKfTJERFhbQbJtEJGYRcn60+e5eIGLD8AxDryk+1dhp4vMMs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?akQ4Y0RnUitNTW04RjBidk9FWEMydEI4by9Jek5oTWd3WUYyRERGMHI3bHZ4?=
 =?utf-8?B?eDJPeHBLUFRFbllQaVJvdjlTOWxROEhHN2U4TXRPMTVOazM4QjZZN0RUaDd1?=
 =?utf-8?B?OEt5QWlsZnlEbXFUUXZNbGNDU3E1bmhvK3pyMnRBTE43WkR5MnN1NW9pQlNK?=
 =?utf-8?B?Q1YvYUZHWEJJVUErQ0MrSXBGR3M0by9vL2ZMbDNuUkJPZG9PRys5ekZMbk41?=
 =?utf-8?B?VWUvY2ROZzFDTXJKZmpIdXc2UGtaU3pHTWZ1aGR3ZFFWMzkxWm81Uk44NU9B?=
 =?utf-8?B?YytoUTFiTmNvdGc2NElYRk9iWCttRVZUSThQLy93eGNDODJMNkZZZXp4Zmlx?=
 =?utf-8?B?VksvWWhlb25JdTJFZW5OUDgzK240T09GWkZTaUxlRTJXaVZSdVdhZVl1TmRz?=
 =?utf-8?B?cTRnVFQ3bnlhVS9ITHd4M3NoREVmN1Q4bGtQaEVHSWpENW9hVXdtUENpNFB1?=
 =?utf-8?B?WWZaVXFCMC8zbTNjc0h4bzd6OHB4RnN6STFwZFlZZjJySWllR0ZoTWFBck5X?=
 =?utf-8?B?amZOdjZ3ME5EOGdDNnNWbkpkc04xMTd3SStzdkJ5UU1KYTF6cTZQaTEybWlp?=
 =?utf-8?B?YVUrTjBERlRrTTlQTXd2ekhXT2JsMFR2aHRGK09vMFUwL1VJOW81UTcraXZi?=
 =?utf-8?B?TkgrdzcrbExCV21uZk1MRHgvZWdudldGVGxHcXRLYXNwL0VCdyt6UmZVUmRO?=
 =?utf-8?B?eGo0dEQ4cVN2TDU5aytobzRFN1ZTNWZKYkVVWlM5M2xEMnloUGVuZlUxcTlu?=
 =?utf-8?B?ZWdzQWUyaGZFNlpWN1Y2TWdaS0JBcjNUcGJiSmVGWDZzUStxUzhnQVpTZkxY?=
 =?utf-8?B?SXoyYTBGYkNUK0ZPTlFocXhlYkRNaUJKTnFaSjRuQ20vMFA5aExtT0t3cVR5?=
 =?utf-8?B?dUFrWTl1NjhEY1BEME9BK0lpRXM1T0pVSVNTV3BlVy94cGVocUpVSHN0MmtU?=
 =?utf-8?B?RTJheWJ5YUJ4YTBuK04zVThXNlJ5OGJGcmppZEpJZnRpZ0lGMVFZSmFlR2l6?=
 =?utf-8?B?NXFqT3FVSVNxVFRJZFRtN1hpdGtQTy9ocDNWeU9FU0h1WStYaFZzRWxNRmpJ?=
 =?utf-8?B?NlZHSXFkZGZvbCttcG0xZXdTOGdjbkRrYXVIb0lLV2YxZy9hYzg2dGp3QStU?=
 =?utf-8?B?dmdEcVZYM0hHNS9ZenUxTWdaalpUVjc0S3A3eHVGak11Tlp4R0JWVXNGZW0x?=
 =?utf-8?B?SmxNbm84My9LdmVYQnFQMDlLenowYXA4bTVBOGJiRk44aUhnLy9aNnJGTE5n?=
 =?utf-8?B?NGJMczh5TGtjUGR5YUxEM05HaU5BNmgxc2xmQ084Z2U3NjdKQUFULzZpWXdh?=
 =?utf-8?B?SlIydkpYTXdiY1I3M0xFd0s0L2xHbjkyeEtDNEYyM1NQWkM0dWdOZzBBVW43?=
 =?utf-8?B?dktsNVlqb080SWVFeXNEeW1NY01GYWxEVThBOHpYcm00cmxoQVRQZ0hGamVB?=
 =?utf-8?B?MWxzN0t2c3ZrcTh5S3B0RlRobU5mODc2RkM5LzVvNWFNd2R4MTdpbGJ6SjZ6?=
 =?utf-8?B?dlNTMEYzZmxvZXRmeHkvWTUxMVhPakFEdjZSaWFGSjgvRFNlK1ZYNWhyZG9F?=
 =?utf-8?B?aTZySHBpVDdoUVYyMHdtRGRic2J2UFVQL0dmZllTanFvZkRYYUxGZDR4d1dX?=
 =?utf-8?B?TGVYV2JMT2phOVg2N2oweEJhTHMzbUZYaUJTWHZYVGgrL2p3ZUx5Q01OSU5S?=
 =?utf-8?B?VGo0bmd6Nkl3bWJzVG1DOXhNK1FmaUoxOUd3TWFaUnZ4b2MrQUVzWXNLZnFP?=
 =?utf-8?B?c2REZHJYZU1rSnRkWmZZOUJtZGthei9ZM1ZtVjFIbWoxSUVWL2ZwMWxWNUE4?=
 =?utf-8?B?ZmVRdHdTQXBob0hrVFlXeXdFdmcrY244Z3NQSCtYSXlxa1BxQlJQTWk0Vzk4?=
 =?utf-8?B?Um11UkVLNzdmYnp1ZmtwTnlLQk11MVB0aEhvTDFkQlpXK2xMQUdSdzFZRTls?=
 =?utf-8?B?cytHSFZZV081QjBxZk1UOEdzTENTZVVTYzViUnhmRUNZejBtQWIyN1YwN1BI?=
 =?utf-8?B?THRRa05iN3FTd0VqV3BGOHduOTRrMlo5TW84SEt3aXltUThOaUFzU2ZwQ05Q?=
 =?utf-8?B?V1VRYXVxSkcvaGhMNURZcWluczJWQ2NXQTArdjZDckVIQ0RoR3c0MkNGam05?=
 =?utf-8?B?OHlxWTN0ZUxmMzQ0WWtvYit4QlR3akgwdUhXMGNVL01NRjJEZkNOcjRFRUE3?=
 =?utf-8?B?SzhjYkpRRlZCKys3dklyaCtaeFNCb2xHVnRPZXo4UHhPWGZLYUtNcUFNSUNS?=
 =?utf-8?B?bjVQVTUrWksrVGhNZXZxRUhtZzAyek1KdDYrMFQ4Z2czT1RCNVZUT3lLTENy?=
 =?utf-8?B?cXpNWWM5OUw2eldWWWhycmlIakJQbG1kblM1UmlqRXBrNCtheVVDQT09?=
X-Exchange-RoutingPolicyChecked:
	V/WNES/x2svbsbRiAEmzXy8yuRpngmj2halGRUjZqAQTfLpotzOUj9zD4OE0f0+dSRupWRc1t/SEFaaGi+5J7mm/cYVK2sZP7XabEnSCRRLTZgaWDt6h9i/SVioKa0ud7OBB23sA/EghgguNDEE88b6ihGnGQ2PNMz+zCFefxDWwZkdcx4x0aDWts0InjsVm7Z73QlD/PIhu2pRv5q/68Aqa0IAU3PUR71jbRVXrdheF4BYaNejxkrDZ3bcb49CgfQ2x3n1gUaG5AmBdoPqbl0r1cZdoyLsmtWGKW2NL2FG8xld67bHTiTh4BspDKHs8OtfTgALTPKjJLC6YRTkEnA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d0293b4-1a1c-4a20-d75a-08df5b66e4b1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:22:39.2776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xQsLUAv1HRrvj7uII/KszYZncF2mLvndM2yvKsgUa+Zjk4gLqPkQiZfY0jP090IR28cvt5TOdzBJ/nMfhcLzng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Proofpoint-GUID: htbw8tqk-KA2CxX8B_7aqh0SyHdD4X--
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b227481 cx=c_pps
 a=THEAVZb93WkyejmpPpFvRg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=-ykClsxyt4zUESVXeroA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: htbw8tqk-KA2CxX8B_7aqh0SyHdD4X--
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX3bMnEmilZN/f
 kaW7EI7wwEKGWThtr+gRjzNBzmvHVG+gKVV/BwjmSQAeqY9EDyaT5zezcJQsrFUoyjwMh9kwLOC
 xaQ4P1jRf03LLtASfoD/UbfXfWvsWF/mUQU2Vj+T4RG2OW6dAALmt6QjewSQDLyWRACtNqBHJnG
 /r2lCY0IHasMPLu8r5jXNp6fNhTwyAdbWgn7wMCQ1Smk+ilTxT3zmDPG7lCg3F6zPBLTw+C0G/w
 G3WMPNjFu4Wsluz84DlPwaqtRxhSjl07Q530+z5b8GpUiJ089Oq+5fdiH94+/x7LmPPbSqrue8S
 HExF4ph+AzIgFklv3DczJCgECBmJKwX9afiBSg0ILtBJ/6y0qu0GHo1mqK0euon2wbkaOwRqF3g
 hu7+UexSwv6A1u5ZoclEpKozZR/p+1Cjs1RssZOYiZC08hGDDQGp/7Y0kWN0s3lKFz2owqcZGSm
 CqnyrxXnQS7D1u9HmyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX2s7QroThRt3K
 NAjGzg7DO8KGVrLVf2e7e1JcdjmfkWY/suraQYkJDupEHaXfZByL4NlQiAlDDUfND4cya4KzYan
 F72l+958E0qqZec+qoDV4diD7S4V5IzehJC8B1akyIePNAGWCT/7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

Follow the "include what you use" (IWYU) principle: drop the kernel.h,
sched.h, slab.h and err.h headers and the IIO buffer and trigger
headers, none of which the driver uses directly, and include the
headers that provide what the driver actually uses.

No functional change.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 14514489ca3e..ea1714cd973f 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -5,25 +5,24 @@
  * Copyright 2011-2012 Analog Devices Inc.
  */
 
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
+#include <linux/dev_printk.h>
 #include <linux/device.h>
-#include <linux/err.h>
+#include <linux/errno.h>
 #include <linux/interrupt.h>
-#include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/regulator/consumer.h>
-#include <linux/sched.h>
-#include <linux/slab.h>
 #include <linux/spi/spi.h>
 #include <linux/sysfs.h>
+#include <linux/types.h>
 
 #include <linux/iio/adc/ad_sigma_delta.h>
-#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
-#include <linux/iio/trigger.h>
-#include <linux/iio/trigger_consumer.h>
-#include <linux/iio/triggered_buffer.h>
 #include <linux/platform_data/ad7793.h>
 
 /* Registers */

-- 
2.56.1

