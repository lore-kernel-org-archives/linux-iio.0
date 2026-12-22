Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948365;
	b=mlSUE57N3e2mSYqPV4M2hVxePDSfPOc+rIzoXJXysgCU6oPvaFqZd+KbPRCW4TSskv0K
	 sUmQ75UjHRyHg8oJ8YOmlpT4Uy4Hu8az5k5opkwRGPogPSi35Wfev6nwf16yvnu5rffSJ
	 3ami2zM9uJI0sic0g0CGpBc0MrKUsMbuFbaJns4IgfDs0/hDLxdFREOADHJrNQ2tp12jU
	 28jSHXj+3M1GyY/HG9TC5oVNQ0YLxAFxCJEzTYGoBMTfqqzXf8kVbdjHFwuF7/ZmX6P64
	 NcyVsXsAWRYUrN9lxo0ZnmNZ9M4Iffplztd2Ah34BfLdTua8tDFg/N5H6+yBKBHfqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948365;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=+SA5V0GMRlC1Vjh5lw5+xdBiaQhFx0y1dAe25tCIXXM=;
	b=RqYpqbGwFgTngccTK4sqagU6oLgpnSrd3vTsPEq0H50HuWDkR97M5znJOwpz+qvr/zbQ
	 rHqSmpsLbbqMr093wVGynzliyeGIebHwBu73qVMLLuViFKOqw+R/XyGTAXr49zSvuBTR/
	 +tqfobN3l8Dp8z/jXlBFx1R4NhidGTuPRxzMWxrYS/nx/5E77dfi7vr/x22KWJzbmFXqM
	 lAiT7kCJORgaz381wEUo3dsPsE+fG2EivbHltgfmPZWvwE2AO5WW3D7949itsvYAjQQ+N
	 FQbtDSPgAqAh4YiGpL0cVx5Hh+bB6DF4iCQ0/3J+s84u6CewKuPoANBueOgnQ+E2D0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=gZ4H3+vg;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=T+Lh+M8O;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2838606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 14:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2838606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=gZ4H3+vg;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=T+Lh+M8O
DKIM-Signature: a=rsa-sha256; b=gZ4H3+vgHN+GI7RJ5CC7mKt5XU6w+RdzSf+8+XNHk3V/WO73JYkFTqujGnhpn/9qwyJ7WXFqs9s74TpmP5V7Zv350B4vY2TAC/gP/gkpE4GVVz1xxpEA4yhiPEriM6Vd2lZhqVzHkWpIUI2cEKtr8t+i8NXmzwNWltuDHFeY6gm/WbbYDYFsOsBsAvMUDbm7XmAETJNZNsxncWXh6Q5JxdEQ28IqNMRXoaASXpt4i4nSkyTsIPmvSyUTMIldDWlNHqrwRW9lACLhXwn7c/DZPx4VqlNTZ6Il62G7tZEdkEYa9DiZJ5OqwjI+wHKK/Ik1pldS+sFW7MvxlWlo1WZe/w==; s=purelymail3; d=jakkapong.dev; v=1; bh=vGEMY/rBvXoHwRfNdV8objInPuK7pYq1taHAqFPM1JU=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=T+Lh+M8OHuc1EF4yZjMPuV8x6fDv7vsrJo1oLfwsMaHddieorQ1MV624+chM2CDifuWM5hFluRfedOIo42a3+8qY9DChrFckOA0i2aldC+hCvKbhnPA84tT3wQKr1P+e3/Y5Ho7dLmUDwwe7hugFxk32s6CVj6lzLOtuuGZFt2KpX1QX2mRZ/KaowtEX8T6kd0HGgZhqxEixF3HiZ0hw3bX396tMcqFBCHLarRW5juiSMUYKXlAE5p93yNKmvAtGqyRW2SbLu27Gdy6Cdzt/FTBfII03tBedICSINDuQxXVny0C0zE+S1KLsZC0oVxg0jWn8hbs0jBxNbMiVIMRkuA==; s=purelymail3; d=purelymail.com; v=1; bh=vGEMY/rBvXoHwRfNdV8objInPuK7pYq1taHAqFPM1JU=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1372837456;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 14:05:39 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 0/2] iio: magnetometer: Add Bosch BMM350 driver
Date: Tue, 22 Dec 2026 21:04:44 +0700
Message-ID: <cover.1797947225.git.me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add a driver for the Bosch BMM350 three-axis magnetometer, on I2C. There is
no BMM350 driver in mainline. The chip has its own register map and OTP-bas=
ed
compensation, so it is a new driver and does not extend bmc150_magn. I2C
reads return two dummy bytes before the data, so the registers are accessed
through regmap with a small custom bus, as the bmi323 driver does.

The compensation follows the fixed-point flow of the Bosch SensorAPI v1.10.=
0.
The OTP layout and the arithmetic are not in the datasheet. Because of that
the driver file is licensed GPL-2.0-only OR BSD-3-Clause, and keeps the Bos=
ch
copyright and attribution.

This is a first version, kept small on purpose:
- direct mode only; the interrupt pin is not used, so there is no data-read=
y
  interrupt, triggered buffer or event support. The binding already describ=
es
  the pin
- without data-ready a read cannot tell whether the chip has converted a ne=
w
  sample; it returns the most recent result
- output data rate and averaging are fixed at probe (100 Hz, two samples) a=
nd
  are read-only
- no SPI, no temperature channel

Tested on:
- Hardware: a BMM350 breakout (DFRobot Gravity SEN0619) on a Raspberry Pi 4
  Model B, I2C address 0x14, kernel 5.10.103-v7l+ (armv7). The driver was
  built out of tree with W=3D1 for that kernel, with compatibility shims in=
 a
  test copy only. Probe, remove and re-probe worked, and in_magn_{x,y,z}_ra=
w,
  in_magn_scale (0.000010), in_magn_sampling_frequency (100) and
  in_magn_oversampling_ratio (2) read back as expected. The client had no
  devicetree node, so vdd and vddio came from dummy regulators.
- Accuracy: the Bosch SensorAPI fixed-point reference was run on the same
  chip. By putting the chip in suspend, it stops the conversions and keeps
  the last sample in the data registers, so the driver then read the same
  raw sample. The driver gives the same X, Y and Z in nT as the reference,
  and the same for two further captured raw samples using the chip's own
  OTP words.
- Builds and checks: arm64 build of the driver with W=3D1 without warnings
- Suspend and resume: the Pi's 5.10 kernel has no system suspend, so the
  driver's own suspend and resume callbacks were called from sysfs in a
  test build. The chip left normal mode with its reads frozen and came back
  in normal mode with its configuration kept, over 10 cycles, with no
  errors in dmesg.
- Not tested: a real system suspend, running on a current kernel (it was
  only compiled for arm64), temperature drift, and a devicetree-described
  board with real supplies. Only I2C address 0x14 was tested, because the
  breakout ties ADSEL low; the binding also lists 0x15 from the datasheet.

Jakkapong Saksrisuwan (2):
  dt-bindings: iio: magnetometer: Add Bosch BMM350
  iio: magnetometer: Add Bosch BMM350 driver

 .../iio/magnetometer/bosch,bmm350.yaml        |  60 ++
 MAINTAINERS                                   |   7 +
 drivers/iio/magnetometer/Kconfig              |  11 +
 drivers/iio/magnetometer/Makefile             |   1 +
 drivers/iio/magnetometer/bmm350.c             | 899 ++++++++++++++++++
 5 files changed, 978 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/bosc=
h,bmm350.yaml
 create mode 100644 drivers/iio/magnetometer/bmm350.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
--=20
2.47.3

