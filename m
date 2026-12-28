Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484825;
	b=4BNr69jdjRYt9+rPgYY9QR5uEyR2e/IbJoo8be9pWMTNxhp+ZgXo8vDLJoC1YFbtJRZ5
	 CVq/UCI6nRQGuQICxwji31syw6vl9l1vqJpt/w/hO8JoL+hr+7oyBsRL3eQUt9JNUmS35
	 R8DMbwTzOXYZn6y4EtFksMSiM6Isre/BTgIJQnG2Y5mXr62C5Uw4CcGLb/PmXlgFBhn2u
	 o9KGimWSwwAi3XVzY29UKqP1+OtVsw8WQ5Hh3NQaJW79V6F9VLD8t3l1CuYhauWCakSga
	 3P/N5YIhWqe+n4aEMjk/j2lIe2ge2wmJUERd//SW+/9J5ow0Ue3N6s3lsQjNYWfVQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
	b=oWzxHqDldlNwj0EjLi+03jEhZNfmbKNP7Tnu6y7HX0T9JjB951tD5+wJQZHsH2197zEk
	 sNZ/enCn67CTZx12Z40KBaF88uDCvQ5ShKmONbu8aKXepbs+57jTe2ZLY4cGPiU0CN5ws
	 QZnhwghRapTKg+IOR7CeYCoG22/gczRfRbbr0/Ba/UO+lvtiNbwejP4BuE8wNzNARgOgM
	 f/6vjif1l0+ehp3MXOxtc86TfpnKxv+IuthmGAlN9HC4lqukKSgsIY2Eey69Qi9qKN9T9
	 F9bC7I4SeojxnIkgX8+wMafNh13pD3RBpSfrWHHThEGDth1KPrV1vP54PrNmh1PoOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jI3X3Y0Z;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80050606A68C
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 19:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80050606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jI3X3Y0Z
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa164ef9bso7991eec.1
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 11:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484823; x=1799089623; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
        b=jI3X3Y0Z1xKP54ay9Xh0+i3sYc+k6j5cFjF/jCY/tYQdJuzPS4h+vGGEWjhvnLqLzy
         YrQsLMN8iO4YbfbjjSoRnksZAFGGNw079RCTyxPyd1gMWsN5GRpVKIPZTCj3ag77ZDBw
         1J7zpY71i7vIZSdxa97BzNlO438zbg3YVNdnkoSVE6tky8P9uFfsN93ZdoWonx6ak9s4
         g5ctm5raEpaWQiV/x6e79QDT76fh1w55dI+bGjxRdvFl/yQ0uzjNqf5sL4X+0Av4Me5K
         IH6HmJDivbBV+lURkDz/w6f/TfPueB9hdhLD/+FEt2WDLcinqG3oxrKvrdFkr3ZtvbJK
         ytew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484823; x=1799089623;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w26pP0aXt+LFBSHEL0bz8pWYRYErZgiz3hw3Ri14K+Q=;
        b=qZhT3/3ra/NFxTSpZLwobtW8i5EvN+TFnd3p0ptwTRNXxOlWHZHrJSQ/1mWk27noku
         yBuzZA1HasDVEx/GD5pZeQEGZfjhhPjnuFCDbfmvZMNJsh62afH5uSZeJ+uEXW8QoxEs
         HfBq1+aQ5OsDRDo/RMvXd7K06Ru1m8O7xUJNrkW1npTyc9fZHMscGJiU468Xg/njX/WY
         7CujtdPQledpKs4qMgIJiUsLpLVaSJvwmVBupxA9K9mNFPUwBmU2lyoFFjwl9A03SACi
         J1Jy9OJGsCL+FqA+tqKWeGh0SPbpiQWFgXxClNMkN5o9r9vznhU56rRtmbj2sSIZ5WgJ
         suhg==
X-Forwarded-Encrypted: i=1; AL+hErEXvBzuoGCNUAjVHNlhGyE6IaknNLSS0K71P2LzHeJJA0LgzX7WrAO+3/L2uY/qDj2j7XngnTeVw6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkHSak2pZIESWd1PGC3dZX9yLccamDXEMOmoSAq+x8flDSaVBr
	LofqYZNlj3LHhD/PAqqw5tkHzLMHFZy/EvgeUfvlbtykpFskuaSX9+l6GXq7tdQWJgqON+E/eIE
	xW14xHzGL8Ah0ag==
X-Received: from dycpw5.prod.google.com ([2002:a05:7300:de45:b0:351:1933:2028])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr32790135eec.1.1798484823115;
 Mon, 28 Dec 2026 11:07:03 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:54 -0800
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228190656.3444885-1-scollyer@google.com>
Subject: [PATCH v2 0/2] cros_ec: Recover sensor streaming after sensor hub reset
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

Unlike a main ChromeOS EC (which controls platform power rails and cannot
reset without bringing down the AP), an integrated sensor hub running
ChromeOS EC firmware (such as an Intel ISH or similar auxiliary sensor
coprocessor) can reset in-place while the host AP stays running.

In-place resets occur both on firmware-initiated panics/watchdog resets
and on host-driven resets triggered by the kernel (for example, ISHTP
error recovery or D3 resume via cros_ec_ishtp_reset()). Rebooting the AP
on sensor hub crashes is disruptive and does not address host-initiated
resets, so the sensor stack needs to recover cleanly from any in-place
sensor hub reset while keeping the AP running.

When the sensor hub restarts, its firmware comes up with the motion-sense
FIFO interrupt disabled, its sensor timestamp counter reset to zero, and
all sensors reinitialized to their default state (ODR = 0). After
rebooting, the firmware signals EC_HOST_EVENT_INTERFACE_READY.

Without handling EC_HOST_EVENT_INTERFACE_READY in the sensor hub and IIO
drivers, stale timestamp overflow/filter/batch state persists across the
reset and active sensor streams stall until userspace closes and
reconfigures them.

This two-patch series handles EC_HOST_EVENT_INTERFACE_READY so active
sensor streams recover automatically after an in-place reset, using
notifier priorities to enforce deterministic recovery order regardless
of driver probe order (cros_ec_ready_event() at priority 0, sensorhub
at -1, individual sensors at -2):

  1. platform/chrome: sensorhub: Reset FIFO timestamp overflow, median
     filter, batch, and future-timestamp state, re-enable the FIFO
     interrupt, and register the sensorhub notifier at priority -1.
  2. iio: cros_ec: Cache active sensor sampling frequency (ODR) and
     report latency (EC rate), and replay range, EC rate, and ODR back
     to the sensor hub at priority -2 for FIFO-backed sensors.

Changes in v2:
- Rebased onto linux-next (next-20261221).
- Patch 1 (platform/chrome: sensorhub):
  - Dropped overflow_a reset following commit 5d4991976df2
    ("platform/chrome: cros_ec_sensorhub: Unwrap sample TS relative to
    FIFO TS").
  - Dropped forward references to IIO sensor drivers and priority -2
    from the commit message and cros_ec_sensorhub_ring_add() comment.
  - Added a code comment for the EC_HOST_EVENT_INTERFACE_READY check in
    cros_ec_sensorhub_event().
- Patch 2 (iio: cros_ec):
  - Renamed cros_ec_sensors_restore_range() to
    cros_ec_sensors_set_range().
  - Added code comments in cros_ec_sensors_reset_event() explaining the
    reset state and configuration restore sequence.
  - Simplified the EC rate restore condition from
    (st->curr_ec_rate > 0 || st->curr_freq > 0) to
    (st->curr_ec_rate > 0).
  - Switched to devm_blocking_notifier_chain_register(), leaving
    cros_ec_sensors_core_clean() untouched after commit 550e9a0b767a
    ("iio: cros_ec: Use platform sensor_num to unregister FIFO
    callback").

v1: https://lore.kernel.org/r/20261207232146.3649746-1-scollyer@google.com

Note on cros_ec_pwrmon:
In response to the v1 review question, cros_ec_pwrmon currently targets
the main EC (which cannot reset independently of the AP) and starts PAC
accumulation once at probe via EC_PWRMON_START. If it were ever hosted on
an auxiliary coprocessor capable of in-place resets, it would need a
similar EC_HOST_EVENT_INTERFACE_READY handler to re-issue EC_PWRMON_START
and reset last_time_ms; that is separate from the motion-sense stack and
left out of this series.

Testing:
v1 was verified on an Intel Panther Lake platform running Zephyr CrOS EC
ISH firmware by streaming cros-ec-accel at 50 Hz (20 ms report latency)
and injecting 5 consecutive ISH panics (divzero, udivzero, oops, assert,
stack overflow); active accelerometer streaming resumed automatically at
50 Hz after all 5 resets without reopening the sensor. v2 was rebased
onto linux-next and compile-tested with W=1 across arm64 (Clang LLVM=1)
and i386 (GCC) under both CONFIG_PM=y and CONFIG_PM=n.

Tooling disclosure:
Patch preparation, code review checks, and commit message drafting were
assisted by Gemini. All changes were reviewed by the author.

Scott Collyer (2):
  platform/chrome: sensorhub: Reset FIFO state on
    EC_HOST_EVENT_INTERFACE_READY
  iio: cros_ec: Restore sensor configuration on
    EC_HOST_EVENT_INTERFACE_READY

 .../cros_ec_sensors/cros_ec_sensors_core.c    | 86 +++++++++++++++++--
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 36 +++++++-
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 3 files changed, 125 insertions(+), 7 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0.rc2.307.g244b56dba8-goog

