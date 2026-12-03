Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311250;
	b=TgbSvp3EC5bGbZaADC8UvW+Qv55ObZmt9f7I+6ahWasx8hPWUCNfHlWPILKs1bDtdeAh
	 zENjsh02kRfIl07W/eMTcoVw1V3kQY27VI+qk8se28A+aTai8WfukoovCgzVXVf8WelxW
	 tZgcPDSSBQD1Xz9J03OI3wzoOTlDc5V8XJSEenvc8t7B2VEuB1tQGN+Bkl2gT0JBT5AdI
	 01uKB/dSSHP2rwg/nQKV8lZPh1ZSM6Rv8gEKBhTe+hzA+CTzI1eU1e6NOjgtFCCb87z6D
	 lasskAjEVFpCuLDMqM7M0CqKULqj3ecKiU9krwK5MIzPJyRTqmaZj5KgYPRQQ5fSuig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XBPPlRGhtORcJ397m1H1i+hmEhnj9FpO4UYEyBULZN8=;
	b=V6R+V1ENO67wLr2BaeRn/ca9HcD6Ak0wF6FnLkXfMPUFJcbUy5Y0Ux0F+5i7WxnaqOjH
	 tZgfkVA5NF1pCVkJ04qPY5TF0qkMv+YjEoMS4+xzO2AyeN+CrimdugAa1nuOVGoDe37k9
	 WEH+DMN5drqUCGCFEvuPG7gRB53IyYsquZjExWsqy7JTNRlU/PNXQOCAv3phBxH8/QKKd
	 8nJKSZeJR6Za4hFEQ+nbuV3+hXWEt22pweyyCD8448mnlwJMbmrL96mQrTJDFaid4Kwpt
	 qHc/ALCPhWxLsLfQ0nIe2+G1Vf/duZib197fsh9D89TrxHYuHyYUm5XvARdjP34qttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="KhKNqbf/";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=G45GSbSQ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EF360A263D;
	Thu,  3 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EF360A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KhKNqbf/;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=G45GSbSQ
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EuU442236326;
	Thu, 3 Dec 2026 10:20:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=XBPPlRGhtORcJ397m1H1i+hmEhnj9FpO4UYEyBULZN8=; b=KhKNqbf
	/y7nmDgg+mIA6lJpzwOcJWTrkN7nZwDjUxvqQuSu1MGI1XKZHyKmEG2CPhdClcD2
	jdVjqyFhVhP2E0M/W8uzPchBNDumx/dQun2jdUiAsWnaZQqz0Es8WQ6aGa0W+4CG
	QmWK7lKjb1f8AqRNhefrQ1ziN4YcTc63yQkvW15V42I4oO4VWPduuulXmk1MrUyU
	K+licT8y3Wx25UPS5NDFp3z4qPpUMDK/mCnnK98sCmFFyF2pPm7Knd+YFsoQ63ia
	/q9stBJ1cMs1I09x604qG/Y6SzP6z2B6dPhOoGEBM7Pvi+xQsreY0/xcsblO8IKQ
	9tLWrkNoJsM4lrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=XBPPl
	RGhtORcJ397m1H1i+hmEhnj9FpO4UYEyBULZN8=; b=G45GSbSQkL2h4JBgLdFmq
	0tY9aqMGCE79iBPWvxlgkeU3guR2xeCpYCTMAUlPZo3cvptjaLJyxCZjx2EJ02xE
	00yT1oBKQBO32obT6xyc44UUViawfNT+CDCh3QEZ98km+zumyYkRj6EKxGUTpRlu
	sEs/vc2as12+i09dDXhyh40sPJxSfMxLrXqeJ8T5RSFsqsb3F6fXdNqUFwY90ld/
	wrnCutB8N2ufBNYQUF/5Y7/DUOL5EcpxJ+DJAc2+t/FpQSIiQVN1BFhYdOI0Jum2
	x4+7Stz4BqL3UFCbcv+IwBUm3+YDSD6HtOeEvWqajWNJ76hPRUto+DzUWlmSiAFT
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4janpc6dvx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:24 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKNXV057998
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:23 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:23 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:23 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:23 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOs030373;
	Thu, 3 Dec 2026 10:20:17 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:49 +0100
Subject: [PATCH 09/18] iio: adc: ad4170-4: Fix filter_fs adjustment on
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
Message-ID: <20261203-ad419x-release-v1-9-18578ab50524@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=1485;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=VfUaCigLCKQ3TYToEcrFdOOQKPHEHBLI0o90jcUJxis=;
 b=prPDnMcPYpDHHU9sQJKteSsYOyrlOWcu6NCpA5NXEWWLXfz97+8jzTXwBEtLemXElmC8458XT
 +4aZUCntNJaDUklL3CyGfA5cp+ndzFHishPnSjK5FEnIBpIETtfRyl7
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: FOJU2vB_H2NfqPhZ95CUyVnegGe48_oT
X-Proofpoint-ORIG-GUID: FOJU2vB_H2NfqPhZ95CUyVnegGe48_oT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX1/GDMKJfH83R
 IGcb0rrVFG819jZGIEQ0Av+tgQA3oYcl0Y5ZnKBwcBmti0UGKeKV9ETDxI+TIeh9nrRu6AUYiQH
 dqhaIRU3UpNDPadWSQKKjSCw4z0GVLBJRaKNsx3S8uKCwu2W3ol/
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX0aqlL+/Chhxt
 gJthj8tRdF+fBcKqCKXFAvOLlXZuRl/znMphflRcLnf/844M2fIDXbfWaQlQHUXb7VrrcXDBkB2
 ETyf0KmXPUJHg85RP1Sx0J9KgEqnmpIkYig7JSq9k/0OD7EOvEvkY/EF496KUcAwNOgbJWOcRiK
 Kni0ld9/I/mq8co8MV7Xz6C+MkLKcM2T5yda2oNtesDNrx+MkhHu/Y65r6mimcMAYAF21TYEtJt
 lUEyVrbX8V1GO4ceYFgBjObWrzLq1pagQZ7oe4V7j5w8+vMhCavI3wYKl4VZUShG1gat3N9+QeI
 BfZKPLVRh5naCQW9/Q0sieZAMEyiHxyWx/u3ELW77B18MzJc9F8lJgixHAtRhcZJbGaxq16B9s0
 wSj0U6oujNKCA+D8NvLmP+tmmMnh4Ruy6H6uTOWxqP83ex/Ep/E1b1MqJFtRQHrAGGyvQEbt9XD
 mFoKpgNKRvzL9K6+yZg==
X-Authority-Analysis: v=2.4 cv=X9fHu2Te c=1 sm=1 tr=0 ts=6b1188b8 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=RXa3oqsAnmAD1AgIQ_oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 spamscore=0 phishscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
index 0a5d29200ff2..25a47fae9ebb 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -887,10 +887,12 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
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

