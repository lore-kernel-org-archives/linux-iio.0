Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606802;
	b=B5Wioc1YTJkP6NlA9UATsg/4zyF5RZ6Z5+5v9pwHBST5c3AQcvL154KhY2RkwUKk36ie
	 3Us6pJkPT1LzAxEioNzl0bEc1adbU4CrHOUuLWQ0WFiHiUqO9DaOs6NP1V7hSdZuPc3hi
	 weLhakNgzG15UQHn7kYZso6aJH/IUSzEehAMt4A/LX4XjTjm97mdP9dPfB/AEL4CjUKya
	 3iebYavkTT41vL6M0R2BWcwniXZZYdLP1V97EENlOfrvHyawMZ/DUNFIMujPovFP5OpLv
	 ENEpyVfKsxc9l7yLavv/nYLnJrwR8cbB2xvcLHxdX6EfpZPv93Rk3Nf0P07uoeMUXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606802;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CgekkHGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=;
	b=pbuOT0gBedG7v1m+uhL1MWK76ZtgvsMC6sJC4Ra3zAaVWV5YgqKEX80avueKcDeXVRO8
	 EjhJtHxKyDyuwFnwa/OWxPQ1QGbYmRoy/wYGV3pUZKI5mhHv9MwpZKKZ+zI8YFFi3F1g7
	 TTPRLdj3bNfw9jLfJCuINIvJCRKhrz3Hlfsy6mgI4qqSfjtk+P/8werBui8MWby0L3tYf
	 CWo7c/f5kLf7u3pTq5HnvhbhLHxmVqBNQmkgOjyBMF3ZctbVXIs4bJPH1g9F4TQbHx/TM
	 494S47IA8Ex+tZSWx9G9S1oWB2SI3GLhjTAyDb5qwhOanAKCm4JNnlpiuDnQ7VPFFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dtYxF3lc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=G5kWgVxm;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2401760A5BCD;
	Fri, 18 Dec 2026 15:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2401760A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=dtYxF3lc;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=G5kWgVxm
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfcGQ3322544;
	Fri, 18 Dec 2026 10:13:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=CgekkHGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=; b=dtYxF3l
	cUPZzd2bXppcyN0TApOqYPX8+fMFI/kXo2YignsORvQrbIMq+Rw5UISOysLYzAcd
	sqhAnH5F9qz/v8sIGFF6BvKeWiH4hGyRiefXqsRF7rr0FGMVVdsl0i8PHCXXEfy3
	urVjmKajXmae8FPCISQvJNFsaz1iLcSiXJrq3SJm75fV4PYUxM+zDAq28FQnfXYc
	QrHZXbGQ2pS2GVhaxi+ep+g3OL3j80NNbCpH6PGZb+9B/AtTGfIcG2x6PwnwqjFl
	vaF5OqyTbZ/CjeET+PR7Jk4RudXNgrRs2mHbN0+zW2By/2bx69WXAVrJFxR4LdCN
	NShGqPFnRanzmQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Cgekk
	HGc4xVNRO/lGnKaEx2XrFy4E4xt+dmwAb46DpM=; b=G5kWgVxmkqkSrc1oIV29O
	wQChu9LbdYjbs7JXItKxvavQA4C+rMG99Bc9BMry9Fr/kvy3n7St6YMskiO2Ki4q
	Umnvgp3gWFr1huKiqdPwR3xtffZILdDM0VfrW60kCnsO5m4Za+AySCYXSjAXvrCb
	lOLfnBp/zv/P3n/n87+wkHnXjX2F+6wHiFScvQUx3a+MCWps4WKdvLBttxcDOn39
	RYiCgM+daP3cYyY/wgrQkIkfnKGp54z/wN6dkNYUaGr0J1NTpbBHZr2IUk4LLc8B
	TKmdZkPFw9I8qC1v9p3osQzWwO1XgJL4N+eEoRT0yrkgY3b9jBpe2uLumxHhMBZu
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2gd9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:12:59 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFCwdW032801
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:12:58 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:58 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:12:58 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:12:58 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFCiQM011121;
	Fri, 18 Dec 2026 10:12:46 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:29 +0100
Subject: [PATCH v3 09/21] iio: adc: ad4170-4: Fix lock order inversion with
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
Message-ID: <20261218-ad419x-release-v3-9-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=3933;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=ZVTNikKkx0PuujNcoOpf9Dn6iCtXAPd+vZ2p8qvaACA=;
 b=Z3/xyYKiswJRZ6MsYU4ktfuNW/lh5Ua5QccOS0FSXvGYh+1Ci1mMKaLGxwXW2dwvfijqr7afI
 DXfagRPPZT3CAqsnHMoZqmtQCx+YJLKKEjp5ZIIDzNSq5DNRk1gAmzm
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfXyNiLay6P40P4
 vxnoegwx4vzOW7plZSbHFgKMmN55kOnK5o4htUi9hSNXylo116aZ/562/iYWbz2bjb+0U1uspIN
 81WiuZqqKBzXZQBP3wF5qwon3lkfr8qj9eJumW3OVzvrDGdXWVrq
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254d7b cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=NBtDui7FGXSQu89Ez1IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: JgB__4J_N67TiGB_d3zWYwqUnyHDbcQo
X-Proofpoint-ORIG-GUID: JgB__4J_N67TiGB_d3zWYwqUnyHDbcQo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX9+ILrm5bgTvx
 0N6tZr4kdVOUyLQEgrvQi0HW7tDUVvkryO30ysNHamvAtPOBH1ODuktWxLLtm5t6kP3XIZhpIhX
 4ecoYKriEr/G0ei/7N9h0LGAXDUmC4/uV9FhjvGnhxCWDjEeGFmwvXNzuepBsEuqeiCQvTdWpVL
 5RnLJW3v1Ay28uTVuj5I3lOlHBgL0KeEPXr2DG1P/OrrHMQFXIRKyh3NuSgU1FQXZaNj8aCTYoN
 p1KRr+3+i0ZSJw0OnRRMIQSVm4Dr2enoKXOGIM8+9mVVXpTl4NbTI0QumScYbZqrSR8zq2mrZyt
 5U437gOxa73zsbJDLTVJrwUFo3kBprx2/s27yM96JerF077vi6pZBPSrFPEbaesZdrZyWCikvO6
 i3OnnfsABojxCYEgkEP0mwbuZOZkojgApW5r8/BZa1byxl2KI0wQRrDmSOLAMxdt79aZPacpAer
 ZVdHRsovNIaQMfvP5Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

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

