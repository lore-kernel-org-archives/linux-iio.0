Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898451;
	b=U3R7evcnelPjkG7UmERkptnhqyh9fz6UbSr+ZlKiGUhiZYqnepcZIV4+08dHWyZoW7xN
	 j0npmNn+O92xbBiPMIMbLHbQK3o5W/80VpWUQXBCA/8NmIHEk3qb9L/+lpv5Nna/IZ0q0
	 5EUgtDwfQKg8vuGtrRMmSvOuG8RXt3FqU4MMFCoTaPgwqxuuEWX4TIeVe6qVrUAUECzzP
	 n14z5jlcdlP4VnhTH1p8DfxKk+R9xpiOW68wwZOBt3rJlGSJsaorm5mDc5p2RjfwWUvZ4
	 5+akLLc30a2dvI3m32T5uiQ2bSEHWf6rUHaj79OroxWKmODZD6IO0p7eDJ0f/GniFbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898451;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=stemZX+WprPJ6tdGaNYuU9c1gZCPNc7dMw4O3BNLNc4=;
	b=3QyclcgvATaJCdGUIQIHkYI4yFoGsUI51niVXvLofiKYZVfXTO0A6bEgGHs0u3Cusryn
	 PTcvI8QszsnrAPb33DvenxDmi8nZefMiHCtcEWIcmE3QJAwDjK2XUAwko4foL1BBcxUrL
	 UI9GTe/vkuZuCkLsADU/UQXpsWUgND28MQs8SwQhvARHnt0sN0hqHmMk2RV/+PtcdEdwf
	 qjUtOvEK8RHRKvw4v7t+pS0ZJ7asxTA26o2EHSUZ/ej9B7h+DbHb+PhLf94Y5GCqmqqzW
	 HQ6mfcLOP3zH7Q+KSdH0MGPH6T6kDz4TfIWksz8rIdYCW9e3exdzQwjuNGwoBelyFRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIxLlOL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5085606A321;
	Sat, 28 Nov 2026 20:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIxLlOL0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898451;
	b=F8mRLdJccMzgnm/Q0Z+fhs6l4WVlf+7LrEVHc3jQ3p7uE2xa7o3s6RaK3mpyiCQDXxHU
	 EmsfMVXCYDnYKe/ivucV/BGBQDHcPTqnN+7dThQaj+P4ltDv+2p5d2Ls32zK4chRA7aWI
	 Hb7DWoAH2Mr5FW74OLEF4NlOzLH2b6qDn/nhlkHt7M8LYHt6az70etRo/KYbYQJaWNEW8
	 y4uCzLFBgNOSs0NvuCfIl49/y88nE14rPirtZb9IjUDO4lsEpq70bbhHQPYs9i//q7o/X
	 sKzhGmOV2pPWOALUn4Bt6Asac2nA0o2Z+GbQNupMkGpqfDBJ9XilDLUsCKjG4RG4x8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898451;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=stemZX+WprPJ6tdGaNYuU9c1gZCPNc7dMw4O3BNLNc4=;
	b=zixzOHLoXH1U9RPqjF7ldnJYJNDDpQ6RPH2++Nb7oLHCW4l8fGsE27Ua6Kk8NYDE7Xlg
	 85PfKqwJlf8cE8OL+Ux7m6pbUkdNpT5pWJYm//PL9HCuF3V9mokUnQt0FBs/tKMaREN4Z
	 DkSoDfh19syF3DcEIaD4Gm4nRGXyGdkZ/C6vvOtOG9hZXZk8t3lsQlvWpVplP7BNlt2LR
	 9aoNUd9y7N7Amm5LkL44ImGk/tmrInYKdX70iFASb3f5DiZWeUbByhLtqxIj6Lt390Uop
	 ycvI5iwYd2sfahjR4VvTNgf1Q2vjlWvA4QFsQw9r620VRbCUfn/C3sBfbx4bo1RBM4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAC641F00893;
	Sat, 28 Nov 2026 20:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898451;
	bh=stemZX+WprPJ6tdGaNYuU9c1gZCPNc7dMw4O3BNLNc4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NIxLlOL0CpJIUn06WpkoriX8SBnCPrgDwxYZgCkZ8SZ9pdxPhsUeaYF70txd0ad/7
	 5en3vhgYg0Nf8tBhHjBQZ8nh2E3BFdG0mloGQfNm9HNT/h6X975I3PpUlzQt+kRoag
	 utQDufP/TH/8qBmCtNzLkDMVkw8MHTy2rieE7ZvODpurbw4Qrc3nFtTZelRsJm6ILZ
	 7UgsgjfADoysLlURDH4cjbGwPDN6Um+GQX0cydgYRKDbAzoB4QG7fQEKHBHS972dWI
	 OADCMzDCBC0UiouVV56tDHXVk4wOZnqrnPxm3R/cT52Ahv+ZZrsQCwSbXgk7iDgHTM
	 Mglun3rEv6GNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DC124E227;
	Sat, 28 Nov 2026 20:40:50 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] iio: light: add support for ams OSRAM TCS3430
Date: Sat, 28 Nov 2026 21:40:46 +0100
Message-Id: <20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ6CMBCG4auQrq1pp+WnrryHcVHLAGOUGopEQ
 7i7BTdgXH7JPO+MLGBHGNghGVmHAwXybRx6lzDX2LZGTmXcDARkUoLmRJ73LiitBIcqVUVuUsi
 xZFE8OqzotdRO5+8Oz8sVXT8n5ouGQu+79/JukPPd//IgueCiAqsKm1nt5LG+W7rtnb+zuTzA2
 mZbC9FmLlVgShBGml+r1jbfWhUtSiOtFlZb3Nhpmj5RBgJLMAEAAA==
X-Change-ID: 20261124-iio-tcs3430-2f53879527ed
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898449; l=3510;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=dbEtNhwThduph7BKFv4b4mNalrw5/lYEJz/CPCZk6iA=;
 b=QegDiMvLVSseiiqyIiREHmy5bp+a/h1Xpl5IFHPHXdCyYxEyJDWmTVT2TAoDmXt5DfdWiuA1I
 HMuBTRHF2IJBRsNfFjoIrrJW3cD4D+ppVSzMQfHu++O5dbzo2qnln9k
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
 drivers/iio/light/tcs3430.c                        | 529 +++++++++++++++++++++
 5 files changed, 600 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261124-iio-tcs3430-2f53879527ed

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


