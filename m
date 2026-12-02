Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231210;
	b=Y+y6de7+Q/nBC+Hu7z58lDO8r5QYA9C0vVrmcG9dahsk1iUpIitFN6o+lRE4BxzI6Xw5
	 +MTK0bel5iCk2z0qlN0viUllHRIHSy7ByGnSWhlZHiSMglYe/21AtLZP8UrfPnbLKeYe/
	 9q4fXwqWskniZseI3HMTTci875buFor3BIo2JGc//CJqScLOhSb5FncAlnQAmJHQQJ6lw
	 nmIYj5bFR7PoJdG5NS4b1h4lnqPfnnmO8+NeR5Ol3/XW0cCZFq2RGSc2y4jtRkqAFOYMj
	 wBu3r7lOZ0LZQY5JBROFTVm8cG50zJg7qbc0fXxtxGdh7nw6Lr/XDLkmOiRPAJNspGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231210;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+Ji6AvJcqnJ26t+32C7jREhU6bOf4RHuzK6+Sf3vrnk=;
	b=V7leUrHn+OPT+0FFoaklGTAbh5tIp5zhbkmOSpKtsEXprT8jxFZfwUbZwOa0f9R3QT4y
	 yt+Rv84Cz3+j8733sdGIDPGbhP36eUuLbg6uzRdUM6ER2KtVEaWSOUeZQe6q9QobMctjU
	 dd5ErFApm7aGguGj4k83xXoEsdf7RQGaAL5pabntKPae+9/EbTnPA+g9+2ZSLJya5fvwi
	 jnRrnT/J4sUNqM9HAJnjoUy6X2qEnwXFIhumB/F1Cu7ShWcQSHZvsCc0UshAsaaW0HXbC
	 AvbPSoD1VOv3QftxfxLPagypBCUtMQL9ghcoRVcbSsGcqbt0UKwi077Wg9stgsmKuEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HGVr0ATt;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JaGlNNxb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390DB606A322;
	Wed,  2 Dec 2026 17:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HGVr0ATt;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=JaGlNNxb
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GxBYL1227502;
	Wed, 2 Dec 2026 12:06:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=+Ji6AvJcqnJ26t+32C7jREhU6bOf4RHuzK6+Sf3vrnk=; b=HGVr0AT
	tkPAEsg2vLiYNyx/ahNAzRHlnAy3Opj0M69J2lpZIfjjObl6EicjBj4YbjSLK04h
	9UPdrG7Zsy2KIy1X96KVR2ewj6O0onHh9tENFgBGiyBgq3MMsZVdm1vyMhEu0EOO
	SJiJWlugySj6Zvu9HOVjR8BGrQY7M1Hu/oXmNcFufRucaHapL9VoYhHp2nOoBf8W
	CisGoB6ZWH3OjWb4InrixbHtzs44GKiMs2cHU4K0rd8PnMV60tHAwBG4FmDC4745
	Gt0SDSDbU6z7nqzjIUkLSqyP1NJeg0yBrOVJ0lvpILj467EGipssa33qfDQMzw7I
	aUiXk7pgnxJIsQQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=+Ji6A
	vJcqnJ26t+32C7jREhU6bOf4RHuzK6+Sf3vrnk=; b=JaGlNNxbVqEttuqKiMGgf
	NKj8NDniUlrfpD5HvDnQlyYwqFTlgMaqoyK/bnU+kki/s54IfHA/Lo87ldLV6fu1
	kIzXdTmSvCuXq5Keo6t7dHwl6Ks2miikxaQUpHLs2GsF0LiKQrllGeVXl0W1/0st
	h/0oIkTiAF+qFMF1WfYSAjxZ9kLFUclhxlwtDP8GZCYzj5d7tb67NY89Ele4WFxq
	C69vbTxuslqUG+JREZq615+psBoOykadQA+GIcYuI+ahkxSK3aLzJJJcJQKMgZtw
	h5NekNGF7v/68IbWemsvusKj6ka/9IKv+IHnhfzHBj52/KeR8hRG5F7KI7qbgFBZ
	Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010011.outbound.protection.outlook.com [52.101.46.11])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jaj101ftr-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:06:30 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lrjfafwj2zpgorYMoZwNmkJku3STwm7rqurPVJh5zsd8c/2N1r4r1gg7tvNlqpVole5iCEF3L9DMjIr2CPr4AX9RjNoYuIWVxHk7ApMhxusu+uVxRhKjeoFi/Opbf1/yIEaZp5ynLRgT1EAb8r7MWZDx0BK5VkP5Rke87KedqFmzhhcewYZW3/1DxUrtnU7NVFV0+joYCN3GyC9hyVBj4sJXdGpHFdfulfI6qyZHJF9ZqFQBFKfhMWVOK8zThwYg2AmscH5cYfDNtsHdzcatUW0mxwIKR3BJRTYw0vHIsB2WSKcFZ6c34F49dr6CzJT236VBBgpwAyTSRE/RdYfgyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Ji6AvJcqnJ26t+32C7jREhU6bOf4RHuzK6+Sf3vrnk=;
 b=RHfW4vkMSeQHqzjngVg0lZY4tYto4T1sdC+RMadVbv4imsHArYqhxYAjeuHi842AHSkTtI42Oka+RZOGUTC+hGOgcfTX5W4c6Xl1uCwPZDSA/zT2pPsE7KFdoGTluxBWION2XmKfbM1rEC69s5h2Tsc8h7sh7HXVqJRHcVHzxiG+HGxvlaC8JxL9SAPgUFPGrI1y8b7a1edhD3sQy86nKe9w+qk9oUAxXkKQV23CdjdkDVot1ZKUyydZXlVZa2Ugeku/4qKC15t/yz13Dy45QAHfdb+FoDFxH000hNQEnsFrUx3VkzssH3A1G2qDlJDtJfmV253Mv+0t6uigi+mmQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MWHPR03MB989340.namprd03.prod.outlook.com (2603:10b6:303:29b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:06:26 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:06:25 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Wed, 02 Dec 2026 17:05:42 +0000
Subject: [PATCH v2 10/11] iio: adc: ad7793: drop burnout current support
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-iio-adi-legacy-platdata-v2-10-0fd64abe73f4@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796231138; l=1714;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=kNr06TBgAAMgM85EOltlF3v4hrsPlDFgj5VektY6bGU=;
 b=R7asq7fsnOdwaiuAaRovDBHyuNSdB2eoRRZZc5shHUpZ1zugY4pZ10jFSibGBIP3c1evukwjz
 3bzp6KTCkTvDLgAOCuQslSjluFIqLH7FOpUIS0v9aH62wthWSA3RFvy
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0024.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MWHPR03MB989340:EE_
X-MS-Office365-Filtering-Correlation-Id: e7814aa4-acd6-4f79-83cd-08df509698ef
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 NcRK1lmx0NwZMB4Fb77veq/+/ywiLUX06WiTvs6z6q+K0b7l4OKnH2nJH8FPalu1r9YqQN42BpAztPcLadJoX1u4gWoq+H2NRCaXo9rRKKDusKfx1IXxOUkotWQwPfO5NvJj/Co28yc3WhrVMekbV5NcM+XptrnYY6LQAteZ8lbEHyhAaqznT56IqHkkT3Jz1uJCJ3WL+gNtZHqOVckDdWWmW0ei3qZzeu6m5z01jOnwTeJMkpvivR56omAdVhSecf7pPVlSC8LSXqj02jwv+SCCsV9rPd78kSxSX/4gutlK73qnOMaX4hLYZSt6vkIoxIHJ+xtbvJBN8Jira5GMi4UQgp1lGO7LfoY3sFRKoYNVa7KmRn8m+qK3pZLLh7nXSIz5w0Vyfbl6KqcCyZjx8XEHWjKGyUcXGXdlMmqImg8p//39xbeBeCwaNpxXYFr6oxdsZY/YLFx+u68JxCI1UwYXplGmF1gnjyfC0hm7JEAmJGS3yHQa4B4ivFTbXNOo/Sp4QVxKqoOX42qm/FxOEAYkrhzhM8egXk5ceZM4XzbRNz8/GEcBqegQQzUezgwDCjEvVY+Hh3shlEz9tv0QFEDp8cBapes7EIvKenDncMIUhQ6S57Wx4XP3GbMpbGb3LZo7VBGRf4RlV2lfxa/Ujmvb7Hh3SXCzbbwj+ZsKNKg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YmExSDdBVmtaMUUzR2g2OW1zTDRtOGxpeU1SeUMvOEJIaGZlOHJlK3dralox?=
 =?utf-8?B?c2dRM1FOR2p6MytMY0hsRVo5THlDbWM1cmVsVVd2N2RXZFEwc2IzaHJjM1Ez?=
 =?utf-8?B?MzM2ZXUwdE15ekgvZEw1cXRZYzZaSjRTZkN3TFpwaVZRVmxWMjhiNXYrY2tV?=
 =?utf-8?B?VHpmVVFJK0FTNC84dFcyUzZrTTUxdzYxbFlWWmM4V08rRVFJMG5hY1puNXJu?=
 =?utf-8?B?MVd2UHlMVlpPZENSZ1FjY2JET3Uyc1BFSnF3M09aNy94ZDZqRE9vR2gwOTlW?=
 =?utf-8?B?K3lXcHhhbUtsR3JjUWd0U3JYQnJHRU9rdERNTlZtWkk0VlAzYnIrM3I0SXkr?=
 =?utf-8?B?V24wMHJpdkZ6bFVwWmt6QUVlRTdjZzNibmRvUHVqYkR6R1Bhck12RDlQOVJ6?=
 =?utf-8?B?NE1lZHp4TjRsSkJpQ2VwTWZOc1Z2S1B1TkZ5dzJqVkRWbDBnbWE1L1ZhZFEz?=
 =?utf-8?B?RHNTYkF0WFBmQmsrdk1xUlc0clhSNjlZYmVXeFQvcjZYWXYxWEJldVlMdE1S?=
 =?utf-8?B?TG5abWZQcENCVUM2R0xNNEFDWUhPNDVBSzJmcE1yU2ZKY3Z0SWFSeEQwVlJw?=
 =?utf-8?B?M2UwbzlpeXZrREkvZUtIVWdLZHdsTldReDhRQ24vWWd4UjY0TGtRbjBSNXps?=
 =?utf-8?B?VGN1eDJ6aUUvQmFBcHRYWVIyNnJPR0FKbVhzUG9VWmxCVlpENmdJMmZRbHU1?=
 =?utf-8?B?RlUycWRQb1lGWUNsSDBKcStMNnI5Y3ZLOHVWYkd5OFRya1ZQb3FjeDcvUEN6?=
 =?utf-8?B?WTlWWGREQnZXQ3I1QjgzaFdtM3Jsa1p6bnc5VFNPUW03TzJGUEg2TXVqUCtx?=
 =?utf-8?B?MTZxRlZTazdaK1RMeWorNGJyb1A3ZU5weVluUldFTVVyd1pvT3MreHV2N2dC?=
 =?utf-8?B?ZWRJN3FtTlBBUWpLWU4waWFsRkZlMzRkK0FqdFNTNTgySDVScCsrU0F3VGhz?=
 =?utf-8?B?ZVFqYkhoNzI0MGQrcTJ0ditCUzFUZ3JERVpNb3BtS0Q1NzlzcC9wdENlTjB1?=
 =?utf-8?B?eXFqTWRTSncwVUZOYXhVUFB4b29rak8xYkErQzdYR2pRaVhpU2hGR0IzbGY4?=
 =?utf-8?B?dnlvRk4xNldaVW9LSlFuTlUxVXpMaHFSbjZaRHBCbjlZNUhUS3Y5RDVPR3ls?=
 =?utf-8?B?ZGlLSy9iMXZTMm1KalZSei9lUFBVNmhvREFZbkhaMWRISVBPMThyTTJKSWV3?=
 =?utf-8?B?VG1sRktPTGZGZ2JYQVNMczI1dXlwQTFIUUxNaUdRdzNXT29aYWlacFJUSFQv?=
 =?utf-8?B?QXpIZS8yUjM2ZmxNUFY2eUw1OWRhTThxU0Nzc2h6aktKcHo2SDNhcjhtcXZN?=
 =?utf-8?B?STVoT2VjSGZxR1ZNSGwwcGpBcElXV1NKTXZKWGJlTkIwK1pWclBmRDI5TnBm?=
 =?utf-8?B?dUhEMTIrdW15dnFEdk1FanRZRm1HR2JOTE1XUVBhMFl3SnV3cTJBL1BIU0RZ?=
 =?utf-8?B?M1gxeFFNUjlXbmRsR2NSNWpOV2dtWG9tZGJ0Q3NrTlhPNFVQYmJQOWJiOUMx?=
 =?utf-8?B?bFlLZDRCL2hVaTFNcmJ3TCttTlI1VHNjcGd2WVQ0YjdsZ3Z6MkNUSVgrR0tk?=
 =?utf-8?B?L2Fmc2diOUkwTUdBa0VPNDdJQ2N5KzAxd2dra0FYMzlKSGR2cXdlWFoxR3BB?=
 =?utf-8?B?NGx6aDNPbkMrNWRteExkUHJlZlZpbS9ldHRqQ3ozN0pNRWpKbi9Kb2pRSkQz?=
 =?utf-8?B?ZFZVL2prdXhFSnNIZ2VlYUQyZVp5aFI0eGlDTmM3N3BXaG16WEYrc2RyZ2hT?=
 =?utf-8?B?NWpVaXBRb2pzaEZrdWxjTitNVitKeDF5aXBKL0diOUdCcE5UY3FxNEN5R0R0?=
 =?utf-8?B?S09hd2dTTE1MeDZRZDA5YTI0M2VHWFdXL0o3emlyNFo1T3djU1p4ZDdMeW93?=
 =?utf-8?B?UjRBQzFhNHBnZ0wvaURLdFlyNjhzYkdVQ0sraVZCbDJTell2eko4Y2ZnTmpH?=
 =?utf-8?B?bmozeXJEM3E3L1ZXUjJzeW03RmIzazlvQ0FUeFFSam5Qbm4yWFYvTGtkdWdl?=
 =?utf-8?B?STZPSlZWSlI0VGVQNXRIYW5IRzZiekhMNEYxVWlmQmFtRVV1eGZ4OXc3YlRh?=
 =?utf-8?B?WEVlQkZ6cE1KVENqM1luRllMWU8wNHRzRzQ3NC80TDVMT2swUkVhUFpyWVAr?=
 =?utf-8?B?dDEzZWRyUjlvb2RpaEZaWDZjK2U0V2NRTmhUWlRzV01vUFYyOUg0QStaUDcw?=
 =?utf-8?B?aG5Qc295cjdrV0Q1SW5MMUVZbGxuUDZaQlRZanlmWlFaeFlBSEQ0ZGNtVjZI?=
 =?utf-8?B?c3c1L2x5Z284em00NFZlblZUTTl3NUdrM1kwd3JnTVMxSC9pSm1tMWl3SE1z?=
 =?utf-8?B?a3JscHp0SVhucHF1R0Q5ZGw2RlRBZUpSMlZ2UWZ0NWFhTTRLREZPdz09?=
X-Exchange-RoutingPolicyChecked:
	mT9EnBfQtrDbO3uAK75+LL26EwvS5tVyHV+YdNuJ8JCh3+2ZyBq6bkszM+IfKy1qIRtuMNSadlKhDAGy2z901b9WEldJu0UtmFwVVQCyNZb7BIEhDttG4ip/auvQqmp8pXMbgIOGk+UWG3LVicLCaJ1nb/TpPEMxq5jVwWSoumtiHOGJgT/ajEunk5BnAkS2xnfudgVxU4r48cooABfeFCSRtMLSEKFYrpeFuR3wKX0h/osT7CRMkTpjExPjBQ34fYO2+i3Gh9/WSwq19hm7ki8TRp40Aa+r7rJCyvtR4Wti8WNGzcoStYlICtoMatNH+C4Pe856sm4FNO2pgW2tzQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7814aa4-acd6-4f79-83cd-08df509698ef
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:06:25.2373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 73T0osduQwXe4/NtCjd1l5k+GeF+02MtrjombO5KlRHBZHycf9M9GsCOVeXA6zX/2srVZ+BfJNYNMPaOaCnQoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB989340
X-Proofpoint-ORIG-GUID: 5uXlawdcRUquZooP1imJjc0gqtuk0TYw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX70LCqtVznhUu
 bFOMON9xYfsbWgJ1DQ1fgq0gKTqffAYQvGJMxSZVNSw0//HDr83SqNGbloIvArNx7GsQQG/fy9m
 ALgUEwPs3DqKS/AyT9xc/G4XRUuI91uEkXShTY5nCMcDN88uK0Kyr6ebjst9AEwl/A3KFb2WdC4
 hxeMj9yFo9uhrgy//WMT2csV95kQooMU+GxqzhwlkU6SlZVA0khTIjKbMJYIHJ86G+R2M+2MZj4
 XLtTHWBqZVHMKf0RiHLOwPHeJ4nBMpO+TSGFd3y5z063/BP1Xw1qQrc5So9MgUuJSs/soA0ivZT
 8vNWQrRugk31T2HmJWcwMDSa3Dl7u/OVcYwfm2MfsJzN0EVTMVgZFUoZrX31jpt4EDATwYVps16
 kT3iHGGQp576ESY1nv1b2CMFYGFehzuQkmJMyL5IPfCATt8L979/FvI4HNNdrwpeyoGmhu05Q0x
 TVCLxdSYleNdMjlMatw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX3PCwnr2MOrus
 B5/9wN5hRkYOviRvMd3e3D6VVE/bSvwqGjLBxOtwt0HEO0UUtKQFBN1cZZqFeCGdUPLTYMEo2x+
 qGleDKBEWlq+dC3RGTePl0T3QOazENQsNeslSPzMEW05OoWu/2Ad
X-Authority-Analysis: v=2.4 cv=X53Hu2Te c=1 sm=1 tr=0 ts=6b105016 cx=c_pps
 a=kVQeibrV0jayZGAE3rze0w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=EumQmTSmxy5rOTnnCFEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 5uXlawdcRUquZooP1imJjc0gqtuk0TYw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 clxscore=1015 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020068

The burnout current sources are meant for diagnostics, to check that an
external transducer is still operational before taking measurements.
The datasheet asks for them to be turned off during normal operation,
so having them always enabled through the configuration is not a
sensible option.

Drop it ahead of the firmware support. The burnout currents can be
exposed through a proper interface later if there's interest.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/adc/ad7793.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/iio/adc/ad7793.c b/drivers/iio/adc/ad7793.c
index 79f8614e649e..eeeb12bddd8b 100644
--- a/drivers/iio/adc/ad7793.c
+++ b/drivers/iio/adc/ad7793.c
@@ -217,7 +217,6 @@ enum ad7793_excitation_current {
 /**
  * struct ad7793_config - AD7793 configuration
  * @clock_src: Clock source selection
- * @burnout_current: If set to true the 100nA burnout current is enabled.
  * @boost_enable: Enable boost for the bias voltage generator.
  * @buffered: If set to true configure the device for buffered input mode.
  * @unipolar: If set to true sample in unipolar mode, if set to false sample in
@@ -229,7 +228,6 @@ enum ad7793_excitation_current {
  */
 struct ad7793_config {
 	enum ad7793_clock_source clock_src;
-	bool burnout_current;
 	bool boost_enable;
 	bool buffered;
 	bool unipolar;
@@ -403,8 +401,6 @@ static int ad7793_setup(struct iio_dev *indio_dev,
 	if (cfg->boost_enable &&
 	    (st->chip_info->flags & AD7793_FLAG_HAS_VBIAS))
 		st->conf |= AD7793_CONF_BOOST;
-	if (cfg->burnout_current)
-		st->conf |= AD7793_CONF_BO_EN;
 	if (cfg->unipolar)
 		st->conf |= AD7793_CONF_UNIPOLAR;
 

-- 
2.56.0

