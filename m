Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798798479;
	b=EWviufzTjEslfCyCOuhaIUUHYEwUqGQrFfUakHvQs9G/xDtcjBRZi8ZQvauYgfnJUpQf
	 tGn6+0HTSI5UCur8THqNRj4InE7trMtf9BqeTr/E4ir3vU6dqWXsuPMNl+dsVdf5aaBEH
	 t9SiuMiYBeryyXqeYKms98BHxht9JOO3kS/EakfBxeGvOo/I+oTPKIpG4aVeaFtgptfJo
	 LjQGyYYnv+SyGvrMWxS3JLm5SSlpQtvF/1oLG5rc3Q6wj8ZV9qWRU4Ozid8bGTQE9qQ84
	 M/69JWVWOBH/lWEdRJIALM9C1/I5DUbpYkwsDghqIEBP+peRO0wClUIKUUHTXk+g68A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798479;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+xaCnI5T9NdtoN6zuCtVqE7Dui7DLjyIDbl3VOgKF28=;
	b=TNsBCbXZCQqTKHkNJ7Ox03w8PXPN8jVEW5Cdgq0RcS1Oq6hNbb3w3MmBghtB2elqMQuD
	 w8bYi2Wi5Da33hLTvMvzvM2B9cPJdLlJeahqjpevixLuVm7KOQ7wh7bKd9Z6SBOy4EEoB
	 QEgaP4PYNCAXNkyyiKHVgvEZ5KWs3zhTlA9QkAFZyo0fwiQOqFlGqR68nEkRPg2K7tptp
	 SmCjyox4zK8VPhhkXu4Fzt6bGBocbvD1l19pWN3X1wmjOGZ3GSWuwAVV+HIUy0gTy6PJA
	 t9BZEUVhY7SCNKZ2LTvAgIxncMFRb2M552NBDlrlTxY+4dO3z5gd9UmR3s2YUz02OyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="REX/CFHN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7BC606A31F;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REX/CFHN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798798478;
	b=M0+f2hUXoNPQm2AAG/s2tWhMs0+cUHiKL83t8HbbecR0Q0qc+4Ugw7LY5yvsgzZaspJy
	 atspkaA+46VtS/mDuxAu5kt6WZrHIKW5OkPAhdqXvj27kKHsHU1K5XBDIMp/sXSAi5Pix
	 etrizrUF+BJSebVoi8CqJjA6uP7Xm1YVWVmMhXHB8KuWXugFkMSvMdCXczrDGmHNFJvp+
	 J+tK0ap61K3oVkrRiylBXz43cKE7R2PuE6m2RSkFu+vhwqXZh3CKZuc3bOJcKu+GwEj4S
	 klYIIK/U8SH7NRzOIm+DgsfmufjrLyaea6a7Hy61J+w2KugtK7qeXNXHqz23rOrHkyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798798478;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+xaCnI5T9NdtoN6zuCtVqE7Dui7DLjyIDbl3VOgKF28=;
	b=WmNthqcw+zzTDvlmZcedu7BONRnKFnvLNHRPx1cJNgIyr+Eo5eGw36taEUG8nJ/It83c
	 zZpCJckwelT+FC29J//anmQrJ8wSoh4ki7Qnesr8hhqkauYjLIXU/StrE3gDIUTRD3Yc+
	 Q2uqTs9crcf6PY1iwoX5otSN5vv9LTyxl/NIWe1K7WGC7ZwTmRonjYWkvndRcIWuY20Tp
	 nRpPmCgdJhQO8DSlzgFhzPRN4UpJdLd7eFQpZ32bjKA7+kXXz42XElbnYlfqaFT0S/0YT
	 dkGYKRo3YXhz+tfyzSpUp8gDv99jnp6L4s61zcEv8DsyXwx3BV2AcL7FyO7xN58eHIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20CC51F000C4;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798478;
	bh=+xaCnI5T9NdtoN6zuCtVqE7Dui7DLjyIDbl3VOgKF28=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=REX/CFHNAgIvg/p4QszizpQGqcN0YOU5sSJepFTwk02gTtnnRJCZmFtv3LZNdoQ84
	 YCCEYSUktpD0BD54Q5N3iSfr8sfrgGRQacMv92wDY2z/cpnfYpWijzxzooMtO2J71j
	 B50zY5AADXOc1jhPhyYxf6XwrRRXNQd648j0a9DD4ylROi6qaUIWpgKbj5mO1WxEFf
	 jOdeTUjec3mIV7uXLRY0SqttBduxAnTfYgtuQJZilBc+tiDqtXq6O/197t580T5nb4
	 fq3S6BwftPcxcYCM2HNFCHZHjcQ5pNc6ipVOOFd5bdWFoYNReryV0h1NFLxTUoXWk0
	 hiPilNejreh2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D34B55056;
	Fri,  1 Jan 2027 10:14:37 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Subject: [PATCH 0/3] iio: adc: Add Canaan Kendryte K230 SAR ADC driver
Date: Fri, 01 Jan 2027 18:14:22 +0800
Message-Id: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9lAUtFhrzJ8KDXVMNDRggji3
 Qf7DvDdaFbdGiLdqHZ682NHJO0IeUv7auwLIiFIeImK8if0wmnJfCpPYygly6BlSOgI32rFr//
 2np/nB9ykjHhdAAAA
X-Change-ID: 20270101-k230-adc-v1-962ffc051f5a
To: Albert Wong <nanami@yosoro.hk>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798798472; l=2643;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=ckiH5wKL4VGxr5/sEqkp1PahWmfCMFZ45StfXl+US10=;
 b=xk0ak4oN0MjBHQvxtDQuGSodS9p0mF2we/XkxVBLSYlTLcxeeXwagl2oPHhW8MQFjDe34reGT
 efyFFkY4y+KCRBINbsk2PUpQR2AlGrkbtBrFX1+el6AezXgDU5y6SUU
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
Reply-To: nanami@yosoro.hk

This series adds the Device Tree binding, IIO driver, and SoC DT node
for the 6-channel 12-bit low-speed SAR ADC (LSADC) in the Canaan
Kendryte K230 SoC.

Mainline has no Canaan/Kendryte IIO ADC driver, and the K230 LSADC is a
Canaan in-house IP block with its own register layout and calibration
sequence, so it is added as a standalone driver. This v1 intentionally
supports single-shot direct mode only (raw and scale from avdd-supply);
continuous/DMA modes, threshold interrupts, and runtime PM are left for
follow-up work.

Two observed hardware behaviors differ from TRM V0.3.1:
- TRIM_REG.OSCAL_DONE (BIT(24)) was not observed to assert on tested
  hardware (consistent with vendor SDK and RT-Smart drivers), so probe
  waits the documented 2064-cycle calibration window (+ 100 us margin)
  via fsleep() before clearing OSCAL_EN.
- CFG_REG status flags (OUTEN, EOC, BUSY) are latched read-to-clear and
  not cleared by writes; the driver flushes stale flags with a dummy
  read before asserting SOC and polls OUTEN alone.

Tested on a 01Studio CanMV-K230 board (AVDD1P8_ADC wired to VDD_1V8)
using an out-of-tree board DTS; mainline k230-canmv.dts is left
untouched as that board was not available for testing. Verified probe
with clk-k230 (16 MHz adc / 100 MHz apb), reset-k230, and 1.8 V
avdd-supply, rmmod/insmod reload, 60 alternating reads across all
6 channels without errors, in_voltage_scale = 0.439453125 mV, and raw
readings at GND (0) and 3.3 V via a 1:2 board divider (3768..3774,
~1.65 V nominal at the chip pin).

All referenced clock and reset IDs in canaan,k230-clk.h and
canaan,k230-rst.h are already upstream, so there are no cross-tree
build dependencies. Checked on this base with checkpatch.pl --strict,
dt_binding_check, CHECK_DTBS on canaan/k230-canmv.dtb, and ARCH=riscv
W=1 C=1.

---
Albert Wong (3):
      dt-bindings: iio: adc: Add Canaan Kendryte K230 SAR ADC
      iio: adc: canaan-k230: Add Canaan Kendryte K230 SAR ADC driver
      riscv: dts: canaan: k230: Add SAR ADC node

 .../bindings/iio/adc/canaan,k230-adc.yaml          |  84 ++++++
 MAINTAINERS                                        |   7 +
 arch/riscv/boot/dts/canaan/k230.dtsi               |  14 +
 drivers/iio/adc/Kconfig                            |  13 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/canaan-k230-adc.c                  | 311 +++++++++++++++++++++
 6 files changed, 430 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-k230-adc-v1-962ffc051f5a

Best regards,
-- 
Albert Wong <nanami@yosoro.hk>


