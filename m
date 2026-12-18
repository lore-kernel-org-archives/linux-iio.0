Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619600;
	b=OqsGcDyDDSvJoQ9Iv8DIpQmYeTFicN1MBAo+ZTXpjzsFZN8xpQFP2GOrr4tYpFr/sg8G
	 8hnx8Jc/ybddNDidq8f7ssmh20JkiohJLVwYZlwai+Kzgb/oIhCKnt1edzEdyXrYjUiIT
	 p//JYPVRH6yMX75UyKVfef4q/PCJyDHO1oK0EzLP3v6qzmO9tNldF3SJEdqKCquQpGxsC
	 2IeWmxdlQXEzs3QRsun9enCjgFzU0Cxs8sOpxjlMKMKW7/jqIr4cIf+Tb/iCJERwREi+k
	 MiFk9oEmM/imp/P1MbwzsGAZvXlslnAY3vzGrCSErXVFjShFS64R/H3TklNMhZk3nWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619600;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=GSly80UMvLbn31houcwHQ4a6DtXmHg0CVi/s+KuVDXA=;
	b=db459s/v6elo6xXJKPamjTaOpK0qMU1fsFuIhIH0MoRl/f9QUa5u8EouYL2W6EpDtVu2
	 nUKUGJKRWbg1GEHLKDf+5rhmLIl080UTiSSNbqhLObVl0TZrhV1xrDSDvwNW4mVAc86VR
	 aSLIY3LOdgTS8fmJOzB2s1MUBjDE3fEn2AmhZY87iQqka8gcGuf3UuRgdeI+HULEiVd7H
	 Drd67lN2HE+A6fhAAeiSWznhS7LAip7YrUxq8pOjHKwtu/8YtNtXsmCNA9RG2DW5sBhor
	 Oie64DGdlL2NBTz+nEcbxl6MGfLLWx5fr9WcvRbeKHqz2JT2gJgHKJC9dwCwCMkq87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CBQ6E2s0;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0C1606A683
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 18:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0C1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CBQ6E2s0
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id eavDxAe9SV16IecyUxMseK; Fri, 18 Dec 2026 18:46:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecyTxCjnYhDA5ecyUxIgFQ; Fri, 18 Dec 2026 18:46:38 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b257f8e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=CkA_TfujtC_ozeAYg7IA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=GSly80UMvLbn31houcwHQ4a6DtXmHg0CVi/s+KuVDXA=; b=CBQ6E2s00pQ7
	3b+wx4KdPA9eZfd2vGSwp+iH+4SHRL2WXZGRGTeXUB8vrOpoOO+QqTwjX6t8KP0eurfr6aXilzIRv
	vVRibmX1sidCgim3mjsPZJNLGp1RguPKQpk+O8XU0Y+KMDgqdPsenob5tyGbzuOZnRDBL2vb+h5b0
	amZnDYep273KUL9SA9pMwOhzMQ7w1MT+VQUiDC8Z0zw1wf5kgA6GP7itFCaCrB0izTxkPQndB2OTc
	9UEIZyZujt072ofd5K3Dz6ZlUHSR1fGlCIUhcD+85t5k4N43r9Z+GGwh8y7OCh5hi0LmgbbEEfsBw
	v4Jw/U+hIq0JR66x23iRzw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56574 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecyT-00000001aMi-14nd;
	Sat, 19 Dec 2026 00:16:37 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>
Subject: [RFC/RFT PATCH 3/3] hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)
Date: Fri, 18 Dec 2026 10:46:30 -0800
Message-ID: <20261218184630.3957362-4-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xecyT-00000001aMi-14nd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56574
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 41
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPC3DQ9TijQyZepZVvjVfbKfO6yH3PQq2/ko+sxB5F7eIAoNxyVdJ4Jer1KXAPqbN0I/zP0R0YxBYaFhbeLhJmN5HnR+z0F1iNhS8eikpkGlay+wR0lu
 /I1JmZrCm7QUFF+TIJpjt1nPN772sRe0GRdq1E1h1A1O6ZlQ9UzvgdRFirgIEkmmEjv6yy6w/g1qBzEiXaXSqZv+FHW78yA2oT7BDEMHLAXGARU0Ag1cHpPZ

Introduce HWMON_C_REGISTER_IIO and CONFIG_HWMON_IIO to allow hardware
monitoring drivers using the with-info API to automatically register
with the Industrial I/O (IIO) subsystem, analogous to HWMON_C_REGISTER_TZ
for the thermal subsystem.

When CONFIG_HWMON_IIO is enabled (selecting IIO_BUFFER and
IIO_TRIGGERED_BUFFER) and a driver sets HWMON_C_REGISTER_IIO in its
hwmon_chip configuration, drivers/hwmon/hwmon_iio.c registers a matching
IIO device attached to the parent device and tears it down via devm when
the hwmon device is unregistered.

Supported functionality includes:
- Sensor channels: hwmon_temp (IIO_TEMP), hwmon_in (IIO_VOLTAGE),
  hwmon_curr (IIO_CURRENT), hwmon_humidity (IIO_HUMIDITYRELATIVE) as
  processed channels, and hwmon_power (IIO_POWER, uW with 1/1000 scale)
  and hwmon_energy/hwmon_energy64 (IIO_ENERGY, uJ with 1/1000000 scale,
  merging split energy/energy64 descriptors) as raw+scale channels.
- Channel attributes: input, average (mean_raw), highest/lowest
  (peak_raw/trough_raw), enable (en), temp*_offset (calibbias),
  power*_average_interval (integration_time in seconds), and *_label
  (read_label), plus datasheet_name for in-kernel iio_map consumers.
- Chip attributes: update_interval_us / update_interval
  (sampling_frequency in Hz) and samples / per-type *_samples
  (oversampling_ratio).
- Events and thresholds: rising and falling thresholds with hysteresis
  converted between absolute hwmon values and relative IIO deltas (or
  passed through for power*_cap_hyst), plus alarm and fault notifications
  forwarded from hwmon_notify_event() via iio_push_event().
- Triggered buffers: automatic triggered buffer setup with a software
  timestamp channel whenever at least one channel provides input or
  average readings.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 Documentation/hwmon/hwmon-kernel-api.rst |   65 +-
 drivers/hwmon/Kconfig                    |   12 +
 drivers/hwmon/Makefile                   |    1 +
 drivers/hwmon/hwmon.h                    |   54 +
 drivers/hwmon/hwmon_core.c               |   35 +-
 drivers/hwmon/hwmon_iio.c                | 1641 ++++++++++++++++++++++
 include/linux/hwmon.h                    |    2 +
 7 files changed, 1780 insertions(+), 30 deletions(-)
 create mode 100644 drivers/hwmon/hwmon.h
 create mode 100644 drivers/hwmon/hwmon_iio.c

diff --git a/Documentation/hwmon/hwmon-kernel-api.rst b/Documentation/hwmon/hwmon-kernel-api.rst
index c3eb433a78f6..c1d4459b300b 100644
--- a/Documentation/hwmon/hwmon-kernel-api.rst
+++ b/Documentation/hwmon/hwmon-kernel-api.rst
@@ -93,17 +93,19 @@ implemented in the driver, or debugfs functions, hwmon_lock() and hwmon_unlock()
 can be used to ensure that calls to those functions are serialized. Those
 functions also support guard() and scoped_guard() variants.
 
-Drivers can call hwmon_notify_event() to notify userspace and the thermal
-subsystem when a hardware monitoring event (such as an alarm or a fault
-condition) occurs or clears. The parameters are the hwmon device, the sensor
-type, the attribute identifier associated with the event (such as
-hwmon_temp_max_alarm or hwmon_fan_fault), and the sensor channel number.
-hwmon_notify_event() generates a sysfs event (calling sysfs_notify()) and a
-udev event with the attribute name passed in the NAME environment property
-(e.g., "NAME=temp1_max_alarm"). If the event is for a temperature sensor and
-the sensor is attached to a thermal zone, it also notifies the thermal
-subsystem to update the thermal zone. hwmon_notify_event() returns 0 on
-success or a negative error code on failure.
+Drivers can call hwmon_notify_event() to notify userspace, the thermal
+subsystem, and the IIO subsystem when a hardware monitoring event (such as an
+alarm or a fault condition) occurs or clears. The parameters are the hwmon
+device, the sensor type, the attribute identifier associated with the event
+(such as hwmon_temp_max_alarm or hwmon_fan_fault), and the sensor channel
+number. hwmon_notify_event() generates a sysfs event (calling sysfs_notify())
+and a udev event with the attribute name passed in the NAME environment
+property (e.g., "NAME=temp1_max_alarm"). If the event is for a temperature
+sensor and the sensor is attached to a thermal zone, it also notifies the
+thermal subsystem to update the thermal zone. If the device registered with
+the IIO subsystem via HWMON_C_REGISTER_IIO, it also pushes the corresponding
+IIO threshold or fault event via iio_push_event(). hwmon_notify_event()
+returns 0 on success or a negative error code on failure.
 
 Using devm_hwmon_device_register_with_info()
 --------------------------------------------
@@ -345,6 +347,47 @@ Return value:
 	0 on success, a negative error number otherwise.
 
 
+IIO subsystem registration (HWMON_C_REGISTER_IIO)
+-------------------------------------------------
+
+If ``CONFIG_HWMON_IIO`` is enabled and a driver sets ``HWMON_C_REGISTER_IIO``
+in its ``hwmon_chip`` channel configuration, the hwmon core automatically
+registers a corresponding IIO device attached to the parent device and cleans
+it up when the hwmon device is unregistered.
+
+Supported sensor types are mapped to IIO channel types as follows:
+
+======================== ====================== ==============================
+hwmon sensor type        IIO channel type       Units / scaling
+======================== ====================== ==============================
+hwmon_temp               IIO_TEMP               Processed (milli-degrees C)
+hwmon_in                 IIO_VOLTAGE            Processed (mV)
+hwmon_curr               IIO_CURRENT            Processed (mA)
+hwmon_humidity           IIO_HUMIDITYRELATIVE   Processed (milli-%RH)
+hwmon_power              IIO_POWER              Raw (uW) with scale 1/1000
+hwmon_energy / energy64  IIO_ENERGY             Raw (uJ) with scale 1/1000000
+======================== ====================== ==============================
+
+Additional supported features include:
+
+* Channel attributes: input (``processed`` / ``raw``), ``average``
+  (``mean_raw``), ``highest`` / ``lowest`` (``peak_raw`` / ``trough_raw``),
+  ``enable`` (``en``), ``temp*_offset`` (``calibbias``),
+  ``power*_average_interval`` (``integration_time`` in seconds), and
+  ``*_label`` (``read_label``).
+* Chip attributes: ``update_interval_us`` / ``update_interval``
+  (``sampling_frequency`` in Hz) and ``samples`` / per-type ``*_samples``
+  (``oversampling_ratio``).
+* Events and thresholds: rising (``max`` / ``crit`` / ``emergency`` / ``cap`` /
+  ``average_max``) and falling (``min`` / ``lcrit`` / ``lemergency`` /
+  ``average_min``) thresholds with hysteresis converted between absolute hwmon
+  values and relative IIO deltas (except ``power*_cap_hyst``, which is already
+  relative), plus alarm and fault event delivery via ``hwmon_notify_event()``.
+* Triggered buffers: when at least one channel provides an input or average
+  value, a triggered buffer with a software timestamp channel is registered
+  automatically.
+
+
 Driver-provided sysfs attributes
 --------------------------------
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 2513ad19b0f5..b1a59838c4de 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -28,6 +28,18 @@ if HWMON
 config HWMON_VID
 	tristate
 
+config HWMON_IIO
+	bool "Hardware Monitoring IIO support"
+	depends on IIO=y || IIO=HWMON
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
+	help
+	  Say Y here to enable support for registering hardware monitoring
+	  devices that set HWMON_C_REGISTER_IIO with the Industrial I/O (IIO)
+	  subsystem. This exposes supported hwmon sensors (temperature, voltage,
+	  current, power, energy, and humidity), thresholds, events, and
+	  triggered buffers through the standard IIO interface.
+
 config HWMON_DEBUG_CHIP
 	bool "Hardware Monitoring Chip debugging messages"
 	help
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index 94ebd59a92fd..b98c7e4bac61 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -5,6 +5,7 @@
 
 obj-$(CONFIG_HWMON)		+= hwmon.o
 hwmon-y				:= hwmon_core.o
+hwmon-$(CONFIG_HWMON_IIO)	+= hwmon_iio.o
 obj-$(CONFIG_HWMON_VID)		+= hwmon-vid.o
 
 # ACPI drivers
diff --git a/drivers/hwmon/hwmon.h b/drivers/hwmon/hwmon.h
new file mode 100644
index 000000000000..58eba07350c2
--- /dev/null
+++ b/drivers/hwmon/hwmon.h
@@ -0,0 +1,54 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DRIVERS_HWMON_HWMON_H_
+#define _DRIVERS_HWMON_HWMON_H_
+
+#include <linux/device.h>
+#include <linux/hwmon.h>
+#include <linux/list.h>
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
+#include <linux/spinlock_types.h>
+#include <linux/sysfs.h>
+
+struct iio_dev;
+
+struct hwmon_device {
+	const char *name;
+	const char *label;
+	struct device dev;
+	const struct hwmon_chip_info *chip;
+	struct lock_class_key lock_key;
+	struct mutex lock;		/* serializes hwmon driver ops */
+	struct list_head tzdata;
+#ifdef CONFIG_HWMON_IIO
+	spinlock_t iio_event_lock;	/* protects indio_dev & iio_push_event */
+	struct iio_dev *indio_dev;
+#endif
+	struct attribute_group group;
+	const struct attribute_group **groups;
+};
+
+#define to_hwmon_device(d) container_of(d, struct hwmon_device, dev)
+
+umode_t hwmon_is_visible(const struct hwmon_ops *ops, const void *drvdata,
+			 enum hwmon_sensor_types type, u32 attr, int channel);
+int hwmon_attr_base(enum hwmon_sensor_types type);
+
+#ifdef CONFIG_HWMON_IIO
+int hwmon_iio_register(struct device *hdev);
+void hwmon_iio_notify(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel);
+#else
+static inline int hwmon_iio_register(struct device *hdev)
+{
+	return 0;
+}
+
+static inline void hwmon_iio_notify(struct device *dev,
+				    enum hwmon_sensor_types type,
+				    u32 attr, int channel)
+{
+}
+#endif
+
+#endif /* _DRIVERS_HWMON_HWMON_H_ */
diff --git a/drivers/hwmon/hwmon_core.c b/drivers/hwmon/hwmon_core.c
index 39b3f64f8dfc..89b6d9b86157 100644
--- a/drivers/hwmon/hwmon_core.c
+++ b/drivers/hwmon/hwmon_core.c
@@ -27,26 +27,14 @@
 #include <linux/string.h>
 #include <linux/thermal.h>
 
+#include "hwmon.h"
+
 #define CREATE_TRACE_POINTS
 #include <trace/events/hwmon.h>
 
 #define HWMON_ID_PREFIX "hwmon"
 #define HWMON_ID_FORMAT HWMON_ID_PREFIX "%d"
 
-struct hwmon_device {
-	const char *name;
-	const char *label;
-	struct device dev;
-	const struct hwmon_chip_info *chip;
-	struct lock_class_key lock_key;
-	struct mutex lock;
-	struct list_head tzdata;
-	struct attribute_group group;
-	const struct attribute_group **groups;
-};
-
-#define to_hwmon_device(d) container_of(d, struct hwmon_device, dev)
-
 #define MAX_SYSFS_ATTR_NAME_LENGTH	32
 
 struct hwmon_device_attribute {
@@ -151,10 +139,10 @@ static const struct class hwmon_class = {
 
 static DEFINE_IDA(hwmon_ida);
 
-static umode_t hwmon_is_visible(const struct hwmon_ops *ops,
-				const void *drvdata,
-				enum hwmon_sensor_types type,
-				u32 attr, int channel)
+umode_t hwmon_is_visible(const struct hwmon_ops *ops,
+			 const void *drvdata,
+			 enum hwmon_sensor_types type,
+			 u32 attr, int channel)
 {
 	if (ops->visible)
 		return ops->visible;
@@ -331,7 +319,7 @@ static bool hwmon_has_chip_config(const struct hwmon_chip_info *chip, u32 flag)
 	return false;
 }
 
-static int hwmon_attr_base(enum hwmon_sensor_types type)
+int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
 		return 0;
@@ -835,6 +823,8 @@ int hwmon_notify_event(struct device *dev, enum hwmon_sensor_types type,
 	if (type == hwmon_temp)
 		hwmon_thermal_notify(dev, channel);
 
+	hwmon_iio_notify(dev, type, attr, channel);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(hwmon_notify_event);
@@ -1047,6 +1037,13 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 				goto ida_remove;
 			}
 		}
+		if (hwmon_has_chip_config(chip, HWMON_C_REGISTER_IIO)) {
+			err = hwmon_iio_register(hdev);
+			if (err) {
+				device_unregister(hdev);
+				goto ida_remove;
+			}
+		}
 	}
 
 	return hdev;
diff --git a/drivers/hwmon/hwmon_iio.c b/drivers/hwmon/hwmon_iio.c
new file mode 100644
index 000000000000..266da8e5abcc
--- /dev/null
+++ b/drivers/hwmon/hwmon_iio.c
@@ -0,0 +1,1641 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * hwmon_iio.c - IIO subsystem integration for hardware monitoring core
+ */
+
+#include <linux/align.h>
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/hwmon.h>
+#include <linux/iio/buffer.h>
+#include <linux/iio/events.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
+#include <linux/interrupt.h>
+#include <linux/limits.h>
+#include <linux/math64.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/overflow.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+#include <linux/sprintf.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+
+#include <asm/barrier.h>
+
+#include "hwmon.h"
+
+#define HWMON_IIO_ATTR_NONE	U32_MAX
+
+struct hwmon_iio_attr {
+	enum hwmon_sensor_types type;
+	u32 attr;
+	umode_t mode;
+};
+
+struct hwmon_iio_thresh {
+	struct hwmon_iio_attr val;
+	struct hwmon_iio_attr hyst;
+	bool hyst_is_delta;
+};
+
+struct hwmon_iio_chan {
+	enum hwmon_sensor_types hwmon_type;
+	enum iio_chan_type iio_type;
+	int hwmon_channel;
+	int iio_channel;
+	struct hwmon_iio_attr input;
+	struct hwmon_iio_attr average;
+	struct hwmon_iio_attr peak;
+	struct hwmon_iio_attr trough;
+	struct hwmon_iio_attr enable;
+	struct hwmon_iio_attr calibbias;
+	struct hwmon_iio_attr int_time;
+	struct hwmon_iio_attr label;
+	struct hwmon_iio_thresh rising;
+	struct hwmon_iio_thresh falling;
+	bool has_rising_alarm;
+	bool has_falling_alarm;
+	bool has_either_alarm;
+	bool has_fault;
+	struct iio_event_spec event_specs[4];
+	char datasheet_name[24];
+};
+
+struct hwmon_iio_chip_attr {
+	int channel;
+	umode_t mode;
+};
+
+struct hwmon_iio_data {
+	struct device *hdev;
+	struct iio_info info;
+	struct hwmon_iio_chip_attr update_interval;
+	struct hwmon_iio_chip_attr update_interval_us;
+	struct hwmon_iio_chip_attr samples;
+	struct hwmon_iio_chip_attr type_samples[hwmon_max];
+	struct iio_chan_spec *channels;
+	unsigned int num_data_chans;
+	unsigned int num_scan_chans;
+	unsigned int *scan_to_chan;
+	u8 *scan_buf;
+	size_t scan_buf_size;
+	struct hwmon_iio_chan chans[];
+};
+
+static int hwmon_to_iio_chan_type(enum hwmon_sensor_types type,
+				  enum iio_chan_type *iio_type)
+{
+	switch (type) {
+	case hwmon_temp:
+		*iio_type = IIO_TEMP;
+		return 0;
+	case hwmon_in:
+		*iio_type = IIO_VOLTAGE;
+		return 0;
+	case hwmon_curr:
+		*iio_type = IIO_CURRENT;
+		return 0;
+	case hwmon_power:
+		*iio_type = IIO_POWER;
+		return 0;
+	case hwmon_energy:
+	case hwmon_energy64:
+		*iio_type = IIO_ENERGY;
+		return 0;
+	case hwmon_humidity:
+		*iio_type = IIO_HUMIDITYRELATIVE;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static const char *hwmon_iio_chan_prefix(enum hwmon_sensor_types type)
+{
+	switch (type) {
+	case hwmon_temp:
+		return "temp";
+	case hwmon_in:
+		return "in";
+	case hwmon_curr:
+		return "curr";
+	case hwmon_power:
+		return "power";
+	case hwmon_energy:
+	case hwmon_energy64:
+		return "energy";
+	case hwmon_humidity:
+		return "humidity";
+	default:
+		return "chan";
+	}
+}
+
+static u32 hwmon_iio_type_samples_attr(enum hwmon_sensor_types type)
+{
+	switch (type) {
+	case hwmon_temp:
+		return hwmon_chip_temp_samples;
+	case hwmon_in:
+		return hwmon_chip_in_samples;
+	case hwmon_curr:
+		return hwmon_chip_curr_samples;
+	case hwmon_power:
+		return hwmon_chip_power_samples;
+	default:
+		return HWMON_IIO_ATTR_NONE;
+	}
+}
+
+static umode_t hwmon_iio_attr_mode(const struct hwmon_ops *ops,
+				   const void *drvdata,
+				   enum hwmon_sensor_types type,
+				   u32 config, u32 attr, int channel)
+{
+	if (!(config & BIT(attr)))
+		return 0;
+
+	return hwmon_is_visible(ops, drvdata, type, attr, channel);
+}
+
+static int hwmon_iio_read_attr(struct device *hdev,
+			       const struct hwmon_iio_attr *hattr,
+			       int channel, s64 *val64)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	long val;
+	int ret;
+
+	if (hattr->attr == HWMON_IIO_ATTR_NONE || !(hattr->mode & 0444) ||
+	    !hwdev->chip->ops->read)
+		return -EOPNOTSUPP;
+
+	ret = hwdev->chip->ops->read(hdev, hattr->type, hattr->attr, channel,
+				     (hattr->type == hwmon_energy64) ?
+				     (long *)val64 : &val);
+	if (ret < 0)
+		return ret;
+
+	if (hattr->type != hwmon_energy64)
+		*val64 = val;
+
+	return 0;
+}
+
+static int hwmon_iio_write_attr(struct device *hdev,
+				const struct hwmon_iio_attr *hattr,
+				int channel, long val)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+
+	if (hattr->attr == HWMON_IIO_ATTR_NONE || !(hattr->mode & 0222) ||
+	    !hwdev->chip->ops->write)
+		return -EOPNOTSUPP;
+
+	return hwdev->chip->ops->write(hdev, hattr->type, hattr->attr,
+				       channel, val);
+}
+
+static int hwmon_iio_format_s64(s64 v, int *val, int *val2)
+{
+	if (v >= INT_MIN && v <= INT_MAX) {
+		*val = v;
+		return IIO_VAL_INT;
+	}
+
+	iio_val_s64_decompose(v, val, val2);
+	return IIO_VAL_INT_64;
+}
+
+static int hwmon_iio_read_samp_freq(struct hwmon_iio_data *data,
+				    int *val, int *val2)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	long interval;
+	u64 num, uhz;
+	int ret;
+
+	if ((data->update_interval_us.mode & 0444) && hwdev->chip->ops->read) {
+		ret = hwdev->chip->ops->read(data->hdev, hwmon_chip,
+					     hwmon_chip_update_interval_us,
+					     data->update_interval_us.channel,
+					     &interval);
+		num = 1000000;
+	} else if ((data->update_interval.mode & 0444) &&
+		   hwdev->chip->ops->read) {
+		ret = hwdev->chip->ops->read(data->hdev, hwmon_chip,
+					     hwmon_chip_update_interval,
+					     data->update_interval.channel,
+					     &interval);
+		num = 1000;
+	} else {
+		return -EOPNOTSUPP;
+	}
+
+	if (ret < 0)
+		return ret;
+	if (interval <= 0)
+		return -EINVAL;
+
+	if (interval <= INT_MAX) {
+		*val = num;
+		*val2 = interval;
+		return IIO_VAL_FRACTIONAL;
+	}
+
+	uhz = div64_u64(num * 1000000ULL, interval);
+	*val = 0;
+	*val2 = uhz;
+	return IIO_VAL_INT_PLUS_MICRO;
+}
+
+static int hwmon_iio_write_samp_freq(struct hwmon_iio_data *data,
+				     int val, int val2)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	u64 freq_uhz, interval;
+
+	if (val < 0 || val2 < 0)
+		return -EINVAL;
+
+	freq_uhz = (u64)val * 1000000ULL + val2;
+	if (!freq_uhz)
+		return -EINVAL;
+
+	if (!hwdev->chip->ops->write)
+		return -EOPNOTSUPP;
+
+	if (data->update_interval_us.mode & 0222) {
+		interval = DIV64_U64_ROUND_CLOSEST(1000000000000ULL, freq_uhz);
+		if (interval > LONG_MAX)
+			return -EINVAL;
+		return hwdev->chip->ops->write(data->hdev, hwmon_chip,
+					       hwmon_chip_update_interval_us,
+					       data->update_interval_us.channel,
+					       (long)interval);
+	}
+
+	if (data->update_interval.mode & 0222) {
+		interval = DIV64_U64_ROUND_CLOSEST(1000000000ULL, freq_uhz);
+		if (interval > LONG_MAX)
+			return -EINVAL;
+		return hwdev->chip->ops->write(data->hdev, hwmon_chip,
+					       hwmon_chip_update_interval,
+					       data->update_interval.channel,
+					       (long)interval);
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static int hwmon_iio_read_oversampling(struct hwmon_iio_data *data,
+				       const struct hwmon_iio_chan *ch,
+				       int *val, int *val2)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chip_attr *cattr;
+	u32 attr;
+	long v;
+	int ret;
+
+	if (!hwdev->chip->ops->read)
+		return -EOPNOTSUPP;
+
+	if (data->type_samples[ch->hwmon_type].mode) {
+		cattr = &data->type_samples[ch->hwmon_type];
+		attr = hwmon_iio_type_samples_attr(ch->hwmon_type);
+	} else {
+		cattr = &data->samples;
+		attr = hwmon_chip_samples;
+	}
+
+	if (!(cattr->mode & 0444) || attr == HWMON_IIO_ATTR_NONE)
+		return -EOPNOTSUPP;
+
+	ret = hwdev->chip->ops->read(data->hdev, hwmon_chip, attr,
+				     cattr->channel, &v);
+	if (ret < 0)
+		return ret;
+
+	return hwmon_iio_format_s64(v, val, val2);
+}
+
+static int hwmon_iio_write_oversampling(struct hwmon_iio_data *data,
+					const struct hwmon_iio_chan *ch,
+					int val)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chip_attr *cattr;
+	u32 attr;
+
+	if (val < 0)
+		return -EINVAL;
+	if (!hwdev->chip->ops->write)
+		return -EOPNOTSUPP;
+
+	if (data->type_samples[ch->hwmon_type].mode) {
+		cattr = &data->type_samples[ch->hwmon_type];
+		attr = hwmon_iio_type_samples_attr(ch->hwmon_type);
+	} else {
+		cattr = &data->samples;
+		attr = hwmon_chip_samples;
+	}
+
+	if (!(cattr->mode & 0222) || attr == HWMON_IIO_ATTR_NONE)
+		return -EOPNOTSUPP;
+
+	return hwdev->chip->ops->write(data->hdev, hwmon_chip, attr,
+				       cattr->channel, val);
+}
+
+static int hwmon_iio_read_raw(struct iio_dev *indio_dev,
+			      struct iio_chan_spec const *chan,
+			      int *val, int *val2, long mask)
+{
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chan *ch;
+	s64 v;
+	int ret;
+
+	if (chan->address >= data->num_data_chans)
+		return -EINVAL;
+
+	ch = &data->chans[chan->address];
+
+	if (mask == IIO_CHAN_INFO_SCALE) {
+		switch (chan->type) {
+		case IIO_POWER:
+			*val = 1;
+			*val2 = 1000;
+			return IIO_VAL_FRACTIONAL;
+		case IIO_ENERGY:
+			*val = 1;
+			*val2 = 1000000;
+			return IIO_VAL_FRACTIONAL;
+		default:
+			return -EINVAL;
+		}
+	}
+
+	guard(mutex)(&hwdev->lock);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_PROCESSED:
+	case IIO_CHAN_INFO_RAW:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->input,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(v, val, val2);
+	case IIO_CHAN_INFO_AVERAGE_RAW:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->average,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(v, val, val2);
+	case IIO_CHAN_INFO_PEAK:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->peak,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(v, val, val2);
+	case IIO_CHAN_INFO_TROUGH:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->trough,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(v, val, val2);
+	case IIO_CHAN_INFO_ENABLE:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->enable,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		*val = !!v;
+		return IIO_VAL_INT;
+	case IIO_CHAN_INFO_CALIBBIAS:
+		ret = hwmon_iio_read_attr(data->hdev, &ch->calibbias,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(v, val, val2);
+	case IIO_CHAN_INFO_INT_TIME: {
+		s64 sec;
+		s32 rem_ms;
+
+		ret = hwmon_iio_read_attr(data->hdev, &ch->int_time,
+					  ch->hwmon_channel, &v);
+		if (ret < 0)
+			return ret;
+		if (v < 0)
+			return -EINVAL;
+		sec = div_s64_rem(v, 1000, &rem_ms);
+		if (sec > INT_MAX) {
+			iio_val_s64_decompose(v, val, val2);
+			return IIO_VAL_DECIMAL64_MILLI;
+		}
+		*val = sec;
+		*val2 = rem_ms * 1000;
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return hwmon_iio_read_samp_freq(data, val, val2);
+	case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
+		return hwmon_iio_read_oversampling(data, ch, val, val2);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int hwmon_iio_write_raw_get_fmt(struct iio_dev *indio_dev,
+				       struct iio_chan_spec const *chan,
+				       long mask)
+{
+	switch (mask) {
+	case IIO_CHAN_INFO_SAMP_FREQ:
+	case IIO_CHAN_INFO_INT_TIME:
+		return IIO_VAL_INT_PLUS_MICRO;
+	default:
+		return IIO_VAL_INT;
+	}
+}
+
+static int hwmon_iio_write_raw(struct iio_dev *indio_dev,
+			       struct iio_chan_spec const *chan,
+			       int val, int val2, long mask)
+{
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chan *ch;
+
+	if (chan->address >= data->num_data_chans)
+		return -EINVAL;
+
+	ch = &data->chans[chan->address];
+
+	guard(mutex)(&hwdev->lock);
+
+	switch (mask) {
+	case IIO_CHAN_INFO_ENABLE:
+		if (val2 || val < 0 || val > 1)
+			return -EINVAL;
+		return hwmon_iio_write_attr(data->hdev, &ch->enable,
+					    ch->hwmon_channel, val);
+	case IIO_CHAN_INFO_CALIBBIAS:
+		if (val2)
+			return -EINVAL;
+		return hwmon_iio_write_attr(data->hdev, &ch->calibbias,
+					    ch->hwmon_channel, val);
+	case IIO_CHAN_INFO_INT_TIME: {
+		u64 ms;
+
+		if (val < 0 || val2 < 0)
+			return -EINVAL;
+		ms = (u64)val * 1000ULL + DIV_U64_ROUND_CLOSEST(val2, 1000);
+		if (ms > LONG_MAX)
+			return -EINVAL;
+		return hwmon_iio_write_attr(data->hdev, &ch->int_time,
+					    ch->hwmon_channel, (long)ms);
+	}
+	case IIO_CHAN_INFO_SAMP_FREQ:
+		return hwmon_iio_write_samp_freq(data, val, val2);
+	case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
+		if (val2)
+			return -EINVAL;
+		return hwmon_iio_write_oversampling(data, ch, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int hwmon_iio_read_label(struct iio_dev *indio_dev,
+				struct iio_chan_spec const *chan,
+				char *label)
+{
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chan *ch;
+	const char *s;
+	int ret;
+
+	if (chan->address >= data->num_data_chans)
+		return -EINVAL;
+
+	ch = &data->chans[chan->address];
+	if (ch->label.attr == HWMON_IIO_ATTR_NONE || !hwdev->chip->ops->read_string)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	ret = hwdev->chip->ops->read_string(data->hdev, ch->label.type,
+					    ch->label.attr, ch->hwmon_channel,
+					    &s);
+	if (ret < 0)
+		return ret;
+
+	return sysfs_emit(label, "%s\n", s);
+}
+
+static const struct hwmon_iio_thresh *
+hwmon_iio_get_thresh(const struct hwmon_iio_chan *ch,
+		     enum iio_event_type type,
+		     enum iio_event_direction dir)
+{
+	if (type != IIO_EV_TYPE_THRESH)
+		return NULL;
+
+	switch (dir) {
+	case IIO_EV_DIR_RISING:
+		return &ch->rising;
+	case IIO_EV_DIR_FALLING:
+		return &ch->falling;
+	default:
+		return NULL;
+	}
+}
+
+static int hwmon_iio_read_event_value(struct iio_dev *indio_dev,
+				      const struct iio_chan_spec *chan,
+				      enum iio_event_type type,
+				      enum iio_event_direction dir,
+				      enum iio_event_info info,
+				      int *val, int *val2)
+{
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chan *ch;
+	const struct hwmon_iio_thresh *thresh;
+	s64 limit, hyst, delta;
+	int ret;
+
+	if (chan->address >= data->num_data_chans)
+		return -EINVAL;
+
+	ch = &data->chans[chan->address];
+	thresh = hwmon_iio_get_thresh(ch, type, dir);
+	if (!thresh)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	switch (info) {
+	case IIO_EV_INFO_VALUE:
+		ret = hwmon_iio_read_attr(data->hdev, &thresh->val,
+					  ch->hwmon_channel, &limit);
+		if (ret < 0)
+			return ret;
+		return hwmon_iio_format_s64(limit, val, val2);
+	case IIO_EV_INFO_HYSTERESIS:
+		if (thresh->hyst_is_delta) {
+			ret = hwmon_iio_read_attr(data->hdev, &thresh->hyst,
+						  ch->hwmon_channel, &hyst);
+			if (ret < 0)
+				return ret;
+			return hwmon_iio_format_s64(hyst, val, val2);
+		}
+		ret = hwmon_iio_read_attr(data->hdev, &thresh->val,
+					  ch->hwmon_channel, &limit);
+		if (ret < 0)
+			return ret;
+		ret = hwmon_iio_read_attr(data->hdev, &thresh->hyst,
+					  ch->hwmon_channel, &hyst);
+		if (ret < 0)
+			return ret;
+		delta = (dir == IIO_EV_DIR_RISING) ? (limit - hyst) :
+						     (hyst - limit);
+		return hwmon_iio_format_s64(delta, val, val2);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int hwmon_iio_write_event_value(struct iio_dev *indio_dev,
+				       const struct iio_chan_spec *chan,
+				       enum iio_event_type type,
+				       enum iio_event_direction dir,
+				       enum iio_event_info info,
+				       int val, int val2)
+{
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	const struct hwmon_iio_chan *ch;
+	const struct hwmon_iio_thresh *thresh;
+	s64 limit, target;
+	int ret;
+
+	if (chan->address >= data->num_data_chans || val2)
+		return -EINVAL;
+
+	ch = &data->chans[chan->address];
+	thresh = hwmon_iio_get_thresh(ch, type, dir);
+	if (!thresh)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	switch (info) {
+	case IIO_EV_INFO_VALUE:
+		return hwmon_iio_write_attr(data->hdev, &thresh->val,
+					    ch->hwmon_channel, val);
+	case IIO_EV_INFO_HYSTERESIS:
+		if (val < 0)
+			return -EINVAL;
+		if (thresh->hyst.attr == HWMON_IIO_ATTR_NONE ||
+		    !(thresh->hyst.mode & 0222) || !hwdev->chip->ops->write)
+			return -EOPNOTSUPP;
+		if (thresh->hyst_is_delta)
+			return hwmon_iio_write_attr(data->hdev, &thresh->hyst,
+						    ch->hwmon_channel, val);
+		ret = hwmon_iio_read_attr(data->hdev, &thresh->val,
+					  ch->hwmon_channel, &limit);
+		if (ret < 0)
+			return ret;
+		target = (dir == IIO_EV_DIR_RISING) ? (limit - val) :
+						      (limit + val);
+		if (target != (long)target)
+			return -EINVAL;
+		return hwmon_iio_write_attr(data->hdev, &thresh->hyst,
+					    ch->hwmon_channel, (long)target);
+	default:
+		return -EINVAL;
+	}
+}
+
+static irqreturn_t hwmon_iio_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct hwmon_iio_data *data = iio_priv(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(data->hdev);
+	size_t offset = 0;
+	unsigned int bit;
+	int ret = 0;
+
+	memset(data->scan_buf, 0, data->scan_buf_size);
+
+	scoped_guard(mutex, &hwdev->lock) {
+		iio_for_each_active_channel(indio_dev, bit) {
+			unsigned int idx;
+			const struct hwmon_iio_chan *ch;
+			const struct iio_chan_spec *spec;
+			const struct hwmon_iio_attr *src;
+			s64 val64;
+
+			if (bit >= data->num_scan_chans)
+				continue;
+
+			idx = data->scan_to_chan[bit];
+			ch = &data->chans[idx];
+			spec = &data->channels[idx];
+			src = (ch->input.attr != HWMON_IIO_ATTR_NONE) ?
+			      &ch->input : &ch->average;
+			ret = hwmon_iio_read_attr(data->hdev, src,
+						  ch->hwmon_channel, &val64);
+			if (ret < 0)
+				break;
+
+			if (spec->scan_type.storagebits == 64) {
+				offset = ALIGN(offset, sizeof(s64));
+				*(s64 *)(data->scan_buf + offset) = val64;
+				offset += sizeof(s64);
+			} else {
+				offset = ALIGN(offset, sizeof(s32));
+				*(s32 *)(data->scan_buf + offset) = val64;
+				offset += sizeof(s32);
+			}
+		}
+	}
+
+	if (!ret)
+		iio_push_to_buffers_with_ts(indio_dev, data->scan_buf,
+					    data->scan_buf_size,
+					    iio_get_time_ns(indio_dev));
+
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
+static void hwmon_iio_init_attr(struct hwmon_iio_attr *a)
+{
+	a->attr = HWMON_IIO_ATTR_NONE;
+}
+
+static bool hwmon_iio_set_attr(struct hwmon_iio_attr *dst,
+			       const struct hwmon_ops *ops,
+			       const void *drvdata,
+			       enum hwmon_sensor_types type,
+			       u32 config, u32 attr, int channel,
+			       bool require_readable)
+{
+	umode_t mode;
+
+	if (dst->attr != HWMON_IIO_ATTR_NONE)
+		return false;
+
+	mode = hwmon_iio_attr_mode(ops, drvdata, type, config, attr, channel);
+	if (!mode || (require_readable && !(mode & 0444)))
+		return false;
+
+	dst->type = type;
+	dst->attr = attr;
+	dst->mode = mode;
+
+	return true;
+}
+
+static void hwmon_iio_set_thresh(struct hwmon_iio_thresh *thresh,
+				 const struct hwmon_ops *ops,
+				 const void *drvdata,
+				 enum hwmon_sensor_types type,
+				 u32 config, u32 val_attr, u32 hyst_attr,
+				 bool hyst_is_delta, int channel)
+{
+	if (!hwmon_iio_set_attr(&thresh->val, ops, drvdata, type, config,
+				val_attr, channel, false))
+		return;
+
+	if (hyst_attr != HWMON_IIO_ATTR_NONE &&
+	    (hyst_is_delta || (thresh->val.mode & 0444))) {
+		if (hwmon_iio_set_attr(&thresh->hyst, ops, drvdata, type,
+				       config, hyst_attr, channel, false))
+			thresh->hyst_is_delta = hyst_is_delta;
+	}
+}
+
+static bool hwmon_iio_has_any_attr(const struct hwmon_ops *ops,
+				   const void *drvdata,
+				   enum hwmon_sensor_types type,
+				   u32 config, int channel,
+				   const u32 *attrs, size_t count)
+{
+	size_t i;
+
+	for (i = 0; i < count; i++) {
+		if (hwmon_iio_attr_mode(ops, drvdata, type, config,
+					attrs[i], channel))
+			return true;
+	}
+
+	return false;
+}
+
+static void hwmon_iio_init_chan(struct hwmon_iio_chan *ch,
+				enum hwmon_sensor_types hwmon_type,
+				enum iio_chan_type iio_type,
+				int hwmon_channel)
+{
+	ch->hwmon_type = hwmon_type;
+	ch->iio_type = iio_type;
+	ch->hwmon_channel = hwmon_channel;
+	ch->iio_channel = hwmon_channel;
+	hwmon_iio_init_attr(&ch->input);
+	hwmon_iio_init_attr(&ch->average);
+	hwmon_iio_init_attr(&ch->peak);
+	hwmon_iio_init_attr(&ch->trough);
+	hwmon_iio_init_attr(&ch->enable);
+	hwmon_iio_init_attr(&ch->calibbias);
+	hwmon_iio_init_attr(&ch->int_time);
+	hwmon_iio_init_attr(&ch->label);
+	hwmon_iio_init_attr(&ch->rising.val);
+	hwmon_iio_init_attr(&ch->rising.hyst);
+	hwmon_iio_init_attr(&ch->falling.val);
+	hwmon_iio_init_attr(&ch->falling.hyst);
+}
+
+static bool hwmon_iio_chan_has_content(const struct hwmon_iio_chan *ch)
+{
+	return ch->input.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->average.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->peak.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->trough.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->enable.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->calibbias.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->int_time.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->rising.val.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->falling.val.attr != HWMON_IIO_ATTR_NONE ||
+	       ch->has_rising_alarm || ch->has_falling_alarm ||
+	       ch->has_either_alarm || ch->has_fault;
+}
+
+static void hwmon_iio_populate_chan(struct hwmon_iio_chan *ch,
+				    const struct hwmon_ops *ops,
+				    const void *drvdata,
+				    enum hwmon_sensor_types type,
+				    u32 config, int channel)
+{
+	switch (type) {
+	case hwmon_temp: {
+		static const u32 rising_alarms[] = {
+			hwmon_temp_max_alarm, hwmon_temp_crit_alarm,
+			hwmon_temp_emergency_alarm,
+		};
+		static const u32 falling_alarms[] = {
+			hwmon_temp_min_alarm, hwmon_temp_lcrit_alarm,
+		};
+
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_temp_input, channel, true);
+		hwmon_iio_set_attr(&ch->peak, ops, drvdata, type, config,
+				   hwmon_temp_highest, channel, true);
+		hwmon_iio_set_attr(&ch->trough, ops, drvdata, type, config,
+				   hwmon_temp_lowest, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_temp_enable, channel, false);
+		hwmon_iio_set_attr(&ch->calibbias, ops, drvdata, type, config,
+				   hwmon_temp_offset, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_temp_label, channel, true);
+
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_temp_max, hwmon_temp_max_hyst,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_temp_crit, hwmon_temp_crit_hyst,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_temp_emergency,
+				     hwmon_temp_emergency_hyst, false, channel);
+
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_temp_min, hwmon_temp_min_hyst,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_temp_lcrit, hwmon_temp_lcrit_hyst,
+				     false, channel);
+
+		ch->has_rising_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, rising_alarms,
+			ARRAY_SIZE(rising_alarms));
+		ch->has_falling_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, falling_alarms,
+			ARRAY_SIZE(falling_alarms));
+		ch->has_either_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_temp_alarm, channel);
+		ch->has_fault |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_temp_fault, channel);
+		break;
+	}
+	case hwmon_in: {
+		static const u32 rising_alarms[] = {
+			hwmon_in_max_alarm, hwmon_in_crit_alarm,
+			hwmon_in_emergency_alarm,
+		};
+		static const u32 falling_alarms[] = {
+			hwmon_in_min_alarm, hwmon_in_lcrit_alarm,
+			hwmon_in_lemergency_alarm,
+		};
+
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_in_input, channel, true);
+		hwmon_iio_set_attr(&ch->average, ops, drvdata, type, config,
+				   hwmon_in_average, channel, true);
+		hwmon_iio_set_attr(&ch->peak, ops, drvdata, type, config,
+				   hwmon_in_highest, channel, true);
+		hwmon_iio_set_attr(&ch->trough, ops, drvdata, type, config,
+				   hwmon_in_lowest, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_in_enable, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_in_label, channel, true);
+
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_in_max, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_in_crit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_in_emergency, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_in_min, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_in_lcrit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_in_lemergency, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+
+		ch->has_rising_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, rising_alarms,
+			ARRAY_SIZE(rising_alarms));
+		ch->has_falling_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, falling_alarms,
+			ARRAY_SIZE(falling_alarms));
+		ch->has_either_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_in_alarm, channel);
+		ch->has_fault |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_in_fault, channel);
+		break;
+	}
+	case hwmon_curr: {
+		static const u32 rising_alarms[] = {
+			hwmon_curr_max_alarm, hwmon_curr_crit_alarm,
+			hwmon_curr_emergency_alarm,
+		};
+		static const u32 falling_alarms[] = {
+			hwmon_curr_min_alarm, hwmon_curr_lcrit_alarm,
+		};
+
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_curr_input, channel, true);
+		hwmon_iio_set_attr(&ch->average, ops, drvdata, type, config,
+				   hwmon_curr_average, channel, true);
+		hwmon_iio_set_attr(&ch->peak, ops, drvdata, type, config,
+				   hwmon_curr_highest, channel, true);
+		hwmon_iio_set_attr(&ch->trough, ops, drvdata, type, config,
+				   hwmon_curr_lowest, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_curr_enable, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_curr_label, channel, true);
+
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_curr_max, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_curr_crit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_curr_emergency, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_curr_min, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_curr_lcrit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+
+		ch->has_rising_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, rising_alarms,
+			ARRAY_SIZE(rising_alarms));
+		ch->has_falling_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, falling_alarms,
+			ARRAY_SIZE(falling_alarms));
+		ch->has_either_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_curr_alarm, channel);
+		break;
+	}
+	case hwmon_power: {
+		static const u32 rising_alarms[] = {
+			hwmon_power_max_alarm, hwmon_power_crit_alarm,
+			hwmon_power_cap_alarm,
+		};
+		static const u32 falling_alarms[] = {
+			hwmon_power_min_alarm, hwmon_power_lcrit_alarm,
+		};
+
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_power_input, channel, true);
+		hwmon_iio_set_attr(&ch->average, ops, drvdata, type, config,
+				   hwmon_power_average, channel, true);
+		hwmon_iio_set_attr(&ch->peak, ops, drvdata, type, config,
+				   hwmon_power_input_highest, channel, true);
+		hwmon_iio_set_attr(&ch->peak, ops, drvdata, type, config,
+				   hwmon_power_average_highest, channel, true);
+		hwmon_iio_set_attr(&ch->trough, ops, drvdata, type, config,
+				   hwmon_power_input_lowest, channel, true);
+		hwmon_iio_set_attr(&ch->trough, ops, drvdata, type, config,
+				   hwmon_power_average_lowest, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_power_enable, channel, false);
+		hwmon_iio_set_attr(&ch->int_time, ops, drvdata, type, config,
+				   hwmon_power_average_interval, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_power_label, channel, true);
+
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_power_max, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_power_crit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_power_cap, hwmon_power_cap_hyst,
+				     true, channel);
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_power_average_max,
+				     HWMON_IIO_ATTR_NONE, false, channel);
+
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_power_min, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_power_lcrit, HWMON_IIO_ATTR_NONE,
+				     false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_power_average_min,
+				     HWMON_IIO_ATTR_NONE, false, channel);
+
+		ch->has_rising_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, rising_alarms,
+			ARRAY_SIZE(rising_alarms));
+		ch->has_falling_alarm |= hwmon_iio_has_any_attr(ops, drvdata,
+			type, config, channel, falling_alarms,
+			ARRAY_SIZE(falling_alarms));
+		ch->has_either_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_power_alarm, channel);
+		break;
+	}
+	case hwmon_energy:
+	case hwmon_energy64:
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_energy_input, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_energy_enable, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_energy_label, channel, true);
+		break;
+	case hwmon_humidity:
+		hwmon_iio_set_attr(&ch->input, ops, drvdata, type, config,
+				   hwmon_humidity_input, channel, true);
+		hwmon_iio_set_attr(&ch->enable, ops, drvdata, type, config,
+				   hwmon_humidity_enable, channel, false);
+		hwmon_iio_set_attr(&ch->label, ops, drvdata, type, config,
+				   hwmon_humidity_label, channel, true);
+
+		hwmon_iio_set_thresh(&ch->rising, ops, drvdata, type, config,
+				     hwmon_humidity_max,
+				     hwmon_humidity_max_hyst, false, channel);
+		hwmon_iio_set_thresh(&ch->falling, ops, drvdata, type, config,
+				     hwmon_humidity_min,
+				     hwmon_humidity_min_hyst, false, channel);
+
+		ch->has_rising_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_humidity_max_alarm, channel);
+		ch->has_falling_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_humidity_min_alarm, channel);
+		ch->has_either_alarm |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_humidity_alarm, channel);
+		ch->has_fault |= !!hwmon_iio_attr_mode(ops, drvdata,
+			type, config, hwmon_humidity_fault, channel);
+		break;
+	default:
+		break;
+	}
+}
+
+static void hwmon_iio_parse_chip_attrs(struct hwmon_iio_data *data,
+				       const struct hwmon_ops *ops,
+				       const void *drvdata,
+				       const struct hwmon_channel_info *info)
+{
+	int j;
+
+	for (j = 0; info->config[j]; j++) {
+		u32 cfg = info->config[j];
+		umode_t mode;
+
+		if (!data->update_interval.mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg,
+						   hwmon_chip_update_interval,
+						   j);
+			if (mode) {
+				data->update_interval.channel = j;
+				data->update_interval.mode = mode;
+			}
+		}
+		if (!data->update_interval_us.mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg,
+						   hwmon_chip_update_interval_us,
+						   j);
+			if (mode) {
+				data->update_interval_us.channel = j;
+				data->update_interval_us.mode = mode;
+			}
+		}
+		if (!data->samples.mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg, hwmon_chip_samples, j);
+			if (mode) {
+				data->samples.channel = j;
+				data->samples.mode = mode;
+			}
+		}
+		if (!data->type_samples[hwmon_temp].mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg,
+						   hwmon_chip_temp_samples, j);
+			if (mode) {
+				data->type_samples[hwmon_temp].channel = j;
+				data->type_samples[hwmon_temp].mode = mode;
+			}
+		}
+		if (!data->type_samples[hwmon_in].mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg, hwmon_chip_in_samples,
+						   j);
+			if (mode) {
+				data->type_samples[hwmon_in].channel = j;
+				data->type_samples[hwmon_in].mode = mode;
+			}
+		}
+		if (!data->type_samples[hwmon_curr].mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg,
+						   hwmon_chip_curr_samples, j);
+			if (mode) {
+				data->type_samples[hwmon_curr].channel = j;
+				data->type_samples[hwmon_curr].mode = mode;
+			}
+		}
+		if (!data->type_samples[hwmon_power].mode) {
+			mode = hwmon_iio_attr_mode(ops, drvdata, hwmon_chip,
+						   cfg,
+						   hwmon_chip_power_samples, j);
+			if (mode) {
+				data->type_samples[hwmon_power].channel = j;
+				data->type_samples[hwmon_power].mode = mode;
+			}
+		}
+	}
+}
+
+static struct hwmon_iio_chan *
+hwmon_iio_find_chan(struct hwmon_iio_data *data, unsigned int num_chans,
+		    enum iio_chan_type iio_type, int hwmon_channel)
+{
+	unsigned int i;
+
+	for (i = 0; i < num_chans; i++) {
+		if (data->chans[i].iio_type == iio_type &&
+		    data->chans[i].hwmon_channel == hwmon_channel)
+			return &data->chans[i];
+	}
+
+	return NULL;
+}
+
+static void hwmon_iio_free_dev(void *indio_dev)
+{
+	iio_device_free(indio_dev);
+}
+
+static void hwmon_iio_remove(void *data)
+{
+	struct hwmon_device *hwdev = data;
+
+	guard(spinlock_irqsave)(&hwdev->iio_event_lock);
+	WRITE_ONCE(hwdev->indio_dev, NULL);
+}
+
+int hwmon_iio_register(struct device *hdev)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_chip_info *chip = hwdev->chip;
+	const struct hwmon_channel_info * const *info = chip->info;
+	void *drvdata = dev_get_drvdata(hdev);
+	struct iio_dev *indio_dev;
+	struct hwmon_iio_data *data;
+	unsigned int max_chans = 0, num_chans = 0, total_chans, u;
+	size_t off_chans, priv_size;
+	size_t off_scan_map, off_scan_buf, scan_buf_size;
+	bool has_label = false, has_write_raw = false;
+	bool has_read_event = false, has_write_event = false;
+	bool has_samp_freq;
+	int i, err;
+
+	for (i = 0; info[i]; i++) {
+		enum iio_chan_type iio_type;
+		int j;
+
+		if (hwmon_to_iio_chan_type(info[i]->type, &iio_type))
+			continue;
+
+		for (j = 0; info[i]->config[j]; j++)
+			max_chans++;
+	}
+
+	if (!max_chans)
+		return 0;
+
+	total_chans = max_chans + 1; /* +1 for IIO_CHAN_SOFT_TIMESTAMP */
+
+	off_chans = ALIGN(struct_size(data, chans, max_chans),
+			  __alignof__(struct iio_chan_spec));
+	priv_size = off_chans + array_size(total_chans,
+					   sizeof(struct iio_chan_spec));
+	off_scan_map = ALIGN(priv_size, __alignof__(unsigned int));
+	off_scan_buf = ALIGN(off_scan_map + array_size(max_chans,
+						       sizeof(unsigned int)),
+			     sizeof(s64));
+	scan_buf_size = array_size(max_chans + 1, sizeof(s64));
+	priv_size = off_scan_buf + scan_buf_size;
+	if (priv_size > INT_MAX)
+		return -ENOMEM;
+
+	indio_dev = iio_device_alloc(hdev->parent, priv_size);
+	if (!indio_dev)
+		return -ENOMEM;
+
+	data = iio_priv(indio_dev);
+	data->hdev = hdev;
+	data->channels = (struct iio_chan_spec *)((u8 *)data + off_chans);
+	data->scan_to_chan = (unsigned int *)((u8 *)data + off_scan_map);
+	data->scan_buf = (u8 *)data + off_scan_buf;
+	data->scan_buf_size = scan_buf_size;
+
+	for (i = 0; info[i]; i++) {
+		enum iio_chan_type iio_type;
+		int j;
+
+		if (info[i]->type == hwmon_chip) {
+			hwmon_iio_parse_chip_attrs(data, chip->ops, drvdata,
+						   info[i]);
+			continue;
+		}
+
+		if (hwmon_to_iio_chan_type(info[i]->type, &iio_type))
+			continue;
+
+		for (j = 0; info[i]->config[j]; j++) {
+			struct hwmon_iio_chan *ch;
+
+			ch = hwmon_iio_find_chan(data, num_chans, iio_type, j);
+			if (!ch) {
+				ch = &data->chans[num_chans++];
+				hwmon_iio_init_chan(ch, info[i]->type,
+						    iio_type, j);
+			}
+			hwmon_iio_populate_chan(ch, chip->ops, drvdata,
+						info[i]->type,
+						info[i]->config[j], j);
+		}
+	}
+
+	for (u = 0; u < num_chans; u++) {
+		if (!hwmon_iio_chan_has_content(&data->chans[u]))
+			continue;
+		if (data->num_data_chans != u)
+			data->chans[data->num_data_chans] = data->chans[u];
+		data->num_data_chans++;
+	}
+
+	if (!data->num_data_chans) {
+		iio_device_free(indio_dev);
+		return 0;
+	}
+
+	has_samp_freq = data->update_interval_us.mode ||
+			data->update_interval.mode;
+	if ((data->update_interval_us.mode & 0222) ||
+	    (data->update_interval.mode & 0222))
+		has_write_raw = true;
+
+	for (u = 0; u < data->num_data_chans; u++) {
+		struct hwmon_iio_chan *ch = &data->chans[u];
+		struct iio_chan_spec *spec = &data->channels[u];
+		unsigned int n_ev = 0;
+
+		scnprintf(ch->datasheet_name, sizeof(ch->datasheet_name),
+			  "%s%d", hwmon_iio_chan_prefix(ch->hwmon_type),
+			  ch->hwmon_channel + hwmon_attr_base(ch->hwmon_type));
+
+		*spec = (struct iio_chan_spec) {
+			.type = ch->iio_type,
+			.indexed = 1,
+			.channel = ch->iio_channel,
+			.address = u,
+			.datasheet_name = ch->datasheet_name,
+			.scan_index = -1,
+		};
+
+		if (ch->input.attr != HWMON_IIO_ATTR_NONE) {
+			if (spec->type == IIO_POWER || spec->type == IIO_ENERGY)
+				spec->info_mask_separate |= BIT(IIO_CHAN_INFO_RAW);
+			else
+				spec->info_mask_separate |= BIT(IIO_CHAN_INFO_PROCESSED);
+		}
+		if (ch->average.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_AVERAGE_RAW);
+		if (ch->peak.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_PEAK);
+		if (ch->trough.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_TROUGH);
+		if (ch->enable.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_ENABLE);
+		if (ch->calibbias.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_CALIBBIAS);
+		if (ch->int_time.attr != HWMON_IIO_ATTR_NONE)
+			spec->info_mask_separate |= BIT(IIO_CHAN_INFO_INT_TIME);
+
+		if (spec->type == IIO_POWER || spec->type == IIO_ENERGY)
+			spec->info_mask_shared_by_type |= BIT(IIO_CHAN_INFO_SCALE);
+
+		if (data->type_samples[ch->hwmon_type].mode) {
+			spec->info_mask_shared_by_type |=
+				BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO);
+			if (data->type_samples[ch->hwmon_type].mode & 0222)
+				has_write_raw = true;
+		} else if (data->samples.mode) {
+			spec->info_mask_shared_by_all |=
+				BIT(IIO_CHAN_INFO_OVERSAMPLING_RATIO);
+			if (data->samples.mode & 0222)
+				has_write_raw = true;
+		}
+
+		if (has_samp_freq)
+			spec->info_mask_shared_by_all |= BIT(IIO_CHAN_INFO_SAMP_FREQ);
+
+		if (ch->label.attr != HWMON_IIO_ATTR_NONE)
+			has_label = true;
+
+		if ((ch->enable.mode & 0222) || (ch->calibbias.mode & 0222) ||
+		    (ch->int_time.mode & 0222))
+			has_write_raw = true;
+
+		if (ch->rising.val.attr != HWMON_IIO_ATTR_NONE ||
+		    ch->has_rising_alarm) {
+			struct iio_event_spec *ev = &ch->event_specs[n_ev++];
+
+			ev->type = IIO_EV_TYPE_THRESH;
+			ev->dir = IIO_EV_DIR_RISING;
+			if (ch->rising.val.attr != HWMON_IIO_ATTR_NONE)
+				ev->mask_separate |= BIT(IIO_EV_INFO_VALUE);
+			if (ch->rising.hyst.attr != HWMON_IIO_ATTR_NONE)
+				ev->mask_separate |= BIT(IIO_EV_INFO_HYSTERESIS);
+		}
+
+		if (ch->falling.val.attr != HWMON_IIO_ATTR_NONE ||
+		    ch->has_falling_alarm) {
+			struct iio_event_spec *ev = &ch->event_specs[n_ev++];
+
+			ev->type = IIO_EV_TYPE_THRESH;
+			ev->dir = IIO_EV_DIR_FALLING;
+			if (ch->falling.val.attr != HWMON_IIO_ATTR_NONE)
+				ev->mask_separate |= BIT(IIO_EV_INFO_VALUE);
+			if (ch->falling.hyst.attr != HWMON_IIO_ATTR_NONE)
+				ev->mask_separate |= BIT(IIO_EV_INFO_HYSTERESIS);
+		}
+
+		if (ch->has_either_alarm) {
+			struct iio_event_spec *ev = &ch->event_specs[n_ev++];
+
+			ev->type = IIO_EV_TYPE_THRESH;
+			ev->dir = IIO_EV_DIR_EITHER;
+		}
+
+		if (ch->has_fault) {
+			struct iio_event_spec *ev = &ch->event_specs[n_ev++];
+
+			ev->type = IIO_EV_TYPE_FAULT;
+			ev->dir = IIO_EV_DIR_NONE;
+		}
+
+		if (n_ev) {
+			spec->event_spec = ch->event_specs;
+			spec->num_event_specs = n_ev;
+		}
+
+		if ((ch->rising.val.mode & 0444) ||
+		    (ch->rising.hyst.mode & 0444) ||
+		    (ch->falling.val.mode & 0444) ||
+		    (ch->falling.hyst.mode & 0444))
+			has_read_event = true;
+
+		if ((ch->rising.val.mode & 0222) ||
+		    (ch->rising.hyst.mode & 0222) ||
+		    (ch->falling.val.mode & 0222) ||
+		    (ch->falling.hyst.mode & 0222))
+			has_write_event = true;
+
+		if (ch->input.attr != HWMON_IIO_ATTR_NONE ||
+		    ch->average.attr != HWMON_IIO_ATTR_NONE) {
+			spec->scan_index = data->num_scan_chans;
+			spec->scan_type.format = IIO_SCAN_FORMAT_SIGNED_INT;
+			spec->scan_type.endianness = IIO_CPU;
+			if (spec->type == IIO_POWER || spec->type == IIO_ENERGY) {
+				spec->scan_type.realbits = 64;
+				spec->scan_type.storagebits = 64;
+			} else {
+				spec->scan_type.realbits = 32;
+				spec->scan_type.storagebits = 32;
+			}
+			data->scan_to_chan[data->num_scan_chans++] = u;
+		}
+	}
+
+	data->info.read_raw = hwmon_iio_read_raw;
+	if (has_write_raw && chip->ops->write) {
+		data->info.write_raw = hwmon_iio_write_raw;
+		data->info.write_raw_get_fmt = hwmon_iio_write_raw_get_fmt;
+	}
+	if (has_label && chip->ops->read_string)
+		data->info.read_label = hwmon_iio_read_label;
+	if (has_read_event && chip->ops->read)
+		data->info.read_event_value = hwmon_iio_read_event_value;
+	if (has_write_event && chip->ops->write)
+		data->info.write_event_value = hwmon_iio_write_event_value;
+
+	indio_dev->name = hwdev->name;
+	indio_dev->label = hwdev->label;
+	indio_dev->info = &data->info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = data->channels;
+	indio_dev->num_channels = data->num_data_chans;
+
+	if ((!hdev->parent || !dev_fwnode(hdev->parent)) && hdev->of_node)
+		device_set_node(&indio_dev->dev, of_fwnode_handle(hdev->of_node));
+
+	err = devm_add_action_or_reset(hdev, hwmon_iio_free_dev, indio_dev);
+	if (err)
+		return err;
+
+	if (data->num_scan_chans) {
+		data->channels[data->num_data_chans] =
+			IIO_CHAN_SOFT_TIMESTAMP(data->num_scan_chans);
+		indio_dev->num_channels = data->num_data_chans + 1;
+
+		err = devm_iio_triggered_buffer_setup(hdev, indio_dev, NULL,
+						      hwmon_iio_trigger_handler,
+						      NULL);
+		if (err)
+			return err;
+	}
+
+	err = devm_iio_device_register(hdev, indio_dev);
+	if (err)
+		return err;
+
+	spin_lock_init(&hwdev->iio_event_lock);
+	/*
+	 * Ensure iio_event_lock is initialized before indio_dev becomes
+	 * visible to hwmon_iio_notify().
+	 */
+	smp_store_release(&hwdev->indio_dev, indio_dev);
+
+	return devm_add_action_or_reset(hdev, hwmon_iio_remove, hwdev);
+}
+
+static int hwmon_iio_map_event(enum hwmon_sensor_types type, u32 attr,
+			       enum iio_chan_type *iio_type,
+			       enum iio_event_type *ev_type,
+			       enum iio_event_direction *ev_dir)
+{
+	switch (type) {
+	case hwmon_temp:
+		*iio_type = IIO_TEMP;
+		switch (attr) {
+		case hwmon_temp_max_alarm:
+		case hwmon_temp_crit_alarm:
+		case hwmon_temp_emergency_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_RISING;
+			return 0;
+		case hwmon_temp_min_alarm:
+		case hwmon_temp_lcrit_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_FALLING;
+			return 0;
+		case hwmon_temp_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_EITHER;
+			return 0;
+		case hwmon_temp_fault:
+			*ev_type = IIO_EV_TYPE_FAULT;
+			*ev_dir = IIO_EV_DIR_NONE;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_in:
+		*iio_type = IIO_VOLTAGE;
+		switch (attr) {
+		case hwmon_in_max_alarm:
+		case hwmon_in_crit_alarm:
+		case hwmon_in_emergency_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_RISING;
+			return 0;
+		case hwmon_in_min_alarm:
+		case hwmon_in_lcrit_alarm:
+		case hwmon_in_lemergency_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_FALLING;
+			return 0;
+		case hwmon_in_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_EITHER;
+			return 0;
+		case hwmon_in_fault:
+			*ev_type = IIO_EV_TYPE_FAULT;
+			*ev_dir = IIO_EV_DIR_NONE;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_curr:
+		*iio_type = IIO_CURRENT;
+		switch (attr) {
+		case hwmon_curr_max_alarm:
+		case hwmon_curr_crit_alarm:
+		case hwmon_curr_emergency_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_RISING;
+			return 0;
+		case hwmon_curr_min_alarm:
+		case hwmon_curr_lcrit_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_FALLING;
+			return 0;
+		case hwmon_curr_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_EITHER;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_power:
+		*iio_type = IIO_POWER;
+		switch (attr) {
+		case hwmon_power_max_alarm:
+		case hwmon_power_crit_alarm:
+		case hwmon_power_cap_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_RISING;
+			return 0;
+		case hwmon_power_min_alarm:
+		case hwmon_power_lcrit_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_FALLING;
+			return 0;
+		case hwmon_power_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_EITHER;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	case hwmon_humidity:
+		*iio_type = IIO_HUMIDITYRELATIVE;
+		switch (attr) {
+		case hwmon_humidity_max_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_RISING;
+			return 0;
+		case hwmon_humidity_min_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_FALLING;
+			return 0;
+		case hwmon_humidity_alarm:
+			*ev_type = IIO_EV_TYPE_THRESH;
+			*ev_dir = IIO_EV_DIR_EITHER;
+			return 0;
+		case hwmon_humidity_fault:
+			*ev_type = IIO_EV_TYPE_FAULT;
+			*ev_dir = IIO_EV_DIR_NONE;
+			return 0;
+		default:
+			return -EOPNOTSUPP;
+		}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+void hwmon_iio_notify(struct device *dev, enum hwmon_sensor_types type,
+		      u32 attr, int channel)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(dev);
+	enum iio_chan_type iio_type;
+	enum iio_event_type ev_type;
+	enum iio_event_direction ev_dir;
+	struct hwmon_iio_data *data;
+	struct hwmon_iio_chan *ch;
+	u64 ev_code;
+
+	/* Pairs with smp_store_release() in hwmon_iio_register(). */
+	if (!smp_load_acquire(&hwdev->indio_dev))
+		return;
+
+	if (hwmon_iio_map_event(type, attr, &iio_type, &ev_type, &ev_dir))
+		return;
+
+	guard(spinlock_irqsave)(&hwdev->iio_event_lock);
+
+	if (!hwdev->indio_dev)
+		return;
+
+	data = iio_priv(hwdev->indio_dev);
+	ch = hwmon_iio_find_chan(data, data->num_data_chans, iio_type, channel);
+	if (!ch)
+		return;
+
+	ev_code = IIO_UNMOD_EVENT_CODE(iio_type, ch->iio_channel,
+				       ev_type, ev_dir);
+	iio_push_event(hwdev->indio_dev, ev_code,
+		       iio_get_time_ns(hwdev->indio_dev));
+}
diff --git a/include/linux/hwmon.h b/include/linux/hwmon.h
index a3a7d27f3b5f..3a7c12bdaa88 100644
--- a/include/linux/hwmon.h
+++ b/include/linux/hwmon.h
@@ -39,6 +39,7 @@ enum hwmon_chip_attributes {
 	hwmon_chip_curr_reset_history,
 	hwmon_chip_power_reset_history,
 	hwmon_chip_register_tz,
+	hwmon_chip_register_iio,
 	hwmon_chip_update_interval,
 	hwmon_chip_update_interval_us,
 	hwmon_chip_alarms,
@@ -56,6 +57,7 @@ enum hwmon_chip_attributes {
 #define HWMON_C_CURR_RESET_HISTORY	BIT(hwmon_chip_curr_reset_history)
 #define HWMON_C_POWER_RESET_HISTORY	BIT(hwmon_chip_power_reset_history)
 #define HWMON_C_REGISTER_TZ		BIT(hwmon_chip_register_tz)
+#define HWMON_C_REGISTER_IIO		BIT(hwmon_chip_register_iio)
 #define HWMON_C_UPDATE_INTERVAL		BIT(hwmon_chip_update_interval)
 #define HWMON_C_UPDATE_INTERVAL_US	BIT(hwmon_chip_update_interval_us)
 #define HWMON_C_ALARMS			BIT(hwmon_chip_alarms)
-- 
2.45.2

