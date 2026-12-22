Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962493;
	b=3l74FvkyYGfB3TAnGIA+79z60W+YsyE+TxMc9DVSTn97p/rwqnUeAKEdAMoqiOcIgtmi
	 z5yJPenq4wxgPo873FaNfIjxmcsASlq6ls3Q4Wbk4nAXOIco8B7hQQN9RuwexTm+6LNDF
	 unigHE6g04fpm+koVVgyWA5yf74OTss2g7iObBo44NEvJaVYwJZMKePhVwdnpxAmXXNYP
	 EaUjKOHojfytFnLDV5IGhxVFFKu+HBWXGnXZ2QSBAV4ykjL4YOOAxMla1FYqVEEjskb/J
	 HM2h9Gb5f90tx75G7hLzYp1AiYdfZHzfaHtd1RDkaXUU53frW/HE1ZMZAjtxe+VXDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962493;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ptC7NT3GnzbK7C9snFFeYKANJHSnw8h6ej4Es0Zx4cg=;
	b=dcxCh2wsoVOSKGJK/QcOQZfxnms5GMLTOsYEWXv79TIFS0kHKxBOxHvdUi+JSqU4SN9H
	 7y8Msv0j75HOKsuu9JIX4za0hum8lLCyxttlWGpz5xplbZXdizsNIzBeQFG2J6Z5ltqgF
	 3vpmPQ6HRwPcB1wXgHHV8/O/c8FkSpDd+7rYYfX3c4pqSu1kjem3usHoJ1vM2VMuvfcZ5
	 B+wNUrtNFepu1SkV8a8cMpMAFImjX+6kGVhVhNS+VXA1xR5bA2tFYM54ANIMCxuNWyAFN
	 h93zW6bUREoHOfRGPtTjASZlsTXmiFqA3TuUX3NrQTiHounBoFz47Z8LwvGJXJaPfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KaIMWkil;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=skAwuK2Z;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6FB606A339;
	Tue, 22 Dec 2026 18:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6FB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=KaIMWkil;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=skAwuK2Z
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH6qgW2296076;
	Tue, 22 Dec 2026 13:00:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ptC7NT3GnzbK7C9snFFeYKANJHSnw8h6ej4Es0Zx4cg=; b=KaIMWki
	laIopzE65re2YMIfC+IQxwx6xmuo4S3lxnmdu/urvAbzwggLj+dwNdx4Hw0GYrHh
	BKdZWwEZ0q3XBzSEKqYayulWczaBkf3mVzKxlHMwd8KUfv36iTGq6qD3BGxLmPBE
	tyOH04bAjUtoCP62vaZOCk5mDI99GmX2bupDQjcQQIyQYv7FF55mT0B/vW3c0Pxu
	efb5pANseQoBcIWCOqObx0X8ATGHUSvPosVVSviuGT7/tNksLz+klP017ngWajyz
	5vzFegz56DpNUi5MGh+DZvbdwwkFXwqtCpfrNGxzjTUxvtT+tNDq650RxILC/F6W
	wz8YW1po9aztsCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ptC7N
	T3GnzbK7C9snFFeYKANJHSnw8h6ej4Es0Zx4cg=; b=skAwuK2ZvawxS0ypnEIFK
	AH5qO9AM6a8xh82GTO650OGlzAvsZ3ECg0AxLDT0cyJoPFa7LJGn9LL0z3siPs0r
	uFDdkdUYJiBSOuK10g2MVBTwTFI0DXvBIHNEujHYsdD15YGfQhx520BZKMrERF6/
	3sFq4rzaSclIyMnAyP4MHfAUyKq4df5fCTMXXkt3VDmLtO7oJSPM4kpkjnlnoppz
	cyM0ccJRIrogI43vGjHnF26r/uEflsv3hipOUmi+oDDKT8z9oAWHGFfWx74Bw1Wx
	bjfTCe8F0SHahiJQhHQISvlbNAXVaVrSkdcj87hESyIjpbA07UQAZwwFL9hDMpzx
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmrsjgvb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:00:56 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BMI0tug044442
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 13:00:55 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 13:00:55 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 13:00:55 -0500
Received: from work.maxim-ic.internal ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BMI0e2E019494;
	Tue, 22 Dec 2026 13:00:42 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v3 3/5] iio: adc: adi-axi-adc: Support AXI ADA4355 IP core
Date: Tue, 22 Dec 2026 15:00:32 -0300
Message-ID: <22b130b975276284d454922e1028d03f5e3b1170.1797961545.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfXxIdAAClsySMK
 jke7V0mXN8JE3dPtSIeyRWv0IJyr+PSQ4RN8zljgNfIq83+yVPrC8kkGQhPp4wPYFLsdB7mlBtZ
 eDOCMxl++n+RBARvrTNi7XJwKd5JUislmHIJvi3rPrJT9l+pVwLJ
X-Proofpoint-ORIG-GUID: IgoWoy9kSUZ8i5NuQu4A2C7W8NTJewYR
X-Authority-Analysis: v=2.4 cv=D9zSufRj c=1 sm=1 tr=0 ts=6b2abad9 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=wI1k2SEZAAAA:8 a=gAnH3GRIAAAA:8
 a=OjnDG6chPnepvdpQngoA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=6HWbV-4b7c7AdzY24d_u:22
X-Proofpoint-GUID: IgoWoy9kSUZ8i5NuQu4A2C7W8NTJewYR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX5cjtjofXwCVf
 QupBLVTOPk6PHvWqfHuaXzSyaYHe4ta5LbZIV3Jac7M0LsYlw83XEtx8TFL0M6HB+LdOdFsTz1W
 seaVattJk6ptUqgz/6iRu1MzU6pQt25Gq2ljNqMkDjFhoss9YLWVLX1Meds0p3O1CkM7OdxMm7u
 SvqGURC05DtwuGYYEy1q0OBu3K/YkDAWlbFcU7LFM89B0t8x7EiwL1BF+Fyxx8Db8hSN2B3m46C
 OBdtPVS4d10IdxzN35YUOM0HYqSaoYYjkE/GJqVePAbugLf5CyM/FfWabN+VI31aFCKH878ETnw
 REbGJwxfEgzv6+AeHBzIiTCPya+kDgTijCe4LrMLT7WtJsreA58IVykrRepYJNUNzzoYMAVrIVZ
 nAB48L03VRaSwMMdyJH0MJm7HVENLCAO4nxCNkBtRDJNRoETNz8Ljdpq2NNXHz4ytgTNta6AwQg
 AHUE7i8spP1c7OIJr0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

The AXI ADA4355 IP core [1] provides the HDL interface to ADA4355 devices.
It differs from the generic AXI ADC core in its register layout and
requires a data frame setup step in which the number of active serial lanes
is programmed.

Add a separate backend operation for the AXI ADA4355 IP core and register
it as a new compatible of the adi-axi-adc driver.

Link: https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html [1]
Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
Change log v2 -> v3:
- Referenced HDL project link in commit message.
- Adjusted calibration source value check.
- Introduced new backend entry at correct place according to match table name ordering.
 drivers/iio/adc/adi-axi-adc.c | 66 +++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/drivers/iio/adc/adi-axi-adc.c b/drivers/iio/adc/adi-axi-adc.c
index 4b77b7169d95..8a1c2d886a5e 100644
--- a/drivers/iio/adc/adi-axi-adc.c
+++ b/drivers/iio/adc/adi-axi-adc.c
@@ -67,6 +67,10 @@
 #define ADI_AXI_ADC_REG_DRP_STATUS		0x0074
 #define   ADI_AXI_ADC_DRP_LOCKED		BIT(17)
 
+#define ADI_AXI_ADC_REG_LVDS			0x00c8
+#define   ADI_AXI_ADC_LVDS_FRAME_ERROR		BIT(2)
+#define   ADI_AXI_ADC_LVDS_LANE_ERROR		GENMASK(1, 0)
+
 /* ADC Channel controls */
 
 #define ADI_AXI_REG_CHAN_CTRL(c)		(0x0400 + (c) * 0x40)
@@ -486,6 +490,34 @@ static int axi_adc_ad408x_interface_data_align(struct iio_backend *back,
 					1, timeout_us);
 }
 
+static int axi_adc_ada4355_calibration_source_set(struct iio_backend *back,
+						  enum iio_backend_calib_source source,
+						  unsigned int lane)
+{
+	struct adi_axi_adc_state *st = iio_backend_get_priv(back);
+	u32 val;
+
+	switch (source) {
+	case IIO_BACKEND_CALIB_SOURCE_NONE:
+		val = 0;
+		break;
+	case IIO_BACKEND_CALIB_SOURCE_FRAME:
+		val = ADI_AXI_ADC_LVDS_FRAME_ERROR;
+		break;
+	case IIO_BACKEND_CALIB_SOURCE_DATA_LANE:
+		val = BIT(lane);
+		if (val & ~ADI_AXI_ADC_LVDS_LANE_ERROR)
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(st->regmap, ADI_AXI_ADC_REG_LVDS,
+				  ADI_AXI_ADC_LVDS_FRAME_ERROR |
+				  ADI_AXI_ADC_LVDS_LANE_ERROR, val);
+}
+
 static int axi_adc_num_lanes_set(struct iio_backend *back,
 				 unsigned int num_lanes)
 {
@@ -722,6 +754,34 @@ static const struct iio_backend_info axi_ad408x = {
 	.caps = IIO_BACKEND_CAP_BUFFER | IIO_BACKEND_CAP_ENABLE,
 };
 
+static const struct iio_backend_ops adi_ada4355_ops = {
+	.enable = axi_adc_enable,
+	.disable = axi_adc_disable,
+	.data_format_set = axi_adc_data_format_set,
+	.chan_enable = axi_adc_chan_enable,
+	.chan_disable = axi_adc_chan_disable,
+	.request_buffer = axi_adc_request_buffer,
+	.free_buffer = axi_adc_free_buffer,
+	.data_sample_trigger = axi_adc_data_sample_trigger,
+	.iodelay_set = axi_adc_iodelays_set,
+	.test_pattern_set = axi_adc_test_pattern_set,
+	.chan_status = axi_adc_chan_status,
+	.interface_type_get = axi_adc_interface_type_get,
+	.oversampling_ratio_set = axi_adc_oversampling_ratio_set,
+	.interface_data_align = axi_adc_ad408x_interface_data_align,
+	.calibration_source_set = axi_adc_ada4355_calibration_source_set,
+	.num_lanes_set = axi_adc_num_lanes_set,
+	.debugfs_reg_access = iio_backend_debugfs_ptr(axi_adc_reg_access),
+	.debugfs_print_chan_status = iio_backend_debugfs_ptr(axi_adc_debugfs_print_chan_status),
+};
+
+static const struct iio_backend_info axi_ada4355 = {
+	.name = "axi-ada4355",
+	.ops = &adi_ada4355_ops,
+	.caps = IIO_BACKEND_CAP_CALIBRATION | IIO_BACKEND_CAP_BUFFER |
+		IIO_BACKEND_CAP_ENABLE,
+};
+
 static int adi_axi_adc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -841,8 +901,14 @@ static const struct axi_adc_info adi_axi_ad408x = {
 	.backend_info = &axi_ad408x,
 };
 
+static const struct axi_adc_info adi_axi_ada4355 = {
+	.version = ADI_AXI_PCORE_VER(10, 0, 'a'),
+	.backend_info = &axi_ada4355,
+};
+
 /* Match table for of_platform binding */
 static const struct of_device_id adi_axi_adc_of_match[] = {
+	{ .compatible = "adi,axi-ada4355", .data = &adi_axi_ada4355 },
 	{ .compatible = "adi,axi-adc-10.0.a", .data = &adc_generic },
 	{ .compatible = "adi,axi-ad408x", .data = &adi_axi_ad408x },
 	{ .compatible = "adi,axi-ad485x", .data = &adi_axi_ad485x },
-- 
2.47.3

