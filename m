Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018797;
	b=sUTy8Tnv0fJCPnMTOo8GXjrxKKf0PrD1fflRZ5zJTV9uUaWxscaYX6WELZJ+JdnFv0wl
	 SJLEgwa2lKtJVRY9T7uitYq23X4bjeYai5RXjrLo2qLygoVA9a4PFQEGTFi9b0gaWLRIt
	 bBE5tifwECbSojvtRPz3+umR9fk6LQWvdQNbIseFv8aUxtB97JNc5rfQeeU+QuZWp3BQS
	 LTIxgVVO4r4rOzVxaTk5ZgH5EAh6lZ7VnL2s3VVrgX9NAl/UFHwcEx1LTWE9ZvaLv2WL4
	 b5ZMfqSeQMW0DZ7gYxgHBwtoKPk1xHCEhZ8xVEsL10ZGR0gy7aU3bLcJ2vxd9hLx4KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018797;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wWnoq6PS1VaBxVmYwq+NBhB6lMxrJXxoWN5iz72fzao=;
	b=S5f0jn60vYuYMEMgWOpg/3xdbBRO/S0YEQ+qazVsJgzxy/AxGSPYRtj+hKBXDSfDGBNJ
	 WWlZuAaf04JFl8Fb7khn1uAPaHZW+oEd+e86M0qSWUttXlXr5APjcvv+WQwk5EgVZCB2H
	 ubj+T3qXGhGMRZc6vDO6Dp8tLr7AlrAEJlSCTFWinmh16m45AvRDBHzpCRDJG+6UpLw29
	 7dF4TZsv4cnCrL8MMA2cHgSAsUKSSmrmtqd4mOupFLIiKpUbnv3i8zkapgjSw4VSMFD+B
	 2r3ycF4tDHJ7/dSFJOw1hws9JP4aWK8f8JulGH6WjcekWHIentzE1KLCfuKmiwb1xAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iMuHruop;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="1b73VEC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942C6606A31A;
	Wed, 23 Dec 2026 09:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=iMuHruop;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=1b73VEC/
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7okmD2122895;
	Wed, 23 Dec 2026 04:39:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=wWnoq6PS1VaBxVmYwq+NBhB6lMxrJXxoWN5iz72fzao=; b=iMuHruo
	pRnHnED+GqrY73S7ltsgeMxy37+2sHK833B06j5nd2OlRNkf6yYxtElpKO86TB20
	cv5kszOBHeLdpvji6IG/FmRYqJkLDoyKm/DbPcrpq4QEPm/3wo5OqwHGGBVFS5Go
	IpVKJCmREhxgY4GLuazopDqWan2UYfj8CUKZH71PmoYkC3giXLT8xWiSEFsbrjW9
	eeZyid1tHTYnbkF/CNRnsLPL9yjM+0/Z5I4qOQGMnAyo7ScoBK9B1R9DQX1KhmDS
	a6+nb5u5PMG5rl+ET/Wri7qg0ayY6WGreIPZVanHKQZ+yKN6Wm+v89tT3cZy/UI/
	PFYfymbfkZxDhpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=wWnoq
	6PS1VaBxVmYwq+NBhB6lMxrJXxoWN5iz72fzao=; b=1b73VEC/1RcFjJkn0L7eC
	POhdiL+1OdbWB+u0bD2E/CgR/eKPTePR6nm5jI9W4qfgv9Ga/A2W4YjJDcDQAppr
	1cCZ+3fxuOsY118TbI6YBOWk+UvkeN3NIiK1qJdDbGo7gmZFVlslVv9TpDr4sI1J
	51BwZxh4GWHyLnwPYcaqR1JegOYlG+5wDlwQaOvy6ICT9el19WPWExKUR//8ytPY
	Fk2d0hwTFN7AzO/ddBP3HHleJIZWHvZw+orHUm3lmkboNt/QaLqn/Va6yd1pV9ZJ
	xWcRRja7FjTzg1UO1HbFaf0BfusAltWFtNXS0qLizWKIbZ/4HJ616JaEi5Elg0S2
	w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013071.outbound.protection.outlook.com [40.107.201.71])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jr504a2ba-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:39:42 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AC7CEJ8NgpvgWfFa6IOS9DwE0qN4CvNnoGqJBLyvTXuP2iNfCwU6f2WprR/Hqw+WJcn/mtHuuxi+wxI2FDNFQ6D9M7ZGzt7NplUthZvenvPHS5CqMTHq5v9Mc35xNaSvaU7/Qmpd8GXP/OzJl8X9mD4e6bOzjtTnHbcaeZYYWbjpgRgZ4v7YRdN3zfCTFwSFVRR1ibW1YiJjkOebAliRFF9o1Lx8YsX/2PINLe1mVc9U8VHY/+GdfDAmVQpgHgSHkOZiv8qQnXCxnjOs35Tx6QqDCdjfA0KVCqmgjmUKZxle98m8cPb8cyE3dCVDOkukeByeRntoW5APtxcisKd3jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wWnoq6PS1VaBxVmYwq+NBhB6lMxrJXxoWN5iz72fzao=;
 b=xbzMl8JV5vEvOpj3GyLO1ZmVLoUBgkP+Bv9Kw6N0+l1hxpFpB5waR0IvdfQIeS3O/psHO56pVC7I8MHHe+vEH95uRwOmYxSfBqAwntj6kaaJjF2gCdXHRBRQkK4Wj2QIVw2AMEW4oeuyvDkmIjs8eBD2sC6gnOySHVJGiOWfdEz7PeFnygoaXZ2J/HsLW34gAFqUEsLsJlv4p8JqK+oxvsM8LLyxIvoknrcvQeqrDgxz3XztS8udD8OmZVPuR816U27WKaBuiojSR1VNweZGtfYsrfwEnqO72Ja5hTPJp7SS9ZNndZSJZobS8af07zOBERtUPRJ6HDt/QiEK/WLYGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA1PR03MB8119.namprd03.prod.outlook.com (2603:10b6:806:45b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 09:39:38 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:39:38 +0000
Date: Wed, 23 Dec 2026 09:39:32 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Olivier Tanoh <olivier.tanoh19@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux@roeck-us.net, jic23@kernel.org
Subject: Re: STTS22H temperature sensor: hwmon or IIO?
Message-ID: <20261223093932.e0b764b663016d90@analog.com>
In-Reply-To: <CAM49wQuG9Bj+zvCteoBRgmJFV=c_F7x+PNkUf44UC1jFJMz7pw@mail.gmail.com>
References: <CAM49wQuG9Bj+zvCteoBRgmJFV=c_F7x+PNkUf44UC1jFJMz7pw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0219.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:56::17) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA1PR03MB8119:EE_
X-MS-Office365-Filtering-Correlation-Id: 97b1ac4c-4d25-48e2-ee93-08df60d8a8ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|56012099006|11063799006|3023799007|22082099003|18002099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JBR38uOWBEQNpEu7BUlDrSduHs6pKAVz5l4+2a9Gz4/MfsX6whB7XQ+rywOKSQiUMyd5pecsqSIf2T1ITVUXYLhHaO3XO0C3wqYQRdD5FWIqZU/kDLcF/+U7wIhAXsGsFOsOJ6+xXBqjDs0A4WX+VVYOKVo+F4pBoZjzLrHz70ZKePE8Jjx1n0sgf6wlBPZBPuW8+SNpHMooOms/LPj/lFxPLMw/zclmWpz0KFnxE820PYLwBG+/aFHmtpZFAGc3fksSaCy5OVcNDWBSyGhve4bRGmh6J414u4nvPqo6HPfd815f3U57JVWWkkVvla+JpHCz5iUkKsjwdkAgeR3PSkwwDJlbyO+kP+ir9UHm/nPHFX7EIClNHdge39PnhljB6Vqut92dRXY83AUJaib6vKma8Y7SRVrVM6fB3WRY29GtH3fWKZyK96DiVFiv5+EtKTlOU9S17cMFVQrMww2ecpOPCXl2QdTSo8E1VFdJG4C6pRYJnGb5/1zAs0p+peZ2OoIe06DgP7CWhk1WLWmkY18OPHLdysOsRoR44KpJ49yJiZP4Wtygb3OwJcwcTKrikCNtUFo20UaAv8saTmrMqT0me/eAdgjsKnUekl3ccqfffGSkP4Ct2F/pQE6r/AvuJmgnQxox4k0QTTYw9Eg6DUlp4giYLYx//K8AvqtZ2Tg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RHZhTWhVR1IwemxYbHc5bHRwWkxJc2xMbXZSTkZGNVF6SzNNT0RrcTdLOUsy?=
 =?utf-8?B?clNGSVFRWjJEZ2JxTjY0c21NQ0ZsZTB6U1VuRnE3cVdLbkxINTRkczNxSDI2?=
 =?utf-8?B?QmlpR2EzV0d0MTVhYTlzR1JmTE5rcFVaMWlVYVBYN0JVWTByRUVzNm5JWEp6?=
 =?utf-8?B?M2pTMWdsdHQ2RTd3aVNkRzlPVlRneWpSb0JocjNGRHhIb0NLVVJpMmhMbXRi?=
 =?utf-8?B?c1RUR1VYWmFwV2tnOENmUUdYb0ZpdFlPQmVxQnJrNldkKzYxRGdDZ2hQeGpQ?=
 =?utf-8?B?cWtGTGZJZVdQMk5BdWg4clFnRzkrWWtROFp2RUtPREhhcFlROFNZUjJRaU4w?=
 =?utf-8?B?UzBnKy9QakVSN3dlbGRlUExkKy9TU3pEQ25OSnhTVlZYTE9Ic29POFkyL1Rz?=
 =?utf-8?B?QkhJN0FFNk45YUNiNUNCeStMMWt3a05XKzRFVzQvV1MveERWR3oyUkZXN2gr?=
 =?utf-8?B?aTgxVW5rSWR5ODArb0JBZytOWW0xR084ZTA0Rlp5R2l3MG9NeTVBUTUvRDFq?=
 =?utf-8?B?K2Q0N3RDNVdMVzJRQ3g0emovWG1Bc2VCSGNuY1ZaSkI3aklkclVtSjQ0cUg1?=
 =?utf-8?B?NkVqTEdtQkNwWkR5cnppWVFTVmZhV3NXclE5NU9Nd3k5WXNTdno1NncvRmRF?=
 =?utf-8?B?MlFNT1oyT1ZlWVNkVzAzLzVhOWVXYVJnL20xMjY3bkkxU3NVNHZoQUU3R0dL?=
 =?utf-8?B?dXMrKzBqdW5wbWY1Q3hQQXNZelFxZW1MRHdQSEU2dE0rY3liVXVuSHpYZTFt?=
 =?utf-8?B?NHpGRDFlK1RLUWVzWEpPdEpHd1BtYzlvV0Z2MWlYUmhFRkhWdU9iMDBkOUdv?=
 =?utf-8?B?WmU5N2I1YTJFeWhReGEvN3dDbDVyNFRoZ1RMZC84dU1ncnZURkV4em5KUCs4?=
 =?utf-8?B?dzhWVHdNNXJTaCtNMnRFWG5ENHN3S3ZUWVYwQ3ZRKzZqMWdnZFRXNENRdXhH?=
 =?utf-8?B?dDFsSkVzMTR6ek12ZE11SlpjaWNlcVZFYzI2SWxPdFdEaXBMbER2MFJLMk5m?=
 =?utf-8?B?Wlgwd0ZCbVlKaCtOYjd4MmFmeEJvS3BhNHFwc09aOHVMLzc0QWU0MnY5UDA2?=
 =?utf-8?B?U0oxUmV1aFJORU1heVZSeWgzS1E0QUM5eU5VaktLak5GN1ZVTXVRdnoxTmpw?=
 =?utf-8?B?QlhGdzBlQi94NVdQKzRDWHJ1dFF2dWxTMTdyYkdNc3Vsa09BeXZmZmZzcWhX?=
 =?utf-8?B?dm8rb0hra1RsaGV6VUtsZkRFMnFXa0RPYWZlWWF5SmtNWVN1YklnaHRDUHNX?=
 =?utf-8?B?WU9HL3I4YklseHNlVEYxV2IreHNPanJKSzFLd3VHeE50eXlYUHN3bGw0WWgz?=
 =?utf-8?B?UHlyeVlDSTNWUHFvT1VlOElVYXJBbGdiSE1nTFdZUVhieG5vU3RIQTR3VHVh?=
 =?utf-8?B?aFdrUTVQNktGMVp0bndTcHhsOVlPQWdQU1lWUGpNS3VtRzFmRCtTUm5TY0Qy?=
 =?utf-8?B?RExQRFUzN3doMzZ1b3pHM3FQVDNiYjRlSk04dzR4MlREYXlDWTF5K0kzTVZK?=
 =?utf-8?B?TkRCRjUwbzliRlR6N2pBeXNDaDRvMlo5K2hHeWU2ays1R0szci9nM0p6MlpB?=
 =?utf-8?B?SkZQV1RKbGpYY01OUlJZd2RHNGh4QzRBdFJBNUQzWVlwKytJaXBxT3BDT2Uv?=
 =?utf-8?B?TVpFeHlUUDBVTUw5cWNibit3RXc4Uk5yZ2NkTjBYeFZjekFZSlZwdmhyV005?=
 =?utf-8?B?V01HR0NFRlhibVBJd25NSWhScHZoRnpjbDMxN01NV1JwOVJidTBZbVBrWFd1?=
 =?utf-8?B?S0doR2VMVWpkTDE2czFnUFdHRlBqRlVHM0lCUXNoUUFld3l6cHFUS0Mwbzh2?=
 =?utf-8?B?TEs5QXF4cys4Y3EzTjVrNld5SG5EN3Y1U0lrY21IVGFaSXhPY1hBMEIrMnNz?=
 =?utf-8?B?UmVkOUJ5NExacDUvYWU2K2llcFd3V1NlT0o4MnNkQkpka0dJVytaS3VLY3l4?=
 =?utf-8?B?OE1ERnNkRUl4U2paakZhamNnWUQwUDlpOHBRbE5HeVkySThPd2NlZ1Q1SXph?=
 =?utf-8?B?WnFNUmc5SXRhWXpXNVhJdzFPRlJEN25Xalh1RkNSUzNVNjY0eEpQZWxKbnBk?=
 =?utf-8?B?b3loeHVGMEJuT2Fhb2htTGViQVRvb0MvVEE2MFJQRktoZkxmTWJUUVg5OWJW?=
 =?utf-8?B?YlRmL1Nsa2JxK1RSZUkraEYxK2U2YlpVMEpRZGk5ejhnOG5Pdmh2SUVlS0M5?=
 =?utf-8?B?R1VxZGRwV2NDTG41TzRVaVFJQ2tzbUNsZ3ZQblE4ckh1S1lDakQ1NGtnSWhT?=
 =?utf-8?B?SHI3Y1g2ejd0eGpJdmxvS2hqMmdLYWFTWkZjNllKZzM4eXdUN1N4bk1GSXB3?=
 =?utf-8?B?aW9GU1RXUitwOWNFcGlYd2tibk1LUmJHREs0bmxmVjFESUV5VStjcEZJMVRz?=
 =?utf-8?Q?+Fs5z/rPmJpi8vXzMoqNXTLJnkMR0OMQlawlrBVqpFJ+i?=
X-MS-Exchange-AntiSpam-MessageData-1: 7DjtMmWY5edqKw==
X-Exchange-RoutingPolicyChecked:
	WY29TETAc2WosNLq0VaSKdCw9KhDXfJqH8G9fWHuzbbnA+aELo215syyFMfDfOADaj5g/Awta8cCO8PfIMf6yMzdOZCJEWqmV3HvObuHMzfhDFti9gkYc3xl6iydYUMIDWn5fWB9kT7SHvr8N5mNs3NTuUgxvnSRacXj+z1L51fGWYS09PF9YXm1wpJ8DkmpOnbYhOkckcLDaEbEpQEH4TI/eryyRQ+QUlJHfZnYxQFJycVUDth6ydYxLA2FFb06zvqOTbgUnotfD6IkdFmB2GqDd1QtihvD68wn3eC/3ps/TmUQcJdTakV1rFWvSTDsEl34ubYVHe1pb6CXPAjZoA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b1ac4c-4d25-48e2-ee93-08df60d8a8ee
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:39:38.1431
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XK8DpnT89zPVdKWmD/G4irxpfK01qJBb4TXwaeeLTY0WqA/Y8tSrMo6ZTjGvt+PgH1ryXeHscefoThQQQRdx2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB8119
X-Authority-Analysis: v=2.4 cv=SMzXx+vH c=1 sm=1 tr=0 ts=6b2b96de cx=c_pps
 a=eHfeAi0ej4loD7KcX6Y+qw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=_tiqAztWUUI90yH8FvUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: VuKOKtlME2vg5omEEV_4-i4kvhUKeW_T
X-Proofpoint-GUID: VuKOKtlME2vg5omEEV_4-i4kvhUKeW_T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX0LuswoWCKrid
 YMGEXllxPCLS7uT7+BBJJtxv5qni+oevAuQZO1rExUeUGK8Xfv4cPwrfK18XNln1X2jJ0N51sYw
 3im1fw6/MFWPQmo9SmpHBo18rtOTnVZ61YKMutKpW/xeawUPYuHZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5YwICmrJdSfs
 lehWdPbN6c+m1jGCyW/1bTFQu/mnuRNoXE6Ns7Bg9xjk8rG1u9G5r3TgvyhvG2yc6vxovshjNpy
 9C8OSe1KaigMOINXzdvPcKAnJqczIaG8PgIWWhVY8nx9mixJLu2UGcdEudOF1OkD2NuMBAYskyJ
 Zx207jenqzB+p168r986WNhADS1n/jIeyMbPSdpA5rJYY6xs3No11cParKQzZFGz8VWBdTKubJ9
 oUhdffVY/Ou9Ca2dftzap5twIKmLAZc0AycjMpNlxkmjcTrDy//XChRyynpwakPVDY4QyE5Z/xn
 dmH+2WVqGZCjtgKJVqa0+ykcqifz9PujEJi9ErHYeP+v+pWN+BCsKMB0DDcbUhLOaB3DKA5jrHR
 0RUQb4vlira/aNB8bOJZoFXYkXU6Wcyq/Fh0W5Ccy7kmwMJt+T4dy9471uDAS+gPVzwe2lzAg+y
 oFAnv//514CLaDxViYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 adultscore=0 clxscore=1011 impostorscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

On Wed, 23 Dec 2026 09:27:52 +0100, Olivier Tanoh wrote:
> Hi,
>
> Resending in plain text, the first version was rejected by the
> list because of an HTML part. Sorry for the noise.
>
> I plan to write a driver for the ST STTS22H, an I2C/SMBus
> temperature sensor. It has no mainline support today, only an
> out-of-tree IIO driver from ST. I have the hardware, so I can
> test the driver and maintain it.
>
> - accuracy: +/-0.5 C max (-10 to 60 C)
> - high/low thresholds with an ALERT/INT pin
> - one-shot mode (1.75 uA), or 1 to 200 Hz output data rate
>
> ST lists wearables, smart home and HVAC as target applications.
> However, the feature set looks closer to hwmon, like sht3x or
> aht10.
>
> I intend to go with hwmon. Any objection?

Seems the right place to me.

- Nuno Sá

>
> Thanks,
> Olivier

