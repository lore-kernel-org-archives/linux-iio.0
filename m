Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618116;
	b=Z99VdpBSHlxnE2x4ZKhxBteAOJpWtCMqPOUm672dEZxQoRhyA2X6iV1CAF/wZdOiAO0a
	 IJu4ed8OvYNZIp/IbNZt+xiu37j4DlS2wiyZ/2xvRldOEbZsiJmV44bmLTRlOMIb9Ronv
	 RTFDsDiP44N6Lea1Ye18nvMnvB/dwVAju0uvArdJKusj7yCrhYAmdRdJ34RHvxg3mGRqy
	 VAWg3VCkAHssX8l8hzAjSj5yLlaKkGDJPF2OZ1fgT7bJRQcJDgVUV3bpu1PjudV75aPJq
	 4Vqf9l5uDA5i7+w9w5lfHzWpeJfdGQ746PJA2rmAVJTnfazrdxz7kPdyK6ry/BxFmkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hzVsmtlAN+grwD+EdheOjd8hzXWVH2MUYm/fY7BYHoQ=;
	b=lgIKd9+NKsqdi7oPnmSwyT1wBafYVkkthbZ3yXi/Gi6TAfv/ughvb1eaikMEv0p7mX53
	 nKRm/GPlSgjc5m/9G9TBZlTKR33Z58AItrMXSBkKswUmpoBYxTbcdIucTHhvu54482vm0
	 3T8cv33Hp+u2+mVJtA0ycZJJKFYhbpweSrQYOrxEWFsOVWG/0TyZXGlGJn1EGIM9N73PC
	 FlKOzzHcj4LvGRDxh27z0mRjxVqw/MQJp0UrKrc8HRyR4u/rg2uW3+cPBfO1zlI2Xwjrm
	 e5BdpQ6XKcu8NyeljJ9+Ss5/If2J+2IUI50dfDbdpWf2WLbP5gMO+5h4xT6OJYaIvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KlguJC/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105E2606A32E;
	Fri, 18 Dec 2026 18:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlguJC/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 202E11F000D9;
	Fri, 18 Dec 2026 18:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618115;
	bh=hzVsmtlAN+grwD+EdheOjd8hzXWVH2MUYm/fY7BYHoQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KlguJC/DuwdfMVvwJG1oZ4GKDzzFVMZdRFR4MoN8OpQX+yUmOcgrYNpQAksztKjB7
	 bXyYez4rNuH+KIQxOyw2rL+QVe6Z9TFhh7m2YqM5PFuAePk4SyK7pSg1nr+AS9RKeD
	 U5sVrqIcll3OnqnGWmwu6q3jaGkxxDeeNysaopZazS6x8XD77eE/D0sCQKX4gbcddm
	 QsD7NrPKEV9Hd68viPZUsNsWFGzJsNie0xxIL3K/fNehQj08c0FJdxlIZ6WcHyP1uJ
	 SM6UEiLRAkfIL8l/VVABkml3n0cU3izUcVeDoD4HLF0QnjpdwSb5JG80cPSEuzHn2k
	 g+cJItLpogTZg==
Date: Fri, 18 Dec 2026 18:21:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
 joshua.crofts1@gmail.com, siratul.islam@linux.dev, maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 0/2] iio: chemical: Add driver and bindings for acd10
Message-ID: <20261218182145.66b8c751@jic23-hlaptop>
In-Reply-To: <20261217041715.GA2070727@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
	<20261213033954.06af8851@jic23-hlaptop>
	<20261217041715.GA2070727@u5ce4748bae3b54.ant.amazon.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu, 17 Dec 2026 04:17:15 +0000
Akhilesh Patil <akhilesh.patil@linux.dev> wrote:

> On Sun, Dec 13, 2026 at 03:39:54AM +0000, Jonathan Cameron wrote:
> > On Fri, 11 Dec 2026 04:11:55 +0000
> > Akhilesh Patil <akhilesh.patil@linux.dev> wrote:
> >   
> > > This patch series adds support for Aosong ASAIR acd10 CO2 (Carbon
> > > dioxide) sensor driver in IIO subsystem.   
> > 
> > Sashiko raises a possible race
> > https://sashiko.dev/#/patchset/cover.1796958811.git.akhilesh.patil%40linux.dev
> > 
> > If that's wrong, then just reply here to say why.
> > I haven't looked into this one.
> > 
> > thanks,
> > 
> > Jonathan  
> 
> Sashiko had raised the same concern on v2.
> I had analyzed it at:
> https://lore.kernel.org/linux-iio/20261211035925.GA486261@u5ce4748bae3b54.ant.amazon.com/
> 
> It will most likely raise the same on next revision - v4. 
> 
> This race is theoretically possible, however timing window is very 
> narrow, and with my judgement it is very rare and less likely.
> So, according to me, it is - rare and self-recovering even if happens.
> 
> There was a buffer overflow finding raised by sashiko on v1, that was 
> applicable and got fixed in v2.
> 
ok. It seems like the race just results in a spurious timeout after something
odd happened already. That's fine.  If there is any chance of anything more
damaging happening then we'd need to solve it, but seems not.

Thanks,

Jonathan

> Regards,
> Akhilesh
> 
> >   
> > > 
> > > Patch 1: Adds bindings for this hardware
> > > Patch 2: Adds driver code for acd10 under drivers/iio/chemical
> > > 
> > > Why new driver under iio/chemical ?
> > > I have checked existing chemical drivers from iio/chemical.
> > > Many of the drivers are for other vendors and are I2C based with
> > > different register layout. They do not match with serial interface of
> > > acd10 co2 sensor. ags02ma is the same vendor, but it is an I2C based 
> > > with a different protocol. There are few drivers with serial
> > > interface - scd30, pms7003, sps30, and mhz19b. however their framing,
> > > command positions, padding, checksum calculation, supported commands, reply etc,
> > > all differ from acd10. Given the above differences from existing drivers,
> > > it is my judgement to add a new driver for it.
> > > 
> > > Quick overview of acd10: 
> > > - This is CO2 sensor based on NDIR technology.
> > > - Can measure CO2 concentration up to 5000ppm
> > > - Supports serial interface over UART with 1200 baud rate. 
> > > 
> > > Datasheet: https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> > > 
> > > Protocol: 
> > > acd10 defines 4 types of UART frames - read co2, get software version,
> > > get instrument number and set single point calibration.
> > > Frame format: fixed header, length of data, command code, Actual data,
> > > checksum. Response from the sensor follows same format. 
> > > Total length of each tx and rx frame for 4 commands is fixed and defined in
> > > the datasheet. Driver uses this information to write and read from
> > > sensor for each command over serdev interface.
> > > 
> > > Testing: 
> > > Driver is tested on Texas Instruments am62x sk board with sensor
> > > connected on UART5 on 40pin IO expander. Additional 3.3 to 5v
> > > bidirectional logic translator is used to interface with 3.3v IOs of
> > > am62x. Values are read using iio sysfs interface. Also I have blown into
> > > the sensor to observe sensor output increase due to CO2 in my exhale.
> > > Waveforms for read co2, get sw rev and get ins num commands are
> > > validated on logic analyzer. 
> > > 
> > > Slight deviation from datasheet: 
> > > For command get software version, datasheet mentions frame length of 16
> > > bytes including D11 reserved, however it is observed that sensor sends
> > > 15 bytes with length field 0xb (11 bytes of data), but actual data is 10
> > > bytes. Hence, this is handled in the driver.
> > > 
> > > Scope of this series:
> > > Driver supports reading co2, getting sw version and instrument number(serialnumber).
> > > As sensor serial protocol is fairly simple, I have intentionally kept receiver
> > > implementation simple. Single point calibration and preheat implementation is left for
> > > future contributions and are maked as TODO items in the driver file.
> > > 
> > > Changes in v3:
> > > - Removed <linux/mod_devicetable.h> as it is supposed to come from serdev
> > > - Coding standard/style changes: remove extra commas
> > > - Removed sw_rev[] member from driver state structure due to it's
> > >   limited usage.
> > > - Directly printed sw rev from drv_state buffer and printed it as %.10s
> > > - Made vcc-supply as required property in device tree bindings, updated
> > >   example accordingly. 
> > > - Split MAINTAINERS file entry between dt-bindings patch and driver
> > >   patch.
> > > - Reviewed AI tool Sashiko reports.
> > > - Link to v2:
> > >   https://lore.kernel.org/linux-iio/cover.1796211342.git.akhilesh.patil@linux.dev/ 
> > > 
> > > Changes in v2:
> > > - Fixed possibility of buffer overflow in acd10_receive_buf() by doing bound checks.
> > > - Added regulator support in driver.
> > > - Added missing MODULE_DEVICE_TABLE() for loadable kernel modules.
> > > - Dropped device.h from include files.
> > > - Initialized all enum acd10_cmds members explicitly.
> > > - Used __must_hold markings for acd10_serdev_transfer() mutex usage.
> > > - Protected functions acd10_get_sw_rev() and acd10_get_instrument_num() with mutex lock.
> > > - Defined and used ACD10_FRAME_START_IDX and ACD10_FRAME_FIXED_CODE_IDX wherever applicable.
> > > - Removed obvious comments from acd10_serdev_transfer().
> > > - Used dev_dbg() instead of dev_info() wherever applicable to avoid more bloated kernel logs.
> > > - Mapped instrument number to standard IIO ABI serialnumber and added sysfs attribute code to export it.
> > > - Used guard() instead of scoped_guard() inside acd10_read_raw()
> > > - Arranged _probe function's local variables as per reverse xmas tree convention.
> > > - Used sizeof(*drv_state) instead of sizeof(struct acd10_state) inside _probe function.
> > > - Used dev_err_probe() to handle err during probe wherever applicable.
> > > - Clean up of devm_iio_device_register() call from _probe function.
> > > - Added section "Why new driver" in cover letter of the patch series.
> > > - Link to v1: https://lore.kernel.org/linux-iio/cover.1795326744.git.akhilesh.patil@linux.dev/
> > > 
> > > Akhilesh Patil (2):
> > >   dt-bindings: iio: chemical: Add aosong acd10
> > >   iio: chemical: acd10: Add driver for ACD10 CO2 sensor
> > > 
> > >  .../bindings/iio/chemical/aosong,acd10.yaml   |  36 ++
> > >  MAINTAINERS                                   |   7 +
> > >  drivers/iio/chemical/Kconfig                  |  10 +
> > >  drivers/iio/chemical/Makefile                 |   3 +
> > >  drivers/iio/chemical/acd10.c                  | 384 ++++++++++++++++++
> > >  5 files changed, 440 insertions(+)
> > >  create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > >  create mode 100644 drivers/iio/chemical/acd10.c
> > >   
> >   

