Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797082015;
	b=smdPqnumvOGXuPlZ2JY8+7FghZV04cWpt3HUBeSziZE4UD2LFgD9sH9xPYOW3Xpip1KC
	 aGT4fGPDOv3ef6JlshCOwLqW62eBTjYmwLbbTcr3dFD4BFyArQX1wYvrpO5C0Rt2juxTI
	 EBrs4B6WrnF+iNRlmLCHqfJS1TyvWfQLB1/d+RVc0TCNI3jL4a2Fecy42g8EDui66y/de
	 hdfv70oH8yfOyUgza0rDQGnWT9KBEtP0nt711bTniVkgvjCrhGJSecVDSNloUrr0lzRSU
	 2dXaSzKpAu73C/ddqqqIh76t61g1in/0NQ6DDMRDuI+B4abEqLzpeQ27YMluc2ISSTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082015;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I+qYdE4552NNUtvT9hczGTmdD2AGmzTzr2KSq8v/VjQ=;
	b=G5IXGWbkpwLTfBG/nRqnXI+Cn1iVtz+GsYzTKjICaTpIdIe12yz6SZbeD/az/51gd8BY
	 Y6s5gN9cS8qfzrIc/EAJye7tcD02AXATNWoa+KGoHgxDNCliz0GeHf+RdLq2H+/KiGYFK
	 LuJFL5GV48J4eCqf6YDmQarOvvrUrIk5tf6TUERUQLhg8FGvulCq+yyOR7wZRnJQiWFXH
	 ljddfD/kvK4b4txs6HgsmWz/F7uQCBYrJvut7QUOyLZP/BrDGZn0IwfRS6K8+BxAOcKtt
	 Fyr6IbRGuZD6NyD4Cr+UPVZi5mDeMpt7JwFmjoKVK5q0BE6S3stXYhCtD2BnTHdEbkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdktCMpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8FB606A31A;
	Sat, 12 Dec 2026 13:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdktCMpq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797082015;
	b=JWhW3jm0wqLedT8KlyALYpPEnCtNxyVZlyDlYGIBsNDFnpgR1k6AmaAUtHl8CO5/q1Iq
	 G0y92TJpmkl1cRHla5hf9wfRoeApWjVfBuncHj7JzHvhWgS3FnqxExlp4osvCRSVZr20p
	 ZlCX2fDjmISrxkg6c0TLclDFVpXcD+0fM+MsWH7kaRshDldq7xB7LgNu1QTQerRhdsnwr
	 /MyIL744nitg9F3yJ/0MzHeDNfsExhvuSwur1he4TMkEvLZaegmvDbW8Q/X5DzqRobTpl
	 IrsPqh1nVoT3zFXuaooJpsV6ScQN2o+m4d1ROUZt5iwdFyaJCZIrBj/TJCNBrxI3Osw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797082015;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I+qYdE4552NNUtvT9hczGTmdD2AGmzTzr2KSq8v/VjQ=;
	b=vQdZ339fkJI4/IltUIP13u0ohsevztSpSklyP5ztycx0vDWtYq9NyFnNwPEAJOP74RM3
	 4sh7R517nwFhVGiaWcqNMDDLVB9ZM3XeTY2rAH6v3KqZ0/bmEYOO4ueFn+2bk4ONs6KKg
	 XaMyLEmY6lHEp9Vxyl9HSpRihDWPtSSrpubqUFtXVCEmQCiF1yFLkN0w1KpP/mfvjOC4o
	 8J+6Fek0mz5ER94MtLSa3Rf6rehC3YbAwvBjMmY+S6iX03ftjVTdtJcBvFBT3a1AgyKVG
	 lFMp0VV9t7ObeIOXv8Ibgur2k8Y6f3ggezbVN2GtzO1AYjJgA/W1e2E9KBNBePDvjMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C4C31F00936;
	Sat, 12 Dec 2026 13:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082014;
	bh=I+qYdE4552NNUtvT9hczGTmdD2AGmzTzr2KSq8v/VjQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DdktCMpq4ns0FbKEGOxnF3I6MmzKT+9zSxLdtBLtj+gr/5uJ1TgapKo6J33QRLuhY
	 bZ2zcRcpNirFRKGzAO+YK1Bl3kW3tzIyzRQVMAIW0GKB5/SKxqnI5duDhIwJr3W2lx
	 sEVRFag33sFTL94GIObJ630Z2URct00+X1pdv2ndi4vcMpd/RHPwC01NxeWFGWY5TY
	 WjlquKofP4DHQ+0etqChd6BG16mqy940cJ5L5ThZyjK8MxjcpLB40o6iHDKoN5cUXW
	 hulMwPGSTUiSrN5Jgb1kd3Vqo+R5VhSllO7dxVVoDH745/EntNfEdudEGM8Zsty+wC
	 jryORFdx4G2wA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F6D552E8A;
	Sat, 12 Dec 2026 13:26:53 +0000 (UTC)
From: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Subject: [PATCH v2 0/2] iio: imu: Add support for QST QMI8658C
Date: Sat, 12 Dec 2026 21:26:34 +0800
Message-Id: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3M3QpAQBAG0FeZvmtbjGzsq8gFZjAX/nZLSt5dO
 Q9wHiSNpgmBHkS9LNm+IRBnhHHpt1mdCQKBc/YFF+zO1Wpf1e5iN4ifuPFSiozICEfUye4/a7v
 3/QBh2jhbXAAAAA==
X-Change-ID: 20261212-qmi8658-v2-bd6f296d3ddc
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, NanamiKite <nanami@yosoro.hk>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797082011; l=3009;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=Uzj9KPBa0wE6EBk5FruycwNmY8eFbpm3hZmfkfTHxBA=;
 b=reoARKaU5USUuVdKxIpW9+zbGV5R20KyfW07BETM971FnI4+8oNdA+QOr9SOIfEEwo2T29mM7
 s6EV93dzhChClRnTnvS2UVr/HhIIY47vS30oYYK71QCVJX1tFM/67RM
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

This initial submission covers I2C direct-mode reads with both sensors
enabled while bound; hardware FIFO buffering and runtime PM are left for
follow-up patches. Tested on a Raspberry Pi 4B over I2C (0x6b,
REVISION_ID 0x7b).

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
 drivers/iio/imu/qmi8658.c                          | 636 +++++++++++++++++++++
 5 files changed, 726 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261212-qmi8658-v2-bd6f296d3ddc

Best regards,
-- 
NanamiKite <nanami@yosoro.hk>


