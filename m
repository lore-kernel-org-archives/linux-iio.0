Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891157;
	b=mlEBeM3F9zuuZQ7O4UVPKHi7ssWkzqP4TVpRUV3O/ifwZ6NrHVKqk3Cv0PO8tFFTlxei
	 zEWRfMpSLF98LRYAzzL+CD07xsYF4qbWubO3RIPg+6dGiVjHnXE8Cp2JUPhzM+oeerdeG
	 +TatcUsllfyKOUXDbBV71qsRRjYgZxdunvzU9fQm/2Z6wYrN4pjLBhbF35uKW0z7ral75
	 KJOfg4d+cAOmo5sa2o6YW2wYyM3sUddhqb88xVUb3UidtkFfuqw98lPu0DDXbHPpqVAv3
	 EphjWJbjNJm355h8dgvLy8hCkqAwij46sY4Jra+8Ig9MfDkzrrLavIWdhtDZ+YsmZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HERaSlfDUGuQgw4M9BpU/afqpQjvNXe+R1dSpyStFZg=;
	b=wGJpOGUpKyMKdLP4XEg3KMURfszzO6SqefG5PCW63eihcMaNeL6svP0qPfnuz/SHgcyO
	 cM1w4epJH9EVIUJiUDHDt/yItZ14P59Vn+7iOnXy5qcTEEvXJ6RNtZ2yIKAcgXIkEaMxG
	 B/t7wJpL0gGYmU+6KIdAZ3xNRS+vAP6XzeLZHgLINfOtrZ3sv8kpLchsm8kdaHJrpUGdX
	 nFwvTsM2fU29liVjmJIXhiyAy4SUanSmbwWo9mg0JP54duWoO9AA6VrQ57GUQx4Y6c6wY
	 xiCq89s2zrvEaV5BMiv3aXMz5IZQJrEZLBTywgIC4hgNz7QPrkcKGvqenj6Kx6EqTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA422606A329;
	Thu, 10 Dec 2026 08:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA422606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 6E54E18F00;
	Thu, 10 Dec 2026 09:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796891151; bh=gDH30CDpi2bzH7hWJDSTJELZP1kjHSDQOlETtnnUl8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lMG3BEFs7WoHY3Ch+v4Z8vCJlhXH1NNWZT3jDcoQ+GcVBsR9rMh2ViK6n6q8ulK87
	 h4vxNiXTf7VdkhnTWTMTMFKEglAfcQt5rNNOQ67+MbeV6m64/VQ7V7ZiweQ2C8/6br
	 1I5uiOlE48cuHMaT3VU/iwgEzoR6cXoU5DTMXtL0=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id 0be52d6a;
	Thu, 10 Dec 2026 09:08:33 +0100 (CET)
From: =?UTF-8?q?Petr=20=C5=A0tetiar?= <ynezz@true.cz>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Petr=20=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: [PATCH v2 0/2] iio: pressure: add InvenSense ICP-20100 driver
Date: Thu, 10 Dec 2026 09:25:41 +0100
Message-ID: <20261210082543.654036-1-ynezz@true.cz>
In-Reply-To: <20261209165318.3819642-1-ynezz@true.cz>
References: <20261209165318.3819642-1-ynezz@true.cz>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Petr Štetiar <petr.stetiar@prplfoundation.org>

This series adds Device Tree bindings and an IIO driver for the TDK
InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.

The driver exposes direct single-shot pressure and temperature reads
(raw, scale, and offset) using forced Mode 4 conversions.

Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
Device Tree). The Rev A OTP boot path was exercised via out-of-tree
KUnit tests rather than Rev A silicon.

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

Petr Štetiar (2):
  dt-bindings: iio: pressure: add InvenSense ICP-20100
  iio: pressure: add driver for InvenSense ICP-20100

 .../iio/pressure/invensense,icp20100.yaml     |  55 ++
 MAINTAINERS                                   |   7 +
 drivers/iio/pressure/Kconfig                  |  11 +
 drivers/iio/pressure/Makefile                 |   1 +
 drivers/iio/pressure/icp20100.c               | 551 ++++++++++++++++++
 5 files changed, 625 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
 create mode 100644 drivers/iio/pressure/icp20100.c


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
