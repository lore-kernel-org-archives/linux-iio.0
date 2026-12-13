Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198060;
	b=MuvP4LujUYprPbFRwSdj3DMzxEbzZULzvEC92U2s4CoJ3JDkVZL+geJKtdRmeFph/oFv
	 frbMeF8KB0QPJLiqjQW6aolljYVB8XuJYKpDqYO4IxFe0Om2BD6LIUNsl5YQdBfCv8NeK
	 3jVQan5XigCKqpAeJkorxSMZ97o3J/5EaTLvP49ekDHjfB7z87pDqaoJ7HZqSoYrwiU9q
	 QZGx1Zpnn4ShuumchG21TX91fsP2yNiiaxspsL24iOYPQZMjNzZCNiEeQwUiWhzvXN6x/
	 gtTSeWP0SZUZ0ECgDr/pkhEb6jWojgnS5ANFKXnaPaM12vANymPeHsnSHUkOxOmB1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
	b=t/BlzdqE0WI9/OME7AvbNb8/jeUZlUcuczepCAYeA3UEbiSU8OptHLAlnNAr6OwglYp4
	 mDWM6lJUbBCEZWmy0tcr4suwFUODk+rEyakGWY+z+F4S4eTCMO8DMf19xHVZ6sXAGkVjD
	 ODco9JxTmMKCEWcSczAQ2rXxodzv4gDEUnwbX/zwokC0RnMSAcRDjkg5E/Q7c0067wVRo
	 Ql4XTeAr7bImNeOgZY7prBibiuINOB+E3cTxxF/t+aIVZ+ird12hdz0wPfcfx6//03vm2
	 i3styNnVO037v/w/nBpx5FNQvMgIzgpc1gheUIzzRsz+rLSNO0T5OER5snSW5r3rdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhbAAcwl;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38724606A32C
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 21:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38724606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhbAAcwl
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3931913a12.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 13:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198057; x=1797802857; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
        b=LhbAAcwlXB0FRWIkJ3bXkpmME18CTCXMb8XphpSrogCyrvzi+XMhEuxTeCv8Xcxwgt
         MpmJBiVEQ1oo99BHun23Xgh/ktoguJ5SO+nDQxLCGrEUHvKOggptVPOnprq8RLHylRMz
         GYv7Kb9u/PccoCSp48+Ih3Nla2nKmqpkCU0h52/eba4UbLROtkmj92QUqdtQu35yZ5ZX
         LySpZR0uDTGCLaSbdKD+EmJYLKmBYsbapMxrQWgPsxsNSNMvT010QbOu/rUdD+ra6IeU
         DxTj8YBwGyMjqp7T9Ayp7ltsQLbBL+2wwRbjpUuYfYlte1qtunr7IxNvrC9v9mvRoin/
         aZLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198057; x=1797802857;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
        b=pf8H47zxVq4ah6NS4k5cGpSXIOlxOBWQ0IAPliUZUHt0Zs2f+V8z+Nmewh1iyhNN62
         ek83iJ+6MyIflMUnaA7U19u5r8oloZva7fUuIvlnRh9P+gsLphmZz/xdjW757tLxBu7N
         uPAinuztHjuAXYT3iLgjx1voUggiOnEZQYNtnWDevw5wRHI87d7YVJBukYvKdIcEYjuM
         uuocO+HU5XeiS5eqrUTEJFutQuZTQuN7FnIey7d5zOy46mr2HmaED2VJfVtKLr/khwUP
         14zKJmlXSwJMmi9iInqcn9n8hwkqSjso3ymN4uMy419MhU5kUU80tjjHEfOsQbiFlUH7
         dzrw==
X-Gm-Message-State: AB4q+uGX4I0wtrKPIKRlg43/t0uLvCNK9PIm+4mcNs3PhibNfh2I+2cU
	/g9+qdjhVqEqpDioCDiWmXkUa5+sxSY5eJ9Pmpkg7Okq27cINrfu3qmj
X-Gm-Gg: AZFdTZf2G+4PussAO1SFO/jzGQSFMk79KXbEjt1a3S9/8NkF7Rwfxfnr+ksW10XB7Gv
	Q6qJ/KNhwpMkrmtODrfQ6I7ApoiN4IwJkgoFiTLJaWHz/PO7aYVFf1X9gAVuRu5Ia8PPG++ZNG+
	zkyUE355xDmkOzkGT/basFV4ir+oRpJUR9mKErhQy7JZRDs6/IAt51UdLpjAXZRj37yL2Uanl1T
	mttbYH3lhERi0bJIFTZZ1B7qQByrJbfN/871GO52PrLkQDcgtgiG9IuJlCBHRITZd05YvtdvTqR
	gccfPpthcsMvR1PwzHfH2aU4knOXCiT9fI4et7y+RTV84Ka1alniPwD7qSkaaGIi84DDmzZSxyQ
	TmeDsFefgGrX56cxMb5B9RlbymaZVmf/rbxQfiLrTroa/yHFfRb2RBXE4+396rhQtkoFObA/jCg
	clWkLfZV56ngJQDE/zyTrEThEG8+edaGq3Yvdq6KfJ9p1K6ExYjIG2sF1zrVr/Wl1qvpCznuOVe
	gjYCR7J+4JHILKY8lpPZQB3dsDAvllJFNAnDEWFijPINo0POr+pD85/dektzazR9PjL2k4Mo/Ei
	DRBvMx9U2NIw11Met5EAZpTlfrrXjE+uIA==
X-Received: by 2002:a17:906:1014:10b0:c51:5589:31dd with SMTP id a640c23a62f3a-c55e9746305mr200552966b.22.1797198056291;
        Sun, 13 Dec 2026 13:40:56 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b794sm1386445a12.8.2026.12.13.13.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:54 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy
 XCover5)
Date: Mon, 14 Dec 2026 00:40:49 +0300
Message-Id: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OSw6DMAxEr4KyblASSICueo+KhQEDrvhUCaBWi
 Ls3wKJ496SZ51mZQ0vo2D1YmcWFHI2DB30LWNnC0CCnyjNTQhkpleLkGh0pAdwgygwqACME8/G
 3xZo+h+qZn+zm4oXltPf3RG3Hnk+tRbgoZSKTyF8oUx1lqeGST1BR187O73k0PVAXlmO/C1py0
 2i/x9gl3h+dEiX0f9cSc8EhK4pUJ1EpTHxx5Nu2/QBSqZZ68wAAAA==
X-Change-ID: 20261122-isg5320a-6ee19adaa600
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

This series adds an IIO driver and its DT binding for the Imagis
ISG5320A capacitive SAR/grip proximity sensor (I2C), as fitted on the
Samsung Galaxy XCover5 (SM-G525F, Exynos850).

Andy asked on v1 why this is a brand new driver: mainline has no driver
for this chip or its register map. The two Imagis drivers in the tree,
drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
devices, and the SAR drivers in drivers/iio/proximity are for chips
from other vendors (Semtech, Awinic, TYHX).

v4 reworks the driver along the v3 reviews from Jonathan Cameron and
Joshua Crofts and the v2 review from Andy Shevchenko, which v3 had not
addressed, and fixes the two Sashiko AI findings on v3:

- Reads much less like a vendor driver: the per-line vendor references,
  the init-table read-back check, the CHIPID read and the dev_info()
  noise are gone, constant write sequences use regmap_multi_reg_write(),
  and the 16-bit registers use get_unaligned_be16().
- The init table was checked against the values read back after a soft
  reset (one unit): 29 of the 150 entries repeat them. Two are dropped.
  The other 27 are next to a register that the table changes and stay,
  because the register layout is not documented.
- The binding now requires vdd-supply, so Krzysztof's Reviewed-by on
  v3 1/2 is dropped. The driver uses devm_regulator_get_enable()
  instead of the _optional variant and always applies the power-on
  delay.
- Power management is simpler: no disable_irq(), no wakeup support for
  now (DEFINE_RUNTIME_DEV_PM_OPS), devm_pm_runtime_set_active_enabled(),
  no shutdown(), and the chip is put back to sleep if probe fails after
  starting it.

Per-patch details are below each patch's "---" line.

v3: https://lore.kernel.org/r/20261117173333.1853986-1-tadilhusrev@gmail.com

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) as a module
on a v7.4-rc3 based tree (7.4.0-rc3-00023-gdcb8b91fb779+), this exact
code for probe/bind, runtime suspend/resume, raw reads and threshold
events: with the thresholds at 300 (rising) / 150 (falling), gripping
the lower-left of the back swung in_proximity0_raw from a ~4 baseline
to ~13000 and back, and iio_event_monitor reported the matching
proximity threshold rising-on-grip and falling-on-release events, the
chip's GPIO interrupt count tracking them one for one. The chip can
occasionally need a calibration retry at resume, which the driver
handles; it stayed calibrated through the grip run. The runtime-PM-only
behaviour across a system-sleep (s2idle) cycle was checked on the
device with grip events enabled: the chip is left as it is and keeps
its interrupt armed over suspend/resume, and runtime PM resyncs on
resume. Deep (mem/S3) suspend was not tested.

Build-tested on arm64 with W=1 (no warnings); dt_binding_check passes
for the binding. checkpatch.pl --strict reports one warning on each
patch, the reminder to check MAINTAINERS for the new file.

Based on v7.4-rc1.

Tool usage
----------
This series was developed during XCover5 mainline bring-up with the
help of an AI coding assistant (Claude Code, Anthropic), which drafted
the IIO driver from the Samsung vendor driver's register map, reworked
it for v4 along the reviews, and drafted these changelogs. I reviewed
every line and take full responsibility for the contribution. Review
comments are welcome and I will answer them myself.

---
Changes in v5:
- PM: runtime PM only. Replace DEFINE_RUNTIME_DEV_PM_OPS() (which also
  put the chip to sleep on system suspend) with a dev_pm_ops that has
  RUNTIME_PM_OPS() alone, so system sleep leaves the chip as it is, as
  the vendor does, and an enabled grip event can still wake the system.
- probe: reject a missing or zero IRQ (client->irq <= 0) before
  powering and calibrating the chip, so a device instantiated through
  the i2c_device_id table cannot pass irq 0 to
  devm_request_threaded_irq().
- read_irq_status(): read IRQSRC first so acknowledging the interrupt
  (releasing the INT line) is not gated on anything else, and drop the
  unrelated sample read; read_raw() reads the sample on demand.
- events_off(): on an IRQFUNC-disable error keep ev_enabled and the
  runtime PM reference so a retry is not short-circuited, and
  synchronize_irq() before dropping the reference so a handler latched
  just before the disable cannot run against an autosuspended chip.
- events_off_action() (unbind): always drop the runtime PM reference,
  even if the disable write fails, so it stays balanced.
- initialize()/read_sample(): use __be16 buffers with be16_to_cpu()
  instead of u8 buffers with get_unaligned_be16(); drop
  <linux/unaligned.h>.
- mode_normal(): scope the retry counter to the for loop.
- Add a MAINTAINERS entry for the driver and its binding.
- binding: collect Krzysztof Kozlowski's Reviewed-by (v4 1/2); the
  binding is otherwise unchanged from v4.
- Link to v4: https://patch.msgid.link/20261205-isg5320a-v4-0-a9bb8573c064@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: iio: proximity: add Imagis ISG5320A
      iio: proximity: add Imagis ISG5320A SAR sensor driver

 .../bindings/iio/proximity/imagis,isg5320a.yaml    |  54 ++
 MAINTAINERS                                        |   7 +
 drivers/iio/proximity/Kconfig                      |  11 +
 drivers/iio/proximity/Makefile                     |   1 +
 drivers/iio/proximity/isg5320a.c                   | 791 +++++++++++++++++++++
 5 files changed, 864 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261122-isg5320a-6ee19adaa600

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

