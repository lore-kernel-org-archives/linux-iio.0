Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015513;
	b=TfYRNdsCHT5029VvMLixg4+sQvDBphJTVnYPQcBT9G5awQrY50ERydxNtyKrPjA/0LHK
	 4uinazNB17+vicGrXVoLkyRK087V3uHcIghMQOMvABm3eqws9faHstk+K05sNjjvBlC4G
	 O2UOjTaui4flt5sM2uhaUBjP/4wYB14PN2fAHCA6QeynCPMAEovDbENo43D+ZQQ+hUzAn
	 xZTOtz2fQJ3tJ6xIm+Ahxv6Ke/yJGvlOdh9nQDWVymnK9IR7jcUhT583gA79n7ZLD4jMZ
	 uUu5j0Yv+zhTTwDHg6dnOEJIWwPHJY1eGt7usDVuhZ079Cl8j5fYp7/TdJaIBHqyqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ol+4Tk+lhgTI2WtSQ8xUuxcQmt2IPc17gPee0qzha+8=;
	b=a9yDLZXngbsg8Wbh2Swi462EqyYuA8RRNYmjdAf0VAq4Ki2yJHfi3hVCJXPvmGDkEqBf
	 RPNxZCBh93PF/INIeCtzvDE21RYhDNsxq4l2mq7mkZ1Hi/odOAr+szMOxeB76r1dB9UpZ
	 hYKMKEVvaLaSWOo5p2u0gP0HqB36qEs+d4YBAHJkQpl9nNRKfeL3ToGtoPBJXLIdr6V+x
	 CdpwwqXr9zclXM+CzPvmXngX/ToCGKL7D+bhMksQiE3vKdW39OqTv2KeEy1ix3rx+QwNG
	 qYuM52Vl5lQWCOeQAKNaNmtFq1UggR6kuYR/u1A1RazviCyQgG5DL10X6sMn2jrPcMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mtTtf5Uw;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45A3606A327;
	Fri, 11 Dec 2026 18:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45A3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mtTtf5Uw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797015513; x=1828551513;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Ol+4Tk+lhgTI2WtSQ8xUuxcQmt2IPc17gPee0qzha+8=;
  b=mtTtf5Uw4gSPehREfh8gXxTAjEgFCGokbclZV90PJTP3UGHRLPKxhHvi
   INSnPelux88J4vmV5Wjkqf4Kq+5hVWtodXu1JHXZK4x8qmLZxnOA9i5Wg
   tIYaFKI+IKqSQwt/KaRF7sg7m/w3C1SrR2AWawjm3Jg8al0qbPXYzNDNB
   s6TmUv1NRNPMHmDgWZBeRnLaeYeHXhm541QLjkGchDzhEEz4xE3QjgCbr
   YFElK6QOgxeMDgdFYXCTqph9QG/Dq6S78uYfXlEIhobhaA9an2L8Pyw25
   cpG8XdjA4ZXBzl4KiazvyNEebIRs/5+Xj1Anwu94lIVVoAT0jWiEFcnvv
   w==;
X-CSE-ConnectionGUID: RYfD+v6tTn6QXNQLv2YRSg==
X-CSE-MsgGUID: o4eK218UTdmV01SPZM4/aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6050673"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6050673"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:58:32 -0800
X-CSE-ConnectionGUID: Cz+abVFzSkiD5zxkR1LzUA==
X-CSE-MsgGUID: slWb+/+UT5KFmb7RggCrgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16135464"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 10:58:32 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: jic23@kernel.org,
	andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Shan Rizvi <shan@rizvi.nu>
Subject: [PATCH] iio: hid-sensors: Limit the poll interval when powering on
Date: Fri, 11 Dec 2026 10:58:10 -0800
Message-ID: <20261211185810.1284103-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: git-send-email 2.55.0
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

When a sensor is powered on, _hid_sensor_power_state() waits for twice
the poll interval read from the sensor, so that the first sample is
available. On some platforms the poll interval is not initialized and
has a very large value. This results in a very long sleep in
msleep_interruptible(), and the user space process reading the sensor
appears to hang.

Raw sample reads time out after 5 seconds in
sensor_hub_input_attr_get_raw_value(), so there is no point in waiting
longer than that. When the poll interval is more than 2 seconds, set
the poll interval to 2 seconds, which limits the wait to 4 seconds.

Also when reading the poll interval fails, hid_sensor_read_poll_value()
returns -EINVAL, which is passed to msleep_interruptible() as a huge
unsigned value. Don't wait in this case.

Fixes: 2b89635e9a9e ("iio: hid_sensor_hub: Common PM functions")
Reported-by: Shan Rizvi <shan@rizvi.nu>
Closes: https://lore.kernel.org/all/179591783777.39.15448655394533903125@rizvi.nu/
Tested-by: Shan Rizvi <shan@rizvi.nu>
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
 .../common/hid-sensors/hid-sensor-trigger.c   | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
index 60808e2430ca..33d38ea7b308 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -82,6 +82,36 @@ static const struct iio_dev_attr *hid_sensor_fifo_attributes[] = {
 	NULL,
 };
 
+/*
+ * Raw sample reads time out after 5 seconds, and the power on path waits for
+ * twice the poll interval. Limit the poll interval, so that the wait is within
+ * the timeout.
+ */
+#define HID_SENSOR_MAX_POLL_INTERVAL_MS	2000
+
+static s32 hid_sensor_limit_poll_value(struct hid_sensor_common *st)
+{
+	s32 poll_value, value;
+
+	poll_value = hid_sensor_read_poll_value(st);
+	if (poll_value < 0)
+		return 0;
+
+	if (poll_value <= HID_SENSOR_MAX_POLL_INTERVAL_MS)
+		return poll_value;
+
+	if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
+		value = HID_SENSOR_MAX_POLL_INTERVAL_MS / MSEC_PER_SEC;
+	else
+		value = HID_SENSOR_MAX_POLL_INTERVAL_MS;
+
+	if (!sensor_hub_set_feature(st->hsdev, st->poll.report_id,
+				    st->poll.index, sizeof(value), &value))
+		st->poll_interval = value;
+
+	return HID_SENSOR_MAX_POLL_INTERVAL_MS;
+}
+
 static int _hid_sensor_power_state(struct hid_sensor_common *st, bool state)
 {
 	int state_val;
@@ -103,7 +133,7 @@ static int _hid_sensor_power_state(struct hid_sensor_common *st, bool state)
 			st->report_state.index,
 			HID_USAGE_SENSOR_PROP_REPORTING_STATE_ALL_EVENTS_ENUM);
 
-		poll_value = hid_sensor_read_poll_value(st);
+		poll_value = hid_sensor_limit_poll_value(st);
 	} else {
 		int val;
 
-- 
2.56.0

