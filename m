Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730964;
	b=fCQBJhOZu6v5GtaxVsJynlPAQxoColoxC8g43zRVS2czTT/fmPuzWx+dfuAQOr1LoF0w
	 H/PY03VfOS2WsQIPCgUGxtyv/s82MEnS66ctWNAZAhTlGmkhhJ88lSICFBIsbey2UHRZR
	 /Ifr5yFZZ1O/6SrKvavGq/XnfB96523/5Q4v9IXIiSOUavbv+0uDMTASFSF/FLuNvMynu
	 A2XPZqNKwaKOSJJf5Jm0UP0hjttl/jNswLHNkrDYU6VvnEjtSNcRFP63wooV+sS1CCuiJ
	 1HMZJT5vRY0/9h/YqwUWPW/xBb7uz4WIT5eCow0KiIU11wCnAk4oa05O1rcrFLxNLog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
	b=tZT+7BDkKO8jLnmp9JAUWRQb0RkgoXfa5wJycEDJHcwMpoyriyim9Qg6UFRAn9XeFdWe
	 +cNYk/htfsRVuAJZnZ9uzl844j/C5/wAeasO6zMOTRAT/BRjSTwbPQiRtUGUrkgvXrc8p
	 LrbnpguGDuG/R6I2/pQyjaUK0g/Vjz2tk8uGKWV0SGuBYbGut4rNbJxBGZ4QgZkOVfqTg
	 z/VgQJpC8286fRmatQ1K3piWM88WbvIEwUrTz/KB/nXbmJcQNMpkzL3RkxFEYjU8aYEt9
	 vkw4BXZhBCVEknj6ZlU8mVfR4JXr4neQKGQbOrVN8U6voazfkmcwyD/8ywXzdWzvIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2+q5TYi;
	arc=none smtp.remote-ip=209.85.208.198
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com [209.85.208.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2B4606A336
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2B4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2+q5TYi
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ae4b12aa45so18607191fa.3
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730961; x=1797335761; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
        b=g2+q5TYiWL7ufIZ4zlhWDimxt9YqvnhveXWCXVEiy1kDVRPAa8XlgBIiKJNUoRFj5g
         NcTCg9vW8kSa3dC7qjU/5y3O0Z7FBHSwhtxk/hO0G59zvEBo3WHFb4xzdY69G4s1/OXs
         Ln8UDv7jqOJwWdXK2dwPC6InteNkwW0kUmKvwVVPHazs2b7q1P895WlzPBaOfovWmjI8
         3dD7Rioq9I4IEoCDFyjsXOGk0QuUb5unwyepPfZ8RYuqh/O2tKCF015C7NXi9YwW8Ww1
         sBFgtO22tL0F6OwxgQDtWQMFK88lNZH6geUOUy8EWvB6zB/yS50s5GGIZ8AK5N0/oJsa
         fM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730961; x=1797335761;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swb+OkoKrtT8NRknFgv3pk6KHwqVGdSCLjWKTu9I2eY=;
        b=k7pDGflBDPc5Oow2QrxiWYXo1SpwtcV+T6mJx4D6MrcmhC+ZjOKRhemDrGiom7ob1A
         OBnBN264pfhX+jE0xspG7IziSqiNOeLDajNfMxKFtV719kf64L6lafNkpOlyOI3SHVUg
         khHQe+E5Cik171OqFPkr2k7B3hmUFChCey7DqAzTFv/payAgDsrJFohX7VHryhFlY4mW
         gA4wsxowfL040XdCH9TtLg9CPmuYY8ttzNK2TRbSe27eCflYijmCwx6kcCCYLGu3XVR5
         7JKSkowauZSDFGSyBIkEdaLwTyFPzDibzUX3kJL2LZDhAqnzi5BpoxCQGXIrzScQRgWE
         aD2A==
X-Forwarded-Encrypted: i=1; AL+hErHCRY8XHu8LPQmzYT4Nn1IxEZXd6VzJZm/Z1eyWYbSBODhxGZTi57oL1O3m5w6DiLvTASigLd7rUmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uElL3g5Ga6splC04KFQROFRrVgJVV8Is3vvxcYdZZvs/sucFpKA
	gzpLZsJK5ltW2O/en0oyynmG+Rk7H0vmLZtclUFk//N5rYZpnu/w6EfwMTr0nVOr4KqGIiGNgf2
	xxEKdn1V+sg==
X-Received: from ljbbf34.prod.google.com ([2002:a2e:aa22:0:b0:3af:f8fe:c9ab])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a2e:8a9c:0:b0:3b0:122:d148
 with SMTP id 38308e7fff4ca-3b0040465f9mr29992901fa.2.1796730960860; Tue, 08
 Dec 2026 03:56:00 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:54 +0000
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-1-dbalint@google.com>
Subject: [PATCH v4 0/2] Introduce cros_ec power monitoring
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds the ChromeOS EC On-Device Power Monitoring
(cros_ec_pwrmon) driver to read onboard power-monitoring ADCs, such as
PAC194x, wired through the embedded controller (EC).

Several ChromeOS platforms are equipped with onboard ADCs connected to
the EC via I2C. The driver interfaces with the EC via the existing
EC_CMD_PWRMON host command API and EC_MKBP_EVENT_PWRMON events to manage
ADC accumulation and expose per-rail accumulated energy through IIO
energy channels and a triggered buffer. The driver is only loaded when
EC_FEATURE_PWRMON is advertised by the EC.

This is a borderline case between IIO and hwmon. IIO is used rather than
hwmon [1] because userspace queries all rails (up to 64) together as a
coherent frame -- for example, to compare per-rail drain contributions
across device-state transitions (such as screen on/off triggering a
snapshot) and to correlate fine-grained ODPM frames with other
timestamped system diagnostics for off-device per-process, per-rail
energy attribution, where relative deltas across channels are as
important as absolute values. Since a single EC latch and MKBP delivery
takes non-trivial bus time, latching per sysfs read across 64 files
would introduce significant inter-channel skid and redundant EC work.
While driver-side caching in hwmon could avoid per-read latching, hwmon
has neither an on-demand trigger ABI to force a fresh latch nor a
timestamp ABI to report the actual latch time (or expose whether a read
hit cached data or crossed a mid-sweep cache expiry), making IIO's
explicit trigger, latch timestamp, and single buffer read a cleaner fit.

Reference to detailed v1 discussion:
[1] https://lore.kernel.org/linux-iio/20261120091022.1459658-1-dbalint@google.com/

Changes in v4:
- Switched energy calculation to mul_u64_u64_div_u64().
- Removed redundant st->lock mutex (and <linux/mutex.h>).
- Documented inline that accumulated_energy is intentionally never
  reset.

Changes in v3:
- Used IIO_DECLARE_BUFFER_WITH_TS() for the scan buffer in
  struct cros_ec_pwrmon_state.
- Replaced scoped_guard() with guard() in cros_ec_pwrmon_notify().
- Switched devm_kcalloc() allocations to devm_kzalloc_objs().
- Re-initialized struct ec_params_pwrmon and initialized
  struct iio_chan_spec entries with compound literals in probe().

Changes in v2:
- Dropped v1 patch 1/3 ("platform/chrome: cros_ec: fix alignment of
  ec_params_pwrmon"), already applied to chrome-platform/for-next
  (346739bcdf65).
- Replaced custom multi-value energy_value sysfs attribute and its ABI
  doc with standard buffer-only IIO_ENERGY channels (.read_label, scale)
  and an IIO triggered buffer with IIO_CHAN_SOFT_TIMESTAMP
  (CLOCK_BOOTTIME); selected IIO_BUFFER and IIO_TRIGGERED_BUFFER in
  Kconfig.
- Replaced wait_queue_head_t with struct completion.
- Grouped per-channel state into struct cros_ec_pwrmon_chan, and used
  aligned_u64 scan buffer.
- Switched EC host commands from legacy cros_ec_cmd_xfer_status() to
  cros_ec_cmd(), which manages msg buffers and cleanup automatically.
- Dropped redundant st->ec and st->msg fields, used local params/resp
  variables instead of casts.
- Added an event_size check in the MKBP notifier.
- Fixed signed/unsigned energy integration and channel counting for
  duplicate/out-of-range MKBP events; returned -EINVAL for missing
  channel labels.
- Switched probe error paths to dev_err_probe(), clamped channel count
  with min(), hardcoded indio_dev->name to "cros-ec-pwrmon", switched to
  devm_blocking_notifier_chain_register(), dropped direct
  <linux/mod_devicetable.h> include, and used named initializer with
  "{ }" sentinel in cros_ec_pwrmon_id[].
- Capitalized "Load" in the mfd patch subject.

Daniel Balint (2):
  iio: adc: add cros_ec_pwrmon driver
  mfd: cros_ec: Load cros_ec_pwrmon on supported ECs

 MAINTAINERS                      |   7 +
 drivers/iio/adc/Kconfig          |  13 ++
 drivers/iio/adc/Makefile         |   1 +
 drivers/iio/adc/cros_ec_pwrmon.c | 366 +++++++++++++++++++++++++++++++
 drivers/mfd/cros_ec_dev.c        |   9 +
 5 files changed, 396 insertions(+)
 create mode 100644 drivers/iio/adc/cros_ec_pwrmon.c

Interdiff against v3:
diff --git a/drivers/iio/adc/cros_ec_pwrmon.c b/drivers/iio/adc/cros_ec_pwrmon.c
index a477b1790394..7cf2561d75fd 100644
--- a/drivers/iio/adc/cros_ec_pwrmon.c
+++ b/drivers/iio/adc/cros_ec_pwrmon.c
@@ -17,7 +17,6 @@
 #include <linux/math64.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
-#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_data/cros_ec_commands.h>
 #include <linux/platform_data/cros_ec_proto.h>
@@ -42,8 +41,6 @@ struct cros_ec_pwrmon_chan {
 struct cros_ec_pwrmon_state {
 	struct device *dev;
 	struct cros_ec_dev *ec_dev;
-	/* Serializes EC host commands and energy accumulation state */
-	struct mutex lock;
 	/* Protects MKBP event results and collection state */
 	spinlock_t event_lock;
 	struct notifier_block notifier;
@@ -153,9 +150,10 @@ static int cros_ec_pwrmon_latch(struct iio_dev *indio_dev, s64 *timestamp_ns)
 		if (st->chans[i].latched_power <= 0)
 			continue;
 
+		/* Cumulative energy in microjoules; intentionally never reset */
 		st->chans[i].accumulated_energy +=
-			div_u64((u64)st->chans[i].latched_power * duration_ms,
-				MSEC_PER_SEC);
+			mul_u64_u64_div_u64(st->chans[i].latched_power,
+					    duration_ms, MSEC_PER_SEC);
 	}
 
 	return 0;
@@ -166,19 +164,16 @@ static irqreturn_t cros_ec_pwrmon_trigger_handler(int irq, void *p)
 	struct iio_poll_func *pf = p;
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct cros_ec_pwrmon_state *st = iio_priv(indio_dev);
+	unsigned int bit, j = 0;
 	s64 timestamp_ns;
 
-	scoped_guard(mutex, &st->lock) {
-		unsigned int bit, j = 0;
+	if (!cros_ec_pwrmon_latch(indio_dev, &timestamp_ns)) {
+		iio_for_each_active_channel(indio_dev, bit)
+			st->scan[j++] = st->chans[bit].accumulated_energy;
 
-		if (!cros_ec_pwrmon_latch(indio_dev, &timestamp_ns)) {
-			iio_for_each_active_channel(indio_dev, bit)
-				st->scan[j++] = st->chans[bit].accumulated_energy;
-
-			iio_push_to_buffers_with_ts(indio_dev, st->scan,
-						    sizeof(st->scan),
-						    timestamp_ns);
-		}
+		iio_push_to_buffers_with_ts(indio_dev, st->scan,
+					    sizeof(st->scan),
+					    timestamp_ns);
 	}
 
 	iio_trigger_notify_done(indio_dev->trig);
@@ -228,8 +223,6 @@ static void cros_ec_pwrmon_stop(void *data)
 	};
 	int ret;
 
-	guard(mutex)(&st->lock);
-
 	ret = cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
 			  &params, sizeof(params), NULL, 0);
 	if (ret < 0)
@@ -259,10 +252,6 @@ static int cros_ec_pwrmon_probe(struct platform_device *pdev)
 	spin_lock_init(&st->event_lock);
 	init_completion(&st->comp);
 
-	ret = devm_mutex_init(dev, &st->lock);
-	if (ret)
-		return ret;
-
 	/* Start power accumulators */
 	params = (struct ec_params_pwrmon) {
 		.cmd = EC_PWRMON_START,

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1.987.g2ec0ab4260-goog

