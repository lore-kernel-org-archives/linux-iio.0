Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962323;
	b=P6AcpzEsg/WwapKsdWg8BeTMN0CX56NDQmwA4iDELzTPjP63BpJOE1zWBa69HnAOF1so
	 CbHowurpBdASNbYvIv2zCfMBT//SudgrubEDF7sC3Fadm3a0V025VCr1Zu9G964Gvnzjp
	 Ojr6uRwGNh4+LOeNtx6KPXF7ieYOvxMEF5XxaNziJml9rE83Uuz1nD3P446ZvW8mTdtfk
	 VrvNnGeewpaUTlqJTotdpwSNrQPw2/S9Jhb2ko0UUzeCvL6RextokpN+2PaydQYptBzLK
	 ukfM6rk0vnStVN7QCQkBaBq+hg0wzAEfi/8wXCFWx4GQyW1aDfrFi+6k7RpukE2mQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962323;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=WIqOoYXptf+ZuXmzFpV5h4HuXY0pv3IsMeTeTV2xut8=;
	b=5Yhs7z38Hv3dqWi6bQjNHbF8G1hjIrYz0S/jvKUzO6bnOuc7yTx5oxrFrkj31WvDCkrM
	 rkkHWrzuUSMXWmU1rXfoKXw6EqxpCwEq5VEMo0+soEC5VsNjmYxcgUF5fi3xFDwgMjb1H
	 0M2PIKYnS8KARbbCvAZX6wZ3bmQ5JmklwCAwVpLxNrih9IzhUgfIH0k1hS62unCyka71X
	 j/SObUvokciMfHdeElUxmJft9c8sfArz3n1Nr0VIK4qrl9Q3G0ewaWpne5lXSu48xHfIA
	 SK4cfOK1PaO0FDSpYTCGHAl5oQ7F2itPe4GoKQVr3r4K2/T01cWUtV/ooQfkIdSaxLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wQhfWTmL;
	arc=none smtp.remote-ip=95.215.58.212
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B317A606A32F
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 04:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B317A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wQhfWTmL
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aKiyhbkgyh1GJw0jmGL+msPZafQdaGtBpw5nXChIysA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796962320; v=1; x=1797567120;
 b=wQhfWTmLbrYHys1mM4x/NBcbJE6IFgAVrBcjKpJ7yhO9o7jFJWoAP9hxGOts/po0cVhwnDsD
 I/fCFtFaVaR7vA065qGX34GLiwuRjTXQVQhCKFammigh4CtlA49Fpuo/zZ5TZaBgR/ZSwNkPBW4
 4zn9i3YRitFARF5Kt/670fho=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7dc4da12370700b1;
	Fri, 11 Dec 2026 04:12:00 +0000
X-Mizu-Trace-ID: 7dc4da12370700b1
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 04:11:55 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v3 0/2] iio: chemical: Add driver and bindings for acd10
Message-ID: <cover.1796958811.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

This patch series adds support for Aosong ASAIR acd10 CO2 (Carbon
dioxide) sensor driver in IIO subsystem. 

Patch 1: Adds bindings for this hardware
Patch 2: Adds driver code for acd10 under drivers/iio/chemical

Why new driver under iio/chemical ?
I have checked existing chemical drivers from iio/chemical.
Many of the drivers are for other vendors and are I2C based with
different register layout. They do not match with serial interface of
acd10 co2 sensor. ags02ma is the same vendor, but it is an I2C based 
with a different protocol. There are few drivers with serial
interface - scd30, pms7003, sps30, and mhz19b. however their framing,
command positions, padding, checksum calculation, supported commands, reply etc,
all differ from acd10. Given the above differences from existing drivers,
it is my judgement to add a new driver for it.

Quick overview of acd10: 
- This is CO2 sensor based on NDIR technology.
- Can measure CO2 concentration up to 5000ppm
- Supports serial interface over UART with 1200 baud rate. 

Datasheet: https://www.es.co.th/Schemetic/PDF/ACD10.PDF

Protocol: 
acd10 defines 4 types of UART frames - read co2, get software version,
get instrument number and set single point calibration.
Frame format: fixed header, length of data, command code, Actual data,
checksum. Response from the sensor follows same format. 
Total length of each tx and rx frame for 4 commands is fixed and defined in
the datasheet. Driver uses this information to write and read from
sensor for each command over serdev interface.

Testing: 
Driver is tested on Texas Instruments am62x sk board with sensor
connected on UART5 on 40pin IO expander. Additional 3.3 to 5v
bidirectional logic translator is used to interface with 3.3v IOs of
am62x. Values are read using iio sysfs interface. Also I have blown into
the sensor to observe sensor output increase due to CO2 in my exhale.
Waveforms for read co2, get sw rev and get ins num commands are
validated on logic analyzer. 

Slight deviation from datasheet: 
For command get software version, datasheet mentions frame length of 16
bytes including D11 reserved, however it is observed that sensor sends
15 bytes with length field 0xb (11 bytes of data), but actual data is 10
bytes. Hence, this is handled in the driver.

Scope of this series:
Driver supports reading co2, getting sw version and instrument number(serialnumber).
As sensor serial protocol is fairly simple, I have intentionally kept receiver
implementation simple. Single point calibration and preheat implementation is left for
future contributions and are maked as TODO items in the driver file.

Changes in v3:
- Removed <linux/mod_devicetable.h> as it is supposed to come from serdev
- Coding standard/style changes: remove extra commas
- Removed sw_rev[] member from driver state structure due to it's
  limited usage.
- Directly printed sw rev from drv_state buffer and printed it as %.10s
- Made vcc-supply as required property in device tree bindings, updated
  example accordingly. 
- Split MAINTAINERS file entry between dt-bindings patch and driver
  patch.
- Reviewed AI tool Sashiko reports.
- Link to v2:
  https://lore.kernel.org/linux-iio/cover.1796211342.git.akhilesh.patil@linux.dev/ 

Changes in v2:
- Fixed possibility of buffer overflow in acd10_receive_buf() by doing bound checks.
- Added regulator support in driver.
- Added missing MODULE_DEVICE_TABLE() for loadable kernel modules.
- Dropped device.h from include files.
- Initialized all enum acd10_cmds members explicitly.
- Used __must_hold markings for acd10_serdev_transfer() mutex usage.
- Protected functions acd10_get_sw_rev() and acd10_get_instrument_num() with mutex lock.
- Defined and used ACD10_FRAME_START_IDX and ACD10_FRAME_FIXED_CODE_IDX wherever applicable.
- Removed obvious comments from acd10_serdev_transfer().
- Used dev_dbg() instead of dev_info() wherever applicable to avoid more bloated kernel logs.
- Mapped instrument number to standard IIO ABI serialnumber and added sysfs attribute code to export it.
- Used guard() instead of scoped_guard() inside acd10_read_raw()
- Arranged _probe function's local variables as per reverse xmas tree convention.
- Used sizeof(*drv_state) instead of sizeof(struct acd10_state) inside _probe function.
- Used dev_err_probe() to handle err during probe wherever applicable.
- Clean up of devm_iio_device_register() call from _probe function.
- Added section "Why new driver" in cover letter of the patch series.
- Link to v1: https://lore.kernel.org/linux-iio/cover.1795326744.git.akhilesh.patil@linux.dev/

Akhilesh Patil (2):
  dt-bindings: iio: chemical: Add aosong acd10
  iio: chemical: acd10: Add driver for ACD10 CO2 sensor

 .../bindings/iio/chemical/aosong,acd10.yaml   |  36 ++
 MAINTAINERS                                   |   7 +
 drivers/iio/chemical/Kconfig                  |  10 +
 drivers/iio/chemical/Makefile                 |   3 +
 drivers/iio/chemical/acd10.c                  | 384 ++++++++++++++++++
 5 files changed, 440 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
 create mode 100644 drivers/iio/chemical/acd10.c

-- 
2.47.3

