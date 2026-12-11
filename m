Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008219;
	b=SN9dmRweaed8VzTuxM/Cb8UibNydcrGxtfSe+BY8rSoTOF61Uy3CRnbDnYfQ03yLMRpr
	 n0T108ZxtgyLxnScDLVaZcFAvm7qsLFUSa9GnGMm8PRY1pMeKE3sd6jJLY6r1NgprOF1Z
	 b8NtE9VHH8TXGOWa8GPf2SMxdxFF+ftBqpxjHBUwt6cIJqq9vugrHwB9oC6scHVifvP8A
	 gv+YJKCNJ86wR6bOwsHVexbr1XMvxkgx+UelXCbS1AwmyKx0lwJjUQql60BXBrvLArf2n
	 3LaXFTHNy7pEEGIuPL3Vxsgo7TY4CSbfAv6NdsxEBEwXNgfElTTIq+ltx0xX/HlNkcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008219;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EpQ5Q2xm9XvaeaaMUyPD2r4OUy0xATBj3wpVtmSCI0E=;
	b=1gLFI6kgcVsNomNMHP9+xdMFP32V2vcq6lj/1Zr2CRkmW4s/gbcxgElgtEd6yHgA0q84
	 uWcCtv5z1gwBYvRYx0FYaB77G3aY5YzBpXULEns4ibl/oZHyr7yK3aslPAGHL0NEbjbXJ
	 JPqJRYqHxquVZiw2dIK1qVziJGiY4yLk3PpSnLb6rQgmDovFoTWgxYQLXBHSq7s6ApRKP
	 srTFFb/lwGlzcbPwjSAnR0WjPmuDnmAvrZBQC8yHHgML63EMTeYxECKJYyuNZqEBbv4Nx
	 B6Wf0yj++PGgKVWRsCF1g4nsWzxe8PaTkivvCx1xrBAexie4+A6eqUh/oGiBeoFir7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TejcUUgF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m2LhCSO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E693606A31A;
	Fri, 11 Dec 2026 16:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E693606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=TejcUUgF;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=m2LhCSO6
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0kfP3428982;
	Fri, 11 Dec 2026 11:56:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=EpQ5Q2xm9XvaeaaMUyPD2r4OUy0xATBj3wpVtmSCI0E=; b=TejcUUg
	FRWOSeLyhCxo6HB8cVSfFyymp6pkDk7OR9228zBKdmfDSMSdJV4REiWF735J49qq
	l6fG5BU0c6ig5d3CKf19fMrMnaFvlNk84zZuuezQcHNPh7hWP3nOby+8IDozxx08
	tz0OnNGATaLWwbAvjQEce56NMV8+lPz/QYnsQYzanyrjgA/A1s6lvWBfFjZHxuEX
	pS6qtvNVVujb5x8Vv3pmkDLPBT9rPk43aQ43jKV/b0OGwLC5U9QThvhmuWZmskzw
	Bv7g5DdWzHxmLm006RGS4fr2xA+kdB4YztWPV72oergoA2uxhZuA7G6LEYHNh0fv
	vPGBpH3MXRbTofg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=EpQ5Q
	2xm9XvaeaaMUyPD2r4OUy0xATBj3wpVtmSCI0E=; b=m2LhCSO6SBWpCzbrb499v
	VKk1ckOWKJk0lYDPmHqDxYL3cy5WuqcK9y/L5MZarZYeIv3oeq1Mn0CKK0P2Hb7O
	HEW/nSapn8vz5sLRUzxzPvI2zD6zm1rccqxDOe6nniWUtQEuAq9mTTtAkyuJJYwj
	gmIjbAyH9cCeN4G18wEZim1U+R66iGuLOaqI35th/G3duFUe4CvX75m8HBZgERl0
	YNBHj6swhZvfBKV+1CWg3N9UzttN0rBnOWAxVBAZj16ZJgPDawl9Ex5pSuTP0y/l
	lLsCLKZZBWVCcMB0GZB/zwhtW6c39vmnUhqyX/T5rBAA4UoBJyLOuDT4gABlJYiR
	w==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012050.outbound.protection.outlook.com [40.107.200.50])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg7fs3kmb-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 11:56:56 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AQH8h2nJk/zTIemAoiHw6eCEMhdvnHSfa7GEoJb/MFBA56z3nS0Usio9ak0OuwXMXLkd7L6IhhdSBwfRv79y2YhiutNEs8M0Dh71/rX2uZf4m+63msJL6IJegP/P6P/Q0ClPT3rlIVGki0m979K+z9SrOK7Om+0o62kRPVCwkrd8wflHIAS753RbUX4AC7R+S9V3vzsMDz2t0cpZRdMd5XktB5ppN2kekdgZuYDhx6OFSwR4IUsDQ1mxqStFmsgmNZhnXtryWtZytH3CZILgEgRYGHM4mIC74ZatoVCnbvCYVKNn/KZ7nSRBg2OfXKPHMXaFhH1Lt5J+Fpb7Ur7Eyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EpQ5Q2xm9XvaeaaMUyPD2r4OUy0xATBj3wpVtmSCI0E=;
 b=W+DrQOGW5pydLvVEnHU453xjjJ2w31vr0Qt5Aa06V/LrsMGJA9x/2tYln4v8x91r78WGsD4cDj2yf2PzW0uzBOyOI2iU70SW2uBXQph3u0fs0na8cikQ2Yc7k9zi4Q4A9i/f5ufCAgaM+lf939ysfaRcbxTVeZsBRDyH6HdrK/M9raLOsq2tedMdexYeXwtpADKYPyLKITui2V4YFrP1GHyx7NOM7OEHjzWz+8bhgTt2adIdxXyB+ghcRcBXP0OgGQtCeyHl/tfZfqrLVz4Sk6qNUbsDYd/J24bO/Cf+iAiS8DDvVXGlmeJkWfMVSsUVS2ZofLM4SJ5osWlHk946AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA6PR03MB7805.namprd03.prod.outlook.com (2603:10b6:806:42f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:56:50 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:56:50 +0000
Date: Fri, 11 Dec 2026 16:56:47 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Lee Jones <lee@kernel.org>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        Antoniu Miclaus <antoniu.miclaus@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>,
        Cosmin Tanislav <cosmin.tanislav@analog.com>,
        Linus Walleij <linusw@kernel.org>, linux-iio@vger.kernel.org,
        linux@analog.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 04/12] iio: addac: ad74413r: Reject sub-ohm shunt resistor values that truncate to zero
Message-ID: <20261211165647.06f3a988b183f15d@analog.com>
In-Reply-To: <20261211153035.4095032-5-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
 <20261211153035.4095032-5-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA2P292CA0015.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:1::12) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 39bf2fbc-445d-4579-978c-08df57a7c046
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
 LnCA5L+h3dEMjStBqBWVbYankd3+T0COIeDXcMQSXE2kYR24Bq1o2ims8C5V8LVMGYO0vycfl5zbK0k9qCagRkdVDv50xpeS9CI19JzZgqOzub1SCgRQIEcxadxn/6coUqLXKyw29/purULUGE6115ylUcrztVEL6UooveHYXsD6T3YDsQrU45EvHsU2nJT7fE85PbM29O8FGyRV7oux0MYmmB6/uz+JKKLqj2Odrs5CjtM2vm6XGa6BsSJ8/WD44IISaKJreQwUP05vLArHXo8w1rpe+mlh30m6THPGCe+VTStNu7VecHi3n3kEA20AjuXR4bLpkCsrrvUmEiZ3xVYAla8Z8d7Ux5i5ZDiD2jAhifpRO3V/JHWq+zFGOnXtNFlchmCah2MrNlZtiBk/UoofYZEXq/xuib5I1S7yJPmlt/R7X5VRrH3913fqFWYRi2azdRB9jSVYVC37jt4zW2VlE8F4iey6W0O9fDUEQkdz7skZG2TOAb3LtqYJv8m0XhoRUBIyB3dAUffA93k1jx7D+1f4FCfsbMObzCJJNS59Bd6+ixSrf+Zt0hxt+beM4JOpPWlDrlRvSujlPXBL4rjJ6eytdHwdxx3a/LPaD3M=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZVVXdWFKaHlINjhLREx5MnJ0S29KUkU4eXZybmswK0FlU0lNZzNFWVg2SGNq?=
 =?utf-8?B?RjJISmh2aVZGbXdjandabnhjeUN6ZzlSV2p5VHUvUnlmS2NUZGRraUMvcHh5?=
 =?utf-8?B?UW9lOUtrQ2p1QlZJb2tReVI1RXVyZUdMb2dZWnZCYU0wNDY0R0EwOCtBYysx?=
 =?utf-8?B?N0FXdWF5bytzUzc4QjRoYnRYV0hQTWlPNkVqRTRUaVpvRHFvUzJEb2ltM2Vj?=
 =?utf-8?B?aEpYYVdMR3dzVlMvdEl2RjJ0K2dzdGlEZjBzZTBFUnViVTBzQVR1U2pJRlRY?=
 =?utf-8?B?eHZCWUJscmd1YzY4bSs2TDh4a241aW5mU1U2VE1VWHU3Zmp3cTZHVHpGOXZS?=
 =?utf-8?B?bDBhMHFvTzV3Q0kvaDRnd3ViN0xnUVVBSGI3VlBrTkZKRUdaeWxBbVNUWmU1?=
 =?utf-8?B?QlVsOXd5S2FWZ1dhMlFSNEJKbTBRYklLVUpqYmxVUHNqdVF2VEN0Q3ovd0w0?=
 =?utf-8?B?VHcxSjNSVjhsNDNjbGtPTzZyaXdza21LeVBCODFrUXRDbUNMZXg3RTFYN3Bk?=
 =?utf-8?B?emU4bXJqL3djOHF1ckYwVm01eUhWS0J2dEZpbVpjU1JqVTY5ZVdjTmR4a0Q1?=
 =?utf-8?B?MzZPcHVRTG9Lb0tQYVpTcjZTdDVFbVRIVGZlU0JVTmxkclBpc2pacjZWY2No?=
 =?utf-8?B?cG92eVg0MmxwOEN5dkFoYzhZUWFzYlltQlRpankyZUQ0YjE3MkJGQzBuN3BS?=
 =?utf-8?B?dGUwSmhSdDlyY1QyTlo5OFN1cHRzSTNPM1NkbzJ3U3Vubi8rcDlzRzJKRU9S?=
 =?utf-8?B?VWxNVDN5QXcza2JrSlI5aGZHc0hsS0p6Ykp3QUxRRDB3cWVpUE1rNzUxZUI2?=
 =?utf-8?B?TVRUcGpUTnk2VWx6eGxsaE5LTGVLa2NteFJuT09jcHdBUXJ4Y1cxMWhZU1Q4?=
 =?utf-8?B?NnArRjNETDU0NWNXQWZic0YvdGtRNG1LWGdXQjNhdW8rWWhxaVRVdGkvV2ho?=
 =?utf-8?B?U1N1bnpEb1FyWXdrTjZvdlFmT0loNjlYL0gwRWlJbTZvRC9WWDhIOXFyV0lL?=
 =?utf-8?B?RDFYUjRmNy9oRjhnQmtyQVdodHFRdFZIVW1BK09PdEJqTGY2d080WDBBOG13?=
 =?utf-8?B?YTZNWndzdU1YeVZlNDVkMy9SaUR4YkNiQUpoMHVGb2hqYUpTM2dlTkhmVWdU?=
 =?utf-8?B?WFdOOWpVc3VmalJWcjJDWUhRMmJmWHJrZS9tT1dDSWtHYmZVSU9GazdZNDZI?=
 =?utf-8?B?Y2Z0Q3haQk1KbC9GbVQzWHhZSjh2Qi9xNVllS0s2TnpGdkFwTGlycE9Xakl0?=
 =?utf-8?B?VTF0a0lFbkVZUWxNTEtwN1lIS2tlK2x0M3JvRHNsaGxkSG0wRFFIWHJHQW5Y?=
 =?utf-8?B?ckxTVFI4bWF2MWhmNldnL0xncFd3cTBjcTMzNHRzSGFUTFNmN080dy94ckNm?=
 =?utf-8?B?RDhyR2xPNTFuZ1FndVBMdjB6eHMySkhzN0Z5Rlc2eTJHK0J3alVZUExrZVJD?=
 =?utf-8?B?bGNhNXk3ckZjbnl4NEdnT3BSczc4SGp1dFp4YmQ2NWMyR0xFcHNKY1JUb1pK?=
 =?utf-8?B?dVJHS3BPNW9Nc1Y2b28zYThNNHVwNFZYZzJQYWd0NlNEb0dyWjVrZDJMRXk0?=
 =?utf-8?B?SVJWV0JSWVRMLzZXc3FMVTJ2Sm9ZL05uUWx1bEJRbWhDWkxmRXVOVEZyTFpL?=
 =?utf-8?B?SkpTSTNnRnNlR3dWVVZ2aHhSSGhKVTBDWER6ZXg4aEJKRk5SZnFic1E0MEVl?=
 =?utf-8?B?WEc2SVhzK0kxT1V6YTBZbytqV2VJZlpVM1BWTWw3ZERjNE1SVEdFRHd5OTRJ?=
 =?utf-8?B?VkxNa3JJNFNlR2xCK0ZTbDc1MWpZYjFXWFNQZVROWWh3S1VTKzZ2QnZNZUJ1?=
 =?utf-8?B?SEt6c1lyRFI4cm5ZYThXY0lwb2F3eHcrNC9CWXZBRGpZajhEeDhXRGdkVWg2?=
 =?utf-8?B?RFN5ZHFEcUtiZ0F5OTA3dk5obWwvUkV4MWZ0dWFDSmZHNFA2eTJkNWVjQTZh?=
 =?utf-8?B?d3k3RFg2L0hnaG56OHR6K3plS0pNVGI2UWl6VzlEZHR6a1pPQ0ZLV0FZaDZX?=
 =?utf-8?B?bHM0blVVdkJXeG00alhYK2FaUVQ0TE45UFBHbjVkZmlCZ3ZtQ0UzVERVdVhT?=
 =?utf-8?B?Szk4UFJlS1BpQ0Q1OHc2YnE3M0JseUU1NGdnY2ZGVGl6NzV6NlBQVmhMK0xo?=
 =?utf-8?B?QTloTlBqc1FXYTU0TXZyRmNHQ2srbHVKWFNQcW9UUWpZK3BlcUY0bk9TdFZj?=
 =?utf-8?B?TGxXYXdSN3BNbXhISXowM2tKSUVnelF4TnBWeFFFZTFyVE9wSmRtOXNZRVpD?=
 =?utf-8?B?SlVwbmJ2YlFSQ2xRRFRqU0xUOHRuQVJwc0paRzhPZFNXSzZiWkZLWmpDaXU4?=
 =?utf-8?B?Y2lhdDdwaDZHYXlnK1VRK2xIM25rT3dUeURwSzBwSHdLTi9hZnJMdz09?=
X-Exchange-RoutingPolicyChecked:
	B9FuSwW74yYAEWDUCc51yiJ9LazgPCZulBUQPY92VUpsgjxsczfocL2OFdLgcQqJUywFe6gmrwHMmJz5/k/TC2h6EdpD5zutjaTMOEMz0pZhNw18fe8/ddmSAAM+2lFioyy+8qViJkQyS/sR9lou/TIyecLvKHHFCO/o15bdsXl/8OTgUB8aSBSvhjd1hZSMh9jXrScrzdV9Thmj0Qa5cfgZxZsThaQBMjPNnMbOw+jmsTR/SVd9pLKz4kYcCr7sEOomwfmeWx3+kolIzAiQKmcvhoL73kRaPR8BdC9skiLBGI+FPi1YzesQiKSZQusxH39cnkWxicUOUDtwFlhjww==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39bf2fbc-445d-4579-978c-08df57a7c046
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:56:50.8067
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5YB4oSa11QLIk69nzzMcgPWCYTBXp/Rhj38pAAcpDPEsjnc7l85jdqFjeu9C3npaHsOXZIsl+JWGhpw7Id6DeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7805
X-Authority-Analysis: v=2.4 cv=Ccydd7rl c=1 sm=1 tr=0 ts=6b1c2b58 cx=c_pps
 a=ZVLNonFp53krOPJecICuKg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=ur4zhUWXRrHSiRUsBXgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: TTXBnjksrAx-TkBQcaL0TXXdmLIB1az8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX9qDnVCnNk0+y
 mpADEHszpAEHSdpWk5i643Zd3HA6BEoRnmR1SlRP7aiDzUkd2No6kUO5XwZLo0oo3U2sWXgAeTq
 wRcDlArUz5ljwSaTtBrExPDM4EZxtAViIThaXkiKZHHlRoSDHrM+
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX8AuuyKaWs2hO
 nznPZBdhPbSC1Asy0UUcWkScilHZ4vzANheInXr8PMw7C4fM5dJ58aSUmqeKdshlnTuleDARLdI
 HQIGFEraHTteEsFESRu6eHCcS8lDbKu4Wq/f96opi7ee8KOpsbeag+iaWfAijcH3+HAYVjIdiuZ
 T45lTDghvHnkgN7+oq+KuMyf42/XC6gcGRlqyD2QyO2i20ufHzKUlZgy5dZztHdWqIAz7xc7BpF
 szJRJc2FxNQIL+cnqQMhZNASeeSedtpzq5yUrdCASKgJGx4WO7P/quMjkP23axkHOUTcDV/k54E
 UgbA/q6fdVXNCCzAvTliZJ3Haa+rexdV0HZUieA2WWuTkxip+mofG2JjHRa6NLgBiUKT5qO76pk
 OD/kaF+kZxhv1L8v7eCr64COhaxNjG3I7IDyl/Y9gTWC3+QAIfew/g76rPDKsCTBSotb4ef0paR
 e4KgF602gg1JfAG5uEw==
X-Proofpoint-GUID: TTXBnjksrAx-TkBQcaL0TXXdmLIB1az8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0
 suspectscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On Fri, 11 Dec 2026 15:29:18 +0000, Lee Jones wrote:
> ad74413r_probe() divides the shunt-resistor-micro-ohms property by
> 1000000 to obtain st->sense_resistor_ohms.  Values below 1000000
> truncate to 0, causing a divide-by-zero when reading current scale via
> iio_format_value().
>
> Fail probe with -EINVAL when st->sense_resistor_ohms is zero.
>
> Fixes: fea251b6a5db ("iio: addac: add AD74413R driver")
> Closes: https://sashiko.dev/#/bug/linux-f9ce07ef-3f9a-4831-bdf5-20edafb1539b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/iio/addac/ad74413r.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/iio/addac/ad74413r.c b/drivers/iio/addac/ad74413r.c
> index c171733f6c03..90b0f1449653 100644
> --- a/drivers/iio/addac/ad74413r.c
> +++ b/drivers/iio/addac/ad74413r.c
> @@ -1381,6 +1381,9 @@ static int ad74413r_probe(struct spi_device *spi)
>  	device_property_read_u32(st->dev, "shunt-resistor-micro-ohms",
>  				 &st->sense_resistor_ohms);
>  	st->sense_resistor_ohms /= 1000000;
> +	if (!st->sense_resistor_ohms)
> +		return dev_err_probe(st->dev, -EINVAL,
> +				     "Invalid shunt resistor value\n");
>  
>  	st->trig = devm_iio_trigger_alloc(st->dev, "%s-dev%d",
>  					  st->chip_info->name, iio_device_id(indio_dev));
> -- 
> 2.56.1.987.g2ec0ab4260-goog

