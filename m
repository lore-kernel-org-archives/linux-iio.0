Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016720;
	b=TDocdDjPlblDjB/FrMOFJEEMq/GKinbTt3d6+B6A3DmZpn4XWb2ddGRSwo2kmVHxJdss
	 EYXpEOOTJWebJSYIcCLzvlEjBPWWHL3rzKIy//FPR5facQcLzwi3YINeXKIEqRGAn/FI+
	 ZIU0AzaMl38kmP2fByTgSEZQBOkge63UumN5Cit7nrvt5ybLVlCbdj4vOBDWaV42RBKsM
	 wzA64gl+t6RJbFPjU+swJWvfc9vamS/NX4CZDAcSVmHVs5O0ZY+vm5MFbtuXmYG0ChvCz
	 oY1TBw+CpWuukCArtrEWshd5Tx4QWmBKKs9Igi1r7aoZj5OIf2N6Egz84V3cTQSoorg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016720;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z7+CScrmmTI1QeTNtLjFiKt4sPduYyf67kiBbjniySI=;
	b=3ObKO+jjDigDj5es4Xey4ohngD+PSCJRnx6oDfmDXwj+PFt//cvol8Slr/4l52YLb3Im
	 dzoiXw/IVzFNWmYlk20BOsVlAS79lsPuRhY8/ie/NN9jJW3I94fCFhZtucsbV8Da4Vr7w
	 fooAmvfpYGVHamaEv75+ZvkH7Y8Y9r67lH2t/SpYDycdUsq36RddJzrXcElxe1xTM0oAV
	 5U/0frnqzqrtTaQRXwiV1sSWkAiewyBc4d/j5VHZiTUSogYtZMNHKYd8yU7qVTH1PbpDf
	 /dNcagi06fBrGbxoGaTiNlELpmSgOHvP8jEWxiGpAHKf5DIuUqz8R1VQWB3z2uiiFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcCw2kmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D693606A31A;
	Fri, 11 Dec 2026 19:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcCw2kmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909AA1F01563;
	Fri, 11 Dec 2026 19:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016719;
	bh=z7+CScrmmTI1QeTNtLjFiKt4sPduYyf67kiBbjniySI=;
	h=Date:From:To:Cc:Subject;
	b=KcCw2kmcalJ/Mr3qAQb9PhUY/Y2lmOiMggVEK2oeE85dLuBZF6TOLOcAKZGc+3M+M
	 9js+PJPHSgtPcjuZxz7HuAKZSt89/JEE4kEE2wak7WWFuGMSsZHJPBCdnWy9XFNhMT
	 Z0tsyTGtfsggPUGG2vbyVq+JC/LvA6x2VsGaMnMW3rDOgYc3Le92Bwsxjc15py6wLT
	 yPIV7KudPYaPijjlohIw7d/CssYIQTQlouW+3tBgbBWOLKpEIrfKD6O5JRPYiyOORW
	 7UaG3f4yoruAKMgJoRPpQoRJCBqR2C9AKS3Qynh+71nPsPYCRKHdzQPQSbbTY8WL7V
	 Kbp4rdGBTO8cQ==
Date: Fri, 11 Dec 2026 19:18:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: gregkh@linuxfoundation.org, linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, jonathan.cameron@oss.qualcomm.com
Subject: [PULL] IIO: New device support, features, cleanup and fixes for 7.5
Message-ID: <20261211191836.71b5314a@jic23-hlaptop>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git tags/iio-fo=
r-7.5

for you to fetch changes up to d0ac0ed03397698072d7b3b146b75cef734b70f9:

  mfd: cros_ec: Load cros_ec_pwrmon on supported ECs (2026-12-11 01:56:32 +=
0000)

----------------------------------------------------------------
IIO: New device support, features, cleanup and fixes for 7.5

2 merges in here. v7.4-rc4 to bring in fixes and an immutable branch for
pwrseq related changes.

The fixes continue to stream in, but alongside that lots of good new work
here. Particularly good to see more folk contributing to core code
improvements as well as expanding the self tests. I'd like to call out
Rodrigo Alencar in particular this time. Nice stuff.

As ever thanks are due our increasing group of active reviewers. New folk
are helping those of us who have been active much longer cope with the
deluge. Much appreciated.

Lots of new support. So much that I've split that section into entirely
new drivers vs new devices supported in existing drivers. In some cases
the second path is the more complex option in the short term but reduces
duplication as ever more parts are supported by each driver. So whilst I
like shiny and new, I appreciate the hard work that goes into avoiding
spinning yet another diver.

New drivers
-----------

adi,adis16607
- New driver for this IMU with accelerometer, gyroscope and temperature
  sensing. Built on the adis library which needed some rework.
adi,max30210
- New driver for this advanced temperature sensor with FIFO.
adi,max34417
- New driver for this 4 channel power accumulator. Includes be56 unaligned
  accessor library function.
ams,as7343
- New driver for this 14-channel spectral sensor.
benewake,tf-luna
- New driver to support this LIDAR sensor.
google,cros_ec_pwrmon
- New driver for these power montifors found on some ChromeOS devices.
ingenic,x1600_adc
- New driver for this SAR ADC.
opensensorfusion,osf
- New driver to support devices complying with the OSF protocol specificati=
on.
  For now supports accelerometer, gyroscope, magnetometer and temperature
  channels.
meditek,mt6397-auxadc
- New driver for this PMIC Auxiliary ADC.
sensiron,sdp31
- New driver fro this family of pressure sensors.
ti,ads1262
- New driver for this family of 32-bit feature rich ADCs.
ti,fdc1004
- New driver for this 4-channel capacitance sensor. This one is very
  sensitive and pushed beyond limits previously supported adding ATTO,
  ZEPTO and YOCTO 64 bit formats. I had to look some of these up ;)
ti,tla2528
- New driver for this 8 channel 12-bit ADC.
vishay,vcnl36829
- New driver for this proximity sensor with integrated VCSEL.

New device support
------------------

adi,ad4080
- Add support for the AD4886 (chip specific data only)
adi,ad7405
- Add support for ADuM7801/7802/7811/7812 16 bit isolated sigma-delta
  modulators.
adi,ade9000
- Support the ADE9430 energy meter. Very similar to already supported
  parts.
- Support the ADE9039 energy meter. More modifications needed to allow
  for device feature set.
capella,cm32181
- Support for the CM32183 which has same register layout as already
  supported parts.
infineon,dps310,
- Driver rework to enabled:
  - Support the Zilltek ZTS8032 pressure sensor
  - Support the Goermicro SPL07-003 pressure sensor.
invensense,icm42607
- Support the ICM-42370-P accelerometer in this IMU driver as it seems
  to be a cut down version of a similar IMU. Includes adding support
  for calibbias support for the accelerometer via an additional register
  bank.
kxcjk-1013
- (Binding only) Support the kx022-1020 variant.
linear,ltc2497
- Add support for the LTC2493 4-channel ADC, includes adding FA/FB
  line-frequency rejection.
liteon,ltr501
- Driver modernization and support for the LTR-659P-01 proximity sensor.
microchip,at91-sama5d2
- Rework, driver modernization and support for the sama7d65 SoC ADC.
  Includes adding DEFINE_FREE for nvmem_cell_put.
microchip,mcp4018
- Support the AD5246 128 position digital rheostat that uses the same
  interface as the microchip parts. Some driver wide rework needed to
  ensure power on and correct scaling.
renesas,rst2h
- Support the RZ/V2H(P) SoC after reworking driver to support chip
  variants and fixing a few minor issues.
rohm-bd79112
- Rework and support for the BD79111 ADC/GPIO device.
samsung,exynos-adc
- Add additional flexibility and use that to support for the Exynos850 ADC.
sensortek,stk3310
- Add support for the STK3331 and STK3337 ambient light and proximity
  sensors.
sharp,gp2ap020a00f
- Add support for the GP2AP030A00F ambient light sensor. A slightly
  simplified variant. Required rework to allow driver to support variants
  with different capabilities.
st,stm32-adc
- Add support of the stm32mp23 and stm32mp35 that have 3 ADC blocks with
  slightly varying features. Followed driver cleanup and rework needed
  to support diversity of more features as needed by these parts.
ti,opt4001
- Add support for the OPT4041 light sensor that has both visible and a
  wide band sensor. Required the driver being adapted to support variants.

Staging removal
---------------

adi,ad7816
- Drop this ADC driver that has not received enough love over many years.
  In theory some supported parts are still available so might come back.

Features
--------

Core
- Support E notation for floating point values from userspace. Given
  userspace code in languages such as Python will print floating point
  numbers as 1.3e12 or similar, support that being directly written to
  IIO attributes. Includes general improvements and tests for related
  string  parsing functions.
Various drivers
- Mount matrix support.
- Enable supplies previously assumed turned on.
adi,ad4134
- A couple of fixes for this fairly new driver.
- Digital filter support.
- Buffered data read support.
- SPI 4-wire mode support.
- High speed data capture via SPI offload and PWM.
adi,ad9910
- Backend support used for modulation of the DDS. Required a new backend
  driver for the associated FPGA IP.
infineon,dps310
- Add support for dataready trigger.
- Fifo readback support.
memsic,mmc5633
- Explicit dt binding doc for MMC5604 and MMC5633 magnetometers to allow
  mounting-matrix property.
qcom,spmi-adc5
- Add battery related thermal channels.
st,stm32-adc
- Binding description for temperature sensor calibration cells. Not
  currently used by Linux.
ti,ads112c14
- Add gpio support.
xilinx,xadc
- txt to yaml binding conversion.
x-powers,axp209-adc
- Add AXP192 compatible - no driver changes needed.

Cleanups and minor improvements
-------------------------------

Minor cleanups in various drivers not called out explicitly

core
- Split up the iio_device_attr into a set of more specific attr types
  (embedding that one in all of them). This reduced overhead but
  more importantly reduces confusion as variables that are use case
  specific only now exist for those use cases.
- Simplify lifetime handling of iio trigger references taken by drivers
  during probe by providing a default_trigger element in struct iio_dev that
  delays the getting of a reference to device registration. This avoids the
  need for careful ordering of calls to ensure release of reference counts
  on erorr.
- For optional firmware attributes check for presence explicitly rather
  than relying on specific return values to indicate something was missing.
- Move debugfs related code to separate file.
tests
- Add format tests for string values.
various
- Use default_trigger rather than setting iio_dev->trig directly.
- More use of guard()() and related to simplify code.
- Some nice driver docs added for a few drivers. Generally only
  encouraged for those that are a bit unusual for which more generic
  docs are insufficient.
- Fixes to markings to allow enabling context analysis for all drivers.
- Stop calling iio_trigger_poll() on iio_dev->trig as that represents
  the consumed trigger not the one provided. Instead use driver local
  path to each trigger. Longer term, iio_dev->trig will become opaque
  to avoid it being changed outside of core controlled paths.
- Drop now redundant calls to pm_runtime_dont_use_autosuspend().
  In some cases significant related rework accompanied this.
- Use dmaengine_desc_set_callback() rather than direct assignment.
- Convert various drivers to read_avail() rather than custom attributes.
- Kernel-doc fixes.
- Add missing device ID tables of various types.
- Check for short i2c reads. Very unlikely to happen but in theory an
  issue. So more cleanup than real fix.
- Drop redundant error messages where enough info is provided via other
  prints or return codes.
- Hardening against unexpected results from hardware resulting in out of
  bounds reads.
- Dropped platform data. The relevant drivers use sensible defaults so can
  still be used even if they don't necessarily have dt-bindings yet.
- More paranoid checking of types in ACPI method returns.
- Use __packed rather than __attribute((__packed__))
- Drop return value handling for pm_runtime_put_autosuspend() - that will
  shortly return nothing.
- Approximate IWYU for headers in a number of drivers. Both good local
  cleanup and cuts down on bad examples for new authors to follow.
- Convert more drivers from deprecated iio_push_to_buffers_with_timestamp()
  to iio_push_to_buffers_with_ts() that validates there is enough room
  via a provided size parameter.
- Use min() instead of min_t() where appropriate.
- Use various unit multipliers to improve readability.
- A few more named intializer patches.
- Use mult_fract() helper in a few more drivers.

adi,adux1020
- Simplify logic by returning early on unsupported channel types.
- Make use of FIELD_GET() rather than just masking.
freescale,mma8452
- Various fixes an general driver modernization.
- Support for open drain interrupts.
hid-sensors
- Various code improvements.
- Devm based probe / teardown.
hoperf,hp206c
- Hard code device name, avoiding getting it from device match.
- Drop a non compliance ACPI ID that isn't known to be in the wild.
infineon,dps310
- Various modernization including using get_unaligned_be*() rather than
  open coding it. Also various minor fixes.
invensense,mpu3050
- Fix a runtime pm leak and spli the enable / disable paths into helpers.
linear,ltc2983
- Pass the leak detector type explicity. Side effect is it squashes a
  false positive warning.
plantower,pms7003
- Harden against unexpected short frames.
semtech,various.
- int array to replace structure and simplify casts.
- Reject fractional values for events when only integer part used.
- Reject negative hysteresis values.
- Report hysteresis of 0 when function is disabled.
- Fix proximity threshold calculation.
- Fix hardware gain encoding.
- Fix race on completion if raw reads and buffered reads overlap.
- Use an int array for sampling frequency range.
- Fix irq enable / disable balancing across suspend and resume.
- Fix interpretation of binding elements.
sharp,gp2ap020a00f
- Stop using an irq_work() as iio_trigger_poll_nested() is simpler.
taos,tsl2591
- Improve precision of lux calculation and report saturation when it
  occurs.
taos,tsl4531
- Devm cleanup used to power down the device on error or remove.
ti,ads7294
- Use msleep instead of mdelay as sleeping too long is fine for reset
  pulse.
- Switch from gpio to a gpio reset controller as part of allowing for
  support for sleeping gpio expanders.
ti,twl6030-gpadc
- Use devm for all probe actions that need unwinding.
xilinx,x-adc
- Various driver modernization and some error handling and wrong register
   value fixes.

Fixes
-----
Minor fixes to build and similar not called out.

core
- Close a race with unbind in fwnode_xlate() callbacks.
- Avoid signed integer overflow in iio_str_to_fixpoint().
tools
- Various fixes to error returns etc.
- Handle overlapping ABI by using the more specific file.
adi,ad7776
- Fix inverted logic to enable the on chip reference.
adi,ad7887
- Use DMA safe buffers.
adi,ad9910
- Fix consumer node lookup.
- Round up the FM gain scale rather than using closest.
- Fix power down subtlety for a couple of inputs.
adi,adis16475
- Use right timeouts for the ADIS1657x variants.
adi,adxl345
- Missing brackets made buffer into which fifo was copied too small.
- Avoid mixing errors with whether event is enabled.
- Only update cached value on successful write.
adi,adis library
- Avoid a double free by clearing pointers even on error in
  adis_update_scan_mode().
awinc,aw906130
- Reject out of range userspace inputs rather than silently truncating.
- Wait for configuration load to finish before freeing device.
- Fallback to default config if no firmware.
- Report negative differential proximity values.
bosch,bmi160
- Fix some issues with power up sequence.
bosch,bno55
- The ordering of the tables used for scale got reversed. Put them back.
bosch,bmi270
- Ensure timestamp taken when using own trigger.
bosch,bmp280
- Swap channels in buffer so they aren't reversed.
dummy
- Lifetime issue fix to move some freeing into the configfs release
  callback.
freescale,fxas210002c
- Get regulators from the sensor device itself rather than its parent
  which makes no sense.
- Set available_scan_masks as driver always reads all angular velocity
  channels.
freescale,fxls8962af
- Return signed integer so we can pass error code.
honeywell,abp060mg
- Fix wrong max pressure for the abp001pg device.
- Check for short i2c transfers.
intersil,isl29501
- Avoid a divide by zero on particular userspace inputs.
invensense,icm42600
- Don't allow temperature sensor to be turned off if gyro in use. The
  internal temperature compensation requires it.
- Don't enable temperature of silicon die unless actually running a
  sensor.
lltc,ltc2497
- Make the vref-supply optional for the LTC2305 and LTC2309 that have
  internal references.
maxim,max1027
- Ensure correct handling when using own trigger.
mediatek,mt6359
- Fix wrong mapping from channel to hardware.
- Fix wrong scale value.
- Mask out conversion ready bit from result to userspace.
- Various channel type fixes.
microchip,mcp320x
- Fix wrong scale
microchip,mcp3422
- Add missing DT compatibles.
osf
- Avoid oversize stack frame.
- Keep the cache current even when kfifo buffer is full.
pni,rm31000
- Fix sampling frequence value that was 0.1 x what it should be.
qcom,spmi-adc-gen3
- Reject empty reg property.
- Fix lifetime issue by moving free of aux device containing structutre
  to be reference counted.
renesas,rzt2h
- Depend on power sequencing rather than selecting it. This avoids a
  recursive dependency issue. Relies on immutable branch that allows
  desc =3D=3D NULL to enable / disable functions.
samsung,ssp
- A wrong marking made up __packed__ declared a variable rather that
  enforcing necessary packing.
sharp,gp2ap002
- Add missing supply for the led. Seems on most boards it is wired to
  same supply as other pins, but not always.
st,hts221
- Use DMA safe buffers.
st,stm32-adc
- Fixing ordering of irq detach.
- Harden against firmware providing invalid index.
st,uvis25
- Notify the current trigger rather than the one the driver provides which
  may not be in use.
taos,tsl2591
- Add missing I2C device ID table.
ti,ads112c14
- Fix creep between read and write due to slightly different maths.
- Fix a check on negative settlingtime.
ti,ads7294
- Wait for datasheet specified time after hardware reset.
ti,ams335x
- Avoid a UAF during DMA unbind.
ti,ina2xx
- Overflow fix.
- Avoid negative delay.
ti,opt4060
- Fix inverted check for own trigger.
xilinx,versal-sysmon
- Validated temperature hysteresis
- Close an interrupt related race during teardown.
xilinx,zynqmp-ams
- Limit external channels to numbers 30-50 avoiding buffer overflow on bad
  firmware.

----------------------------------------------------------------
Abdelnasser Hussein (4):
      iio: adc: ad7606: use EXPORT_NS_GPL_SIMPLE_DEV_PM_OPS() and pm_sleep_=
ptr()
      staging: iio: adt7316: use kstrtobool() for sysfs boolean parsing
      staging: iio: addac: adt7316: sort headers alphabetically
      staging: iio: addac: adt7316: replace kernel.h with explicit headers

Adi Kadu=C5=A1i=C4=87 (3):
      iio: light: stk3310: replace sprintf() with safer sysfs_emit()
      iio: adc: ad_sigma_delta: use __free(kfree) for temporary buffers
      iio: adc: ad7768-1: check the filter index in ad7768_get_filter_type_=
attr()

Aidan MacDonald (1):
      dt-bindings: iio: adc: axp209: Add AXP192 compatible

Akhilesh Patil (1):
      MAINTAINERS: Update Akhilesh Patil Email address

Akshat Rawat (1):
      iio: adc: rockchip_saradc: disable vref on resume failure

Alexey Klimov (3):
      dt-bindings: iio: adc: samsung,exynos: Add Exynos850 compatible
      iio: adc: exynos_adc: add ->read_value() callback
      iio: adc: exynos_adc: add Exynos850 support

Amir Atef (1):
      staging: iio: frequency: ad9834: use guard(mutex)

Amit Kumar Mahapatra (3):
      iio: adc: versal-sysmon: fix race in interrupt teardown
      iio: adc: versal-sysmon: validate temperature hysteresis
      MAINTAINERS: update Versal SysMon maintainers

Andrei Stancovici (4):
      dt-bindings: iio: adc: lltc,ltc2497: add LTC2493 support
      iio: adc: ltc2497: add FA/FB line-frequency rejection selection
      iio: adc: ltc2497: select the channel set per device
      iio: adc: ltc2497: add LTC2493 support

Andy Shevchenko (12):
      iio: light: opt4001: Re-use generic struct s32_fract
      math.h: Add mult_fract() that takes struct __Txx_fract as argument
      iio: adc: ad4030: Switch to use mult_fract() helper
      iio: adc: ltc2378: Switch to use mult_fract() helper
      iio: dac: ad5766: Convert GENMASK() to use static parameters
      iio: afe: rescale: Don't use ULL(1) << x instead of BIT_ULL(x)
      iio: light: opt4060: Remove dead code
      iio: common: ssp_sensors: Use __packed instead of __packed__
      iio: core: Split debugfs routines
      iio: core: Use an API instead of relying on a specific error code
      iio: chemical: ccs811: Use __packed shortcut for compiler attribute
      iio: chemical: sgp30: Use __packed shortcut for compiler attribute

Antoniu Miclaus (11):
      iio: adc: ade9000: fix ADE9000 full-scale RMS and PCF codes
      dt-bindings: iio: adc: adi,ade9000: add adi,ade9430 compatible
      iio: adc: ade9000: gate the DICOEFF write behind a chip_info flag
      iio: adc: ade9000: add support for ADE9430
      docs: iio: ade9000: document ADE9430 support
      dt-bindings: iio: adc: ad4080: add AD4886 support
      iio: adc: ad4080: add support for AD4886
      iio: adc: ade9000: parameterise the reactive power channel
      dt-bindings: iio: adc: adi,ade9000: add adi,ade9039 compatible
      iio: adc: ade9000: add support for ADE9039
      docs: iio: ade9000: document ADE9039 support

Arina Kharlamova (1):
      iio: gyro: fxas21002c: Get the regulators from the sensor device

Arka Mondal (6):
      iio: light: apds9960: Report the available lists via read_avail()
      iio: light: max44000: Report the available lists via read_avail()
      iio: humidity: hdc100x: Report the available lists via read_avail()
      iio: gyro: mpu3050: Fix the scale list and report it via read_avail()
      iio: light: isl29125: Report the scale list via read_avail()
      iio: light: max44009: Report the integration time via read_avail()

Arnav Kapoor (32):
      iio: dac: ad5686: fix channels member name in kernel-doc
      iio: imu: inv_icm42600: drop stale vdd_supply kernel-doc
      iio: imu: inv_icm42600: fix kernel-doc Return: sections
      iio: imu: inv_mpu6050: fix kernel-doc warnings
      iio: core: fix signed integer overflow in iio_str_to_fixpoint()
      iio: proximity: sx9310: report a hysteresis of 0 when it is disabled
      dt-bindings: iio: adc: xlnx,zynqmp-ams: limit external channels to 30=
-50
      iio: adc: xilinx-ams: fix out-of-bounds accesses when parsing channels
      iio: proximity: sx9310: reject out-of-range hardware gain values
      iio: proximity: sx9360: reject out-of-range hardware gain values
      iio: proximity: sx9324: reject reserved gain values on read
      iio: proximity: sx9310: fix semtech,proxraw-strength =3D <0>
      iio: proximity: sx9310: keep the IRQ balanced across suspend and resu=
me
      iio: proximity: sx9324: keep the IRQ balanced across suspend and resu=
me
      iio: proximity: sx9360: keep the IRQ balanced across suspend and resu=
me
      iio: imu: inv_mpu6050: use named initializers for temp in hw_info[]
      iio: proximity: sx9360: use an int array for the sampling frequency r=
ange
      iio: proximity: aw96103: report negative proximity diff values
      iio: proximity: aw96103: use the default configuration without firmwa=
re
      iio: proximity: aw96103: wait for the configuration load before freei=
ng
      iio: proximity: aw96103: reject out-of-range debounce and hysteresis =
values
      iio: proximity: sx_common: fix raw reads while the trigger is in use
      iio: proximity: sx9324: fix proximity threshold writes
      iio: proximity: sx9324: reject negative hysteresis values
      iio: proximity: sx9360: fix hardware gain encoding
      iio: proximity: sx9360: fix proximity threshold writes
      iio: proximity: sx9360: reject negative hysteresis values
      iio: proximity: sx9310: reject fractional event values
      iio: proximity: sx9324: reject fractional event values
      iio: proximity: sx9360: reject fractional event values
      iio: proximity: sx9310: use an int array for the sampling frequency t=
able
      iio: proximity: sx9324: use an int array for the sampling frequency t=
able

Brian Norris (11):
      iio: light: us5182d: Discard pm_runtime_put_autosuspend() return valu=
es
      iio: light: tsl2583: Discard pm_runtime_put_autosuspend() return valu=
es
      iio: light: rpr0521: Discard pm_runtime_put_autosuspend() return valu=
es
      iio: light: pa12203001: Discard pm_runtime_put_autosuspend() return v=
alues
      iio: imu: kmx61: Discard pm_runtime_put_autosuspend() return values
      iio: chemical: atlas-sensor: Discard pm_runtime_put_autosuspend() ret=
urn values
      iio: adc: ti-ads1015: Discard pm_runtime_put_autosuspend() return val=
ues
      iio: adc: rcar-gyroadc: Discard pm_runtime_put_autosuspend() return v=
alues
      iio: gyro: fxas21002c: Discard pm_runtime_put_autosuspend() return va=
lues
      iio: light: apds9960: Discard pm_runtime_put_autosuspend() return val=
ues
      iio: Discard pm_runtime_put_autosuspend() return values

Carlos Casadiego (1):
      iio: temperature: ltc2983: pass leak detector type explicitly

Chang Yu (2):
      dt-bindings: iio: light: add as7343
      iio: light: add AS7343 multi-spectral sensor driver

Chen Ni (1):
      iio: adc: ad4134: Fix duplicate data_read mux state request

Chen-Yu Tsai (2):
      power: sequencing: Allow desc=3DNULL in enable/disable stub functions
      iio: adc: rzt2h: depend on POWER_SEQUENCING instead of selecting it

Christoph Rudorff (2):
      dt-bindings: iio: light: gp2ap002: add leda power supply
      iio: light: gp2ap002: add led power supply

Daniel Balint (2):
      iio: adc: add cros_ec_pwrmon driver
      mfd: cros_ec: Load cros_ec_pwrmon on supported ECs

David Lechner (TI) (5):
      iio: adc: ti-ads112c14: fix negative settlingtime check
      iio: adc: ti-ads112c14: fix settlingtime creep on write back
      docs: iio: add documentation for ti-ads112c14 driver
      iio: adc: ti-ads112c14: parameterize GPIO register field macros
      iio: adc: ti-ads112c14: add gpio support

Di Wu (1):
      iio: cros_ec: use sysfs_emit() in show callbacks

Dileep Kumar Nagavarapu (12):
      iio: adc: xilinx-xadc: Correct write edge in CFG
      iio: adc: xilinx-xadc: Refine Zynq read/write error handling on timeo=
ut/interrupt
      iio: adc: xilinx-xadc: Fix coding style issues
      iio: adc: xilinx-xadc: Use kernel integer types
      iio: adc: xilinx-xadc: Drop unnecessary masking and dead code
      iio: adc: xilinx-xadc: Use bitfield helpers and bit macros
      iio: adc: xilinx-xadc: Use guard()/scoped_guard() for spinlock locking
      iio: adc: xilinx-xadc: Use guard() for mutex locking
      iio: adc: xilinx-xadc: Simplify common coding patterns
      iio: adc: xilinx-xadc: Add unit suffixes to macro names
      iio: adc: xilinx-xadc: Include appropriate header files
      iio: adc: xilinx-xadc: Add clarifying comments

Eric Westphal (1):
      iio: pressure: bmp280: fix bmp580 buffer channel order

Esben Haabendal (9):
      dt-bindings: iio: accel: mma8452: Add drive-open-drain
      iio: accel: mma8452: Fix use-after-free bug in error error path
      iio: accel: mma8452: Fix runtime PM bugs in mma8452_read()
      iio: accel: mma8452: Optimize struct mma8452_data member orders
      iio: accel: mma8452: Only apply trigger type when not set by firmware
      iio: accel: mma8452: Fix unintended comment indent
      iio: accel: mma8452: Add comment block for struct mma8452_data
      iio: accel: mma8452: Allow open drain interrupt pin configuration
      iio: accel: mma8452: Use proper error code when missing device model

Fabrice Gasnier (9):
      dt-bindings: iio: adc: stm32-adc: add support for stm32mp23 and stm32=
mp25
      iio: adc: stm32-adc: core: manage clock prescaler diversity
      iio: adc: stm32-adc: core: configurable number of interrupts
      iio: adc: stm32-adc: rework internal channels data
      iio: adc: stm32-adc: add vreg enable option to manage diversity
      iio: adc: stm32-adc: preferred style cleanup
      iio: adc: stm32-adc: add support for stm32mp25
      iio: adc: stm32-adc: add support for stm32mp23
      iio: adc: stm32-adc: add support for vddgpu on stm32mp23 and stm32mp25

Fan Wu (1):
      iio: light: gp2ap020a00f: use iio_trigger_poll_nested()

Frank Li (1):
      iio: use dmaengine_desc_set_callback()

Gerard Marull-Paretas (5):
      dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
      iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET=
 wait
      iio: magnetometer: mmc5633: Enable the VDD supply
      iio: magnetometer: mmc5633: Add mount matrix support
      dt-bindings: iio: adc: st,stm32-adc: add temperature sensor calibrati=
on cells

Guangshuo Li (1):
      iio: adc: ti_am335x_adc: Fix potential use-after-free on DMA unbind

He Xin (2):
      iio: accel: stk8ba50: support mount matrix
      iio: accel: stk8ba50: use a local device pointer

Himanshu Bhardwaj (1):
      tools: iio: Prefer channel-specific scale and offset values

Ilia Snezhkov (2):
      iio: inkern: guard fwnode_xlate with info_exist_lock
      iio: adc: mt6359: fix MT6357 ISENSE/VCDT and MT6358 VCDT request bits

Jakkapong Saksrisuwan (2):
      iio: accel: kxcjk-1013: Add support for KX022-1020
      iio: adc: mcp320x: Fix scale of the MCP3301

Jan Remes (3):
      iio: light: tsl2591: add I2C device ID table
      iio: light: tsl2591: report saturation
      iio: light: tsl2591: improve lux calculation precision

Janani Sunil (1):
      iio: dac: ad5529r: Clean up definitions and regmap configuration

Jean-Baptiste Maneyrol (1):
      iio: imu: inv_icm42600: update gyro start and stop delay

Jesper X Nilsson (3):
      dt-bindings: iio: light: opt4001: add opt4041
      iio: light: opt4001: refactor driver to prepare to support more devic=
es
      iio: light: opt4001: add support for opt4041

Jinseob Kim (8):
      dt-bindings: iio: add Open Sensor Fusion device
      Documentation: iio: add Open Sensor Fusion driver overview
      iio: osf: add protocol decoding
      iio: osf: add validated stream parser
      iio: osf: add UART transport and core receive path
      iio: osf: add IIO devices from capability reports
      iio: osf: keep the RAW cache current when the buffer is full
      iio: osf: avoid a large stack frame in osf_core_init

Joe LeVeque (2):
      iio: imu: inv_icm42600: return -EBUSY for temperature reads when idle
      iio: imu: inv_icm42600: remove temperature sensor enable/disable

John Erasmus Mari Geronimo (2):
      dt-bindings: iio: temperature: add ADI MAX30210
      iio: temperature: add support for Analog Devices MAX30210

Jonathan Cameron (95):
      iio: light: pa12203001: Use guard() to simplify lock handling.
      iio: gyro: fxas21002c: Use guard(mutex)() for remaining simple cases.
      iio: adc: ti-adc161s626: use iio_push_to_buffers_with_ts()
      iio: adc: mt6360-adc: use iio_push_to_buffers_with_ts()
      iio: adc: ad4130: use iio_push_to_buffers_with_ts()
      iio: addac: ad74413r: use iio_push_to_buffers_with_ts()
      iio: gyro: mpu3050: use iio_push_to_buffers_with_ts()
      iio: imu: bno055: use iio_push_to_buffers_with_ts()
      iio: light: as73211: use iio_push_to_buffers_with_ts()
      iio: light: vcnl4035: use iio_push_to_buffers_with_ts()
      iio: pressure: mprls0025pa: use iio_push_to_buffers_with_ts()
      iio: pressure: ms5611: use iio_push_to_buffers_with_ts()
      iio: proximity: isl29501: use iio_push_to_buffers_with_ts()
      iio: proximity: sx9500: use iio_push_to_buffers_with_ts()
      iio: imu: smi330: use iio_push_to_buffers_with_ts()
      iio: imu: bmi270: use iio_push_to_buffers_with_ts()
      iio: imu: inv_icm42600: use iio_push_to_buffers_with_ts()
      iio: health: afe4403: use iio_push_to_buffers_with_ts()
      iio: health: afe4404: use iio_push_to_buffers_with_ts()
      iio: adc: ad799x: use iio_push_to_buffers_with_ts()
      iio: common: scmi_sensors: use iio_push_to_buffers_with_ts()
      iio: adc: ad7766: use iio_push_to_buffers_with_ts()
      iio: imu: smi240: use iio_push_to_buffers_with_ts()
      iio: adc: cc10001_adc: use iio_push_to_buffers_with_ts()
      iio: adc: hx711: use iio_push_to_buffers_with_ts()
      iio: potentiostat: lmp91000: use iio_push_to_buffers_with_ts() with a=
 scan struct on stack
      iio: humidity: am2315: use iio_push_to_buffers_with_ts() with a scan =
struct on stack
      iio: humidity: hdc100x: use iio_push_to_buffers_with_ts() with a scan=
 struct on stack
      iio: imu: bmi323: use iio_push_to_buffers_with_ts()
      iio: gyro: fxas21002c: restrict available_scan_masks to all angular v=
elocity channels
      iio: gyro: fxas21002c: use iio_push_to_buffers_with_ts() with explici=
t structure
      iio: adc: ad7887: ensure tx_cmd_buf is DMA safe
      iio: adc: ad7887: use iio_push_to_buffers_with_ts()
      iio: humidity: hts221: align scan buffer for DMA safety
      iio: humidity: hts221: use iio_push_to_buffers_with_ts()
      iio: common: cros_ec_sensors: use iio_push_to_buffers_with_ts()
      iio: common: ssp_sensors: use iio_push_to_buffers_with_ts()
      iio: imu: st_lsm6dsx: use iio_push_to_buffers_with_ts()
      iio: imu: bmi160: use iio_push_to_buffers_with_ts()
      iio: accel: mma8452: unregister own trigger rather than current one
      iio: accel: mma8452: poll own trigger from interrupt handler
      iio: adc: max1027: poll own trigger from interrupt handler
      iio: adc: ti-ads1119: poll own trigger from interrupt handler
      iio: adc: mxs-lradc-adc: poll own trigger from interrupt handler
      iio: adc: at91-sama5d2: poll own trigger on data ready interrupt
      iio: light: vl6180: poll own trigger from interrupt handler
      iio: proximity: vl53l0x-i2c: poll own trigger from interrupt handler
      iio: adc: ad4691: poll own trigger from interrupt handler
      iio: chemical: scd30: poll own trigger from interrupt handler
      iio: proximity: vl53l1x-i2c: poll own trigger from interrupt handler
      iio: proximity: irsd200: poll own trigger from interrupt handler
      iio: light: vcnl4000: poll own trigger from interrupt handler
      iio: adc: at91_adc: poll the enabled trigger from interrupt handler
      iio: light: st_uvis25: notify the current trigger when done
      iio: light: opt4060: fix inverted own trigger check
      iio: core: add default_trigger and take reference in iio_device_regis=
ter()
      media: pci: mgb4: use IIO default_trigger
      iio: chemical: ens160: use default_trigger
      iio: adc: ad4130: use default_trigger
      iio: adc: ad4170-4: use default_trigger
      iio: adc: ad7768-1: use default_trigger
      iio: adc: ad7779: use default_trigger
      iio: adc: ti-ads131e08: use default_trigger
      iio: addac: ad74115: use default_trigger
      iio: addac: ad74413r: use default_trigger
      iio: temperature: tmp006: use default_trigger
      iio: adc: ad4062: use default_trigger
      iio: accel: bma220: use default_trigger
      iio: accel: bma400: use default_trigger
      iio: imu: smi330: use default_trigger
      iio: light: acpi-als: use default_trigger
      iio: chemical: scd30: use default_trigger
      iio: accel: bma180: use default_trigger
      iio: accel: kxcjk-1013: use default_trigger
      iio: accel: mma8452: use default_trigger
      iio: chemical: ccs811: use default_trigger
      iio: pressure: mpl3115: use default_trigger
      iio: common: st_sensors: use default_trigger
      iio: common: hid-sensors: use default_trigger
      iio: pressure: bmp280: use default_trigger
      iio: light: vl6180: use default_trigger
      iio: gyro: itg3200: use default_trigger
      iio: imu: bmi160: use default_trigger
      iio: accel: adxl355: use default_trigger
      iio: gyro: adxrs290: use default_trigger
      iio: accel: adxl372: use default_trigger
      iio: light: si1145: use default_trigger
      iio: adc: ti-tsc2046: use default_trigger
      iio: accel: mxc4005: use default_trigger
      iio: gyro: mpu3050: use default_trigger
      iio: adc: max1027: complete the EOC wait when using an external trigg=
er
      Merge tag 'v7.4-rc4' into togreg
      iio: hid-sensors: use iio_push_to_buffers_with_ts()
      iio: magnetometer: als31300: print the regmap error code on read fail=
ure
      Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' into togreg

Jorijn van der Graaf (3):
      dt-bindings: vendor-prefixes: Add Goermicro
      dt-bindings: iio: pressure: infineon,dps310: Add Goermicro SPL07-003
      iio: pressure: dps310: add Goermicro SPL07-003 support

Joseph Telaak (6):
      iio: ABI: Move out_resistance_raw_available to sysfs-bus-iio
      iio: potentiometer: mcp4018: Report the available wiper positions
      dt-bindings: iio: potentiometer: Add Analog Devices AD5246
      iio: potentiometer: mcp4018: Turn on the vdd supply
      iio: potentiometer: mcp4018: Move the scale divisor into the per-part=
 config
      iio: potentiometer: mcp4018: Add Analog Devices AD5246

Joshua Crofts (21):
      staging: iio: adc: ad7816: remove obsolete driver
      iio: update email for Joshua Crofts
      iio: accel: bmc150: remove redundant pm_runtime_dont_use_autosuspend(=
) call
      iio: accel: kxcjk-1013: remove redundant pm_runtime_dont_use_autosusp=
end() calls
      iio: accel: mma9551: remove redundant pm_runtime_dont_use_autosuspend=
() calls
      iio: accel: mma9553: remove redundant pm_runtime_dont_use_autosuspend=
() calls
      iio: adc: at91-sama5d2_adc: remove reduntant pm_runtime_dont_use_auto=
suspend() calls
      iio: adc: imx93_adc: remove redundant pm_runtime_dont_use_autosuspend=
() call
      iio: gyro: bmg160: remove redundant pm_runtime_dont_use_autosuspend()=
 call
      iio: imu: kmx61: remove redundant pm_runtime_dont_use_autosuspend() c=
all
      iio: light: vncl4035: remove redundant pm_runtime_dont_use_autosuspen=
d() call
      iio: magnetometer: bmc150_magn: remove redundant pm_runtime_dont_use_=
autosuspend() call
      iio: gyro: adis16080: reorder headers
      iio: gyro: adis16130: apply iwyu principle
      iio: gyro: adis16260: apply iwyu principle
      iio: gyro: adxrs290: apply iwyu principle
      iio: gyro: adxrs450: sort headers
      iio: gyro: adxrs450: apply iwyu principle
      iio: gyro: st_gyro: apply iwyu principle
      iio: gyro: adis16080: apply iwyu principle
      iio: gyro: adis16136: apply iwyu principle

Kanak Shilledar (7):
      dt-bindings: iio: imu: icm42600: Drop interrupt requirement
      dt-bindings: iio: imu: icm42600: Add ICM-42370-P
      iio: imu: inv_icm42607: Simplify IIO channel macros
      iio: imu: inv_icm42607: Initialize gyro based on chip_info
      iio: imu: inv_icm42607: Add support for ICM-42370-P
      iio: imu: inv_icm42607: Implement MREGx register access
      iio: imu: inv_icm42607: Add accelerometer calibbias support

Kry=C5=A1tof =C4=8Cern=C3=BD (1):
      iio: adc: mcp3422: Add the compatibles from the binding

Kurt Borja (11):
      dt-bindings: adc: add excitation-current-chopping property
      dt-bindings: iio: adc: support the TI ADS126x ADC family
      iio: adc: add the ti-ads1262 driver
      iio: adc: ti-ads1262: support per-channel sampling frequency
      iio: adc: ti-ads1262: support per-channel reference and gain
      iio: adc: ti-ads1262: support input chopping
      iio: adc: ti-ads1262: support excitation currents
      iio: adc: ti-ads1262: support triggered buffer sampling
      iio: adc: ti-ads1262: support REFOUT and VBIAS regulators
      iio: adc: ti-ads1262: support common mode supplies
      iio: adc: ti-ads1262: use umin() for excitation array lengths

Kyle Hsieh (1):
      dt-bindings: iio: adc: lltc,ltc2497: Make vref-supply optional for LT=
C2305/LTC2309

Lad Prabhakar (8):
      dt-bindings: iio: adc: renesas,r9a09g077-adc: Add RZ/V2H(P) and RZ/V2=
N support
      iio: adc: rzt2h: Wait for the analog part to stop after a forced stop
      iio: adc: rzt2h: Add chip-specific configuration
      iio: adc: rzt2h: Add optional reset support
      iio: adc: rzt2h: Prepare for SoCs without sample state registers
      iio: adc: rzt2h: Prepare for SoCs with different ADC info
      iio: adc: rzt2h: Use scan type for ADC scale
      iio: adc: rzt2h: Add support for RZ/V2H(P) SoC

Lee Jones (6):
      iio: adc: stm32-adc: Validate channel index before writing chan_name
      iio: adc: stm32-adc: Detach chained IRQ handler before removing domain
      iio: imu: adis: Clear pointers after freeing in adis_update_scan_mode=
()
      iio: proximity: isl29501: Fix division by zero and overflow in isl295=
01_set_freq()
      iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary device wrapper in re=
lease callback
      iio: adc: qcom-spmi-adc5-gen3: Reject empty reg property in probe

Lin Tzu Yang (1):
      iio: dummy: free the sw device on configfs release

Linus Walleij (5):
      dt-bindings: iio: light: sharp,gp2ap020a00f: Add VCC supply
      dt-bindings: iio: light: sharp,gp2ap020a00f: Add GP2AP030A00F
      iio: light: gp2ap020a00f: Enable the VCC supply
      iio: light: gp2ap020a00f: Prepare for chip variants
      iio: light: gp2ap020a00f: Add GP2AP030A00F support

Liu Yufei (3):
      dt-bindings: iio: proximity: Add Vishay VCNL36829
      iio: proximity: Add driver for Vishay VCNL36829
      iio: imu: bmi270: fix zero timestamp in triggered buffer

Luca Weiss (1):
      iio: adc: qcom-spmi-adc5: Add battery thermal channels

Maoyi Xie (10):
      iio: magnetometer: rm3100: check TMRC in rm3100_get_samp_freq()
      iio: addac: ad74115: check the rate code in ad74115_get_adc_rate()
      iio: imu: bno055: check the hw_xlate lookup in bno055_get_regmask()
      iio: imu: bmi323: check the config fields used as table indices
      iio: imu: bno055: restore the order of the gyroscope range codes
      iio: accel: adxl380: check the HPF corner code in adxl380_get_hpf()
      iio: accel: fxls8962af: return int from two read helpers
      iio: accel: fxls8962af: check WAKE_ODR in fxls8962af_read_samp_freq()
      iio: light: rpr0521: check the gain index in rpr0521_get_gain()
      iio: accel: adxl345: prevent FIFO buffer overflow in adxl345_fifo_tra=
nsfer()

Marcelo Schmitt (16):
      iio: adc: ad4134: Adjust register map range
      iio: adc: ad4134: Sign extend sample data
      iio: adc: ad4134: Apply reset recovery wait time
      iio: adc: ad4134: Update include list to comply with IWYU principles
      iio: adc: ad4134: Serialize single-read operations
      iio: adc: ad4134: Protect conventional device access from debug acces=
ses
      iio: adc: ad4134: Run shorter transfers when CRC is disabled
      iio: ABI: Add sinc6 filter_type
      iio: adc: ad4134: Add support for digital filter type selection
      iio: adc: ad4134: Support buffered data read
      dt-bindings: iio: adc: adi,ad4134: Document SPI connection mode
      dt-bindings: iio: adc: adi,ad4134: Document external multiplexer usage
      iio: adc: ad4134: Support SPI 4-wire mode
      dt-bindings: iio: adc: adi,ad4134: Document PWM usage
      iio: adc: ad4134: Support high-speed data capture
      Docs: iio: Add AD4134

Marco Chen (4):
      iio: health: max30102: rename fifo_count() to fifo_ready()
      iio: health: max30102: propagate I2C read errors
      tools: iio: iio_generic_buffer: return 0 on success
      tools: iio: iio_generic_buffer: return error if no channels can be en=
abled

Maria Sheikh (1):
      staging: iio: addac: adt7316: return 0 in _adt7316_store_enabled

Marius Cristea (1):
      unaligned: introduce be56 unaligned accessors

Mark Brown (1):
      iio: max30210 Fix missing header in max30210

Markus Elfring (1):
      iio: adc: sun20i-gpadc: Use devm_reset_control_get_exclusive_deassert=
ed() in sun20i_gpadc_probe()

Matti Vaittinen (3):
      dt-bindings: iio: Support ROHM BD79111
      iio: adc: rohm-bd79112: Add chip info structure
      iio: adc: rohm-bd79112: Support ROHM BD79111

Maxime Chevallier (2):
      dt-bindings: iio: adc: add Texas Instruments TLA2528
      iio: adc: add driver for Texas Instruments TLA2528 adc

Mohammed Rayan (1):
      iio: magnetometer: rm3100: correct TMRC 0x9e sampling frequency

Muhammad Abu Bakar (2):
      dt-bindings: iio: pressure: add Sensirion SDP31
      iio: pressure: add Sensirion SDP31 driver

Neil Armstrong (4):
      dt-bindings: iio: add: document the MAX34417 Four-Channel High Dynami=
c Range Power Accumulator
      units: Add MICROOHM_PER_MILLIOHM
      iio: adc: add driver for the MAX34417 Four-Channel High Dynamic Range=
 Power Accumulator
      docs: iio: add documentation for MAX34417 driver

Nikhil Gautam (1):
      iio: chemical: ags02ma: Check for short I2C reads

Niloy Meharchandani (2):
      staging: iio: frequency: ad9834: use devm_mutex_init()
      iio: accel: msa311: use devm_mutex_init()

Nithishvelan M (3):
      staging: iio: impedance-analyzer: ad5933: use guard(mutex) in ad5933_=
show()
      staging: iio: frequency: ad9832: use devm_mutex_init()
      staging: iio: impedance-analyzer: ad5933: use devm_mutex_init()

Nuno S=C3=A1 (4):
      iio: adc: ad7887: fix on-chip reference enable logic
      iio: adc: ad7887: drop platform data support
      iio: adc: ad7266: drop platform data support
      iio: adc: ad7791: drop platform data support

Olivier Louvignes (2):
      dt-bindings: iio: adc: Add the Ingenic X1600 ADC
      iio: adc: Add a driver for the Ingenic X1600 ADC

Olivier Moysan (1):
      iio: adc: stm32-adc: manage characterization voltage diversity

Oscar Alejandro S=C3=A1nchez Lucero (5):
      iio: consumers: fix kernel-doc parameter name in fwnode_iio_channel_g=
et_by_name()
      iio: gts-helper: fix duplicate NOTE section in struct iio_itime_sel_m=
ul
      iio: pressure: abp060mg: Fix max pressure value for abp001pg
      iio: pressure: abp060mg: Check for short I2C transfers
      iio: light: apds9160: Remove duplicate assignment of chip->client

Paulius Zaleckas (5):
      dt-bindings: vendor-prefixes: Add ZillTek Technology
      dt-bindings: iio: pressure: infineon,dps310: Add Zilltek ZTS8032
      iio: pressure: dps310: add per-chip data
      iio: pressure: dps310: add an OF match table
      iio: pressure: dps310: add Zilltek ZTS8032 support

Pawel Zalewski (12):
      iio: accel: use named initializers for acpi_device_id
      iio: adc: use named initializers for acpi_device_id
      iio: dac: use named initializers for acpi_device_id
      iio: gyro: bmg160_i2c: use named initializers for acpi_device_id
      iio: humidity: use named initializers for acpi_device_id
      iio: imu: use named initializers for acpi_device_id
      iio: light: use named initializers for acpi_device_id
      iio: magnetometer: use named initializers for acpi_device_id
      iio: potentiometer: max5487: use named initializers for acpi_device_id
      iio: pressure: use named initializers for acpi_device_id
      iio: proximity: use named initializers for acpi_device_id
      iio: temperature: max30208: use named initializers for acpi_device_id

Pengpeng Hou (3):
      iio: light: vl6180: select triggered buffer support
      iio: proximity: vl53l0x: select triggered buffer support
      iio: adc: ti-ads112c14: select triggered buffer support

Pop Ioan Daniel (2):
      dt-bindings: iio: adc: ad7405: Add ADuM7801/7802/7811/7812 support
      iio: adc: ad7405: Add support for ADuM7801/7802/7811/7812

Pramod Maurya (1):
      dt-bindings: iio: adc: Convert xilinx-xadc bindings to YAML schema

Radu Sabau (8):
      iio: imu: adis: Fix custom reset dispatch in adislib
      iio: imu: adis: Add optional self_test callback
      iio: imu: adis: Add optional init callback
      dt-bindings: iio: imu: Add bindings for ADI ADIS16607
      iio: imu: Add driver for the ADI ADIS16607
      iio: imu: adis16607: Add external clock sync support
      iio: imu: adis16607: Add calibration bias support for gyro/accel
      iio: imu: adis16475: Use the reset timeouts of the ADIS1657x

Raffaele Tranfaglia (8):
      staging: iio: addac: adt7316: use dev_err_probe() for ldac GPIO
      iio: light: al3010: fix out-of-bounds read of the scale table
      iio: light: adux1020: harden sampling frequency table lookup
      iio: test: iio-test-format: check that nothing is written past the st=
ring
      iio: test: iio-test-format: add test case for char format
      iio: light: adux1020: extract the FIFO byte count with FIELD_GET()
      iio: light: adux1020: use guard() to simplify lock handling
      iio: light: adux1020: return early on unsupported channel types

Rickard x Andersson (3):
      iio: adc: ti-ads7924: Wait after hardware reset
      iio: adc: ti-ads7924: Use msleep() for reset pulse
      iio: adc: ti-ads7924: Use reset controller for hardware reset

Rodrigo Alencar (24):
      iio: frequency: ad9910: powerdown fix
      iio: frequency: ad9910: round up FM gain scale
      iio: backend: use the consumer fwnode for named lookups
      iio: backend: add devm_iio_backend_get_optional()
      dt-bindings: iio: frequency: add adi,ad9910-axi-backend
      dt-bindings: iio: frequency: ad9910: add io-backends property
      iio: frequency: ad9910: move channel indexes into a shared header
      iio: frequency: ad9910: add axi backend driver
      iio: frequency: ad9910: support drctl control
      iio: frequency: ad9910: support iio backend
      iio: ABI: add integration_time for output channels
      docs: iio: ad9910: document DRCTL pin control
      lib: kstrtox: support E notation in kstrtoudec64() and kstrtodec64()
      lib: kstrtox: round to nearest, ties to even in kstrto[u]dec64()
      lib: kstrtox: allow a negative scale in kstrto[u]dec64()
      lib: test-kstrtox: add E notation tests for kstrto[u]dec64()
      iio: test: rescale: compare scales against the precision of the output
      iio: core: use kstrtodec64() to parse fixed-point values
      iio: test: add kunit tests for channel info writes
      iio: core: emit channel prefixes into a struct seq_buf
      iio: buffer: add iio_attr_to_buffer() helper
      iio: core: add struct iio_chan_attr and split attribute creation
      iio: event: add struct iio_event_attr
      iio: buffer: add struct iio_buffer_attr

Roman Vivchar (11):
      iio: adc: mt6359-auxadc: correct channel types to IIO_VOLTAGE
      iio: adc: mt6359-auxadc: mask conversion ready bit in mt6358_read_imp
      iio: adc: mt6359-auxadc: fix scale calculation
      iio: light: stk3310: migrate to devm_* API
      dt-bindings: iio: light: stk33xx: add power supply support
      iio: light: stk3310: add vdd regulator support
      dt-bindings: iio: light: stk33xx: add stk3337
      iio: light: stk3310: add stk3337 support
      dt-bindings: iio: light: stk33xx: add stk3331
      iio: light: stk3310: add STK3331-A support
      iio: imu: bmi160: fix SPI initialization and reset sequence

Rupesh Majhi (29):
      iio: pressure: dps310: fix overflow in pressure compensation
      iio: pressure: dps310: use devm_mutex_init()
      iio: pressure: dps310: read buffered samples from the hardware FIFO
      iio: pressure: dps310: derive the drain interval from the watermark
      iio: pressure: dps310: implement .hwfifo_flush_to_buffer()
      iio: pressure: dps310: wait for a new sample after a ratio change
      iio: adc: qcom-spmi-adc5-gen3: fix lock annotations on mutex helpers
      iio: core: annotate the conditional mode claims
      iio: core: mark the mode lock helpers __context_unsafe
      iio: accel: kionix-kx022a: annotate the lock helpers
      iio: adc: meson_saradc: annotate the lock helpers
      iio: buffer-dma: annotate the queue lock helpers
      iio: light: opt3001: mark the interrupt handler __context_unsafe
      iio: light: veml6031x00: annotate the event enable helpers
      iio: enable context analysis for all drivers
      iio: pressure: dps310: reject a zero rate or oversampling ratio
      iio: pressure: dps310: reset the chip at probe
      iio: pressure: dps310: keep the user's settings across a timeout reset
      iio: pressure: dps310: put the chip in standby on remove
      iio: pressure: dps310: don't wait for new temperature in trigger hand=
ler
      dt-bindings: iio: pressure: infineon,dps310: Add interrupts
      iio: pressure: dps310: add a data-ready trigger
      iio: pressure: dps310: sort register field defines high to low
      iio: pressure: dps310: read the coefficients with get_unaligned_be*()
      iio: pressure: dps310: use min() instead of min_t()
      iio: pressure: dps310: use KILO for the Pa to kPa conversion
      iio: pressure: dps310: use time unit macros for sleeps and timeouts
      iio: pressure: dps310: drop the unused i2c_set_clientdata()
      iio: pressure: dps310: include what the driver uses

Ryan Brue (2):
      dt-bindings: iio: adc: mediatek,mt6359-auxadc: add mt6397 PMIC AUXADC
      iio: adc: mt6397-auxadc: add mt6397 PMIC AUXADC driver

Salah Triki (1):
      iio: temperature: tsys02d: Fix state desynchronization on resolution =
write error

Samuel Dionne-Riel (1):
      iio: imu: st_lsm6dsx: Add ACPI ID SMOCF05 for LSM6DS3TR-C

Sanjay Chitroda (21):
      iio: hid-sensors: remove unused iio_dev argument
      iio: hid-sensors: introduce device managed API
      HID: hid-sensor-hub: introduce device managed API
      iio: gyro: hid-sensor-gyro-3d: convert probe and teardown to devm-man=
aged resources
      iio: accel: hid-sensor-accel-3d: convert probe and teardown to devm-m=
anaged resources
      iio: humidity: hid-sensor-humidity: convert probe and teardown to dev=
m-managed resources
      iio: light: hid-sensor-prox: convert probe and teardown to devm-manag=
ed resources
      iio: light: hid-sensor-als: convert probe and teardown to devm-manage=
d resources
      iio: magnetometer: hid-sensor-magn-3d: convert probe and teardown to =
devm-managed resources
      iio: orientation: hid-sensor-incl-3d: convert probe and teardown to d=
evm-managed resources
      iio: orientation: hid-sensor-rotation: convert probe and teardown to =
devm-managed resources
      iio: position: hid-sensor-custom-intel-hinge: convert probe and teard=
own to devm-managed resources
      iio: pressure: hid-sensor-press: convert probe and teardown to devm-m=
anaged resources
      iio: temperature: hid-sensor-temperature: convert probe and teardown =
to devm-managed resources
      iio: Remove redundant probe error messages for HID device drivers
      iio: Remove redundant devm_kmemdup() allocation failure messages
      iio: Use dev_err_probe() in HID IIO device drivers
      iio: add probe error messages to hid humidity and temperature drivers
      iio: Simplify trigger setup error checks
      iio: Simplify callback registration error checks
      iio: magnetometer: hid-sensor-magn-3d: remove redundant probe errors

Shehryar Ahmad (2):
      iio: accel: adis16209: add SPI device ID table
      iio: accel: adis16209: Add OF device ID table

Siqi Chen (2):
      iio: gyro: adxrs290: propagate chip ID read errors
      iio: imu: bmi323: check i2c_transfer() return value

Svyatoslav Ryhel (5):
      iio: core: Export iio_find_channel_from_si() helper
      iio: light: ltr501: Switch to read_avail() op from manual attribute r=
egistration
      iio: light: ltr501: Switch to modern match mechanism
      dt-bindings: iio: light: ltr501: Document LTR659 proximity sensor
      iio: light: ltr501: Add support for the LTR-659PS-01 proximity sensor

Tristan Madani (3):
      iio: light: cm32181: validate ACPI object type in cm32181_acpi_get_cp=
m()
      iio: imu: inv_mpu6050: validate ACPI object types in asus_acpi_get_se=
nsor_info()
      iio: adc: pac1934: validate ACPI _DSM return type and bounds

Vaibhav Chahar (2):
      iio: adc: mcp3564: Use guard() to manage mutex
      iio: adc: palmas_gpadc: Use guard(mutex) to manage locks

Varshini Rajendran (8):
      dt-bindings: iio: adc: at91-sama5d2: document sama7d65
      dt-bindings: iio: adc: at91-sama5d2: document nvmem-cells
      nvmem: add DEFINE_FREE for nvmem_cell_put cleanup
      iio: adc: at91-sama5d2_adc: use cleanup.h for NVMEM buffer
      iio: adc: at91-sama5d2_adc: rework temp calibration layout handling
      iio: adc: at91-sama5d2_adc: add condition to validate calibration data
      iio: adc: at91-sama5d2_adc: remove unnecessary casts in of_device_id
      iio: adc: at91-sama5d2_adc: adapt the driver for sama7d65

Victor Chernyakin (4):
      iio: prepare iio_format_value to handle higher-precision IIO_VAL_DECI=
MAL64_* formats
      iio: add IIO_VAL_DECIMAL64_{ATTO,ZEPTO,YOCTO} formats
      dt-bindings: iio: cdc: add Texas Instruments FDC1004
      iio: cdc: add Texas Instruments FDC1004 driver

Vidhu Sarwal (3):
      dt-bindings: vendor-prefixes: Add Benewake
      dt-bindings: iio: proximity: Add Benewake TF-Luna
      iio: proximity: Add Benewake TF-Luna LiDAR driver

Vineet Thakran (1):
      iio: light: tsl4531: Use device-managed cleanup in probe

Wanhui Fu (3):
      iio: adc: twl6030-gpadc: use devm_add_action_or_reset() to disable IRQ
      iio: adc: twl6030-gpadc: switch to devm_iio_device_register()
      iio: adc: twl6030-gpadc: delete redundant dev_err() messages in probe

Waqar Hameed (2):
      MAINTAINERS: Add Murata IRS-D200 PIR sensor driver
      MAINTAINERS: Add Nicera D3-323-AA PIR sensor driver

Weidong Wang (2):
      iio: pressure: hp206c: Drop the unofficial ACPI ID
      iio: pressure: hp206c: Use a fixed name for the IIO device

Wenqiang Zhao (2):
      iio: accel: adxl345: update period cache after successful write
      iio: accel: adxl345: separate event state from query errors

Xiangwu Lai (1):
      iio: accel: mc3230: Leave chip in standby on mount matrix probe failu=
re

Yu-Ti Kuo (2):
      iio: adc: ina2xx: Fix 32-bit overflow in delay
      iio: adc: ina2xx: Avoid negative sync poll delay

Zhiqi Zhang (1):
      iio: chemical: pms7003: Reject frames with invalid length

Zhu Jun (1):
      tools: iio: Keep the buffer index separate from the acquired fd

Zixin Wang (1):
      iio: light: cm32181: add support for the CM32183

laixiangwu (2):
      iio: gyro: mpu3050: Split data ready trigger enable/disable into help=
ers
      iio: gyro: mpu3050: Fix runtime PM refcount leak in trigger enable pa=
th

 .mailmap                                           |    2 +
 Documentation/ABI/testing/sysfs-bus-iio            |   29 +
 .../testing/sysfs-bus-iio-potentiometer-mcp4531    |    8 -
 .../devicetree/bindings/iio/accel/fsl,mma8452.yaml |    6 +
 Documentation/devicetree/bindings/iio/adc/adc.yaml |    8 +
 .../devicetree/bindings/iio/adc/adi,ad4080.yaml    |    2 +
 .../devicetree/bindings/iio/adc/adi,ad4134.yaml    |  110 +-
 .../devicetree/bindings/iio/adc/adi,ad7405.yaml    |   25 +-
 .../devicetree/bindings/iio/adc/adi,ade9000.yaml   |   29 +-
 .../devicetree/bindings/iio/adc/adi,max34417.yaml  |  103 +
 .../bindings/iio/adc/atmel,sama5d2-adc.yaml        |   22 +
 .../bindings/iio/adc/ingenic,x1600-adc.yaml        |   59 +
 .../devicetree/bindings/iio/adc/lltc,ltc2497.yaml  |   28 +-
 .../bindings/iio/adc/mediatek,mt6359-auxadc.yaml   |    1 +
 .../bindings/iio/adc/renesas,r9a09g077-adc.yaml    |   38 +-
 .../devicetree/bindings/iio/adc/rohm,bd79112.yaml  |   29 +-
 .../bindings/iio/adc/samsung,exynos-adc.yaml       |    1 +
 .../devicetree/bindings/iio/adc/st,stm32-adc.yaml  |   81 +
 .../devicetree/bindings/iio/adc/ti,ads1262.yaml    |  381 ++++
 .../devicetree/bindings/iio/adc/ti,tla2528.yaml    |   91 +
 .../bindings/iio/adc/x-powers,axp209-adc.yaml      |   18 +
 .../devicetree/bindings/iio/adc/xilinx-xadc.txt    |  141 --
 .../devicetree/bindings/iio/adc/xlnx,xadc.yaml     |  164 ++
 .../bindings/iio/adc/xlnx,zynqmp-ams.yaml          |    7 +-
 .../devicetree/bindings/iio/cdc/ti,fdc1004.yaml    |   46 +
 .../bindings/iio/dac/microchip,mcp47a1.yaml        |    2 +-
 .../iio/frequency/adi,ad9910-axi-backend.yaml      |   74 +
 .../bindings/iio/frequency/adi,ad9910.yaml         |   38 +
 .../devicetree/bindings/iio/imu/adi,adis16607.yaml |   94 +
 .../bindings/iio/imu/invensense,icm42600.yaml      |   21 +-
 .../devicetree/bindings/iio/light/ams,as7343.yaml  |   64 +
 .../bindings/iio/light/liteon,ltr501.yaml          |    1 +
 .../bindings/iio/light/sharp,gp2ap002.yaml         |    3 +
 .../bindings/iio/light/sharp,gp2ap020a00f.yaml     |   17 +-
 .../devicetree/bindings/iio/light/stk33xx.yaml     |    7 +
 .../devicetree/bindings/iio/light/ti,opt4001.yaml  |    9 +-
 .../bindings/iio/magnetometer/memsic,mmc5633.yaml  |   61 +
 .../bindings/iio/opensensorfusion,osf.yaml         |   55 +
 .../bindings/iio/potentiometer/adi,ad5246-005.yaml |   54 +
 .../bindings/iio/pressure/aosong,adp810.yaml       |    2 +-
 .../bindings/iio/pressure/infineon,dps310.yaml     |   15 +-
 .../bindings/iio/pressure/sensirion,sdp31.yaml     |   51 +
 .../bindings/iio/proximity/benewake,tf-luna.yaml   |   66 +
 .../bindings/iio/proximity/vishay,vcnl36829.yaml   |   55 +
 .../bindings/iio/temperature/adi,max30210.yaml     |   61 +
 .../devicetree/bindings/rtc/st,m41t93.yaml         |    2 +-
 .../devicetree/bindings/trivial-devices.yaml       |    4 -
 .../devicetree/bindings/vendor-prefixes.yaml       |    8 +
 Documentation/iio/ad4134.rst                       |  127 ++
 Documentation/iio/ad9910.rst                       |   90 +-
 Documentation/iio/ade9000.rst                      |   44 +-
 Documentation/iio/ads112c14.rst                    |  355 ++++
 Documentation/iio/index.rst                        |    4 +
 Documentation/iio/max34417.rst                     |  131 ++
 Documentation/iio/open-sensor-fusion.rst           |   81 +
 MAINTAINERS                                        |  129 +-
 drivers/hid/hid-sensor-hub.c                       |   35 +
 drivers/iio/Kconfig                                |    1 +
 drivers/iio/Makefile                               |    4 +
 drivers/iio/accel/adis16209.c                      |   15 +-
 drivers/iio/accel/adxl345_core.c                   |  130 +-
 drivers/iio/accel/adxl345_i2c.c                    |    2 +-
 drivers/iio/accel/adxl345_spi.c                    |    2 +-
 drivers/iio/accel/adxl355_core.c                   |   19 +-
 drivers/iio/accel/adxl372.c                        |    2 +-
 drivers/iio/accel/adxl380.c                        |    2 +
 drivers/iio/accel/bma180.c                         |    2 +-
 drivers/iio/accel/bma220_core.c                    |    2 +-
 drivers/iio/accel/bma220_spi.c                     |    2 +-
 drivers/iio/accel/bma400_core.c                    |    2 +-
 drivers/iio/accel/bmc150-accel-core.c              |   15 +-
 drivers/iio/accel/bmc150-accel-i2c.c               |   24 +-
 drivers/iio/accel/bmc150-accel-spi.c               |   16 +-
 drivers/iio/accel/da280.c                          |    4 +-
 drivers/iio/accel/fxls8962af-core.c                |   20 +-
 drivers/iio/accel/hid-sensor-accel-3d.c            |   67 +-
 drivers/iio/accel/kionix-kx022a.c                  |    2 +
 drivers/iio/accel/kxcjk-1013.c                     |   43 +-
 drivers/iio/accel/mc3230.c                         |    8 +-
 drivers/iio/accel/mma7660.c                        |    2 +-
 drivers/iio/accel/mma8452.c                        |  142 +-
 drivers/iio/accel/mma9551.c                        |    4 +-
 drivers/iio/accel/mma9551_core.c                   |   15 +-
 drivers/iio/accel/mma9553.c                        |    4 +-
 drivers/iio/accel/msa311.c                         |    5 +-
 drivers/iio/accel/mxc4005.c                        |    8 +-
 drivers/iio/accel/mxc6255.c                        |    4 +-
 drivers/iio/accel/st_accel_i2c.c                   |    4 +-
 drivers/iio/accel/stk8ba50.c                       |   44 +-
 drivers/iio/adc/Kconfig                            |  121 +-
 drivers/iio/adc/Makefile                           |    6 +
 drivers/iio/adc/ad4030.c                           |   13 +-
 drivers/iio/adc/ad4062.c                           |    2 +-
 drivers/iio/adc/ad4080.c                           |   18 +
 drivers/iio/adc/ad4130.c                           |    7 +-
 drivers/iio/adc/ad4134.c                           |  780 ++++++-
 drivers/iio/adc/ad4170-4.c                         |    2 +-
 drivers/iio/adc/ad4691.c                           |    4 +-
 drivers/iio/adc/ad7266.c                           |   57 +-
 drivers/iio/adc/ad7298.c                           |    2 +-
 drivers/iio/adc/ad7405.c                           |   28 +-
 drivers/iio/adc/ad7606.c                           |    8 +-
 drivers/iio/adc/ad7606.h                           |    5 -
 drivers/iio/adc/ad7606_par.c                       |    3 +-
 drivers/iio/adc/ad7606_spi.c                       |    3 +-
 drivers/iio/adc/ad7766.c                           |   14 +-
 drivers/iio/adc/ad7768-1.c                         |   10 +-
 drivers/iio/adc/ad7779.c                           |   20 +-
 drivers/iio/adc/ad7791.c                           |   26 +-
 drivers/iio/adc/ad7887.c                           |   36 +-
 drivers/iio/adc/ad799x.c                           |   11 +-
 drivers/iio/adc/ad_sigma_delta.c                   |   17 +-
 drivers/iio/adc/ade9000.c                          |   76 +-
 drivers/iio/adc/at91-sama5d2_adc.c                 |  130 +-
 drivers/iio/adc/at91_adc.c                         |    6 +-
 drivers/iio/adc/cc10001_adc.c                      |   22 +-
 drivers/iio/adc/cros_ec_pwrmon.c                   |  366 ++++
 drivers/iio/adc/exynos_adc.c                       |   66 +-
 drivers/iio/adc/hx711.c                            |   20 +-
 drivers/iio/adc/imx93_adc.c                        |    1 -
 drivers/iio/adc/ina2xx-adc.c                       |   17 +-
 drivers/iio/adc/ingenic-x1600-adc.c                |  269 +++
 drivers/iio/adc/ltc2378.c                          |    4 +-
 drivers/iio/adc/ltc2496.c                          |    1 +
 drivers/iio/adc/ltc2497-core.c                     |  212 +-
 drivers/iio/adc/ltc2497.c                          |   47 +-
 drivers/iio/adc/ltc2497.h                          |   44 +-
 drivers/iio/adc/max1027.c                          |    6 +-
 drivers/iio/adc/max34417.c                         |  848 ++++++++
 drivers/iio/adc/mcp320x.c                          |    2 +-
 drivers/iio/adc/mcp3422.c                          |    8 +
 drivers/iio/adc/mcp3564.c                          |  103 +-
 drivers/iio/adc/meson_saradc.c                     |    2 +
 drivers/iio/adc/mt6359-auxadc.c                    |   94 +-
 drivers/iio/adc/mt6360-adc.c                       |    3 +-
 drivers/iio/adc/mt6397-auxadc.c                    |  394 ++++
 drivers/iio/adc/mxs-lradc-adc.c                    |    2 +-
 drivers/iio/adc/nxp-sar-adc.c                      |    3 +-
 drivers/iio/adc/pac1921.c                          |    2 +-
 drivers/iio/adc/pac1934.c                          |   33 +-
 drivers/iio/adc/palmas_gpadc.c                     |  126 +-
 drivers/iio/adc/qcom-spmi-adc5-gen3.c              |   63 +-
 drivers/iio/adc/qcom-spmi-adc5.c                   |    6 +
 drivers/iio/adc/qcom-vadc-common.c                 |   16 +
 drivers/iio/adc/rcar-gyroadc.c                     |    4 +-
 drivers/iio/adc/rockchip_saradc.c                  |   10 +-
 drivers/iio/adc/rohm-bd79112.c                     |  112 +-
 drivers/iio/adc/rzt2h_adc.c                        |  330 ++-
 drivers/iio/adc/stm32-adc-core.c                   |  108 +-
 drivers/iio/adc/stm32-adc-core.h                   |   21 +
 drivers/iio/adc/stm32-adc.c                        |  617 +++++-
 drivers/iio/adc/stm32-dfsdm-adc.c                  |    3 +-
 drivers/iio/adc/sun20i-gpadc-iio.c                 |   20 +-
 drivers/iio/adc/ti-adc081c.c                       |    2 +-
 drivers/iio/adc/ti-adc108s102.c                    |    2 +-
 drivers/iio/adc/ti-adc128s052.c                    |    2 +-
 drivers/iio/adc/ti-adc161s626.c                    |    3 +-
 drivers/iio/adc/ti-ads1015.c                       |   50 +-
 drivers/iio/adc/ti-ads1119.c                       |    2 +-
 drivers/iio/adc/ti-ads112c14.c                     |  225 ++-
 drivers/iio/adc/ti-ads1262.c                       | 2136 ++++++++++++++++=
++++
 drivers/iio/adc/ti-ads131e08.c                     |    2 +-
 drivers/iio/adc/ti-ads7924.c                       |   33 +-
 drivers/iio/adc/ti-tla2528.c                       |  220 ++
 drivers/iio/adc/ti-tsc2046.c                       |    3 +-
 drivers/iio/adc/ti_am335x_adc.c                    |    8 +-
 drivers/iio/adc/twl6030-gpadc.c                    |   50 +-
 drivers/iio/adc/versal-sysmon-core.c               |   19 +-
 drivers/iio/adc/versal-sysmon.h                    |    4 +
 drivers/iio/adc/xilinx-ams.c                       |   57 +-
 drivers/iio/adc/xilinx-xadc-core.c                 |  407 ++--
 drivers/iio/adc/xilinx-xadc-events.c               |   78 +-
 drivers/iio/adc/xilinx-xadc.h                      |   97 +-
 drivers/iio/addac/ad74115.c                        |    5 +-
 drivers/iio/addac/ad74413r.c                       |    7 +-
 drivers/iio/afe/iio-rescale.c                      |    2 +-
 drivers/iio/buffer/industrialio-buffer-dma.c       |    2 +
 drivers/iio/buffer/industrialio-buffer-dmaengine.c |    5 +-
 drivers/iio/cdc/Kconfig                            |   11 +
 drivers/iio/cdc/Makefile                           |    1 +
 drivers/iio/cdc/fdc1004.c                          |  494 +++++
 drivers/iio/chemical/ags02ma.c                     |    6 +
 drivers/iio/chemical/atlas-sensor.c                |    4 +-
 drivers/iio/chemical/ccs811.c                      |    4 +-
 drivers/iio/chemical/ens160_core.c                 |    5 +-
 drivers/iio/chemical/pms7003.c                     |    3 +-
 drivers/iio/chemical/scd30.h                       |    2 +
 drivers/iio/chemical/scd30_core.c                  |    6 +-
 drivers/iio/chemical/sgp30.c                       |    2 +-
 .../common/cros_ec_sensors/cros_ec_sensors_core.c  |   32 +-
 .../iio/common/hid-sensors/hid-sensor-trigger.c    |   38 +-
 .../iio/common/hid-sensors/hid-sensor-trigger.h    |    5 +-
 drivers/iio/common/scmi_sensors/scmi_iio.c         |    7 +-
 drivers/iio/common/ssp_sensors/ssp_dev.c           |    2 +-
 drivers/iio/common/ssp_sensors/ssp_iio.c           |   28 +-
 drivers/iio/common/st_sensors/st_sensors_trigger.c |    2 +-
 drivers/iio/dac/ad5529r.c                          |   29 +-
 drivers/iio/dac/ad5592r.c                          |    2 +-
 drivers/iio/dac/ad5593r.c                          |    2 +-
 drivers/iio/dac/ad5686.h                           |    2 +-
 drivers/iio/dac/ad5766.c                           |    4 +-
 drivers/iio/dac/mcp47a1.c                          |    4 +-
 drivers/iio/dummy/iio_simple_dummy.c               |   10 +
 drivers/iio/frequency/Kconfig                      |   19 +
 drivers/iio/frequency/Makefile                     |    1 +
 drivers/iio/frequency/ad9910-axi-backend.c         |  555 +++++
 drivers/iio/frequency/ad9910.c                     |  441 +++-
 drivers/iio/frequency/ad9910.h                     |   44 +
 drivers/iio/gyro/adis16080.c                       |   17 +-
 drivers/iio/gyro/adis16130.c                       |   12 +-
 drivers/iio/gyro/adis16136.c                       |   14 +-
 drivers/iio/gyro/adis16260.c                       |    9 +-
 drivers/iio/gyro/adxrs290.c                        |   48 +-
 drivers/iio/gyro/adxrs450.c                        |   19 +-
 drivers/iio/gyro/bmg160_core.c                     |   18 +-
 drivers/iio/gyro/bmg160_i2c.c                      |    2 +-
 drivers/iio/gyro/fxas21002c_core.c                 |  172 +-
 drivers/iio/gyro/hid-sensor-gyro-3d.c              |   70 +-
 drivers/iio/gyro/itg3200_buffer.c                  |    3 +-
 drivers/iio/gyro/mpu3050-core.c                    |  248 ++-
 drivers/iio/gyro/st_gyro_buffer.c                  |    1 -
 drivers/iio/gyro/st_gyro_core.c                    |    7 +-
 drivers/iio/gyro/st_gyro_i2c.c                     |    6 +-
 drivers/iio/gyro/st_gyro_spi.c                     |    4 +-
 drivers/iio/health/afe4403.c                       |    9 +-
 drivers/iio/health/afe4404.c                       |   10 +-
 drivers/iio/health/max30102.c                      |   27 +-
 drivers/iio/humidity/am2315.c                      |   21 +-
 drivers/iio/humidity/hdc100x.c                     |   78 +-
 drivers/iio/humidity/hid-sensor-humidity.c         |   48 +-
 drivers/iio/humidity/hts221.h                      |    2 +-
 drivers/iio/humidity/hts221_buffer.c               |    4 +-
 drivers/iio/humidity/hts221_i2c.c                  |    2 +-
 drivers/iio/iio_core.h                             |   75 +-
 drivers/iio/imu/Kconfig                            |   12 +
 drivers/iio/imu/Makefile                           |    1 +
 drivers/iio/imu/adis.c                             |   15 +-
 drivers/iio/imu/adis16475.c                        |   18 +-
 drivers/iio/imu/adis16607.c                        | 1049 ++++++++++
 drivers/iio/imu/adis_buffer.c                      |    2 +
 drivers/iio/imu/bmi160/bmi160.h                    |    8 -
 drivers/iio/imu/bmi160/bmi160_core.c               |   48 +-
 drivers/iio/imu/bmi160/bmi160_i2c.c                |    6 +-
 drivers/iio/imu/bmi160/bmi160_spi.c                |    4 +-
 drivers/iio/imu/bmi270/bmi270_core.c               |   26 +-
 drivers/iio/imu/bmi270/bmi270_i2c.c                |    4 +-
 drivers/iio/imu/bmi323/bmi323_core.c               |   29 +-
 drivers/iio/imu/bmi323/bmi323_i2c.c                |    4 +-
 drivers/iio/imu/bno055/bno055.c                    |   11 +-
 drivers/iio/imu/fxos8700_i2c.c                     |    2 +-
 drivers/iio/imu/fxos8700_spi.c                     |    2 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600.h        |   11 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c  |   19 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c |   18 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_core.c   |   41 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c   |   19 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_temp.c   |   10 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607.h        |  175 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_accel.c  |  202 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_core.c   |  389 +++-
 drivers/iio/imu/inv_icm42607/inv_icm42607_gyro.c   |   13 +-
 drivers/iio/imu/inv_icm42607/inv_icm42607_i2c.c    |    6 +
 drivers/iio/imu/inv_icm42607/inv_icm42607_temp.c   |   12 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_acpi.c         |    7 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_aux.c          |    6 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c         |   95 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_i2c.c          |    4 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_iio.h          |    4 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_magn.c         |   14 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_magn.h         |    5 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_spi.c          |    2 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c      |    4 +
 drivers/iio/imu/kmx61.c                            |   26 +-
 drivers/iio/imu/smi240.c                           |   13 +-
 drivers/iio/imu/smi330/smi330_core.c               |    6 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_buffer.c     |   17 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c       |    5 +-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_i2c.c        |    5 +-
 drivers/iio/imu/st_lsm9ds0/st_lsm9ds0_i2c.c        |    2 +-
 drivers/iio/industrialio-backend.c                 |   40 +-
 drivers/iio/industrialio-buffer.c                  |  154 +-
 drivers/iio/industrialio-core.c                    |  710 +++----
 drivers/iio/industrialio-debugfs.c                 |  165 ++
 drivers/iio/industrialio-event.c                   |   99 +-
 drivers/iio/industrialio-trigger.c                 |   21 +-
 drivers/iio/inkern.c                               |   14 +-
 drivers/iio/light/Kconfig                          |   25 +-
 drivers/iio/light/Makefile                         |    1 +
 drivers/iio/light/acpi-als.c                       |    4 +-
 drivers/iio/light/adux1020.c                       |  173 +-
 drivers/iio/light/al3010.c                         |    3 +
 drivers/iio/light/al3320a.c                        |    2 +-
 drivers/iio/light/apds9160.c                       |    1 -
 drivers/iio/light/apds9960.c                       |  106 +-
 drivers/iio/light/as73211.c                        |    3 +-
 drivers/iio/light/as7343.c                         |  485 +++++
 drivers/iio/light/cm32181.c                        |   15 +-
 drivers/iio/light/gp2ap002.c                       |   88 +-
 drivers/iio/light/gp2ap020a00f.c                   |  174 +-
 drivers/iio/light/hid-sensor-als.c                 |   59 +-
 drivers/iio/light/hid-sensor-prox.c                |   60 +-
 drivers/iio/light/isl29018.c                       |    6 +-
 drivers/iio/light/isl29125.c                       |   29 +-
 drivers/iio/light/jsa1212.c                        |    2 +-
 drivers/iio/light/ltr501.c                         |  433 ++--
 drivers/iio/light/max44000.c                       |   62 +-
 drivers/iio/light/max44009.c                       |   48 +-
 drivers/iio/light/opt3001.c                        |    1 +
 drivers/iio/light/opt4001.c                        |  166 +-
 drivers/iio/light/opt4060.c                        |    7 +-
 drivers/iio/light/pa12203001.c                     |   61 +-
 drivers/iio/light/rpr0521.c                        |   62 +-
 drivers/iio/light/si1145.c                         |    5 +-
 drivers/iio/light/st_uvis25_core.c                 |    2 +-
 drivers/iio/light/stk3310.c                        |   63 +-
 drivers/iio/light/tsl2583.c                        |   27 +-
 drivers/iio/light/tsl2591.c                        |   46 +-
 drivers/iio/light/tsl4531.c                        |   32 +-
 drivers/iio/light/us5182d.c                        |   34 +-
 drivers/iio/light/vcnl4000.c                       |    4 +-
 drivers/iio/light/vcnl4035.c                       |    5 +-
 drivers/iio/light/veml3328.c                       |    4 +-
 drivers/iio/light/veml6031x00.c                    |    2 +
 drivers/iio/light/vl6180.c                         |    4 +-
 drivers/iio/magnetometer/ak8975.c                  |   14 +-
 drivers/iio/magnetometer/als31300.c                |    2 +-
 drivers/iio/magnetometer/bmc150_magn.c             |    1 -
 drivers/iio/magnetometer/hid-sensor-magn-3d.c      |   97 +-
 drivers/iio/magnetometer/mmc35240.c                |    2 +-
 drivers/iio/magnetometer/mmc5633.c                 |   44 +-
 drivers/iio/magnetometer/rm3100-core.c             |   14 +-
 drivers/iio/orientation/hid-sensor-incl-3d.c       |   73 +-
 drivers/iio/orientation/hid-sensor-rotation.c      |   60 +-
 .../iio/position/hid-sensor-custom-intel-hinge.c   |   62 +-
 drivers/iio/potentiometer/Kconfig                  |   10 +-
 drivers/iio/potentiometer/max5487.c                |    6 +-
 drivers/iio/potentiometer/mcp4018.c                |   65 +-
 drivers/iio/potentiostat/lmp91000.c                |   15 +-
 drivers/iio/pressure/Kconfig                       |   18 +-
 drivers/iio/pressure/Makefile                      |    3 +-
 drivers/iio/pressure/abp060mg.c                    |    6 +-
 drivers/iio/pressure/adp810.c                      |    4 +-
 drivers/iio/pressure/bmp280-core.c                 |    4 +-
 drivers/iio/pressure/dps310.c                      |  926 +++++++--
 drivers/iio/pressure/hid-sensor-press.c            |   65 +-
 drivers/iio/pressure/hp206c.c                      |   10 +-
 drivers/iio/pressure/mpl3115.c                     |    2 +-
 drivers/iio/pressure/mprls0025pa.c                 |    4 +-
 drivers/iio/pressure/ms5611_core.c                 |    4 +-
 drivers/iio/pressure/sdp31.c                       |  243 +++
 drivers/iio/pressure/st_pressure_i2c.c             |    2 +-
 drivers/iio/proximity/Kconfig                      |   24 +
 drivers/iio/proximity/Makefile                     |    2 +
 drivers/iio/proximity/aw96103.c                    |   43 +-
 drivers/iio/proximity/irsd200.c                    |    4 +-
 drivers/iio/proximity/isl29501.c                   |   15 +-
 drivers/iio/proximity/sx9310.c                     |   96 +-
 drivers/iio/proximity/sx9324.c                     |   91 +-
 drivers/iio/proximity/sx9360.c                     |  100 +-
 drivers/iio/proximity/sx9500.c                     |    8 +-
 drivers/iio/proximity/sx_common.c                  |   25 +-
 drivers/iio/proximity/tf-luna.c                    |  260 +++
 drivers/iio/proximity/vcnl36829.c                  |  298 +++
 drivers/iio/proximity/vl53l0x-i2c.c                |    2 +-
 drivers/iio/proximity/vl53l1x-i2c.c                |    4 +-
 drivers/iio/sensorhubs/Kconfig                     |    7 +
 drivers/iio/sensorhubs/Makefile                    |    3 +
 drivers/iio/sensorhubs/osf/Kconfig                 |   15 +
 drivers/iio/sensorhubs/osf/Makefile                |    6 +
 drivers/iio/sensorhubs/osf/osf_core.c              |  460 +++++
 drivers/iio/sensorhubs/osf/osf_core.h              |   75 +
 drivers/iio/sensorhubs/osf/osf_iio.c               |  288 +++
 drivers/iio/sensorhubs/osf/osf_iio.h               |   22 +
 drivers/iio/sensorhubs/osf/osf_protocol.c          |  215 ++
 drivers/iio/sensorhubs/osf/osf_protocol.h          |   99 +
 drivers/iio/sensorhubs/osf/osf_serdev.c            |  151 ++
 drivers/iio/sensorhubs/osf/osf_stream.c            |  230 +++
 drivers/iio/sensorhubs/osf/osf_stream.h            |   53 +
 drivers/iio/temperature/Kconfig                    |   13 +
 drivers/iio/temperature/Makefile                   |    1 +
 drivers/iio/temperature/hid-sensor-temperature.c   |   43 +-
 drivers/iio/temperature/ltc2983.c                  |   20 +-
 drivers/iio/temperature/max30208.c                 |    2 +-
 drivers/iio/temperature/max30210.c                 |  860 ++++++++
 drivers/iio/temperature/tmp006.c                   |   22 +-
 drivers/iio/temperature/tsys02d.c                  |   18 +-
 drivers/iio/test/Kconfig                           |   14 +
 drivers/iio/test/Makefile                          |    1 +
 drivers/iio/test/iio-test-channel-write.c          |  360 ++++
 drivers/iio/test/iio-test-format.c                 |  137 +-
 drivers/iio/test/iio-test-rescale.c                |   60 +-
 drivers/media/pci/mgb4/mgb4_trigger.c              |    2 +-
 drivers/mfd/cros_ec_dev.c                          |    9 +
 drivers/staging/iio/Kconfig                        |    1 -
 drivers/staging/iio/Makefile                       |    1 -
 drivers/staging/iio/adc/Kconfig                    |   18 -
 drivers/staging/iio/adc/Makefile                   |    6 -
 drivers/staging/iio/adc/ad7816.c                   |  464 -----
 drivers/staging/iio/addac/adt7316.c                |  134 +-
 drivers/staging/iio/frequency/ad9832.c             |    5 +-
 drivers/staging/iio/frequency/ad9834.c             |   76 +-
 drivers/staging/iio/impedance-analyzer/ad5933.c    |   42 +-
 .../dt-bindings/iio/adc/mediatek,mt6397-auxadc.h   |    9 +
 include/linux/hid-sensor-hub.h                     |   26 +
 include/linux/iio/adc/qcom-vadc-common.h           |    3 +
 include/linux/iio/backend.h                        |    2 +
 include/linux/iio/buffer_impl.h                    |    3 +
 include/linux/iio/common/cros_ec_sensors_core.h    |   18 +-
 include/linux/iio/common/ssp_sensors.h             |    2 -
 include/linux/iio/consumer.h                       |    2 +-
 include/linux/iio/iio-gts-helper.h                 |    4 +-
 include/linux/iio/iio.h                            |   16 +-
 include/linux/iio/imu/adis.h                       |   26 +-
 include/linux/iio/sysfs.h                          |    9 -
 include/linux/iio/types.h                          |    3 +
 include/linux/kstrtox.h                            |    4 +-
 include/linux/math.h                               |    7 +
 include/linux/nvmem-consumer.h                     |    3 +
 include/linux/platform_data/ad7266.h               |   50 -
 include/linux/platform_data/ad7791.h               |   18 -
 include/linux/platform_data/ad7887.h               |   21 -
 include/linux/pwrseq/consumer.h                    |    6 +
 include/linux/unaligned.h                          |   27 +
 include/linux/units.h                              |    2 +
 lib/kstrtox.c                                      |  131 +-
 lib/test-kstrtox.c                                 |  246 ++-
 tools/iio/iio_generic_buffer.c                     |   17 +-
 tools/iio/iio_utils.c                              |    7 +-
 428 files changed, 23103 insertions(+), 5425 deletions(-)
 delete mode 100644 Documentation/ABI/testing/sysfs-bus-iio-potentiometer-m=
cp4531
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,max34417.=
yaml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ingenic,x1600=
-adc.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ti,ads1262.ya=
ml
 create mode 100644 Documentation/devicetree/bindings/iio/adc/ti,tla2528.ya=
ml
 delete mode 100644 Documentation/devicetree/bindings/iio/adc/xilinx-xadc.t=
xt
 create mode 100644 Documentation/devicetree/bindings/iio/adc/xlnx,xadc.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/cdc/ti,fdc1004.ya=
ml
 create mode 100644 Documentation/devicetree/bindings/iio/frequency/adi,ad9=
910-axi-backend.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/imu/adi,adis16607=
.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/light/ams,as7343.=
yaml
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/mems=
ic,mmc5633.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/opensensorfusion,=
osf.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/potentiometer/adi=
,ad5246-005.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/sensirio=
n,sdp31.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/benewak=
e,tf-luna.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/vishay,=
vcnl36829.yaml
 create mode 100644 Documentation/devicetree/bindings/iio/temperature/adi,m=
ax30210.yaml
 create mode 100644 Documentation/iio/ad4134.rst
 create mode 100644 Documentation/iio/ads112c14.rst
 create mode 100644 Documentation/iio/max34417.rst
 create mode 100644 Documentation/iio/open-sensor-fusion.rst
 create mode 100644 drivers/iio/adc/cros_ec_pwrmon.c
 create mode 100644 drivers/iio/adc/ingenic-x1600-adc.c
 create mode 100644 drivers/iio/adc/max34417.c
 create mode 100644 drivers/iio/adc/mt6397-auxadc.c
 create mode 100644 drivers/iio/adc/ti-ads1262.c
 create mode 100644 drivers/iio/adc/ti-tla2528.c
 create mode 100644 drivers/iio/cdc/fdc1004.c
 create mode 100644 drivers/iio/frequency/ad9910-axi-backend.c
 create mode 100644 drivers/iio/frequency/ad9910.h
 create mode 100644 drivers/iio/imu/adis16607.c
 create mode 100644 drivers/iio/industrialio-debugfs.c
 create mode 100644 drivers/iio/light/as7343.c
 create mode 100644 drivers/iio/pressure/sdp31.c
 create mode 100644 drivers/iio/proximity/tf-luna.c
 create mode 100644 drivers/iio/proximity/vcnl36829.c
 create mode 100644 drivers/iio/sensorhubs/Kconfig
 create mode 100644 drivers/iio/sensorhubs/Makefile
 create mode 100644 drivers/iio/sensorhubs/osf/Kconfig
 create mode 100644 drivers/iio/sensorhubs/osf/Makefile
 create mode 100644 drivers/iio/sensorhubs/osf/osf_core.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_core.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_iio.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_iio.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_protocol.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_protocol.h
 create mode 100644 drivers/iio/sensorhubs/osf/osf_serdev.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_stream.c
 create mode 100644 drivers/iio/sensorhubs/osf/osf_stream.h
 create mode 100644 drivers/iio/temperature/max30210.c
 create mode 100644 drivers/iio/test/iio-test-channel-write.c
 delete mode 100644 drivers/staging/iio/adc/Kconfig
 delete mode 100644 drivers/staging/iio/adc/Makefile
 delete mode 100644 drivers/staging/iio/adc/ad7816.c
 create mode 100644 include/dt-bindings/iio/adc/mediatek,mt6397-auxadc.h
 delete mode 100644 include/linux/platform_data/ad7266.h
 delete mode 100644 include/linux/platform_data/ad7791.h
 delete mode 100644 include/linux/platform_data/ad7887.h
