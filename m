Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570876;
	b=aYsGiPo6otp1zCgsYAn2KkC6P6KaOSzYdhzgT66X3mvZXNqsdYnqC7ApFyqgdZaiPqs/
	 qhgIIEmOPdo9isPfh1XnYNCwza0XlXf8RgZLriaLPtEIHqRyOaQbWh5Q1CjZRozErWZu5
	 gGapVZj57XGJa0Qr8j8DWytPHPFxJRiVlpIhAlTRL1hYdTw+H4SiYebk+zrnLEkUh6BR8
	 vwobNJR7Xj+T8Mc+sVRK8yqySaaKUKC/lXQoJNAyIVPkp/+NgVyPiT5Z9UonIAL1/8JXW
	 UTkZmHfmlGItpATjJ+cWzXYXDohPNng71FaN1oCsN6Nv1ax3Dw7SxoOv8F7bqN7D0MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570876;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LIBFJ0JgWidRxgyhuyqJZWIBAQWKcS8dO+kpfULrbwU=;
	b=xF6DUhluCR7igvohYkykmpsyLp8BH7uXS7NZLZSHgZ4uCZNFG9oQyFuMSrXM5Y4vCQvZ
	 dhq66L5Xrczh93571ceIzdisnHjpmB4UUS8z4zMrGqQWp6iCCo0r1ebEFJ3IuZdSmjcvt
	 PjPxTkgntfU7hrkrvDzxeYKIT1jUHDp49GMuTkhahlgw9bZehdigadmRgPmMOPXAASIBF
	 rJBxodAfb/N8AoHFAUpeLiHmvqoeZ6b7oPHk7DbBhqbPA1VRPSSC9Tq9f1XKQOfDi0aVd
	 Ux2MVtGtqcsPSlU2Y890czHxI+FvvP1/mIJXWPke9o+xL8HGGzFrBFMqxAfyzHq8JOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOXHYrSQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCC1606A31D;
	Fri, 18 Dec 2026 05:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOXHYrSQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570876;
	b=cGYcTOzknGxeP/97aVPLPoaMbutwBXL2qBqS/dxSHfKcPLnKvxwAFDf02Wn/RTTKpyxw
	 +mEBKPafiMOIkZ+jY4Xm994aporMxJLIBz+Y22CJMpPOeJYoAxMyDtUlqSAjgWgDuUNLs
	 JakfKBN60Rif/SmKN5X+4PiDjvl+g+ES57AjLYiT3Bij2xRGPIBdsuBwr4rDoe2yp3NrF
	 snXYJNrVWq69nG+56AoIEfP319PTqDUUcCYtWCkwTXJWzj4Of4gVfeGNRxPnEeWLBnLpe
	 xvXGFQFEecRqQaGWzs4nWP8ZivxUnAL0Q/OJ1xewraddNtIWuRhcZAcawBMubXFXFjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570876;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LIBFJ0JgWidRxgyhuyqJZWIBAQWKcS8dO+kpfULrbwU=;
	b=QnYhITjxd/eDnziLgzesxsiDSr++VFJ/yfZ2ZyO0dwA93j6NrfI/Kl1LhfiQJz2VSuMO
	 GITmBddkPItby/6K5NjaUeIdlYaWFQlMraFVq7ZauK9kZ+SZXZqgjqeZ1KdTxVdgl3IxG
	 q1i/EteCU6zVzZ9lFN6j6+ghIrJQCs/g8boDc76yyouVS8puuRfi6aXlRH7wLVqiRgVYu
	 NWkQmNl8rmD9QSLMp7Ix2d01pJfFP8/bOqxC4rJZWFfEL5BN6CC/sYg79N6ZonDyTodly
	 kT5fpgmiDh66NWLIWssM5dhwTBUWxpCshc5yQqo01o2NTiBJ97nyXsJY9gcBl0Kyupg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B70B21F000D9;
	Fri, 18 Dec 2026 05:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570876;
	bh=LIBFJ0JgWidRxgyhuyqJZWIBAQWKcS8dO+kpfULrbwU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mOXHYrSQmMZd12DVq5Cq972R0VLYDaSDXrNj3NtDbO861VVC1jcWVjWCpUy69dmaW
	 gslW/PclUFflDA07zEA1gjJDO7NfHEFildd5BHof3epP4wsnrSrs0n85ZbN6BlprsO
	 6cb2H5+M6CH1CNUEO41Llv5APH0+rqPMZFoBllpEb4Bur9CFb9v8NftTZBaT059VAn
	 aq2u5EqVuPtwco72j3rtIn5szG37hKcxoLL82hm6MTOzBJ3/seGkcijBUe4/br0YGO
	 etPemB0wwGJNFjFKngLl8pTtOfYtKXb2kXzc/fYJ41hwjMB20EW7RsmU/iuDkK9hic
	 h+OjdggMIVA5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B4C0495FB;
	Fri, 18 Dec 2026 05:14:35 +0000 (UTC)
From: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Subject: [PATCH v3 0/2] iio: imu: Add support for QST QMI8658C
Date: Fri, 18 Dec 2026 13:14:21 +0800
Message-Id: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23MsQ7CIBAA0F8hNxcD15RWJv/DdKgclYuxVDDEp
 uHfjZ1d3/B2yD6xz2DFDskXzhwXsKJtBLgwLXcvmcAKQIVGo0b5evJgukEWlDcyM54NtUQOGgF
 r8jN/juw6NgIC53dM23EX/OnfpqBUUnW+JzeQnnq6bDHHFE/hAWOt9QsYKJYMpAAAAA==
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
 linux-kernel@vger.kernel.org, NanamiKite <nanami@yosoro.hk>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570873; l=4852;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=Qq4mumRI3ZjCKfDtrW55GmKZGx5tvY7QuOr+Q2qncXY=;
 b=f5dqpVoalBXFPBrs7lghcTTml7Rzv4LDmVDC1NBo9Bp9umkgh67xl45518WnliWm2Sc6+rgI0
 +LDqIv9v82OCGnJw9Ez12x62YbQMQZd4grO/FBQMYTjP2p+V2L/5Ijv
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: NanamiKite <nanami@yosoro.hk>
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
NanamiKite (2):
      dt-bindings: iio: imu: Add QST QMI8658C
      iio: imu: Add driver for QST QMI8658C

 .../bindings/iio/imu/qstcorp,qmi8658c.yaml         |  71 +++
 MAINTAINERS                                        |   6 +
 drivers/iio/imu/Kconfig                            |  12 +
 drivers/iio/imu/Makefile                           |   1 +
 drivers/iio/imu/qmi8658c.c                         | 658 +++++++++++++++++++++
 5 files changed, 748 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261212-qmi8658-v2-bd6f296d3ddc

Best regards,
-- 
NanamiKite <nanami@yosoro.hk>


