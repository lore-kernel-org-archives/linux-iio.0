Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606806;
	b=wf8ERcAtCprA3byDt9a9XhBfRZOHpxzD7NiLkeYE+7P2pXKsfPvEqy4Uo+ceGZU52idB
	 kgm/afQx1t9WqixVpbpa0f80FfCsUxJPuJ8Ds14s7HD0LbXqk/l1BOwnFH2f/rCOHCVu2
	 TPvqkFT31vLFiO4jXH7o6tu/qKx5azhCusqll/ZCdckOeF6bnZdVWVYwJgy432dUw/6nB
	 Iq1I5NrCHvJWt6hJ+xA2CVPqaHpoEXXk3FL14Eyi3au7/6qu6iC7DpJDgv1fBxBWHKP0d
	 Gzz0BiVVuLPHth12Y1feeAJAwomNvQMWw0Mol5jz0K9jTbenPZCb+hQwVGynccuzNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606806;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ecy4E+MKaV2bAJTgR6DJYLLppwG34nQyqhXQHXCFmwc=;
	b=qAdWnOAvNH9MylEiNIvaginGiKUqux7rPygsNbqXiLy4fGbnrV5GHbpaWWPFVNO3gyAP
	 igvIJTPdAU4OrekSB5AQw2s9TCqHU/iEzKkdoKLyS8bNSv8zaBI0G1YCHpdqlVUP7IOBO
	 477R8m+sWc0V4e4R70CfQxK8v4mE1kmw+pKyfB47LUzVK1O03JIr5HcJjCEUldO0vq0n3
	 f8ja0MfPCIxgZSFWggtl8XSjqpybkChrjProi/BsK4TCOHo0e+5d0r27/wLdrMtY4H+tN
	 gKhv1ToFHtVpExQWqGNZrmPfDrQ7+hTEQ87rxol6nFCoSUZxY6BDzdzBgg7HZEhRH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ejRwzto2;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Yxk1P88v;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1FB606A33C;
	Fri, 18 Dec 2026 15:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1FB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ejRwzto2;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Yxk1P88v
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfEV21374950;
	Fri, 18 Dec 2026 10:13:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ecy4E+MKaV2bAJTgR6DJYLLppwG34nQyqhXQHXCFmwc=; b=ejRwzto
	2FonskfkDahYmA1Atf3+l/Tm31YYzCSEbpanMYterZcktTkxwD5O4/19xM01qR3x
	SGHhVttT7h47fg4xb7yJUzcj8WnAeE0X9Rujt46SNWsaWAJKqSthIM/jUYPJjPcN
	vMnF1wUf3JZcaq131RuIRKA6RnVn4vcdFHbkO9sZC1EBV8tTmHLmcIp8vtN3jCtC
	0RSGRAbAYl8dXhg4RWTGUVP2oaGFkdCPOUkAuQdGzmE5ofexBke+t97hPluY9HsF
	oDoIWJHn1jXvS3LyvdnQAlkomaQTPPoLUlfk+coB+tkXSV/rcVnRSJjLz2maBlFB
	2eSt+kNrTcxZGNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ecy4E
	+MKaV2bAJTgR6DJYLLppwG34nQyqhXQHXCFmwc=; b=Yxk1P88v/8IERfqnXquXf
	LTAkuKM4iGwxsh+2pJB4o0marjMqz+dHA9UJbXSsquLFY9wy/odftvHqh7tvtDDe
	ZT14hzkjrcI3TcMuQ1ftfNWHf/iO9F78OAN091mJlIztE1Qqyf/I21QrgoPo3+yS
	IIleepnQUJqEN2YuEfomTYV+7DbVk4JHu6I1GYpisey7DIrEmg/NWJ/WywU6CIxM
	QijYuENDzoPyTxU59BgNdKpyrmaKIRg86vPFxlH9oh+2kC5A/b3nOt45BhnwdV4N
	e/295n9IjJqostAoRACUXQpzxgsvlX7FL4DWYac8JATzA0yTpBzH9MXxBip9wvxi
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jmetcyme4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:13:17 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFDDI8032817
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:13:13 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:13:13 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:13:13 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFCxil011129;
	Fri, 18 Dec 2026 10:13:01 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Fri, 18 Dec 2026 16:10:30 +0100
Subject: [PATCH v3 10/21] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS
 range on AD4190-4 and AD4195-4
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
Message-ID: <20261218-ad419x-release-v3-10-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
In-Reply-To: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=6224;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=tpugGHx3H45obLbTUEuXJ8BCS8Obo8TKtvvqV71O1mM=;
 b=AGAzmVLWhCOHkIcqT/hevjynArdfi7i8M0UrxbqACNZeLbfdULc/XAlNHDsJjhRygxyvKBVaX
 UTMnt1t30R5BaJM/8eq59NoRDvVDnsB69MaiHrOuaaKuW0t3aU06TpU
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX31MTC6wAnp5S
 zwS5CMhfuFj/ZqXmGNVRHU6XBAv5NieTyn7uS0abwKPu1RneU1B5eVJ1pFBIEp94cF7eDYve2bg
 bRlZX7dztZwdulK7gb9xecl7CuxNnxkyQAUmdWQ7hBHY4cmiJfCK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX/n//V+AoIDqP
 8DydHAsUEFuRWJnOkCQxQZHFmx0oM4YBt6CgONHt/m5QIPVEISRxSq9Vcfh5c/BFhaVOEH5cqee
 clD0ENtyqwYM8BhlE5VjVSgDGJMDqBFfoXjMOFvl/80qc9llM42Rz8vaa8xJZg8LW4VDHkk8L+z
 26w3exivmmAEOBvJ2UrkxlzBw24GuPRgNhtM/20irTyd0bS8UbroQljfFa0fV8mlJehvrQFdnrF
 744yvDCuN/wPDTC2GgIoKbipWirS4b/za+uD0v1N+1fJMhVlpwf5lMjvMoO/MzdRTyJ5FFS9ZPS
 LFDcYDOJnD7z6bU+6/JSIPHPI/++EGs1BxdXh3xTwU0OOYS1KJK0MHfSHxq4HLnK2/hBUOcVGFJ
 fPpwcRRv1TSZtCEWdL0C2A+V/JMDKJxf9ZHIJZE1e7/LxjpWBdIroL55jMokAvVxV2t5qknvQrz
 KTreqBKE7CYNYcQV/pA==
X-Authority-Analysis: v=2.4 cv=JJOuIMKb c=1 sm=1 tr=0 ts=6b254d8d cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=5fs51WP0yaJtnFWnWk8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: E-f60P02hicK5PL1OJhA5kIGJmOnpz6J
X-Proofpoint-GUID: E-f60P02hicK5PL1OJhA5kIGJmOnpz6J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 impostorscore=0
 bulkscore=0 clxscore=1015 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

The sinc5 filter of the AD4170-4 accepts FILTER_FS values 1, 2, 4, and
multiples of 4 up to 256, but on the AD4190-4 and AD4195-4 the lowest
allowed value is 4. The driver has a single table of sinc5 FILTER_FS
values, taken from the AD4170-4, so on the AD4190-4 and AD4195-4 it
builds the two highest sinc5 sample rates out of FILTER_FS 1 and 2,
which those parts reject. Both rates are listed in
sampling_frequency_available and either can be written to
sampling_frequency.

When switching to sinc5, ad4170_set_filter_type() also clamps FILTER_FS
to a hardcoded minimum of 1 (AD4170_SINC5_MIN_FS). This permits values
below the minimum of 4 on the AD4190-4 and AD4195-4.

Give the AD4190-4 and AD4195-4 a sinc5 FILTER_FS table starting at 4.
Use the device's table for sample rate selection and reporting, and use
its first entry as the lower bound when switching to sinc5.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index ffeef7df8d86..7a8009da2b99 100644
--- a/drivers/iio/adc/ad4170-4.c
+++ b/drivers/iio/adc/ad4170-4.c
@@ -207,7 +207,6 @@
 /* Digital filter properties */
 #define AD4170_SINC3_MIN_FS				4
 #define AD4170_SINC3_MAX_FS				65532
-#define AD4170_SINC5_MIN_FS				1
 #define AD4170_SINC5_MAX_FS				256
 
 #define AD4170_FILTER_FS_REG_DEFAULT			4
@@ -337,6 +336,10 @@ static const unsigned int ad4170_sinc5_filt_fs_tbl[] = {
 	1, 2, 4, 8, 12, 16, 20, 40, 48, 80, 100, 256,
 };
 
+static const unsigned int ad4190_sinc5_filt_fs_tbl[] = {
+	4, 8, 12, 16, 20, 40, 48, 80, 100, 256,
+};
+
 static const unsigned int ad4170_iout_pin_tbl[] = {
 	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(0),
 	AD4170_CURRENT_SRC_I_OUT_PIN_AIN(1),
@@ -374,21 +377,29 @@ static const char * const ad4170_sensor_type[] = {
 
 struct ad4170_chip_info {
 	const char *name;
+	const unsigned int *sinc5_filt_fs_tbl;
+	unsigned int sinc5_filt_fs_tbl_size;
 	unsigned int clock_div;
 };
 
 static const struct ad4170_chip_info ad4170_chip_info = {
 	.name = "ad4170-4",
+	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
 	.clock_div = 1,
 };
 
 static const struct ad4170_chip_info ad4190_chip_info = {
 	.name = "ad4190-4",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
 	.clock_div = 2,
 };
 
 static const struct ad4170_chip_info ad4195_chip_info = {
 	.name = "ad4195-4",
+	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
+	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
 	.clock_div = 2,
 };
 
@@ -470,6 +481,7 @@ struct ad4170_state {
 
 static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 {
+	const unsigned int *fs_tbl = st->chip->sinc5_filt_fs_tbl;
 	unsigned int tmp0, tmp1, i;
 
 	/*
@@ -490,10 +502,9 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 		st->sps_tbl[AD4170_SINC3][i][1] = tmp1; /* Fractional part */
 	}
 	/* Sinc5 filter ODR doesn't use all FILTER_FS bits */
-	for (i = 0; i < ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl); i++) {
-		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc5_filt_fs_tbl[i],
-				   &tmp1);
-		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc5_filt_fs_tbl[i]);
+	for (i = 0; i < st->chip->sinc5_filt_fs_tbl_size; i++) {
+		tmp0 = div_u64_rem(st->mclk_hz, 32 * fs_tbl[i], &tmp1);
+		tmp1 = mult_frac(tmp1, MICRO, 32 * fs_tbl[i]);
 		/* Fill sinc5 filter SPS table */
 		st->sps_tbl[AD4170_SINC5][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5][i][1] = tmp1; /* Fractional part */
@@ -890,7 +901,7 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 					 AD4170_SINC3_MAX_FS);
 	else
 		setup->filter_fs = clamp(setup->filter_fs,
-					 AD4170_SINC5_MIN_FS,
+					 st->chip->sinc5_filt_fs_tbl[0],
 					 AD4170_SINC5_MAX_FS);
 
 	setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;
@@ -1274,8 +1285,8 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
 	struct ad4170_state *st = iio_priv(indio_dev);
 	struct ad4170_chan_info *chan_info = &st->chan_infos[chan->address];
 	struct ad4170_setup *setup = &chan_info->setup;
+	unsigned int pga, fs_idx, fs_size;
 	enum ad4170_filter_type f_type;
-	unsigned int pga, fs_idx;
 
 	if (info == IIO_CHAN_INFO_RAW) {
 		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
@@ -1327,9 +1338,10 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
 			*val2 = st->sps_tbl[f_type][fs_idx][1];
 			return IIO_VAL_INT_PLUS_MICRO;
 		case AD4170_SINC5:
+			fs_size = st->chip->sinc5_filt_fs_tbl_size;
 			fs_idx = find_closest(setup->filter_fs,
-					      ad4170_sinc5_filt_fs_tbl,
-					      ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl));
+					      st->chip->sinc5_filt_fs_tbl,
+					      fs_size);
 			*val = st->sps_tbl[f_type][fs_idx][0];
 			*val2 = st->sps_tbl[f_type][fs_idx][1];
 			return IIO_VAL_INT_PLUS_MICRO;
@@ -1442,7 +1454,7 @@ static int ad4170_read_avail(struct iio_dev *indio_dev,
 		case AD4170_SINC5:
 			/* Read sps_tbl here to ensure in bounds array access */
 			*vals = (int *)st->sps_tbl[f_type];
-			*length = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl) * 2;
+			*length = st->chip->sinc5_filt_fs_tbl_size * 2;
 			return IIO_AVAIL_LIST;
 		default:
 			return -EINVAL;
@@ -1490,7 +1502,7 @@ static int ad4170_set_channel_freq(struct ad4170_state *st,
 		filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc3_filt_fs_tbl);
 		break;
 	case AD4170_SINC5:
-		filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl);
+		filt_fs_tbl_size = st->chip->sinc5_filt_fs_tbl_size;
 		break;
 	}
 
@@ -1504,7 +1516,7 @@ static int ad4170_set_channel_freq(struct ad4170_state *st,
 
 	guard(mutex)(&st->lock);
 	if (f_type == AD4170_SINC5)
-		setup->filter_fs = ad4170_sinc5_filt_fs_tbl[i];
+		setup->filter_fs = st->chip->sinc5_filt_fs_tbl[i];
 	else
 		setup->filter_fs = ad4170_sinc3_filt_fs_tbl[i];
 

-- 
2.43.0

