Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022313;
	b=31It4pq1fcQk4v/wXlMtONoYREOgZza1W/phPnPZ3+ATVjAtP6SZYvQUIr5fB9aAgzRI
	 xh9BiIEyNgmWYVz+vOAhs30Fhi+7abKmMtGm2d2D3KKzCioe6fBf5jScQTy8/pKZp1c3e
	 WCuH2ZuTMOt/My9/asSz005Sdnu9Y1QBEURs7M2fAEd655M4MAKJkWWT8y0xFRNOI9jYS
	 W7IAERBFMvLvCzAtZ2NrOsNN1blNAO6Zp8sUL/Iklk0wvAy3nTmDtqOn6k5nXGF9BENlr
	 PTM8Ag7LBc1jlhpDYBds6DawwmU3/IjFUhc9Ao0f0T1qPjD2EkGUJH6KqWX4iEXHgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sME1yOsw49nUbY5EjSqIyKIjyMbqvtcM9qC6tLWtQyQ=;
	b=SDFlJN+dD0MiFm1uVirX93bbUv6fKw+OyJP/bqRm4ORBXFggtiaZYRsY+L0S0Ji9lSjM
	 gVPb3jsxtbtubr5d98e7PnHwwTHU47yvVxMG8/ADlV0PtqOmnmPkle7Xtqs3eq8xOyBa3
	 LAYTe7KgB/gGVg0zOjDKifog6t2F9iYjsLHgif1AqQeozMqO2Ql+Wz15VbildBSO4+14W
	 9AaheqbiitN3mdkVVAptRlu12tmwMi0LoihbXaITMoHnNYHGs9KR1+tC4n5/jznxftzSA
	 /twAh1Jk/LQy28Lbd5JVjeEadsVryxBlyWmcp4FW2IbDFA9qv/25Y5Vrz6h9fXcoxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D92606A325;
	Fri, 11 Dec 2026 20:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 3A58B18343;
	Fri, 11 Dec 2026 21:51:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1797022302; bh=LBuhWHNklEgsZBnqXTL13+sASPMEUO565Dv+I1cgLjU=;
	h=From:Subject:Date:To:Cc;
	b=G6OD70GDrpJ7clA+Kht3FBcAfl5uHXd89n28M3ep+Na5Egev4t2Oyz/FubfyASd4u
	 hb5DYozNbb+9WueRvtYfzet9VagX34xQge4FfrF+4pJkfU172EFPlx9YKu8eXP7V3t
	 DJjXrehEjqpfYPGIUMKpTFqU1/Y4nBVsaK7sDwNY=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id c394385d;
	Fri, 11 Dec 2026 21:34:23 +0100 (CET)
From: =?utf-8?q?Petr_=C5=A0tetiar?= <ynezz@true.cz>
Subject: [PATCH v3 0/2] iio: pressure: add InvenSense ICP-20100 driver
Date: Fri, 11 Dec 2026 21:51:35 +0100
Message-Id: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MMQ7CMAwAwK9UnrGIE6kDX0EMcWpaD6RVHBBS1
 b9jEOMtt4NJUzG4DDs0eanpWh3pNEBZcp0FdXJDDHGkSAHtyQ/tqLpiF+taZ9SyxUAhoHCmUXJ
 KEzH4sDW56/u3X29uzibILdeyfE8/zv8DjuMD/7JIdosAAAA=
X-Change-ID: 20261210-submit-iio-testing-icp20100-eba16ea33d1b
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Petr_=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3471; i=ynezz@true.cz;
 h=from:subject:message-id; bh=LBuhWHNklEgsZBnqXTL13+sASPMEUO565Dv+I1cgLjU=;
 b=owJ4nAFtApL9kA0DAAoBWO4SDzDMAtMByyZiAGscYlo8ovlVISbi+l6vFNBN0FDEYThtwJNJj
 P234JsJz2d4fIkCMwQAAQoAHRYhBDwHo9tHpGGQibaN9ljuEg8wzALTBQJrHGJaAAoJEFjuEg8w
 zALT7OwP/3d7fPQeAhS7aDTxgNdwZVbuujpnoXTWhKYjkMGRF/Lay2KFlLSm7MK1RQ6w/umhorw
 O4tTehtI1P06o+lWzwswZAK2+ESzCfTep8PS8DUEIj87IApptsxeJXCnz0Faa6LdkFrrc6XxUoE
 +K3nTmPTVG1Ev3yEPtJR99EalY3uikhYcOc3wzS2Dg/RAkBi1qLPLpIOjpAVv69xH2T3KfqztR9
 WMU+Mm+AhJuBriu9OIY0XTxDgZO+JBbx07J5zW6pkw9mTugoXlzF66Y2eFYteDQygvSez0vtbld
 8sOFh8voHOOgCXQ5cLRn1VxwuwcjrZSTjcKL54MhPpNZIxGXHYUA7r5/Cx6ddCZY4PmkP7GAvr0
 2XIdAyI51img35yT3PhNTz00RLgex+PwEd0wUvKxNr8E5IXp/2KJv3jEhqDG0fhFfBZayFplqBv
 8Gu2/gijlt65f5+FAHPi4gzcmhqo6/yKA79fM9leXxRJKa5yWKhhMIuIzL1hdeMkGAJBDEXLnL+
 OA+YVNTj7FUh4ko2FziMmU4XHGXPxn2SNOUr/nGz5Ob+VOpx8OgRbD3EuvstZDXbiIGmAM4PQP0
 pkMOIytgSkOzc0HfpppOARXIlO2LtaVhJPdpou9FxqOSvO8xb6waHWaGe7NosHqy6MlvK86Mzrf
 4qwcLvJUBsdWKtF+kl0EwnQ==
X-Developer-Key: i=ynezz@true.cz; a=openpgp;
 fpr=78B6D91CC0955D007EC740AC1F2152094BA2692F

This series adds Device Tree bindings and an IIO driver for the TDK
InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.

The driver exposes direct single-shot pressure and temperature reads
(raw, scale, and offset) using forced Mode 4 conversions.

This is a separate driver rather than an extension of icp10100 because
the two devices differ substantially: ICP-10100 uses 16-bit commands
with CRC-8 over raw I2C and non-linear OTP compensation in software,
whereas ICP-20100 is an 8-bit register-mapped part with on-chip
compensation, linear 20-bit output, and a FIFO. A combined driver would
only share basic setup and registration while still needing separate
initialization, measurement, and conversion paths.

Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
Device Tree). The Rev A OTP boot path was exercised via out-of-tree
KUnit tests rather than Rev A silicon.

Signed-off-by: Petr Štetiar <petr.stetiar@prplfoundation.org>
---
Changes in v3:
- cover letter: explain why ICP-20100 is a separate driver rather than
  extending icp10100 (Andy Shevchenko).
- dt-bindings: reference /schemas/spi/spi-peripheral-props.yaml#, switch
  from additionalProperties: false to unevaluatedProperties: false,
  constrain spi-max-frequency to 12000000 Hz per DS-000416, allow
  spi-3wire and SPI mode 3 (mutually dependent spi-cpol/spi-cpha), and
  add an SPI example (Conor Dooley).
- Link to v2: https://lore.kernel.org/r/20261210082543.654036-1-ynezz@true.cz

Changes in v2:
- Resend with the intended hardware-tested revision (v1 was sent by
  mistake from an older snapshot of the branch).
- dt-bindings: document supported buses (I2C, I3C, SPI) and INT pin
  electrical properties (open-drain, active-low); drop Conor's v1
  Acked-by due to these description changes.
- iio: pressure: icp20100:
  - Drop unneeded <linux/mod_devicetable.h> include (Uwe Kleine-König).
  - Retry the wake-up write up to 5 times regardless of error code
    (addresses Sashiko AI review remark on -EIO wake-up NACK).
  - Defensively wait for MODE_SYNC_STATUS after switching to Mode 4
    standby before flushing the FIFO (per Sashiko AI review; likely not
    strictly required on the normal post-probe standby path, but cheap
    and guards error recovery while the 8 kHz clock domain syncs).
  - Mark FIFO data registers (0xfa..0xff) as precious, mask and clear
    interrupts at init, enter standby at init exit, log unexpected
    DEVICE_ID/VERSION, and wait 5 ms after enabling supplies.
- Link to v1: https://lore.kernel.org/r/20261209165318.3819642-1-ynezz@true.cz

---
Petr Štetiar (2):
      dt-bindings: iio: pressure: add InvenSense ICP-20100
      iio: pressure: add driver for InvenSense ICP-20100

 .../bindings/iio/pressure/invensense,icp20100.yaml |  84 ++++
 MAINTAINERS                                        |   7 +
 drivers/iio/pressure/Kconfig                       |  11 +
 drivers/iio/pressure/Makefile                      |   1 +
 drivers/iio/pressure/icp20100.c                    | 551 +++++++++++++++++++++
 5 files changed, 654 insertions(+)
---
base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
change-id: 20261210-submit-iio-testing-icp20100-eba16ea33d1b

Best regards,
-- 
Petr Štetiar <ynezz@true.cz>

