Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573478;
	b=NkcpRRa4nXVN8tXWnhIgaTJn6OVDeJd9kBfhB7H9V23Gh4aqOIvjl7QWTEVpZe78io5u
	 VL8E6Ohngj/9l/JHibPyRL6VvkbKHb8L2RMP7oVLp5sQBdIiWWmfnMHP5Zz+j3EYggLWc
	 KNb8lRqAPtv9F/b4O61aOMmpxs3aJ5SRDP2Ign5wCFONwPCkMPrdAyah3jeMoNE3D+g62
	 E2MaVkwLNVN/Fisv8URENdR9s1ghRo7YxarFfeNEDq4QOehXEu/tPfydaxHjZx2gnU9RL
	 yfwsXZL0dGy+v0Dy7Up5usIw8+gZvpp01XdI/Cwt98S+mw1gnv5bhn/VIDO2EPvD0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573478;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=572nD7I25nE0wVGD3Csz3IERviunYzdEBxIT6Wxj9bY=;
	b=gH7TKE7f/bKmr9FpAZvnGDgMw7JJa7/G6NGdajqSpaZ/d4Avc2Ll+fI+drCyaj96PVZH
	 uLeOuLyyJjqVHiS+JU8SBytPNTxe3xc3R4zgoaxrFBLpZs3bYRWvliAFK/DR4PBKFblfK
	 kSjdqcm4PwndAnpSs71Kf7nC4a7XgXGIdfQxmZH6ZON4XzNX+5YJrPM9eTXSprtqLd/u+
	 ytxi+RutsxaLIxjxWzoo0SiOO+TiIwksbaiOSH2M17y5ciSQfadB8jlvuzK3uk27tQhSO
	 AF4PUP0GnGiipwA6ZXmp7U0ru8j4ZV/lz2dBesfMj9lQBkqjY7SWGBSE56qlKuOzj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BVIO1HTO;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KOmxUhAi;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE24606A31F;
	Tue, 29 Dec 2026 19:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BVIO1HTO;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=KOmxUhAi
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJcGm71190972;
	Tue, 29 Dec 2026 14:44:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=572nD7I25nE0wVGD3Csz3IERviunYzdEBxIT6Wxj9bY=; b=BVIO1HT
	OJDKnIK6UTnETqL3PCsQ2DkL+UrF6tqmsdrdVg+RiKDrukgkDR3OtT6U9gaF9DQj
	8WAA56iH2venn8gi0lM+8BfoiXYJrtAguHEWa0l57tHWN5w90QJW2k1s2Y+ID9ZF
	09MV1VA6EZEjD/kjkNn0OU3C28EIBxufnZDF+JCIKysmEaC9Di1L2KrtGAHNdWke
	XWj2O7v/YbgKK/7UiwpPhf2f39EeD3r59Jbq5aks9wP8WSDoTL1RSvLR4Dlf/bU4
	khf4xx0I25m3i0bBtFVgGmANo7DAaR+waEdK2jne3gDSd0c3Q4pj83Zvtug2tThe
	7rFbYZSHQA7Ld/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=572nD
	7I25nE0wVGD3Csz3IERviunYzdEBxIT6Wxj9bY=; b=KOmxUhAix2ggH3dQKs/WS
	VmG5halN985fEZ85lChNmLvV7gWFSeSbRAI/si4zNylcrduvSbopVccNAP7OgryM
	6bJAYaSJ3I3kgb+3KEwJ+xkltQlwWZ8KpO5sbIH+9VWCzfvIZhv5l0qay3D4wzu8
	Uo0nuJcgr5t1PshZo1vbRASty9Vb6tR4mGuFEQT52FBiszx9ltCX9eV3frV8NNdR
	7s4iLmtUKXStDjHA5iyAI7i8jJ622kdQlixL6iAq99i1UEE0nVXFa9MoVl9aGyTe
	Tpp5yqLpUxb2qJwK8f9M6RV2tGBVfvQZkdbxlHxAsMdlHwuFhEiYZ9PYin99LSFg
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv3qh3tx6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:44:31 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJiUkp047884
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:44:30 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:44:30 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:44:29 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:44:29 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJiGBj001877;
	Tue, 29 Dec 2026 14:44:18 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v4 3/5] iio: adc: adi-axi-adc: Support AXI ADA4355 IP core
Date: Tue, 29 Dec 2026 16:44:08 -0300
Message-ID: <5dbf525ad462bf44ab49e40bd340bd0a21adbfe4.1798572990.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX4HavRbp+h3YN
 /j316JXbUARKh/LglZuSCcQ/hmUeIxrFVdU5bZIaBhhUBy2Y/CWlkGojZTrUl3SeMDxmQVLD7ku
 7lGw7Bk+O12/y1IOisCLQimZmQYL+u0DaXp9tXkZtC9yRCSm+yRO
X-Proofpoint-GUID: Z8AdTpUrqPgPuXk2hxY6JbjgsfvZaLqu
X-Proofpoint-ORIG-GUID: Z8AdTpUrqPgPuXk2hxY6JbjgsfvZaLqu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX3glGIACg17Fu
 kKQahk0cWXJyEPihYJcFc4+vwEWFHFWnTwQGmYlut1ZXGAZIrPtJfhMso28vfNLOwu8c/hG4yOL
 5tKC0HVqFgAh58Nj7J53z+U6WnvBKPmd2MSiP6CA0GOc+w20r8ceO/Dd9YmC4lf7kBHbydolpo2
 tb24zYlOMimaU6SpTQ30EeX5TKDxdfT883+Yh4SQ/daoTyzwyB6eBqLJn8zM8zUi1YZZIScwDKs
 OXxL20uda8dPDnjmBXScLSERhktw55zTq+0hVseybLLO9ecMyOm7Rb12Zs97ZISgrhKPk4aY4n7
 ZkW4inVOLcjTn2jkIOtScTJccFXSMAfjHBqKCE2ytAhV3NtR4Tx38cswbZz361YhjeSVOLUS2rO
 WWBE+NsIKRjJS/TxSondNJ3zEOe6fYN870hXMRJFaNwo2xPXw4SGkawuVM9LGNleigODQ/hTqw1
 BG789RGc8xt2bDWFCfw==
X-Authority-Analysis: v=2.4 cv=M5nYuCws c=1 sm=1 tr=0 ts=6b340d9f cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=wI1k2SEZAAAA:8 a=gAnH3GRIAAAA:8
 a=OjnDG6chPnepvdpQngoA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=6HWbV-4b7c7AdzY24d_u:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 impostorscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 clxscore=1015 phishscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290078

The AXI ADA4355 IP core [1] provides the HDL interface to ADA4355 devices.
It differs from the generic AXI ADC core in its register layout and
requires a data frame setup step in which the number of active serial lanes
is programmed.

Add a separate backend operation for the AXI ADA4355 IP core and register
it as a new compatible of the adi-axi-adc driver.

Link: https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html [1]
Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
No changes in v4.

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

