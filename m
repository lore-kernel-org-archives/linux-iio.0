Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962423;
	b=t0iSZ1DxxPccQkmGWuHhotoLCy2pOj6bByDSpEWDw9JfMGm1H7NiYu8Z2PVx6SHiZm/I
	 P0Yj9Y19uEJexvtxDv6Fcn1pBE8UOy0SQ49PsRis6jQi2pkYwufn5EA0Kv4LTTuspxNn7
	 bIHMCEdNmlZbFyGRUfEK9jZQVgiWsvPrvAvyShVmsuBiiPsmUI5cnDDk2hVuj6TUI98Yh
	 gt+IW1qimGICd9H3nSLLvwcUgSkR52Rxo+cVbAyfmwiTN07Y1Gc0sUbIYnHpjmzJpIx9U
	 iPNUsX2jhLuSkOUIR4BUyLwgI8mzNgM9R6w1IANRJyctGM1xhDZZxAxzpjYjZhmJMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962423;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=usRRlgzoMy+49ajr6c0ErJiOdsagJSX6BZyf5/fzrWs=;
	b=LEdgchBsgiMmDxsTZLixYD2zxqBPRuZg1wffxQQBi2RSqPbLElxPo6hvtvlBijGF6AgK
	 My2iX5O5MDKT4YdfNz8zwVXQfPF155cRtgPy+zrLIxjud6+9qHFxVJ7VVQ1OdGomM2ANW
	 AfwRa8f4QWKbiWgIY9kdhQiM5oonxzjBgkK7mdJ5hc4aSYEUtMm6A7N9VPs4r9CNg6PFr
	 WpCdsGO0SfdFH5tdp4OMmeehVMnfx1EsuQ4l1J1RYKWliPhK3ku7RRvArYUsP/dnoHWGz
	 ySAtpKPFsdtNbp9rPmRySRrh04J8v7NLk9FZMNhFzOYpLouq/e2wQ4nSDQXUinbTdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cONUUce4;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rsczLDSZ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917B9606A686;
	Tue, 22 Dec 2026 18:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917B9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cONUUce4;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=rsczLDSZ
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH6o7Z2295989;
	Tue, 22 Dec 2026 13:00:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=usRRlgzoMy+49ajr6c0ErJiOdsagJSX6BZyf5/fzrWs=; b=cONUUce
	4eLTM2CVjmvX8/iHPdxUGgLhN8NAI7FDI7s2wO2+OXRY4WupuP6ttiF/G/IKl87w
	wqo7pWcdaUMND1xCUEkMzO0q0AisvXkOfE2eYDtjhYzEVnhA4qrojB+6a96Wt511
	9oRGTLhffCwfrXBohv4L9V6mbCOhV1UaqUWiqShVubHZNq2QCUYW/l99amNjkzRv
	5ApUYCWQajV6PNIfqtbwv07aPXlzJY98eCOB8TiOapzboeyYKcEXyEyk7nQOJhoU
	IzmtrfAmq+2+Y5URXCoqiTinx1LEqqUs+7KxHR/a58/7nIRAHZ6FWZ4tu4eWserg
	zQ5tCnG/OwIBgSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=usRRl
	gzoMy+49ajr6c0ErJiOdsagJSX6BZyf5/fzrWs=; b=rsczLDSZQI741rs8KQMzU
	HPEz7n7giYizFyjjCtcpu7RY3k8bXLWqVdVi1tTxim5s1JuBqGp4IKjs9Esjsv/4
	DX4VuXoyBcoi9FOO0oJ7cWRT7oYDclJ4FlXutCpwVxdbXLO66vJa3kqPN8pYydG9
	KY8i17jhNHrNmLLj+lrMEpA99o98Nhff1EUp969Pyn0K8CBu/ZWKI3TTCJ7rqSLZ
	S0Fzg8LB6HZ/4tvmgd1uS9QW2ixL5+slwMAek7UtzBf4VTCiCXM+Vz6pDvCfXab4
	mtuhDvmY/YaJsNnT/PDdllB1xoBOtSxeLORfrqL6HDsF2mbULsnEKtxJtbAe5eST
	Q==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jqmrsjgsd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:00:14 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BMI0D3K044412
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 13:00:13 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 13:00:13 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 13:00:13 -0500
Received: from work.maxim-ic.internal ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BMI00g5018665;
	Tue, 22 Dec 2026 13:00:02 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v3 1/5] iio: backend: Add calibration source interface
Date: Tue, 22 Dec 2026 14:59:51 -0300
Message-ID: <0ad6aa8e48889c7d2892d39c00c5446d2bd6d7a5.1797961545.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX4jDfWqRkaC8Z
 xMMGD2uybQwFA9URJD4t6qyjDKDDy6p7F5EpEaAabRUovjSHGJqv1WBRkQgMOL+f81Azi8UYnU5
 CttxluFtJMPIPnLxG+vwPyhwG9nxBJcIScCGriI45nCx8ckzsWez
X-Proofpoint-ORIG-GUID: _Lqulq39HPmT8s5EwszI5_DFfRJXH5k5
X-Authority-Analysis: v=2.4 cv=D9zSufRj c=1 sm=1 tr=0 ts=6b2abaae cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8 a=4lcdnP3jPRkKkMl-pv8A:9
X-Proofpoint-GUID: _Lqulq39HPmT8s5EwszI5_DFfRJXH5k5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX6+7eTRoy3k6V
 plEas9L1kjvfHKSAKRUmGS5a/owu1y33mFd45jD/FGW9Q+pKxJZX3zyy18663UjnL4LvYAtBBYo
 ybU6lvGsMzm/N058jCvPAQePKGIimFh9vo1VPDxNFB0JncbioXxnKU4sCDRD7EbIFCA/rapZYK6
 GU/Gcz4jdgeMJpGVlcqMwGkdBmrsJiCeR7bVmHJG1mzvycwQVw7sqFuGlhK2X15mC54X+XjHIEr
 NRmd3imp1R35OeWu13ecN//9qvkPQ4Gl/Zlx8LO6TyNFdUlavTQJyy0T5tD/SuXSR/Q0EOHfkvw
 lAbTKhiMxnFHGVyocMIjApKrc2fbc8EeF8v1ucy6MYa/OoDq7vTHS/X5C7uyU+9xxfkTZ/7zdRU
 oS9IohgJaeg3HySM9v/hyhWXQZu+F18vyd6PMaTgzt6nIWTnZ193vCCi2thwyW4P3Tervmycpzs
 m/w5OZKG8awFCWZxJSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501
 spamscore=0 adultscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

Some ADC front-ends group and send data from a single channel over a
configurable number of LVDS serial lanes and may also need to perform a
data frame calibration before capture can start. During a channel interface
calibration, the front-end device driver usually requests the channel
status multiple times to find out the optimal calibration point.

However, the backend channel status interface doesn't provide which
specific serial lane or data frame flagged errors when they occur. The lack
of error source information prevents proper calibration of channels
comprised of multiple serial lanes.

Instead, the backend may have a separate error source mask configuration to
restrict which digital interface source will have its errors reported
through iio_backend_chan_status(). With that, each serial lane can be
calibrated independently, enabling multiple lane LVDS channels to be
properly calibrated and supported.

Add a backend operation for selecting the calibration source (data lane or
data frame) so that device drivers can perform the calibration of both the
data frame and data lanes. Backends are expected to report every error
source when IIO_BACKEND_CALIB_SOURCE_NONE is selected.

Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
 drivers/iio/industrialio-backend.c | 28 ++++++++++++++++++++++++++++
 include/linux/iio/backend.h        | 22 ++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/iio/industrialio-backend.c b/drivers/iio/industrialio-backend.c
index 7cc227818618..aaf11cceb145 100644
--- a/drivers/iio/industrialio-backend.c
+++ b/drivers/iio/industrialio-backend.c
@@ -869,6 +869,34 @@ int iio_backend_interface_data_align(struct iio_backend *back, u32 timeout_us)
 }
 EXPORT_SYMBOL_NS_GPL(iio_backend_interface_data_align, "IIO_BACKEND");
 
+/**
+ * iio_backend_calibration_source_set - Select the monitored error source.
+ * @back: Backend device
+ * @source: Error source to monitor.
+ * @lane: Data lane to monitor. Only meaningful for when
+ *	  @source == IIO_BACKEND_CALIB_SOURCE_DATA_LANE.
+ *
+ * Some ADC front-ends group and send data from a single channel over a
+ * configurable number of LVDS serial lanes and may also need to perform a data
+ * frame calibration before capture can start. However, the backend channel
+ * status interface doesn't provide which specific serial lane or data frame has
+ * flagged errors when they occur. Instead, the backend may have an error mask
+ * setting to restrict which digital interface source may have errors reported
+ * through iio_backend_chan_status(). This is useful for channels that are made
+ * out of multiple physical data lanes so that each data lane can be calibrated
+ * individually.
+ *
+ * RETURNS:
+ * 0 on success, negative error number on failure.
+ */
+int iio_backend_calibration_source_set(struct iio_backend *back,
+				       enum iio_backend_calib_source source,
+				       unsigned int lane)
+{
+	return iio_backend_op_call(back, calibration_source_set, source, lane);
+}
+EXPORT_SYMBOL_NS_GPL(iio_backend_calibration_source_set, "IIO_BACKEND");
+
 /**
  * iio_backend_num_lanes_set - Number of lanes enabled.
  * @back: Backend device
diff --git a/include/linux/iio/backend.h b/include/linux/iio/backend.h
index 93d5f2073cc3..5a59bc1025da 100644
--- a/include/linux/iio/backend.h
+++ b/include/linux/iio/backend.h
@@ -76,6 +76,20 @@ enum iio_backend_interface_type {
 	IIO_BACKEND_INTERFACE_MAX
 };
 
+/**
+ * enum iio_backend_calib_source - Digital interface error source
+ * @IIO_BACKEND_CALIB_SOURCE_NONE: Report every error source.
+ * @IIO_BACKEND_CALIB_SOURCE_DATA_LANE: Report errors of a single data lane.
+ * @IIO_BACKEND_CALIB_SOURCE_FRAME: Report errors of the frame signal.
+ * @IIO_BACKEND_CALIB_SOURCE_MAX: Number of error sources.
+ */
+enum iio_backend_calib_source {
+	IIO_BACKEND_CALIB_SOURCE_NONE,
+	IIO_BACKEND_CALIB_SOURCE_DATA_LANE,
+	IIO_BACKEND_CALIB_SOURCE_FRAME,
+	IIO_BACKEND_CALIB_SOURCE_MAX
+};
+
 enum iio_backend_filter_type {
 	IIO_BACKEND_FILTER_TYPE_DISABLED,
 	IIO_BACKEND_FILTER_TYPE_SINC1,
@@ -132,6 +146,8 @@ enum iio_backend_capabilities {
  * @debugfs_reg_access: Read or write register value of backend.
  * @filter_type_set: Set filter type.
  * @interface_data_align: Perform the data alignment process.
+ * @calibration_source_set: Select the error source monitored during
+ *			    interface calibration.
  * @num_lanes_set: Set the number of lanes enabled.
  * @crc_enable: Enable direction-specific CRC handling.
  * @crc_disable: Disable direction-specific CRC handling.
@@ -190,6 +206,9 @@ struct iio_backend_ops {
 	int (*filter_type_set)(struct iio_backend *back,
 			       enum iio_backend_filter_type type);
 	int (*interface_data_align)(struct iio_backend *back, u32 timeout_us);
+	int (*calibration_source_set)(struct iio_backend *back,
+				      enum iio_backend_calib_source source,
+				      unsigned int lane);
 	int (*num_lanes_set)(struct iio_backend *back, unsigned int num_lanes);
 	int (*crc_enable)(struct iio_backend *back);
 	int (*crc_disable)(struct iio_backend *back);
@@ -240,6 +259,9 @@ int devm_iio_backend_request_buffer(struct device *dev,
 int iio_backend_filter_type_set(struct iio_backend *back,
 				enum iio_backend_filter_type type);
 int iio_backend_interface_data_align(struct iio_backend *back, u32 timeout_us);
+int iio_backend_calibration_source_set(struct iio_backend *back,
+				       enum iio_backend_calib_source source,
+				       unsigned int lane);
 int iio_backend_num_lanes_set(struct iio_backend *back, unsigned int num_lanes);
 int iio_backend_crc_enable(struct iio_backend *back);
 int iio_backend_crc_disable(struct iio_backend *back);
-- 
2.47.3

