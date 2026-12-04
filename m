Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390306;
	b=iFKSwxR5ndIddoV873KDIN9Y0O2nBmYxnqhLI8HS/8WN3xKb+dzDVnYHiCuig1zqg2jm
	 ascVmntCxTDFpnWoKonfOmtqVxA2nBdUpWgB6HZ+o2TAs8xx4X8elYJtar6v13YzyAD/H
	 vkY0rOYfvlQ74jN1fvzeZQPCKYywzJUpeE0EXh97Bc5xQDBlfT+kD9ndTRH+dB7Ykz+s5
	 zDiTpGNsp/ssI8zhgNbUwHSFlreCqOvdElIDqgrmt747/d4dmL7daTzGC5gVBa3zBs7WV
	 rmun0SsagkZEk2pMx4O5cGCr3NIOG0FkL+LBW/8+lsSdv6YZamUoDzgJmUI/tZEfL+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
	b=SXTqseysT7qH8II0ORVILPOXCpmEpqdB1/rRxVkNIxuRoCLIiim8uIVdEVRInQrvN+1k
	 NUFoeRJ5E79wpNyDWYnVGQN3B+qFX39gq/tFUjZtwcfy8KB+F43s/PssKyuBnBiR+IOiB
	 u/crUSDJvS2PtGgU6D5kX8XaRXvPJKaXdiC3GzUePNZ13N1Cp22/aTmPFHYHsmAsvcF6b
	 7NwSLlOvgmrZC4dYfgTgC0HCdVmP+kHGrpBpz0zG1CVh1hZOpEdhx+Replf7xZ60eU1f/
	 Ku2Kr9zPnqfIhkgNpy3ViS6/TGCcWBX9Bu+Jg2x1MaoJN7jqhCqVbCyV62ieEICIaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H8cyA/oT";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4710E606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 13:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4710E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8cyA/oT
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so1491872eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 05:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390305; x=1796995105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
        b=H8cyA/oTRvWnA5Dvvo3slNbHvdHCkxUS4u/bvMoQNw9GDJHAi9HcTLh3fn+v27OuC4
         W/+HAY2qCbkmG0nMAI7gpdewOcdElLzg6fW1beyUOpxurADSP9Vz4IPvC5+1/MfJcJrS
         bLQTdpun2FwTcO0FzAsg3Z4xQL7ikFAaDazvRAnD8BDtAwFVB7F+5/G0CfFXDLIsNqn7
         ocSA2VYetB0c2FX/i3K6vpZC4hyLpIBbupdmCQ8zdFwp4IcaBUN5BMMcJmqjU3RjMT54
         V8wnkiX1EB93qdjQiStihO8Ul2csIKixtNWQAFqTHQ/+599ky4250g0AJ6RTN1hPLciz
         sxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390305; x=1796995105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
        b=bL/ALlu/EnbtMQd1iTRFArTOtbWo7gTFb0oJ81r6C2cb4Ef0HI3/uDflT7ypHc1zzf
         2aRkFcjo+f7jTtK3aAQvxjMiwscSZyaEkrlDlVONjL78VDVnJbAseC9bxfhwLgWr/8Sk
         LM4j/cuF6NaOSs37x1yNvejF48rlXrGg6PQHXPdApKEAIl7zXn93jVaOfwtsfvnFUgRa
         JHWRouJJGqExNxeaIoWbSwc8XVQd7OSCjcxetgZHfyiVux4oYO7d20hLjcRgFRdPyQFv
         I0IzDFLDYx4JZw7AEVjnqulbsIrK7FqlLIPjS0Snz4pUT3bz/W8IlmfQitg1MJgVwIKt
         cWCw==
X-Forwarded-Encrypted: i=1; AL+hErEmyCRpVjLi1NB4NPKU95GGh2DCgvS48Fs8RiwwyRYMsT2Xn9H2SkIpbeBPFwAbF19U+6/DG8wR3wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLU5PMgKtABJa+BBWBo3iCwAzShh6EulU/w8BPCbb57YBkgvUW
	uga4jdQYL0rwMMLnZb47YGMCVPOxwuIlGjKpxBn0UFLoXwE0b0lm/MU=
X-Gm-Gg: AZFdTZfL/yzpGngszsvg3zGoQ/4NKqqmdKO7+pWnlXHyxlJpTtyLypMYYXpvWcMbyXc
	pANpeg7o72uHlxV4xDAB0PDesz7mwaJnNwRW2pGUe9msol0dXI1g6WS14DrP8Cw4ndmTNHMdsAD
	DOSgQxO5BroAbgr0vDo7xnRw5HoIc5BtXfqwFihlPTDKdfVv2+KnQyRJ7zEh55PHau6l9QRq1+r
	BUiusiccxtM4ZJC9cp9wJsMxTXIQvyIrgNggu4hyKUgg8Ge3wGw1SCSPLYzJmlrPzrSJI3DXjse
	iUWrkPYCwZuVRAy+h16I75rO1oGZL5e6quJPMWayPgXuqg0apGheJzSqbWyIIbc6XfD0lKPm004
	NCSl+6dUYdwtPe96xPun+k+TDulWOjrZWVz5bWTZqL3lmlIflC7+NP4rn+Hr/sS59yg6PgzRI4o
	+5CcqQPlKueArQVL7sGDmUSXRHUcBGJqLtpU9rA6Bq+8qjG38neelRLCozpJu8f3ceB1sAyyJ1b
	k6raZrgo4iyZEKlTMgX75IDp6O6TyCkdSWF3/F2X3flMBp2801CCthx/jiLWTDXIHpTUYs6bbOg
	kAZWuSFcZaVUw0b8TuQjjCEZOG6JxGtWgno0fQHetVJMdjYhkekPjwYyC2VYXQ==
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr2046130eec.38.1796390305127;
        Fri, 04 Dec 2026 05:18:25 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:18:24 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 00/14] Add macsmc support for Intel Macs, replacing applesmc
Date: Fri,  4 Dec 2026 08:12:40 -0500
Message-ID: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

applesmc is very old, and all of its code is lumped into one
driver. Fan control, sensors, the light sensor, the motion
sensor and the keyboard backlight in a single file
with its own way of talking to the SMC. It is hard to extend
and to support new machines.

This series adds Intel Mac support to the macsmc drivers that
were written for Apple Silicon (the Asahi implementation).
The SMC works the same way on both platforms, so we share a
lot of code with Asahi. Only the way of talking to the SMC
differs.

To make that work, patch 1 splits the macsmc driver into a
common core and a backend. The existing RTKit code moves into
its own backend. Patch 2 adds an ACPI backend for Intel Macs
with I/O port, MMIO and interrupt support. After that, each
function gets its own small driver using the standard kernel
interfaces (hwmon, IIO, LEDs, power supply, RTC, watchdog),
instead of one large driver doing everything.

On Intel Macs these drivers replace applesmc (hwmon, light
sensor, motion sensor and keyboard backlight) and acpi-sbs
(battery and adapter). They are mutually exclusive with the
drivers they replace, so only one is used at a time.

The series is organised as follows:

  1      Split macsmc into a core and backends
  2      ACPI backend for Intel Macs
  3-6    New drivers: watchdog, IIO light and accelerometer,
         keyboard backlight LED
  7-9    RTC support for T2 Macs, a T2 detection flag, and
         disabling the broken ACPI RTCs
  10-11  Power supply support, replacing acpi-sbs
  12-13  hwmon support for Intel Macs
  14     ioctl for userspace access to SMC keys


Tested-on: MacBookPro16,1 , iMac20,1 , MacBookAir4,2 , MacBookPro12,1 ,
MacBookPro15,1, MacBookPro9,2, MacBookAir5,2.

Atharva Tiwari (14):
  treewide: Add backend for macsmc
  platform/x86: add backend for macsmc in intel macs
  watchdog: add driver for apple smc
  iio/light: add new driver for macsmc
  iio/accel: add driver for apple SMS
  leds: add support for macsmc kbl
  rtc: add support for x86 macs in macsmc-rtc
  treewide: Add a flag to detect the Apple T2 chip
  treewide: disable other rtc's in t2 macs
  power/supply: add support for x86 macs in macsmc-power
  acpi: disable battery and adapter for x86 apple machines
  hwmon/macsmc: add more types
  hwmon: add support for x86 macs in macsmc-hwmon
  mfd/macsmc: add ioctl to access smc keys

 MAINTAINERS                                   |    2 +-
 arch/x86/kernel/quirks.c                      |   37 +
 arch/x86/kernel/rtc.c                         |    5 +
 drivers/acpi/acpi_tad.c                       |    5 +
 drivers/acpi/sbs.c                            |    5 +-
 drivers/acpi/x86/utils.c                      |    5 +
 drivers/gpio/Kconfig                          |    2 +-
 drivers/gpio/gpio-macsmc.c                    |   13 +-
 drivers/hwmon/Kconfig                         |    7 +-
 drivers/hwmon/macsmc-hwmon.c                  | 1152 ++++++++++++++++-
 drivers/iio/accel/Kconfig                     |   10 +
 drivers/iio/accel/Makefile                    |    1 +
 drivers/iio/accel/macsmc-accel.c              |  260 ++++
 drivers/iio/light/Kconfig                     |   11 +
 drivers/iio/light/Makefile                    |    1 +
 drivers/iio/light/macsmc-light.c              |  209 +++
 drivers/leds/Kconfig                          |   11 +
 drivers/leds/Makefile                         |    1 +
 drivers/leds/leds-macsmc.c                    |   91 ++
 drivers/mfd/Kconfig                           |   15 +-
 drivers/mfd/Makefile                          |    2 +-
 drivers/mfd/macsmc-core.c                     |  347 +++++
 drivers/platform/x86/Kconfig                  |   10 +
 drivers/platform/x86/Makefile                 |    1 +
 drivers/platform/x86/macsmc-acpi.c            |  695 ++++++++++
 drivers/power/reset/Kconfig                   |    2 +-
 drivers/power/supply/Kconfig                  |    2 +-
 drivers/power/supply/macsmc-power.c           |  803 +++++++++---
 drivers/rtc/Kconfig                           |    2 +-
 drivers/rtc/rtc-cmos.c                        |    5 +
 drivers/rtc/rtc-macsmc.c                      |  132 +-
 drivers/soc/apple/Kconfig                     |   14 +
 drivers/soc/apple/Makefile                    |    2 +
 .../macsmc.c => soc/apple/macsmc-rtkit.c}     |  185 ++-
 drivers/watchdog/Kconfig                      |   11 +
 drivers/watchdog/Makefile                     |    1 +
 drivers/watchdog/macsmc_wdt.c                 |  158 +++
 include/linux/mfd/macsmc.h                    |  153 +--
 include/linux/platform_data/x86/apple.h       |    5 +
 include/uapi/linux/macsmc.h                   |  119 ++
 .../platform_certs/keyring_handler.h          |    8 -
 security/integrity/platform_certs/load_uefi.c |   38 +-
 42 files changed, 4090 insertions(+), 448 deletions(-)
 create mode 100644 drivers/iio/accel/macsmc-accel.c
 create mode 100644 drivers/iio/light/macsmc-light.c
 create mode 100644 drivers/leds/leds-macsmc.c
 create mode 100644 drivers/mfd/macsmc-core.c
 create mode 100644 drivers/platform/x86/macsmc-acpi.c
 rename drivers/{mfd/macsmc.c => soc/apple/macsmc-rtkit.c} (70%)
 create mode 100644 drivers/watchdog/macsmc_wdt.c
 create mode 100644 include/uapi/linux/macsmc.h

-- 
2.55.0

