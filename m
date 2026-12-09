Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842538;
	b=BL2j+6in8kjdBNuEN9JOIkFf0eHTKBc808rnK13FBjoT5dRkUcC6X/REZbka+HLE5Jor
	 mjEUh4yxWQl5liuB4vtn1hv32zgqe58g27Ha37+V4ehSc6pQNUX+jUtcpm6j79o3hAywY
	 UwS6moyNyWjBfh3/3E8EUhY7VNqiw6Pl97QyGmnmmGt4Y/26oJG2b2bc2D+UJuv+/FvVj
	 9wQ7NN+Rsf+fNd9Bh3rMzV8pqcQVGI3OaGrE7ipNejFR/urS3kIykBQg1jAkz/7F24qns
	 Pbvjce5bhcds8ZhBaTz/0DaEiGRsTg5mQ+bH9GtFMmG++hZ1AEcOklCy301CoballoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842538;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KD2zcUXZ+Q/9BJK6uOzIPAmIiXzsn6lQf37e+DAxYlw=;
	b=K6TzJbGOJOcbdLTL9cmMFd8KWFyKUvhy0yGT8XbiXxqJAi1mm4VEY6U/v9Egs7+cqLVY
	 x+jHXjXtCXfGqFPTPsBzQYUb19gnQO8shVtN5eHxVfiQ97149obF934pAGB5/ZKsJszpm
	 5hwlraZyIa3+9ecYXhvdd5e/ALK85LZphCAJX3dZF2XRn9ff1M1vvFUCTfPHfJLEy8phd
	 p0GJaq/wZyLerldOZfkuTY0MKmWliD014ayFG//1434a006Idz5I6QRxe+J8gPMu/qjXZ
	 gQwM6/9SQNnBAkFX9LgKXI+oNqe8Lfmz+5ziV9RVHcK4yCnZRLzVT0cb3Fy3h7s4E5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkOAkz08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A01C606A31A;
	Wed,  9 Dec 2026 18:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkOAkz08
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842537;
	b=vkRo3RkdtITf+yyupY2K/jzZTWy29tdZACmHWzItNkghFvpcEgVMcHrTQWZ/SjHgjG8a
	 v+J/OYnNzQ3qQmknK67ez3ipI98YgydnNdGc9J3q5BeBMtaWbwzHSLoZ1docDn1D1wHDc
	 /JXbxzPbxTsct4lnVsEaFna7pYbqaFfOxGF+1QAw4K1xiPxSB5Ap/bnqHNivDrvQuInQD
	 3TmXTY5AL6fJSEMUp93NbarGoFyiUBFwYAvxzQPgGzvbUzkpQ9IDuk+dHMGAnsT+GrfpW
	 +UcsViaYCM9OFAigDzhe8qsrzOimdBCPHwI+/ErSlnWRYh9NZ3oz1SKP0rezd2oN12w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842537;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KD2zcUXZ+Q/9BJK6uOzIPAmIiXzsn6lQf37e+DAxYlw=;
	b=NkUOjqQG2nNkWGNpcg3HBMIMu6xNOJvqcSgS8eXo9Y0JjuAm788UqMrn+tdd5ehdNtVz
	 Bwj3Nus+b4SYB27Sej9py2cULvB9UJVVdo3H442fIZQYch4DdRwm8QHuiD5oc3edagDWi
	 cpbAddxwVDNd/JjUJapAE+GifYLkeDjvQe2+T72c+yfKo8RBgMp1Q/h69Dc1/xhgpgVlV
	 iUjLieQx8M/kzzzWi9piISt80Xf9l1cg6lirL2xD6yuTAEMmVXPOgIHiYez1TT9fMVLqi
	 RRSwqBZw7IjdEmpeEDCODCFdeDGhO2IHsdk7RTzPz/OulTsdCrDqQqW1tuMbPYfhtOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B9A51F00936;
	Wed,  9 Dec 2026 18:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842537;
	bh=KD2zcUXZ+Q/9BJK6uOzIPAmIiXzsn6lQf37e+DAxYlw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bkOAkz08/FYosx2gZhG6aw1J/gUI3fufvtggp/6lzsr1UP9TLrVKR96dODoVQVucA
	 WpS2JSBLkepBQ7GcNcge4RhKv3k5Csjt9cFxa6yeJZGkXnntWhZubRykirTBHzyDxw
	 lemY+TXp9RtyQlDgzl4pUW0bDCgUWW2Wiw2+EQfZLj+0bzmEW/2ymOYzTRwIrxnk+M
	 t/9T6n5MzLNFeZoD1Ha1EYdVajwb50B1AfpQla9pPp1rh6dJUqzeH1QG6pJ1kmAb+j
	 mygeB0aPtbtn2K2o4RkcGNDJa7iUHeqeq7S43StpMh8Rcomss+FaYTb9FSC1rWqV/z
	 Ufkvwt4pdeHpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3EDD51B0F;
	Wed,  9 Dec 2026 18:55:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v7 0/2] iio: light: add support for ams OSRAM TCS3430
Date: Wed, 09 Dec 2026 19:52:40 +0100
Message-Id: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23RwU7DMAwG4FeZciYottM02Yn3QBzc1N2C2IqaU
 oGmvjvpONAWjr/k77cl31SWIUlWx8NNDTKlnPprCfXDQcUzX0+iU1uyQoMOAK1OqddjzGTJaOw
 q8nWosJZWFfE+SJc+723PLz85fzSvEselYpk4pzz2w9d93QTL3P/NE2ijTYdMnh3bCE+nC6e3x
 9hf1NI84dq6rcViXawIQ4smQNhbWtt6a6lYgQBsDVuWP9aurd9aWyzY1pBYgM7L3la/Fs3u5qp
 YbGomAh+AeG/d2u5udsX68gTbOjENb+w8z9+Oo/XT5AEAAA==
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842535; l=5765;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=V8pPstXfUs4W37ZhcJ7dllYV1SShWvY5W4DuEBsSEzE=;
 b=/yJ+GS2PSV4AKk216KUzNZLMvk1KoKASWibJgwXX1sCmmKWaPqInGvgP1mSmXy3UWqcWppIqD
 NfRIIlqjFmbACW7uw1FtSlPTjl/bYmJQ0zPZqFUH7DKsnDtHJdlxkzg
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

---
Changes in v7:
- Drop the debug message for an out-of-range compensating gain and
  describe the helper's fallback in a comment instead (Andy Shevchenko,
  Jonathan Cameron).
- Use the first channel's gts for integration time handling and explain
  why one channel is enough for the gain compensation (Matti Vaittinen).
- Document why the gain and integration time selectors are kept in the
  driver data (Matti Vaittinen).
- Add Matti Vaittinen's Reviewed-by from v5.
- Re-tested on a Surface Pro X SQ2: probe, raw readings, and all
  integration times and scales including 128x.
- Sorry for sending v6 while v5 was still being discussed; this version
  follows where that discussion ended up.
- Link to v6: https://patch.msgid.link/20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com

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
 drivers/iio/light/tcs3430.c                        | 637 +++++++++++++++++++++
 5 files changed, 708 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261124-iio-tcs3430-2f53879527ed

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


