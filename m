Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798043189;
	b=r+lxniPjycrj2q+TeU1Bf8wTmrRc4rQSL422thLREhTGOlE7j5PuxaFgoEHaBneGT8vr
	 oghnkLJ5GWUOIMjzIRxOiOv2KshbTxDinvj8h+9zyafv2ccI22itN+titgZ5HSAY2USzb
	 a4Kka0jk2dxnHOHXzGhoqZgcpTqGKB8lW4rbngxOB44n4iDNEnAiwpzr/ONlT1Zc9clfr
	 mWjnNNY9dr/kcnxNIFeWL40xQ3oksAvzge+h03k918mOIcqcg01UaOo+DLDX8sjYI0Qd9
	 p3KhyLlcy4/8mhQuJSGHCOHi/qNGDD+iDbxXQXrbNy8k1HpLBHCrryEgqTPiOC4W8lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043189;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CViTIAtTKeLQkZdDDBMw3DZUwg84SLZG568yPTf8Aro=;
	b=bJK7l/3HdDbezarK4p4XTWD4vgXoCSwHf8ootUWMl7UZzrrFKJ5x555a6Y1HtOj0Vsz+
	 qmiYV2jWeKXJTqh1ZX2+6VMHRO4IgmCWToTLN5FogrHbEXCPtKnMeJhsb7PRmI5VZvc9V
	 VQ4dCAvN0BeE/57N7EAc558tbm1MJAZwi7YlEkThA946u1W2EnMnRN306o+NIi1lBmcfI
	 LVm2SJ2MD1sHGF/in17JDuLHHkXA9IYXamAuw+KyTZMxqhH1xcQEeA9O6vsEno0LgaOpL
	 zbxo/pldFpj6fd1eWgEKIh7nAVELd57racQtlhRlnf+eQFu5BGanAakMfxGgP661Wnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q+E6Daqw;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ak9h18SE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2865D606A681;
	Wed, 23 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2865D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q+E6Daqw;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ak9h18SE
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFnebp1419110;
	Wed, 23 Dec 2026 11:26:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=CViTIAtTKeLQkZdDDBMw3DZUwg84SLZG568yPTf8Aro=; b=q+E6Daq
	wac9BEvBkJC8Km6u/IRfrANOYfjw7JuQNhalsrrbsNkFf++Eph9Vi4OEg6u2Q0Et
	FKZlcpUUfyWbupeHSKhufyCX3CGAIl77xunUTx2h8Yw3uNFlAXUCtnPMI16nJnPy
	+QEs+KW76fYLb8OYd8/AYh6Y5sGTu9sPOUHX5VZcfN8Rd/azY3GpBE6nV6CLlcyk
	r1G7n/CBV5nFhR2Dt4PF3q34Y9keQDF4ugLdab9rkN/lH5l0qX8UEhC5vIcVAxVc
	9vEiqnFxfqwmLM0+X0shGgzwZnZgWGq6tx4OaOPANKVh6iPtSho1hhLq+aB2iHdM
	aR68C/HMHSN+YTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=CViTI
	AtTKeLQkZdDDBMw3DZUwg84SLZG568yPTf8Aro=; b=ak9h18SEPr0wPQxiYmwQw
	7Rx6V1HQJL4jtElptFwCYQm/YM0fc+X2ROp74D+t34l5DzJfrTsyCpGeuICAq85H
	qfJfmQfo9QOwIvoh6MAUfTG0G8VaaJliDI6xQcYEzcQ5uFaHQrrNzUd23994y/Km
	SWsG52nWsTLRHdu/P96H+DvfJKIGH173CTgyVyM5jg5DUv9qlN6V55J0iHAkImfy
	vqccXlEgZYak5Iay27rONRQOsPJb2VUpBIFi2+SVuvOA8BT7eNyL7wY1cAHGxWdF
	4ACwQG3oIMVOUH8jRogSQkS5rjS4O6N7Kk2Lvnu2NLscloKHkwOc7HkDZF25Ooj2
	g==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmg8f8ac-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 11:26:18 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JMpu7nDx13kuGsBXDAMDreSY/U6PlYuvYJgITWk5GRlybxQumZtGEiW4ygQyVPC/HZ389tPxWGRrNAaWMuhOJlzmhroNwUJ6kl+27EleH+XkEiVtZHTBgbsxNaoBgiG3z4xT0yoysEw5zJLs3zFoaLjavDp1VznLuwFPaEoI89HXJD9oTlLeQMS1Jeka9E6LZut/eFe5m/AkBJ/pCFqfY3AH79AExT1sv39zwqLpP5URd7qdoYxkb/m4rAOLCS/o7owc2Y9pbsotwqKGBa1rGlFpKTcPvvNoIHZ3hCESUowuSOtrnzqHbl6nZvvO83ilJJEBijXVf1KkaSza20NUww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CViTIAtTKeLQkZdDDBMw3DZUwg84SLZG568yPTf8Aro=;
 b=BeNFow4LO+rHj95Qve9sXf5O49lPhFNmwZnc82rX/tM7qSOhwEIuQPF5XSObWsdRe0FKgW9WKxeBfKU1XjAuCjB3SH9YgToU/1jdMvC94wLpUeoSP3guvxMqK9KPUu+l4x2o9rjWdxIwaTx/wPnWo+BrUzgKmqlW1BAKhzNoHhe0Kt52Aw7B4c7/PcMFj/WnhtU4AAjunKNcQEw3KVJuHDC+pTH36ppieXVrHwLsNM0vKAe9OOH1d5KHpGfqB7OAot4s8/lWk25RSXD+KnfnE4tiDeQn5E837nzANI46jsqfmlEiS5pSMXqdhlR+aBAWlyI7DHCGLbABq234iLiH1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA1PR03MB6340.namprd03.prod.outlook.com (2603:10b6:806:1b7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:26:13 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:26:13 +0000
Date: Wed, 23 Dec 2026 16:26:08 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Bin Luo <luob87709@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with info_exist_lock
Message-ID: <20261223162608.80b76439f7e0fe60@analog.com>
In-Reply-To: <20261222111101.389-1-luob87709@gmail.com>
References: <20261222111101.389-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0177.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::8) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA1PR03MB6340:EE_
X-MS-Office365-Filtering-Correlation-Id: 62ebad81-a9e3-42a1-f2ae-08df6111759f
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|10070799003|23010399003|366016|376014|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
 s1pURiURo5fdyMORXIcr3nize9BdXSc70qbmd1D4I6wDelu5Pt5VgcvpRBXIxmUCrt8w1psKL28pXE9bKOJNV+HNHdm2wpy7FYgY1tUePT9g8+koQyVOWOSuplTFIJpHsJOW3YGv4ci4NXjQy42JYHoKNZQBcXcjXicjbQPcVszzq4Yl1BmbA/N225J1uSwf9Wo+vdgaIJ20JnJYbyn9tYBJCPYkO9JuE4s7hmPXgaJ6Gkn8k+MWeKjFjqfalz8ERowPPx5CbqIli0+mQ2w5v+uOz8cKDStrICFfbGFCtkwvB7KybsEFN3wGxTcV/yyvq1Fk4S4roKI5cLD5CWmxYcPtYnul42yAuPeurN+ihw4QS0oTo/ILE/RuxCvDjhi0sdd0go38adUPZKnvUCM7kKZQLwH/qzy+gZsHaGIkopd5b4jwuwJwqIbQ+YNdofG1GOWbf1DBn6jzhPBICPbanAn+iymqF5fYFnuztkiRqE2bF+dqz5auTEdb3hF0BhqmBgBZwEGKjvYUT+LcJhHR5KjvWnH/AHHakAHd+mhKWdVK8rIVTPjBriyAtT20mhnIIRd5gccDTOgG5yAb4EUHk+nF9m4OvMUO3ZXYf8+ry+INrOetRhOU16xz/FWQA38ZUSfdDwmdI2wcAEimNTVT0r+AHoO2kqCTzilTJk+Ae1g=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?M2ZrbnBUQVpvdE0waXQzdXdnWTJiMUFUWnk5VEVFb0oxeXNYMUtMeTdDY3Zo?=
 =?utf-8?B?RlF5dVA3OVpCMENScm1JOWl2UExsVVJ6MWJPbWN4azk3SFl4aXg4am00czdn?=
 =?utf-8?B?cGdVcElSSG11WDVjaDFSaDh6R0VJSVgyV0dQaVhSQ1JiV2NOR0wyaVRkdnVa?=
 =?utf-8?B?cm9mWkdZcVRXeVAvcHp1T1BmKzJTcFUxM0RVWmVOcXZkMU9zMXlubllzU2xD?=
 =?utf-8?B?Z1dON2R6TGVOelNJTkp3bDBHbzIrR253K0YxYjQ5Z1g3MnpGL3JqTWdiSCtw?=
 =?utf-8?B?TzBzQUJISnJYSzBsRFZDTnByRmRSTzRIWThSTGVIUW5sWEczNWRIM1l6cGQy?=
 =?utf-8?B?WVFiM04vMzgvVFowbXYrYXo5RXF4WHJvZTErMUlLNjRTcTZmMzBMRzRxUFN3?=
 =?utf-8?B?VzlGN0dVSmhPVnBZTzQrOXozWDhiTXVCWWJ0R1NxdEFvVEQrVDVpSVFOVmtY?=
 =?utf-8?B?TjhPY0NIb1NCZ1R2QWNlWVMyR2s1b1dBZTVRL3hVUXhPbHU4ajZUNkd6ODRB?=
 =?utf-8?B?UjhFdDNtVDdjbnNKSm42TXA0alArcjByYVUyc2s0WHE1cDBGTjQrV2l2Uksz?=
 =?utf-8?B?OUljM1JYdjZvSy9MMlo3aGJoRzZtZmE3TGNjTXJVcnp0TytteWR6TVZSOGha?=
 =?utf-8?B?c1hIQ1RxTWEvRFFrV2NuYlJzcExQeG5ub0xIdElCWTk0VTRscU9CbTFUSXRn?=
 =?utf-8?B?NjkrV2w4Y09YazVUR0hkd2lsZEkzQnEyaXVpUHVhTUhqMUQ0TDREdlJ0TFZm?=
 =?utf-8?B?VUxmK0Jvd08ycHhxVjBFKzRId250RXBodmpVYjlFNXJocktpWkFabzFOZjNY?=
 =?utf-8?B?SGdJZWlINHVaTDZDdGJvZ0JHZkJVV2h1T2wzWFZhaElLNk5KZEFlWHN6Zzcy?=
 =?utf-8?B?czM5bktqQS9UTC9aMksxdVVRTVIwTXczMmtSQVYzdUFZNUFVdEVydTA4dllR?=
 =?utf-8?B?b2hsWEMwejVzT1kzMUlHSU9WM1BqK2Yva295OFF0T2JSZmdQQk1nTmcvN2NL?=
 =?utf-8?B?KzIrdnRvK1pIeXZFSWNGdFNqQkNFamF1MmJqNndJMkpTdTA1RkFBUXJNU2g1?=
 =?utf-8?B?RUdwUFpFNGw0dlFETjBZc2FvdzNpcGp5MWdYMTFWR01Vc2FweXZ6c2NBLzVv?=
 =?utf-8?B?K1dHdjdFUGIyZjdJWnBwMFNLYU5vT0UyVGwwVWlkTHEwM0pWbkUzT3A3OHhy?=
 =?utf-8?B?cjRHREZCRk5xNWdXU0lreGJnNVZKb2d6Slk0Yzh5U1ZRbFhQZXRDdE0yWWYx?=
 =?utf-8?B?SkhKcHd1UjVyU1RDdjFFcmhRbTVyV09yWGdJRi9NanhKTGI3aWJwMXRTZTJl?=
 =?utf-8?B?NDdsMlhLNGxyWEszRk5lSXU3U0o0bStiajN6TjhjWHBjalg2eFNWYkJlWTFW?=
 =?utf-8?B?ZEk5K2FRcDk2L3dseVB3WmV2SkFVN0RISm5UNGJYL2QxaG1jSzlWWGNKaUxU?=
 =?utf-8?B?RTczSlJzMWFIN2FSVjRLbHQxZmVyK2ovcjd6MXc1VWZzZ3lqNGMrQmVzOC95?=
 =?utf-8?B?VW13M0p3dm9WQU9YZDFUNHlLbWxKQmFyL3JBUDVoU2lZWktYUFJ2V2pBeWJw?=
 =?utf-8?B?bXVrcXoxWUFWb2hUU0NCZ3VXaHJvWG80MDhjdE9ibmtsTXg1WXhqZENjNnBJ?=
 =?utf-8?B?emRwZFpJWnJxTGZmaFBrb1crS0NwUjJGNEwzWkVMQ1pHVnp0Kys2bnVkZ2Qx?=
 =?utf-8?B?eUkvdDdML2l1Y2psQkFuZjJlTS80UXkyWWFMUVozZmZGcWpJVUFqOHZiaWQx?=
 =?utf-8?B?OXU3VlJGai9DT0gyZ1hRTVJLd2JpNzh1Qmt4cEpudE5DUVBKYjU0blk1UkNN?=
 =?utf-8?B?d2ZjSTdDRmo4VEFmSmJQK3hVaHVqWmFSR0hqUVJNcDdzckIyS1J0MGtMS3pO?=
 =?utf-8?B?a0MwVHBnWkhCaUo4STd5ZkhXTFFYNW9GTmlKcTdGbC9lcFVzZEE3TjNzK3Zl?=
 =?utf-8?B?ekF4V0UveldacGQyM3B4SC9KM1dTcUduS25JVTJqVURpZ3dKakk5d0d0dlI0?=
 =?utf-8?B?ZEY1MUtJeVhHdHNjc0pzYkRkRTFEbW10VUV5TVByR2xqbUFvTmx5NU9wM0xj?=
 =?utf-8?B?eXVrSy9JYmZIS1dWclFxeHN4NG1WTG8wUjU3VXhYUVlseWprWktoeUhoa2RL?=
 =?utf-8?B?Ymc4RitjcDNRcWNUZ3lBTzJQMU4xWm12ak5PK0gzYlB4UWNsNjJtcjhHd1lq?=
 =?utf-8?B?bk5CaWZXRWNKZ0hGYzhQbHVQZE5nWVk1K0xEbzdoWWtBWkNmVnVSZlI5WHVo?=
 =?utf-8?B?elFYZEhTSlNDd3lNRUtQaGdjZmMxY2VLTFc0cU0yWHNDdk9MNW5jbzVYd2d2?=
 =?utf-8?B?dm9seUlQL29FZlN0VXFzbnhrb3V0OXJKbWtRNmRFOUVrbFR4YjZrVzl5Y1U3?=
 =?utf-8?Q?VCJR85EhdTifIz0H2sd1pLCIgW70lVeq1eKvjWK5sENB5?=
X-MS-Exchange-AntiSpam-MessageData-1: i/TaJnb0Nsy/gA==
X-Exchange-RoutingPolicyChecked:
	iF96BTPgOukx2Tw/Uk7x9r1peZA8uGJb4z3g0uxJRl39hoUkqv1r/S1VjX7uNi5C7pUcMk3XoONZLiPs1hZnwVWE65nD0s+ZOKO9+h1nuTju9AWxtxBvSOnzn/KwI14QsLni59qgObYJKTbsPeU/sLc6pGOHBMGYDo9CrCIEByETOoD+ErwN8Ma/sv1qqhz4s+Qe5jRVx0DulRimzBlDVU29G93Mk6ql4TrdGOnfOHfnVEZoIx668u0vGLrSXmh8CGWGwePJiNykUvRpaeUaj/GvVXarGugeh054FVjKsgEp4YeLIYHx+vhudHRXT/W8odkyhltb0vUHHYnAe7+ALQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62ebad81-a9e3-42a1-f2ae-08df6111759f
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:26:12.9664
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 399YpHNv+G3kxMZEnl+GW46M6p3wYov7v7FJlrS11CjinTiZKTD5D0kZb5htMw/1KGcfx9Z8RzfEhAolIb8ZRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6340
X-Proofpoint-ORIG-GUID: I6FsUv8xUOM76W_x7naTrJBIdZyr1zjR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfXyOHJaJpTBlX8
 umUbuO8YIvX6Iqw2IFm8xmzgWKzmS5dJ8eY/L2nXMooBvf9Xzo8fqchqIKuMlKckOVc02dJNGpy
 sskDyu2sJsZoFMEWNuTelNoILDUvrtnf1DmKkBlOUlsu2S+Wopee
X-Authority-Analysis: v=2.4 cv=ao0nmiZV c=1 sm=1 tr=0 ts=6b2bf62a cx=c_pps
 a=cN7CqoUBHbDFA2NMQtMNyA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=s_tKEIQpPTqk5ZR3kcUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: I6FsUv8xUOM76W_x7naTrJBIdZyr1zjR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX3NeGp8oeywsP
 wfRmNvoMxcWfErfQ10Ph89tzIQcepL8YGPbCevs38VXO7RIK++hDFX2m4F92AUxBgqdc5MQSdWm
 hUgwwon1i3yOzlxAwZ6nfZHYHZHJb3cn4XSNcnFHVPq7cODPovPcw4SwIEQg5zmlAyH9HUMBpQH
 zW5JrEt2F3j6wIhiszq28IfgGR48XCyiuUkDExWQgiXuriEaFLQiSQ1O+uuEw/aT9pEKSFySwCN
 I7NNmQJ7mtwyIBdSR+l4k4OnoygTzC3VKpbaqYjdlEyqxmpkOtsH8HD/pto3chR3VQ23fx0Q+V4
 4RMZKIbIn1hKn7Cf5HIODIvaiBUC3U+9iRpfBV7J+yq+wPKvXohhjKHRHAFbZ//IlfP/F+TgAeV
 fUklYRl5neujqwUQIgbFy01VLegfsPNrld54g9eAPH623BQ1a5vRXiNCAHcJNPo+BfgJB77bC1j
 4ErYR6LtKrTzGHqv0gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230063

On Tue, 22 Dec 2026 19:11:01 +0800, Bin Luo wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> iio_device_unregister() disables all buffers and sets indio_dev->info to
> NULL under iio_dev_opaque->info_exist_lock so that open file descriptors
> cannot invoke driver callbacks after device removal.
>
> However, iio_buffer_read() calls iio_buffer_ready() ->
> iio_buffer_flush_hwfifo() without holding info_exist_lock. Even though
> iio_buffer_ready() performs a lockless check on indio_dev->info and
> iio_buffer_is_active(buf), a concurrent iio_device_unregister() can clear
> indio_dev->info right before iio_buffer_flush_hwfifo() dereferences
> indio_dev->info->hwfifo_flush_to_buffer:

Unfortunately I don't think this is fixing the real problem here. We are
just putting a bandaid in one place. Not sure if people remembers but I
have raised the problem we have with buffering and the info lock a
couple of times. What we have now is surely not thread safe given that
we do no locking and just do a read on the pointer. But my complains
were pure code observation and I never had the time (and the will tbh)
to spend sometime in trying some reproducers. I have it in my todo list
though and now with AI reproducers should come cheap.

Basically the complete iio_buffer_read/write() sequence needs to be protected
in order to have some sanity. Now we might not want to go all the way
down with a mutex given these are fastpaths (though not sure if the
contention would be really problematic - maybe with real multi buffer
scenarios) so the only thing that makes sense to me would be to gradually
replace the info lock with (or have them both) srcu. So readers of
the protected pointer would not contend and the only contention point
would be when unregistering when syncing is needed (which is really not a problem).

- Nuno Sá

>
>   KASAN: null-ptr-deref in range [0x00000000000000a0-0x00000000000000a7]
>   RIP: 0010:iio_buffer_ready+0x1e2/0x2b0
>   Call Trace:
>    iio_buffer_read+0x2ec/0x6c0
>    vfs_read+0x16e/0xb70
>    ksys_read+0xf4/0x1c0
>
> For drivers that implement .hwfifo_flush_to_buffer, the same race also
> allows the callback to run concurrently with buffer disable or after
> iio_device_unregister() has returned and driver teardown has proceeded.
>
> Serialize iio_buffer_flush_hwfifo() with info_exist_lock, checking that
> indio_dev->info and its hwfifo_flush_to_buffer callback are still present
> and that the buffer is still active under the lock.
>
> iio_buffer_flush_hwfifo() is only reached from iio_buffer_read() in process
> context with no locks held (iio_buffer_poll() passes to_flush = 0 and never
> calls it), and driver hwfifo_flush_to_buffer callbacks only take
> driver-private locks already nested under info_exist_lock.
>
> Fixes: f4f4673b7535 ("iio: add support for hardware fifo")
> Fixes: c6f67a1f55a7 ("iio: allow userspace to flush the hwfifo with non-blocking reads")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/iio/industrialio-buffer.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/iio/industrialio-buffer.c b/drivers/iio/industrialio-buffer.c
> index 4294101..1a5277f 100644
> --- a/drivers/iio/industrialio-buffer.c
> +++ b/drivers/iio/industrialio-buffer.c
> @@ -82,9 +82,15 @@ static size_t iio_buffer_data_available(struct iio_buffer *buf)
>  static int iio_buffer_flush_hwfifo(struct iio_dev *indio_dev,
>  				   struct iio_buffer *buf, size_t required)
>  {
> -	if (!indio_dev->info->hwfifo_flush_to_buffer)
> +	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
> +
> +	guard(mutex)(&iio_dev_opaque->info_exist_lock);
> +	if (!indio_dev->info || !indio_dev->info->hwfifo_flush_to_buffer)
>  		return -ENODEV;
>  
> +	if (!iio_buffer_is_active(buf))
> +		return 0;
> +
>  	return indio_dev->info->hwfifo_flush_to_buffer(indio_dev, required);
>  }
>  
> -- 
> 2.43.0

