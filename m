Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008322;
	b=r3mdlXFB1Z5wYmB0n+K2O0XcAH8buCPWJU7nLNyUASJXQT5KBMqNSqNIYijBp8aPVOSO
	 kmB6ZBT5DrzS4fPHWRFiQYJo0nuRsIkB+QjDBy/fZbWXcvBtvpMlWgVDQQhIQBqu5pb/0
	 lhBuriC55jzjXe/r/v3aOf3PrYHvGY7+tvu9ZLj2lWx/Iogvb8kwTI/feXrxaghmgmG5R
	 lUGh1uf3P3413BXbJ/rhAXQvidLI3MIjQXsXFi6yn7yKE9ZpktlV1Ss2KK0GzVFTmmzn2
	 b2h72I/TAi/dcH2247OWb5wquIjJErGBvICIgEBQFNZizhGpAtgAShUxqWX96Nam3sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008322;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k/cTKf1mKBXo9sP2XXCNBYB4gAUEJKRii39UkzCroJI=;
	b=d4k/4GQfHHQx4YqRr89vmpiamSuF07KEtvt49F9RYJ/wlQXRAgtFu1hqGP++fE6DeFT1
	 Es9OpX4KgHSxUdOvghkJcerw2/8i0UhdSm1z+G7k5qOXVsnjFfq3yKU1vb4vS/YZeBLtW
	 ss/4F7rnAdBPuZ4YETWfmJQGJ9ijEV46k97Fr8ixt1OOHRzkxpfosbbFE4HzmvGQR9DWT
	 wjj7bE9nkJx1bkA+CBKmCQeogn3QMPzCy62eLxcE+KfBx8KJfQFcRkhVDcDwO4wVvyQxC
	 85Mf9hM8hGjIxke/rWeJkucAOFns4X5Qg24b9d9F7lWl0jUdn0oXVnvAZU8z0wS64bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rPwwjB7S;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Ijau0P5I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B428606A31A;
	Fri, 11 Dec 2026 16:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B428606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=rPwwjB7S;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Ijau0P5I
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGulR81358367;
	Fri, 11 Dec 2026 11:58:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=k/cTKf1mKBXo9sP2XXCNBYB4gAUEJKRii39UkzCroJI=; b=rPwwjB7
	SDOOey7zfDYhbaL7G2QgDN9uhi4c43RGuGB5pHcowK6EYDLbntjckJhno2QuY/IZ
	ivRHir6ONFmoEmZdwafI9AMH8qXz+WyZ/RdtM82E4aeX4oPLj8sodLxLHGi+Mdde
	Q3mAn87OYme42OEr+KPRe3jzdWok3d9+gpT1ErdnVV0BJHqg2JXf1Q1aUVvr3DY9
	/Th1DcG02RHuEtNpCco5MCASl3Zsq5GXntn9rACsHOvs5dG7G1gLiz5T0f00zreX
	1wt6wn0qsCRgT2Zg/SqqixtYcy9+0t0zugdzbernk6J+c05pfjPpeu5uXmEqIcET
	90Mzl21cnanioGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=k/cTK
	f1mKBXo9sP2XXCNBYB4gAUEJKRii39UkzCroJI=; b=Ijau0P5IQHskFsMDoHBmk
	VeZxOLSDwnomc2DYp9YX4dIW5RFoVVjDDwtyh/jouRe/tuBBLXS+8TB8S2qpcn1M
	0DLNI1Dxvxm9tNfsr4+Dsusus/TX+u4sbNgtX68B4OdW1ywvAPFlgLs5mYd47ZLl
	LMG8XTuIQpKUooFOSge6TqQijAwZ1juZJQLkcGki2M1jIdr0OMlZet1TX4pfz4+h
	iHuuWayouZsT84z62FgFgbqo3EUGbLVBh08pXk74IZWYb6yLpB8sWQM73vULR+0h
	Eg18CuAOPCO0F/NXSCxKxl5shx/3rqEctFpGSIDRHYMGKzdSvf9IueRzvQpdtYGC
	A==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010057.outbound.protection.outlook.com [52.101.46.57])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg91qju6j-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:58:38 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=smKRtpUtoIVLObYfGtu6TqJWJc7Zw8DZHeML6ydtNkgyVclY2oihubood0J93vcK1SquF82YA1TgVsoPQhO2Jweq801fl1vlf0MoIlqelxnumFrr4xbqSWsEuE08+Pl0bggGFYD6XjwHyGox32b/rGY+oNlI4w/DWhQTCJFw8lMVLBvZvwdytukMZSAeVFqIvrTYNXxHwZSMEW1uGK5bRRGqJPBn7McGMCoJ6MkTNVr7pk6AK3i/XJ6TSlG82C4HH9VYV0h1alGmbcY148ylHyoF28Wk13mkZLsHXH0BHPH35gk313GJhDnRx53F5Ccoh6VIjp3vXCEs6VzUaj6F/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k/cTKf1mKBXo9sP2XXCNBYB4gAUEJKRii39UkzCroJI=;
 b=yQfm6uDN/7+tMrv1HMHX4P5exxbKL+mww5rj+6kPw41Q+HXWGNc3DuGRtMwjWSZn3H8Gm9hTgUSGIoPogPdo4GlvpCtTKtGXFosYSXAR01FvIv4u5T3vOIJqx9IFPlrCzmUYa5pvoKxA6O5vG+nv2ma1EWjn7Lf83m68g+B/74FT0JFQ+NnlG7XcbwAjIYr8IBDL4Ck5gUhgJrzkuL+vkoi9aMmSMClpkeZ32laJZAT7JJMrOxQmA2HIksK5kNB8ug0KocJymOktcD0gwXLknEigYu8hKvGec+qaV/8kziPrzCFkbZptApdpXwcF/loyJV7YqSpZ4d9dU4/rHr4TAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA6PR03MB7805.namprd03.prod.outlook.com (2603:10b6:806:42f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:58:35 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:58:35 +0000
Date: Fri, 11 Dec 2026 16:58:31 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Yasin Lee <yasin.lee.x@gmail.com>,
        linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 01/12] iio: proximity: hx9023s: Validate firmware size and register count bounds
Message-ID: <20261211165831.86bdf832671e8210@analog.com>
In-Reply-To: <20261211153035.4095032-2-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-2-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0022.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA6PR03MB7805:EE_
X-MS-Office365-Filtering-Correlation-Id: 33d8e44e-f5ed-4e20-3518-08df57a7feb6
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261022115727099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
 ouk0rB648xM2fH5lZDn89WvH47L8zo+78+Cnia3Bifx/iTr1JANzR1CRuqBdfh+jLe97+G80G/DtzTdogImeflYdb38vWKaSV8w6Hn1QSeytMMb5w0CfttjrywYQ0wJgv8F9xo6Fp7X0x5qXA7rmzdMJhYyFbWAoDpfkGOEEQduVESXrgWbC6dCJgGaXbfpWcWgNqbk0uDhFQYOrSE9P6iDRxoFEgITZsJMoyQw07+ccP2ehg7s/zwty2JmrO9LwOZt1heB05YuoQPVvpc+vwRmGiwPB5s9l0APYxenhMab5GlDYZeaRIi63DEGq5iq6Cad6HtUKdflHIpdaQM8qCFF1FnOGv2qhwABqx+F5RabbDnh9SDCE3hUqvWRz3SWzSkJwQrhw+pBJXzHxG4gm/TxfluYXMCGIs1z8Du5CoYjZBKmGnkoQIverQFHHBhqp/CV7axz8VKjueuzTP/vFJIPHjmxpmGCVLbhKo04/kg2bRg+yiVd9ryEvAcFT4FFZnEwBJ6eLtH6exrXyUuwzHKnYokIsgyLgsdbZimpy2srXUJDj472ibV4W8nW3aprJchq9eidAWiNkz1q2OJel1JD5zibnDc0+nAJtXl0N35E=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022115727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?VFY0amxheUhGWWtjN0RWdWFQR1k0bDdRVS91bDVzVDdYblpNQXZCRXVvSVJQ?=
 =?utf-8?B?ZDV0YTY5bEVnNVdncVkzcW02UVFINjEwdUJ0cS9pak9zOFd5ZXRFUnBXdWlP?=
 =?utf-8?B?RHgrYnJsMlZabEtkZDZlSlFmZDZxU2JnTi9KOHRaZi9BeThqNG1tVkFMcjho?=
 =?utf-8?B?UTNFeTAwajE2SFJpb0VvREpmMFlkQ1ZCRFJLT2xheXhtZXFVV09BSnBoT1Ja?=
 =?utf-8?B?Q0hEZkxoQkcya3VsZ2VCaHhLQmxGa2ZBbUpOVGtTVUxBbXl0YXcyMjg2YUsz?=
 =?utf-8?B?MVc0UmhBWEN6dDNSN2V5eG5SMVNuRnRKd2tvTWhhemt4NGdrUVJHaEVNS1lG?=
 =?utf-8?B?b05sV2twMFFYbUZMNzZ0UkpPejJrSWhQSHlSQlRHN2piUFd3MzEwblNRc20z?=
 =?utf-8?B?bTdqMURNclZ5V3VKZVJvSUVkRFdMVnhaKzNXTEQ2bVhuTmlBUy9PNHd2eGsz?=
 =?utf-8?B?SmZhWEdBS2ZiQ0hYQjI0clRZWU0wakRzT0FlaTlLb3FHQTJHMGxuUWFJbnJy?=
 =?utf-8?B?UkxuMWNSU3g3NFBqWFpPS2k4dWFjT2ZKVldCT2JxSnROVjROQkRPNDBtSEw2?=
 =?utf-8?B?MEFNdXhxTmNWOVpjK2kyQUFNT3dwYW1HK25odFR0cWwwb2dEbi83aFNXVWNu?=
 =?utf-8?B?elhYeElQaXNvTWF4cU8weElBVEpqMWM2a3hqRjdiekgzekVTM1l4U3dJNTg3?=
 =?utf-8?B?WDcxL243emJUdjFsOHBETjhDMVEyamdnN21rRG5GZElxVEQ3N2tuV21kL0t4?=
 =?utf-8?B?c2Y0R1c2WnhwNXhoMkJuRjVhendLWkdyRWYrek9Lb1V5WEZ1bUFKRnJBbXRr?=
 =?utf-8?B?Qkxob0wzOUNlZzZFeTFHdkJZdE5LY0ZaODNWeWI1SnlsdFh2ZitGWE51eXFH?=
 =?utf-8?B?MWJBQVR1ek1naml0K24zSlVNSkV4ZmI5aXBmQ25IUjBQc1BUUVJ0QWZKR3RT?=
 =?utf-8?B?eHR4REpJQldreW15S1FoWWFhR3dmbHBIRTc4ZkxPUkNSdnVCYUVvTys5L0ow?=
 =?utf-8?B?Nkc3dmxubGROcnYyL2o4WUlDYmlHSFh6UDdKaGo3ZGhZSkNTM1lIZ3M3cnBC?=
 =?utf-8?B?ZnhuUTdlOHh1d2NEcEEzL0RLSWU2endWb0czNkYwWXlQdEJiVUFFdi9CUzNp?=
 =?utf-8?B?dmpKUkNTSkdYSjZBVzl1Q1hXaWdDVUJ5ZUdXQXBxZE5td0svdVRIOTFaL2Ft?=
 =?utf-8?B?eVR6Z0wxK1FRb3B3U2xDVUFwRWR5VlFmcHQ4SEZ4enZHaDdLZ00vdUhuck9m?=
 =?utf-8?B?dTFsZlRiZDNmTjY2NXpuaHZmUEs5YmFDL0Q4ZU5kQUVlWVF6MHVMNTlkanRz?=
 =?utf-8?B?bm1FaUZzSTZkUXd0SlZSeHZDSm5TM2JqN1p0K1lvaXJvUVVaWDErbjd4OFNO?=
 =?utf-8?B?d2F6RU55TjNVZExXUTRSeFdqeDE2bGF1V0xRRFQrZXBGMHZqNFdQcmh4dE5k?=
 =?utf-8?B?WVJwUDFCODFCME14OE1Pd2FhWThjdit5VTVxK1gyWmhnaytMTDFBQnMxVXhO?=
 =?utf-8?B?ZGtYL3F6R0hxdHh4U2RDaXU4M1dmOFlINUl2SGYraFh2NXF5RTNWTm9CYjd3?=
 =?utf-8?B?TFJsTzNDa2tBcVlqMk8rUUNtcFJjMlNEdXdQZWZ3a2tob3EyU3BOOXp6SFdr?=
 =?utf-8?B?cFhULzBCUlhBWE15TGFuam9seERMYU12dHBoNW9nZzBGeTBkS2RsR2hsMjJU?=
 =?utf-8?B?WnFDcngwWHFKNHAyTGNqVDBXSFhOalpKSmRpT2tmVWZPdFlma3U4UUtnN1dP?=
 =?utf-8?B?L3RwOFZwM3BuR0piNW1ES01pTHc1V3J1TytsTlhMdUZtTWtSWFlxVmxDdllM?=
 =?utf-8?B?VTBMb1BYM0YrTys2cXlmdld4MHREa2h1ZlBlVE41Wlg3MVhZK1pjRFQ0YjB2?=
 =?utf-8?B?K3hOUUUwbzgveklEdm9mRXBEV1hLaFZ2aVBXNlR4MVhVTXpXbzE0RGpyQ21m?=
 =?utf-8?B?MlV0YlNUUVpQMWdFK1dOWkJzWUdnZ0lIZDNpOTczMmpBVERLekh1OVJ6UVVp?=
 =?utf-8?B?UmN2RG9xbnc1MUxZcWtPV1h2MDk1TTFsUCtFMGtvd3NLTVMxb24yWDhMaUV0?=
 =?utf-8?B?bEJnejNJTTZiUjNCNXFvYUNrSGp5eEswTDlZZ29NQ0lIbGNkdEhpeUhjN2Z4?=
 =?utf-8?B?WFJ1elRIS1BvOThxd1FqcVBJZkdGRUEvZHBydGRzc08rdDRRbVFkb2dBY1Az?=
 =?utf-8?B?U0NjVlo0RW5FWHZPbkVLSWVnd0xkVDBIQkRoSUtjYzNEY1MwaFJLdUJpaGNZ?=
 =?utf-8?B?ZWJ3RVVtb2lDME9rSnUvdXJsbCtNK3UvNnUxKzBUS2k1enB5TURvbjlqQWxp?=
 =?utf-8?B?TTJxeEZiS24zQVV1RzVzalNGcDZBUFdzSjNvSHJwUncvbkxzOHZMdz09?=
X-Exchange-RoutingPolicyChecked:
	XFcz8/Esg2hbmE9QTeV+qcW6FDCHAz8R5puxkm8EaCCKDC09/uyLgA2ZHUasTaAEjOvD7lNlKmjUNi8mayKOJP7DVgho5VGgLB+7+tJ0XflTYcPSWQUcIAEo3WvRVdiapAsMv4dHNuvIm2Idsaw7EAF4Mt2q0nrmv2CO1nTS1IIX9VpAeDxv0zYs91AFvNSJO82hpAYtqcD8jNxqw7A1O/b4Q70FGUBGLwfPVWzZ/5Mox761JMZSUGEKacW4hqzuvWeIRuvv/6voSQJCGTIjdFVHRUn1NO1hZcIrMwYRIg53uph+R6pbCarbnYQ2PtYY2W9UUV0ojqYXz64tiwnwtA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33d8e44e-f5ed-4e20-3518-08df57a7feb6
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:58:35.5313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pFTNMN9nPm8c2XGLt8K1JWsSRztJUubmopE7eO58QUj1JLojdE/sY2vigI6+azgw6Aadv4GpdAxr/9Qt/91OpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7805
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX0lE2kEXk3PfG
 AeJreYwx92x58UgOZl3cBPMrJo+4ICByFQ7qWmhBaIhFuv3/4komv3P3ZOg6njxkbhw00vNecmv
 +SZAcv1LYYLSIxL4ekP6mCUwTrCSNdYpjhi05uBXtxmWGewL1QmDLpRRnVAHven/i+Zz9eTWwW7
 9Er3V/2jvnWa7ocvkOyNvb9I1QobmSnH92kmZvL56Rl1evSwO2YuSCK5obrQqAiJgKUhcyPlxrY
 TuopZmdxcpo/pYuiRSV5PgRhmyvGMklAzsroY7CH9UOYGYMzZAY7O+zDFlVpfQCSr93TM9w5zkW
 Jaqelxg7yLByilNRtvIo+TB93woq6CxaZSC1DqMJp4bprHQqextcqNH3agjfaiFTf1x/awuZdgW
 mNavuxkVJHdWPxbwE6C6YIQrwyHe5tAkaqukO4MNgH5yaGV28f0zEEqNrqv7bCtSuWkZr9UjiU7
 mH/dxbkOV3g1RDhgFKQ==
X-Authority-Analysis: v=2.4 cv=HIxWhYtv c=1 sm=1 tr=0 ts=6b1c2bbe cx=c_pps
 a=GxUr472PnxEa6H6od3s2nA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=ajxgSBLOljeg_LXYEPsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX4RmuUs23zRmB
 M5GWELmzfCdpS/QUzI+NyieIr526BJWpGMQqLHRJsmY7rXIsxHUGL0eyqvQW0k2we2Cumw/MqhV
 O0jgeZymQcxHmkj9hi7aXSACVqueQDsHxzNucNxvysNzmQ4gX/3L
X-Proofpoint-GUID: L6a6OSoAjo_RLYf0ejTAFp6tPvi520Dp
X-Proofpoint-ORIG-GUID: L6a6OSoAjo_RLYf0ejTAFp6tPvi520Dp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:15 +0000, Lee Jones wrote:
> hx9023s_send_cfg() reads header offsets and reg_count from the loaded
> firmware blob and iterates reg_count register pairs in
> hx9023s_bin_load() without validating fw->size against FW_DATA_OFFSET
> or reg_count * 2.  A truncated or malformed firmware image causes
> out-of-bounds slab reads.  In addition, returning early before
> release_firmware() leaks the firmware struct.
>
> Validate fw->size >= FW_DATA_OFFSET and reg_count * 2 <= fw_size -
> FW_DATA_OFFSET, and move release_firmware(fw) into hx9023s_cfg_update()
> so it always runs after hx9023s_send_cfg().
>
> Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
> Closes: https://sashiko.dev/#/bug/linux-ad6e310c-4cd2-4af3-86df-fcd333ab1b2d
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/proximity/hx9023s.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
> index 2a6da557f22e..4731d646c8e6 100644
> --- a/drivers/iio/proximity/hx9023s.c
> +++ b/drivers/iio/proximity/hx9023s.c
> @@ -1031,6 +1031,9 @@ static int hx9023s_bin_load(struct hx9023s_data *data, struct hx9023s_bin *bin)
>  
>  static int hx9023s_send_cfg(const struct firmware *fw, struct hx9023s_data *data)
>  {
> +	if (fw->size < FW_DATA_OFFSET || fw->size > U16_MAX)
> +		return -EINVAL;
> +
>  	struct hx9023s_bin *bin __free(kfree) =
>  		kzalloc(fw->size + sizeof(*bin), GFP_KERNEL);
>  	if (!bin)
> @@ -1041,7 +1044,8 @@ static int hx9023s_send_cfg(const struct firmware *fw, struct hx9023s_data *data
>  	bin->fw_ver = bin->data[FW_VER_OFFSET];
>  	bin->reg_count = get_unaligned_le16(bin->data + FW_REG_CNT_OFFSET);
>  
> -	release_firmware(fw);
> +	if ((size_t)bin->reg_count * 2 > bin->fw_size - FW_DATA_OFFSET)
> +		return -EINVAL;
>  
>  	return hx9023s_bin_load(data, bin);
>  }
> @@ -1053,11 +1057,13 @@ static void hx9023s_cfg_update(const struct firmware *fw, void *context)
>  	int ret;
>  
>  	if (!fw || !fw->data) {
> +		release_firmware(fw);
>  		dev_warn(dev, "No firmware\n");
>  		goto no_fw;
>  	}
>  
>  	ret = hx9023s_send_cfg(fw, data);
> +	release_firmware(fw);
>  	if (ret) {
>  		dev_warn(dev, "Firmware update failed: %d\n", ret);
>  		goto no_fw;
> -- 
> 2.56.1.987.g2ec0ab4260-goog

