Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756381;
	b=j1KrSwD/h4MdEtx/jDXs/q3so0gCyZ2/ytsRglssuL6lHS4FwTuiBa/0kEUwLGGlHx4r
	 E0Mkwuacge6JUaAc3OM0j5xrrSpqHw6YiBAF3gBeYTQIhkpbCxkamWcb/43oaCEW28gV6
	 lNitxOGUuaZntlu5Ic47duoziCKVOZRJhTUJf1ykwAkDctgxqV+hNxjlec79ZThWWYgWN
	 yLNKoDQI+YSkmU13LyerAfywe4oj//F3ukI0mFug4ObvSMp7jklbu8mMVL6i361ypESlg
	 d1UjK8DCMT2PJLUa5mwNQPyt8T4/FpB7XJqejExsINQjvt9GUyT35xKbYxIjmyeweeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756381;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ppfMD6E+UngXomjidWMPfr4XIao0MUL0q2jyHkkt6uc=;
	b=cAlNXX8Q6uRSSNIJwe56OpHtAUvwEthcxqIDqH993RM/+CMi+yQVWltUNoCyC2gcqPlj
	 37mTr/J132gD8EmNBNFZIodnp0sBtsIm07VbhgBB9IcX0Mx0lXASyMaaak2WxfwQeskG2
	 FgT7DaIuOpwum4cYhpZyXeX4P+Mq1nCo4C9cFlK0Rlo/v5z+MCmIg9A4dU2pkQ8qmDHdB
	 7NPBQW1A2zbCTivZSir5Sp4CGULwIMLf4Uo2P+Ilw6iMJXYeSDFyvF2Hz0WWydlshbBw+
	 w4yWMqkslaDLEYVL3HdycfUK3gFbLa9SBI/J8H3J3+0ss/u+JJsiQDn1x/7vCUOExrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba00BUcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E014F606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 18:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba00BUcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B717A1F00936;
	Tue,  8 Dec 2026 18:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756380;
	bh=ppfMD6E+UngXomjidWMPfr4XIao0MUL0q2jyHkkt6uc=;
	h=Date:From:To:Subject;
	b=Ba00BUcC/PqpoSqSSMv7vX5Co0NcESRiAJm/qARXfOkU9OB/iZrhzQAbpsVlQv1zC
	 mS0J3E3KfiDEy6TEaxpjrugdxpaeYh87n1UELEB73RNwy5fNrwQmki4crzayV9DhFL
	 v9nZBMgtpXClcRgIujiehKvY+NBX0nyFr3Z2+No9U0P4iXowCIf6xNp32gt32A66zl
	 17iwSqYOE6Alkl7/20GiD39D1lTqjPrHdv/VBptmogn+YpFVJvRmj/V4rgnUOYaHQ+
	 cZOEr++7OEUjf7l1fkmp1qMb42uDhsiTC2D6xENzYCwIfLoSEw+GPXBZkN5DKFYx3E
	 DfrgzA/WBzg6Q==
Date: Tue, 8 Dec 2026 18:59:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: gregkh@linuxfoundation.org, linux-iio@vger.kernel.org
Subject: [PULL] IIO: 2nd set of fixes for 7.4 (or merge window given
 timing).
Message-ID: <20261208185937.4bf41458@jic23-hlaptop>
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

  https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git tags/iio-fi=
xes-for-7.4b

for you to fetch changes up to 23c47e17ad8c18057f17be2a5beeccde9b5ca112:

  iio: common: ssp_sensors: Use __packed instead of __packed__ (2026-11-30 =
23:13:58 +0000)

----------------------------------------------------------------
IIO: 2nd set of fixes for the 7.4 cycle (or 7.5 merge window if too late)

The usual mixed bag of recently introduce problems and ancient ones.
Given high fix volume many other fixes are queued up for the merge
windoow rather than in this set which might go sooner.

iio-buffer
- Hold reference to the DMA-BUF to ensure it doesn't go away whilst still
  attached.
- Fix DMA fence references and associated lifetimes.
- Fix a UAF of the bounce buffer used for the unaligned helper.
- Fix corner case of timestamp placement by using the location for
  the timestamp that we already have cached instead of computing it
  again (wrongly!)
iio-triggers
- Fix a race in storing current trigger resulting in UAF.
hrtimer-trigger
- UAF fix as memory freed in the unregisteration path, not configfs release.
adi,adxl345
- Prevent a fifo buffer overflow due to missing brackets.
adi,axi-dac
- Arguments to axi_dac_set_sample_rate() were swapped.
- Reject ODR values that are below the first one supported by the
  driver (they are valid for some parts).
adi,ltc2473
- Wrong differential offset.
freescale,mxs-lradc
- Fix wrong ordering of interrupts (yaml conversion bug)
- Fix a UAF of the trigger on removal due to wrong devm parent.
google,cros_ec
- Unregister the right fifo callback slot.
invensense,mpu6050
- Avoid deadlock that might happen by not holding lock when unregistering
  the irq.
renesas,rzg2l
- Add a fwnode_xlate() to deal with sparse numbering.
rohm,bd79703
- Fix full scale voltage as not all channels use same references.
rohm,bh1745
- Fix access to 16 bit registers which had a bunch of endian and storage
  size related bugs.
samsung,ssp
- Fix a broken packed marking that ends up declaring an instance called
  __packed__ rather than packing the structure.
st,lsm6dsx
- Set ts_sensitivity for all parts as it is used even if freq_fine
  is not set.
taos,tsl2591
- Avoid an infinite recursion on threshold boundary case.
ti,pac1934
- Fix allocation due to sizeof(pointer) rather than sizeof(object) and
  a possible overflow.
vishay,vcnl4035
- Fix swapped channels in raw readback.

----------------------------------------------------------------
Andy Shevchenko (1):
      iio: common: ssp_sensors: Use __packed instead of __packed__

Arnav Kapoor (1):
      iio: light: bh1745: fix 16-bit register accesses

Biju Das (1):
      iio: adc: rzg2l_adc: Add fwnode_xlate() callback

Changyul Lee (1):
      iio: trigger: free hrtimer and loop triggers on configfs release

Fabio Estevam (2):
      dt-bindings: mfd: mxs-lradc: Fix interrupt order
      iio: adc: mxs-lradc: Fix trigger use-after-free on removal

Hungyu Lin (1):
      iio: light: vcnl4035: Fix swapped raw channel readings

Josef Bacik (2):
      iio: buffer: let the block keep its DMA fence
      iio: imu: inv_mpu6050: don't disable the IRQ under lock

Lee Jones (4):
      iio: light: tsl2591: Prevent infinite recursion on threshold boundari=
es
      iio: accel: adxl313: Prevent FIFO buffer overflow in adxl313_fifo_tra=
nsfer()
      iio: accel: adxl313: Reject sub-base ODR codes in adxl313_read_raw()
      iio: adc: pac1934: Fix custom attribute allocation and channel bounds

Matti Vaittinen (1):
      iio: dac: rohm-bd79703: Fix full-scale voltages

Nuno S=C3=A1 (2):
      iio: dac: adi-axi-dac: fix swapped arguments in axi_dac_set_sample_ra=
te()
      iio: buffer: fix bounce buffer use-after-free on unregister

Phil Williams (1):
      iio: imu: st_lsm6dsx: set ts_sensitivity on parts without freq_fine

Satyam Gupta (1):
      iio: cros_ec: Use platform sensor_num to unregister FIFO callback

Xu Rao (1):
      iio: adc: ltc2471: Fix LTC2473 differential offset

Yaohan Li (1):
      iio: buffer: hold a reference while DMA-BUF is attached

Yu Zhang (1):
      iio: trigger: fix use-after-free in current_trigger_store() on concur=
rent writers

liu haojie (1):
      iio: buffer: use cached timestamp offset in demux

 .../devicetree/bindings/mfd/mxs-lradc.yaml         |  8 +--
 drivers/iio/accel/adxl313.h                        |  2 +-
 drivers/iio/accel/adxl313_core.c                   | 13 +++-
 drivers/iio/adc/ltc2471.c                          |  3 +-
 drivers/iio/adc/mxs-lradc-adc.c                    |  2 +-
 drivers/iio/adc/pac1934.c                          | 31 ++++-----
 drivers/iio/adc/rzg2l_adc.c                        | 14 ++++
 .../common/cros_ec_sensors/cros_ec_sensors_core.c  | 14 ++--
 drivers/iio/common/ssp_sensors/ssp_dev.c           |  2 +-
 drivers/iio/dac/adi-axi-dac.c                      |  2 +-
 drivers/iio/dac/rohm-bd79703.c                     | 77 ++++++++++++++----=
----
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c         | 19 +++++-
 drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c       |  3 +
 drivers/iio/industrialio-buffer.c                  | 34 ++++++----
 drivers/iio/industrialio-core.c                    |  1 +
 drivers/iio/industrialio-trigger.c                 | 60 +++++++++--------
 drivers/iio/light/bh1745.c                         | 35 ++++++----
 drivers/iio/light/tsl2591.c                        | 25 ++++---
 drivers/iio/light/vcnl4035.c                       |  2 +-
 drivers/iio/trigger/iio-trig-hrtimer.c             | 13 +++-
 drivers/iio/trigger/iio-trig-loop.c                | 17 +++--
 21 files changed, 242 insertions(+), 135 deletions(-)
