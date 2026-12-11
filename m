Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987675;
	b=tmvWqalVyzo8eA27Ry82/4wZkctlAy4TZ7xB/TTonatYftXE4wskzaPwsRU6agGHDFxs
	 0t5FfKM/e7o3DN2nIhLErHZThW+Bm2NIgcSBiR2vwBkLxtp0vXe6Bf7A/G0YgqZ7KCJcp
	 9B7aTnwB3VcDQND+yARuzlRATX/p2u6y1bNPGLA0gzSMbUyCLDvXkuBY93EVJMcFjRZbF
	 rpkDFqeDnYvSzszSrmnPQjKyQblpv/8eDf49UD1yN0hCU0op4zHBVOXuTAzOBWHfvxyDr
	 0bf9c1FLoPMhy+yUkSsiUp8VuAj1hidNQPTDD6cuKAbvsWUfN59cNxJQC70JuBa7SSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987675;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ESzibLimtwP+h6TIMgK+6kmCeWQWyCxD5cELMTugzc=;
	b=i8EJbEIvb3W8XSjWmVigF8yfTbfR1x6dlvh7SXCCA1P9OgHFOMqKko+nlnTTxDIzreSQ
	 uHpmWn/Zap67XF8mOhAcMCnSHi2TxZXBsfztHru0t6AxVVMLcrqOZh/rH/WwGoQacsdPf
	 ckjrjGDIBNWsvsmUURgPZ+0/xQS4KZ8lrUAbwTAXpCo4bK0/QaDSQxCXLr6SBoA67UWJu
	 r/lxNmsH272GgQO2+tGyrwkXp3hum0mX709RTIJuy2673oOuDE2om2bs7svv3aelLv9gu
	 SKj/6HHhwt0bdbQM4zkV8QGRI0Is6wgxgq21Xd8PHwoDdsHvbMayFRnoUazWEhWoDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=plDBZvKP;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=nItV5yEK;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4944E606A680;
	Fri, 11 Dec 2026 11:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4944E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=plDBZvKP;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=nItV5yEK
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nIGw2683384;
	Fri, 11 Dec 2026 06:14:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=3ESzibLimtwP+h6TIMgK+6kmCeWQWyCxD5cELMTugzc=; b=plDBZvK
	PLORP+bRe0Py/V1xFz2pRGsww42l1HVAhLsj5x03StqijHS+o2Vi+B4u1AMQrRE4
	ZcFwA3aKoefnqg5qw+883QlaY9S2V5Din+xKvhxjyYzgEFG997/RWNwJLxSMrCof
	csq1mt9iwnirvhcQrKjY5AVE/GtvBTgqVmT7APBcQMeUynF8faB4Zfj3TnOmH+hd
	d47p1fyb4UzcXVVHhgv+rbDI0WWRtm/HButoFwIyvVhY0/Ke8kmnXlpEdyVh3/rP
	KScts7M7vQnRQpNzeLbdAiIXGsWqOFgdOmxpd6szMTrEdC4gwELaTFMh2Zi3C845
	/CheHL3c2+OU4Pw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=3ESzi
	bLimtwP+h6TIMgK+6kmCeWQWyCxD5cELMTugzc=; b=nItV5yEKy+vVqQJtcDD9G
	bZvEZScAZzLIvtifi9t2ATsD2XDyh88N/PvCyjPOHDrx5EgnzeG5xNWJu9t/i9qS
	r2rpAvXVfzTCrdakVJdjoD7fROOjQM45UZ7/qrIEPLASHm2LJQQagEYigRrRwA3u
	hWGFzJMxIprvCh/osKFkmoyk20AXDXz29o/p42re7NICNIn85cVpORY0jJYVXzDE
	J45DfkmnE5aZ5wZ3X2C3i0joXaza3uuhybMYepnp+2fRp9YzGopFM5658B9AnLMv
	KGrpQiIAIVLLeYxxSrbIxLMBsy0RJ7JNTD+RL/zs5ivDkTdqF3Z8z8heDnp4Alp4
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jg7fs2711-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:14:31 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BBBEURV056367
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 06:14:30 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 06:14:30 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 11 Dec 2026 06:14:30 -0500
Received: from HYB-JRXo5UEs61B.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BBBEA8q032674;
	Fri, 11 Dec 2026 06:14:24 -0500
From: Stefan Popa <stefan.popa@analog.com>
To: <jic23@kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
        <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Stefan Popa <stefan.popa@analog.com>
Subject: [PATCH 2/2] iio: adc: max40080: add triggered buffer support
Date: Fri, 11 Dec 2026 13:14:03 +0200
Message-ID: <20261211111403.442252-3-stefan.popa@analog.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211111403.442252-1-stefan.popa@analog.com>
References: <20261211111403.442252-1-stefan.popa@analog.com>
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
X-Authority-Analysis: v=2.4 cv=Ccydd7rl c=1 sm=1 tr=0 ts=6b1bdb17 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=N--XFCr6TIEc_64PeIT2:22 a=gAnH3GRIAAAA:8 a=bP_O8t3dF9afmC6kfcYA:9
X-Proofpoint-ORIG-GUID: BjT3cjWc3gYT8bPBwOLYOemPWw0nCm97
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX6R+vv5AzvUB2
 73Y++tQQ2cE09dd8U4byhAgIrV8wRgyfHJyZKYOQpWxxdOMF3gvyWu06bX/x2WHVMLegemjpJH2
 DK068AjlKFSeZU9F5txIiyg8yOb3PnzdOERvYhNJb67WXxgVRQGo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX3U/nGX+lWJvH
 j3sXaDvA4ywXJ5PlJLUZy22l+e9fERm7Dz1cvgU2eWPQAVdotg1lvCV/brgoMxr4RGj+stC2h30
 fyXV9UusrEmg8NWjoh3K5sOlfYMdC8SS/9EdGOEN2ea3ezHvMxapzMONXukR46jOBnMoHCIFCO/
 dYMOH7x6RCP6ZpauaJodVcsLXKEAG3eUmTRirNMNFAM81iZ2Qp8MXdbFOBd1YMKYAzNHIs/0yUe
 0MVksZvyHSwKpRxqgO6g+5RoB/PaanZUhu1jEWW6lsK2KPjoZ0kvQX6yyGkWsIoe+XKrjrkt8HQ
 QZXMV8/j7lpZWwwZOXlyIauYQYh/6lHlWnAuhENzkov+fowGzgI3rE8cIaEvZRCztRPJ8KYCj8p
 Dixe2i22gVE9+EB/nLteSJzmnole+h/idrhrCLTmlzrcj3Mvp09yf0UnOpb5Tpwtq/oVvs9SOzO
 +5F6X0d21By9YqiTdsg==
X-Proofpoint-GUID: BjT3cjWc3gYT8bPBwOLYOemPWw0nCm97
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0
 suspectscore=0 malwarescore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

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
 drivers/iio/adc/Kconfig    |   2 +
 drivers/iio/adc/max40080.c | 101 ++++++++++++++++++++++++++++++++++---
 2 files changed, 96 insertions(+), 7 deletions(-)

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
index 21a282a7508c..19ba2fc3bb57 100644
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
@@ -292,17 +297,26 @@ static int max40080_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
-		if (chan->type == IIO_CURRENT) {
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
+		switch (chan->type) {
+		case IIO_CURRENT:
 			ret = max40080_get_current(st, val);
-			if (ret)
-				return ret;
-		} else if (chan->type == IIO_VOLTAGE) {
+			break;
+		case IIO_VOLTAGE:
 			ret = max40080_get_voltage(st, val);
-			if (ret)
-				return ret;
+			break;
+		default:
+			return -EINVAL;
 		}
+		if (ret)
+			return ret;
+
 		return IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		if (chan->type == IIO_CURRENT) {
 			/*
@@ -338,6 +352,11 @@ static int max40080_write_raw(struct iio_dev *indio_dev,
 {
 	struct max40080_state *st = iio_priv(indio_dev);
 
+	/* The range and the averaging must not change during a capture. */
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
 	guard(mutex)(&st->lock);
 
 	switch (mask) {
@@ -425,11 +444,24 @@ static const struct iio_info max40080_info = {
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
@@ -441,14 +473,62 @@ static const struct iio_chan_spec max40080_channels[] = {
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
 };
 
+/*
+ * One measurement always converts both the current and the voltage, so both
+ * are captured on every trigger and the core hands out the enabled ones.
+ */
+static const unsigned long max40080_scan_masks[] = {
+	BIT(MAX40080_SCAN_CURRENT) | BIT(MAX40080_SCAN_VOLTAGE),
+	0
+};
+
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
@@ -545,11 +625,18 @@ static int max40080_probe(struct i2c_client *client)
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

