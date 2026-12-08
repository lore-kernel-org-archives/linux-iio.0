Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730965;
	b=Ktfs2YZfu+aIaeOdY4qsNfV//wF8PuT0Y6n9N17HIjRtjIEE+qudo580Q52jQJFRWUtl
	 gd+7l+AYisXHW11nXzAfcyOZnuqnEzVK9Alwxd1kmyJNlp25T9f2ymdXfcxFV3bHkVSW1
	 RQfS6CSsTbgUxmU2ZKnrwCIJF1qF5mPCRrrtV7bDbba76jWlfJCRFYWTpBxAAN/AwnVA2
	 /xSPR7fJETHNyibCc3bI47Ed4wwmUI5RgqEfrFCT1POt/4MHPRV/sWMtRKAu7N9Hz7lwL
	 ZwUlg8Ca9C3HWkliC+qfffsjaJToSIWUO+bTBFeqSZYupVHmjeWQzScnNGLAYZRCs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=evwnZbyfZcWY/kjiCuvtZrxSaQMzLlCcDxnfnljON1A=;
	b=ZLtPmN99iqIZuyMFWjU3F+QIRSPeVj27/t4Brg5OUBxuRTOsi/NMdo7F5RBB8F4PCkjh
	 WFPjpKi9k6zKsY83fiUHj23VYfgAUj56ZDX/XDVHAxVHKsY4n9PO5C7R/odso81Zm4vzI
	 P2brSGFNsxRs3OzPFdZoYavZLNDLpQblyYpatQ+Y+SjDSNljHzmNN3k4KPSQEDOIgHvmv
	 1pMuzm4momJEN+NQz3C5XCGB4h/vE/PGVtg9nv5TNRExzPA0Ik7Dl1GiinocHXLJCgaTJ
	 yAtzLzM3aPYC862h4M4dS70GaWjvFmx9UddWQV/e6zOJqtxp13c37LVTIro19PJyOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XqmjwCjb;
	arc=none smtp.remote-ip=209.85.208.199
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com [209.85.208.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC88606A33B
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC88606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XqmjwCjb
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3acf056c220so21984651fa.3
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 03:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730962; x=1797335762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=evwnZbyfZcWY/kjiCuvtZrxSaQMzLlCcDxnfnljON1A=;
        b=XqmjwCjbLsDHfXTm5uByFmpywkfq5fWoWF9G669YGIKmPbbNRMPx6+fNY3/gw6uqnz
         auKP/Mi+C/glbGs+gJCqfrWabObEjqkop4Las3eQTtWq/0KhrAtpWkUlho58ezol10Xp
         4nLmdP3fywTdFG1B8iPc1TUbinjd7mo+7zOweFkcYAJHQYvR9TGW7tr+Hin+grPBbcmi
         OgFALre2EqA2qvepEDZi5UTm8kHY4HZomj3tZ9I6YAg0hHssINkYFzyUit/UYI8Eg6Ve
         RAEtt31dK/ZTQLJbN0Ecy8FODF29JJ67CWwtcHnuG75LXkduGVC4S1dJSs0aOgeJXKAD
         eLoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730962; x=1797335762;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evwnZbyfZcWY/kjiCuvtZrxSaQMzLlCcDxnfnljON1A=;
        b=GXQ6oCMTlfwwHnON2wZDc1aR9cEAGB0S5RlQdHwMTErfbmc4yDRs92AYKldeix9cgI
         2D3Xxd79O+24k5J6qY9XEBHsg/frkU0ZSTllyJgtrhLX1v3Re8qKVbhVxEW2TVq4eyzX
         vUxqHmhHHd/NWe9bye5VTWskBWy6C0vTBSyKAIvU7tAdEtYDy/7Cnsi7QP3bCvpzIfvL
         JCMwWJL6zmYOjvZ6zEu2qpt4ttKn8gEjyj2yRRN59S8LIUJA0FWQuWbS2FFVsegmNnME
         a/WQFRygXM/b7XcEuYzdy6X5QtB77K3iK8s99sKn8zc1zcPRGqhHSkB21F/qugLVJmjK
         fThQ==
X-Forwarded-Encrypted: i=1; AL+hErG8dBImcDMuMiB3+cg/QF7hiACB0ZDlKcv425Qkf/0K/VH/s/vAxWxcELyOGbKGC7SQKXHVHbO9QDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeoRlj4B9jA+gb6pGFjkYZfTb4NssHePujIV5jek43ypxbzFPy
	OV4e+otfDjzkkEN7DZXOrwYeQSQcJbSzy2k+11NpHRe/EW1UIt8jP/LwF5NQGixQT9W3PGtLAnx
	A3xMqdmJFnw==
X-Received: from ljky13.prod.google.com ([2002:a2e:b00d:0:b0:3b0:3370:b7f6])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:651c:31d2:b0:3b0:121c:8d48
 with SMTP id 38308e7fff4ca-3b0121c8fb4mr21570781fa.29.1796730962172; Tue, 08
 Dec 2026 03:56:02 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:55 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-2-dbalint@google.com>
Subject: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add the ChromeOS EC On-Device Power Monitoring (ODPM) driver to read
onboard power-monitoring ADCs (such as PAC194x) wired through the EC.

The driver interfaces with the EC via the existing EC_CMD_PWRMON host
command API and EC_MKBP_EVENT_PWRMON events to start/stop accumulation,
latch ADC accumulators, and expose cumulative per-rail energy through
IIO energy channels and a triggered buffer.

The driver is intentionally buffer-only (no single-shot RAW reads), as
EC_PWRMON_LATCH snapshots all rails simultaneously into a timestamped
frame.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 MAINTAINERS                      |   7 +
 drivers/iio/adc/Kconfig          |  13 ++
 drivers/iio/adc/Makefile         |   1 +
 drivers/iio/adc/cros_ec_pwrmon.c | 366 +++++++++++++++++++++++++++++++
 4 files changed, 387 insertions(+)
 create mode 100644 drivers/iio/adc/cros_ec_pwrmon.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..c58e3943cfdc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6335,6 +6335,13 @@ M:	Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
 S:	Maintained
 F:	drivers/leds/leds-cros_ec.c
=20
+CHROMEOS EC POWER MONITORING
+M:	Daniel Balint <dbalint@google.com>
+L:	chrome-platform@lists.linux.dev
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	drivers/iio/adc/cros_ec_pwrmon.c
+
 CHROMEOS EC SUBDRIVERS
 M:	Benson Leung <bleung@chromium.org>
 R:	Guenter Roeck <groeck@chromium.org>
diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8ee4dd9..9b98c28fe346 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -743,6 +743,19 @@ config CPCAP_ADC
 	  This driver can also be built as a module. If so, the module will be
 	  called cpcap-adc.
=20
+config CROS_EC_PWRMON
+	tristate "ChromeOS EC Power Monitor Driver"
+	depends on MFD_CROS_EC_DEV
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
+	default MFD_CROS_EC_DEV
+	help
+	  Say yes here to build support for the ChromeOS EC On-Device Power
+	  Monitoring (ODPM) driver.
+
+	  To compile this driver as a module, choose M here: the module will be
+	  called cros_ec_pwrmon.
+
 config DA9150_GPADC
 	tristate "Dialog DA9150 GPADC driver support"
 	depends on MFD_DA9150
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 9e82c21dbd37..2f36a3c4a68f 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -63,6 +63,7 @@ obj-$(CONFIG_BCM_IPROC_ADC) +=3D bcm_iproc_adc.o
 obj-$(CONFIG_BERLIN2_ADC) +=3D berlin2-adc.o
 obj-$(CONFIG_CC10001_ADC) +=3D cc10001_adc.o
 obj-$(CONFIG_CPCAP_ADC) +=3D cpcap-adc.o
+obj-$(CONFIG_CROS_EC_PWRMON) +=3D cros_ec_pwrmon.o
 obj-$(CONFIG_DA9150_GPADC) +=3D da9150-gpadc.o
 obj-$(CONFIG_DLN2_ADC) +=3D dln2-adc.o
 obj-$(CONFIG_ENVELOPE_DETECTOR) +=3D envelope-detector.o
diff --git a/drivers/iio/adc/cros_ec_pwrmon.c b/drivers/iio/adc/cros_ec_pwr=
mon.c
new file mode 100644
index 000000000000..7cf2561d75fd
--- /dev/null
+++ b/drivers/iio/adc/cros_ec_pwrmon.c
@@ -0,0 +1,366 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ChromeOS EC Power Monitor Driver
+ *
+ * Copyright (c) 2026 Google Inc.
+ */
+
+#include <linux/cleanup.h>
+#include <linux/completion.h>
+#include <linux/device.h>
+#include <linux/iio/buffer.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_data/cros_ec_commands.h>
+#include <linux/platform_data/cros_ec_proto.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+#include <linux/stddef.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+
+#define PWRMON_MAX_CHANNELS 64U
+#define PWRMON_MKBP_TIMEOUT_MS 1000
+
+struct cros_ec_pwrmon_chan {
+	u64 accumulated_energy;
+	s64 latched_power;
+	bool valid;
+	char name[sizeof_field(struct pwrmon_dump_info, channel_name)];
+};
+
+struct cros_ec_pwrmon_state {
+	struct device *dev;
+	struct cros_ec_dev *ec_dev;
+	/* Protects MKBP event results and collection state */
+	spinlock_t event_lock;
+	struct notifier_block notifier;
+	struct completion comp;
+	struct cros_ec_pwrmon_chan *chans;
+	unsigned int num_channels;
+	unsigned int results_received;
+	bool collecting;
+	u64 last_time_ms;
+	IIO_DECLARE_BUFFER_WITH_TS(u64, scan, PWRMON_MAX_CHANNELS);
+};
+
+/*
+ * MKBP event handler -- called once per channel event from the EC.
+ */
+static int cros_ec_pwrmon_notify(struct notifier_block *nb,
+				 unsigned long queued_during_suspend,
+				 void *data)
+{
+	struct cros_ec_pwrmon_state *st =3D
+		container_of(nb, struct cros_ec_pwrmon_state, notifier);
+	struct cros_ec_device *cros_ec =3D st->ec_dev->ec_dev;
+	s64 val;
+	u8 ch;
+
+	if (cros_ec->event_data.event_type !=3D EC_MKBP_EVENT_PWRMON)
+		return NOTIFY_DONE;
+
+	if (cros_ec->event_size < sizeof(cros_ec->event_data.data.pwrmon_data))
+		return NOTIFY_OK;
+
+	ch =3D cros_ec->event_data.data.pwrmon_data.channel_id;
+	val =3D get_unaligned_le64(&cros_ec->event_data.data.pwrmon_data.value);
+
+	guard(spinlock)(&st->event_lock);
+
+	if (!st->collecting)
+		return NOTIFY_OK;
+
+	if (ch < st->num_channels && !st->chans[ch].valid) {
+		st->chans[ch].latched_power =3D val;
+		st->chans[ch].valid =3D true;
+		st->results_received++;
+		if (st->results_received =3D=3D st->num_channels)
+			complete(&st->comp);
+	}
+
+	return NOTIFY_OK;
+}
+
+static int cros_ec_pwrmon_latch(struct iio_dev *indio_dev, s64 *timestamp_=
ns)
+{
+	struct cros_ec_pwrmon_state *st =3D iio_priv(indio_dev);
+	struct cros_ec_dev *ec_dev =3D st->ec_dev;
+	struct cros_ec_device *cros_ec =3D ec_dev->ec_dev;
+	const struct ec_params_pwrmon params =3D {
+		.cmd =3D EC_PWRMON_LATCH,
+	};
+	unsigned int received;
+	u64 current_time_ms;
+	u64 duration_ms;
+	int ret;
+
+	/* Reset results and prepare for MKBP events */
+	scoped_guard(spinlock, &st->event_lock) {
+		for (unsigned int i =3D 0; i < st->num_channels; i++)
+			st->chans[i].valid =3D false;
+		st->results_received =3D 0;
+		reinit_completion(&st->comp);
+		st->collecting =3D true;
+	}
+
+	/* Latch all PACs -- this also triggers async MKBP delivery. */
+	ret =3D cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
+			  &params, sizeof(params), NULL, 0);
+	if (ret < 0) {
+		scoped_guard(spinlock, &st->event_lock)
+			st->collecting =3D false;
+		dev_warn(st->dev, "Failed to latch PAC accumulators: %d\n", ret);
+		return ret;
+	}
+
+	current_time_ms =3D ktime_to_ms(ktime_get_boottime());
+	*timestamp_ns =3D iio_get_time_ns(indio_dev);
+
+	/* Wait for all MKBP events to arrive from the EC */
+	ret =3D wait_for_completion_timeout(&st->comp,
+					  msecs_to_jiffies(PWRMON_MKBP_TIMEOUT_MS));
+
+	scoped_guard(spinlock, &st->event_lock) {
+		st->collecting =3D false;
+		received =3D st->results_received;
+	}
+
+	duration_ms =3D current_time_ms - st->last_time_ms;
+	st->last_time_ms =3D current_time_ms;
+
+	if (!ret) {
+		dev_warn(st->dev,
+			 "Timed out waiting for PWRMON MKBP data (received %u/%u)\n",
+			 received, st->num_channels);
+		return -ETIMEDOUT;
+	}
+
+	for (unsigned int i =3D 0; i < st->num_channels; i++) {
+		/* The EC reports average power in microwatts over the latch window. */
+		if (st->chans[i].latched_power <=3D 0)
+			continue;
+
+		/* Cumulative energy in microjoules; intentionally never reset */
+		st->chans[i].accumulated_energy +=3D
+			mul_u64_u64_div_u64(st->chans[i].latched_power,
+					    duration_ms, MSEC_PER_SEC);
+	}
+
+	return 0;
+}
+
+static irqreturn_t cros_ec_pwrmon_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf =3D p;
+	struct iio_dev *indio_dev =3D pf->indio_dev;
+	struct cros_ec_pwrmon_state *st =3D iio_priv(indio_dev);
+	unsigned int bit, j =3D 0;
+	s64 timestamp_ns;
+
+	if (!cros_ec_pwrmon_latch(indio_dev, &timestamp_ns)) {
+		iio_for_each_active_channel(indio_dev, bit)
+			st->scan[j++] =3D st->chans[bit].accumulated_energy;
+
+		iio_push_to_buffers_with_ts(indio_dev, st->scan,
+					    sizeof(st->scan),
+					    timestamp_ns);
+	}
+
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
+static int cros_ec_pwrmon_read_raw(struct iio_dev *indio_dev,
+				   struct iio_chan_spec const *chan,
+				   int *val, int *val2, long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SCALE:
+		/* Raw accumulated energy is in microjoules (1e-6 J). */
+		*val =3D 0;
+		*val2 =3D 1;
+		return IIO_VAL_INT_PLUS_MICRO;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int cros_ec_pwrmon_read_label(struct iio_dev *indio_dev,
+				     struct iio_chan_spec const *chan,
+				     char *label)
+{
+	struct cros_ec_pwrmon_state *st =3D iio_priv(indio_dev);
+
+	if (!st->chans[chan->channel].name[0])
+		return -EINVAL;
+
+	return sysfs_emit(label, "%s\n", st->chans[chan->channel].name);
+}
+
+static const struct iio_info cros_ec_pwrmon_info =3D {
+	.read_raw =3D cros_ec_pwrmon_read_raw,
+	.read_label =3D cros_ec_pwrmon_read_label,
+};
+
+static void cros_ec_pwrmon_stop(void *data)
+{
+	struct cros_ec_pwrmon_state *st =3D data;
+	struct cros_ec_dev *ec_dev =3D st->ec_dev;
+	struct cros_ec_device *cros_ec =3D ec_dev->ec_dev;
+	const struct ec_params_pwrmon params =3D {
+		.cmd =3D EC_PWRMON_STOP,
+	};
+	int ret;
+
+	ret =3D cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
+			  &params, sizeof(params), NULL, 0);
+	if (ret < 0)
+		dev_warn(st->dev, "Failed to stop PACs: %d\n", ret);
+}
+
+static int cros_ec_pwrmon_probe(struct platform_device *pdev)
+{
+	struct device *dev =3D &pdev->dev;
+	struct cros_ec_dev *ec_dev =3D dev_get_drvdata(dev->parent);
+	struct cros_ec_device *cros_ec =3D ec_dev->ec_dev;
+	struct ec_params_pwrmon params;
+	struct ec_response_pwrmon resp;
+	struct cros_ec_pwrmon_state *st;
+	struct iio_chan_spec *iio_chans;
+	struct iio_dev *indio_dev;
+	int ret;
+
+	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*st));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	st =3D iio_priv(indio_dev);
+	st->dev =3D dev;
+	st->ec_dev =3D ec_dev;
+
+	spin_lock_init(&st->event_lock);
+	init_completion(&st->comp);
+
+	/* Start power accumulators */
+	params =3D (struct ec_params_pwrmon) {
+		.cmd =3D EC_PWRMON_START,
+	};
+	ret =3D cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
+			  &params, sizeof(params), NULL, 0);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to start PACs\n");
+	st->last_time_ms =3D ktime_to_ms(ktime_get_boottime());
+
+	ret =3D devm_add_action_or_reset(dev, cros_ec_pwrmon_stop, st);
+	if (ret)
+		return ret;
+
+	/* Get Channel Count */
+	params =3D (struct ec_params_pwrmon) {
+		.cmd =3D EC_PWRMON_GET_CHANNEL_COUNT,
+	};
+	ret =3D cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
+			  &params, sizeof(params), &resp, sizeof(resp));
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "Failed to get channel count\n");
+
+	st->num_channels =3D min(resp.channel_count, PWRMON_MAX_CHANNELS);
+	if (!st->num_channels)
+		return dev_err_probe(dev, -ENODEV, "No power monitor channels\n");
+
+	st->chans =3D devm_kzalloc_objs(dev, *st->chans, st->num_channels);
+	if (!st->chans)
+		return -ENOMEM;
+
+	iio_chans =3D devm_kzalloc_objs(dev, *iio_chans, st->num_channels + 1);
+	if (!iio_chans)
+		return -ENOMEM;
+
+	/* Get Dump Info (Names) */
+	for (unsigned int i =3D 0; i < st->num_channels; i++) {
+		iio_chans[i] =3D (struct iio_chan_spec) {
+			.type =3D IIO_ENERGY,
+			.indexed =3D 1,
+			.channel =3D i,
+			.info_mask_shared_by_type =3D BIT(IIO_CHAN_INFO_SCALE),
+			.scan_index =3D i,
+			.scan_type =3D {
+				.sign =3D 'u',
+				.realbits =3D 64,
+				.storagebits =3D 64,
+				.endianness =3D IIO_CPU,
+			},
+		};
+
+		params =3D (struct ec_params_pwrmon) {
+			.cmd =3D EC_PWRMON_DUMP_INFO,
+			.channel_id =3D i,
+		};
+		ret =3D cros_ec_cmd(cros_ec, 0,
+				  EC_CMD_PWRMON + ec_dev->cmd_offset,
+				  &params, sizeof(params), &resp, sizeof(resp));
+		if (ret < 0) {
+			dev_warn(dev, "Failed to get dump info for channel %u: %d\n",
+				 i, ret);
+			continue;
+		}
+		strscpy(st->chans[i].name, resp.dump_info.channel_name,
+			sizeof(st->chans[i].name));
+	}
+	iio_chans[st->num_channels] =3D IIO_CHAN_SOFT_TIMESTAMP(st->num_channels)=
;
+
+	indio_dev->name =3D "cros-ec-pwrmon";
+	indio_dev->info =3D &cros_ec_pwrmon_info;
+	indio_dev->channels =3D iio_chans;
+	indio_dev->num_channels =3D st->num_channels + 1;
+
+	ret =3D iio_device_set_clock(indio_dev, CLOCK_BOOTTIME);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to set timestamp clock\n");
+
+	/* Register MKBP event notifier */
+	st->notifier.notifier_call =3D cros_ec_pwrmon_notify;
+	ret =3D devm_blocking_notifier_chain_register(dev,
+						    &cros_ec->event_notifier,
+						    &st->notifier);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register notifier\n");
+
+	ret =3D devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
+					      cros_ec_pwrmon_trigger_handler,
+					      NULL);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to setup triggered buffer\n");
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static const struct platform_device_id cros_ec_pwrmon_id[] =3D {
+	{ .name =3D "cros-ec-pwrmon" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, cros_ec_pwrmon_id);
+
+static struct platform_driver cros_ec_pwrmon_driver =3D {
+	.driver =3D {
+		.name =3D "cros-ec-pwrmon",
+	},
+	.probe =3D cros_ec_pwrmon_probe,
+	.id_table =3D cros_ec_pwrmon_id,
+};
+module_platform_driver(cros_ec_pwrmon_driver);
+
+MODULE_AUTHOR("Daniel Balint <dbalint@google.com>");
+MODULE_DESCRIPTION("ChromeOS EC Power Monitor Driver");
+MODULE_LICENSE("GPL");
--=20
2.56.1.987.g2ec0ab4260-goog

