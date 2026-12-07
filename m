Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649493;
	b=iBAXRy08aqEs1KX3ik6N5jKdDsWbL5H9XNd6Crs4guPwC/qDYnlWGFU7LQPDVklAOLu7
	 e94RyWlyNjVJoN1EH+01PdZKhehmxRzAQGHJaKsgVYehD9y1Sw/fyrw0X31b/VVBLZeeb
	 UyYlpnR9yDUQgosZWyEBixmHQgXS1XEpO7SaNJUQ1EGwBHUEFoNT7A6D/a9pWZq4vsUI2
	 aqRSDUhql1Nobpg6oYmEl4BdFhg289qLl+dyqAvvnolsgGwjoQ7kzGphOwj0dp9Iv5WIO
	 SxRAfU2cQRY/1T4KPlaUEnqf7sHYjDjQmax2bFdc1KDiSOHS5B++CHlMmKDCvnIuL8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649493;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TU7G55VjYlFPFJ/70xdl8y9dgwDQd/VkmgCu+P7wc88=;
	b=WQbBXemWyAOdd9h+kIoBXsGTiD6D3YS/VItDYtULtZECaIKdwpXgHA79QxEiQJ790OuH
	 NT9cOIknFEwyx0kdsLZ/q6Lz+lPsWUixYPk2P4fNtGG4oirY8p3kpJ+tBVcnkqq6jgyam
	 H+fDwY7iUiWlWZgKV62v3jjaGrqoY8DouIBomvBr6BmYxssGPc5EolHlwFM3w0zFkn2Yk
	 MSgANkRSAT/PzvFdWDxtHHV3Qn1gEOauB3wv9YVJOCTySJu3zqZaDDhiUKxSANxCHU8Lk
	 1jsaQF1OyUCXhUqyS4ZtRx8Rs20jp6wwEPJuJsJEr8Xa4aNwOoNsta4+jwAlaoRzufg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqkf9Om2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60E0606A31D;
	Mon,  7 Dec 2026 13:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqkf9Om2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649492;
	b=kAvq1umtmVWF+7S7Z+b21Jc7cMqoktgNFSuR7hcFQNpyO2hjz0TJlUuTOtRpbFmhgiDL
	 a/euiYanL+Td2qCKtnql5wb9Oiy6IIWn9+LvmWJV6XVf/YKXZ/BngpBuUCnyiCYlxT0pv
	 gGUYOCO3YQjAWz5ZOP14WXyd/ps3KJ/uFyG48nfYezB1mZF1eR4ak3Wr2+FUBtKjCxhkX
	 78rLjiefMG4/Y8Nm99SCIHAzMcguiKGvfoGH/gdaQMYdI5WLV1+zSfzFuK6kbcvhGOaf/
	 ffVrZ8qWqG/eXZFUSdPuK9uW073NwkxeVV/Mvk+sqKGOuKdn5GIqMlUrPCawpEJ771w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649492;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TU7G55VjYlFPFJ/70xdl8y9dgwDQd/VkmgCu+P7wc88=;
	b=m7WTyAX7YvOqUPcjgXH/euzkcG9gzoR9u70nVhqGsMGE9ebKcTZjaiqwbAWouB1UUHdb
	 D+K+YU3Ryg/ZC09Yk18wxr4jswhuselApPMuDuTWJU8Wrg9E5k8M0Yu8fLMoB+Rtp2bF/
	 OnsTUCuLtoikCFL+Vezyr8AVPHEtm3mFB4I2IpVyC4iWaa13V8/aIu70+kxaMyyd/MTnn
	 IVO1DLzTRYgJOmQMRHHPqNMlOEeFSVcWld76IYvartZlc77ign1Pwb2CAuWx3qd/qZ3dY
	 8PwVBjY0pM+iqP5czKW8uD33dBtldgfb09LuyZxURaZ/T6dgDdypv4Qz3Q2QWw68Tjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C87B31F00936;
	Mon,  7 Dec 2026 13:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649492;
	bh=TU7G55VjYlFPFJ/70xdl8y9dgwDQd/VkmgCu+P7wc88=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cqkf9Om2DhHL2gpOJMZnukrl+qSpCPo0wVIU7RTuO3GD03KhEsHA+PnQ29/Uzcvc0
	 cPZtxkZqoiBXKHjpjCgNcg21NRtlBR0r/vTtivkb2NsE7D3yHlg6yy8TjL+XNWbo2I
	 DDwASMPa2cfY3EQQP749sGkoO0I1PYqyeYWbVNFOrYwRABhqEElf/pUKKG30ZI2BLz
	 1oJ8XwKYePlbgnMthlKnmEgVTgAg3iHWKUzXU3106Zs4H3eBbFx1+9vydv43LYvDpq
	 HgfQ5ObwYl9f+V+R//TZ6n7TnQqqg6BWutzC4VAMu0E9ME4V1YMXm34WlA/K6Q3QqY
	 MijtufvMW9b7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27EBF50D24;
	Mon,  7 Dec 2026 13:18:11 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v6 0/2] iio: light: add support for ams OSRAM TCS3430
Date: Mon, 07 Dec 2026 14:18:07 +0100
Message-Id: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23OQU7DMBAF0KtUXmPkmbGduCvuUbGYOpPWiDYoT
 iNQlbvjlAVJYPml//7MXWXpk2S1391VL2PKqbuW4J92Kp75ehKdmpIVGvQAaHVKnR5iJktGY+u
 oroLDShpVxEcvbfp8rB1ef3K+Hd8kDvPE3DinPHT91+PcCHPv/+URtNGmRaaaPdsIL6cLp/fn2
 F3UvDzi0vq1xWJ9dIShQRMgbC0tbbW2VKxAALaGLcsfa5e2XltbLNjGkFiAtpatdb8WzeZnVyw
 eKyaCOgDx0k7T9A0n4eZeqAEAAA==
X-Change-ID: 20261124-iio-tcs3430-2f53879527ed
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649490; l=5021;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=tSGDF28w9EvdelpTgDWP4ukw9znV0U4ij10NpVNguz8=;
 b=piRT1QPMIdO6qN287YSJQbeHXqNAK0C0nXX4M3ZayKCIQztkyfic8zY5q6rLvvMGKVdl50Fxk
 EvRbQwq9miHD8oXOE17AYxAWAYKa6KvlcCpYxaohPJ/ShOLTRBG3or0
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Add Devicetree binding documentation and an IIO driver for the ams OSRAM
TCS3430 ambient light and CIE 1931 XYZ tristimulus color sensor.

Tested on Microsoft Surface Pro X SQ2 (SC8180X), where the sensor is
connected on I2C at 0x39 and used for ambient light sensing.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v6:
- Replace struct tcs3430_scale_spec with a direct 2D int array and
  declare loop index 'i' locally in tcs3430_probe() (Andy Shevchenko).
- Document and clarify the minimum-gain clamping fallback when
  !gain_in_range in tcs3430_set_itime() (Andy Shevchenko).
- Drop REGCACHE_MAPLE in favor of explicit rd_table/wr_table and
  re-run tcs3430_init_hw() on resume so register cache cannot desync on
  partial multi-write failures.
- Set AGAIN = 64x before asserting HGAIN (and clear HGAIN before
  lowering AGAIN) per datasheet CFG2 restrictions, with single-register
  hardware rollback on second-write failure.
- Link to v5: https://patch.msgid.link/20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com

Changes in v5:
- Split per-channel IIO_CHAN_INFO_SCALE handling using per-channel
  struct iio_gts instances (Matti Vaittinen) so in_illuminance_scale
  reports lux/count while in_intensity_{x,y,z}_scale and
  in_intensity_ir_scale report (nW/m^2)/count per
  Documentation/ABI/testing/sysfs-bus-iio and datasheet Figure 8 (2700 K
  warm-white and 730 nm far-red optical characteristics), including the
  distinct X, Y, and Z filter sensitivities (Jonathan Cameron).
- Switch illuminance max_scale to the bare-sensor datasheet Figure 8
  value rather than board cover-glass attenuated CPL.
- Drop Andy Shevchenko's Reviewed-by from patch 2/2 due to the
  per-channel GTS changes.
- Link to v4: https://patch.msgid.link/20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com

Changes in v4:
- Expose IIO_CHAN_INFO_SCALE via info_mask_shared_by_all across both the
  illuminance and intensity (X, Y, Z, IR1) channels since hardware gain
  and integration time scale all channels together (Jonathan Cameron).
- Replace <linux/device.h> with <linux/dev_printk.h> and
  <linux/device/devres.h>, and add blank lines before final return
  statements (Jonathan Cameron).
- Move devm_regulator_get_enable(dev, "vdd") after devm_iio_device_alloc()
  in tcs3430_probe() so hardware power is not touched on allocation failure
  (Andy Shevchenko).
- Pick up Andy Shevchenko's Reviewed-by on patch 2/2.
- Link to v3: https://patch.msgid.link/20261127-iio-tcs3430-v3-0-e191a40a4ae9@gmail.com

Changes in v3:
- Import the IIO_GTS_HELPER module namespace via MODULE_IMPORT_NS("IIO_GTS_HELPER")
  so modular builds (CONFIG_TCS3430=m) pass modpost.
- Enable REGCACHE_MAPLE with a volatile register table (0x92..0x9b) and
  regcache_cache_only()/regcache_mark_dirty()/regcache_sync() across
  suspend/resume (Andy Shevchenko).
- Align Kconfig tristate prompt, top driver comment, and MODULE_DESCRIPTION(),
  and keep driver-separation rationale in the commit message rather than
  Kconfig help (Andy Shevchenko).
- Simplify tcs3430_set_scale() to drop the keep_time boolean, rename
  in_range to gain_in_range in tcs3430_set_itime(), use local regmap
  variables for readability, add blank lines after guard(mutex)(), and
  keep dev_dbg()/DEFINE_SIMPLE_DEV_PM_OPS() on single lines (Andy Shevchenko).
- Link to v2: https://lore.kernel.org/r/20261126-iio-tcs3430-v2-0-6c5329d20919@gmail.com

Changes in v2:
- Replace hardwaregain control with standard IIO _scale and configurable
  integration time using the IIO GTS helper (Jonathan Cameron).
- Hold data->lock across the entire IIO_CHAN_INFO_SCALE path in
  tcs3430_read_raw() (Jonathan Cameron).
- Convert register I/O to regmap_i2c (Joshua Crofts).
- Wrap guard(mutex) declarations in tcs3430_read_raw() switch cases in
  enclosing blocks to fix Clang -Wjump-misses-init / cleanup scoping
  (kernel test robot, Joshua Crofts).
- Use switch(mask) in tcs3430_read_avail() and tcs3430_write_raw(), and
  drop unused linux/mod_devicetable.h include (Joshua Crofts).
- Drop redundant L: mailing-list line from MAINTAINERS (Joshua Crofts).
- Pick up Krzysztof Kozlowski's Reviewed-by on dt-bindings.
- Link to v1: https://patch.msgid.link/20261124-iio-tcs3430-v1-0-0f2a38a6a4c1@gmail.com

---
Robert Ijtsma (2):
      dt-bindings: iio: light: add ams OSRAM TCS3430
      iio: light: add ams OSRAM TCS3430 XYZ and ambient light sensor driver

 .../devicetree/bindings/iio/light/ams,tcs3430.yaml |  52 ++
 MAINTAINERS                                        |   6 +
 drivers/iio/light/Kconfig                          |  12 +
 drivers/iio/light/Makefile                         |   1 +
 drivers/iio/light/tcs3430.c                        | 630 +++++++++++++++++++++
 5 files changed, 701 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261124-iio-tcs3430-2f53879527ed

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


