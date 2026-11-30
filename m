Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060294;
	b=hnae98Scr/r9S1ZWWgrLvlC1euEKhf3u1lW5tfMDtRVQ6G0tZ7YtY6gnyZBSSq0kxaEf
	 Eeiy724001kA63JZSsHjX1vbJs1iBNlulWC8tljqKwniTAWudNzUiuNNB249rM5gr/fSm
	 pSwkZkEPAPHDax5mkcKOZlOFCoz6QoZkCC0QoI3nd/D7d1qbsfmE0d+u3WQIm/Zpm48/U
	 nOrKnVefDr1yqaqkLhTtaJL75M0NZdzms/SNkwAVBu/qbFpqEBOKkbJGdZDwiPL6RCziJ
	 4+pGQyEvgj5JS/La9/lskIlqnLK1HUxXdiMxaLMLaak/F2xAD33ewYFI90Cmg/QLuIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060294;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZdYYkWa3RWwuQ0LksvpBPnv+lMZPTzJ+VuWMiyjaOhE=;
	b=nDhPx3gF749tseEiDxyvdLR9ZtdUbjD0wKr269szEAVlGC42O6krk+fGEzGOEZg85Wnx
	 81Ws5Xbkmjb2dklZbDLUjFvKJi+v9uItzqVbx8ltu1n/6dK4BM3/+oLYiGDz0pF4agYHb
	 VnQyK5JSPmuVHDMZPB5VAaLW5ffhC+nTvWN3MtPjE/4CeG3TZuG/3x4JHkmJwO5D05vsB
	 xUbryj2JsCSV+KKrq6T22svme7hpCDaFTXWTQeiaZDZAs81YyFyvyAG58tBAQr/B/9OLM
	 NMHrk+y90OjgB2rdsmBdqJFS9ESkmw5QtidaUqREPua9ABUIv1ugkksMFH8v8MCou+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nBywzmk1;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ybWEAZiw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DF8606A325;
	Mon, 30 Nov 2026 17:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DF8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=nBywzmk1;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ybWEAZiw
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkd041969612;
	Mon, 30 Nov 2026 12:37:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ZdYYkWa3RWwuQ0LksvpBPnv+lMZPTzJ+VuWMiyjaOhE=; b=nBywzmk
	1EVqKlYt1Ms14vJO3blRCfs7jgaS2RI6AaSpJZ5YtMdMUEnGDzcDDhqalL3CdIOF
	ZLw5YhjWY6D9qFjOO9+n6fSi19NIyf91czSrAWGSX6W7ZszRROGPK/X6bxr/rqWd
	idxxAYFf4UwkqGkNJennhFzIIP+aH/K1tZRW/5+fxXrOljUzVjZ54Pk1b8LuHwT/
	iNnKlq+NI3zOQVx1uua0sdSnP3yodgf09pSHFEdwkFuEdVk00IC1ARhXwjurALdr
	Ce+BTs1C0wTzRI+HLmCAf2A/gZrVjbGmI19FfmI9TBd9P5eKSbmN5U7T/UygTtTB
	0lfFXSqFflvY0tQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ZdYYk
	Wa3RWwuQ0LksvpBPnv+lMZPTzJ+VuWMiyjaOhE=; b=ybWEAZiwRjESym0FZ0m/O
	W3km0b+S9he08LstymRRNhp1woRGtOvoxulvVUQiCD7YPC4pdmo8ah1CPC5l6e71
	2jH3ztvqRfbq3EReM05Fad3+T2a+BE8X5cSDOMq+ARhNGwJU5o+TTMeE5Z4IKzn2
	2UPQpEOdpK4I8hsIQogK3qB3mVrY8E/KTrlImKDaNH6rEtVpK5COUDK6zSIRPmFW
	QAfSppJc1KPqSRZIUz5+Np472tGm1+kUS66Gu7W2CDRZRXRQ4SaC4IAt6wHIyWd4
	hS6yQSdFLXas6k/YfdspJu4HzvJ8LA97+xvN6BKXeDKsY3pYTvn9wDD4ogmapW2w
	g==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72j11-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:37:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cPLyv+S/FzQxSegendNDZ/wfCH2YMDTPV/yi8aew7oCa+IyldcHAENdw1Ke7t4r3Eomq7MJRRWOdpAuD248y4yQLwHAyCe83kJF+UlDQlnbghIdZEDA75WHo/EsXvgjCvd95gqoOZn9PUEofUeivLL7YOEZmsKdPBXMW1Tv7FzzTee/ogOKNxRnPlfCIUJudh59UOIqPe85cFM+9PTUBsRT66+5ClKWoxTIZl0uAwkggKjL6BwCO4Z9Z698ECGvYnzqm8NguTrTTU5DqYRYdAHk12v0B4GPyqqGsDWjOpVpGsKkfrdErf80Dgg7Vr/IM9vhDMB3Xrm6My5n9mXKXtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZdYYkWa3RWwuQ0LksvpBPnv+lMZPTzJ+VuWMiyjaOhE=;
 b=zQdd0RyImM0MIYnlF8EA+IVg3h5kd+3L6UWU0UXo31ZGMObpk0YfovVMGoHtTPfqItct9bES8RIbqZ4E5iTE9rpLU8NsIPCrOTqGdqOTHZX8zkKY671aF61uObeb/YcAn6c5iZR+hAlQ0YI+Ol/tnsD7qOzxp5b90gc4MBYhVTR/JpuhkaU+KTqYh8jbRbd87A4IM/Pn7UUkehPtwcjLT8tChduox3mtj59NZFU83kt1jCTAr+Dk/Cl8zFzWguLj5V/NlxWVsmfuVd1ltEpLQsMuNQDHS2YhEVg5MZhgWb5xYtIQytPfG07aVpljuPRHi5IgbkovDuSOB1ePvq4CIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:37:48 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:48 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:07 +0000
Subject: [PATCH 09/16] iio: frequency: ad9523: always bypass PLL1
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-9-9aee15b7a7a2@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=6317;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=oNRn8qiDm/4mW1tkjDchEXf8sb6vuRcA+d4U4pb5Sxw=;
 b=arR8z+r46CRr/zsnEa4+q57b5eHAD8nWAw/ZcSNSunfKpLYJ9RXZxynzN14U8pc7EOR0Xb7tS
 8fl6NIf3uKuDGtqfx+UR1JXmmSJ8K4sNihL+LWOLpcS1Z4uar4S2w2m
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA3P292CA0018.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 78a1a508-d3bd-42d4-f9a4-08df4f08a6b2
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261022115727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 IZIYZsvXzh8qKjlYF9rrL5KL4p4fLCYrp0oQKuc9o6F/UzXs14x5iPSN76B/+vRzsp3+uKcTZT5bKWBjRqeLaO4Ir47M91s1dOChAW9EFSxTO7FFeW/LREp6AFjXvk0bEz2FVBBx7WUQmdgrgI0Bowa1bdsTVmnw4em5EwIcPzDOHiMdCppgw/2wlfixwAPE53OU3Wvrrg5ufo6CPqs15E095qkNTDYgXdxmxJs8VvtGhgqNL86YcRhAAARlN3/niGC4MvrqFh9s+iwChWPKH6CTqIePDg5Hj5cTPB37IG0eCfm7x1LfknZAceSqcAeLctot1imKfc+p9Qxo0UhwjaWZD8x6WcPEDal+TZ7LkVh8pDV5w3c8MgKo/Xz0oiv3mTVhNL4vxYxqw6H4PDzVD5cEQhj5ZSCDdiwJjiK7Jp/XYtgcpIGgZx7lLWUIUpspR3ToD2gdCaUZ1wZEtZJPklnWwzIqnAC9GJOZJu/5NJf4L7rh7CdSRFKskim2ucYwqyin14vpPbC6UAkQtBdZvGdhd6I4qaAd51nkBlLCpGiHazQXAiMwVmgM9+vpUcDnpDo//E0Lf4O6InU/rwq3vIrkb3QY4oK84lVqbMBBtpFL0xOHD44O6Ir7sv8fFqJ1aeOg00DnKe+RXDB7lcMViQrL9KDmLf99BoT9Kc7wkIU=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022115727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?QVhhb1VzOVNBc0JSOTkrQkxBeFZrRkpnVlF4QXBIWGtMK1E2K3pxVUY2RW5k?=
 =?utf-8?B?M0NENGhVcmR0dUxsdkFuUlc3WlJZT2oxYzNsTGJFaTVJbzBOR1hWbXczN1NZ?=
 =?utf-8?B?cHA5ZVVSRGEvVDUrMXdWNnYrTmNkYUNGQUNnd2x3cDFhOHBLcnk1bG1CbzFR?=
 =?utf-8?B?L2R6SVZXeGpnUGYzaHJGc2QwbGJ2OVhjYkFROENqOFVVYXZCdjdZS3RFbzFp?=
 =?utf-8?B?eVBKRFQ3bU5qN2NmaVFRMWhJbmNwRVA2dUxpUS9ZQ2xObUxQYjB4bXVIeno1?=
 =?utf-8?B?SlN1REE2bCt2Y3JlZFMzZFFVSEt1QmhPUXQxS0JwbVcrQnJwMzJqZElUbjU5?=
 =?utf-8?B?VGFKQmM0VEhyTXRBS2g3RW84VkVCUUlTaU1wNklRN05JQWtqRWJleG02Z3JB?=
 =?utf-8?B?aE41Z3RXUzlFZlF5cDBuYzljallLWi8xbThPY2RtMUxmRk5HZmZiTlRqUnFH?=
 =?utf-8?B?UDF3Mk9waGc4Zjk2dDk2YnhEc2NGRDBscnBrajZIRGtxRm0zTE4xYlRDUVZv?=
 =?utf-8?B?NzNTejNMangzbG5IL1VIdlpITk0zcnN2V2RTVC9kd1BJdHY4dG1mRTYrcGtJ?=
 =?utf-8?B?dzBuaGdxTUhhUXRyb0g4V1FmckNST3cwVEQ2aGpxajU4d1pCSC83eEtMdEhP?=
 =?utf-8?B?KzVyVzlOK0VQTGI2MU4zczNzd2tHbzVtRkJzOUxocU5zZ1BCUDR1WDFhVHdT?=
 =?utf-8?B?NlNZL0hOTGdwU0orNGxkTnk1dlExQUNZS1c0b2hpeHNodExaVW9uenlWNHdF?=
 =?utf-8?B?d0RiNkt1WmZTQ1Y1cWNBTXBFb01nZGFPZjJNb2U4VUpBMnl1c0hrSWtneXNP?=
 =?utf-8?B?akFNNGZHQ1FXVnBUSDQzZXdUU0ppa3daS1FmT2Z6TExqRks2SGt3bmVGWll5?=
 =?utf-8?B?enVPaXRQbnRSaHYvU1lJTzVQdTJ3UzRiYWpPVkJFb0hOMUpmQzlybFpKWWU5?=
 =?utf-8?B?eHBZSzhIMVAyUmFRbVdBanhESUNpbUlscHB2a3NrNWhmWFRpc2ZIQmkwK2tk?=
 =?utf-8?B?UHNGQWo4RnFLcmZ4NXJDRUdnTXJjSzg5anB3MTRSdDJ5VGNCMjhKOUhZNlox?=
 =?utf-8?B?clg3Qlc0RG9pd3E0cTJ3ZHBFZ0hkdWM0Tlh1N24vMFRJeVVCSFlFdUU1dnJJ?=
 =?utf-8?B?ODJ4MW1jVkxaQm5CN3k1cC9XU0NIcVdhNW9ZL01wR0FvaXRySWl2cjVKeG1S?=
 =?utf-8?B?Yk1pWFpGb2M2NS83alVtbDZON0JkOTFaSTNNeUFVT2RkejBvQng1YStEZklE?=
 =?utf-8?B?ZU50amdNNTV1dUczU3o0R3ZaVk8wYXVRZDVkU3ltcnVWcFRoc1VWcjZtYlVF?=
 =?utf-8?B?UUsyUDE2V0ljQkIyMGxLQjZOZUdXanRUaExWbmRoSmczSm1FR0hLNThrdnRy?=
 =?utf-8?B?dlVrRFpxRmU3OEUyWWl3UEFCRzV5dGNGK1N2SE9CRVd0SVZXMEVxVUVkOUh1?=
 =?utf-8?B?N0RBZDk4SFR0eDUxY1pEa2xZTng1NEsvOWZyWGtCQlRFdGdzQU1tZWdaK0lm?=
 =?utf-8?B?WW1xMDFoa1hHUDZKZEdxV05xYnhpUWw0b2lYL3kvd3IvcUw1cUQ3cDRTSm4r?=
 =?utf-8?B?TXFESDRDYjk4dEIxZkt5anVZZklOY2szejlVWmh2RHV3UHMxNTRBY3ZzRUxi?=
 =?utf-8?B?enhwdjlUOTdHN2VaSERBVytWLzdnWXhndUZJL0ZSRmdYYlB6NUYxMXA5VStr?=
 =?utf-8?B?Q2huU2hQanNyUitrS2lpVzZRTlpxci8xQS9ZeHpaeHFPMW1VNW93NUdzYTRR?=
 =?utf-8?B?ejJlZ3ZId285MUZxemdiNEFBWmVwZm16MytYTzNyd3I0UENkemUyODY1NmZ0?=
 =?utf-8?B?dnlMNFVkVDVnak9DNjNLTWMvbFZ0YTYwNG5kRVowS0JwcGt1UGo2cUhITm9o?=
 =?utf-8?B?cHYzNmswNEYrRTBQTGRicW8xWkJKbzlqbnAwTDZ4YWlTeXg3MWtFV1BHdEZ2?=
 =?utf-8?B?aXNMR3dIYnZJaWM3ZFdSQkVnSC9lZzd2QkVkYmJWZ2cyTXRaOGV1SlJLMElv?=
 =?utf-8?B?MGVKKys5VEs4VzcyeFVJRWhCRndUQWRZYURrNWlXdTZjMUkyM2VGY1d0TmZs?=
 =?utf-8?B?Y1VCb1diWDVHaVVTVEJQdElUTENPaFNmaWg5VjRnNVhKQUJnZGJuakV3cUlR?=
 =?utf-8?B?T0RxbGc5NEl3a3VQYjZ1QVRoaDZvakxUUE9jblJoZjRUT0NBRUZ2N1JXL2Yw?=
 =?utf-8?B?bEFYam5QR3lKU2VFS3U0dmliY3ZGdlFlK3hzRXBYYVhlQTh4NHF2UFBickVV?=
 =?utf-8?B?SVVjbEQ0cm1QVGl6YzZENmYvWk1DY0RWZ2IwVG9TYmM1aSt6UnE4bWdqQlBa?=
 =?utf-8?B?UXYyTzEyK0xUaGVqVmJQNHlEYlR2aFlIc1hwMjRMSXNVS2s1UzlyUT09?=
X-Exchange-RoutingPolicyChecked:
	RArQsMAYpi+CdoxPF2PJD4T0kv3EdVoS+NW62rXOdYS9Z9JWvzXtYZBDWPMlO4w1Oz8sE9nh+i0HPkX0iUUnTBshdY8ScJvUjEpwtCRpDlwH9HX3nmI06j/cYeSqtQxXtO0DJOfcc1RXKL4P2fwe3aQN2KkiU1vXCq+B8uA+mLnT7l4n0xVJu/bWyISjFdL57XuaVN5DnTkTf+vE2UzbRHFXBxEARP5gBB16kYEuSyDbe5G0P2Vd66JPgjinaKrp7CJCgCeWIe+Z2vVmPA9XpVNB+QRhpjwjm2AXj2VIQtPyqdIHRR9rdzdddFGgYVdOQFEUNOe1qmoejrKH7S6oyA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a1a508-d3bd-42d4-f9a4-08df4f08a6b2
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:48.7655
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XpG576gkjLeaRqQ2WhgYp7n5CBERZiNjaCAFkYsLsvZwGlUvlM+9MHgzJXlsxTZfkkUM1Ig5Cn4kABTRRJWFTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: v6uvdPB6-domzkXD8MliTOLJmbUXro7O
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db476 cx=c_pps
 a=6NHOJSrb2DrgGhcKreW8mw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=Inxw1CG8aOKuJ_M_yDcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX3PZr2b+RgsB5
 1aJqRdkMdCEvxKLwoBAoC18MJ0ougWMckiNiMRu+/4X6CDoGRQ1pPkdDgBQZ07M++/VabyNclKe
 TSiTZlEGYPm6TPw90br3y+5ugYJTaT3dBN7xbAoF9jE4digdjWf+oRtZLXL72JWVCRa7Jw6ZuBm
 5L/Ly+HZbaurYQiDNc+2fjggpD+l9oiz3QldEblAciKOn/Wqgytb5+KzPNFit+MsugIgYDzI2mq
 q9AM1FqNxPen2A6SDOMZozBcnAqvfsZwAKRfuWzBA6pu5aZTJAAgztpjRKyEMHf+cBjkmB5VWv1
 WW8NAEkRqtJYjOpTpzsLcfPYpitWEWrUmSc24lEu99RtC17glBR+MR3UyMLN2dXDh7cW33q6PwC
 T8j9z2IvfwbinpV8+8D8eX1kpHpBpatLTBQtbzi+Y2ggGE3xOaRY5UZlcOrHJLkOwrlwFOzrhAH
 Rx3YfRnAIu8aAjhKJkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfXxMzNi6hCFQHo
 /YXmn4m+QJwtJMWqij8mWhAWNAG3CBZby1fLUqZf9Dp1kqiRQFg5CJc/qOoidtoGX/eFXZ7sDTf
 lC2AV1g/we302H1fNKtpboIxzrl7NoI21pPeNl64d59CxWsvwBJs
X-Proofpoint-ORIG-GUID: v6uvdPB6-domzkXD8MliTOLJmbUXro7O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

As far as we know, downstream users of this driver only run the device
in single loop mode, with PLL1 bypassed and the VCXO on OSC_IN directly
feeding PLL2. Dual loop operation is only available through platform
data, which has no users.

So enforce single loop mode and always bypass PLL1: tristate its charge
pump, power down the REFA and REFB receivers and bypass the feedback
divider. The remaining PLL1 registers are left at their reset values,
so drop the PLL1 configuration options.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 100 ++++-------------------------------------
 1 file changed, 8 insertions(+), 92 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index c3d3209b5ce4..bf6954e8c099 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -259,14 +259,6 @@ enum outp_drv_mode {
 	CMOS_CONF9
 };
 
-enum ref_sel_mode {
-	NONEREVERTIVE_STAY_ON_REFB,
-	REVERT_TO_REFA,
-	SELECT_REFA,
-	SELECT_REFB,
-	EXT_REF_SEL
-};
-
 /**
  * struct ad9523_channel_spec - Output channel configuration
  *
@@ -297,15 +289,6 @@ struct ad9523_channel_spec {
 	char extended_name[16];
 };
 
-enum pll1_rzero_resistor {
-	RZERO_883_OHM,
-	RZERO_677_OHM,
-	RZERO_341_OHM,
-	RZERO_135_OHM,
-	RZERO_10_OHM,
-	RZERO_USE_EXT_RES = 8,
-};
-
 enum rpole2_resistor {
 	RPOLE2_900_OHM,
 	RPOLE2_450_OHM,
@@ -339,23 +322,8 @@ enum cpole1_capacitor {
  * struct ad9523_config - device configuration
  *
  * @vcxo_freq: External VCXO frequency in Hz
- * @refa_diff_rcv_en: REFA differential/single-ended input selection.
- * @refb_diff_rcv_en: REFB differential/single-ended input selection.
- * @zd_in_diff_en: Zero Delay differential/single-ended input selection.
  * @osc_in_diff_en: OSC differential/ single-ended input selection.
- * @refa_cmos_neg_inp_en: REFA single-ended neg./pos. input enable.
- * @refb_cmos_neg_inp_en: REFB single-ended neg./pos. input enable.
- * @zd_in_cmos_neg_inp_en: Zero Delay single-ended neg./pos. input enable.
  * @osc_in_cmos_neg_inp_en: OSC single-ended neg./pos. input enable.
- * @refa_r_div: PLL1 10-bit REFA R divider.
- * @refb_r_div: PLL1 10-bit REFB R divider.
- * @pll1_feedback_div: PLL1 10-bit Feedback N divider.
- * @pll1_charge_pump_current_nA: Magnitude of PLL1 charge pump current (nA).
- * @zero_delay_mode_internal_en: Internal, external Zero Delay mode selection.
- * @osc_in_feedback_en: PLL1 feedback path, local feedback from
- *			the OSC_IN receiver or zero delay mode
- * @pll1_loop_filter_rzero: PLL1 Loop Filter Zero Resistor selection.
- * @ref_mode: Reference selection mode.
  * @pll2_charge_pump_current_nA: Magnitude of PLL2 charge pump current (nA).
  * @pll2_ndiv_a_cnt: PLL2 Feedback N-divider, A Counter, range 0..4.
  * @pll2_ndiv_b_cnt: PLL2 Feedback N-divider, B Counter, range 0..63.
@@ -376,32 +344,14 @@ struct ad9523_config {
 	unsigned long vcxo_freq;
 
 	/* Differential/ Single-Ended Input Configuration */
-	bool refa_diff_rcv_en;
-	bool refb_diff_rcv_en;
-	bool zd_in_diff_en;
 	bool osc_in_diff_en;
 
 	/*
 	 * Valid if differential input disabled
 	 * if false defaults to pos input
 	 */
-	bool refa_cmos_neg_inp_en;
-	bool refb_cmos_neg_inp_en;
-	bool zd_in_cmos_neg_inp_en;
 	bool osc_in_cmos_neg_inp_en;
 
-	/* PLL1 Setting */
-	unsigned short refa_r_div;
-	unsigned short refb_r_div;
-	unsigned short pll1_feedback_div;
-	unsigned short pll1_charge_pump_current_nA;
-	bool zero_delay_mode_internal_en;
-	bool osc_in_feedback_en;
-	enum pll1_rzero_resistor pll1_loop_filter_rzero;
-
-	/* Reference */
-	enum ref_sel_mode ref_mode;
-
 	/* PLL2 Setting */
 	unsigned int pll2_charge_pump_current_nA;
 	unsigned char pll2_ndiv_a_cnt;
@@ -956,63 +906,29 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 		return ret;
 
 	/*
-	 * PLL1 Setup
+	 * PLL1 Setup: only single loop mode is supported, so PLL1 is bypassed
+	 * and OSC_IN directly feeds PLL2. The rest of PLL1 is left at its
+	 * reset values as it is not used.
 	 */
-	ret = ad9523_write(indio_dev, AD9523_PLL1_REF_A_DIVIDER,
-		cfg->refa_r_div);
-	if (ret < 0)
-		return ret;
-
-	ret = ad9523_write(indio_dev, AD9523_PLL1_REF_B_DIVIDER,
-		cfg->refb_r_div);
-	if (ret < 0)
-		return ret;
-
-	ret = ad9523_write(indio_dev, AD9523_PLL1_FEEDBACK_DIVIDER,
-		cfg->pll1_feedback_div);
-	if (ret < 0)
-		return ret;
-
 	ret = ad9523_write(indio_dev, AD9523_PLL1_CHARGE_PUMP_CTRL,
-		AD9523_PLL1_CHARGE_PUMP_CURRENT_nA(cfg->pll1_charge_pump_current_nA) |
-		AD9523_PLL1_CHARGE_PUMP_MODE_NORMAL |
-		AD9523_PLL1_BACKLASH_PW_MIN);
+			   AD9523_PLL1_CHARGE_PUMP_TRISTATE);
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_INPUT_RECEIVERS_CTRL,
-		AD_IF(refa_diff_rcv_en, AD9523_PLL1_REFA_RCV_EN) |
-		AD_IF(refb_diff_rcv_en, AD9523_PLL1_REFB_RCV_EN) |
+		AD9523_PLL1_REFA_REFB_PWR_CTRL_EN |
 		AD_IF(osc_in_diff_en, AD9523_PLL1_OSC_IN_DIFF_EN) |
 		AD_IF(osc_in_cmos_neg_inp_en,
-		      AD9523_PLL1_OSC_IN_CMOS_NEG_INP_EN) |
-		AD_IF(refa_diff_rcv_en, AD9523_PLL1_REFA_DIFF_RCV_EN) |
-		AD_IF(refb_diff_rcv_en, AD9523_PLL1_REFB_DIFF_RCV_EN));
+		      AD9523_PLL1_OSC_IN_CMOS_NEG_INP_EN));
 	if (ret < 0)
 		return ret;
 
 	ret = ad9523_write(indio_dev, AD9523_PLL1_REF_CTRL,
-		AD_IF(zd_in_diff_en, AD9523_PLL1_ZD_IN_DIFF_EN) |
-		AD_IF(zd_in_cmos_neg_inp_en,
-		      AD9523_PLL1_ZD_IN_CMOS_NEG_INP_EN) |
-		AD_IF(zero_delay_mode_internal_en,
-		      AD9523_PLL1_ZERO_DELAY_MODE_INT) |
-		AD_IF(osc_in_feedback_en, AD9523_PLL1_OSC_IN_PLL_FEEDBACK_EN) |
-		AD_IF(refa_cmos_neg_inp_en, AD9523_PLL1_REFA_CMOS_NEG_INP_EN) |
-		AD_IF(refb_cmos_neg_inp_en, AD9523_PLL1_REFB_CMOS_NEG_INP_EN));
+			   AD9523_PLL1_BYPASS_FEEDBACK_DIV_EN |
+			   AD9523_PLL1_ZERO_DELAY_MODE_INT);
 	if (ret < 0)
 		return ret;
 
-	ret = ad9523_write(indio_dev, AD9523_PLL1_MISC_CTRL,
-		AD9523_PLL1_REFB_INDEP_DIV_CTRL_EN |
-		AD9523_PLL1_REF_MODE(cfg->ref_mode));
-	if (ret < 0)
-		return ret;
-
-	ret = ad9523_write(indio_dev, AD9523_PLL1_LOOP_FILTER_CTRL,
-		AD9523_PLL1_LOOP_FILTER_RZERO(cfg->pll1_loop_filter_rzero));
-	if (ret < 0)
-		return ret;
 	/*
 	 * PLL2 Setup
 	 */

-- 
2.56.0

