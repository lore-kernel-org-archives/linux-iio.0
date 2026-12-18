Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606776;
	b=jqcGU7Cj107VyWZINyStLNEjK95jxzoW+Je+EhPKy3VWQKCNdo4zI6rK2WhwZmbSNzHS
	 dupzD4OKQfnQ2yG8wk7NX09V/6yLZNgiu4XbYpvHIDLh4CXEgzKQeGWyMavEnzQ8mFYOe
	 HSZv1QxO6zcwavBSlui+ShOxYtv1Pzxw1cvjLX3bMmMTdXkFkkP3L3SK5xfPIjO/HYXNq
	 KiLvthfbi4IWdj/a31axFakkt/WvMLXwHYNW1khMo1St82jue+CRSiyZl8c0NaYnLrKUr
	 zfvVZGfeB9Ewgii7l2zHgoK8aqRP+WbZHydYt6G9KBwX9epnWklhZZPQ6U4VrSumR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606776;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=USQRUYNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=;
	b=tFAuGfUMJZU3+3OPBF16bsXYVvKW+mUWqozYGZRNH9+J7aGOhmUek3rWLOLaznAozNKE
	 hO2WupAUkk/OHmcyTevVxc1iXgJfEw2l/JktL78qDuYsuuvJQ2aykGVRDrYcAPun4YDD5
	 L1nJrX+2yHj6vZfCfN3KEn8CJ49570I0c8nx6OSUgXibn9C48/kJd1GTGjsAZ06fMja3e
	 gkMd5AKh3eEs1/nmY6Jn0ZLquyqWFwK8XtqYO4/fvW30R1WYEX4lYlesSb7ES74jG016Z
	 qEYGL9q+SvzWko5zckIeM/Q52D7xKC/yNFV2ZqBOZDUlaI0CtFigG+aHpt1r73s2fIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jX+P5b4j;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QFoDUdjf;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E720860A2610;
	Fri, 18 Dec 2026 15:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E720860A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jX+P5b4j;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=QFoDUdjf
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfcGM3322544;
	Fri, 18 Dec 2026 10:12:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=USQRUYNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=; b=jX+P5b4
	jlvG38O2KoC07WgZ+EJA3zFVJ6FCUYKXfOJI0OaFCPaC6a6RRbyEUqaMBNRbvh1Z
	b/AtR4h+C1ycoc3ELJAEbkmxc7Vdd47iURF2tKd1DgZ+RVqBnf7k23vxC2Bxqfxn
	40I72xNW5X9rYIvmP+PGKGR248KgS6GoMjDyJkYEv96Cq3yD3d1WxWHMOUEXhGil
	FWJ/QAuEDEdaJ3ChMLMqjjz76dngwSplm9j0foP6xvk6Ibpn3L8mVEYR2w7MNWm2
	0xkiANm9nRFmvUbdsihClBy0QhCHun0NOKGNcluFv5WcSZy9XmwwQdS1KYxS9SiR
	ePjg+3jiivOR98Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=USQRU
	YNVN8GisVXH+asERITouK48rVumWJs0iUnXykg=; b=QFoDUdjfMBG+AC5BQ+Wuh
	kARFitev+m5xo2WS8A3doVHotbKvTAWSUPr8R5jsNBqbGjyzCGJUTVw1wMiK/sjt
	oPR0H6rzfRXtGHw9gExO4rdByUucPcFvb9foKKJicJZ4Jm2WHre1LzEHqEwP9nv4
	WcS7SUBZC7hOelRge3RKEpJUjXDeiUezz0BHwESKbU3mcxHMznhsUNbe8IUhvmP8
	9pbm2JDDYMt0y5+PT2xbT81VWFaMBNcvHPeNj4ElcbOYyACH96G9y+NRLL+lNdXr
	NellHPjl28LUu4TDfzPa8tIpPZuxyWRzyjTyOUZo8yOXZryCnBxn66O7QkbHetVm
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2gch-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:44 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFChTj032788
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:12:43 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:43 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:43 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:12:43 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFCSul011117;
	Fri, 18 Dec 2026 10:12:31 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:28 +0100
Subject: [PATCH v3 08/21] iio: adc: ad4170-4: Fix filter_fs adjustment on
 filter type change
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-ad419x-release-v3-8-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=1485;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Eq+cz23avuFxT3YoOUM5nLcqcvZhtSUdQmdswBSR/TM=;
 b=IwRKjrgvfOC8N9UEVIUERklWJ7/7ocuFKxpyghvbDimszIyeOfP5rJV3NyMs47RX92hswbx4+
 fVE9UP+SgzRChUD/zgGjXqnVKCLVhr9LhJ4rNBs/d7HjIRfJlp7XmQs
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX31sTIpbSfVeL
 yffwukyKOkMYBhiX2HOZg4Cc+8LI5TmMc72FeqNzx8sLpEY6mOgJGVHVX5QtIgn0c81Z9hMsOqD
 S5gvGdd3F5gEc8De8HQ9fZ0XH2n2TPUZT7edTQVtFg9NU1IUXDcJ
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d6c cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=RXa3oqsAnmAD1AgIQ_oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: j1D30pl-WsAzXWNEy7hLSezBkiCduRoz
X-Proofpoint-ORIG-GUID: j1D30pl-WsAzXWNEy7hLSezBkiCduRoz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXye1VXkCMLMk4
 RqZ/htB14TVIb06PulzWDsEdXdb9EyCkvEaYidsep+dVE2SvHT2Mwjj+q1ljy/7/NmzKUGqD8xH
 fzLwkgKY3C9l3F/d6JkcNMZpbVkrLPXaeY8sKjVOJoSmPE0wG3yvvbP+EiQ1jSe4ntZ5LZk2cyq
 tkjNnZAnVnkv1V1g9WnhIfJob1XZ1XZ3qKgHwSabBXgBaqgi8/tnNWFiP1gxitEQFVegpt+MrUX
 0PbJyrbIJhQqXPg38hCTbRXGyNovshdrauXaG2BnbSM8t8tcvrGAv8p70M/9Og6Xwd8OqbidT2h
 3B4gsPzbGPZ004dwakKt4VQUaB9bCsi1uFi8Au70wuLbsB5bvoyhgomAVGfrQuJ2zoETCWVX7O8
 LW3cPKwTvYp9DVeiJ4Z25ltG0EScq6eLt46jP+g+yGaW72ib7dnxw7SRqlLqGZJJ+qExefNnosk
 S2sGjQrBOZyc5n5UmvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

Each digital filter has its own FILTER_FS range, so filter_fs has to be
brought back into range when the filter type changes.
ad4170_set_filter_type() means to clamp filter_fs but passes val, the
requested filter type, to clamp(). Filter type values are 0 to 2, below
both minimums, so the clamp always returns the minimum and writing
filter_type discards the configured sampling frequency, setting it to
500 kSPS or 125 kSPS on AD4170-4.

Clamp filter_fs, as intended.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index d4a7654bb28b..57f6a1c6a063 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -885,10 +885,12 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 			return -EBUSY;
 
 		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
-			setup->filter_fs = clamp(val, AD4170_SINC3_MIN_FS,
+			setup->filter_fs = clamp(setup->filter_fs,
+						 AD4170_SINC3_MIN_FS,
 						 AD4170_SINC3_MAX_FS);
 		else
-			setup->filter_fs = clamp(val, AD4170_SINC5_MIN_FS,
+			setup->filter_fs = clamp(setup->filter_fs,
+						 AD4170_SINC5_MIN_FS,
 						 AD4170_SINC5_MAX_FS);
 
 		setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;

-- 
2.43.0

