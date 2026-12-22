Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925966;
	b=PI/1FIso13UciF40fbyw77FkR2hKAe339yE8I98zPBwxQftIjRIPjY6+IPb+p4MVfgZy
	 qzAZpZdOaYg7ybw5kMjYpaz7CtkzJ7Y4tApkUYBU+Qouy0O61o2MCCvOaal0FwgzEjzHg
	 emE/JCHPZ68mTH9tp/gTsHPTk5BGPB959tUOfU/Ej7E08wIdHUPz5TTpVxsrDgmNGRjLa
	 pbdAP9jQ4JCg6wQQzgeHw50qL2Dxyg5ANT4z0r21frVeyBSZUrnkWqFcu7d6Wx3Ukdjgm
	 rYh8vWoxkc4dCn6RWzRBK+5NYYxEhoMxTKpzYtXiP1S4TBUnVNfJeg/WaiggxVHjIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925966;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3VE/N154Z5HQ1tqEakibpEAeAOdX3wwtxs9bA73Y7/I=;
	b=Uoo/uaziWUGVY1LCtV9IdGMdd4sxHCcHJeuMB3wgHhZqYRKND+eux5gfufQwjAUiyW/k
	 5sa/t6wzWa5nOopRALtHJ3YSHEXBRjMTuVZ5SuheakXoxAaz6N0skOkWK2/P5V7NJomi4
	 9DdEU1Z29pFJMMnxMZ/TVTyU7xOgBvoNIY+QO8b/vsUByJ5w4jMOHGczgwjlxQsBkVamk
	 sQQyMI2BnfAHiRxlQrUKX0wRfLGph+Jw8FK7HHaw/2HCYlLTm6jTxQMuVwQ1LSfOv5Rwx
	 oObWmNsXa2tDYNGXmJmulketD4ewlDijw0tvZoVPkkvu94hH+SRFax0hy4gMDzCaJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=VF0S85cY;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cCbvlbMR;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D21D606A692;
	Tue, 22 Dec 2026 07:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D21D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=VF0S85cY;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=cCbvlbMR
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Toqc078697;
	Tue, 22 Dec 2026 02:52:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=3VE/N154Z5HQ1tqEakibpEAeAOdX3wwtxs9bA73Y7/I=; b=VF0S85c
	Yyon9h88RRWGLQaknMxEE2eS6CisjHcYxbTxlh42HOfm0lgCsKjknmOxuDCEmB6F
	p6098lswdh0Sf9/5C+vqsUGhmKVcBpLN8F74HWO7SU23CPmdQAV7t/Ts4vBVTuZY
	hvmFFVU0QjaQsIZx8BT3jpx6Mpg8hhotv6CeIp4pYjrBRTxVRFh2tAk31WV+WuRQ
	rObipSpjxcqTwSoTKeY/o0EjFEkWk32T6gUaGBiRoyBxovGfqD2W6muP1qrt+1MD
	upC79R7lEtER7LPm8Zw2P7OW5TlsCYmY1613rDrRPqGuSVjXzig0yznm5uRY1e5M
	1UtNsZGr/Idzj2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=3VE/N
	154Z5HQ1tqEakibpEAeAOdX3wwtxs9bA73Y7/I=; b=cCbvlbMRgFqfQTX7tthNF
	CWA6xy3MDHXsdb+qBbx5feor8ArTRaiaJVEFAiMi0QoyHnYgJu6tVM0Tiedk3rcs
	tkxOCI4nIoALeAr5yoI+FZb1rG9fqwi8bU+kXn4Ms3+FFMCVlCyLwPl5u8gQvNlk
	88sBYcBnEKDMWLrBlpSNQyLDmKVhVp8CvEG4uLZDBRYIxTCuvo5KOehMSCl5Sdpm
	z4dnrZFcyLHQNGBLDvR/oeBI0zyBxrofswtdZfJY277wiJLXHJYN0E1BBJPKSeDN
	mHqjhJmXb9fquCZeaJcVz1ji6vaQ8YhlwqogvHHP7JBLGK+HtCigJ/tO3fM47VTS
	A==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94jjhrg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 02:52:43 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BM7qgxP004687
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 02:52:42 -0500
Received: from ASHBCASHYB4.ad.analog.com (10.64.17.132) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 02:52:42 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB4.ad.analog.com (10.64.17.132) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 02:52:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 02:52:42 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BM7qS1I031798;
	Tue, 22 Dec 2026 02:52:36 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH v2 2/2] iio: adc: max40080: add triggered buffer support
Date: Tue, 22 Dec 2026 09:52:20 +0200
Message-ID: <20261222075220.294452-3-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222075220.294452-1-stefan.popa@analog.com>
References: <20261222075220.294452-1-stefan.popa@analog.com>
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
X-Proofpoint-GUID: mh7F7On3G6FTC1I_FSW3Ihvnt6Uw0Y5j
X-Proofpoint-ORIG-GUID: mh7F7On3G6FTC1I_FSW3Ihvnt6Uw0Y5j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXwMXu1wf2x4Wi
 34UWghOPb3K9M+81cYNsij6vu11j8uCIWA1RM5GlrBoEmn2Vzk1ru2Nwgx6AuLlpaoan6+NyTN7
 2XDfWO4GODANNWCqukItH4rQmSOnw1sNYUEU1N00BBn7WiYvWOtvmXHwbKWJWaVCPu1T5CaFwEj
 JBj+jdN3k6nyDo8j/eZEW6r7IJDXEuXDUnEJsDcbGxHvyy9FYe3F4HM6cjjOAv9aU6WooANpk5w
 GuVQbe8WWolWDyAqveNCJpkGl5wZ8Vpa+r/fkYQ/nuOCjaKAIF3h94hv9z3YswB0YV8P3O1Z0ix
 ztoLHS88+SyUxE3FG7ErAVJG4txEbbWbmkK0c5HtfJjf9WHVhx+42dzBUK5iEJSnPNR7Ii+Jia0
 3KCu5cZ5mDTVf7ielQdRyibWoQXEyhboKmbDOPPVrzz2WZohoQqJ3q3Oo7EHHOqsK72iAXNpazE
 zM4C+deRVJ9AA0FPLhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXyKGmwlEHcvE6
 zkODpU2MpWp88c+NTlsTPg9pbXmEFK+H3WpGLEty1nCIj0SkHnYrJPQZJjkpQ+EQ/dGL6Z15gGn
 6E6lynl8ljJrq9zJi1J9Gc+OoDCybDrxhOrSmRgogYkaIk8li9/a
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b2a2c4b cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8 a=bP_O8t3dF9afmC6kfcYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

Add a triggered buffer with the current, the voltage and a timestamp.

On each trigger the driver starts one single measurement and pushes
the resulting current/voltage pair, the same way a direct read does.
One measurement always converts both, so both are captured on every
trigger and the core demultiplexes the enabled channels.

Reading a raw value, and changing the current range or the
oversampling ratio, return -EBUSY while the buffer is enabled.

The sample rate is limited by the I2C transfers and the conversion
time. Measured on a ZynqMP based board with a trigger faster than the
device, the buffer delivers 136, 131 and 41 samples per second with an
oversampling ratio of 1, 8 and 128.

The device's own 64-entry FIFO with its ALERT_ interrupt is not used
here.

Signed-off-by: Stefan Popa <stefan.popa@analog.com>
---
Changes in v2:
- Drop the unrelated conversion of the channel type test in read_raw()
  to a switch; only the direct mode claim is added there now (Nuno).

 drivers/iio/adc/Kconfig    |  2 +
 drivers/iio/adc/max40080.c | 85 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 86 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 560f7c16d84f..a74610769745 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1199,6 +1199,8 @@ config MAX34417
 config MAX40080
 	tristate "Analog Devices MAX40080 Current Sense Amplifier"
 	depends on I2C
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the Analog Devices MAX40080
 	  bidirectional current-sense amplifier with a 12-bit ADC and an I2C
diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
index 932c20b0cd0a..e311c66735a8 100644
--- a/drivers/iio/adc/max40080.c
+++ b/drivers/iio/adc/max40080.c
@@ -12,6 +12,7 @@
 #include <linux/bitops.h>
 #include <linux/cleanup.h>
 #include <linux/i2c.h>
+#include <linux/interrupt.h>
 #include <linux/iopoll.h>
 #include <linux/math64.h>
 #include <linux/module.h>
@@ -23,7 +24,11 @@
 
 #include <asm/byteorder.h>
 
+#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/trigger.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #define MAX40080_REG_CFG		0x00
 #define  MAX40080_CFG_MODE_MSK		GENMASK(2, 0)
@@ -292,7 +297,11 @@ static int max40080_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
 		if (chan->type == IIO_CURRENT) {
 			ret = max40080_get_current(st, val);
 			if (ret)
@@ -303,6 +312,7 @@ static int max40080_read_raw(struct iio_dev *indio_dev,
 				return ret;
 		}
 		return IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->type == IIO_CURRENT) {
 			/*
@@ -338,6 +348,11 @@ static int max40080_write_raw(struct iio_dev *indio_dev,
 {
 	struct max40080_state *st = iio_priv(indio_dev);
 
+	/* The range and the averaging must not change during a capture. */
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
 	guard(mutex)(&st->lock);
 
 	switch (mask) {
@@ -425,11 +440,24 @@ static const struct iio_info max40080_info = {
 	.debugfs_reg_access = &max40080_reg_access,
 };
 
+enum max40080_scan_index {
+	MAX40080_SCAN_CURRENT,
+	MAX40080_SCAN_VOLTAGE,
+	MAX40080_SCAN_TIMESTAMP,
+};
+
 static const struct iio_chan_spec max40080_channels[] = {
 	{
 		.type = IIO_CURRENT,
 		.indexed = 1,
 		.channel = 0,
+		.scan_index = MAX40080_SCAN_CURRENT,
+		.scan_type = {
+			.sign = 's',
+			.realbits = MAX40080_IV_I_SIGN_BIT + 1,
+			.storagebits = 16,
+			.endianness = IIO_CPU,
+		},
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
 		.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
@@ -441,14 +469,62 @@ static const struct iio_chan_spec max40080_channels[] = {
 		.type = IIO_VOLTAGE,
 		.indexed = 1,
 		.channel = 0,
+		.scan_index = MAX40080_SCAN_VOLTAGE,
+		.scan_type = {
+			.sign = 's',
+			.realbits = MAX40080_IV_V_SIGN_BIT + 1,
+			.storagebits = 16,
+			.endianness = IIO_CPU,
+		},
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
 		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),
 		.info_mask_shared_by_all_available =
 			BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO),
 	},
+	IIO_CHAN_SOFT_TIMESTAMP(MAX40080_SCAN_TIMESTAMP),
+};
+
+/*
+ * One measurement always converts both the current and the voltage, so both
+ * are captured on every trigger and the core hands out the enabled ones.
+ */
+static const unsigned long max40080_scan_masks[] = {
+	BIT(MAX40080_SCAN_CURRENT) | BIT(MAX40080_SCAN_VOLTAGE),
+	0
 };
 
+/* One single measurement per trigger: a matched current/voltage pair. */
+static irqreturn_t max40080_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct max40080_state *st = iio_priv(indio_dev);
+	struct {
+		s16 current_raw;
+		s16 voltage_raw;
+		aligned_s64 timestamp;
+	} scan = { };
+	u32 iv;
+	int ret;
+
+	ret = max40080_read_iv(st, &iv);
+	if (ret)
+		goto out;
+
+	scan.current_raw = sign_extend32(FIELD_GET(MAX40080_IV_I_MSK, iv),
+					 MAX40080_IV_I_SIGN_BIT);
+	scan.voltage_raw = sign_extend32(FIELD_GET(MAX40080_IV_V_MSK, iv),
+					 MAX40080_IV_V_SIGN_BIT);
+
+	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan),
+				    pf->timestamp);
+out:
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
 /*
  * Configure the device from the cached state. The device powers up in standby
  * with PEC enabled (CFG POR = 0x0060), so PEC is kept enabled throughout.
@@ -545,11 +621,18 @@ static int max40080_probe(struct i2c_client *client)
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = max40080_channels;
 	indio_dev->num_channels = ARRAY_SIZE(max40080_channels);
+	indio_dev->available_scan_masks = max40080_scan_masks;
 
 	ret = max40080_init(st);
 	if (ret)
 		return ret;
 
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev,
+					      iio_pollfunc_store_time,
+					      max40080_trigger_handler, NULL);
+	if (ret)
+		return ret;
+
 	return devm_iio_device_register(dev, indio_dev);
 }
 
-- 
2.53.0

