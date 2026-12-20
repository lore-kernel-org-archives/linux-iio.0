Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724861;
	b=szNbkth6hFyHUvVrJOmFkkj5+rwhmryfJj6tvie07xC8z27/77NQv7JmIdd+y3AIIwZ+
	 S+auE65jbFsQFlbQSA8+fYia0c6xUqzlWlOOgOppusbmakGTCopK9LgDnbQHpPkymOw56
	 fXOYg9EtZuUyPwXp+T3IqOUkyFSCJ2H6IbzdNKa+6AoN2vsJ04UVdJBbiFuZwRPX9wovQ
	 sKj04so5nP2jZBpAciR5YA9CDFsu69QWGoeJzqyTepFQ3r36ziPS1cSR+Tpn7ebhKR+2f
	 YhG8KcWLmP0IahNvTkKR8QxzIDmxB77wOE3eerMxm0dgzEcp7eCo4qcJg71iWIL9kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
	b=YjVrWlqWVWC0x4w7DRqDSIUGrTRgYqoy66epzjpUUyGBKoPhzZBpnTGtUOBFEqWDXfjd
	 iGYaThSN8YZ0H3+lHcXJo+mFs+Gojpy51OK4Gxgb6M225P/6RxSRGNDZXJ4x3MU1YEVyk
	 pgDwq6dBC1LOx1ahh1q8rgTcwZigU3PKFOhAsF3OPothaL/W83ML9w69flEN1EUrx3iW+
	 ik6sW1qlQf/sAnP3spXnhdRKXKd1jr25Gfx/31Lbqk0xfLtLBQA/O/OAcRdjdBHJiO7E5
	 qEYf0gdZ2bVvqRFUquAhs8FJr0UfHOM0pk/zRs+dZmPxQeN0/tbpKODJVebq5SqUYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niPwAaa1;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C27606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C27606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niPwAaa1
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c565597922so2252341e87.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724859; x=1798329659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
        b=niPwAaa11JpZttuZk1nelKdIi02gLTOw75wzKoAak3Xfixtj4oReo3Epni08VHh7sJ
         y4hdMjxhzwoOBCQBU/GtTqA5frwpadubsqMA2Nf9W34e7/XXBcs63l9UuwW7XLIQ5WHO
         bnY7NDccZ2bVUI/BWdjWU+8QjQRaYcz2y2vUG+yeUoUSSu4UvNVCptfFaMmiEAo2bSRg
         +l0tU6fOonyeuSX4tz5AkLvGJgavghcEhxILs59swM595i5wMEfGpSsOT9wxMXtZEOqb
         Nzai/hD8xeFLjkWJR5jvw7bwT69iFFfts7g15KctywDc/6pYsFsSTwId1wBCvLcFr987
         Y9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724859; x=1798329659;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
        b=uSAJfBWE6unvZ+g9LaV33lci27LLYjOODQQmQH6SavQsM15NrzuDB5U27zrsTZFnT3
         Ha6dy8yWS/Oh3CdH0Jp9BSxXywFK3xhsgJCunZvXCZ/o2sf05OOe8DIC0Ir3RZZZSCuE
         +D0sDEUbrZMZP9VZdUt5vCoO2uUDXFFvv7kIOk9bXpHoqqZ5zThU+02jToPtJ0uiKVGU
         l69KwugmdYU8tqdOB13YsUKwvKGwPOCSv4gwb82FW4czkSslUPzXOqwCJaIHSDv/iDVR
         O5WIB7kWxsbPoVA1EmL88jtkIkiXjqW1Pav6FwKeVppLI5kwJtruY2oFuQo1iaX8ZG+y
         Omzg==
X-Forwarded-Encrypted: i=1; AL+hErHopcnGJR3tNA6C2aeUjZ8UNNnmxISRZC0hKkolWVKjqGN1o/Os6LgZ4lKrWOgSY0f947eq2Leusa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0CPxn5iZcLmpEcxliRObt+0RpYfVb4WXdwJoUQltW2qT9n55z
	JkT2tnReSIiU4vJTMX7VxtIRV+XPDjpJEzHoX+w/W34fKgrXus+qaU6K
X-Gm-Gg: AZFdTZenJjKJl3hhL0l4e274ko0TUmf9v4LAJOcaJHce5J977wULzj+29av1vWdxTcr
	SLXQd3as6xI9V5n1b881Kox9BiL+8KrZrC7oVZd0G5arX3S/tGXy+GZpLVq/EeCf6YGr7/Dhoyz
	ou3wtKqYCmbpr9Dbxy7K4Ak4JnnDhKf+aULpIPpQRPzv6xLOx1yZlQ9hN0Rt09sx5KegJWPxSix
	PVKDh5xAKe9PopvVnS6AsNw06NjUqApA7yt/D5Nu3ePZW/ev+E9PT76gcBqpuOsLo0MyfX5dHqL
	zFrt+EEdKXtgGwzx9ewim3L3t+BbX5Jrsj9GSEpLUUIQMQ2nfP9t/Jrb8FNnGcPqqGJLCyPs9X/
	eYDlpxsptf18PdbbQJJ0DxuB+m+znTdcdp7kE9x1U1zUYDfSUT5u7pHgjsBt/UYXy7zr1n7HB9Y
	wrQ9Emh73hj2kxhVhSq2iafNNXKbZSGv0cqhYA6yJYMaE8DqZfNzyRZnYPPrs5Yl0avPVeZA7K2
	Wil532DTaz3nllP3PgFZ6McZJ2a/NAfAJUm5KG34h9AOzDtiYqCe17L8rwaRvZSFkIc83Fl5BjG
	B+eeId3ip58+J25Bg73pRfYmdnaprL5+jHA4AlUvEU2/K9FJ2Sc2N+zklDNjLHhMrdNkZmw0RaD
	cOlzYkwFpY78JvT/PbgNOSDhjW3hG5y7b1zK6bYs=
X-Received: by 2002:a05:6512:2522:b0:5c5:671f:53d4 with SMTP id 2adb3069b0e04-5c5808aee8bmr610276e87.3.1797724859095;
        Sat, 19 Dec 2026 16:00:59 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:00:58 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	crofts@kernel.org
Subject: [PATCH v6 0/8] iio: debugfs register access through regmap in the core
Date: Sun, 20 Dec 2026 02:00:47 +0200
Message-ID: <20261220000055.301209-1-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than 25 IIO drivers implement .debugfs_reg_access() with only a
regmap_read() or regmap_write() on the regmap of the parent device.
Patch 2 adds a core helper for that, patches 3 to 6 use it in four
drivers and patch 8 adds register access to dps310 with it. The other
drivers can follow in batches. Callbacks that take a lock or claim
direct mode around the access are left alone.

Patch 1 moves the kernel-doc of iio_get_debugfs_dentry() to the C file,
as asked on v3. Patch 7 is new: Sashiko found on v4 that two dps310
registers are read from the regmap cache, which shows in debugfs.

Patches 7 and 8 are tested on a DPS310 on a BeagleBone Black. I don't
have the other parts, so adxl313, adxl372, bma220 and ina226 were run
on i2c-stub under QEMU: direct_reg_access gives the same results before
and after.

Based on iio togreg.

v6:
- 1: Return section says "or an error pointer if it could not be
  created" rather than "if debugfs is not available" (Andy)
- 7: add the Fixes tag for the driver that introduced the volatile list
  (Jonathan)

v5: https://lore.kernel.org/linux-iio/20261212095408.134360-1-zoone.rupert@gmail.com/
- 1: add the Return section (Andy, Jonathan)
- new patch 7: dps310 FIFO_STS and RESET volatile (Jonathan)
- Reviewed-by from Andy on 1 and 2

v4: https://lore.kernel.org/linux-iio/20261206100326.45569-1-zoone.rupert@gmail.com/
- new patch 1: kernel-doc of iio_get_debugfs_dentry() moves to
  industrialio-debugfs.c (Andy, Jonathan)
- 2: no change to that kernel-doc any more
- 2: regmap lookup split from the declaration (Andy)

v3: https://lore.kernel.org/linux-iio/20261204181105.150419-1-zoone.rupert@gmail.com/
- rename to iio_access_debugfs_regmap_reg() (Andy)
- 1: kernel-doc of iio_get_debugfs_dentry() moves inside the #if (Andy)
- Reviewed-by from Andy on 2 to 6

v2: https://lore.kernel.org/linux-iio/20261128184025.87548-1-zoone.rupert@gmail.com/
- 1: the helper moves to industrialio-debugfs.c and is NULL without
  CONFIG_DEBUG_FS (Andy)
- Reviewed-by from Nuno on all, Tested-by from Petre on 4

v1: https://lore.kernel.org/linux-iio/20261124065016.185124-1-zoone.rupert@gmail.com/

Cc: crofts@kernel.org

Rupesh Majhi (8):
  iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
  iio: core: add iio_access_debugfs_regmap_reg()
  iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
  iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
  iio: accel: bma220: use iio_access_debugfs_regmap_reg()
  iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
  iio: pressure: dps310: mark FIFO_STS and RESET volatile
  iio: pressure: dps310: add debugfs register access

 Documentation/driver-api/iio/core.rst |  2 ++
 drivers/iio/accel/adxl313_core.c      | 12 +--------
 drivers/iio/accel/adxl372.c           | 15 +----------
 drivers/iio/accel/bma220_core.c       | 12 +--------
 drivers/iio/adc/ina2xx-adc.c          | 15 ++---------
 drivers/iio/industrialio-debugfs.c    | 37 +++++++++++++++++++++++++++
 drivers/iio/pressure/dps310.c         |  4 +++
 include/linux/iio/iio.h               |  8 +++---
 8 files changed, 52 insertions(+), 53 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.43.0

