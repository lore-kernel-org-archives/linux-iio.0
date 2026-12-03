Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311254;
	b=jWfLzOXMMTrWlWR0C4bb+QjZrM99YqSIW2TxB+1i+TaVwrWtUpINFuSC/FrDal3UiX2s
	 MS9WfJ9eYfuA7BQmiJPHKRxNdJCpN19BaR74d3YugYo6w/1XEP24jpzJ0QJZgk5Y/lXzK
	 F7VdgEaoNPLPlEdCLv7rogGs2HUKSUzJt9ab1CzAds+ii+RA77ADpldyCygivJYaC7XMV
	 HaCOzTs1/eThB9R6FOcMcqskF18+ma0BX3rsLeNF/6gVNb79Hn2jb0Gutcmc7rfqO5TX5
	 0J/SPBRRtfYqSJ7SY/RoojS8mP41xgv2b4yidA3JK1bxufFhBc5RxRHHzAPZkFXzbyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311254;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/OTOIgCIxizUofDCsXRqwyiOZi+MV3hRIqaVYaQk7ko=;
	b=jWSnvPFYS7KtgcPlOX3HopWLeLHOfEB7IjxKYs5Lgor1TkEadX/bf04XogiOKYC2X69q
	 f6HD1ohPEw8kL4vY+T936Cr5LiUZOhi8/jgL5I189JL8vK/62OfrzqYp99ut2kYmyn3yv
	 z4KcajSx4dR9K8NKgAApGN8W72bcuBLpWaAbJQQxhT9aOLU1RVKk4o5PTvSpnQhC+fBve
	 C+3k+Z9mP0CX5AHzvovheHgMC4eqkTKGYfTlU5f+5xpbhiyg7WKJqPZCXWWktvAGtNfVk
	 nxVwj/uRweQksomLS7PFmpaRIrvyS/Z4e0XEEB5/BZvAm8EC8dRsBaompeHa+/3GHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZozTUkdG;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="lu/VuP5n";
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22405606A699;
	Thu,  3 Dec 2026 15:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22405606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ZozTUkdG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lu/VuP5n
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EuRZq2236151;
	Thu, 3 Dec 2026 10:20:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=/OTOIgCIxizUofDCsXRqwyiOZi+MV3hRIqaVYaQk7ko=; b=ZozTUkd
	GWvSDw9MF5EPHYmPQwOEjAJGRH2NjyTUbCbPWjfyVXi1tOBflRz93ayQWwymtAy3
	XbagEBNcPaDVteMLmuFOxHs6iT1cPTZzRFZNd4IxAFQy2Q6zdx2ElGPKgmAhTPHf
	9+f6rGhM02FH9b6vedd/kUenaSHwFFSphg/O3YYKfqr4tsl7QIVubOkKDL1UwU9E
	iDOhRVOnTYoJLOiE2YE3zrOo21w0cJ9ZbxuxvuxohOQmqVd6P6vhXJ748fZgF17T
	ygE5ELAGfOIlnVK6Qf/OSuxwW+aIRfvy0v748zLV+F9YvjGHXZVWkxGWtH926d5+
	Fb3f8gtQNUB3PxA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=/OTOI
	gCIxizUofDCsXRqwyiOZi+MV3hRIqaVYaQk7ko=; b=lu/VuP5nnE7dlNG5vD2A8
	QdtmvRzKauxptgb1UWfCVgcXHNS0GWaKkcXatejsZ+TQGfWTB/1bQBjnoAu0FfpP
	yZnqp+h7X2VHs/dEez6NUl/6fDVVVQOaYafaRGHBYmVwgm0RVWIQinB75FDQBcAT
	9CQw09v+gZXSmL2C+oZ4RtmqxJRbL4vSRHHpWKB0xL8VQMHcScFnlEV2/5db86U7
	F6ggZrBBpRwThV5ViU+Yxj1oUxa5UzoaS4ez61FVa0dnGBogsp8usKm9UC9qwGeU
	dOCRsAcfMUnL1D82IbthozBu70pXOkUyJatL3D7dlexMuSy4YJlmIwA2FBHa4XG1
	g==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4janpc6dwj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:30 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKTV8058037
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:29 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:28 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:28 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:28 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOv030373;
	Thu, 3 Dec 2026 10:20:24 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:52 +0100
Subject: [PATCH 12/18] iio: adc: ad4170-4: Do not drive XTAL2 when using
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
Message-ID: <20261203-ad419x-release-v1-12-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=1432;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=jGXIGFJEJrKfyiaUcC4kqTk9mnVOYn8i6HNrPAcwiBE=;
 b=vJ9ebIQd0hYnbTyrMYy4ubUTonGlRSxkDsj/W1IOQLLAic2Nex/CaqlbF/ApTVOtRAF3LImm8
 QcSjqfwXl/IAyucN/NuPx4UmN7kaqhwWYW1hmXh/LgxSBuxm0v6K9JA
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: IiBe26qKeH89uKL4RjBR_nz-rMyUQkwE
X-Proofpoint-ORIG-GUID: IiBe26qKeH89uKL4RjBR_nz-rMyUQkwE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX3mosCrczLPVi
 oPqB5oUF1MXjBzK7vqvRbMO3fd6TbArIh2lKPjuZhPEsgjI/IWdvrcitFoUWTDPFgiYVF7fksqY
 FAyB/Z2sXycKl3I6TOZiAHQsOpx6aJM0bYVN3MDs4KHsD3JbJCfr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXyluz/e5FgS3o
 pwMu/MXv/1J76l+yYWbp28fVIZaqV9RKtY2ew/w0lrG1orc5JZpelmHU6C1/v875Jz9Qz3Vh/A6
 II8fCe99L14Uun1mwZJkg2O/WTl1dIyy2yeLbA2J8Ilz0SxBcifA/jSFYhxIAigGkfeNiT952w5
 a5R0ax99HYDSMFtMOa6tj5j4031UZQELZjY6dDM8T2oej+DBnfIFvkqdbH27OxY7BzZeeoU8/n/
 QsWJ7Zs+hIb9p2F2fdbl+0mB3eZVN5gbDrMoWLicJJovl5g3E0S7XXKdOS2vQ0SHlsFL8qQpHv0
 dPLyUpviS9w1yIKc79oboOuroaWeidKTeiic6zw9cSiAaEpjgZxX3hMiop2myFz7r3CihsnWna9
 lGts23jvSazecM8At5RP7Ds3iI5mkRb2Az+mj82jVaY7DdObmUP72rRMSEMqXmarmxVT+ZygqtK
 uOWbE7q1vUY6xdTKWqg==
X-Authority-Analysis: v=2.4 cv=X9fHu2Te c=1 sm=1 tr=0 ts=6b1188be cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=u7QjEaPfkj0rgrjpyIwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 spamscore=0 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
index 1195fcbf176f..5ffc845266a2 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -2502,7 +2502,7 @@ static int ad4170_clock_select(struct iio_dev *indio_dev)
 		/* Use internal clock reference */
 		st->mclk_hz = AD4170_INT_CLOCK_16MHZ / st->chip->clock_div;
 		st->clock_ctrl |= FIELD_PREP(AD4170_CLOCK_CTRL_CLOCKSEL_MSK,
-					     AD4170_CLOCK_CTRL_CLOCKSEL_INT_OUT);
+					     AD4170_CLOCK_CTRL_CLOCKSEL_INT);
 
 		if (!device_property_present(&st->spi->dev, "#clock-cells"))
 			return 0;

-- 
2.43.0

