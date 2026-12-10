Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918116;
	b=n2EpKWOT43J/vwWQU8jMEth/iFzxLfJLv1itpHoBs29KUMZBc2X6ouUi7s+AsnLZXxmp
	 Jhg6UgamNfHYK3AIbn5hPXL+JeZfhwfjBt1uSqcI6N1PRfSzfOhB3jwpRyGoddVZ7EqHf
	 b864sdUdyweWuVbH2djqu7o1GaswhkpPyfazDe6Q5nLg93IwW4Je5yqzUtbeRZtHHQOGN
	 7pGbLfbOjSR8ONzGJxZp6NsDan3sIwO3qCICnZo8O7MjTy+OV5Vp6Y1Mz8nlSUHdUX+h5
	 kq/wIEyW6sCX6KI54kXpZOPyCq6sx+HVonQxibwPoKsolxV7k7wYZC6utlWt844/jXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918116;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CgekkHGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=;
	b=1c/QrsirZvmfJULCFiJ9BkYcemvEM8773qhUZTI3tWs56aoYPnhvvmmGKsZFwlE/m2B8
	 D2pPbKZLTxLUECOrKqUrM8XxyzZk7A5ZMhOspjPYl+lUg3fiC60V+MV66FzJzcrKfcRJY
	 TwYzn347H6HQmIMWUquimIH/xMLzgwqdxPFCvQhlacan4lWQVf/l9Xw5NplhhNMv3ofJn
	 g22IJxbs5KgiojhweJw2OFkp85CJQcLsoWJdrHYsVnezTyqL2PIJS6q4BvkmYP3mH8Rjw
	 xzJpg3mKRezOsVvCj6xS/e+fdeh/1v/LsWOqr8m5rnDOq8WNZCxI0QGfMrpmsDg1wTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EBtQnUgS;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DmjV8io+;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1BB606A31A;
	Thu, 10 Dec 2026 15:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=EBtQnUgS;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DmjV8io+
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACMt2p720397;
	Thu, 10 Dec 2026 10:55:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=CgekkHGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=; b=EBtQnUg
	Sex45RaQV+XabtCCgM0sbSZSDu/GSo/I4JgQ3rVFJ899iZ5avtS/g2fmXJEKvVqT
	5QsRf1HmorSuOCXrCRtv32uHEMzpqWBNL4NNXMb3i4pmib/3+UI8CwQIMEqr1jX1
	mdash9M8nXZpRi7EPycz5lI98fn6cG9v3/cnOXfzKkvPy+VoPt0uNC2Scsr+L3Lt
	n6vXlpQjxX0HWHNngr8adYR6J/TDCs0aIcJzNl0/kQ9O4GGtAgNdribjCy6ZwviZ
	fTqQKshEDUKp5Pw5Q750HHmJ2PjNPQt6Tcf3mNDRQmSa/emGWyoNR0D73JCSaEC5
	x1T7+51q42RIbiw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Cgekk
	HGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=; b=DmjV8io+eeRvM2bqzpC5c
	peDFfm4egIQwUggO1j6pY2xGAzvZU9FhA4U+MZFhQhPKXWRA4gC7d9/fA+LONJX1
	y8o4ehdVHAT3Og7+X/+Rh6moqQjMU3DMWJu7lwPWBWIIH3AbBvSeiB0FzMR41O7V
	lsyusKPDqtSyeEcc4so9SQ4C+IPC7wKq7c7QPrLrKkCb0a51Lpv+iOe0glmFTXG2
	cTwSRoMx92Bo5eEvC2o8K6/sA0vkzbNDo/kspuzlJsFCRAhWYSgrD7Z2Zv5Y9WWr
	SjjqMw/rMeIC0P1LVN7LFypwyAZ/3JN3MzriobhAyskW50/NGLBYxYL5cH5oKJlw
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hje3f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:55:10 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFt9TH044254
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:55:09 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:55:08 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:55:08 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFstkv014033;
	Thu, 10 Dec 2026 10:54:57 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:21 +0100
Subject: [PATCH v2 09/18] iio: adc: ad4170-4: Fix lock order inversion with
 IIO direct mode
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
Message-ID: <20261210-ad419x-release-v2-9-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria
 Cusco <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=3933;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=ZVTNikKkx0PuujNcoOpf9Dn6iCtXAPd+vZ2p8qvaACA=;
 b=qor0lz0UmSrkJpR6ncIYSoF4cZhnZiqQgpP5dRczsd1VyMiTOcDOzhqEuxKuz2goIkkqSwJmM
 nbgsYr2Wx58CVcR5TOGguGmQqiNXQP61ejRt0HjTkw4OkgcuauLfYc7
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: mPYLS7on-zhrVM-6SYwzjXiikqny_Mhs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXzb/Idzla9JOs
 j7jAgTN3a5jTCkg7rebWt/JhrqeGPiGo4cwFc+5fr8MfgECHaO1P0eXPJA20MOZOu8AHkTG1CkK
 J1YVf9V6cILAEK4hCIm053GXghHwS/EcLRWBb9DhfHwpRprDmXPMTSON7E+rbYrAsWUpihtB0Tz
 AiefwcBr0zo/jcXMurRTh0Ik58QebeXNztn4Ik4YUUJMxPhJjAUTxuFpQgybBZ+hqYWJ8Kx+Sbk
 WxmHC6cXHCoKE4M2ORiOXbn8TfcWM7Bscjkprz9EQbej8yyHxhmPCNv/dOJH/kvtD3Im7BbERMG
 YHR7wf05l0kjcHPjZKw4gXgxEQ1uHcbfuRBHPc2FxKlHVVvTyOOS+bTEwMUapLz/HvCGyTrxj0W
 oalDsXVZmSwi0G9wo8RH3cHT8WJtDg2ymvFsGtlN+TR5tQgI/sBsQp3lksDYPi6PFu23rRv1D48
 zyptDC/4ikiXIwxJaHQ==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb5e cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=NBtDui7FGXSQu89Ez1IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXxo347IbwXnPD
 r2GZdvA3RorqlSL954NT8bz/qfCiWkLf0f7U8+/nzc47iMsZPjgCMJAC7jRTiIujXT1tFMWUc7J
 4RrVRcw9W2SSCR45lvmLSg2Ffh2vAYIk92DHX7JrkyipBJ2ySnqJ
X-Proofpoint-ORIG-GUID: mPYLS7on-zhrVM-6SYwzjXiikqny_Mhs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

ad4170_read_raw() and ad4170_set_filter_type() take st->lock before
claiming direct mode, while ad4170_write_raw() and the IIO core claim
the mode lock first and then take st->lock. A raw read or filter_type
write racing with a sampling_frequency, calibbias or calibscale write
can deadlock, each holding one of the two locks.

Claim direct mode before taking st->lock in both functions.

Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 56 ++++++++++++++++++++++------------------------
 1 file changed, 27 insertions(+), 29 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 57f6a1c6a063..ffeef7df8d86 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -856,7 +856,6 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 	struct ad4170_chan_info *chan_info = &st->chan_infos[chan->address];
 	struct ad4170_setup *setup = &chan_info->setup;
 	unsigned int filter_type_conf;
-	int ret;
 
 	switch (val) {
 	case AD4170_SINC5_AVG:
@@ -872,6 +871,11 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 		return -EINVAL;
 	}
 
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
+	guard(mutex)(&st->lock);
 	/*
 	 * The filters provide the same ODR for a given filter_fs value but
 	 * there are different minimum and maximum filter_fs limits for each
@@ -880,28 +884,20 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 	 * filter_fs value affects the ODR (sampling_frequency), changing the
 	 * filter may lead to a change in the sampling frequency.
 	 */
-	scoped_guard(mutex, &st->lock) {
-		if (!iio_device_claim_direct(indio_dev))
-			return -EBUSY;
-
-		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
-			setup->filter_fs = clamp(setup->filter_fs,
-						 AD4170_SINC3_MIN_FS,
-						 AD4170_SINC3_MAX_FS);
-		else
-			setup->filter_fs = clamp(setup->filter_fs,
-						 AD4170_SINC5_MIN_FS,
-						 AD4170_SINC5_MAX_FS);
-
-		setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;
-		setup->filter |= FIELD_PREP(AD4170_FILTER_FILTER_TYPE_MSK,
-					    filter_type_conf);
+	if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
+		setup->filter_fs = clamp(setup->filter_fs,
+					 AD4170_SINC3_MIN_FS,
+					 AD4170_SINC3_MAX_FS);
+	else
+		setup->filter_fs = clamp(setup->filter_fs,
+					 AD4170_SINC5_MIN_FS,
+					 AD4170_SINC5_MAX_FS);
 
-		ret = ad4170_write_channel_setup(st, chan->address, false);
-		iio_device_release_direct(indio_dev);
-	}
+	setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;
+	setup->filter |= FIELD_PREP(AD4170_FILTER_FILTER_TYPE_MSK,
+				    filter_type_conf);
 
-	return ret;
+	return ad4170_write_channel_setup(st, chan->address, false);
 }
 
 static int ad4170_get_filter_type(struct iio_dev *indio_dev,
@@ -1280,17 +1276,19 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
 	struct ad4170_setup *setup = &chan_info->setup;
 	enum ad4170_filter_type f_type;
 	unsigned int pga, fs_idx;
-	int ret;
 
-	guard(mutex)(&st->lock);
-	switch (info) {
-	case IIO_CHAN_INFO_RAW:
-		if (!iio_device_claim_direct(indio_dev))
+	if (info == IIO_CHAN_INFO_RAW) {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
 
-		ret = ad4170_read_sample(indio_dev, chan, val);
-		iio_device_release_direct(indio_dev);
-		return ret;
+		guard(mutex)(&st->lock);
+		return ad4170_read_sample(indio_dev, chan, val);
+	}
+
+	guard(mutex)(&st->lock);
+
+	switch (info) {
 	case IIO_CHAN_INFO_SCALE:
 		pga = FIELD_GET(AD4170_AFE_PGA_GAIN_MSK, setup->afe);
 		switch (chan->type) {

-- 
2.43.0

