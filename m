Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873847;
	b=fCJUUtov8/LE08ZnHAYzsonUJ4p+nUy1NUewXsElbhfbfNX57i/BGqqG3gyVQR5f2MYi
	 veJNNJWy609Ow26DX/sudpeI3bIiSCltphl68o7EEmFAPMCVCrEAFWmPfcDYG13xEBdlk
	 AD3tKYtQvA2EeJkSiUegDbjeKVUFLRbz0hLJUx3mrldbo4cKBGCmomhnLTo5/Rm40eLXq
	 JsHS7epLG6CDxmv2EBiA8tF2OhT+7yza8dRhLkyHdo6sBiLe7K8ayTPzxeqIjIsDLxNN2
	 3mgokctgUQ2A6BaGKjtgY6sQ1NN1n9qfASPPSK3ccoYc7hkBOF87e/RYw39LQEDV2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
	b=tTWKaTkF7t+G2fI/y2s9PTFrB/2lAsuhX+7TpW1oD5x+desA6dy9MkZx2vzAP9jCZvcA
	 Bz5mKGZHGoXabXHtVBKh2KoSgj/Guh9eokDKz28qgeDHFKe63teFhUgcj53wpOGCUPPZK
	 tVceeyRwqeBk5kkKQoCMYBs7Fw9ri8cv8Vn248Lg4oCAm/64cUS+btKhjJM3a+2S1M40a
	 9pKQCuAPLA6dbXY4AdXuWtEEzeay99ZL7IXlY1lGKUvis+bQRxTaEKqnJnk/VGF2RoH6q
	 ZRWMolosbmpmv4bJnSZTUzPakSrR/ds60Q33eSUsbd5PdycTmUjDQWeiur2LF87AvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pOOEe/GJ";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D1F60A2603
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D1F60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOOEe/GJ
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1876672a12.3
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873845; x=1798478645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=pOOEe/GJbVeGHV/NnaWnn1PbHmmx9YU7ZmnxyxfcKVxka2RLnszzbHsqjOXJqz6H1Q
         S9GpHV1KI4KXigfiAhZEC2zc8CP+PQENUH9bAK2OxVNS/1Vg7trDSyppHV1JWZQOno3W
         UzuqWFJ331wHGz3Ms8DeeJ86LUUpcehpVJrY9dUpv9U2HyOqD0wjznLkbUDJgb5Gatg1
         i3NrYpNBrJnO21ffuzQizUugv33U3NV0nIn2n24fY1Hlbf+7Dggw56YZ+tIOIFunIP61
         2auTLXmOvXPkKMh1pFZxoDLbrYcf70c+8Ino6g1BL7IJU3FheTeY5X/LQ6cpIvxwTyFI
         kMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873845; x=1798478645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=VH1zneJt7g710SLoSLjvM4yEGWz8MqIF2x4sf/jN6yzOUjotxaTiRkdck/eG+D3HN1
         ef4S8T2vGw12R2RyJ35qWmU39ZOYTdrCBDBSgSpLxVC0K/LS4QzTRQu/PlxCXYiayDY/
         /eeHSNj3mp+J65qcVU0pvCI0WyQQqfx31Sgyy1uzuHXccnfdzTeUislUxCnD3pGgT9+k
         FSPbMnc5xBILDYERyo9VYrGhMnabV6dVRU+spqV6YYKwp7mfwmFD32Ez8XQ5CFn7Y0h1
         pQH6HAHxPq+SrGNKzVAhuuMBTNFW6o1cZRo+qw10p1DBGeqVJuFQ+vBDW2jNcGHW36E8
         EDDQ==
X-Forwarded-Encrypted: i=1; AL+hErFfnJqnc8cq/edMs3EhwDKfe7vGrGlPEPxwEaw+uNHQCqG1J/cmXvCVU2BC8/VhHyQrg8fe4/CskkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwiAQMkRTUv6tSAE1b/YJT9oiiLgQn29TDk/dMiKjCqT4+DYEy
	CYYug3nplD1FB+j9uxrkXOngQcJT1VQ3R2hsLZhEcL05j9LAD4tATe2yiMF3/w==
X-Gm-Gg: AZFdTZdy3L2y4X3YvZRkRldLj9ufhAYmSfYB9pGToAVMaFxd9batEu8uSysihocut9f
	meqwzRr5/o+ke+0/ZacyUnUMblhlZdD+XO7BJu7T4OmFlsiUVJ5v9pOKhKDaMqgesm4hJNBpwnm
	q2aUWlE0JEmv3n8+jHHqgqMoPiZP13Ixy6iBndMM6VvQ8zxn0O/Cv0rSHImuCIEWhG5Uqaiy9bd
	92Aso0442SYdIGpfeOJLC717khPUhIIHKNQQHJzMDLPsh9gM7Cau+jjrI2eK4Pdru9ycCljOUUg
	cemBLJ8UPWZQ7vixiJebcYlV4bj72qKbQBksSv8fzzS8lXD3jwyX6wiBMUGCM/IkFQBzo+kEioH
	e8rvK3v2h8b2n206bJNJ3ATwu9J3a+IkcA135ptN48FD0ipo6aFQShJh9At2dVJoekX2wxHN9B+
	oZwiNlWB3ccPkxb2j8snffboqcyVxNSQjyVcT2yp1Gd5fcLF61Cd7irJsnNDGwI98+LqXdmks3U
	oX7TrDJKK+A3PEYwykn1Mz3Ju09aCwjGDIKNjncwAyYwIDF6nWGC4vFfbRxE1mLsLD8Lyo0gCMl
	W29hYQdGR4NHDsoNcKcUTu+1Uu7Fg1/jnRxY445Vd9Mre+VV2oCJHPIiuYzqv8QrlCUnAOE6mEr
	pB39gaA1Mgh3/+XQ=
X-Received: by 2002:a05:6a20:3d0d:b0:423:25d:dc3e with SMTP id adf61e73a8af0-42cb808086dmr7529092637.71.1797873845213;
        Mon, 21 Dec 2026 09:24:05 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.23.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:04 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 0/4] iio: position: add Rust driver for ams AS5600
Date: Tue, 22 Dec 2026 00:23:53 +0700
Message-ID: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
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

This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
position sensor. It also adds fallible I/O, SMBus access, and the IIO
abstractions needed by the driver. The driver exposes raw angle and scale
through IIO sysfs.

The internal I2C register interface remains an interim approach while Rust
regmap abstractions are unavailable. Following the RFC v7 discussion [1],
the long-term plan is to migrate drivers like this to regmap to avoid
duplication, using this internal interface only until Rust regmap support
lands. Feedback from I2C and Rust maintainers on this approach is still
welcome.

Thanks to Andy Shevchenko for the v8 review feedback, Joshua Crofts for
the MAINTAINERS suggestion, Igor Korotin for reviewing Patch 2, and
Markus Probst and Bruce Robertson for testing Patches 1 and 2.

[1] https://lore.kernel.org/all/20261128235858.39e8e5f6@jic23-hlaptop/

---

Previous version:

  v8: https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/

Changes since RFC v8:

- Patch 1/4: Add Tested-by: tags from Markus Probst and Bruce Robertson.
- Patch 2/4: Add Reviewed-by: from Igor Korotin and Tested-by: tags from
  Markus Probst and Bruce Robertson.
- Patch 3/4: Gate `pub mod iio;` on `#[cfg(CONFIG_IIO)]` to support
  modular IIO builds, drop the redundant `<linux/iio/types.h>` include
  from `bindings_helper.h`, and add `rust/helpers/iio.c` wrapping
  `iio_priv()` under `IS_ENABLED(CONFIG_IIO)` instead of accessing
  `priv_` directly.
- Patch 3/4: Add `IIO RUST SUPPORT` and update `IIO SUBSYSTEM AND
  DRIVERS` in MAINTAINERS, make `IIO_VAL_*` constants private, derive
  traits on `IioVal`, and document its fractional value ranges.
- Patch 4/4: Drop `IIO=y` from Kconfig, align the driver descriptions,
  derive the angle mask and scale from sensor resolution and nano-scale
  PI, use `pin_init::zeroed()`, and add `drivers/iio/*/*.rs` to
  MAINTAINERS.
- All patches: Drop unreferred Link: tags from commit messages.

Testing:

Clippy and debug builds (`CONFIG_RUST_DEBUG_ASSERTIONS`) passed without
warnings on ARMv7 (`IIO=m`, `AS5600=m`).

Runtime testing was performed on a BeagleBone Black with an AS5600 on
i2c-2 at 0x36:
- Raw angle (including magnet rotation) and scale reads via sysfs, and
  ENODATA when the magnet-detected bit is clear.
- I2C bus disconnect returning -EREMOTEIO and recovering on
  reconnect, plus clean module removal while in bus error state.
- 10 concurrent readers, 20 unbind/rebind cycles with concurrent reads,
  50 rapid unbind/rebind cycles, and 50 module load/unload cycles.
- Module removal during active reads and with an open sysfs file
  descriptor, and writes to read-only angle/scale attributes rejected.
- KFENCE, UBSAN, lockdep, and kmemleak reported no issues (KASAN was
  disabled because 32-bit ARM selects `HAVE_RUST` only when `!KASAN`).

Muchamad Coirul Anwar (4):
  rust: io: add FallibleIoCapable
  i2c: rust: implement SMBus access via IoBackend
  rust: add minimal IIO subsystem abstractions
  iio: position: add Rust driver for ams AS5600

 MAINTAINERS                     |   9 +
 drivers/iio/position/Kconfig    |  11 +
 drivers/iio/position/Makefile   |   1 +
 drivers/iio/position/as5600.rs  | 201 ++++++++++++
 include/linux/iio/iio.h         |   6 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/iio.c              |  12 +
 rust/kernel/bits.rs             |  29 ++
 rust/kernel/i2c.rs              | 243 ++++++++++++++-
 rust/kernel/iio.rs              | 522 ++++++++++++++++++++++++++++++++
 rust/kernel/io.rs               |  62 ++--
 rust/kernel/lib.rs              |   2 +
 13 files changed, 1080 insertions(+), 20 deletions(-)
 create mode 100644 drivers/iio/position/as5600.rs
 create mode 100644 rust/helpers/iio.c
 create mode 100644 rust/kernel/iio.rs


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

