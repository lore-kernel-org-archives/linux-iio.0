Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797700875;
	b=HVwCNVXMpvgOSOT86WvR367ONgAyiqwBWY5N7skiL6WzmD6Q6ugN4Q8MyfvQrMtvGx0o
	 riFWfzSCLqcyyKsVNJVxC/NcaA4FetTGEoBFPnCDOEr31ZxQe6H30OjZ1nslaOlx81NgD
	 Ws5VpXumvNKfQslGIVxxaty0Hi17wiIjVFp0doFm47ev8MPZHwkQ1xWD0nitzgCplulRv
	 nUTwnuDBOP1Ncuh6qKF+HjLVhfKe8voKYcsiqrUT9PLbx4LbtLuvGzTulv9NMbTA8J7jz
	 lZhUsc+MG0j50pw6UMy1RhjNQrIBwm+VriQWtj7qi5WTr/+PzkaEFndYOxExzOwbWDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700875;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2fQQwYcFSHuvNYtP2pZ2SPByszskHqUh20qMEP6J8fw=;
	b=AukDXkitOa+t68cHQkqh20T1rXHHO2PJ4+xxB4MYv36aeX9/Sqm6FfBy8P5UahoLulNx
	 7KjQwbmajctiiyupQpEVym5jAFwLnbc06k0lvNThmm93YtYKOTsBoAaTp5RlYYJHiV3GD
	 XVo3anRx01mNRe/6LyV5Z4dqmrtrb2c33hYYpTeDarf76mkzcOzmGhRAoAR+YWa/1fMKj
	 bLhY9JynTzs3WO6JuByYvwPkfon7CyDRwrNYbHeP70/czYCtkzMcbMSCF+x0KfnJMSWMB
	 71QaFb/3Bd634o8wEVfcATLd3brixLZfRj8HhCHFlDetWlJNSXXlHxqtzlA90MB2uOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sucifzuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1625606A33C;
	Sat, 19 Dec 2026 17:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sucifzuh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797700875;
	b=iWsVHq8U3egdLybAi530fT4CA5DrvalpPHFtBv90schv3uLTlCnqrq0xsa7NZGoOHf/M
	 EvQtogo1lYWSiP9XORMfyHr8nXnVc9bi/mA1NbTjL3iljz1+vPoxRo5BNA/SbFmMJBZO3
	 Hc9wFWl4AAmJ9Rb/vFrsg55jvFTMWq5JqFIWb39eivm5Vq+gHlKzwDS9U+tKVR8MWmaWs
	 UGVvljP3EJxBwcMFFBBR3acT0DHeQujOGWScvf/gkExYR3H4q9n9Cus+75MwH3szruRgg
	 SwafxMUghvYObK3vlShOHjciL7dx2oGhcKpGSac79yLUT662Yz0k/MDe+zK32zYOYsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797700875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2fQQwYcFSHuvNYtP2pZ2SPByszskHqUh20qMEP6J8fw=;
	b=zfU9JCPg6CHwIQ8RBuAXSfc3UEbmlBLL4weXJdptMPbF/XI0UejLvlOBZVJReR8RO7sV
	 xB6OmT1Yk6+HO4n1D8Q7wjS3IMwBvl5hmsWdT3CGPJjLC0uqcmBSuWzL4aQXmIDKDdJ8D
	 ANzjwQw/7rF+Y+0S2o8Eq9JU1Y7LHKax8j/jhON2SLuRn4W4Of29vbbQWJmcwQZwAx/g1
	 oobVSZvuFo6+oPBbDnRFQLDrk4IGCKfqn7WZvEp1EqYx7gqbdiDuRbktS1SDpZ8E53Urf
	 QjmWfgiXslXVDPUzOM6n1dP6OoaM71F0aX5BrRj9UXO2n2NrirbjKzUSwu0a13vtHbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2256C1F000D9;
	Sat, 19 Dec 2026 17:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700875;
	bh=2fQQwYcFSHuvNYtP2pZ2SPByszskHqUh20qMEP6J8fw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SucifzuhzStr/nOpKAB1SbZ2o5RJc5pQoNl+87PMbLYTiDQlq8h4u9MubQqI2b+nJ
	 FeoXfouzm3xYsfDhSerECRFI4pHECcG9+7Bsi4fDnd/aKYC//i2XT1FdskxOeK54YC
	 Io6E6KnrIu3MOnEJ11uFnlhOhgaY6wSR9/2oXlth025xGS6WcLPOY4vqgXs7sD8Nfe
	 VVrKVvyyVYPc6D78Lit20hEgziS0Uq3NyDgxseTFAblXgUKhtc9pKrtKg+6WR2QbSS
	 fLyw1oC50vR69599Aj0dxkJzQa7qKIQjdpeDaj+13gd4OxdEum+lcXFntnWNf8EGJa
	 u1dDKJ3ZRdazQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76ECD5596F;
	Sat, 19 Dec 2026 17:21:13 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Subject: [PATCH v2 0/4] iio: dac: add support for AD5413
Date: Sun, 20 Dec 2026 01:20:04 +0800
Message-Id: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ7CIBAFf6XZsxhAio2n/ofpAWG3JbGlgUo0D
 f8u9u5xJnnzdkgYPSa4NTtEzD75sFSQpwbsZJYRmXeVQXKpBRdXZlyrxIW91rRFNDOjTmtFRIr
 cA+pqjUj+fRTvQ+XJpy3Ez3GQxc/+b2XBONOCFLcdIcm2N4t5hvFswwxDKeULHvflh68AAAA=
X-Change-ID: 20261017-ad5413-upstream-f8664fff4fdb
To: Jonathan Cameron <jic23@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux@analog.com, 
 Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797700872; l=6357;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=Sb8SbenEc0aZjJNimila3vpr8LDsw7viTNYiY5O0rko=;
 b=V/JNjw7HjHITksz3HnN6fz7MTg40YYI8nXdvmEtA8dHUowZrwMuWFQKoZZmzK0diyu7iwnvbF
 JnBtbBE36QZBc+y2TlrEBW/jQ5so79b98SUBawX6obhUzVxqkEYyIvj
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com

This series adds support for the Analog Devices AD5413 to the ad5758
driver and binding. The AD5413 is a single-channel, 14-bit DAC with a
voltage output (+/-10.5 V) and a current output (0 mA to 24 mA).

v1 added the AD5413 as a driver and a binding of its own. As suggested
in the review of v1, it is now added to ad5758 instead: both devices
share the register map and the SPI protocol. The AD5413 differs in
having 14 bits, no dc-to-dc converter, one range per output function
and the SPI CRC enabled after reset.

Patch 1 extends the binding. Patches 2 and 3 prepare the driver
without changing what the AD5758 does: patch 2 moves the device
constants into a chip_info structure, patch 3 builds the SPI frames in
a byte buffer (its commit message describes one difference for a
debugfs read with an out-of-range address). Patch 4 adds the AD5413.

Notes on the review of v1:

- Output function: adi,ch-func at the top level, as preferred by
  Jonathan; see the commit message of patch 1 for the devicetree
  maintainers.

- CRC: handled per device, as suggested by Nuno. The AD5758 keeps the
  CRC disabled as before, the AD5413 keeps it enabled, so there is no
  behaviour change for the AD5758.

- Register access keeps the existing SPI helpers; there is no
  conversion to regmap.

- The comments on the v1 driver were applied to the code this series
  adds or changes: the SPI frames (patch 3), the datasheet references
  on the reset delays, "if (ret)", and no single-element range arrays.
  They were not applied to AD5758 code that the series does not
  otherwise touch, to keep the AD5758 unchanged and the diff small:
  writing only the write-1-to-clear bits of DIGITAL_DIAG_RESULTS, the
  mutex comment, the comments above the waits, the channel template
  arrays, the loop variable scope, the order of the declarations, the
  obvious comments and the indentation of the field defines.

Testing:

The host is an NXP i.MX93 FRDM board running the NXP 6.6.36 kernel, so
the driver of this series was built as an out-of-tree module for that
kernel, with two small compatibility headers (devm_mutex_init() and
linux/unaligned.h). On iio/togreg the series was build-tested (arm64,
W=1) and checked with dt_binding_check and checkpatch --strict. The
outputs were measured with a multimeter.

AD5413 (EVAL-AD5413SDZ):
- Voltage output: 0.000 V after probe; five codes from zero to full
  scale read -10.55, -5.279, 0.000, +5.277 and +10.55 V; powerdown
  gives 0 V and the output returns afterwards.
- Current output: 0 mA after probe; 5.99, 11.98, 17.98 and 23.98 mA
  from one quarter to full scale.
- Three cold boots in each mode. The diagnostic result registers read
  0 after probe and after the writes.

AD5758 (EVAL-AD5758SDZ): a module built from this series was compared
with a module built from the unmodified driver in iio/togreg, in the
+/-10 V range and in the 0 mA to 24 mA range: five codes from zero to
full scale, powerdown and re-enable. The meter readings (-10.05,
-5.026, 0.000, +5.025, +10.04 V and 0.00, 5.99, 11.98, 17.98,
23.98 mA) and the registers read back through debugfs are the same
for both modules at every step.

One observation on the AD5758 that does not come from this series:
with both modules the output is -10.69 V (code 0, nominal -10 V) or
24.32 mA (code 0, nominal 0 mA) between probe and the first write to
out_voltage_raw or out_current_raw, and takes the nominal value after
that write, even when the same code is written. This is the effect
that the write of the DAC input register in patch 4 avoids for the
AD5413. The series leaves the AD5758 sequence as it is.

Not tested:
- The supplies. The test device trees have none, so dummy regulators
  were used. The supplies were renamed to the pin names after the
  hardware tests; that change is build-tested only.
- The reset of the AD5413 through reset-gpios. On the vendor kernel
  the reset control came from a "resets" phandle to that kernel's GPIO
  reset driver. The software reset fallback was not exercised either.
- The slew rate control, on both devices.
- Powerdown of the AD5413 in current mode.

Use of tools: an AI coding assistant (GitHub Copilot with Claude
models) was used throughout this series. Under my direction it wrote
most of the driver and binding changes, the commit messages and this
cover letter, ran the build and schema checks and ran the test
commands on the board. I chose the design following the review of v1,
took the measurements above myself and reviewed the patches.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
Changes in v2:
- Add the AD5413 to the ad5758 driver and binding instead of adding a
  new driver and binding (Andy, Nuno, Jonathan).
- Binding: select the output function with adi,ch-func instead of
  adi,chan-current-mode (Jonathan).
- Binding: describe the FAULT, LDAC and REFIN pins (Jonathan).
- Binding: the supplies are named after the pins (avdd1, avdd2, avss,
  vlogic); required for the AD5413 and optional for the AD5758.
- Binding: the v1 items reported by the Sashiko review (reg, spi-cpol,
  maintainers format) are gone with the separate binding.
- Driver: build the SPI frames in a u8 buffer with
  put_unaligned_be16() (Jonathan).
- Driver: reject out-of-range raw values and drop the unused supplies
  array (Sashiko review).
- Driver: refer to the datasheet for the reset delays (Jonathan).
- Driver: write the DAC input register before the output is enabled
  (AD5413 only; found while testing this revision).
- Link to v1: https://lore.kernel.org/r/20261017-ad5413-upstream-v1-0-61f40c8fef25@analog.com

---
Bruce Tsao (4):
      dt-bindings: iio: dac: adi,ad5758: add AD5413
      iio: dac: ad5758: add chip_info
      iio: dac: ad5758: build SPI frames in a byte buffer
      iio: dac: ad5758: add support for AD5413

 .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 104 ++++++-
 drivers/iio/dac/Kconfig                            |   7 +-
 drivers/iio/dac/ad5758.c                           | 344 +++++++++++++++++----
 3 files changed, 387 insertions(+), 68 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261017-ad5413-upstream-f8664fff4fdb

Best regards,
-- 
Bruce Tsao <bruce.tsao@analog.com>


