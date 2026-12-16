Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451993;
	b=EeLjToEoX52fE0fQeMU7XZzLbXJEHz/QxjyAQkBSTmUzhAkAKCB93TQ4OIYvAC+jZP1O
	 ZG/ELLr9xjw4ddGEpHNdhQKdVlVqtmqsCei+iX/WMitJ1jxTOiH2FHo+KLxXHwSb0bYpO
	 kK4T18m8/N5YPuGRMx9OrY8DQzwmd8QfXdfDndz4YjXmbfNB6SgpeKX56NlIcmzkkg3qz
	 38/SMDjIpP5XHTNCqNCKS9iPuEZURz56MkQCF2zeHB5lVdr9P8S10adoOh5xeT6KeNJ0u
	 xakDe5PY28cRm50iLQZCj873luh4nwD+bELSqeujNWaK+coYWeUusu+ce1YpMovPAZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451993;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=//9rqyRci05tEPBBT9i2+QbkIJxHfyp5Fw5F60NFdWQ=;
	b=G7JvRf33a+DlbEk3HYfcQ3KFIrqXoFGZG4EMKGYXM8/wnTfxSkfIh9dRNiBsvPyLLoO9
	 rFhd5VLGI6CsVW0Z17U+xcik1g4E9v+oqtK7Uby97zqZj2zLBFixvs4R43a9G3St2joo+
	 uehn+CEh12YIYunFidqel5ydcU1qsv6McarQ52CheOW6bvBdLw8VJkJrNcxW+LNFmkKdX
	 O6Urymtc6MnuhGjZxX7Cy1IFJU2ZTOBAR2o6D2t0aOwSpJlAUi0ENlAzV5aeBIHQNdhCp
	 Xk5PGkUI83EHS/BZw4J3qQ1rnHZfCnkuhC5xfPvAJgzJcXCYXZP2gpIpuxDNIHPztuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=cusazNjn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.69
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011069.outbound.protection.outlook.com [52.101.65.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0F7606A68D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 20:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0F7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=cusazNjn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jXAbL8NiJxxbd0V6v4JQrmD/fQRtVLPHemMHkFgv4Rpy8d16Unz5KiwVQnyaqsh6tTo92PekdjiTPFrxYWU6epREZyXj/I5yNErulcPsdUTHWOWwmZs9w0NHXq57WWMF8Ck+qYFMuum0OMNT79FBaBXaQt2Dveg5q2rZ6WkuAiQec3e7/8mnhvH22J8W50qPLOBVhN7YWrCRSDlfHgyfpgnmVHmNIRlTQdcGOzViJAYO1S2T6KYX3reQUkFd8QgPUXsKdr8XDni0EzsITZ8xPhKzmd5Wwzoost3+tRTBYowhZTBBkPQk3pB6Ty2qJ/aHrScOuw9+4ClUCtuwtoAtMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=//9rqyRci05tEPBBT9i2+QbkIJxHfyp5Fw5F60NFdWQ=;
 b=m8oHLIqb2CQiYsmN7pyazWP9iaOltCvX3veo6JbexZLxQ+IOnRsAiXRdb9JZJIQ5hYamowD5YeOkq6ecbQmdUwwZqYv2Lcy/g4nqqvA1ol8doEI+wf0hQmj2VKzZzG/wmSiqRh2ZqE1ddwJbka2rrk82meauRLEkLtJgL20X78PocTzj/NrijqzUQJRhC9wRXupRQf2nMF9sX5suhO324GPgTFmokmwEpsgC2QCUDe86l4I4dp5zdjvSV7kWm12dAG3cndwIYHIoslKmtUZOYFgEfjqreoY3+ijlyfy5QdeWvbW6HncW02VLiXgo/8CxF13mGwFB4dE9gjbHCuEsYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=//9rqyRci05tEPBBT9i2+QbkIJxHfyp5Fw5F60NFdWQ=;
 b=cusazNjndZBwpBPzmzSkVgCJqcOlk1SycwsnKSksaOTwGdZ7m+/flbp8pdeHryyxsLPz0/CLtLRdITi/7Hs9NHiZtukUINUtLMJDkyB+LZXITUPmoCo3VKTq4VwFdPuud44kZ2qNi3WLWYmAnrwx4nVun7A9awRIE5fOGO5EVaf+pOghlbAD7lYD/bSmBUVmOLtcb50BDjmg1FcoOagNQ0qkuTRgxFmTLGEbmY/cFq3J7J/rZ9JwYOZI9KgX1B6nffhhWCH8cG5oS/rswHBCCk+JBqZDrGn0v8bKxmwR7X0pyyivzxGMUTZRB5c8OTBLvbMAW9IwqNdySIRC0PxLuQ==
Received: from AS4P190CA0004.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5de::10)
 by DB9PR10MB7931.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:303::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Wed, 16 Dec
 2026 20:13:07 +0000
Received: from ZR1PEPF0000E6B3.eurprd05.prod.outlook.com
 (2603:10a6:20b:5de:cafe::6c) by AS4P190CA0004.outlook.office365.com
 (2603:10a6:20b:5de::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 20:13:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 ZR1PEPF0000E6B3.mail.protection.outlook.com (10.167.241.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 20:13:06 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 21:12:55 +0100
Received: from SI-C-011FT.fritz.box (10.142.91.220) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 21:12:54 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	<linux-iio@vger.kernel.org>
Subject: Re: [PATCH v2] iio: light: apds9960: Use modern guard wrappers for locking
Date: Wed, 16 Dec 2026 21:12:24 +0100
Message-ID: <20261216201224.583289-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
References: <20261216190948.526189-1-Pavel.Ponomariov@de.bosch.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B3:EE_|DB9PR10MB7931:EE_
X-MS-Office365-Filtering-Correlation-Id: 72b41f06-2102-4b35-1bf2-08df5bb0ff87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|56012099006|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NkOCo8k/PmPcITyv+h5o0AN4o848kkQn+ko9EWU1ro6iC2ZHUmAVR7uwstvGTbaqn5iD0WYbM4CTgJ1ANZJnLbwh5UDFUqa6+dKsuDn077nfeEKHYuIZkfvdA363WJkiBmDZIAr77M5o+/g7UTRnevTFhoPnXylQrvH6Tzlt4ZM3TrBUhWjYrE35WKb54vBdqEm00ftmYu/vHRKTlv4Owec8mc1RZmVtbr1+dCr1OGJDz1IxIsXK79Z0wVrkRVKAy5ialoEcLEf6tpVYz8vjfCjOdsdB/ICczMXF+JO9lLE8A4oeCava4PystaiIxyeO0Fp4oaO4jhjeMsl0wGJ6xTAFnBusl6ljMEpjImcLz88+z1hJQJGLP3cwJEcZKDkJxCizn/KoahfIeYd1WOzbA3kKKnUA6SNJ6i/yMNKpWZ69Ots1J8RVSM/aqrLxnOtJW3t9X7N7qxLKQCazMxRURNsGRSoG37C7U2CZnoj02JsXJreyLC0o/nLQvd7FEOxbbCGAVc/eSrmXGPrSJvK5t+0OntgwUYVkGL7O3t8Ow4lD5GhWmM9Z4QkkCr85itZgaQrYvH+Hu4ZURpXzlLYPmTSmyNHtklqdvbK/fOK7t6RjDAEPNYhYLO53shJXbG0u1iCsQBX0guI4tFpyj9eudvNhmnDyRuo5WQ923j42ZX013OUR4svWoSehdH/B5RlFatyh9vQ1v2prVVXxCcIOoQ==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DDwFbCE+eOQnchVClxnUSvS5EmdweikIHp+taG8GSqi8sTb0AZnxgy9HdBCoUQDq8zoZOeYaiItOPJ+kbva/d00KHkabilQBlVe9o77x/+sTF+Th0Ap/d3m5KTjBaHouTl07SVPfUrpHG3DiDD7TY7DuYsNYwi6F6nFSuLQ0eJ1VYt1tQttujyq3pMjSW0W0x/z0ctASHInlH6Ceux6XXdBSJXHUBLDd6uFZIA3cDLWO843qVvtQAEA9PgCMz9nrLhJWFgIYaCHbQCalJEl+HeZ0NkZysOF6Ih9Nk56DMkgtN3u/uARP8j46WonYo0dxVt8XR1H6Oc9x2/fLJUIBr0YCypgHeEFmv0Hfwc2HJK8mYcXPP+bMmnTijN/CStx4saEZwIYuEkZmUf4w0MHOfE33r6CLwmUg0I35VZa/AA1dwrOIuDrBvDnfiwNAOV9I
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:13:06.8562
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72b41f06-2102-4b35-1bf2-08df5bb0ff87
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B3.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7931

Hi Jonathan, David, and Andy,

Apologies, I forgot to include the formal changelog and greeting below the 
cut-off marker in the v2 patch email. 

For your convenience during review, here are the changes implemented in this v2:

  - Swapped out nested scoped_guard structures in apds9960_set_it_time and
    apds9960_set_pxs_gain for flat guard(mutex) and early returns to simplify
    the logic.
  - Adjusted whitespace formatting, added missing blank lines after guard
    initializers, and corrected comment placements.
  - Extended lock modernizations to apds9960_set_calibbias and
    apds9960_read_gesture_fifo.

Best regards,
Pavel

