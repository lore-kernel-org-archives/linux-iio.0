Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585466;
	b=yQPwJhs1F2QTd5XtlImyq5MbCse6pgvawmXkvoXFR4/5PWn/M5CF3rvk8OIf3ZnatW6k
	 6s7X3REs4HrcMQRMqjP26DnueP+rDcF+Rn5kyWwvUfGwGk3YEDwtiGZRwsAuO+LAy3pNg
	 zj4bccluh08iwO7/cURtdbR50xs0QZ5Uui4uk9hjT05adjSHv19mMCxsUdGaQ8GvtY7hA
	 SMAD2Zj+B/Avv5Ph1KQAOgeuZ4aGBsa6gsa6n8XMpFozZXpGjpIKwGd2NkeVY9BKPao1D
	 M4zePlyDZ/WnUqHzLecNqDB6SkTu1FRy93HvzS/ALxnW3lGQ0M2aJuXNS95F4TcUE3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585466;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qhnjdC/0da1eOrhONapW+8/1Ze4C2WPLrBI87b8p7g8=;
	b=ELrwDQ7j2sF2OcABrSRUjQPXYFOTgbUTmxwhg0m2SnsIdlCoDovkjvd01aRl5rNO/WOn
	 1/f/sBBzZygxienQqSPGRk463ah58fBRZAGzim49L5wlZTFXLvwM9lr8b++ZIx7a2qcNd
	 Bn2y8kHR4ejynT9GpPj3QXknw9FDH4Q2hVzCoQDaOsguVhWIaKCUYEf2AP+yqTg3qxgUD
	 jij2ppfVXQ1tFC4saUxIwrvyk/m4gZ6r5rEqqfa9OgfsTFDkEZULDgIn/EufDVcIxj+rS
	 gozrvvCxLnxAW/TCkOL6zTdpqwNQImTdaeDjT9LhHUZfRuLegWgNMXIp/MqXrmfiLug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/uaY7O5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914B5606A335;
	Sun,  6 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/uaY7O5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585466;
	b=umoRJjvbtd9lTjlzdGDjB1MgBsW9tUxc0lZsnDtNd2u8ySD+Cxeqz4BlS/ZfW7D+W9z+
	 qD9K3yAfXGeJsiaiNMO3h7y2ftyAwNdwBwu7M9PtrVlq6SDj/Wdv0t1JoGmupBqI2ogDc
	 S55yJGnFwdxO+a2ZNurmPSZRaCZPaniJx0zzr/+tHRDHfhve1sfbH/OlVDDURpQwpTb2f
	 b8DRwjgMybgVD5RUmK2WhKMQiCYVn3Ynscx6TfWs4t43pQmZx5cyAEDVzQqwRx7F5pBLI
	 wAbXr/pWhryPrFWfWR+i2dTmn1Wo8J3yYMfRw7bl82yE7JNOyedpe5pNBSrfOylW38A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585466;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qhnjdC/0da1eOrhONapW+8/1Ze4C2WPLrBI87b8p7g8=;
	b=oRWvSOyMIpV8I+P6TjGFgtOKGLyfSfQO/JtpGULakF4BnfwIuSkW7nyTlyt1ERQ5Q6Ja
	 IAbbVt1PPUcqaU1z2UliQcF/T80At8wbKW/I4SRRaT11+Hg2uImVFD1Gx+Il7PwcmNM49
	 Ks2SO7AQXGadB3IjlQyJxUxkbmcH7pBo0hcwW9jTT3jdQbZ5QLNGOG0JSiJPvIVNjLTGf
	 rhJi8LrcMssrhs5uebYPRtr5872uCezZgL77UaAC+BdRim8mk7aDvwqghWFGK+KVMaJE2
	 ymIA4I/yhaWT8TD3Etc/PQaGnjw8HFR7BNJjgJykULKFR78OfgM+z9rORoaL99MFtOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6A281F00A13;
	Sun,  6 Dec 2026 19:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585466;
	bh=qhnjdC/0da1eOrhONapW+8/1Ze4C2WPLrBI87b8p7g8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h/uaY7O5nPriBjYeQXjZJS4LNYNBs1wFanSm5vkh5mqBSSpJ2KdGR4JZRxKgcVQtN
	 GB9KFXd3fSssUHn4boaViGCW3wLa3J3xN80dX4QT46Xh2CXQW9b+Rp32Vs5xNDCQCT
	 iT93Ny7BEw+Y/GZAXgCDKFvXxiudAfNGhBOAtMueyeTDhbqIw+fsBuI+cWGBiZiGrV
	 27jBUx/yWSMcotdQ6i3eXf46FVKY6bhjxY85lmmwMnXDWFMxj4m8mLLU47wpl3jf/n
	 CKVxQzUjr2P0b7HGPEObBsZuXqtbnqHEUOkNpRfn8ke2dY0kBqjYR9Z/hXhTkPQLGO
	 swGLS2dWRq3fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49B7650897;
	Sun,  6 Dec 2026 19:31:04 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] iio: light: add support for ams OSRAM TCS3430
Date: Sun, 06 Dec 2026 20:31:01 +0100
Message-Id: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTY7CMAyG4augrAmKHfcnrOYeo1mE1AUjaFHTq
 UCodyeFTQssP8nP67uK3AlHtV3dVceDRGmbNLL1SoWDb/aspUpbocEcAEmLtLoP0ZI1GuvMloX
 LsOBKJXHpuJbrs/b799rxf3fk0E+J6eIgsW+72/PdANPd9/IA2mhTo7elzz0F+NmfvZw2oT2rq
 Tzg3OZLi8nmIbPoKjQO3Lu1c1ssrU2WwYEn48nzh6W5LZeWkgWqjGUCqEue23EcH0nzvVBsAQA
 A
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585463; l=4293;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=LE3ziYOsi/U1xE7MXKICO5wER7NAgJQirc7nXcW/oHs=;
 b=W+cTrZLsL510mmN73AIS38ce1ku+dzsY/qqJkQx/aXIelcIre7rJhU1ZnxOhFG2U3yt71IlQx
 pjnCgS4Z3j6CPxeVvEFKskqvmZIGsBB46ZOh9mi67/5DYr0aDzs5ZXn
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
 drivers/iio/light/tcs3430.c                        | 601 +++++++++++++++++++++
 5 files changed, 672 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261124-iio-tcs3430-2f53879527ed

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


