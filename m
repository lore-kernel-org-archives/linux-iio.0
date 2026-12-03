Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311250;
	b=n+RQckBAXcna2UfiPDwymjBSqhQ9bAVnyd34OEoO3+UcHpyJPe8VXz2rzBQ9O16jQuVf
	 LUEJcJCZm+Q8DjKkfsSyTag0uQJ0+Rrju/IYZfeBxWf20Ti0k1IWG+v58IEKGcgbR88/h
	 iFGiUli0i9vwUXa3QQXTQ+m4Toudq5Ng1sQ57o1ASvi/s9rj3sOqV0lcZBFBBYzwkvazY
	 Fbi8XF3fbtrJbKoaXtX4eRCANy1Q+lIEKRXjh64oEQUzZckQEJuBvzW1P25KL789ZLHiG
	 QLsj8aH0xEKPzU0CdTaSwDEkFc43FyaF+YWdfX2NFXCfeJRwyNNdFf3bjykQbS8Y+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=71RWz3aoFnOd4GXT+JA6O7r+3tODsI6N5NbMFuzKyEk=;
	b=L86+m4JompYsBm/6dvVO9MqCv1snl9eMNFYhWp3n/I9FQR8sFrYhReYC1JYOcOLFy9HW
	 8qysgTqVZ9hAeIq9U1tMd2LvXMRK046EvyzQMcQnc+YUeE8ffPoQMv3/gq4R6WS+jnXj3
	 OcXFLRO2J5nYnKjAVG2gOi5i41Xihnp2HIYdw9Nd/gZvze7GuZ+eRYd3tuMgKRmJkFqSo
	 yM+Bh2zqvo3eiW7JYKlHXieft+aehoU7TJcraaN6g96aTT29A395ygB0artPrhTPP+puS
	 Mkxm8uhVe/SaJQaoiOBix9Gt3ISVzhtWBU4jCNt7zQtO59ShdfnmlloPjpYOXTVGAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=beAjz0yF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=AULjTYDp;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBAD606A332;
	Thu,  3 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=beAjz0yF;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=AULjTYDp
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EtlFJ137566;
	Thu, 3 Dec 2026 10:20:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=71RWz3aoFnOd4GXT+JA6O7r+3tODsI6N5NbMFuzKyEk=; b=beAjz0y
	FQiSyYoejrhxM+U9IR/IkstHAcxyKZBZh3im/qQYSkHkJ6b2qxqL1iqqXu8x7tLE
	lc8UzrU5oeacIGYrfrJxzASdmiK/3y43YZtjTx0vmveHVdC8cnPZFise2MxfM07r
	9gRc2beIzX/EvPg/DBffQfyVFghOKb5DtomDEJj9cMdoGX96T3sqf4ZYyXQdf7VW
	I805fV4OW+wvmTj0qnLp8vgAR5zR2Nu6kAsbtiIYFWqpIQe2sA404UApefg/XTjk
	SGWxv6keOyLeKZsyfM6V3Nhmq9zdwp9ymFUKThvr64tKvAezzXqHj2dgciR615FN
	L6TSf8Qnp9bmWXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=71RWz
	3aoFnOd4GXT+JA6O7r+3tODsI6N5NbMFuzKyEk=; b=AULjTYDppQS2oP9/I+p+T
	LY9QuuFzWPugpu0CVafpGDNpKOXPKKWTjoJ8NkaxTBDd4ZQq6lLpTD7oA4ftRAN2
	42dp/MT+OpztVOO7FsjNWf+60ELaqD38hwaOoIQ0CkKEnxBaCeGeiSx7y77+m+FV
	5OjhL9661iSA90J+eCv858oAsJJshddMI2182XDg88v4STHpJX+Jm0zAd+lbgC4+
	N5hJZeUcgBsEhEl3bJRbdp/VJrkin1tlVID8DNmniogz/kLp3ZiI8bNxUbVcJyJw
	YFYSsYFJ2qvXW3Xo5s0Z5cL6VULusTbbXMos9sd16WNwmSsh8Pm3Go3Inso3Bz9k
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyk0ryb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:28 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FKRpb058025
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:27 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 10:20:27 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:27 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOu030373;
	Thu, 3 Dec 2026 10:20:22 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 3 Dec 2026 16:19:51 +0100
Subject: [PATCH 11/18] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS range
 on AD4190-4 and AD4195-4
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
Message-ID: <20261203-ad419x-release-v1-11-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
In-Reply-To: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=6114;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=V9cIO2gc/+v4nbKG2/xUS+KFzDXngbfiEX/AvbxdsJQ=;
 b=lj8B6SpQKSNK0oGq73KB8c0KUt1VulwwPt7/Zm0UjL1CdtvFx9H1NPRrKN0maW+4SOiC0DCvS
 Iz5a1dedgLVC7CiG/QIASmX8RlK9DWdhsgpSoIRumtu1unll+5Z+JWf
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX57AHRrVO0SFb
 wNHimWajmS9bMiUyEhqPb+nf+0f3xsI3ew3BbpAK5nKgg/rSQ3kkrz7FIMBeLpU60uq+xVgPAeb
 PqhDneQWP6Z4nkKYlUWpHk/W1MRgjYAA9dqFAzvNLJrNAebqPEp+
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX6Z3N6xj1hT2+
 5LuaXFPaj3HfsQQeLd97XkUU53Msmp/g+Nqn4Xm6SrUgYRFH5g1/5gyf+Vt4WPQbuUMPEm19Wt/
 Hfi8d9P4JiJoCO85Pvv47jinKPq4zHWeDcdENQXvBcSEov13/a8cRfvo/25RaUlcW2qiSrGPAM/
 bz9PlfOR6JNZPwgruVfZfAs/ns8Z1KiYlsnRr5uTXSTCP6IeWZnAJAUcJ1bVl8mjSzLTTayDFhx
 nKZwythbgArq9jbxxNy7chj75pDg2nsdkbOr72S6guWLSkX8NK1K/9AOT0yYH/dAHxOjI6L76Uq
 2FtdsCihoQDccvG2zTEPg1gmhTMIEQtPgoR/KRh8SxQzIAWFov4uklIUL7U0Opallhy9N14VTj2
 dbeKvizUacctCXojlSXmMeawcUo4MYjQScwhniq73Cl7PdjfpfiSWfSVzW2DWcHxvUI/53xT+Np
 fOhBI62LKclAUJKvStQ==
X-Proofpoint-GUID: uW2JiIMWck_NFYFZV3HipC8aghAjdpES
X-Proofpoint-ORIG-GUID: uW2JiIMWck_NFYFZV3HipC8aghAjdpES
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b1188bc cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=EH2uy6hbppZoLkXF-mcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

The sinc5 filter of the AD4170-4 accepts FILTER_FS values 1, 2, 4, and
multiples of 4 up to 256, but on the AD4190-4 and AD4195-4 the lowest
allowed value is 4. The driver has a single table of sinc5 FILTER_FS
values, taken from the AD4170-4, so on the AD4190-4 and AD4195-4 it
builds the two highest sinc5 sample rates out of FILTER_FS 1 and 2,
which those parts reject. Both rates are listed in
sampling_frequency_available and either can be written to
sampling_frequency.

The same table supplies the lower bound filter_fs is clamped to when the
sinc5 filter is selected, so the clamp does not lift a FILTER_FS of 1 or
2 to a value the part accepts.

Give the AD4190-4 and AD4195-4 their own sinc5 FILTER_FS table and reach
it through chip_info, and take the clamp lower bound from that table so
it follows the device too.

Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 drivers/iio/adc/ad4170-4.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
index 419bef6e16e7..1195fcbf176f 100644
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
@@ -491,11 +503,9 @@ static void ad4170_fill_sps_tbl(struct ad4170_state *st)
 		st->sps_tbl[AD4170_SINC3][i][1] = tmp1; /* Fractional part */
 	}
 	/* Sinc5 filter ODR doesn't use all FILTER_FS bits */
-	for (i = 0; i < ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl); i++) {
-		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc5_filt_fs_tbl[i],
-				   &tmp1);
-		tmp1 = div_u64((u64)tmp1 * MICRO,
-			       32 * ad4170_sinc5_filt_fs_tbl[i]);
+	for (i = 0; i < st->chip->sinc5_filt_fs_tbl_size; i++) {
+		tmp0 = div_u64_rem(st->mclk_hz, 32 * fs_tbl[i], &tmp1);
+		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * fs_tbl[i]);
 		/* Fill sinc5 filter SPS table */
 		st->sps_tbl[AD4170_SINC5][i][0] = tmp0; /* Integer part */
 		st->sps_tbl[AD4170_SINC5][i][1] = tmp1; /* Fractional part */
@@ -892,7 +902,7 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
 						 AD4170_SINC3_MAX_FS);
 		else
 			setup->filter_fs = clamp(setup->filter_fs,
-						 AD4170_SINC5_MIN_FS,
+						 st->chip->sinc5_filt_fs_tbl[0],
 						 AD4170_SINC5_MAX_FS);
 
 		setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;
@@ -1287,7 +1297,7 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
 	struct ad4170_chan_info *chan_info = &st->chan_infos[chan->address];
 	struct ad4170_setup *setup = &chan_info->setup;
 	enum ad4170_filter_type f_type;
-	unsigned int pga, fs_idx;
+	unsigned int pga, fs_idx, fs_size;
 	int ret;
 
 	if (info == IIO_CHAN_INFO_RAW) {
@@ -1340,9 +1350,10 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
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
@@ -1455,7 +1466,7 @@ static int ad4170_read_avail(struct iio_dev *indio_dev,
 		case AD4170_SINC5:
 			/* Read sps_tbl here to ensure in bounds array access */
 			*vals = (int *)st->sps_tbl[f_type];
-			*length = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl) * 2;
+			*length = st->chip->sinc5_filt_fs_tbl_size * 2;
 			return IIO_AVAIL_LIST;
 		default:
 			return -EINVAL;
@@ -1503,7 +1514,7 @@ static int ad4170_set_channel_freq(struct ad4170_state *st,
 		filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc3_filt_fs_tbl);
 		break;
 	case AD4170_SINC5:
-		filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl);
+		filt_fs_tbl_size = st->chip->sinc5_filt_fs_tbl_size;
 		break;
 	}
 
@@ -1517,7 +1528,7 @@ static int ad4170_set_channel_freq(struct ad4170_state *st,
 
 	guard(mutex)(&st->lock);
 	if (f_type == AD4170_SINC5)
-		setup->filter_fs = ad4170_sinc5_filt_fs_tbl[i];
+		setup->filter_fs = st->chip->sinc5_filt_fs_tbl[i];
 	else
 		setup->filter_fs = ad4170_sinc3_filt_fs_tbl[i];
 

-- 
2.43.0

