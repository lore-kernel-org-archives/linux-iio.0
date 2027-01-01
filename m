Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789191;
	b=aABtcfGZWybm12g7Sf6gn/bGZs84QQ5nu6phha2VxSIcX+11F0go/Kwxq5NHfBC04uha
	 IDjJ1MUkAaM1D9wjji+7cGEx3idPKgqZHolbOeNVV+SElqdKfWe9p0eKhyAurUCL3ck9C
	 300dbfdTMHXIhBqSbbGildFCoFO5wvev1nxW76BU56UFR3yhRglyvhkeVr/R4mN60nDtD
	 Zg9+MDwkG+tT+aKfySpzhgX9Gw1ynkOAALnowlqaU65CVkawWwR4p3//517Z2lJ/C/gZ0
	 kPGRzrarv2Hj5QLkCoiZQIbmEFVbhRE9zjOVC+BphuL1PqjRUagTXLQxZtFVACb/VJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
	b=jgJyyHC5y2R8rHfv2eT/RjmrxofhQcE1L+g0cmlcb/oNXw7oTkMZyDaz5MFVUQLtyT4P
	 FAb61xZaMsvKOjKeEjuhJPe1Z0uL6vyaxULCsHs41iksNGhn0S+Tue5GrtlZkaU7P0OHz
	 xDu5kVG4ZwSKoHsDOb4UklElEKn5bR5mGgun2QCfX8HSIkIDVx3OiJ60NFnSBk1kpkrHR
	 QtjybzeqG9iTg3c9S1vx+TFHZEcCgMClfi/HNWFZsCvwPntiBcgjpH03jZWuGHi33eski
	 gHszAv6A0XlJSDI7S4YCQxwTxsWwYAwSc/WOU6IZ9aUpoWlA5rdNiuhyiMxloASa/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07489606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 07:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07489606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16114933eec.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 23:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789190; x=1799393990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=a0qK1VWnB+aUkIIY2bMGruNd2MnbxT+YkdmNq6O+DdvOrqE3Hu6x2sLOmwjB7pEx/X
         7uaAt/aHQ/Da3g7FejHHJk1KLGaS1msiggCxD8ZzBP7w2gwbyuj+UmYUTIKUsQuzvkRM
         k0ZfGpK2OKjC8VFhYhQHG4kWhaaq/ycYR7fkE2TqiyBbtuDlPio+v1Xp5T5cYYZPQZCI
         iNVBv7fHK/vqhvVbEgYcMI2ZE4gCvVTIHTNhZjHg5PXiNGnSd2tc7+uc/Vp8Dqu66byx
         AH/E6IzZ4x5irPGIQRQyyBe9knFO4xEIA60F39abBdeG7jB8nSR3LaqjpOjH4AVGBQLV
         zrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789190; x=1799393990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=J9VBqyiFpcHycNVVqDCsfR/OFw8O/3gpoJDGo9AvBJNpzi4920a+XXbrmmazGqiXle
         h+79kxGYG2aNW+qw/qadX9mfBLkd7vDIck6CeTudxDYhuJ6K0wldBdUCVHGvrK+81+34
         u460YDO87BmDDwJNUwTZ6oUJ2bV1Wt8ELP9vNmmLgRoP5KScpG3PCHlfy9Jk9+0aZJgF
         XKDZZliigEO/GBXr2C7yBSJRc2qL3QSCg11I+0RbwsRzHu4fQ1yQiw5XHyqaSvvm2PCX
         HEBXo4hFwim18u4nicFAwKQDLJ+KRPgTXtGocuYCyWK0gnM9My7zBF0DAXiXDKLdJNxC
         XLYQ==
X-Forwarded-Encrypted: i=1; AL+hErEFWzNrxphTkAaMB3KFl+LXqMuarHi9lxtASJ4Rp860dN92VAJEXy4tCQXsbrTHDYVH1JaRQgc8qyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDvp0J3Q248AggGuzDtSZT7KpXwAdAvxy5q3iRCrlRqpENtSuF
	P0gIoBCxHZhSyf13b/BpRriBHsr2enW+yS+lCAYTDj0w4QoSPs2pansX
X-Gm-Gg: AZFdTZdP35Fz5JMAnWPIAJcZnRLU9cM+BFXoukKoQ1KSvvXdxqXcjJ1hqqz827bjDBd
	+whE3LHk59of8r4GOmIObIMtL6Ciw8daWdo3AJRSOGf12GcbkUiItqsNwOkWvZijaeWUFceo1eN
	AeSNKJtz7s1y1kIak3uoFdbgo8XIVDYc0iVk3dVX/gakR2u4ll3YhWvPwk7lipRRahyHVw5sFM0
	zrOA4imy+EMoGAR7ydnbTwqbkVpOPVVrtt7Pgk7cGv1i4ksg/U/B1hbLUlR5viJ4QrxC46WV0sI
	r6JfzC9Gt1pUgn0ck3PAfUw3zLbLDsQ1icfS6xLYEdNv5U/2/e3kql78r+CnSWT2tTZWuCQfnPM
	8oO3r4kshkTQl5F6d5bdSwVRhYOuRUXVb9D4iS8MQYOhRkjuRdK04D4g4XizrDgxwvFJCuM2R4M
	FDhPH19/8UiqU8fOX45a33qTzYOQyrcx6oBa6sgMpeCrMLmPVHOfrdv+fgy/XkjUlDvUgacw/Jb
	lCC/u4IfCJ9RRB4WOpwT1i5q7McE35Ygsn3sYkekv57t9QAmmINSAopK+S0dmhFPBn/L31Md5TM
	G3B+itQRQQnaHJez7IO69dwKpok7BSPAa1JQihHI1bPQ9WuYdtgWOArT
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr41431012eec.16.1798789189902;
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Fri,  1 Jan 2027 15:39:41 +0800
Message-ID: <20270101073943.3638705-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This 2-patch series serializes IIO trigger pollfunc attach/detach under
trig->pool_lock and fixes the configfs removal use-after-free in
iio-trig-loop:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop.

Changes in v5:
- Replace lockdep_assert_held(&trig->pool_lock) with
  __must_hold(&trig->pool_lock) on iio_trigger_get_irq(),
  iio_trigger_put_irq(), and __iio_trigger_attach_poll_func() in patch
  1/2, and drop the now-unused <linux/lockdep.h> include (Jonathan).
- Drop the Suggested-by tag in patch 1/2 per Jonathan's review.
- No code changes in patch 2/2 (kept -ENODEV per v4 discussion).

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c.
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 36 +++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 2 files changed, 58 insertions(+), 18 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0
