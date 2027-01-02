Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798875990;
	b=rvQiq+zApaDK0ougLreqF1nkE0IwKEjY28KVjaAJmEe+wXs9F++88d9uoG5mXVdu9pW7
	 xeCarN8sByxmwif6iLl63NUEgtw1iYp/+SYH+JCRl2Qtl0mdc1Bl0HEG0Om8RVN4Tp44r
	 7vaLRXdbV/eS3sVjgKPQ2FRfO8i0A3HcoVE1vBqGs3ptaO2fQj7la6YI7FKEe1H7osuAf
	 CqW9qJeXzLUXzSG6GdwHVqfWWS8nxxp8Md/fJ1f0l7Adz6GCmHnS1Aoqf3qoLEKiEFwK7
	 6MZM/8NGCuP8BlVr8aBWrT+WaFwQE58m81gb83qwcIXgC3CETdbb0JmRk4Qsu7E9IDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875990;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=batZ/GxvfDn0olouCxr8a2+1+GoQx58szX8NykCaS+k=;
	b=3jBZ+bMksEqYxdKiAG8XN9IJVI3Vt/GD3XvuQfJ3+5lLmIGKenmnKrdDIpmMacUhxQpP
	 u83G+Eyo3o0g+Y145GNnvHg3yau+/12v+A2Nt7eDb2OccSUvweF7RWQ9OfbWKEIS4k32m
	 sQZupf4FlXK2gdYcVSzy76PzksPWkKQQk3hsBZ8FG5SFnadmedovNw0VBudne3bp0Y3kY
	 UdJuF4WLGm+iYUP4qTu8Z9B8Y1xEDKXB2AF4e1qz6a9DfzLOcCRZaQoXMWDnDJmofUD27
	 rjY6Z2t1FMxEmOEbvVfcG3Zzxd8z4EQL0pBXz1HQwp/DHc8gmS0Z7m22pCrI2kW5dzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HJJqGs4D;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=f0yMsl00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1569606A31F;
	Sat,  2 Jan 2027 07:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1569606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HJJqGs4D;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=f0yMsl00
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026jvIH583221;
	Sat, 2 Jan 2027 02:46:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=batZ/GxvfDn0olouCxr8a2+1+GoQx58szX8NykCaS+k=; b=HJJqGs4
	DUkbNR52EG9ooyVIXZDl7frrBrDy2rBBN/DFJHyScS7eZWxehq789P2ISVYejlha
	AAlIbabCXgDdAgYCLpcme+LRzXehK/r1P2z2axVzs2dYtjZ6QgK9WoPtXQLXCmeR
	hDAA2ZcSbYipFVLWIDmdOfArvSimkY/GovgIb/Fkldnl/krON9hYCzpKYoeY0Ci8
	Q0BoKX4eVWBNfTLphb5P8gELO+p3vaPCIzJh3lauxMIX0dkmfLhh3Gw+inmhFOB6
	/a3qcAsDytNrB24TA20EM4K0zi7iA1dDWna2r31CjjGNL5LeHwYBBglgKsnx2UTd
	Wu546jEMuC+fOCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=batZ/
	GxvfDn0olouCxr8a2+1+GoQx58szX8NykCaS+k=; b=f0yMsl00mFk1w0Ek+c7Pz
	MAVu84FXvZuAiX2mC4MkfDE50xxbl68C7NRqmiaZ35kYIq5wTTOQJOYf3UMud/gG
	rwsamerf48t6EExfW5RztZsAwWZ60rAnnneyo0qKX990nV1MkoK6tVYZarORFLbx
	Temg7j9kCLQu8psz+c/nP+J06ZZXYAyQ+ajCn7J+zBaIOZxy05ixBjhF2ENHAuZh
	KTUWB/9p5uRVugPGb9s+fg7stfbV2HK5pN2gC80Z2v32u4IGAMDiWnE/BSeYukgM
	zeWmowzYMDPsut9tKmsLUA1BQVmZgW0DX3vlt9tByrnx3K8XcmxsBna2gKnfNR0Y
	A==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012058.outbound.protection.outlook.com [40.93.195.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jxuy40678-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 02 Jan 2027 02:46:12 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wCAuxvwwbzY9/6rzi2VKjeFoFAOFQqqTC2KWXsVBw2gcum5RxnHKjePXSmI5+bev1/oe+HpxXrlM/QyRzrbx4Yd3sB8D4FWfvgJCblMoZZFHP2Lq6U9ZyYCmMo7+gJQE3SrCg4O0OXnPGgxTSuNsrDKW3bnuj3/mIYuUOmaJqlMfg5M0FymZF46PQ3uiFRP23GlZfrh/LLHaW5Xc+uz5DXDSFRANlGq/z7tf4rmlrUb/SpSOsdmh/xvPKEra4bja2ZlkVKB32DU9iuvUJABuN7bdY9SVh4wEBkbCMgI66RbNO6rn/3SEDDpLBUaoul8IN0THy/i3Q2PR2ximR74lXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=batZ/GxvfDn0olouCxr8a2+1+GoQx58szX8NykCaS+k=;
 b=pNY8/ZE6knVrkAEz57/Vl9ubRaaypZSCi1nEkQrtR1pNnH/JwbTHg5akRtJ4PqIPEQPdrYXANEtwD80bAHdS35+O+yWbZPRonoLokixpS6taHrrugQ0E7PdL8wEBEjs/aPP/BQxdwVxlARQm3YplXrQ6gzbs1+hlXJcFTpk3r2lVrLgHMB9GUAYPruDdQTDQNqi+iqhvxTvoEz+keir5KW7NcJev3TmyAvsCI5X9/7UC96G8q60BHB4LrYeXA4M7XA2rtOeSNP5r6Ez58XZi1/6Kloy+iiPDbXE51ijpqBwz2TVRXYvRHqNVklrCGQtvWZyHHK8KM8yYwWfeKZTskA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from DS2PR03MB8418.namprd03.prod.outlook.com (2603:10b6:8:32c::19)
 by DS4PR03MB8472.namprd03.prod.outlook.com (2603:10b6:8:323::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Sat, 2 Jan
 2027 07:46:07 +0000
Received: from DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b]) by DS2PR03MB8418.namprd03.prod.outlook.com
 ([fe80::4669:571:4347:1b1b%3]) with mapi id 15.21.0779.008; Sat, 2 Jan 2027
 07:46:07 +0000
From: "Tsao, Bruce" <Bruce.Tsao@analog.com>
To: Jonathan Cameron <jic23@kernel.org>,
        Bruce Tsao via B4 Relay
	<devnull+bruce.tsao.analog.com@kernel.org>
CC: "Sa, Nuno" <nuno.sa@analog.com>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp
 Zabel <p.zabel@pengutronix.de>, linux <linux@analog.com>,
        "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 9/9] iio: dac: ad5758: add support for AD5413
Thread-Topic: [PATCH v3 9/9] iio: dac: ad5758: add support for AD5413
Thread-Index: AQHdmTWoKO4K+WyieUuBa5K2rJVqO7d43EEAgAELtok=
Date: Sat, 2 Jan 2027 07:46:07 +0000
Message-ID:
 <DS2PR03MB8418BA63B1C52BDA4A37D837FB2DA@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-9-cdb880ce3280@analog.com>
 <20270101154700.58ffe425@jic23-hlaptop>
In-Reply-To: <20270101154700.58ffe425@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR03MB8418:EE_|DS4PR03MB8472:EE_
x-ms-office365-filtering-correlation-id: 54adde1e-bf77-4f44-7fac-08df68a47614
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|6133799003|4143699003|5023799004|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 +rvtrHZEpxEQ/ZQ4b5thsOx81qgyY24XxSKuQLmVWzrI41Sn3tmYmojznz3POduRlHLTg4cpiBzFdPbAhJXN9C8oLZbJZcsyMNddg1G5VC0S44dHVEtyyPPQy4xhNyvsYq1S4Y0Q6sh3oHXnXdXiXRnSijZK/fCbS/xBCXCKWNdj8Y8Mxu4tHjMa6KJ6feonG507zAzJc/kALGNdKlv91zfSCcYqEhQRd8aWZ6s2JPD63JxlXSJlj1MCU4yhx7Y3c9Bbt3QfTVj6tM6miC6/7CC70K/s9JWjtuGh324rwgxRdgyV9pL5QxltyJMZ1/oZw4tFagePSMvBh4EXZY2ZC5WtMkJhRyKLEYeCTUe402hfRvLQS++vU9DISCocSl07K2xrHMcCFZDRwszb0HbTsSc7BznQayHAJ3Yi5CQIg5kxq1RK2jZ4Oht00zzs6r3j+3VIFzgAG/RBoEwNW6CXqGLwrwDI9S2xvc3xw1pVY663DD1OReVNsqLKj0x+WjXV+dZWtjg9BnOASlnwbW+sDu3kuPM51/3IvAjzy7ebYMKOjrizUr5l+OneKVZMjUHI1l0Py3ZVx+vu797b6hnnNY7+Ue/b9Si1yGsBCE/OJtcgzAGcvG/ah8B8hZyVEDlnmpHBVycT4jHqoQA3EzL0SULHuR/PVYZv4nxQzt+/eysrkKnrzaui9d+CalLqST4/4vZFk06leN+uTB5tsvbMPgyxPdT8oMHf80kr49spWZ0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR03MB8418.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(6133799003)(4143699003)(5023799004)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?CTA0NxFCl4VKqRw4JknJl8yHJ5za+kpDeUpKXB4JbkBdzZal3QEKlBo732?=
 =?iso-8859-1?Q?zfalTQaxTX5xnW9WgSRhjhezogTkJ4RLTWLcUzLmLGI7S4JBGxhnGSOzph?=
 =?iso-8859-1?Q?dBU7+DyzU18/DcFrFFROAxeDEQ09C8YhtGAgVKd25JqCyAF5GrlHFyB0Iw?=
 =?iso-8859-1?Q?bH5LEyLVP0T1QKaote4jPnBUeJRt0BdG5faWnkB20CrM9DrLPurRnU7cjS?=
 =?iso-8859-1?Q?hNOAwUumoYruTh+yYBG74otSCCF00isbsqj31/U7LduXpOqm2V3WFXwd08?=
 =?iso-8859-1?Q?ZAcGxr0Z0HRWDL8BaxpAGcp0+oS/DOyHvFpMkozwnhS9K/fI4DV/iYD7Ih?=
 =?iso-8859-1?Q?mxhtxADIplx/znHza0uZbULjmzKMPwer/TPqJglAd3s3Z+CCJm0RzC3UWX?=
 =?iso-8859-1?Q?Sn5jazuAi+1jSo8edldWure5PXZBEZMZfc91/MamGg9k1TBXq2BMS1PA5P?=
 =?iso-8859-1?Q?1k7XTOb31WoqsmQKzMCEcnRdukPjzVwAX8RXaw+P+iqxJTHb8qxkcQvXGa?=
 =?iso-8859-1?Q?/plkDsYnQscamsRWswv96ZJBKvBtcShHeyUea7pgflPX4zbbgJFd9oX2+x?=
 =?iso-8859-1?Q?U4CUguCmjJ4LrqMEV46J9wfpBz9I+eD/e0gRnj4/InD//NopXfywbhCdjw?=
 =?iso-8859-1?Q?AWfZrptqZ1QxOhlOMq6Be52sMyFF3gqQBvhk5WST4FTdgmbwqxK3w3JLml?=
 =?iso-8859-1?Q?9w1384qVTlHntKD03IS9gALYK0EAMLUZF20De7Otql2beg0t3XR/gj0rmL?=
 =?iso-8859-1?Q?/10coy2xHnySDcGNIcC2aiQodgXnEtLSZ0N512zxQ4za0vetIxvNpn46YG?=
 =?iso-8859-1?Q?yZ9oCq2TfBetakLAgqy2vkJC1WAwUkjUGKVgJXrRhKiH8XQ7nvTy8i9o3e?=
 =?iso-8859-1?Q?10P3SU5RO7VOjN5k9aBK9BDIC+Wy3VUDLCFUQbr8Tkfl8Wju0CPHk7IHf0?=
 =?iso-8859-1?Q?p06JIvLMxNZxmt0b8NgsiE5lw7yTfaP/cLJ64MZDIvv0SVkIxiKkA+V6qo?=
 =?iso-8859-1?Q?bOTnEPPFtY4/Hr10QHKY5c0VADb4rbeb6fC2+luEpgyMepufzA0rwuB54w?=
 =?iso-8859-1?Q?OTF5nsogv0s95lfReJnxIaQKG+FHAeWq/OFN8Hqu/b7zKPb+mJaMtjJlgt?=
 =?iso-8859-1?Q?uuiLIg52BkKF0/UAqci9tUWbu1LZwprIkS11+6MLOsIXxAZnx+IU7mDN43?=
 =?iso-8859-1?Q?gvPKby/dwK8qGelMUMMheh2QiV4FtjWTcoG0bVSw6zV+4wXyej6y172vD/?=
 =?iso-8859-1?Q?Iej7a+xDR1JTPIOJ/N5dcRevEl01qVXwWmXyXfGyULuzsYRsuJoBm1xZ0n?=
 =?iso-8859-1?Q?qxSMaz7PJLHY8Rbbf10yOi0YiICiaT6EJTwD4MBI6+JR2c9cPIppIxY/7n?=
 =?iso-8859-1?Q?46FBveUCNGwK2xUCZNf2+jIqQA9E5BJEIChakNH2Ee6HrNSDVLMS0RYlNB?=
 =?iso-8859-1?Q?2CfNm4wRASlhZxAMg+y9HxY3etbzi5dQsXcwYbUB888KdOwN9ewqtN7fus?=
 =?iso-8859-1?Q?GdIBQbAu2axDM667gSXZvfhKZXs1sYL3T+8tNXz946V9Sb34i45OEQ4P8I?=
 =?iso-8859-1?Q?21VxS9lUJ2ensWU7hM6/oMjaBCThFcmG5kD/8bjhd7OxyxRtQ1tq6thP7X?=
 =?iso-8859-1?Q?PQgMnGFqk+F3sMqfrH2hXd0v7jIFbPTvqyFspjqCdkx53b2SthqwyJyCYA?=
 =?iso-8859-1?Q?bkDxkJvf5DWeN52GDDq4t2VWvSblANDktHd+fLIjY+OBvoWvFlzYsvvzDv?=
 =?iso-8859-1?Q?sa1nU8r0r5iAFzHP19ex0wqmrYNyZC5ZazlBgufEeW7zMcJ80oButpld46?=
 =?iso-8859-1?Q?VBXEjRQJSjGWx4Uu9Zqj2Rmod6AaynM=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	b0L9QjqtxGrzyXpqxfS2dQV78CRxMaGGgB4D0Duyh5wVSPwwpUFy88sdc6Rh2y7H/xjkLcVDG7/MhyYKLhDHylArf3FBoUreRkR6WwzsluICh93g8hppF3PZ1K4Iuj6YTC5KVa4+TiziSpQI/bLnOkXa/VTSFQ78hntpskCFAbzlBdJkv5ZlxMiSwe8ehunihCzhfo6u63Qgf9o3mSI5ZO1U1L/Xh5gFgTFLuKoD0hoc4m6ZbnqkKnknsIJZG6JzhgrOhumLYaGW0GGkfwa0yoNPJ37CmO4QJeFo3FDdRjnJbXp/dt3fMvvOKpYshnFO7T5SEUAKM/SjYjCgtXSe7g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR03MB8418.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54adde1e-bf77-4f44-7fac-08df68a47614
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 07:46:07.4302
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8XPOBiUomUH5ZBn5GggF99M9IwvYhEvOXGIiFJu0EAd8gUVxGOJ4m3uSmDRc3307NFFRq9mAt3vi3YSRvSIaCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR03MB8472
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAzMCBTYWx0ZWRfX7wyQw7eu4WcY
 xSKAi32kP15zdHRp+6S0rcUhLkMDORrQa8DUmEhMLezrdd7U+K8ChD64mNwUjiw12k7UugrjA5y
 ZCSXm2p3s2/iw7Yw2Rta/WXEUo16UR1hCZsAyuqJRD34RlCup+8BxtF0cY58cCAIr3xTVVx+u8/
 mvOZap+vYuKsvAPhtxfcOYWdtMNhDjGANla3+NtSC2GFWf1oymltVWCd2sulZBYvnKcgaWLAhsi
 ovx/T2rAKLi4Ncej7SNzYYgOLgY2VgOfg4KQL4KjOs8Dd6JXoQBnyUCbx0nT5NbBkz7rD/FxWSv
 G07GIn84v56FjBBddME3hRpjomyiLkws2ivRy1Rou9yYcSFWlK1K0eMzs9yzz+3t0POhMUTilRV
 kVOal8C6HsbDMw1WLJrcMwgA2tlql4MYXbHN2Edq+0kE+qSUOZLFkL9/zVMNIZmGR60ceLvm4M5
 aILGcOLWjmvzhJdh67A==
X-Proofpoint-GUID: nHoWbhoCVfWPTexeR0vlCoq0iYSFiTH3
X-Proofpoint-ORIG-GUID: nHoWbhoCVfWPTexeR0vlCoq0iYSFiTH3
X-Authority-Analysis: v=2.4 cv=baD+w+PB c=1 sm=1 tr=0 ts=6b38ab44 cx=c_pps
 a=3V5Erj4uy8rJXAE3nhxHpg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=VwQbUJbxAAAA:8
 a=VtQlW_ieWfMH3C4h7zoA:9 a=wPNLvfGTeEIA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAzMCBTYWx0ZWRfXwiKLV8aaPTnx
 P1wG06dd6kDEvlMql2OQdaSanQkcUiN7luNO5ykTABSZx7go8uetnvESNpGeab52R1uS/ZnfqCd
 Q2ItzPHkmDRBDPW2F5wF/eSZ0FOjf2igvaHLkbRKUOom6SYWOR7R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 priorityscore=1501 adultscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020030

On Fri, 1 Jan 2027 15:47:00 +0000=0A=
Jonathan Cameron <jic23@kernel.org> wrote:=0A=
=0A=
> There is one new (I think) sashiko comment that I'll be looking for=0A=
> a response to.=0A=
=0A=
I take this to be the one about ad5758_write_powerdown() not repeating=0A=
the staged power-up of the AD5413. Sashiko raised the same point on v2=0A=
4/4, so I measured it on the EVAL-AD5413SDZ before sending v3. The=0A=
results are in the cover letter, where they are easy to miss.=0A=
=0A=
I could not reproduce it. With the module of this series, powerdown=0A=
followed by power-up, without writing raw again:=0A=
=0A=
- Current output, raw 8192: 11.92 mA, 0.00 mA in powerdown, 11.92 mA=0A=
  after power-up.=0A=
- Current output, nothing written since probe (raw 0): 0.00 mA before,=0A=
  in powerdown and after power-up.=0A=
- Voltage output, raw 0: -10.56 V, 0.000 V in powerdown, -10.56 V after=0A=
  power-up.=0A=
=0A=
DAC_INPUT and DAC_OUTPUT read back unchanged through the cycle, and=0A=
DIGITAL_DIAG_RESULTS and ANALOG_DIAG_RESULTS read 0 after power-up.=0A=
The slew rate control was disabled in these runs (no adi,slew-time-us,=0A=
SR_EN =3D 0 in DAC_CONFIG); powerdown with it enabled was not measured.=0A=
=0A=
So the write before OUT_EN seems to be needed only after a reset, and=0A=
I left ad5758_write_powerdown() as it is for both devices. This is one=0A=
board at room temperature. If you would still prefer the AD5413 to go=0A=
through the staged sequence on power-up, I can add that in v4.=0A=
=0A=
The remaining comments on v3 I will address in v4.=0A=
=0A=
Thanks,=0A=
Bruce=
