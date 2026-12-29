Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573437;
	b=kLV7u5b3U2tFb53dYwPrQIIBxCTzCdph0/Z1wWCKQkEOeWxdffLnUM1yDPJcz1IHxbXv
	 rdxnxOIuMmWolp2/GUSMJ1W3NNv8ZSfksKln5kKDtWD7fLlr/Zc+KLDKulyO1Ve2meypX
	 wUcIQdcsWWFw03ZH3FzlgWhy5oRyyTPbSAPCTV7fEG4NDo6zAcsc5Vlm6i0NsY3hWhyUu
	 Pku7J5aZZcmwsECp9QLkUrk99m8PZGsXoth7LxUkriTYwnMAxUwzEogHxtuq1t/ghOgL/
	 quZtOacHKhsYX/aJyx+QN1Hd/hbmUbpb7l6ryXUeWP89uTP/nEqjXFJHyRUTvIOrTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573437;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wUnx1Xm1V5pCb2wUCwPkmeJdOOeKXP+XLuZEHzbyQns=;
	b=ZlLB9pO/Z3ODwDdoVa6Qs4Vz0DiiG8aBCtRkMLTslGW1drtFpirWBmElQGEUXk2GMTUI
	 WqcoPo1Cx12nNjMGWJVCgGmQUU7w/lsGFcO7ZzmGpo1SMnNehU7fr6osUth/5ceHGHOON
	 OwoBeZdbK1hLwys0HIqP6jrNnXF42DW9eoqhDf7Ip/1tLPgw81fLKoY6oZmxnVnVumju1
	 K5KyW6b8T243GGJJAIKDCaJffsgtlE3RiN6Wt3cqHe4M4UpFGyVZLu4ZtnDxBaWlxVumI
	 QfZLehZCCMXKmjOAJSuChG9HN7Ama1aDvR13QLfeQLYsjQI+JouARs0+L8PozEJ0jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=S+QkoRPf;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=oSrA+tRp;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C431A606A31F;
	Tue, 29 Dec 2026 19:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C431A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=S+QkoRPf;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=oSrA+tRp
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJcEtC1190938;
	Tue, 29 Dec 2026 14:43:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=wUnx1Xm1V5pCb2wUCwPkmeJdOOeKXP+XLuZEHzbyQns=; b=S+QkoRP
	fpGR0XjbtixiydovviaqKW/JgKGdn+MSSt+7lJnun4VwVJHzndLsSCf37Pv2ARxz
	0heJXbxPZF53X9CnoCvnc+qCGla2/Jc/ofwq8WJ24yuN2G4wPm2KOz5ldLpZ57C6
	suKd2nx520fJfcC9FhE2wQ3YVq8Pe3uNxzrYY/rp7M0Up6l6zC0f+4Mog9tqbBm5
	Kcujc8v4qOl/jcd2ZkwaRrOq5qNyNbggI4lev+c+pYDtbvz8t18UdOBOHvg293Xv
	eaoxupM1Z1r7mTpJPBu3cFWpVKHRkFq1mDd5HsmNZk/MnuavWOI7C3bo/FUknY15
	Mq0E4BziSjhAf7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=wUnx1
	Xm1V5pCb2wUCwPkmeJdOOeKXP+XLuZEHzbyQns=; b=oSrA+tRpqEJ7CMIcaZ6Bu
	6QSfUkhcUHWbhs+JcHGwh186u84bJgIWiTQTcktmtEAgUETwqd5IthQSbcrxFD/k
	0uENkERQgsAdPalaWiEBeNe1sdlD+XyI2ahul2YifJJtLiDHwBY4jVJDImYflCiM
	gcmeu2O9rvvU+znWOFro0L6nz3DUzqNMtdrKyPz+iOOd4ooPrAPXu5IhM9dkswJR
	kGC9gE4TARakN7+9sNbNIXA15BW8rUqncWbfNnWeEZZFnlH/AE2rqDrRfI5/6d+u
	P5+i7Ecrm98Ny5J6gx+bN+/lWAp1UAhp0YW3ukFRIsd4sLzSdFhAOMBa84nBtUVG
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv3qh3tue-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:43:50 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJhnBQ047872
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:43:49 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 14:43:49 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:43:49 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJhZre001865;
	Tue, 29 Dec 2026 14:43:38 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v4 1/5] iio: backend: Add calibration source interface
Date: Tue, 29 Dec 2026 16:43:20 -0300
Message-ID: <c4c04ecb7ff46754a5265b0f74dc2b72ac363cd3.1798572990.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX14MIqjILZaZ3
 k4fpvhA2fB+1TQYNjqPfbluZKAUFsizkcAenmVnnjj+1/4BH68mSRts7lVBkj4n6Abv7xjkqFH2
 Pcjn8nanjmxLcazj7n8EQi2SLfSCEFv3rVd6A7RyEkygBdWMf3y+
X-Proofpoint-GUID: ctODpYdi5N5J2sGvU8fpRLQNov7E1KdW
X-Proofpoint-ORIG-GUID: ctODpYdi5N5J2sGvU8fpRLQNov7E1KdW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX188nm5hgGRIt
 nQNCpoN+EJ1znWARcq6EuRV53OUx0rhPYrWQOh7rHJrsYQW9g98W6isOI1KzTEAGEIM+NO45AVo
 go7zKmg6QcNcxH/xdokKWuS2u4rmi2+QbaHvntwB5XssuZxnMHtweUtw5pjXcyyGVARrz9oSEyh
 b8x8NPMxUGqIF5EuOZ5CBPd7scGbasRVjyQPYXuwUtI3mJJcqEMMPy14GbHZVjG0cFeiDKfQBM7
 L6otltUvcx8xnubhSOagsOwzzi+s660Uo+Ib/ljXf4p/WMXcLEch/abBpFbdzM9tB1hKv5O3v2C
 8se0bAx+AWTAOclUvcPBpWj5QMLtEF9resRzWAb+iKSI6PDQzNM12j7PvmRrKdqAMzY5SMbKctv
 VPgrorLkcZVy+5xEbeFpg+4+prx+7yQMha4VabAeIuG27I+iy0O9BYCGSH/ae43ClPyzGNitUek
 g2HMIlv+IuUBR0SWH2w==
X-Authority-Analysis: v=2.4 cv=M5nYuCws c=1 sm=1 tr=0 ts=6b340d76 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8 a=4lcdnP3jPRkKkMl-pv8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 impostorscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 clxscore=1015 phishscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290078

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
No changes in v4.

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

