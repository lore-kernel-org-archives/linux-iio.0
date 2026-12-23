Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989750;
	b=NaIguvXaiuGFrKtM8yHJYbW5FVcIlhuZZe8gLC8J6UiBSaTV3Eo3rCFvdf84i/Nw+/UT
	 Shr3hqZBM+FlERbC5x9NOgialMloYUox5gzuSlfHh9aSXoM/ZT42FEJ+9ViKN0D/zseAN
	 M1gpCwAv6GWLmT3u7lD7YBGZFyliUnF1x/93De7XhX/YoxIjqLIMTJLQbeK+gF2wT3C2i
	 wmXSxiSBPdFIl/UOCfTORCNg9WCUHdmy/Wkc/de/sxr15GwEWQWjR/GIdQcefWAaJi/O6
	 4/g+MjQLILLcTHfWf6M+vHYGlxShb5NMb4ZqC2UPJrpNsp1bNBaw5i78xBG9FdEHY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989750;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IXh9vhPRCRdDbTNyUTUaxkpOYADxe/sneorFFLAP2Ig=;
	b=2cibEpvHEO+3H2of7ZAYJtoz+F/YuokWMPCezdqIq42SML8UXh4qAWigl9mWLn/YhnKV
	 QoKzoc02myFprMxKKFTr1CKgXACjOhaF5GkLC/uSynf1bW2/bAO7EQWu0qFkwVQaM3GA7
	 DrkN12r4PDJHzv85gHZqGIWB1lHOMg04Rrq+LsANNZcPJlY55oEQpvEOx8E0CaunCZJBq
	 cN2AF8IluUH0Tvv5tu3GSoatGAfiWbTT+yN2DnEstONGyEYW1tbXMcSZwzANRCJiHz/Th
	 FbKgvDutWonqQklnimeIxu/fy7htPoJeJ8NjPOM/3W66O3EW6nIPQ7ilHQe7BYhqHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=YqgKMPjb;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=jUtP5u75;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B0D606A31A;
	Wed, 23 Dec 2026 01:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=YqgKMPjb;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=jUtP5u75
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN1OJfT2444153;
	Tue, 22 Dec 2026 20:35:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=IXh9vhPRCRdDbTNyUTUaxkpOYADxe/sneorFFLAP2Ig=; b=YqgKMPj
	bA35phuhrJzualHuD7hrcUmhYB9z0gvSmuwi9mc68gxTxo2L6x68vBB0D6zT6/iB
	LCTY8I2yYqu8QOzUK8zsGInq/RrrWnL3rAlGOXlSI4av3tWASCfriZ6XNLaxOMCa
	GVN/sLAwhGKs1zlXzaSgYMjMpx4KQnGsOJtHsGYbobJcDnQY4bpuHZpfS4ssWhJw
	PHNWWU2WErqqd8P8niufMIL0YBxfulhU+vv3MmjtdoUAg3Rb0lWeIQe4nxbusG9U
	PZam/VLqAdK1T4gEXuiZssnIRdEufK92SEljNZaxPim+XQQmQW3caZGe4g/z840x
	+MSZL5jQvffrEBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=IXh9v
	hPRCRdDbTNyUTUaxkpOYADxe/sneorFFLAP2Ig=; b=jUtP5u75tVDvghFym5ptu
	QNHWj6KEXUH/ZUx5SoSYKDeA3i65qX+0JAsrzHQHLPFBYIuE75TQmcdHfokjG564
	JB8Q0CVI7HkKZ4fwRJGAPNxNB6NVbgQAX7kxNc/WqF8HqrQCmcgxalgHDLcQsxIO
	r7uDo1LyTw72AMTkiAeYEffmW4rRrOZWeetq4e+YszL/4VwjGoq9ge46GgvneTo7
	VYatOVob0t7SaS5wgX5o8KqzTnHbuzPDCqc9vxMngVjolYj9l7OrttOzIcFb6UqN
	KAlx1HQYbNq6nnrXboP2rkLHixhGyXlNUCf7XLYjZcwXNws6oXcMnjs83qDx5+PM
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jr4m001ut-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 20:35:45 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BN1Zi37063352
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 20:35:44 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:35:44 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 20:35:43 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 20:35:43 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BN1ZWiS001307;
	Tue, 22 Dec 2026 20:35:35 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH v2 3/3] iio: adc: ad4000: Add support for ADAQ7980/88
Date: Tue, 22 Dec 2026 22:35:21 -0300
Message-ID: <8d38f8369edca6daff2768dbd627d3377b8b6ee0.1797985718.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <cover.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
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
X-Authority-Analysis: v=2.4 cv=Sbti5fRu c=1 sm=1 tr=0 ts=6b2b2571 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8
 a=TmCkQIsoJBhEnIzKcSkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfXwFKGIMDrkIPQ
 qwD5Rx+FeUozIUQoxr3+FhbJoVxTafTS9sP7PbxQlT9NnmaDnBGL4oophAcadmiRuzemRoyxR0s
 2Sh45Nb4btYJrY3JCkvxZZp5dT3ho/zhCYccTGV37ruoQYaB230D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwNiBTYWx0ZWRfX/xI5Giszl96I
 z0o4OczEf9QRVlHWTS7rgGBTtCCiTFMGTrYhETy8wqJxnyJC/qhyoW4woKpNMkvKP+xK0r6JVKB
 iEei+G5keLHE0TJN3Zsj353vdZWbC251KezjE71N+QCsCML0bF3H7657f3EYDmhtm+7Nvol8/eC
 BjVwFq9qdv75K1vbVG/lDj2dLoqx/I+lcFMZ/p2sr19nSYVgGUB8YI/rEx1zHwNS3q1e5G/3X3i
 4yvColmxNC011k1bY4Kn8MGDO2PfaIpIg/5DVJRQLg1B0q6WFXzfxddC7iUgVg+glxuEj+IkUs6
 aEdJxR38i4ri2y2rs9ORrqfkRXf6dZzciwoPBcBqKGdO0p+BUM3PxGOoOAmzPs1lmmKst2bvzpY
 7oWguhgAlN3uJM/GkvrQI5pxnLhXcgyS9Xs157YYjAH1GSmLmwRGroHbz0nppjCKdJ3AS968B8+
 yAV4JLQGV12dDcr96bQ==
X-Proofpoint-ORIG-GUID: mJUmM8zqj7sV4NesIxC9BjOO995DKMV4
X-Proofpoint-GUID: mJUmM8zqj7sV4NesIxC9BjOO995DKMV4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230006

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
index d9e759d33fbf..b17ae92fde60 100644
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
 	.max_rate_hz = 500 * HZ_PER_KHZ,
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

