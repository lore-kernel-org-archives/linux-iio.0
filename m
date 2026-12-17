Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546847;
	b=d7kvnFQDkVsnMWWPGDHzNILLgg9H6sXDcJHYEbf+q5j9uMXK6WKhUgXGOhcflIKOUcSl
	 +MznQgWi8rjtyDMMTfFo9fxojlTdvVxFx9U93Li2MS/PzeWwWaot8rHAOW4mL5cmF+Lr7
	 hHz1P45w5cWjlMZ57psgqN0aAp8GnwTlWEkJ3IKPgs+9r+osKvhQyKKIDveWM5q0yvnqI
	 fx+Xi7I54qADR7K9CqLAfECd0VcKMvk9ZN5W9xuo5xp4xT3eUID9pdIVs368sfxT83KVw
	 /0cuIILeEndkuP5h5E4etwBu0HQ/QTlMuxO5O+GpGSo8SswS1l7FS+ofywd/6fM7Vcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
	b=DcFY0wrOwd80A9xwnulM15z0NJweTpNNum32VT2iLSxiSFdhBt982X4KI7ZcVddpjmXJ
	 WfoRc79CjeT5X/hVVRZHId8qNQmnjQRW7L86RWcAsmzBa3l1bWKEiTELrPBTQQyWnnl6M
	 zccnGe/0e3QlmAn2LDri6qT/364alzaX2m/Niu8teSvrxK/nvwTHZpWHCLuuviwFLG1LI
	 9MSbcTiu+Ty+qUov/qZD8L5k3U5OEZPkq1CMRgzIBJBH+uLuDULYGgDRndrYliAcOzJjv
	 ApWZyXe8NLvUswvlZI5GSnK+7cXIOFU2ta/JqMx9Y3MAy1ZC6uZr1vpSh8ohmodvQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QYaw+xZQ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AD0606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QYaw+xZQ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso16841966b.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546845; x=1798151645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=QYaw+xZQJ/J1UTM2poRiBM57AZ+6ieBtRGHfDi2laQoxzAajM06GDlHxdjYQl/HH1t
         +BG8jiC7Fet9MLEnba3M5lpbl/cerOJrdgjIbhXUru30Gf++Qy9HV32U3PzN0NOLEnnS
         6Y5dlHZOrFzQ1ABjHDV/B0A1limnHgrhBdCQalfRqMmvatCKUZDVFqbmYJwK/PfIQtGo
         CJ2ILIkDS8wrHLozjcLWc14i5vrdeDHyU3Fj8ZwGO2eMJXge6HW2uenwFkY8Kb/f2EHW
         Yv1HJqLbecyMImQ4IR0tIVcw3WHrvmJsMHzO/mypleM3tdAssOUWaC1XM6uAUMlny+0w
         0Mzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546845; x=1798151645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=JDos+8ZIHY4mDMnlMktXOhmqXIODUHPqQ2Jqr8GfPvf4TQo/bTkneeKB1Tq/tmNl2P
         xkqmDjo813UXfNjsuV12xyp53R8cA4MgtU895YyWmPJfyNLdHqm7kOvQ7Scr3RBe1qpA
         GAy7NyoMtjnIvKs2HiIgX2WMMiOuobktYPuVcDLGMrqLb2mp2LYFaCvEPaOQaJ2rsmHL
         MgDOE78q5Z1gY5MaZL9usWkSZ4i4iMOGkfDwxnmFS//b2kyUy2xJqlGrQcAyQe/BOHuh
         mhRJ30uEv70A9FF+6kGQHWeE4yIRAgV2hZapolt9LepZpGdfiQdrof4VoK5XQaN/knhh
         BLKw==
X-Forwarded-Encrypted: i=1; AL+hErGxj6uhM91TCqzzdjM9FGmIRuUKnBYDxLwTCGIfmOxM6kIVU+K9U1AryBUzOqmilwfvXfoVGXSuStA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs7P0FvguN5KuBZvedALSdvX6jYY5KyKPTwJhyaFGS1iaWpfh2
	2Fm+iCpnKv8NmbdxoArNt+pf+1kPO2RzEWhQb8b98ZSNJVNtgLwMAX/D60eg83lsUHA=
X-Gm-Gg: AZFdTZcIVQY6cZ+SGLCp30H+rFsCx4R+rpySm3Yi5aSL28HNLNQjBvXrsW1cZ3afS5U
	f666Tk3pAyz9CejtxdVe+bVzEbM4RGKB4OUUUwpjgX4l5OhPrfnp5D6Dn2XUXrf+nNZKr0nYufc
	LBBv8i7lnOxQAqG1g5Exnzm/BSJgkvuEXekXn8p4rt89xlDFxw4eQkEEj271q3ubl5TpznVQ4yO
	HTeGWpqil3XMUh4h6QVIIVliKsw6JzvtU3JijOrTNZ6s6DIe/BBx0mzPUEH061tjbaIDv4tCR0c
	qRmfVXz58crowhw6JgcbSuUvVaw92z2yaXyGIw13PkER/GsCXYOJM/K7lWW/fGFv6jV5Js+JZ6/
	xpeiqfsfKXhpGRFnt+JSmhGKmwesW4Vq/fdtZJ2ztWlTcyNkw6E74YA+KEc4SO2/soflAeBy099
	9TLdHKGmXAiDX7f4tBqn0e0IxKBSQNT8pYBLyLjCHRf2fx7kp5BOxYyP08XtRJSDkL0Omesk+PO
	xx1rnIkn109gMgxnoC40qcfZhCpawOhZ6Twg4CFaJTwoMj/CkO6fVRsshxmhLcq/Fvajj1ddVKZ
	mxe889ikSKt00yiI+eoBaf224K3Md8r0tNTln905vezBWgxkUCSUl8L11bfreyYGps4kS5e5Q6q
	azlU1aJYN9E+ANdoSuc1TpRSye9NUumUDRfg6v+o=
X-Received: by 2002:a17:907:1c85:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c56a36db35amr244945766b.12.1797546845602;
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Date: Thu, 17 Dec 2026 22:34:01 +0000
Message-Id: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFljJGsC/1XMQQ7CIBCF4as0sxYDU0vVlfcwXWChdBILBAypa
 bi72Lhx+b/kfRskE8kkuDYbRJMpkXc18NDAOCtnDSNdG5CjFMhblnAJVqzM67AwbOuOkl8U76B
 eQjQTrTt3H2rPlF4+vnc9i+/6g0T3D2XBODsZPGv56PtRTbcnORX90UcLQynlAxdGR8SpAAAA
X-Change-ID: 20261203-s2mpg1x-odpm-232022609a05
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
measures the power or current of up to eight of its buck converter and
LDO outputs, and of three external rails sensed across shunt resistors,
using a multiplexed 12-bit ADC, and accumulates the power samples.

This series adds DT bindings, an IIO driver, and Pixel DT support for
the power meters, providing:
  * single-shot power and current readings for all regulator outputs
    and the external rails described in DT, the voltage of the external
    rails, and the battery voltage;
  * a triggered buffer with up to eight inputs and the accumulated
    energy of each buffered rail;
  * hwmon support through iio-hwmon nodes in the Pixel DT.

Some behaviour is not covered by the datasheets and was measured on
oriole and raven; the driver patches have the details:
  * The PMIC sample clocks are several percent off nominal (between
    -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
    the energy uses the sample counter and the time between accumulator
    snapshots instead of the nominal sample period.
  * External rails read differently when only one external channel is
    enabled, so all three are enabled whenever one is measured.
  * The datasheets only give the maximum measurable shunt voltage as at
    least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
    driver does; measurements against the battery fuel gauge favour at
    least that.
  * On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
    undocumented 8-bit signed delta-sigma offset trim across registers
    0xee[5:0] and 0xf1[7:6]; on oriole and raven each step shifts
    non-zero external shunt current by about 1 LSB without affecting
    voltages or internal rails. The driver applies the same offset on
    probe and restores the original value on unbind and shutdown.

lm-sensors shows the power, current and voltage of a rail with the
rail's label and their units. A sensors.conf can name them differently
where wanted, e.g.:

  chip "iio_hwmon_s2mpg10-*"
      label in1    "vsys_pwr_modem voltage"
      label curr7  "vsys_pwr_modem current"
      label power7 "vsys_pwr_modem power"

Merging and dependencies:
  * Patches 1-3 are the DT bindings. The MFD bindings in patches 2 and 3
    reference the meter binding from patch 1.
  * Patch 4 adds compatibles to the MFD meter cells. Until the DT has
    the power-monitor nodes, the MFD core warns once per PMIC that it
    failed to locate the node; nothing else changes at runtime.
  * Patch 5 adds the IIO ABI documentation and patches 6-14 add the
    driver incrementally (base S2MPG10 single-shot, external shunts,
    DSM trim, sampling frequency, triggered buffer, energy, PM, chip
    info, and S2MPG11). The driver includes the binding header from
    patch 1, binds through the compatibles from patch 4 when present in
    DT, and falls back to platform device IDs on older DTBs.
  * Patches 15-18 describe the meters and hwmon nodes in the Pixel DT
    and need the binding header from patch 1 to build.
  One way to merge this: patches 1-14 through the MFD tree with acks
  from the IIO and DT maintainers (or patches 1-4 through MFD as an
  immutable branch for IIO), and patches 15-18 through the Samsung SoC
  tree once the bindings are in linux-next.

Runtime prerequisites sent separately:
  * A fix for a NULL pointer dereference in iio_read_channel_label(),
    found while testing unbinding with iio-hwmon [1].
  * Two sec-acpm MFD regmap cache fixes: marking METER_CTRL2 volatile
    (without which measurement data can be latched only once) and
    switching the s2mpg1x regmaps to REGCACHE_FLAT_S (so failed ACPM
    writes do not poison the cache) [2].

Tested on oriole and raven: single-shot and buffered capture, energy
against the sampled power at 62.5 to 1000 Hz, accumulator overflow
handling over 20 minutes, device suspend and resume (pm_test=devices)
with an active buffer, driver unbind and rebind with iio-hwmon
consumers, KASAN, kmemleak, lockdep.

Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org [1]
Link: https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org [2]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Split the sec-acpm MFD regmap cache fixes (METER_CTRL2 volatile and
  REGCACHE_FLAT_S) out into a separate MFD fix series [2].
- dt-bindings: iio: adc: samsung,s2mpg10-meter: present channel reg
  values in hex in the binding and header, and explain why no fallback
  compatible is used (Conor).
- Collect Acked-by (Conor) on MFD bindings.
- iio: ABI: also document in_powerY_sampling_frequency_available and
  in_voltageY_sampling_frequency_available (dropped v1 Reviewed-by due
  to the added entries).
- iio: adc: s2mpg10-meter: split the driver into 9 incremental patches
  starting from S2MPG10 single-shot support, shorten commit messages,
  and group/trim includes per patch (Andy).
- iio: adc: s2mpg10-meter: expose sampling_frequency via
  info_mask_separate on all voltage, current, and power channels
  instead of mixing shared_by_all and separate, and report read-only
  min(int_rate, ext_rate) on external power channels (Sashiko).
- iio: adc: s2mpg10-meter: prevent restarting the meter or re-queuing
  delayed work after .shutdown(), clear EXT_CH_EN and remaining enable
  bits on partial errors in s2mpg10_meter_stop(), retry buffered restart
  on transient PM errors, and handle DSM trim restore/re-init across
  hibernation (Sashiko).
- iio: adc: s2mpg10-meter: add a platform_device_id table so the driver
  can still bind and expose internal rails and VBAT when a DTB omits
  the optional power-monitor subnode (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (18):
      dt-bindings: iio: adc: add samsung,s2mpg10-meter
      dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
      dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
      mfd: sec: Add compatibles to s2mpg1x meter cells
      iio: ABI: add power, current, voltage and energy attributes
      iio: adc: add Samsung S2MPG10 power meter driver
      iio: adc: s2mpg10-meter: add external shunt channels
      iio: adc: s2mpg10-meter: apply DSM offset trim workaround
      iio: adc: s2mpg10-meter: add sampling frequency control
      iio: adc: s2mpg10-meter: add triggered buffer support
      iio: adc: s2mpg10-meter: add accumulated energy channels
      iio: adc: s2mpg10-meter: add suspend and resume support
      iio: adc: s2mpg10-meter: add chip info structure
      iio: adc: s2mpg10-meter: add S2MPG11 support
      arm64: dts: exynos: gs101-pixel-common: add power meters
      arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
      arm64: dts: exynos: gs101-oriole: add power meter and hwmon
      arm64: dts: exynos: gs101-raven: add power meter and hwmon

 Documentation/ABI/testing/sysfs-bus-iio            |   17 +
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  124 ++
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
 MAINTAINERS                                        |    3 +
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
 drivers/iio/adc/Kconfig                            |   13 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/s2mpg10-meter.c                    | 1940 ++++++++++++++++++++
 drivers/mfd/sec-common.c                           |    4 +-
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
 13 files changed, 2663 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261203-s2mpg1x-odpm-232022609a05

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

