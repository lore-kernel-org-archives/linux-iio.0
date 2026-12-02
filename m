Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796212435;
	b=KhHASekIWmu5vvklrRU+9rK9SYP23cAStBwqsGkhqDEOxfaE9rZqUDpCDPKgKktffpyG
	 c11yuIyGzMg9efDg81yzjpIh1l6iQM5Yripsll9mcPGNYjuP9U0veAtrYSJWpptSEhHLw
	 TGM6noPflyfl5doXGjPDzZVdXN5Y4xlKGq4yDvvFhDIbm05ECawoWvG9/59uzwhExIBQ8
	 dytgNJ/Ipz5JXTum0/Cpa5jc9Pkt0Lcf5gRDc3enzcbqXsECkiNlYVDN3UPxw0FHAQPWo
	 9vTobBFmJRiQ/5qLCUgG8dzNdI+niXJla5a10tSiFG++BASinbfbNAeqdPu3r9yYXgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212435;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bgLhdGzqbc08a/bbDO+A2x4L1bFcxAjlShHWBU1SuLM=;
	b=St9mCxSsz64L6IgM/XG5colezr8FLbpHzU4AaalwEMEY80xPxS8byXod0JuVXJeV9hSm
	 NCXLRqW8LGOHeHf1Fs0bsbHgy+NQCXkjyjM0k8NsYB9guWyE82IEPgu3/Z0pZh1H6OU9o
	 k6m3Md3xcsUXbQIZalSsMHVNa+kRfbNrESCwCQg361li6hVQpGoBX3pz6xUTbfE0gbsrG
	 Z9+FCJ0xbeS2hFgoTqdxIYTCmKXr1wAxfQGJJmgsQVu+zrzD6jsfjLxMOuhaBMvFBGkmZ
	 43ZLsKpUes/PbRh+Sy3w1rcWzZkSRiujSl8kMyuxQsidPm+THxme7ITNaMpJ7fIwisQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CXVdXWID;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Vo7TBp8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E27606A31A;
	Wed,  2 Dec 2026 11:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CXVdXWID;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Vo7TBp8y
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27lWQY273942;
	Wed, 2 Dec 2026 06:53:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=bgLhdGzqbc08a/bbDO+A2x4L1bFcxAjlShHWBU1SuLM=; b=CXVdXWI
	DG7Tnd0Y/9qF02v7xcfIZdI+Zac9VL+abz8fG197r1Ji4qcZ35MJ3sMTsCNOm8EZ
	z5TFNnFJaKl2NNiC1KEfRPqEHn4LbMTjz1qLHqYa/D2oB4Q1c2CJ3izz1o49y3t9
	IvMUTGzjKc45ZTFZE2LAyBDDtLCAeS1gUV2Tps8Pe/G6qqlURKVYC5gmdVSlJVpz
	RelUVXE9smGuDpPRjjG0ogZ+QjJIy8Zqv7A1clcPOd7nqVqX/sp0ZeYIYsQtBkto
	V9YSVB0pb5PDfwb0dNvyMLY3oWzktF2jUHPOyufH6JNgjroF8y4NqcIxN1yLemPb
	giSw9tZ7MgT0ROg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=bgLhd
	Gzqbc08a/bbDO+A2x4L1bFcxAjlShHWBU1SuLM=; b=Vo7TBp8ykoOa+bjvqDLpd
	V6fZ3O5o2U5AMZwH+r6V8jzUhjw3D7ANNnfM1eom8RNn74Xq1HkMW33EThoI0uoI
	s8uMEBgq9i8ne/DA4QNGogca4rKgzXGACJr9kqPuv/XKf9RWhK1riz7FcNLLqmVY
	qa/45jyryTPSmkTUnoMEjPoi+By+K0H4XMQEDz41bkhvdfmPTi1CSRxC/okj1LF+
	tijTBQ218ImG6MB0AFgqbtHpmaTndu7PYKvu5NmrcpxCRNDwJ0tS4pIbpD4X9S2V
	Q/mVCTIn9vqUnEBT9XS3K0Y0snc6QMFH0C/GmrOQ3mfdsI25uQIsuaUTfeIH7AIq
	A==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013025.outbound.protection.outlook.com [40.93.201.25])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ukvempu-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:53:49 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jb3YIBR8e+dwySuqWsHorkJ6pchbRXkbePngA6xNtLeKe3uHEBL3qynpb1dmc+vlOijQ1Vlm3+20O181EnWY1LHTeb4JqWpX5qdAB/X2rmqCYP0+lrZerZH58BF/6vdvkX3r0jyOzAlq/I9prORqTR8sXXPuFRd1gL7bWp/YfRBmTZdJU8hsOgcwvjJ9MxZGD4DhVjn9kmNMHrWEkt8NR7oS/JYso9tjAAfGQGrWW64RMCquOaiVYPAxxGH982wVOz0omiXrK3HpLmd2VUBeFmG7HEuwQrf8CfP+CE9oehk/Zr9AJjdKf9fBqDPzsU/knxL1M8SoyPJpVZfb9isQ5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bgLhdGzqbc08a/bbDO+A2x4L1bFcxAjlShHWBU1SuLM=;
 b=fqEc8RzwqF7n/WiVF8S+BiqI9H8Od/A5/pdFSv/0uoYWmmcr0vVhiazlyqtgaMaNocUTaJvaYgwiy3Gm0K6b1lxAscIFE6FgVaLn2sKFsks2S/rVE8hI/XOYkYLuZG/4tj0DdNdLCEb9+XOVWgQm8o7y76EB3+ex7GCBFI0W8IgS0KhPx422QG6aXmCS8WoUU1YyZVK98DKZ9N1CMFodXBwNTOrZVGzi1mdQcW+eeXU2X33071H1+soFp6tZAb81Rq4Eq79RDKP2HmCReCLkBbN0oF5wV3qwiBC+LyOi+/Bv6hwP+hqXc5HgWhsameiyggk+H2X26mViU5S0OOi8Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from LV9PR03MB8414.namprd03.prod.outlook.com (2603:10b6:408:367::23)
 by SJ0PR03MB6344.namprd03.prod.outlook.com (2603:10b6:a03:395::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:53:43 +0000
Received: from LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81]) by LV9PR03MB8414.namprd03.prod.outlook.com
 ([fe80::d661:7c16:d052:cc81%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:53:43 +0000
From: "Sabau, Radu bogdan" <radu.sabau@analog.com>
To: Jonathan Cameron <jic23@kernel.org>,
        Radu Sabau via B4 Relay
	<devnull+radu.sabau.analog.com@kernel.org>
CC: "Sa, Nuno" <Nuno.Sa@analog.com>,
        "Hennerich, Michael"
	<Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy
 Shevchenko <andy@kernel.org>,
        Ramona Gradinariu
	<ramona.bolboaca13@gmail.com>,
        "linux-iio@vger.kernel.org"
	<linux-iio@vger.kernel.org>,
        linux <linux@analog.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 6/7] iio: imu: adis16607: Add FIFO-based buffered capture
Thread-Topic: [PATCH 6/7] iio: imu: adis16607: Add FIFO-based buffered capture
Thread-Index: AQHde04rSQrzjG6aCE6N3vB4bV69EbdEEQ8AgAWdERA=
Date: Wed, 2 Dec 2026 11:53:43 +0000
Message-ID:
 <LV9PR03MB8414EF10692F84AFAB6318DDF74C2@LV9PR03MB8414.namprd03.prod.outlook.com>
References: <20261123-adis-fifo-v1-0-f6ad9e493e19@analog.com>
	<20261123-adis-fifo-v1-6-f6ad9e493e19@analog.com>
 <20261128220010.5d1235fe@jic23-hlaptop>
In-Reply-To: <20261128220010.5d1235fe@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV9PR03MB8414:EE_|SJ0PR03MB6344:EE_
x-ms-office365-filtering-correlation-id: 3a51cad6-6f68-4314-ee5b-08df506aea55
x-ld-processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|6133799003|10063799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 uI5FYmsLro43QUsPdvGjB7FqsyeXMF4VilOvNHlII8YdTD8ZrsFn6Vl++kK1WTtFAbAcbJQNecXcRmz/kK3hF9btFVuTjciBmPA0QLm/C+kQKc8sEsDUKtthHZxmFKmZZUheCb7OQKwHdfC5lA96b8/kIn+K6dNEDL+CgpKbw+gxx8DEAxzQXbZWHPjAYe34YxhyV3o3tSGNlO8bYYCgCW7EMatQd37zBoFNp+ptPlAZKF2TVNnUVhqY0q+NHEoBR9+9rfXPkpBdPotZcIYBRQOXc+K8ThWXTCL43fTOD3iY0myqEi+le08IiTioQVyuBl/uyIWb0Gl+Wgbj584SkNLYpdY+dNso0MlhNLv2WTvAMQcMZV19i3HB6pq0myuD743USOD8fGpL30IsZrwCeEQQTVKojLHjZa1cEyGB6SG6h5/dMPA2Rzde+OHY2kMiuuHGehYT41Y3KbdkQoJLZmS4K8z+YTnD3rqtoUSCu3ocqix4ScqYnOu+a/ocVnRw+yVdrrt50sLQB8ZVM6FZ8L7qUIRJtv5DJpLF2/JsbsfN11nXbW5QypGnmKqiQJzsEX5rzcp9rcMfBAVmTR3LaHnjhbb9nr9Ww13drtGonyEKscFLz+op8qN6xf2se380mPByxnjecRGZwwPPeQWzf91Pxe4UPmvq+xWET1oM7Z74iPw4FXKvb+u1svus2JqL5tYZoR15qbDR6L6f9C9Io8VtxrGhAbOam6Be5bItjOI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV9PR03MB8414.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(10063799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?jqjRm25VxNMKpEWXEat9y+u4g8iSf78B5p3pzeVVTr3+kpdXSLCzfslZHxT7?=
 =?us-ascii?Q?YAqvGouCO7pgdlJ6BMLLKNwKzFjIIdmCWQr9DtoS5JEf58b7pEJZead1fs3V?=
 =?us-ascii?Q?Ugs03yyLBkof8DekLu++HmOEVizQoGRe+xfSkMpqBDBktRVtmJFfaq1TVOu6?=
 =?us-ascii?Q?y4+zdEFEmBdIMie/qtSz7xXnmgSSPr2h65TErQccnQc3krkPmwrGv/1C49Oa?=
 =?us-ascii?Q?qQLWy5y1DmvfF0uH9UTjBpLq6VBIbyQtJjtjiImNp6tBn6Ojl/G6tiS/U10F?=
 =?us-ascii?Q?RnTurvlHvqVKl9P7YIIftTE6pGAHtUcybJIS8WT8yTu7V90m1yfqjHIkZVMc?=
 =?us-ascii?Q?AOhO2YMZqwrsduKoWEPnUHiJzDNfI1KxDjcW7RfF2zwcXIEF5UecG1Nu30G7?=
 =?us-ascii?Q?+IYmAKLa7umCE/tgKE1QqSdT88TggpvBFriX1I9c15kTG+WJWTt6knQwGIWp?=
 =?us-ascii?Q?L6AQVrII1tflHVAH2OaQdax9OGDc1EiKbf+EcjtwbdMK2rM+h5IKiyATJETv?=
 =?us-ascii?Q?xtJaSqa+3i8dnofI6Vx1zy4bTrlG1lC03pgeMrAfbg2PHiUkloHpaalZBUtj?=
 =?us-ascii?Q?FyAelWdN0770PpXpTTRGK6SwjNMRfsG5V7LUbBbvuql0jvsb07amNqqWzGK4?=
 =?us-ascii?Q?cq3LeLI/fdnZkaS3xc4HjTtunBa2Q0nWAw6Ng7NqnUL05Mn1jF6TVxFMMMtw?=
 =?us-ascii?Q?wbmvvQt9hmHfMZqk5e4xJv0MhvqkOErhwqvKe0o31adbqqJNbv50Fcic4kZ0?=
 =?us-ascii?Q?GE3RVoiciAHuycIBmkGa7W5AmuoTHOy4Nn9Yd1V9FqTX0S3tBSeSYeL7+GHK?=
 =?us-ascii?Q?zN6PdPZygAC3y4xcku21LtlCk36/vSLn72aH6+w+/j179Mudpi/50uRgsFYE?=
 =?us-ascii?Q?Q1D62bs0iSAX1a1Pd+oRTQEAcQv5oLj0Xb0wDcLDHo+YBXJUF3u05mqO4xWc?=
 =?us-ascii?Q?Qds2NkFhgo6HrJb+1qzcJkBqwKHWAEyhghZfUdLzfzcYQURLyolZ/2TyWEcv?=
 =?us-ascii?Q?6TOY24+yx9Nt39N+cpS0w7R0AA+AP0r0bn7o3XxkAdl2YCS9cx3vB7pdZ0dM?=
 =?us-ascii?Q?WIRARjotV6Xpi6aENXKbygskCcjerQ1t6XA3rHFT7V7idiKxWaN4ZBa+PgoO?=
 =?us-ascii?Q?8ll/gyFAHCbOpqPzLFk/hrVzYJN5tn48pqTYU5fAppC6c/ZrJkIxoUOFpVOi?=
 =?us-ascii?Q?X9BWrt28NRDsrlZYEyiqCsGUdL7DcAlrWjP5VlkrskZmhO0oF6QG7Z44sLK9?=
 =?us-ascii?Q?4NdzGWhsi3EOOJtkt+d4bnGt3ZyYUh1jU3NuRrYUW2PIGG8ZuaLylfP/9Jpv?=
 =?us-ascii?Q?yhwo9Agl1WZhja1fVHknqEnrpTCPLeSS02XyY5ZIHE6wGq0ldCeAduQCDDD2?=
 =?us-ascii?Q?1XA5gc1j+Ea9geyCTPF/+rpqSfyZyJkX4cwGC7RMGYeJhIL4LFw+ptj71txB?=
 =?us-ascii?Q?WXqqEYVpFKpIRBOyGFuqabZoMF2IVZk8UC/qe34fA+ufukND+HlXfMZUlmfn?=
 =?us-ascii?Q?00Ghukx+mQ1LVnHaj1qdFkKUgFBymvT4CSVQDGjb9UuhLq2eJXdpXtyQVcTu?=
 =?us-ascii?Q?fAsymifgkVNavS9PU7KX9YflN+5NegW2MNYvP/1ZOpyxOQgyZjoGKGDdM+Mp?=
 =?us-ascii?Q?nzBJfAMoBJOQweQngig2mQ6MoiEwn9HGOGIjMbeCZJNGkurwxYSuMlCxaKrm?=
 =?us-ascii?Q?NX9GN/eLN0EZi6z4PmtAAfwRf5R61D26MO6VsQp8qLsdWp3L?=
Content-Type: text/plain; charset="us-ascii"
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
	UZPgzUj6nK98v5Lp3A1v5wrF6tKN0t2WhG6AacghefwoVk5A3vnN4CkbnREnbHTcyHZN63Aaq463d1DyAQLgOI43Y+6B5MQdGuYlU9bVAP/wI4AVMv+UUdBfbC3XcGOeulH/aoy5VHjOwEr86XFfQd7jhrSDy6EupNudjOoZpV5lZaivUXRFpSMY8LQj8oyAJulqYfsBhgzFuzrAMzyn3AwS/D+svrfYTX4LYh7oEjLaaDPIoAJa0H5yOiWdsu+psan8JKi6ofI/ydwn6Ml65jJza44Yx2cO9GlUxpXXiIU1vtRHJEVh/0up+S+qCeH0KCKeyIXzcFB/oCLL8lugZA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV9PR03MB8414.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a51cad6-6f68-4314-ee5b-08df506aea55
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:53:43.7987
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oAqYaj3H0ncJEl7cCcyZHG8pcj383BpDPpZW8DMewRZ8vOiaV+XY3UQmn2ugZkJ7eUB5T2ya/C2addf4uu+YuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6344
X-Proofpoint-ORIG-GUID: X39w5GwTIR2FBYyQ5uxT-JXS5CDNdm64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX4QYjL3XMC8+O
 rMOLiUTucOOqkHdjWk+d7lL3FdqyzgYmafQs8mlmDr3hwJcsYHwcC3uKjnGAQmKOT6tmBoxY2/O
 /eT4xfXXGNdXBF/X4p76P3xwWneYg4f4Vg92dBqB7pXTvZSDP1XFl2cQg1lvBsjd3Ejmfp9C4pt
 tldPoyN4rz9idhz45dB/WH6aEWq+BfLOvANsmwqlVKZegtyzBoAQwAEmIYq0DfTlneR/mCkauPb
 mJlzMEFzGSNePHWs7GWRPFd1Lx4w1VA/HDm2PitUqprqJGK+PEsVgXtvhL1LOGhyzoZGFFncYQA
 8MnDp7ey5MU5xBNCQeI/D7v8cprBPMrE/DlShaC7GqVZGQob0/937/i1Ba28H14zH3xGrrUv/5b
 uHTgMRSKFjvKd9JgHbxVYeIJqMEd7KLJmn8lpMqZeT2HnSuhAKPcM8FQYxRHKfoedKwIvSqqd6Z
 f5ZmrWr6xcESt/2p6Hg==
X-Authority-Analysis: v=2.4 cv=fpJJ914f c=1 sm=1 tr=0 ts=6b1006cd cx=c_pps
 a=7LdyZ4/2TJtu80KvlWUjDA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=_jAD5XSDOtq9-5Nde2OG:22 a=VwQbUJbxAAAA:8 a=AHbF6i6KzAbr-yE2LPgA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX+r/rRQbO5Gnw
 h4rUrykX0M6wzwEHdX4lRYM5IJnL0ndrIAzCcAxcxbs3+SOIC7Q0l0xok1IvJ1ZPM1z2ey+pGsr
 ibhScNNbnRrD/iOK2jVFViTc750dgVsDfAGysUaDrGGmIr0jXCpE
X-Proofpoint-GUID: X39w5GwTIR2FBYyQ5uxT-JXS5CDNdm64
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

> -----Original Message-----
> From: Jonathan Cameron <jic23@kernel.org>
> Sent: Sunday, November 29, 2026 12:00 AM

...

> > +	ret =3D __adis_write_reg_16(adis, ADIS16607_REG_USER_FIFO_CFG,
> > +				  threshold & ADIS16607_FIFO_THR_MASK);
> > +	if (ret)
> > +		return ret;
> > +
> > +	/*
> > +	 * The device cannot mask DEV_NOK for us: unrouting it leaves the pin
> > +	 * on its weak pull-up, which reads as asserted. Mask it on the host.
> > +	 */
>=20
> Ah. This is the comment we need for the earlier patches.  Is that general=
ly
> true for all the kfifo supported devices, or should we be using some sort
> of flag to let the adis helper know if this is required?

It is the same for all of them so far. The adis16475 FIFO variants and this
driver set unmasked_drdy, which adislib uses for parts whose pin cannot
be masked in the device.=20
The interrupts are level triggered, so nothing is lost while masked on the =
host.

The helper relied on this without saying so. In v2 its function comment wil=
l
state that it is for such parts, and the commit messages of patches 2 and 4
will give the reason.
I did not add a device-side path, as there is no FIFO part that can mask in
the device to test it on.

Would you also like the helper to refuse to set up when unmasked_drdy
is not set? I left it out to avoid code that cannot run today, but it is a
three-line check.

>=20
> > +	enable_irq(adis->spi->irq);
> > +
> > +	return 0;
> > +}
>=20
> >
> >  /*
> > @@ -814,6 +1158,7 @@ static const struct adis_data adis16607_data =3D {
> >  	.diag_stat_size =3D 2,
> >  	.prod_id_reg =3D ADIS16607_REG_DEV_ID,
> >  	.prod_id =3D 0x6000,
> > +	.has_fifo =3D true,
> >  	.unmasked_drdy =3D true,
> >  	.init =3D adis16607_init,
> >  	.self_test =3D adis16607_self_test,
> > @@ -972,7 +1317,19 @@ static int adis16607_probe(struct spi_device
> *spi)
> >  	indio_dev->info =3D &adis16607_info;
> >  	indio_dev->modes =3D INDIO_DIRECT_MODE;
> >
> > +	if (!spi->irq)
> > +		return dev_err_probe(dev, -EINVAL, "interrupt is required\n");
>=20
> The driver is upstream without that requirement. We should not add it now=
 as
> I assume it works to some degree without it?  Just modify the reported
> channels
> etc to have it support current functionality if no irq.  That probably me=
ans
> multiple iio_info, possibly channels etc.

You are right, I did not think about boards that do not wire the interrupt.
In v2 the interrupt will be optional: without one no buffer is set up and t=
he
driver behaves as it does now.

>=20
>=20
> > +
> > +	/* The core's default; the device watermark follows buffer/watermark
> */
> > +	st->fifo_watermark =3D 1;
> > +
> >  	st->adis.ops =3D &adis16607_ops;
> > +	/*
> > +	 * DEV_NOK is the OR of the DIAG_STAT flags and stays high until
> > +	 * DIAG_STAT is read. Use a level interrupt so a flag raised while it
> > +	 * is already high is not lost.
> > +	 */
> > +	st->adis.irq_flag =3D IRQF_TRIGGER_HIGH;
> For a modern driver explain why we don't get this from the firmware.
>=20

No good reason, other than DEV_NOK being active high.
In v2 I will take the type from the interrupt specifier in firmware, fallin=
g
back to level high if there is none.

