Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351376;
	b=2tOiH19B79zi7Jr9L3n/GwbpC1XqBEJ6TG/paraa+Tsq4TgHdDjTzPCHR1+QngTWPvCH
	 efaBYjt6K3DZxw1xhY1HuCP9/52XtgZy1F7y/PJCgavDGJHYB2kMdJjG1hYJH4S7+Nngb
	 lJgqGw4owMBZ80UmNBDlggPKbCGAPmU1quNYobfMSQtUFkf+cJVYtmqvuIYTW78KAoc9Z
	 a5gfKQc2uTouAFMPSn5SBb9WyJUXjdWaWEiUyiaV+YI0bfezC0xyDmHLbMmD7ZdSPotcj
	 wwvwn5GMqBrFptHKIHPq3R4V1qJW8k9Zgk1Azg42L6fFwhYkhnRxxqvMToud3WsQNYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351376;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jv+SMs06r0xNhTFlUSLLkRHt8zN6thJRBvH7bItvEnc=;
	b=aXmOyXs++OITZA64L36Vo85EOk19wuVWlKIZqum+LEYWZcmXph1wNGJjq04nry60pNWq
	 5mZrszyUFKrV2TyFocXbsuo4BWY7WRFLlGJZEyha+mbkpEuS+TkEIrkJNqMWh7/senKhq
	 XfOnbQPd5Kcl/vS/GVsCz8wHZiSOGsiFTx8xnJqyXnrWaoCRFsGDoQFRMM5K8/s09RDAi
	 3RyUpuxXNawDEdbIJKSAqfYNRXXprQ8j4YbM9VEJRknOXeZNeK9K7GOGPgA7j4aYvDFmr
	 aJY7tCp7SKVfmd6Vl5IfvxehOG0YkTXBAMFeAulTekRHh77y54H159m1eDICxy/7wYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BZeyMvg+;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=GBx528SO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972D7606A31D;
	Tue, 15 Dec 2026 16:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BZeyMvg+;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=GBx528SO
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFrhj33875876;
	Tue, 15 Dec 2026 11:15:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Jv+SMs06r0xNhTFlUSLLkRHt8zN6thJRBvH7bItvEnc=; b=BZeyMvg
	+nxliGZmjfFKeL70MjsVsd0FUoSb8ZTBZDwJvKxG4rWPtIaMKnHYIVRCWroqfIDT
	GglHyHB4EH6DiDGlKRNR841JliU4Q/1sX7SPwnCwzGSCTey2Rod/DuumxRwoZ3Hz
	WSwM5zPp5Hta14qmfb3/dC6Kyl8GaYhI9zdo/3SnC7wgMekEWDMexSW+iamK6FYm
	At5PJQpLwPnf+ZZZJzq4kHbG4JsWbWx0gMsxBdaz0sRL4HxajAzGZb/p3PqknPjy
	9ooq+OM8OMZCe6ubM6Pt9WH9XXfNUZ/Q5rFIeQhaqGTJ/1L7n12jGp8KztylYlof
	AJfJYsIXUPEKgfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Jv+SM
	s06r0xNhTFlUSLLkRHt8zN6thJRBvH7bItvEnc=; b=GBx528SO4toewuxEeUXxJ
	arAdHLQD0od2Wvw44e2bPw5eHEvPtUoQAOPxpvKXyMRnSierztDks0PGlsRwcowy
	xuNKwwHGTD9uJV4ZAtB5JbV7kxSky6lUei2wqMBvkAn0vgKwOu/6PqQAQIcQGMHZ
	Y5HZVnCcupgdgTjuMVlkZWY0OvMFukJV0vPEYPTunhty2a6qfv4UCK4DZ9ejSYg5
	9BPPMz2eJ8gRD2CYk5bAgJ2gLgvfobfqCpPsdgz5+79wHvLbvuvstPpuorB3CJwD
	2p1JVqbHm3rX8tZHt67KEnnlY5iBL1OBMUv25z0GTKJk2jiy3Yuy/XHwmaCi9XaW
	A==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010029.outbound.protection.outlook.com [52.101.85.29])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jhqrnands-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:15:33 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WtflfPSW22pTsYTV042px0UWxAI/2Vhd6VPRmWB5N1TBgvPfn4ljJbxq/MCxe60VtySfZfXDzjZmIA4zl3XplSNf0HhDrxLTQMZjK4CTJ2udVJDxRt/+g/s4hRCDpbnaf+ijPcXsFxHIi3qWhxaBr/rFMYuvXHzGx4eYWLR52DbPqmpImB7Z3plmWocAU4IvPo2yQczHQmOz97RpRTs4EKhqhELUfiYhOMpT2FQ41UsF9nUHmlvjkdMAez9niUTwrFvU1ZV+SnHVHGpGOK4sqETOQ/b5inVW6gaaTEQNJW3D0UMQy8Y3KxFzaJ9YN6piRG87arIFAfSk2Yfn/0YdRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jv+SMs06r0xNhTFlUSLLkRHt8zN6thJRBvH7bItvEnc=;
 b=jYWuD2fFpijpsmSt3VWBQFv/RuD9JvcKSalajnoWjJyOwOLlO14R0z+TA+cbBBuF0DjqWYOscRy+v73XAgWWJDBkH0GKq/QWiMohhXXVTqaVMiNQ646ZGjXCyZ9fE25nISUG31oFOYUT94ulmBgil0JG9v12FmIP+6+ryRT5jkudd/d/5EIXbWt1tGKgvlGueL4AZRPAf5WJYhs2JQd5logcPjrwREO5fcKoawbmj9J270Ktk/axvdw/Oua+TEqfydM4crdupimoeXLnFhXlkxIMH4FJaZHIxT64F26bXl6Np/Uk1KcwqhQ+JuNOqdU1oeKzMlqb9dFHcMElITFN8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by LV2PR03MB815747.namprd03.prod.outlook.com (2603:10b6:408:3af::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 16:15:29 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:15:28 +0000
Date: Tue, 15 Dec 2026 16:15:23 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-spi@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Lars-Peter Clausen <lars@metafoo.de>,
        Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
        =?UTF-8?B?QW3DqWxpZSBEZWxhdW5heQ==?= <amelie.delaunay@foss.st.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Mark Brown <broonie@kernel.org>,
        Frank Li <Frank.Li@nxp.com>,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v7 0/9] dmaengine: Support bus widths of 32 bytes and above
Message-ID: <20261215161523.59994b3b751fef91@analog.com>
In-Reply-To: <20261124-dmaengine-support-wider-dma-masks-v7-0-5d57df2c3ebd@analog.com>
References: <20261124-dmaengine-support-wider-dma-masks-v7-0-5d57df2c3ebd@analog.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0169.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:55::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|LV2PR03MB815747:EE_
X-MS-Office365-Filtering-Correlation-Id: d56b8fc4-377c-4f6c-a19e-08df5ac6a266
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|7416014|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|261009223327099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 ZOcDYvb3tP3dpyHXfcb0svz9GCpNImZUtpbElLo7i9LFDnqmcl9Gs/ChFNsuF22j8fmV8UTApzqkMQPgHRTVqRk1VJfReTJYprfphhSlvCofgB3RlIXPc3RNLOPZ9pWdRaJ1UPB54ZK4POx9P8Y5wlZ+VD0VPUj204EQy2l8wy1dhRVQOCI9nCjgW0SWe5zELwTVhI+RQwciJ4Niw4OjL472okoH4NEPZfuoyk4n87vXhdVG/e65Fm3Tw04T0/hfayPrb9ADidUOvf0o1rekCIN9N/4diku/GNZP24QAZhGgWma2Ms86afuE15UaDy6SIm7lLg6Y0mslXUXovO/ZpcQzN0ALOiVIJbi5sL3Jsm/aRba42qM3dNz6BNkCkn0Mn9Jv0uSF5mQBPa6YLcd0pv3P1uWRgv9+4UQingywthqzK+iJRrb39gvjliRRwT9WDC20VqAqlf8XIzsQ2PdWqSRZkts0ErPn62UeuTxrlfXDGAbhuND4mcXXQ2Hty4UHNDuL4FxOEvlYOl3Fp1UuoNZ5ep8c4hmmfx6PCXmiGeEiIAiIZRS1pRzNvTIN5/+vG+3vfmj2p98U9uopPG34Fze2/nacMF6aBguTiPxf3hM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223327099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?bGxzSWs1MTk5ekRIK0hDNEVqNUQxemZzbnN1UWlDU3FwdHNHL09hSy9RVlFG?=
 =?utf-8?B?NlhZc2srTnExWEEwK2I5cm9UbWdOa3hPTWlUQkRUUW0wYXQ1TkxoVTRua2VF?=
 =?utf-8?B?RVZZSzF3VVE0cms5bmpxN215bnRJMDZCUWswSDlrbDZldENrcTd2bmduMjMv?=
 =?utf-8?B?RFpnVE5ocjFiM2V5SmhtTlJRZ1RMVlRESU1sR3BZMEt5SnNSUlRaUW1oU3Uy?=
 =?utf-8?B?b0VXaTYrc2I0SXZhU3hqK1BTbFZDN3l0OWFGbXZJeVo5TVZ5NHkzc2UxamFZ?=
 =?utf-8?B?c0MxaWpldUZrQlNMQlJUOGlqWXdsZ0NCZldsQ1FOWlpVUllGd1NkNUNVc3Vo?=
 =?utf-8?B?Mm1KVEN4U2JaakY2WjdBSVJ1TFVITnJGeitrSExyVzJXT29mdDlNZHdHcjdK?=
 =?utf-8?B?MzA0cWxSWERxcURxUHFpR293UnFTSndPSDNIUW9iZjM0QjcrdkljR0VoWk9X?=
 =?utf-8?B?KzRZcHhzS2RrbkdmdjJSRmVNTFR3KzBYdkswSGZDektFME1XZFVjcmVFSDNs?=
 =?utf-8?B?VndUTFdlbmh2VGZYU0M5ZVViWXh6YmpRU1lTT1lYNUVXME5EWkQ5ZG1Ya1Nr?=
 =?utf-8?B?YzRQNTAwOVZiVUs4TWhDRFR6a25MbzFiQU5Hc2E1dHpDRGU1ZjJZN2wyK1lW?=
 =?utf-8?B?eTlLYXBNUThBNEFCWTRSN1dKVGhOemtNS1dNS0hOMlRHRVVRNVdrN2F5MjRs?=
 =?utf-8?B?QmwvdzA5MlNjRHpxcmYxVUlKZDR5ektvcUZjcnE0ajY2djJVcWJQMTF5dGxC?=
 =?utf-8?B?NUFIYThGRXNTVkpWeXhZV1VrdnY2WGk5cUIraU1kUTVlbGhYRVNLaUJzQk9W?=
 =?utf-8?B?M2lxZUtzbWRJdU5WNTJZZ1dlV2cvdFB1RkJDQ3dWaGRFbjlSOFg0cmxua3JI?=
 =?utf-8?B?dFBjQnh1U29zQlV4YllVNzUyT3l5aERqOE1YYkdYSlNLMmJ0U3JDSU0wV01o?=
 =?utf-8?B?c211emxLV1B5TjR4eXEzNkZlYmhiUkJnU3dzdk1HaHNXVUp4WWlWVU1IaFRr?=
 =?utf-8?B?NFVQSlVzZVg3S0I4NW41T2JBTzFuSC92WFJMNzBLcXltTGw5N0xlb2NPVXBR?=
 =?utf-8?B?T1FLRjMzM0wvT0NKQTQrRTIzVThPT21KbDZabnlQallPYTZBRFdzcThDdXpt?=
 =?utf-8?B?TVdPK1c0SHF5eENRR2JWeWp4K3BYb05raTkwOE1sMkZ6R2ZESDc5ZTRGZHR6?=
 =?utf-8?B?b3E3WXVYampST3FmclpqQnMrZlM1bnJNTWRXcVloaFZnRG9ib2lhRHJYc3NX?=
 =?utf-8?B?N3BZNHhOUkpQMnFIRGlyTjVuc2RpNWUrUVFkSHl1SE9FUTY3aEptN3A4TGJs?=
 =?utf-8?B?N1dweGJJUFpoczJNbWJtMmJGY0pqZEpxbEtwdXlybmVnSEcrQmczN3RWb1d2?=
 =?utf-8?B?NmJpZTRFQXhEOXZ6T1R0VFhtU2tnT3pldjcwVnNUcUNIN3JPQTllUlVGZE9Y?=
 =?utf-8?B?T2M2QmpyMlF5bng2aTY5Sm45VTlYSmc5cWttUkQrWjl3dGdiSks3aXdGQVkw?=
 =?utf-8?B?aE5kdDlMVy9SMHVQbk9jbkJIVHNJVVNCbC9QWU1wVWhzTGh1SWpncjlQbmQr?=
 =?utf-8?B?K2swZ25kUjZNZjVLQzdCN2RLNktqK3lENDFiY3lqd21xdGdJbm51MEQ0dXk2?=
 =?utf-8?B?NFlvTFJGL1hRTXpWSkFRRnd4MDJiZnFqRllyZldoZ2pqeDZKY0dNaE1PKzRs?=
 =?utf-8?B?dkVqWml4dHA2MmtYb1NveUtSeXJXS0NJdnQxa1E4YWh5cnBWM3V5UGpvOEE5?=
 =?utf-8?B?ZXFCZlpHVzJnZlhxSWxaUWpYNWVqTEJMMmZWWTBhVTlFam9vOHFQaGdWRWNV?=
 =?utf-8?B?N0hkbm1heDJLVkZwUTRTUFpTQ2JrK3d0Q0I3MWZESDRYT2lJMnhBZEEzSWE0?=
 =?utf-8?B?dktrR2hnZkU5cVBLRHpOakozM3FuSWVxdU1DRGZ2YjlHUHd2SzdNUTh2aUJX?=
 =?utf-8?B?TGxMT1cyWEpQbzhWWmxyUU1nMlJvTVN0M3lhY0xrdW83MlFkNDJpd2YzaDdL?=
 =?utf-8?B?VXNxNW9zSVJsMjlSbkpnYUltYkIxejYwR3YyTmMyMjc2djIvanBzSHpDZVdU?=
 =?utf-8?B?NVlQQUZGUmc3RzNOWXEzdlI2Y1hJblIvYTI2RzM3QlUzTllMR05ZbUVjUUVt?=
 =?utf-8?B?ajI1RnZQN1JENzBSb0VBU1hKb1d5eTlVZ1Zkb0RiT0crZGJqeVN3WTBJWE95?=
 =?utf-8?B?bTBZT0ZMZ01TR0xVbUgvdHJBYlpTeGkrYVJ3NWV4b2lzelN5T2JKNTBHaTFp?=
 =?utf-8?B?NDBMM1ZxWXkwZmF2bDZiVUZONTJQVEhwazNodjJGZFRGdmNsdlQvZWhCMTZC?=
 =?utf-8?B?clV0TTBCMjE4aXJJVS94N2xhSDVmKy9Na2xIRXpqcU9uMVVkM2h6Zz09?=
X-Exchange-RoutingPolicyChecked:
	HLiy34Lwgc93EY2ZmlAYMqf+5MR5dr74gozpeYeXIcUHtuYn25L0fhKISONXo6NMZGQ9LdfYZDWUYtVp5oWS7te43Y9qfgIw9IDWp5AkA01wp4lMkWNKHMKXqfXg6JgeTADcERd+ELCKfEsfureB40xZG9fUHUrWLXXn49F29JxGCCUcVBE98o6uQFgXWYpscJBDC8ujApOasuyrn9smt6oKop9wupBqC35va7KEvVcQLcve/+H1yFL7TnwB8sjblip04PhpHLvdDB5FbsNdpHAKjbnKUyt6dTwXcNXzq5Z6ODrB9Q3jBPcapXBioq1p/DIn3uC4GQxLsUmO/7lFpQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d56b8fc4-377c-4f6c-a19e-08df5ac6a266
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:15:28.8671
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8CUn8Op8OHJcf8MMplYjVavPCw57fQpsk5ag92W5oZmE7v+sC8LLJkIrK6DjcS/iU58ijCihq0Va/jjBreRwhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR03MB815747
X-Authority-Analysis: v=2.4 cv=fvlJ914f c=1 sm=1 tr=0 ts=6b2167a5 cx=c_pps
 a=wUQTFLLo3/oASVCpA6ZfNQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=gAnH3GRIAAAA:8 a=QjmYM9AQBhmNt4PxVLIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: qkUYpaSeZm9fGVpxTos3l7jVrtG12ZjH
X-Proofpoint-GUID: qkUYpaSeZm9fGVpxTos3l7jVrtG12ZjH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX6p/Uvtt53cqc
 7K6oTzXMqUhnqpbSh89yrKszfSDDj+bto3WWJuQh/wZjBvBkqj/DDUhJLx/Z22ROp0CHDsdgAOf
 bxskqmkdCrsSblnQLFpT3JNRnZRI5nH2LKkCNtKRkaNqzXENOtQtw4YAjTx6Bookqdc+kdT01jP
 WvKqkihd4sDk1s9nrbbMO8ANF77UE+m9JiOE4/cO3z+pt/yTh04SgCGt5tuVSLDVxf/acDYEHOb
 n/wUknsHfCMQ7xPA0utqkvJ/7WGNf5l2zeYMz3xTUY9buSRjgwAGJxl//X2rxyPF4Ms65DuH9De
 kazXYf8aNlLkE0Fq5yUwYzlaI9hkoNLP690kVzrDRjbsjHe2k8SFl7+TNEsCK0UWYMKsLMpTZ1K
 HobZNHFuxSUNe7JXFcDnjsxNbeKtywfUFg+F805sbE3XqHt03zgLDXeVhstgzpl+uwJ35CNeNst
 IQjrzDVv0dVJ+P3qPPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX2FNRuW5NOKUo
 AHYgejCVP6dqu3rp5ZG6f61AHF/2sOkDwUuB0sIW7W6jFgmThPW2kKhJ6zgWrkYIas9izcrw7RI
 UmmKYEqU14DmRw/zEumHMRaDcwKlaUCuxrDVi6MFzJdUZcVsdl2B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150064

On Tue, 24 Nov 2026 11:19:40 +0000, Nuno Sá wrote:
> The DMA engine slave capabilities advertise the supported source and
> destination bus widths through src_addr_widths / dst_addr_widths. These
> are plain u32 bitmasks where a set bit's position equals the
> corresponding enum dma_slave_buswidth value, e.g.
> DMA_SLAVE_BUSWIDTH_4_BYTES sets bit 4.
>
> The consequence is that widths of 32 bytes and above cannot be
> represented at all: DMA_SLAVE_BUSWIDTH_32/64/128_BYTES would need bits
> 32, 64 and 128, which do not fit in a u32. Hardware with wider data
> paths is becoming common, so add a representation that can express these
> widths while still using enum dma_slave_buswidth.
>
> This series switches consumers and a small set of producers to the new
> bus width capabilities, represented by a dma_buswidth_mask_t modeled
> after dma_cap_mask_t. The legacy dma_device u32 fields are kept for now
> so the remaining DMA controller drivers can be converted incrementally:
> dma_async_device_register() folds a legacy-only producer's u32 into the
> mask, so consumers only ever have to look at the mask.
>
> Once the remaining producers are converted, the legacy dma_device
> src/dst_addr_widths fields can be removed as a final cleanup.
>
> This issue was discussed before here:
>
> https://lore.kernel.org/dmaengine/abkoXXbaxaiqbBuX@vaman/
>
> Changes in v7:
>  - Rebased on top of dma/next
>  - Patch 8:
>    * Given recent changes on the driver, needed a couple of more straight
>      forward conversions (no new API was needed for dmaengine).
>  - Link to v6: https://patch.msgid.link/20261014-dmaengine-support-wider-dma-masks-v6-0-5b3ffdef8191@analog.com
>
> ---
> Nuno Sá (9):
>       dmaengine: Support bus widths of 32 bytes and above
>       dmaengine: dma-axi-dmac: Use bus width capability helpers
>       dmaengine: dw-axi-dmac: Use bus width capability helpers
>       dmaengine: qcom: gpi: Use bus width capability helpers
>       dmaengine: stm32-dma3: Use bus width capability helpers
>       iio: buffer-dmaengine: Use dma_slave_caps bus width accessors
>       ALSA: pcm_dmaengine: Use dma_slave_caps bus width helpers
>       spi: dw: Use dma_slave_caps bus width helpers
>       dmaengine: Drop legacy bus width fields from dma_slave_caps
>
>  drivers/dma/dma-axi-dmac.c                         |  13 +-
>  drivers/dma/dmaengine.c                            |  23 ++-
>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c     |  39 +++--
>  drivers/dma/qcom/gpi.c                             |  11 +-
>  drivers/dma/stm32/stm32-dma3.c                     |  37 ++--
>  drivers/iio/buffer/industrialio-buffer-dmaengine.c |  15 +-
>  drivers/spi/spi-dw-dma.c                           |  13 +-
>  drivers/spi/spi-dw.h                               |   3 +-
>  include/linux/dmaengine.h                          | 188 +++++++++++++++++++--
>  sound/core/pcm_dmaengine.c                         |  20 ++-
>  10 files changed, 292 insertions(+), 70 deletions(-)
> ---
> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
> change-id: 20260615-dmaengine-support-wider-dma-masks-5aac12497e27
> --
>
> Thanks!
> - Nuno Sá

Hi Vinod,

Just pinging this one.

- Nuno Sá

