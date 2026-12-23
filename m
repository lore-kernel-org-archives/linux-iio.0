Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993063;
	b=MxQm40i3t+4ksWv8WpyevIupe1O3L948fQzIve07GD+bhYSLsPsDHy8KxZBF1iYLJNgi
	 y6iKuBNlQ5OeFwyojJIechrJPy1kdtVlCJZoSbdLDH0mLdpnvkagw8U1LZYou96EnEdrZ
	 AzB15PUBz/Y0Ak2V+h467ktTW7R/Qc2xGVLd5dz624ZuCmD8LVk3WvBoO0A6039vnr+IV
	 iwCnAxYS7XI7LsIC5tvt/ZBf+jOrrylX42CjXsXM+WqibLxgjg/fMVF/gZMDtshC9FqkU
	 43BWHvx0CfjoyGXvtmFGS/GnD2n/FuTjD+x6vHRChYOnjsL5a8vsLYX5xWIyzKanEhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993063;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iBG0chKdkpUqTJsLmTYDxvK1VJ3fo/ZmiEgVjjrQV28=;
	b=cHEE+SJs2Lc1uzf1KWd41FcWV1RZOrstUhd/7iuJkhxB9LYFdRGa0BZy06Mxby9UcnDZ
	 rxRWIb6zDt4/6H/g9HZuRCTBCjhj2JguTD/wwEeYBK7GbAQJSymceMZAqGx9G1QcVFcQN
	 GWkC3UFt0hpE6s5U/W7YRy/SVbDlZFp5w7oBjuQ1MUU9tuqrIGEGoS9xDeN3EtxQ2UvEA
	 1QpNqaCmQDAVRjiGHbig8sYLfopJs2yKgSCkxlfg2B105QV+tpALcAJXVUzWn84RsQMVo
	 g9KJCH1ubo19wwULCi71lSQLcHt7d1QfY8m5gkU69XmpMi4uMPBBYUqXmKBtCkqRENw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P2oIn/8F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567B5606A339;
	Wed, 23 Dec 2026 02:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2oIn/8F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797993062;
	b=YIJvLyTyoW49iKfscHgKny75fgm3DmDT+KBc48Fikd7F8VCE4i9DdtiFaMegwlGAXRMJ
	 WfQNO5rzuO9Iyz4NNNwazHHlaovujTnZTAXSEBq8y2GLUB51ZYMXHmC9P1eeL7d7wKLd5
	 RGbUmsWoQNEMbLS0Hl00TtYTS+cWkVUOzcFNQpjVHn7aMv2mW+z/7ULFXKhXbLMCNgbuG
	 Fn1oWhXAUkCzqS3XSyteFyRttqxdZ433gcXrxlicHUJgZuV/ndvNSnr43oyMNN/0JxvV8
	 HQHzAH9rYu3fPNmT747LEGK7YQRbixz3FTEO+oyFtsyYYRgyWPBJbAqX76JKMeidJdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797993062;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iBG0chKdkpUqTJsLmTYDxvK1VJ3fo/ZmiEgVjjrQV28=;
	b=rglG+/jpMyaZLjBC9UcETiDHXSVZOunsCi1yoqA7UcxFhSUuLeqgibuFingjUPeOT7+O
	 WGjtPvOM0WWonRReXbn92uBIABiWNBntPMmARjAWroHgtQXVt7lj4L0+1riOyKq5suf0Z
	 loQwpoyRdoEpaSWjctyxUcVZbdpBxA93FKvX3BSErWvPkkjXSS8dmvICNUgIET3zzVT28
	 5uHatpJJ7+Amtp5eSz0E41nRJb98HksiOF+51rNv0l0Fb9tn+125Oelny3cffsMKOlksO
	 MKIjw7wDu9dU/TEN8fml6z3RtFB8Axuvjxg//juBAIsFbqM1Sh8AErtpEK7fjRAvshg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B6A21F000D9;
	Wed, 23 Dec 2026 02:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993062;
	bh=iBG0chKdkpUqTJsLmTYDxvK1VJ3fo/ZmiEgVjjrQV28=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=P2oIn/8FTS7qSZyiFt5VqtE90rIqq8KksqwRdeGqlIJpxRCox6qKruMqgGZHSJLp5
	 2W0lBTAEp+YDsyiGix+1UP3Lh/Ejz1s3mxsePWNSZFRHlvnItSJ6iqWloEZIXROYeA
	 hmNSkCFizlL2RcHTVHYdckdZTWhoXBAChWkpU+GgiE50o/ivXUDZf/x8RIWUzmtCHq
	 /n00HqPVb9+i66T8uxVQSEmGSO1q0GnRga05zpwsjz1Krxuge4r1KAWhvGv4aZprU2
	 QRbK3pqY0/1Gzm2sN1jSV72olkeoVUddDUDqKPtIbNz2hwWFiMnyKVw5vjj8S9C/Fh
	 S1F1D/EB+TZ1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D91356D52;
	Wed, 23 Dec 2026 02:30:57 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Subject: [PATCH v4 0/2] iio: imu: Add support for QST QMI8658C
Date: Wed, 23 Dec 2026 18:28:14 +0800
Message-Id: <20261223-qmi8658-v2-v4-0-906a33f141f3@yosoro.hk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MTQrCMBBA4auEWXcknZr0Z+U9xEXMpDaIjSYSL
 KV3l3ZVwe2D982QXPQuQSdmiC775MMInTgWAuxgxptDz9AJIEm6pJLw9fCNVg1mwivrnlrNFbO
 FQsAzut5/Nux8KQQMPr1DnDY701r/MplQolSuZttwaWo+TSGFGA7DHVYmV/u1+VkrlNj2RllVS
 6uM3a/LsnwBA5GWPd8AAAA=
X-Change-ID: 20261212-qmi8658-v2-bd6f296d3ddc
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Albert Wong <nanami@yosoro.hk>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021697; l=5455;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=+u10+VFzEkFjRXhasi6/Kn/Badjndk9uxpv2MH2Z0q8=;
 b=ojwF3A20a8KwWVJj15SVzg9sT0W+3K63uvri1bAqmpid7M4Bw7+lFZOSfjb/S8rndIQBHoOpK
 IKXzLbMNA9+D+p7doRaASvrt4NOgt+BbMjK7qdN11cUYVZ0oaGu5pdM
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
Reply-To: nanami@yosoro.hk

This series adds Device Tree bindings and an I2C IIO driver for the QST
QMI8658C 6-axis IMU (3-axis accelerometer, 3-axis gyroscope, and die
temperature sensor).

None of the existing drivers under drivers/iio/imu/ or the QST
magnetometer drivers (qmc5883l, qmc6308) match this chip: the QMI8658C
uses the QST/FIS2108 register layout (WHO_AM_I 0x05 at 0x00,
CTRL1..CTRL9 at 0x02..0x0a, contiguous 16-bit output registers at
0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
encodings).

As an initial driver policy to keep the shared 6DOF ODR table, both
accelerometer and gyroscope remain enabled while the device is bound and
are read via I2C direct-mode transfers; hardware FIFO buffering and
runtime PM are left for follow-up patches. Tested on a Raspberry Pi 4B
over I2C (0x6b, REVISION_ID 0x7b).

Changes in v4:
- Update author, maintainer, and Signed-off-by name to Albert Wong.
- Split qmi8658c_power_down() into two devm actions
  (qmi8658c_disable_osc() after clearing CTRL1.SensorDisable and
  qmi8658c_disable_sensors() after enabling CTRL7) so mid-init failures
  return the chip to Power-Down.
- Drop redundant <linux/bits.h>, reformat QMI8658C_STATUS0_DATA_READY,
  introduce a local mask variable in the STATUS0 poll, and add a summary
  comment explaining why regmap caching is omitted.
- Link to v3: https://lore.kernel.org/r/20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk

Changes in v3:
- Rename the driver file, Kconfig symbol, symbols, and
  i2c_driver.driver.name to qmi8658c to match the first supported part
  (Siratul).
- Drop REGCACHE_MAPLE and volatile_table/regcache_drop_region() since
  regcache_sync() is not used in this initial driver, and the driver
  already tracks active FS/ODR indices in struct qmi8658c_data (Siratul).
- Add a precious_table for QMI8658C_REG_STATUS0 so regmap debugfs dumps
  cannot clear readiness bits observed to clear on read, and tighten
  rd_ranges/wr_ranges (and register defines) to the registers actually
  used (Jonathan, Sashiko).
- Accumulate STATUS0 bits (seen |= status) in a single
  regmap_read_poll_timeout() loop so bits cleared on read are not lost if
  ADA and GDA assert across different poll iterations (Sashiko).
- Write CTRL2 and CTRL3 individually via regmap_write() in
  qmi8658c_set_samp_freq() instead of regmap_bulk_write(), as Datasheet
  Rev A Section 16.1 forbids burst writes to configuration registers.
- Document why accelerometer and gyroscope ODRs stay synchronized
  (Jonathan).
- Use regmap_update_bits_check() when clearing CTRL1.SensorDisable before
  soft reset and wait 20 ms (t0 max 15 ms, Section 7.3) when exiting
  Power-Down, avoiding any extra delay on cold boot.
- Clean up register macro indentation/grouping, unify
  QMI8658C_RESET_DELAY_US, document CTRL7 power-down writes, reorder
  immutable orientation above mutex in struct qmi8658c_data, fix reverse
  Xmas tree ordering and 80-column formatting, move the dedicated-driver
  rationale to the cover letter, and switch Link: to Datasheet:
  (Jonathan, Siratul).
- Link to v2: https://lore.kernel.org/r/20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk

Changes in v2:
- Drop the RFC tag and switch to b4 web relay so the series stays in a
  single thread (Jonathan, Andy).
- Explain why a dedicated driver is needed rather than extending an
  existing IMU or QST driver (Andy).
- dt-bindings: lowercase interrupt-names to int1/int2 (Krzysztof), update
  datasheet link to Rev A, and drop L: from MAINTAINERS (Jonathan).
- Expose a single shared sampling_frequency (info_mask_shared_by_all)
  updating CTRL2 and CTRL3 together to match the untagged FIFO ODR
  constraint, and inline qmi8658_update_locked() (Jonathan).
- Align 6DOF ODRs (28.025..7174.4 Hz), gyro full-scale table (max
  +/-1024 dps), VDDIO-before-VDD power-up order, POR/reset t0 delay
  (20 ms via fsleep()), and regmap access ranges (excluding reserved
  0x07) with official Datasheet Rev A.
- Add REGCACHE_MAPLE with a volatile table, clear CTRL1.SensorDisable
  before soft reset, and replace the fixed post-enable sleep in
  chip_init() with a one-shot STATUS0 readiness poll on the first raw
  read (Sashiko, hardware testing).
- Clean up IWYU headers (drop mod_devicetable.h and device.h, use
  asm/byteorder.h), use a named initializer in qmi8658_id[], use
  sign_extend32() and MILLI, downgrade unexpected WHO_AM_I to dev_info(),
  drop data->dev, move devm_add_action_or_reset() to probe(), and remove
  the extra blank line in Makefile (Jonathan, Andy, Uwe).
- Link to v1: https://lore.kernel.org/linux-iio/tencent_B56B88B0062C57D844D703DB526F00460A09@qq.com/
- Link to v1 (patches): https://lore.kernel.org/linux-iio/tencent_022CC05CE10211C280F48ABCE864A0552A06@qq.com/

---
Albert Wong (2):
      dt-bindings: iio: imu: Add QST QMI8658C
      iio: imu: Add driver for QST QMI8658C

 .../bindings/iio/imu/qstcorp,qmi8658c.yaml         |  71 +++
 MAINTAINERS                                        |   6 +
 drivers/iio/imu/Kconfig                            |  12 +
 drivers/iio/imu/Makefile                           |   1 +
 drivers/iio/imu/qmi8658c.c                         | 664 +++++++++++++++++++++
 5 files changed, 754 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261212-qmi8658-v2-bd6f296d3ddc

Best regards,
-- 
Albert Wong <nanami@yosoro.hk>


