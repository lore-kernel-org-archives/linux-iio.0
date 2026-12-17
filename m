Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506634;
	b=vfOo+VBXIpPGPHOeoDwmiBjct428uvwIRNaDAXLKjWxJ+aq4p0tLtiRvs0q/o9Gs5IsY
	 peqmhN5Q3ro3xRSGdQopK1xz6EjgxUjjLqszikbhbgODZihGMSpcLVKoNsafXMlSfr/NJ
	 IJ/CkYLTXPAEj2bjO83nyeMdPgLqcMKtupROT+7zob+9iehUA99cvRn1VeQmr2P8O32GM
	 x9Jyep7q5DseHUCvx0DhJviwzunqlrVrEn9QXW9m3CbM1yYfEPUddSreMT+hQezW44phe
	 4NPbPAnyRf+kxGFDBouptfaEPnM47OjvOH2JAeOU75xdCwAO6IYgj+mNa38CNhmG0Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506634;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kAylqbhzFgzPq7wRpHHw0s5lZetZLRooFx7kxAi8pOY=;
	b=apecWxX0NJa6BYs0Rv6dlGj6E/VlYOxd1w/JgEgAmIXGgRU/0qCX2PUm8bwNvb7wtnDU
	 MITCOPgTHjjxImjmwBUa5v0G0XjCHaF47sZtA+wvtuz2MKoaDVhEcMu1iEUTBPHm8mFEO
	 sPWyrSk7rSBiax7fcvdIGFTg/jWRWjTrEd1NxZgdwumRr1/0c2Qynp7tw2q5xlvuYO7u2
	 jF4kvW2Mfzdm+xkeFB27dQWxiB0WkhRbr7XfWZpaMOgV4+Jd6SOTAYZKfvBCXfHhFNk5A
	 hA6o5pSWRWCq30xzQ4vMiqRcEe/bs9o2ZpJc6oCtngBwpb6z198AOyonmBufgQmAZ9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=sAXFctwV;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SFmuRKGS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F1E606A334
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F1E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=sAXFctwV;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=SFmuRKGS
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHB9R2O3916908;
	Thu, 17 Dec 2026 06:23:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=kAylqbhzFgzPq7wRpHHw0s5lZetZLRooFx7kxAi8pOY=; b=sAXFctw
	VsXv8MALq60oFioW2rodbbsu8mOJCB96ZJxw+TVjuQcKL51hXQR6+xfc0a5FdJRf
	v2ogZ9oJCBG7C/paRmo6kK7Y27ntZFz2cY0zpBBzJ1hggDq/fZjFjqgZkYOVRCm2
	Z+OBxRxh4PdghUmnh/Abh05ELoF9h96hYSlA9DnElyuGVMA0/XU6XWnLzjK0stNK
	dKEHwOanB+y6w6LT/Jhmxw4veJLxchgh9sF4lFugmdXCvLDIIAAEgrH5J51LdIZG
	rfhyT3PchEW7FCY4zv18AR2QdFmGn4UAbp+Z9MWY4E+bYVMboTlRIM/1Qu7+/9Ad
	rCkZOKBOqZfdyxw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=kAylq
	bhzFgzPq7wRpHHw0s5lZetZLRooFx7kxAi8pOY=; b=SFmuRKGSGZCRYkO4b7DE3
	PywCi+co0F3KVrHBnQ/OuklHQURVMCzodet9dWIrt9gBGmNVrTFFbYi7IPX/mcIi
	95qJROtvlpLRfSJADOHyofp6oe/pt9svBYO6dFnjs/0B75XDh1GIQ2LYgonVoRjL
	3pmbcK0QcGD7w9eIrreaMiqSui7InWq+OvfH49s39TFXYD1mBF7Ma0rToJRdqoly
	Rz84gL1UyzCIqaLUcLtjhXSJsqymkESyo+T4cOnRnkEuuXjD0+M8UoN4i/DDq/iS
	A0vbAnDq20xPYJoSIeid6jp1eTvDIANGCCIHG28NOnd2SOmVM9Q65PG37hzAPcNo
	w==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011027.outbound.protection.outlook.com [52.101.52.27])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c9qye-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:23:50 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qKh6InuIgeE/dt9VT7A8pCx+7KiG/1F76vB71oX9wBdQlyFNayVGpcoLnjh7fwwNs6jXQpioki2bfK48308B/PcSS9093kjiFJZWhtBl8qX/skGXBNPJpNPUtgH+c2EYZwQQCDlsmMIy/PSx+Fj9BN8hM8Rwfb+0fzZvV2lauHnFV7ipRYElQygSlH4p6xczGBVaQgElsYJdn82LGTQ9+VWoS04bMSjD2ei8j3lVPDo7fAmDc9I0NPKK/zlSgCwMJdwm62LroIphyibVtPZuB0MfXAZMwNEbyKYOz2kevFBEl8QaRx1dUUnEt/FGpjqppdoZc+eBHFsAGOTuvz8Tjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAylqbhzFgzPq7wRpHHw0s5lZetZLRooFx7kxAi8pOY=;
 b=eJzTRMgVzTA8M3nZEux68wMAcvRhN7p5Ii7O8/8Qd+Od8zG3XbWkpbgfIGZlfh4lCKkTrVPubq7CUFs0PDu06NLd4iJURvpSMbVQw/To3gIXOYJlTwrT8ICzIb5bpQ19suJnkp8++rkZRfScMs9VBExyeHwAms9MN0uJfnbiDub9k3MMVUBHEC/UwHxTQ1luE3//WJSUEPxCd+FmQcwolz67p45jDRZfj2dBA+rK0UPD2FVvdETqS9GezeTHuLyZGGUzsZAbv2YcqvnOkreBkeNu/PjJdMek5ts/FUDfJPAwKYS07eqCf+rx+gyi/z94pKO9Ehgsw20AZtJdb7oTXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from LV9PR03MB8414.namprd03.prod.outlook.com (2603:10b6:408:367::23)
 by SJ0PR03MB5408.namprd03.prod.outlook.com (2603:10b6:a03:279::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:23:47 +0000
Received: from LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81]) by LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 11:23:46 +0000
From: "Sabau, Radu bogdan" <radu.sabau@analog.com>
To: "Sabau, Radu bogdan" <Radu.Sabau@analog.com>,
        Jonathan Cameron
	<jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        "Sa, Nuno"
	<Nuno.Sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
        linux
	<linux@analog.com>
Subject: RE: [PATCH v3 5/6] iio: imu: adis16607: Add FIFO-based buffered
 capture
Thread-Topic: [PATCH v3 5/6] iio: imu: adis16607: Add FIFO-based buffered
 capture
Thread-Index: AQHdjU2/oyJDFJR+AUC/Zmw1O2GtGLdhFrTw
Date: Thu, 17 Dec 2026 11:23:46 +0000
Message-ID:
 <LV9PR03MB841483397D774E063E7DB121F75D2@LV9PR03MB8414.namprd03.prod.outlook.com>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
 <20261216-adis-fifo-v3-5-10f8af60e9f0@analog.com>
In-Reply-To: <20261216-adis-fifo-v3-5-10f8af60e9f0@analog.com>
Accept-Language: en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ActionId=7b7ec278-fca1-4a46-ba29-b102c4acf320;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_ContentBits=0;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Enabled=true;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Method=Standard;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Name=ADI
 Proprietary;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SetDate=2026-12-17T11:20:43Z;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_SiteId=eaa689b4-8f87-40e0-9c6f-7228de4d754a;MSIP_Label_6f6009df-2ca4-4367-bcab-2c4d10a08d53_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV9PR03MB8414:EE_|SJ0PR03MB5408:EE_
x-ms-office365-filtering-correlation-id: 3644a033-9679-4659-8fe7-08df5c30377f
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info:
 v11i4+WuemTDm2fyPoMMIYjoW3goVMGCKIfTO47q5GTY+AfjnVddqckM68drvzLOhkKrwJvSdX7oWHrjWV9vUl7daP1XOV4AqD6n2qjoOAu3AAwfRtu17J1ngjfmuik2eQ7q/lnLCBnx0fP8EJoXjeoV+CJG4SPAxSfefawzi5+1N43EQLZ3q5VMNLrWKtlosCuI34Q5E8hkBvLkyorTx/lAHyByUVJY+1VMi72dPUwNC1bHoVmQgfqUcOHk1+B+RXKv1Mc08xjDOMuLgmL2KJRQS/74sB6n9nUUlk5wY1x6f6Ddc9ikOQg9yCdFeNaATfXyWU1qXom2pbljXEDg2fcaTBHS5avzkbj2QLB0nwv3bUmTQr0jfRgOiNSnLsLKISZ4Q7f1y9yDed6d83lljlINV04t/xy5aVQmzGuPMkYmPSmzogy7XwYLoCv1NgIha+Lp+alIJeZGYhbBpTMUJNa1gXuV657rCVItOrpBoTQJLtYnEfJSiGEa84ydbR0pbsBRQrNTUMoodfxvtOAcz1iB7O5efI3+i08YLab3eFStQHA5z3JZ5UQ9x0JFmRxVjVTVncV2fQ8XOfzMBaM7KfGNXDTyoRGLsg9E8DcfekOHI1HIs9pr9jKPLs08QBhw0j2BgGmO9UIiPLzfGWnCf9Q3T55C+Y9ZkbMyJ4N1P4cuNTEyyMY6MJM9MP8xlIRBqIU8GjqitI63YeIWcXNlI6oqb8IkxmYUEy4eCKJUFAY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV9PR03MB8414.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXhlbURDZ3lqb3h2Njk2V2ZZZjNRUDA0YUdVL3NubFlWVUhUWjlheWRJamF1?=
 =?utf-8?B?UkxIZHUrWW10QlZnczlYNVl1Sk56VDBveThMUW1MVngxWlplNXdUa0NiOWs3?=
 =?utf-8?B?ZUh3L2lmUXphWU9HZG1VVUNFU1ZPZmwybzQ3NUd0YVBOVjBaZCtNRVNUbFVj?=
 =?utf-8?B?b0F5U0pYN3d3UFlUL2lvOXZOR0F1RzRqNUVTQlJtQ0ZvZnQyQ0VrY3lZRVo1?=
 =?utf-8?B?Ly9raUZ3dmRMKzZBQVhhTzU0cU9oQUtzU2dhYVlwT0JqMk1yZmZMZmh0ZEd1?=
 =?utf-8?B?ZTlGM0ZjbHlMMWV5SHhDVFliWENQN05CcFcvZHYyZHM0THNMK1RyYW5sM2Nn?=
 =?utf-8?B?ZU1EMDlBTVQwRmJzZEJ4SzNsS01BdHAxVVROT09WU3VSN0E1WlplRjRmU25Q?=
 =?utf-8?B?U0VwcWRLcmZnZ2VkbzFoWndkZjEwNVQyQ1RGMTZNQjZabFhGU08ra05BOFBm?=
 =?utf-8?B?cnlrRVhyUjVPRHV3dnZlaXc5MWhlUHNFekJEUjU1R0dHMDBQK3FXMFplNVNB?=
 =?utf-8?B?SDFjOVpidVJYSmZBbnpwYU9xWlppeXY5eVBmQUl3WVFBcHFqZE1ranVhdmJV?=
 =?utf-8?B?TCtkWktjdlFnSHJ1YmgrWUdEVFo5QkFTb3E4WERVMVBtdlZHb25mMURtUnhj?=
 =?utf-8?B?UUlFbW1SVlFIN2EydW83ck5mMFZHWGFEcEVCUzJWQ0ZHTUwyZXlycERESUEy?=
 =?utf-8?B?ZkJmUElIelh5bXhDU21rMW9lQ1ZWWkVsSnVNdEE1K1hwZEhuSmVESk1CbWNH?=
 =?utf-8?B?QWNOSndwU3prZDhrQVNHbkFIWFVLckt1clBkOU9LSWRxRGY0QU0zazd5L3dT?=
 =?utf-8?B?NUFqLzJrOExTMWtjV0U1M0pTUDB0VGhvcWYyaE1IN2F0NUZXYmdVMWhJQ2tn?=
 =?utf-8?B?NFdGUDhsMDAwL2c1RXBickNaMXF4SUZ4TFhpcUNJdC84azhOb0I3cWIzaGg0?=
 =?utf-8?B?L1hJaHhrSlFZNkg0aEplMlNRcGg5dytVTTlZNm4zVTFlYkFIVUM3a1V3U3dR?=
 =?utf-8?B?STQ1MFpyaVd0eDUzNWFSL3laMTNyRkdiSWthQzNZTEh5cjF1dHNRbU5OUUJ0?=
 =?utf-8?B?R25CSmtabmpyOGdWcFcrb3U1Z1pKWG5YbEw4OTJXalR6N2RVOUZKcWROcVlC?=
 =?utf-8?B?a2p1UFpvU3k5Q2I4UGNxT2JwdVNnTnlRak9lSEUxeE5GU2E0SWVhZVF5eHFl?=
 =?utf-8?B?UnQ5N0tkTDFhb1Q1WnhjbmI3bmJSTlg1czNHTWhaS3E4SDdBbkRRMEowSTRr?=
 =?utf-8?B?S3pQbTBkUzRYU0xUWHJEVjFOUXM1cjAydWkzRU0vTnhFQkYzTlVTUzJNb05Z?=
 =?utf-8?B?azN6UTE0eTMrd083R2JRT2hqM2lRSGI2cHhtS1B4MGFhVmEraFlwQmpDMi95?=
 =?utf-8?B?YnBVdEZUZGdjS3Y1bXNFWUJuU1Z2ZFRjWkUwbmJQSHg5WTFJSjF1NHpGVGNQ?=
 =?utf-8?B?emN6U0lkZ3p0bkRRL21xZFJxbVlJT281OWdZaFRld2p6Nnkxekg3R291c2tl?=
 =?utf-8?B?eVpvQW5zYXZQYjM0cGVNUURGSGJHcmhTanFZa0dSYXYvakUrOTY2ZmRjUGtS?=
 =?utf-8?B?WXpiZEliR3I2L3h3aHZnb3hmTmhZQnZjNHNTVm5DRlZNVlZiVWR1dG1SK20z?=
 =?utf-8?B?YVZmbk1aQ213Wlc3M3NWRmMrZThkOE92dXl2RHhjRHN2RWNXV2xzNFVFMUha?=
 =?utf-8?B?TEJ3YzJZZ0p4T1ZKV05DVzRkQlVITUtvREFHVFBjYUl0ZkdXS256T2tvVTVQ?=
 =?utf-8?B?bFo0bExHbC9Vdy83K0w1aGs1c2lpRGdXT1lhZkMwL3hBRUREbFNjUFBaakQw?=
 =?utf-8?B?NDJIUGZ0YWlsdUFKYzVxR2pTYmxYeDA0dFNHcGgvQzlYTXJrRUNWV2pBYzJk?=
 =?utf-8?B?aTQ4eHJIZkRWSmgwMHpydmFZeTRTa3FNQXRnRXRhUkxuNmFuLy9YcWltTmdw?=
 =?utf-8?B?Y3IxRTNha0lveWFranladld2dEIzV2t5TlpPOEJWQS9Sb3BiVjdGSnJVZ3Yx?=
 =?utf-8?B?WUJiaXR2ZUo4Ymhna3hEZEoyWUhjMkEvZmEvK1RLM09FZFIxMlFrNGJsZkVn?=
 =?utf-8?B?bENkajFVemEyYzhhOGtNNFJKekE1ZHBGVGVCalhqUy96S2JjSTMwUXJsa21T?=
 =?utf-8?B?NWZhSGN2QUljSm1hanFmSGVicjh5MXIrb2pQandIYy9SSThFc1MxQzg4SzZj?=
 =?utf-8?B?dDUvV1RWc0xvaDVmTnJBemkycDQ4Y0JZcGpRSHNPdG5qdFBZbWFBS0dITmRM?=
 =?utf-8?B?b3FkMzB3WlVDRzNBRDdFUFF1a1ZCOHJsYlhqQXovYTkzQ0NZYXRWWDN1TFZv?=
 =?utf-8?B?bmRHL0NzSkRLY3RpTjl6OFlHMEJxR1VMbGZRQmZnSmtqU3g4RElPQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	hZquY/8felMGEGaaUj/zh+8doi3wiamYpE/60aCukmVQhwcLmqmhKC8etEWcU4etCKgPU6Xwx6ToE2A46p3vtMYQcWlPXkkBUzAgvpiQ1TyxCPVMPZcyj4aZO/MOOrBhzyJSYHsQJT0ZJE+c0CBDIVz7ld/0XE0Yjf1mTPUUNIOkG4qwhMo3ylGsQ4Y93PRoK7OFIIYi358KlDYVdplV05dCDm2VeIdEo6dU/5FQg/ybleuU+1N/I/x7okWyTwfuD0vpnHwPW1GZXShSR/q7X/fp5x5rUqa8U8v1Zi/8kFZnpLgJWDS5HT2Q54kRWZGYxq2fyRcQPdV3XtMQRj+2/g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV9PR03MB8414.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3644a033-9679-4659-8fe7-08df5c30377f
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 11:23:46.8961
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AG4CDkrYliAQ+9xFCiOp1LgeZQv6KurLEtXm1691C/0a1R+7N8lABOXi7oKmHMAGy+/E9L9D3YRCQAGzLdVfjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB5408
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX/AOZnDUqPM6q
 cnTyMdc9bV5m/OpEntkFtlGcoe12ONrfQCHN/4H72ansuUe/BQiyLM8kjfmsvsn6qGZ4RhIi+hb
 KseFS8cKQXoIcOrR9+wpq6jE+0C1bDQ+fdViaQc4q5PmVaTROtSQXrIgD+TS378gfRvZ2iLX1B0
 vL7yWfPHkmrYUJTdbNMKgwJbaZlbPN5ApxwEKE55wZp21ADyG9tp+2oS36cDUmLJ7Jq+ePu1R5y
 DJ4ed7d0dEoXcUTTObPysUM/xZ6SybylH9/HEMpsmoN+3JFeb3HVgKT579oSFfGSJH26iqmr7zc
 nTdbdX1AaeVLGxPDfAAeJX887uye3CyRjNxPxyIiv8n1YL2fT/XXsd8g/wQK6igWlazw8xqclUv
 oGuW6osEBTAZIBtB91RRQQeKYn2ovmCeSdkjliYodgk1jo0g4WA5/bSxdCunfl7pe/DGVtOopjj
 56lU2xXNq9wmGDFfUEw==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b23c646 cx=c_pps
 a=uKk6FyUS+xKIvFCPM6xM7A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=iZSIUCweCk2Oy3QsdGPA:22 a=VwQbUJbxAAAA:8 a=GS4nLKiJ1bgO7zT__QAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: T4U5dCRB3woo6XBMtV8Z4DxFqZyhZLMe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXxN01BRkGLtGA
 zM6AHpJbQLlpp3hiuDBiBQqLq56W+KsxFEgTDYR0k1ZPRRHKGlrX7tiyXJajTLMHw9SF4uUmk2h
 8gFFVmtkGKx3QAT3e9P7RfjHpQ8NJaEQJZKJaobyEPUMfb/0Bi92
X-Proofpoint-GUID: T4U5dCRB3woo6XBMtV8Z4DxFqZyhZLMe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBSYWR1IFNhYmF1IHZpYSBCNCBS
ZWxheSA8ZGV2bnVsbCtyYWR1LnNhYmF1LmFuYWxvZy5jb21Aa2VybmVsLm9yZz4NCj4gU2VudDog
V2VkbmVzZGF5LCBEZWNlbWJlciAxNiwgMjAyNiAxOjA4IFBNDQoNCi4uLg0KDQo+ICtzdGF0aWMg
aXJxcmV0dXJuX3QgYWRpczE2NjA3X2lycV90aHJlYWQoaW50IGlycSwgdm9pZCAqcCkNCj4gK3sN
Cj4gKwlzdHJ1Y3QgaWlvX2RldiAqaW5kaW9fZGV2ID0gcDsNCj4gKwlzdHJ1Y3QgYWRpczE2NjA3
ICpzdCA9IGlpb19wcml2KGluZGlvX2Rldik7DQo+ICsJdTE2IGRpYWdfc3RhdCwgd29yZF9jbnQs
IHNhbXBsZV9jbnQ7DQo+ICsJczY0IGZpZm9fdGltZXN0YW1wLCBwZXJpb2RfbnMsIHRpbWVzdGFt
cDsNCj4gKwlpbnQgcmV0Ow0KPiArDQo+ICsJYWRpc19kZXZfYXV0b19sb2NrKCZzdC0+YWRpcyk7
DQo+ICsNCj4gKwkvKiBBIGZhaWxlZCByZWFkIHNheXMgbm90aGluZyBhYm91dCB3aG8gcmFpc2Vk
IHRoZSBpbnRlcnJ1cHQgKi8NCj4gKwlyZXQgPSBfX2FkaXNfcmVhZF9yZWdfMTYoJnN0LT5hZGlz
LCBBRElTMTY2MDdfUkVHX0RJQUdfU1RBVCwNCj4gJmRpYWdfc3RhdCk7DQo+ICsJaWYgKHJldCkN
Cj4gKwkJZ290byBlcnI7DQo+ICsNCj4gKwlpZiAoIShkaWFnX3N0YXQgJiBBRElTMTY2MDdfRklG
T19USFJfTUVUX01BU0spKQ0KPiArCQlyZXR1cm4gSVJRX05PTkU7DQoNClNhc2hpa28ncyBjb21t
ZW50cyBvbiBwYXRjaGVzIDUgYW5kIDYgYXJlIHRoZSBzYW1lIHBvaW50Lg0KUmVhZGluZyBESUFH
X1NUQVQgY2xlYXJzIHRoZSBsYXRjaGVkIGZsYWdzLCBzbyBhbiBpbnRlcnJ1cHQgcmFpc2VkIGJ5
IGEgZmxhZw0Kb3RoZXIgdGhhbiBGSUZPX1RIUl9NRVQgd2FzIGFscmVhZHkgc2VydmljZWQuIFJl
dHVybmluZyBJUlFfTk9ORSBmb3INCml0IGNhbiB0cmlwIHRoZSBzcHVyaW91cyBpbnRlcnJ1cHQg
ZGV0ZWN0aW9uIGFuZCBkaXNhYmxlIHRoZSBsaW5lIGR1cmluZyBhDQpsb25nIGxvc3Mgb2YgdGhl
IGNsb2NrLg0KDQpGb3IgdjQgdGhlIGhhbmRsZXIgcmV0dXJucyBJUlFfTk9ORSBvbmx5IHdoZW4g
RElBR19TVEFUIGlzIHplcm8sIGFuZA0KSVJRX0hBTkRMRUQgb3RoZXJ3aXNlLiBUaGUgd2Fybmlu
Z3MgYWRkZWQgaW4gcGF0Y2ggNiBzdGF5IGFzIHRoZXkgYXJlLg0KIA0KDQo=
