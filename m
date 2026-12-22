Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959758;
	b=d1hAWgBkrbBEvMIbiTikU5Wh59Ptx+87jd+saiP0K3f65Am7OysKDALJ3E6N0JthlfEI
	 1RAmWkdZV/8KF7BOwnIXbhAos6T0gIhh8XQsihD5w0IDV9bVDHHqzaYpYzUu8lqlNKeW3
	 4TAqgj1NJoxcUOcO26v3ySQDTuWWbhGRIpcO1kemJasuSbk4U2bPuu27ez/t6zFSmMzsi
	 AyktTeEErPsQs2RxLzT1TbDkQj9YfKkd1tOXl2XEyXEOPeu01Lxjb9D4jpRv7y0jtSKDU
	 cCGFmZ4H/Ne8FxIm4rZt/Z1U2trVCbY91CBmQZbz62qhW+49OEYPTqOiIkJJ0+TU4Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WSZqPBoFLBngxAYVKnIY0ChIEUXv+XuboqGV9KSLj8c=;
	b=yaM29zpMOGgrZd0vy6iAN8C9kthnCp8ZmPVmuPIlO6F5lnUDpCsRltGTHy6hfSnZ31k5
	 zdGUJn5FIJDhJzAF+zevUcK6bM9r6tfB5FGlV8Qr6ask+24FXKqgbjJD3Tgj/X8ax8PeI
	 Y62Cd+bw8o2r1TzGksySzvEQVgghaI5FkLSsbEGQGfiHvdiPJTwKGHSeByy/OyfXPzpWb
	 Cjnsq0P+V97kES1NZQVwjl+5eOLTql6Mm+pXaenza3Dnp7s+DNGdjahAKO2fEx1/38jLW
	 bPGp5o6YrDOKdxDKQrl3i1P96iNZFXj5Y8lJskTTK+RJQ3D8o83WxNWu0uLy9v64wZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdOUrgvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040E606A334;
	Tue, 22 Dec 2026 17:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdOUrgvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C122A1F000D9;
	Tue, 22 Dec 2026 17:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959758;
	bh=WSZqPBoFLBngxAYVKnIY0ChIEUXv+XuboqGV9KSLj8c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZdOUrgvBa/UowaqQwWwWE8rAsUs9HfnDHb0A4jOaoxsC5JmKI74XDsklgZfAd+tmA
	 5KGazKvbzTTQHjJA21Du+ejAS9JJpH7gQ1GjrMio7/nMvdlLklFgpAxokKWra3bkl7
	 3Wmlf8vrUgAHzvb80BJ1Ok+E+/ei79z2uTzwQc8Nj/G8STzN00WpQUQdEJZ//mx2EO
	 y+SZfJni0Qo+o8YDvjmFBN32OsctPGs4rDakFY6Qiv1MEzt+U+L9K7epKRi6Q9J4+p
	 lhCHPeK1QL2yKEwDrkR6slNUS/eqwYWLpxybLFZHYYlsnGPFWTGDIlBV5DhQg2lJun
	 dRaHS3YGT2tYQ==
Date: Tue, 22 Dec 2026 17:15:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: magnetometer: Add Bosch BMM350 driver
Message-ID: <20261222171549.3788bbd0@jic23-hlaptop>
In-Reply-To: <893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
	<893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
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

On Tue, 22 Dec 2026 21:04:46 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> Add a driver for the Bosch BMM350 three-axis magnetometer on I2C.
> 
> An I2C read of this chip returns two dummy bytes before the data, so the
> registers are accessed through regmap with a small custom bus, as the bmi323
> driver does. The driver reads the factory calibration from the OTP at probe
> and applies the offset, sensitivity, temperature and cross-axis
> compensation with the same fixed-point arithmetic as the Bosch SensorAPI
> v1.10.0, so the result matches the vendor reference. The OTP layout and the
> arithmetic are not in the datasheet, which is why the file is licensed
> GPL-2.0-only OR BSD-3-Clause and keeps the Bosch copyright.
> 
> This first version supports direct reads of the X, Y and Z axes at a fixed
> output data rate of 100 Hz with two-sample averaging. The VDD and VDDIO
> supplies are enabled at probe, and the chip is put into suspend on removal
> and on system suspend. The interrupt pin, buffered capture, events and a
> temperature channel are not supported yet.

Don't bother listing what isn't supported in a patch. The part you have on what
is supported is enough.  Also, the supply and power management stuff is too
much information.

Looks to support i3c as well, so my earlier comment on sharing a dt binding may
not hold - however the binding doc should include i3c.

https://sashiko.dev/#/patchset/cover.1797947225.git.me%40jakkapong.dev
notes that the MAINTAINERS reference to this file was in previous patch.
I agree that line should be added here.

Various other valid looking feedback in here including things I missed.

> 
> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bmm350-ds001.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>

Various comments inline but looks to be mostly in a good state for a v1.

Thanks

Jonathan


> diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetometer/bmm350.c
> new file mode 100644
> index 0000000000000..d83e9d08c8130
> --- /dev/null
> +++ b/drivers/iio/magnetometer/bmm350.c
> @@ -0,0 +1,899 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR BSD-3-Clause
> +/*
> + * Bosch BMM350 three-axis magnetometer driver
> + *
> + * Copyright (c) 2025 Bosch Sensortec GmbH. All rights reserved.
> + *
> + * Redistribution and use in source and binary forms, with or without
> + * modification, are permitted provided that the following conditions are met:
> + *
> + * 1. Redistributions of source code must retain the above copyright
> + *    notice, this list of conditions and the following disclaimer.
> + * 2. Redistributions in binary form must reproduce the above copyright
> + *    notice, this list of conditions and the following disclaimer in the
> + *    documentation and/or other materials provided with the distribution.
> + * 3. Neither the name of the copyright holder nor the names of its
> + *    contributors may be used to endorse or promote products derived from
> + *    this software without specific prior written permission.

I think we can drop the parts of this covered by the BSD-3-Clause SPDX
statement.  Which is pretty much everything other than the copyright which
you should make clear refers to the code in the library you are basing this
on, not this driver.  Usually that's done with a more specific reference along
the lines of

   * Aspects of maths and OTP layout based on ....
   * Copyright (c)...

quite a while back now tree wide patches dropped most of this boilerplate
though there are still some copies left or that have been introduced in the
meantime.

I'm assuming you aren't working for Bosch, in which case feel free to add
your own copyright after this block if you like. Entirely up to you.


> + *
> + * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
> + * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
> + * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
> + * FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
> + * COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
> + * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
> + * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
> + * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
> + * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
> + * STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
> + * IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
> + * POSSIBILITY OF SUCH DAMAGE.
> + *
> + * The initialization and compensation algorithms are based on Bosch
> + * BMM350 SensorAPI v1.10.0.
> + */
> +
> +/*
> + * Limitations of this version:
> + * - Direct mode only. This driver does not use the data-ready interrupt;
> + *   there is no triggered buffer and no event support.
> + * - Without data-ready, a read cannot tell whether the chip has converted a
> + *   new sample since the previous read; it returns the most recent result.
> + * - Each of the X, Y and Z attributes triggers its own burst read.
> + * - Output data rate and averaging are fixed at probe time (100 Hz, 2 samples).

Todo lists always end up out of date, so don't bother having one. Anyone who
wants a feature list can take a look.

> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/i2c.h>
> +#include <linux/iio/iio.h>
> +#include <linux/limits.h>
> +#include <linux/math64.h>
> +#include <linux/mod_devicetable.h>

Check the many many recent posts on this. That header is going away.
(look for replies by Uwe)

> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/pm.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/string.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>

> +
> +/* OTP field masks used by bmm350_update_comp(). */
> +#define BMM350_OTP_LOW_BYTE_MASK	GENMASK(7, 0)
> +#define BMM350_OTP_HIGH_BYTE_MASK	GENMASK(15, 8)
> +#define BMM350_OTP_OFFSET_X_LOW_MASK	GENMASK(11, 0)
> +#define BMM350_OTP_OFFSET_X_HIGH_MASK	GENMASK(15, 12)
> +#define BMM350_OTP_OFFSET_Y_HIGH_MASK	GENMASK(11, 8)
> +
> +#define BMM350_AVG_MASK			GENMASK(5, 4)
This should be named in a fashion that makes it obvious what register
they are fields in .

> +#define BMM350_ODR_MASK			GENMASK(3, 0)
> +#define BMM350_AVG_2			0x01
> +#define BMM350_ODR_400HZ		0x02
> +#define BMM350_ODR_100HZ		0x04

Define all the possible values, not just the ones that happen to be used.
At the moment it looks like you are allowing through undefined values.

> +#define BMM350_ODR_1_5625HZ		0x0a
> +#define BMM350_AXIS_EN_ALL		GENMASK(2, 0)

A common trick to avoid confusion of field and values is to use
indentation.

#define X_REG			0
#define   X_FIELDY_MASK		GENMASK()
#define     X_FIELDY_VALZ	3

So that field masks are indented more than register addresses, values
more again and everything is in one place for a given regsiter.


> +
> +/*
> + * Delays, in microseconds unless noted. The datasheet gives upper bounds
> + * (normal mode: 70 ms, magnetic reset: 8 ms); the others follow the Bosch
> + * SensorAPI.
> + */
> +#define BMM350_POR_DELAY_US		3000
> +#define BMM350_SOFTRESET_DELAY_US	24000
> +#define BMM350_SUSPEND_DELAY_US		6000
> +#define BMM350_BR_DELAY_US		20000
> +#define BMM350_FGR_DELAY_US		25000
> +#define BMM350_NORMAL_DELAY_MS		100
> +
> +struct bmm350_comp {
> +	s64 offset[3];
> +	s64 sens[3];
> +	s64 tco[3];
> +	s64 tcs[3];
> +	s64 cross[4];	/* X<-Y, Y<-X, Z<-X, Z<-Y */
> +	s64 t_off;
> +	s64 t_sens;
> +	s64 t0;
> +};
> +
> +struct bmm350_data {
> +	struct i2c_client *client;
> +	struct regmap *regmap;
> +	/* Protects chip access and power-mode changes. */
> +	struct mutex lock;
> +	struct bmm350_comp comp;
> +	/* DMA-safe buffer for I2C reads; keep it last. */
> +	u8 rx_buf[BMM350_MAX_DATA_LEN + BMM350_DUMMY_BYTES] __aligned(IIO_DMA_MINALIGN);

Why do you need a dma safe buffer?  This doesn't seem to be opting into the i2c
calls that need it. I think things get more interesting when you add i3c
support, but for now, this isn't necessary.

> +};
> +
> +static const char * const bmm350_supplies[] = { "vdd", "vddio" };
> +
> +struct bmm350_odr {
> +	int val;
> +	int val2;
> +	u8 reg;
> +};
> +
> +static const struct bmm350_odr bmm350_odrs[] = {
> +	{ 400, 0, 0x02 },

Use defines for that first value. sot hat it matches up with 
where you use them elsewhere.  Or index this with an enum and
look up the value from here for all places you currently use the
value.

That is replace BMM350_ODR_400HZ with

bm350_odrs[ODR_400HZ].reg


> +	{ 200, 0, 0x03 },
> +	{ 100, 0, 0x04 },
> +	{ 50, 0, 0x05 },
> +	{ 25, 0, 0x06 },
> +	{ 12, 500000, 0x07 },
> +	{ 6, 250000, 0x08 },
> +	{ 3, 125000, 0x09 },
> +	{ 1, 562500, 0x0a },
> +};

> +
> +static int bmm350_read_otp_word(struct bmm350_data *data, u8 word_addr, u16 *word)
> +{
> +	struct regmap *regmap = data->regmap;
> +	u8 command = BMM350_OTP_CMD_DIR_READ |
> +		(word_addr & BMM350_OTP_WORD_ADDR_MASK);
> +	unsigned int status = 0, msb, lsb;
> +	int i, ret;
> +
> +	ret = regmap_write(regmap, BMM350_REG_OTP_CMD_REG, command);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < BMM350_OTP_POLL_COUNT; i++) {
> +		usleep_range(BMM350_OTP_POLL_US, BMM350_OTP_POLL_US + 100);

fsleep() for all sleeps with slack.  Why do we need a sleep here? It is common
to not sleep before checking status because we may have been had the CPU go
off and do some other work between the write and the first poll so perhaps
it is already done.  As such I'd expect the sleep after the various checks not
up here at the start of the for loop block.


> +		ret = regmap_read(regmap, BMM350_REG_OTP_STATUS_REG, &status);
> +		if (ret)
> +			return ret;
> +		if (status & BMM350_OTP_STATUS_ERROR_MASK)
> +			return -EIO;
> +		if (status & BMM350_OTP_STATUS_CMD_DONE)
> +			break;
> +	}
> +
> +	if (!(status & BMM350_OTP_STATUS_CMD_DONE))
> +		return -ETIMEDOUT;
> +
> +	ret = regmap_read(regmap, BMM350_REG_OTP_DATA_MSB_REG, &msb);
> +	if (ret)
> +		return ret;
> +	ret = regmap_read(regmap, BMM350_REG_OTP_DATA_LSB_REG, &lsb);
> +	if (ret)
> +		return ret;

Bulk read then an endian conversion?  That will be more performant and also
makes it clearer what this is doing.

> +
> +	*word = ((u16)msb << 8) | lsb;
> +	return 0;
> +}


> +
> +static int bmm350_soft_reset(struct bmm350_data *data)
> +{
> +	unsigned int chip_id;
> +	int ret;
> +
> +	/* The vendor API waits 3 ms after POR before soft resetting. */
> +	fsleep(BMM350_POR_DELAY_US);
> +
> +	/* A soft reset makes OTP accessible again after a previous probe. */
> +	ret = regmap_write(data->regmap, BMM350_REG_CMD, BMM350_CMD_SOFTRESET);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(BMM350_SOFTRESET_DELAY_US);
> +	ret = regmap_read(data->regmap, BMM350_REG_CHIP_ID, &chip_id);
> +	if (ret)
> +		return ret;
> +
> +	return chip_id == BMM350_CHIP_ID ? 0 : -ENODEV;

Generally we don't fail probe on a mismatch on chip_id because that prevents
DT fallback compatibles from working as expected if we get some future device
that is full backwards compatible with this one.

> +}
> +
> +/* 100 Hz, two-sample averaging, and all three axes. */
> +static int bmm350_configure(struct bmm350_data *data)
> +{
> +	int ret;
> +
> +	ret = regmap_write(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET,
> +			   FIELD_PREP(BMM350_AVG_MASK, BMM350_AVG_2) |
> +			   FIELD_PREP(BMM350_ODR_MASK, BMM350_ODR_100HZ));
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(data->regmap, BMM350_REG_PMU_CMD_AXIS_EN,
> +			    BMM350_AXIS_EN_ALL);
> +}
> +
> +static int bmm350_init(struct bmm350_data *data)
> +{
> +	int ret;
> +
> +	ret = bmm350_soft_reset(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = bmm350_load_otp(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = bmm350_magnetic_reset(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = bmm350_configure(data);
> +	if (ret)
> +		return ret;
> +
> +	return bmm350_set_normal(data);
> +}
> +
> +/* Raw sample to Q16 (uT or degrees C); the factors are stored x4. */

If they are x4, how is this Q16?  Doesn't that make it Q14 / Q18 (I'm not sure
how this works) or something like that?

> +static s64 bmm350_raw_to_q16(s32 raw, s64 factor)
> +{
> +	return bmm350_q16_mul(bmm350_q16_from_int(raw), factor) >> 2;
> +}
> +
> +/* Temperature in degrees C, Q16. */
> +static s64 bmm350_comp_temp(const struct bmm350_comp *comp, s32 raw)
> +{
> +	s64 temp = bmm350_raw_to_q16(raw, BMM350_Q16_TEMP_X4) - BMM350_Q16_TEMP_BIAS;
> +
> +	return bmm350_q16_mul(BMM350_Q16_ONE + comp->t_sens, temp) + comp->t_off;
> +}

> +/* Three little-endian signed 24-bit values each for X, Y, Z and temperature. */
> +static void bmm350_decode_raw(const u8 *buf, s32 raw[4])
> +{
> +	int i;
> +
> +	for (i = 0; i < 4; i++)

	for (unsigned int i = 0; i < ...

> +		raw[i] = sign_extend32(get_unaligned_le24(&buf[i * 3]), 23);
> +}
> +
> +/* Q16 uT to integer nT. */
> +static int bmm350_to_nanotesla(const s64 xyz[3], s32 values[3])
> +{
> +	int i;
> +
> +	for (i = 0; i < 3; i++) {

	for (unsigned int i = 0; ...


> +		s64 nanotesla = div64_s64(xyz[i] * BMM350_UT_TO_NT, BMM350_Q16_ONE);
> +
> +		if (nanotesla > S32_MAX || nanotesla < S32_MIN)
> +			return -ERANGE;
> +		values[i] = nanotesla;
> +	}
> +
> +	return 0;
> +}
> +
> +/* Read one compensated X, Y, Z sample in nT. */
> +static int bmm350_read_xyz(struct bmm350_data *data, s32 values[3])
> +{
> +	static const s64 factor[3] = {
> +		BMM350_Q16_XY_X4, BMM350_Q16_XY_X4, BMM350_Q16_Z_X4,
> +	};
> +	const struct bmm350_comp *comp = &data->comp;
> +	u8 buf[BMM350_MAX_DATA_LEN];
> +	s64 axis[3], xyz[3], temp;
> +	s32 raw[4];
> +	int i, ret;
> +
> +	ret = regmap_bulk_read(data->regmap, BMM350_REG_MAG_X_XLSB, buf, sizeof(buf));
> +	if (ret)
> +		return ret;
> +
> +	bmm350_decode_raw(buf, raw);
> +	temp = bmm350_comp_temp(comp, raw[3]);
> +	for (i = 0; i < 3; i++) {

	for (unsigned int i = 0; ...

> +		ret = bmm350_comp_axis(comp, i,
> +				       bmm350_raw_to_q16(raw[i], factor[i]),
> +				       temp, &axis[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = bmm350_comp_cross(comp, axis, xyz);
> +	if (ret)
> +		return ret;
> +
> +	return bmm350_to_nanotesla(xyz, values);
> +}
> +
> +static int bmm350_read_config(struct bmm350_data *data, u8 *odr, u8 *avg)
> +{
> +	unsigned int reg;
> +	int ret;
> +
> +	ret = regmap_read(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET, &reg);
> +	if (ret)
> +		return ret;
> +
> +	*odr = FIELD_GET(BMM350_ODR_MASK, reg);
> +	*avg = FIELD_GET(BMM350_AVG_MASK, reg);
> +	if (*odr < BMM350_ODR_400HZ || *odr > BMM350_ODR_1_5625HZ)

See above for comment on defining all the values.  This briefly had me very
confused as only a couple of possible values in this range appeared to exist.

You'll need them later anyway when you add control of this.

> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +static int bmm350_read_odr(struct bmm350_data *data, int *val, int *val2)

This one is perhaps complex enough to have a helper. (See below)
I'd not do so but it is more marginal than the others.

> +{
> +	u8 odr, avg;
> +	int i, ret;
> +
> +	guard(mutex)(&data->lock);

Blank line after guards. Makes them more obvious.

> +	ret = bmm350_read_config(data, &odr, &avg);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < ARRAY_SIZE(bmm350_odrs); i++) {

	for (unsigned int i = 0; ...

> +		if (bmm350_odrs[i].reg == odr) {
> +			*val = bmm350_odrs[i].val;
> +			*val2 = bmm350_odrs[i].val2;
> +			return 0;
> +		}
> +	}
> +
> +	return -EIO;
> +}
> +
> +static int bmm350_read_oversampling(struct bmm350_data *data, int *val)
> +{
> +	u8 odr, avg;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +	ret = bmm350_read_config(data, &odr, &avg);
> +	if (ret)
> +		return ret;
> +
> +	*val = 1 << avg;
> +	return 0;
> +}
> +
> +static int bmm350_read_axis(struct bmm350_data *data, int axis, int *val)
> +{
> +	s32 values[3];
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +	ret = bmm350_read_xyz(data, values);
> +	if (ret)
> +		return ret;
> +
> +	*val = values[axis];
> +	return 0;
> +}
> +
> +static int bmm350_read_raw(struct iio_dev *indio_dev,
> +			   const struct iio_chan_spec *chan, int *val,
> +			   int *val2, long mask)
> +{
> +	struct bmm350_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		ret = bmm350_read_axis(data, chan->address, val);
> +		return ret ? ret : IIO_VAL_INT;
If you want to do this, elvis operator
		return ret ?: IIO_VAL_INT;
I'm equally happy with

		if (ret)
			return ret;

		return IIO_VAL_INT;

The functions called are pretty small though so I'm not really convinced
it is worth having them vs just having the code inline. E.g.

	case IIO_CHAN_INFO_RAW: {
		s32_values[3];

		guard(mutex)(&data->lock);
		ret = bmm350_read_xyz(data, values);
		if (ret)
			return ret;

		*val = values[axis];

		return IIO_VAL_INT;
	}
> +	case IIO_CHAN_INFO_SCALE:
> +		/* Raw values are nT; the IIO ABI scales them to gauss. */
> +		*val = 0;
> +		*val2 = 10;
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		ret = bmm350_read_odr(data, val, val2);
> +		return ret ? ret : IIO_VAL_INT_PLUS_MICRO;
> +	case IIO_CHAN_INFO_OVERSAMPLING_RATIO:
> +		ret = bmm350_read_oversampling(data, val);
> +		return ret ? ret : IIO_VAL_INT;
> +	default:
> +		return -EINVAL;
> +	}
> +}

> +
> +static void bmm350_suspend_action(void *data)
> +{
> +	struct bmm350_data *d = data;
> +
> +	guard(mutex)(&d->lock);
> +	bmm350_set_suspend(d);
> +}
> +
> +static int bmm350_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct bmm350_data *data;
> +	struct iio_dev *indio_dev;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	data = iio_priv(indio_dev);
> +	data->client = client;
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	data->regmap = devm_regmap_init(dev, &bmm350_regmap_bus, data,
> +					&bmm350_regmap_config);
> +	if (IS_ERR(data->regmap))
> +		return dev_err_probe(dev, PTR_ERR(data->regmap),
> +				     "Failed to initialize regmap\n");
> +
> +	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(bmm350_supplies),
> +					     bmm350_supplies);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
> +
> +	ret = bmm350_init(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to initialize device\n");
> +
> +	ret = devm_add_action_or_reset(dev, bmm350_suspend_action, data);
> +	if (ret)
> +		return ret;
> +
> +	i2c_set_clientdata(client, indio_dev);
> +
> +	indio_dev->info = &bmm350_info;
> +	indio_dev->name = "bmm350";
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = bmm350_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(bmm350_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static int bmm350_suspend(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
> +	struct bmm350_data *data = iio_priv(indio_dev);
> +
> +	guard(mutex)(&data->lock);
> +
> +	return bmm350_set_suspend(data);
> +}
> +
> +static int bmm350_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));

dev_get_drvdata()  That i2c client data goes in there is well enough known
that long ago most copies of the back and forth dance you have here were
removed and replaced with the direct call.

> +	struct bmm350_data *data = iio_priv(indio_dev);
> +
> +	guard(mutex)(&data->lock);
> +
> +	return bmm350_set_normal(data);
> +}

> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(bmm350_pm_ops, bmm350_suspend, bmm350_resume);

There is some sashiko feedback on what happens if the power lines are disabled
during suspend.  The device probably needs to cache and then restore settings.

No power management is fine in an initial driver because this can get complex!

> +
> +static const struct i2c_device_id bmm350_id[] = {
> +	{ .name = "bmm350" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, bmm350_id);
> +
> +static const struct of_device_id bmm350_of_match[] = {
> +	{ .compatible = "bosch,bmm350" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, bmm350_of_match);
> +
> +static struct i2c_driver bmm350_driver = {
> +	.driver = {
> +		.name = "bmm350",
> +		.of_match_table = bmm350_of_match,
> +		.pm = &bmm350_pm_ops,

Sashiko got that this needs pm_sleep_ptr() to allow the unused structures
to be dropped if power management isn't built.

> +	},
> +	.probe = bmm350_probe,
> +	.id_table = bmm350_id,
> +};
> +module_i2c_driver(bmm350_driver);
> +
> +MODULE_AUTHOR("Jakkapong Saksrisuwan <me@jakkapong.dev>");
> +MODULE_DESCRIPTION("Bosch BMM350 magnetometer driver");
> +MODULE_LICENSE("Dual BSD/GPL");
