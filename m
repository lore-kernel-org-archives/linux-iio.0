Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385596;
	b=BeGax5cvu1vDaruAP0YM0VZBcjK/CMTfkg3mtYE4lUf8h7hU23KA9e5RXFDP0KTCHEwa
	 9ty5X9qtHg6EuIbB/MvQsKCtMViX4fltWYquYsgLG9fejm/FuGaYCUYGPDEzlzutqw6s3
	 r26+I1tWU0fwLNdTz27oxrtkeHBi+fb/M5anXk2nm3NnADd3R12Hoc3JAzeJSuZACNF0J
	 amwktm587zdX9+IYFAaI0UYCvcHyFkHEUooOZ5UBKpokS8Vy2r3T+Dq9C6RlqwJN2SWTo
	 lUIWQNb8eb0cmWweFl+qu2xiQEUQE8zZ01JxFkifLIbhvaO0cj/jk2WMDVvSF3Ir7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385596;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OHDw/dJhOg4moloKwF7X2ZhNbKmxImKpSSnqkVHMtpc=;
	b=y9MkeQDYtWscvl4VPUa5BkR6N3AdPluemkG7t4a5IJvh4ZDoLG5MGGfdTrHg8PmJMUAh
	 OkKW+uDDe6fLVXhI9i3fkAHP7Zxntl19vWc/9cQmy6i1RYm1gnTzAKPmp84BcUSi4Vn5U
	 IsN/t0OxiRI2rMfY3IuDVYFAXjysHK96IkDPf9xKrbwr2EdLTtGJEyoSVUwUBQ+sNi95C
	 dlDLnT7MEVVJ3vu+D9YFchYDi37MZMJMUHZ12qKfWCyau8t1DSBr9GaHbhJ5BviA5M4Hz
	 nKW7n4YBsQmq70oNw9n7VrawcW8ZFAwWX/hCxEWWSxWL8UL7aTaoo+EQ79uBBOQDRjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PkTg7zmz;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PC32UPCi;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C74F606A336;
	Wed, 16 Dec 2026 01:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C74F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=PkTg7zmz;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=PC32UPCi
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1eMRM3354229;
	Tue, 15 Dec 2026 20:46:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=OHDw/dJhOg4moloKwF7X2ZhNbKmxImKpSSnqkVHMtpc=; b=PkTg7zm
	z/N/oeUUUmjG/QzK+jLTyeQodY4eHcQgyA5EelqQkwcfeYppoLA9aIiSfOyvC5jz
	kEnYMsp1sCrU/QHkqAHGcfB+vSjZydKP+rXI7RIlkQIe+Cam6dUhcXibRftNE/af
	cnvFitdi3jss97SzUQJCD9Jii00D5s9SMs30ggqMCSK5dbgM96P2Vd3wn2w/45RA
	NujCwZJi4LBpSk2bvxDaW2Vu/m08QMoR/BL5eGsZymmkAiUslwbM3qowXin0RQiZ
	SzftAu8Ziyje14KFamETr0QfVgS9ioPHjQOPumnO5DuUiq2ZHJ9yWm26lKaWf/C5
	1IA89Ml+neVLsng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=OHDw/
	dJhOg4moloKwF7X2ZhNbKmxImKpSSnqkVHMtpc=; b=PC32UPCiUfKxo95KKYnny
	vtRb5OoiRlyQXWuF4iaVqTregodR0ywOxzbZiUWD2BMq5HQReuRj2QWcHfWj6Ask
	Y8xD9K0KT6bWn/CC8cArHaLngW8/hYoDWCK0cEZXphM8UsAbOj/k3O4LRRJZHMRE
	DEw1HScfKcaGfSBwXX/G5LfWiZiooLUipknN2NWzApjAwfjXh5eygSRvWxaXY59L
	rsk0BvLb+fp338WEKsmPdlmeCWInxrMqiIC4i+80DJq3+Z435RS06hGV3jZbUYDe
	q5Q541fNI8aoEN9qtizfdcq7HFeBDaIyMEIFjtNxhasYtxFET//TKaWqDdXRbkuM
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfmbb3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 20:46:32 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BG1kVTl000932
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 20:46:31 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 20:46:31 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 15 Dec 2026 20:46:31 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BG1kKra016667;
	Tue, 15 Dec 2026 20:46:22 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH 2/2] iio: adc: ad4000: Add support for ADAQ7980/88
Date: Tue, 15 Dec 2026 22:46:13 -0300
Message-ID: <f24125e5c89a59da42ae00d24007ba77abe0700a.1797213543.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <cover.1797213543.git.Jonathan.Santos@analog.com>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: 0Dcgue1Ot9ALK5VZZ0X6eycTkucRs6gX
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b21ed78 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=TmCkQIsoJBhEnIzKcSkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0Dcgue1Ot9ALK5VZZ0X6eycTkucRs6gX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX/i1vzlOewCZd
 Zp4ZMKdSegNf8Zbx8RqBkfuqs/hsR/s1nFq1AlA3xnOcnnmXFDECOICOBxDcFAVVemh/Qn/aFs6
 eVji3YOa8kXSjR1co6jhjtq82v8N/+H8Rd8NcL0GEQ9GLKyAIDx4eK2vP3H/6I8uYgj5nc+Ghcq
 wvIMG+mDpbBLQBOGladU1NnabLz743DXWXcPWSXguWwd/+GmN63qzVCWzFQ5qDTGpPDgDo9f47s
 XSdTRwKOtjSzLdtilutVNFQySYPQ26nUjbvEP0xCm4VNNycUzQtWCjvUE54XT7v7od/ofyneIfK
 YnKv95FyqUqxXwVmSFfT/JPv0Dga3+4MLIXoXJVRO3dqRUKb6BdQY7Z+KhvqKAZfkJQ1OBHQlb2
 PSqiOZ3NY94Sa0FDdjg/Pivg9b1KOZ9dEAHvyqRFeA8rrcFyCX44anegVpbDWeZOci/EDkfkq0a
 5rFacgZZoHF6DVESpGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX6DzFJq86EGdq
 8bq2MSashK2hhwH8Tz/05/hJXgx4tvkonydwvPXIzVQCD6WmQriweuHWgEsH1QHsfljmCvG98SV
 qk+pGuaVydSDTo9mtSaPnzpOagavCAnR/RgxSTnCCjE9fxSCVn2W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160006

From: Jonathan Santos <Jonathan.Santos@analog.com>

The ADAQ7980 and ADAQ7988 are 16-bit µModule data acquisition systems
that integrate a PulSAR ADC with a reference buffer and an LDO regulator.
Like the single-channel PulSAR devices already supported by this driver,
they are pseudo-differential, don't have a configuration register and
don't require any input data from the host, so no new code paths are
needed for now.

Add chip info for both parts, describing a 16-bit unsigned
pseudo-differential channel with maximum sample rates of 1 MSPS for the
ADAQ7980 and 500 kSPS for the ADAQ7988. Conversion times were set lower
than the references to guarantee it is inside the datasheet
specifications.

Signed-off-by: Jonathan Santos <Jonathan.Santos@analog.com>
---
 drivers/iio/adc/ad4000.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iio/adc/ad4000.c b/drivers/iio/adc/ad4000.c
index a33896b2cf97..28297360958c 100644
--- a/drivers/iio/adc/ad4000.c
+++ b/drivers/iio/adc/ad4000.c
@@ -157,12 +157,24 @@ static const struct ad4000_time_spec ad7983_t_spec = {
 	.t_quiet2_ns = 0,
 };
 
+/* ADAQ7980 */
+static const struct ad4000_time_spec adaq7980_t_spec = {
+	.t_conv_ns = 550,
+	.t_quiet2_ns = 0,
+};
+
 /* AD7980, AD7982 */
 static const struct ad4000_time_spec ad7980_t_spec = {
 	.t_conv_ns = 800,
 	.t_quiet2_ns = 0,
 };
 
+/* ADAQ7988 */
+static const struct ad4000_time_spec adaq7988_t_spec = {
+	.t_conv_ns = 1000,
+	.t_quiet2_ns = 0,
+};
+
 /* AD7946, AD7686, AD7688, AD7988-5, AD7693 */
 static const struct ad4000_time_spec ad7686_t_spec = {
 	.t_conv_ns = 1600,
@@ -486,6 +498,22 @@ static const struct ad4000_chip_info ad7988_5_chip_info = {
 	.max_rate_hz = 500 * KILO,
 };
 
+static const struct ad4000_chip_info adaq7980_chip_info = {
+	.dev_name = "adaq7980",
+	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
+	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
+	.time_spec = &adaq7980_t_spec,
+	.max_rate_hz = 1 * MEGA,
+};
+
+static const struct ad4000_chip_info adaq7988_chip_info = {
+	.dev_name = "adaq7988",
+	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
+	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
+	.time_spec = &adaq7988_t_spec,
+	.max_rate_hz = 500 * KILO,
+};
+
 static const struct spi_offload_config ad4000_offload_config = {
 	.capability_flags = SPI_OFFLOAD_CAP_TRIGGER |
 			    SPI_OFFLOAD_CAP_RX_STREAM_DMA,
@@ -1207,6 +1235,8 @@ static const struct spi_device_id ad4000_id[] = {
 	{ .name = "ad7984", .driver_data = (kernel_ulong_t)&ad7984_chip_info },
 	{ .name = "ad7988-1", .driver_data = (kernel_ulong_t)&ad7988_1_chip_info },
 	{ .name = "ad7988-5", .driver_data = (kernel_ulong_t)&ad7988_5_chip_info },
+	{ .name = "adaq7980", .driver_data = (kernel_ulong_t)&adaq7980_chip_info },
+	{ .name = "adaq7988", .driver_data = (kernel_ulong_t)&adaq7988_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad4000_id);
@@ -1243,6 +1273,8 @@ static const struct of_device_id ad4000_of_match[] = {
 	{ .compatible = "adi,ad7984", .data = &ad7984_chip_info },
 	{ .compatible = "adi,ad7988-1", .data = &ad7988_1_chip_info },
 	{ .compatible = "adi,ad7988-5", .data = &ad7988_5_chip_info },
+	{ .compatible = "adi,adaq7980", .data = &adaq7980_chip_info },
+	{ .compatible = "adi,adaq7988", .data = &adaq7988_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad4000_of_match);
-- 
2.34.1

