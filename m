Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685733;
	b=wi6EdNRcyXUbkhy62LoWwviSDCBU6+lAc8DkQgwXKS7skdYCENEfUYsDsEiO+csPWMJb
	 rjmtSLXzQACSvvwzTVK3woo5Lv/BA/J4EofMM40jSh0NsDJirBahNHERESbSFFE9/vJOt
	 eJpz9fYXofYIbfKWm1rxqg4d78o8MNTvs5i2hualN4dHmALbN/79zc7L8g8u3+tBC70yg
	 /xBKzb7ouzOuPUnQdca0SkpcDAfvG6QA/QyWE3DbLzEdl4ua6VbyqwDDTS5rk6XChhbDc
	 cW7j9aDmo7rErUCM+7kxMLk7rVC/iuzVVfLnS2GyYCerscKHPgdOE0woGBQPRxhvKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
	b=4CTNCKlDT3uRn+mX99GGp6XWE3OiAD7+kTgHAIteQ8/Z/yPKrYV/mYbQ9bLS5uh7ZtI5
	 JVUHnk/E2Z2DSLbFcQpSHmXG5sN0InkTYGzmjg5M0/8l53hYRqUAhELTmBCdwobbmOGk4
	 G7XcYTR3s34n03yjehTVc1gxfNDk7uaNynJOYVVXrpbKmbhx3GTOjdZAnUxPdg9g6HYAf
	 HWYP1IZXLV8xAtBjELF5lWTqq0wx7DElfXhfJ3y0b3LFXKpY71BftB0/Axdq8zst7r0G6
	 zj889yYtHWiBZVbQ5n4A21wO/wYA08K3k0fCsQxbcr1CjeAIle+RV4mLEsOZMdT9tLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DkDHKuTm;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D4C606A32D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 23:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DkDHKuTm
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so11013882c88.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685732; x=1797290532; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
        b=DkDHKuTm+F4nZGN8/qghNx1rGmuzNarZs4abqmbMYpa8ar5RDdI8QTicjse0HMW6po
         n1EciPLedZZe21t3eV8JZaw0sycUUA/gZyYaIOd70p4+JpiLWYmhwT+YwiCdbRESDeCe
         QA3LvLSyMxG6TVJOjd4Ptab0r0enupxIw1IY8fyq1CgZZTo8nD1oVZmM3NQXg0mWBf1B
         AhU1jVc5jYsVf5dtCTu99sKnPMKJBRH9MxgRF54KUmiSp66g5OQfc8DWA8mcKQAZpLKh
         KWh/kJUQzwxmTHJgLIBswvTPRse6p3chdj+KSotGl2CZ+571T6GxIlUhFnn4yN76a0Yg
         rf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685732; x=1797290532;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MORTkUV/4znmqWU2USTS1y91VhkqPhrDmh8RoRGGSEg=;
        b=KrRizsYDwGDcKYFM/sfSEIa5EuXMkAQUiEHqD1tkMRANexTzuwX3k6uFdyGp8j6Z+3
         tHqPQ/IDlOgRih95OEAb3fqPQLSdenDfMnyGpdxH7mS3zvM9a7S2oTW97fuD8PvsnZED
         C30acAmgM3pOCvFuOiIj5ow9wh9wFM09Y49Rj+DUES+RuvtgcPhHAUOo8ESLBliErQ+o
         bgVlHmIiY2TmOJ1/yc56L3LHAL34Gjjv4Iq2LGtv3moeqHYX9yqVCaob2EWSz3q+iXR8
         f7aezQSCK627i8QWk3zTTaezKy5AzXWz2lTYA84e6tiHUhcdqu1+VUO1H9lnZhQ6CnHJ
         PUgw==
X-Forwarded-Encrypted: i=1; AL+hErFcwlS2ay5t6Mgvgtck4kymITzaoiyg4dSegKCLmlLaBPzHx0inGQsxIAdlqKOOm7HUoX8Mvau8l+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nTnntF8AbiP/OuGjb4kOQT6XgqM8yVjj4PXkRpy2CBTBWRvmR
	ht6H5pTIwORnoP7Ggi9b/MpwYI8ztbjIu6MHhk85WtS6RTaC4+02Am95cxFZo8S6goDxLs5ltuX
	Llao5lpSczYBUUg==
X-Received: from dlbrx21.prod.google.com ([2002:a05:7022:1715:b0:1ab:a092:67c3])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:451b:20b0:1ae:e0f5:2cdd with SMTP id a92af1059eb24-1b5d70fbfaamr12118398c88.28.1796685731538;
 Mon, 07 Dec 2026 15:22:11 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:44 -0800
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
Message-ID: <20261207232146.3649746-1-scollyer@google.com>
Subject: [PATCH 0/2] cros_ec: Recover sensor streaming after sensor hub reset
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

Testing:
Verified on an Intel Panther Lake platform running Zephyr CrOS EC ISH
firmware by streaming cros-ec-accel at 50 Hz (20 ms report latency) and
injecting 5 consecutive ISH panics (divzero, udivzero, oops, assert,
stack overflow). Active accelerometer streaming resumed automatically at
50 Hz after all 5 resets without reopening the sensor. Also compile-tested
with W=1 under both CONFIG_PM=y and CONFIG_PM=n.

Tooling disclosure:
Patch preparation, code review checks, and commit message drafting were
assisted by Gemini. All changes were reviewed and tested on hardware by
the author.

Scott Collyer (2):
  platform/chrome: sensorhub: Reset FIFO state on
    EC_HOST_EVENT_INTERFACE_READY
  iio: cros_ec: Restore sensor configuration on
    EC_HOST_EVENT_INTERFACE_READY

 .../cros_ec_sensors/cros_ec_sensors_core.c    | 80 ++++++++++++++++++-
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 35 +++++++-
 .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
 3 files changed, 120 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog

