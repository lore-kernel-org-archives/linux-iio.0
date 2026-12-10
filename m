Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918155;
	b=z8G2ttmBKBVXGLZlUkHEK9+IlWQYxG1Fyuc4wM0YbGrJZ79x+0H6Cpvqg9FqoG/vwMRq
	 wOqP/QtF3xFbwd/iKIHyfezMX0z+qH/+QWUWUwRqEMhv7Qos5zXGumfeRwr9qLG3FVXU0
	 5ZG14ag9bowqA4Uy/vV00vxu/C6lzEucfrbaV3luLcsYldfB0Qkp7soT9uXovU+4gWkxF
	 q+DNvW/Nv3jyYbsIu4XXl5eU3wJU7l2BVPvVmzXK9p8nHoUJ8TvOP2+EH7X3fV1cOQ2gp
	 b3ASJu1eVi55A8MIX4Qslf8B1gDGPrtwO1mztmlGZvX2tMAdhDis8NV/pNcikr52D/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918155;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RUzGWjph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=;
	b=FhCQEB0xMF9JGs+7DTFxLwK9cphw+0yAs5TS1pvY3viBgvbccC6kQCB++lT8plVZA2Hf
	 a9JvLFgQyo9Po1kj89NZTwVSKBUM2HmtdoN7IYZ57ae7PauXtfR56x9KoYEWay6jqK6jq
	 Mr4oBqh+q6MyZFNr5rK/WbF77IXQ1PiM9F+QUbEWsJW1xOEjxfdUj9v0AtIuuy5hY0guW
	 XkWuAtQ37/t++nAp/RNmxqyvny/EqDoTYDzg55HvF/oeFd/81jOs1GebmvdPtHarF/C8m
	 9CW2ozECCk4roWy0p5GXDkee+pgimKcSUIBAJSZ9bK3c8teSn/oXwU68vkVz9HFBNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UrOBMP9O;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fsIq0DEi;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81022606A695;
	Thu, 10 Dec 2026 15:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81022606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=UrOBMP9O;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=fsIq0DEi
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADKX6Z720393;
	Thu, 10 Dec 2026 10:55:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=RUzGWjph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=; b=UrOBMP9
	OYLtwzBxG939L7yltWDXPZQ6MB9GTfOQSgurJebdF8xJeNZy6Y7ftw9Nke1ltHy0
	09yIZJ4Xjcermq2ZgE6KAhzNuDcRqO0dDcK1DbwNQ4XJ/+ztY7XuiqMDUvEPrkbG
	NOt1l2Z1LbSoFGcZpcWBQ486YK12DQkUiNjCrVFth1mChkhEidiAPghMrH30J4As
	k1z5A2KZJPlExhR3/AMhmZggru25wCkpjWSj6p8xoZPMrdKpP3/QjrM6rDeQU8Sf
	SEpjaKOFC9KLESSX3Cy9SgOjPLOU4XoKxoy+CP1L95KcnSDUgOoMPD2ufx/KkH5G
	COJMkqJqQI4rAqg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=RUzGW
	jph+Y2qpF2ElgM/1C/2Po1XFMn+2t9m389Gr+8=; b=fsIq0DEipK29Vpf9pp2tk
	c5M9HUEX3BeqZsXK1Gd4WIf3gUu6RUeQmehcKJWgiZbbLvnyiBByWNW4HwDecbfv
	QnsUddhjH6NoU34iKLMyIlUvPKjNQX2lgr4iJOKZGXa0bvchMvO9Zr/8iduzKGO+
	+h8cKYt/c5X2E52zR5LR6b0TdlJ4MfUVKfVDcOb4ZGe6lwUmPNoxRL1mOYzFw3nT
	LWSaeFA5uN/q0RXk1TdbB+QpqTOCZU3O4Yhi6A5KI0NjCkmzgofmPQ9KfI79+FVX
	aLn/N5/BCbzoL0pYptrYLZE6AjFuZXPcUcwGYnPrxyEvevtDO5pEid5wRHpDdslE
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje61-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:55:52 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFtpAg044331
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:55:51 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:55:51 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:55:51 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:55:51 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFtc7Z014084;
	Thu, 10 Dec 2026 10:55:40 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:24 +0100
Subject: [PATCH v2 12/18] iio: adc: ad4170-4: Do not drive XTAL2 when using
 the internal clock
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
Message-ID: <20261210-ad419x-release-v2-12-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=1432;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=sOD6aNoZvUUMuHLsOtJKyc/wL51vN0Ih4HH/eEP0qyE=;
 b=29GUnyLQCoC+r+X09Zs4xIiAQkINBXv+0kiSuBEjlV2e1AiplnA7R340WzpD1pSQLL8zSyvS2
 1VXhGlNbydxCjpUvJwO3A2tXTDaCpzFU25aH7DX+vh0pzuwYLnzTLqh
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: QTBzh4nCiSHZbtI2ZFsQ4napfLYRP3L9
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb88 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=u7QjEaPfkj0rgrjpyIwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX/lWeKYBckQpf
 55eGWXwkajKVS0PQCKXYkhixKpKdqMgJ5lkV4pm1q4H+uPJoQeT2i6MvVTGzLzaTFI7o7/eDj8n
 cPPbtikh+8iDkEGXnDiQEBMbKRX4EwDxOpEpJuWpdCJ/xUCXHz6m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX1ByKVFQZkR95
 sj9MKK+h5mmN6eFP3wxLXzcaamBw9uo/azHYuq4qvVQgVR7ezD655U+Pi7rbzFC0FzOmIVthL0M
 nedvPMwm9/3P3dl1Nd/d+6zEgTh5XIRE2s+flMMk5seoj27+/V7Hw/GKVbmDiu3NSzGGJ1zXiI4
 xGWGIoPeNdZLUz30WtakKcWSbgJvSZTQ/Y0sVllFrjVcIn4ayOThc1RTck54/zlj5qacWDv717k
 HLq0YaKkFuHLoFgJvN0zjGAHJnKosnnsMhPbIUnR99FJTLE/u7/A+MtBNyPDBOPyaV4Tt5BFWB2
 v1tp9u5zpRVFcjDB2IvfFAYoz8kJTO4pxNhF8c2ZPf3NrIIucHgviFxrK7FE3EArvFG0QKJlK6Z
 y3hJINEBt9ipApFtVTC4qCA/eag/5w==
X-Proofpoint-ORIG-GUID: QTBzh4nCiSHZbtI2ZFsQ4napfLYRP3L9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100063

When no external clock is supplied through the clocks property,
ad4170_clock_select() selects CLOCKSEL = 01, which is the internal
oscillator with the clock output routed to the XTAL2 pin on AD4170-4, or
to the CLK pin on AD4190-4 and AD4195-4. That drives the pin at IOVDD
logic level even though nothing requested the clock output, and on
AD4170-4 conflicts with boards that populate a crystal across XTAL1 and
XTAL2 so that either clock source can be selected.

Select CLOCKSEL = 00, internal oscillator with no output, and leave
enabling the clock output to the clock provider.

Fixes: 4e5fde667782 ("iio: adc: ad4170-4: Add clock provider support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 7d2b77c904d7..7188850ab462 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2490,7 +2490,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 		/* Use internal clock reference */
 		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
 		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
-					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
+					     AD4170_CLOCK_CTRL_CLOCKSEL_INT);
 
 		if (!device_property_present(&st->spi->dev, "#clock-cells"))
 			return 0;

-- 
2.43.0

