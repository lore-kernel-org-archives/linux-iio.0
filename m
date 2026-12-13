Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133199;
	b=eRm9k31Np6+CNDht0l/N4fI21AA0bT1YsptEb+fBRMBEkk2JxQAdK4rIkxZ8ZEGoOYk1
	 zbw66iQjmqFENNCwbb11mbA8J8K3NwSrptEyK7umTspDOhXUeJQdYLaz5gmf4XF20BAXc
	 SVzZ2YB8SLQxIXSlwvE1+oiiNZzfWJyau0GoWRb7lWohxESM8lchtKyPj98Xtgr7xqV2I
	 CXgcDOcD101nP5mbKhUBWBGdM7MqxnlJIIovy9h/vuLw6LSIO03m4N9BKj9nwiwQdT5EP
	 05xla75LXNO/pfFoYEegyoPMmBzf4Zn3jF7GnXLTXLk+UmI19N/QfpDg/lJQB8tLDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133199;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tQDpLbWtheAh6D+72dSWIoFmq6qRNwq5bfWkOzlKd8A=;
	b=MVaIb/fqG3+kffQt8/p7Zqrvqe3zgTUMX2i6h6C97BP7J3fgPeQRB5JHf3Ve8Bs+gQNF
	 JNxZJd2TGv0G143VXsR+A4VIZko+HSQsjnxPV+Qmk0DOeB61XfBxHwZzhfZRSll1GNkq7
	 r5dfrIN8UPX9ajNQtOm01Z8eWwkkg58EU7le9kp3zu7KHiojKzkm82kSg+KUMpJoNzcnX
	 EhU6Y1bvN/5L0AN+aaq5rUJXWXmu5FmQ1PntbLunJ0c60+8bpZJmMKBhFs0Sdh3fuveje
	 pn06bBOaeHl2vqSJWEi01NJByVYsKbRo5YbUh9coqfFSMjbB/J2HgTHPeXFy+qhRFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX1oayoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E71606A31D;
	Sun, 13 Dec 2026 03:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX1oayoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE2C1F00936;
	Sun, 13 Dec 2026 03:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133199;
	bh=tQDpLbWtheAh6D+72dSWIoFmq6qRNwq5bfWkOzlKd8A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FX1oayoZgN+9UdXrjOT6qRoszWVmZE9KUrHNsRLH6ESjn4mndl8Yw0c8kcF9BFdFz
	 rphvDRA6QP9fzBBpBdRUrqqEawalmim7ug2neJXfmOALhNaa+IEwcN2Mdrs2DqKLAa
	 wCTvcufv6pcUaeVPVxef/1SxbUiucTBv/sAlcHBhvT1yoQGqAV/AALguORGFX1I+Pw
	 IymDzUu/1Wn+MKOuip05q/eB+05mYqnRJiDq/A3fE6GY1Jp5Zcgygl6MgvjfTc4Sk7
	 uub0vMqj2dTVISzEf963gLtbTfgHkfxllCMaCMIA/YBzUNCwxIvurxE8OTCWmgpmLT
	 X+m90+4nZaNNQ==
Date: Sun, 13 Dec 2026 03:39:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
 joshua.crofts1@gmail.com, siratul.islam@linux.dev, maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 0/2] iio: chemical: Add driver and bindings for acd10
Message-ID: <20261213033954.06af8851@jic23-hlaptop>
In-Reply-To: <cover.1796958811.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 04:11:55 +0000
Akhilesh Patil <akhilesh.patil@linux.dev> wrote:

> This patch series adds support for Aosong ASAIR acd10 CO2 (Carbon
> dioxide) sensor driver in IIO subsystem. 

Sashiko raises a possible race
https://sashiko.dev/#/patchset/cover.1796958811.git.akhilesh.patil%40linux.dev

If that's wrong, then just reply here to say why.
I haven't looked into this one.

thanks,

Jonathan

> 
> Patch 1: Adds bindings for this hardware
> Patch 2: Adds driver code for acd10 under drivers/iio/chemical
> 
> Why new driver under iio/chemical ?
> I have checked existing chemical drivers from iio/chemical.
> Many of the drivers are for other vendors and are I2C based with
> different register layout. They do not match with serial interface of
> acd10 co2 sensor. ags02ma is the same vendor, but it is an I2C based 
> with a different protocol. There are few drivers with serial
> interface - scd30, pms7003, sps30, and mhz19b. however their framing,
> command positions, padding, checksum calculation, supported commands, reply etc,
> all differ from acd10. Given the above differences from existing drivers,
> it is my judgement to add a new driver for it.
> 
> Quick overview of acd10: 
> - This is CO2 sensor based on NDIR technology.
> - Can measure CO2 concentration up to 5000ppm
> - Supports serial interface over UART with 1200 baud rate. 
> 
> Datasheet: https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> 
> Protocol: 
> acd10 defines 4 types of UART frames - read co2, get software version,
> get instrument number and set single point calibration.
> Frame format: fixed header, length of data, command code, Actual data,
> checksum. Response from the sensor follows same format. 
> Total length of each tx and rx frame for 4 commands is fixed and defined in
> the datasheet. Driver uses this information to write and read from
> sensor for each command over serdev interface.
> 
> Testing: 
> Driver is tested on Texas Instruments am62x sk board with sensor
> connected on UART5 on 40pin IO expander. Additional 3.3 to 5v
> bidirectional logic translator is used to interface with 3.3v IOs of
> am62x. Values are read using iio sysfs interface. Also I have blown into
> the sensor to observe sensor output increase due to CO2 in my exhale.
> Waveforms for read co2, get sw rev and get ins num commands are
> validated on logic analyzer. 
> 
> Slight deviation from datasheet: 
> For command get software version, datasheet mentions frame length of 16
> bytes including D11 reserved, however it is observed that sensor sends
> 15 bytes with length field 0xb (11 bytes of data), but actual data is 10
> bytes. Hence, this is handled in the driver.
> 
> Scope of this series:
> Driver supports reading co2, getting sw version and instrument number(serialnumber).
> As sensor serial protocol is fairly simple, I have intentionally kept receiver
> implementation simple. Single point calibration and preheat implementation is left for
> future contributions and are maked as TODO items in the driver file.
> 
> Changes in v3:
> - Removed <linux/mod_devicetable.h> as it is supposed to come from serdev
> - Coding standard/style changes: remove extra commas
> - Removed sw_rev[] member from driver state structure due to it's
>   limited usage.
> - Directly printed sw rev from drv_state buffer and printed it as %.10s
> - Made vcc-supply as required property in device tree bindings, updated
>   example accordingly. 
> - Split MAINTAINERS file entry between dt-bindings patch and driver
>   patch.
> - Reviewed AI tool Sashiko reports.
> - Link to v2:
>   https://lore.kernel.org/linux-iio/cover.1796211342.git.akhilesh.patil@linux.dev/ 
> 
> Changes in v2:
> - Fixed possibility of buffer overflow in acd10_receive_buf() by doing bound checks.
> - Added regulator support in driver.
> - Added missing MODULE_DEVICE_TABLE() for loadable kernel modules.
> - Dropped device.h from include files.
> - Initialized all enum acd10_cmds members explicitly.
> - Used __must_hold markings for acd10_serdev_transfer() mutex usage.
> - Protected functions acd10_get_sw_rev() and acd10_get_instrument_num() with mutex lock.
> - Defined and used ACD10_FRAME_START_IDX and ACD10_FRAME_FIXED_CODE_IDX wherever applicable.
> - Removed obvious comments from acd10_serdev_transfer().
> - Used dev_dbg() instead of dev_info() wherever applicable to avoid more bloated kernel logs.
> - Mapped instrument number to standard IIO ABI serialnumber and added sysfs attribute code to export it.
> - Used guard() instead of scoped_guard() inside acd10_read_raw()
> - Arranged _probe function's local variables as per reverse xmas tree convention.
> - Used sizeof(*drv_state) instead of sizeof(struct acd10_state) inside _probe function.
> - Used dev_err_probe() to handle err during probe wherever applicable.
> - Clean up of devm_iio_device_register() call from _probe function.
> - Added section "Why new driver" in cover letter of the patch series.
> - Link to v1: https://lore.kernel.org/linux-iio/cover.1795326744.git.akhilesh.patil@linux.dev/
> 
> Akhilesh Patil (2):
>   dt-bindings: iio: chemical: Add aosong acd10
>   iio: chemical: acd10: Add driver for ACD10 CO2 sensor
> 
>  .../bindings/iio/chemical/aosong,acd10.yaml   |  36 ++
>  MAINTAINERS                                   |   7 +
>  drivers/iio/chemical/Kconfig                  |  10 +
>  drivers/iio/chemical/Makefile                 |   3 +
>  drivers/iio/chemical/acd10.c                  | 384 ++++++++++++++++++
>  5 files changed, 440 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
>  create mode 100644 drivers/iio/chemical/acd10.c
> 

