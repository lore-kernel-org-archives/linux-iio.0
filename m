Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035226;
	b=il9ZO9hSSSaBl4cT9r1mQaFG6nPr5pYYQOPyYhQu7nCQYEuy4HTBk0sVBOqK6+sktLuq
	 ht2+FnvIDnr5YABIWFmyZy3kFv00NKw1P5wi1vAMWHZbvTveRBTmAp3bXfzbgGxVa3HRI
	 exBnVDAUxFRKgfpzlJfKiSOQAZlk0JTG3UhAW3hHBqWQ3vJq8EWyxK3oXWM1w1lPH2amT
	 RldTG4uGKABgRuuUyi9ZutVJ/DHhv8d6NlgUs6qb9PnrYlHHCZ/P3Vf0+y3bJpYwV8USW
	 ObXgkPsWWAH78XkbCv5vWMX/sw6N0s+Q1OG/T9GmlLx+j/1tM0peuQMi59JISqODspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ccnJhIo54jGqHL5AbZ/XNtkqgsMqwdNs721QlheHpLU=;
	b=pEeckj28wAInKmUWMXSX4LYi9woh0SmJCsPCy1i1gMN5ccAHpaE+wqDsiJNaCZ1SMtX2
	 kslzfOp24K8bQKlAyKwZyX1+S0tGyHNeWreu5nbGcITqSWWOYgFM1oBcLKjkU2eKoBmRI
	 8lGOrlYcYcayebYoRbbFqSr8UuNvjtlkJxenrK53KuyeoDUhoWYQhEDhi273jmvvB9ZUp
	 ZFap4HE2fGrY0JdYXwfLIQ8feLlSe0P45n46f3p15rzqFYbWkeG0cmRH68nnvlNw8yqf6
	 9TwbznjC2Lcg2CKTjfjCmXT5yD78jFcNG57UA/IlSPoDPZrB1UWM/F+6ZdMMN8Q48yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk3nCPq8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7250C606A31A;
	Sat, 12 Dec 2026 00:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk3nCPq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97CF61F01562;
	Sat, 12 Dec 2026 00:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035226;
	bh=ccnJhIo54jGqHL5AbZ/XNtkqgsMqwdNs721QlheHpLU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Nk3nCPq820AzExKglDoPDUfNWNG9LHQZej4ouOs0O8E7aRcXznxFPfiSqqfIYGiiF
	 aosXv5lhWilfnvc50pVkmmuuC/U9+U3qkS5gHixTw6EgmJFRyVh1ORx4sgWf8mV4Q9
	 2gyYoidgZ6ab7ANFT6PrYw8pPn9o2hoLBqYHlp8sUUk6cOXLDgpMXF7ZOY9imMnG1K
	 fgpOfCry2X4nRpO9V0Jk0FbRAzi8xJLutgagv4CYP6IVrkcR/gEYiuPhPb5X2l7wjC
	 V6h3NeskTKMNj4K6Q/vK63lkkSwQQMZD6XFqX2iEAcpQkH2NHdLfPw4Mdl3uudc5Lm
	 2w5Ocoxz5vpsQ==
Date: Sat, 12 Dec 2026 00:26:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Petr =?UTF-8?B?xaB0ZXRpYXI=?= <ynezz@true.cz>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Petr
 =?UTF-8?B?xaB0ZXRpYXI=?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v3 2/2] iio: pressure: add driver for InvenSense
 ICP-20100
Message-ID: <20261212002659.00c7cf95@jic23-hlaptop>
In-Reply-To: <20261211-submit-iio-testing-icp20100-v3-2-c4491aab3628@true.cz>
References: <20261211-submit-iio-testing-icp20100-v3-0-c4491aab3628@true.cz>
	<20261211-submit-iio-testing-icp20100-v3-2-c4491aab3628@true.cz>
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

On Fri, 11 Dec 2026 21:51:37 +0100
Petr =C5=A0tetiar <ynezz@true.cz> wrote:

> From: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
>=20
> Add an IIO driver for the TDK InvenSense ICP-20100 barometric pressure
> and temperature sensor connected over I2C.
>=20
> The driver supports direct single-shot reads of the signed 20-bit
> pressure and temperature channels (raw, scale, and offset) using forced
> Mode 4 conversions.
>=20
> Signed-off-by: Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>

A few minor things inline.  Note there is no particular rush as
we are just at the end of this cycle and whilst I might queue
things up over the next few weeks, they won't go upstream until
sometime around March next year now.

Thanks

Jonathan

> diff --git a/drivers/iio/pressure/icp20100.c b/drivers/iio/pressure/icp20=
100.c
> new file mode 100644
> index 000000000000..aa5cfe2d46ce
> --- /dev/null
> +++ b/drivers/iio/pressure/icp20100.c
> @@ -0,0 +1,551 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * InvenSense ICP-20100 barometric pressure and temperature sensor
> + *
> + * Copyright (c) 2026 Petr =C5=A0tetiar <petr.stetiar@prplfoundation.org>
> + *
> + * Datasheet: DS-000416 revision 1.5
> + * https://product.tdk.com/system/files/dam/doc/product/sensor/pressure/=
capacitive-pressure/data_sheet/ds-000416-icp-20100.pdf
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>
> +
> +#include <linux/iio/iio.h>

> +
> +#define ICP20100_REG_INTERRUPT_STATUS	0xc1
> +#define ICP20100_PRESS_DELTA_INT	BIT(6)
> +#define ICP20100_PRESS_ABS_INT		BIT(5)
> +#define ICP20100_FIFO_WMK_LOW_INT	BIT(3)
> +#define ICP20100_FIFO_WMK_HIGH_INT	BIT(2)
> +#define ICP20100_FIFO_UNDERFLOW_INT	BIT(1)
> +#define ICP20100_FIFO_OVERFLOW_INT	BIT(0)
> +
> +#define ICP20100_REG_INTERRUPT_MASK	0xc2
> +#define ICP20100_INTERRUPT_MASK_ALL	GENMASK(7, 0)

Build that from specific field defines so we
know what is being enabled.  (+ the reserved 1 at the
top).  Given they map to the ones for status, can reuse those.
Worth noting that bit 4 is reserved and doesn't say to write
to 1.


> +
> +#define ICP20100_REG_FIFO_FILL		0xc4
> +#define ICP20100_FIFO_FLUSH		BIT(7)
> +#define ICP20100_FIFO_LEVEL		GENMASK(4, 0)
> +
> +#define ICP20100_REG_DEVICE_STATUS	0xcd
> +#define ICP20100_MODE_SYNC_STATUS	BIT(0)
> +
> +#define ICP20100_REG_VERSION		0xd3
> +#define ICP20100_REV_A			0x00
> +#define ICP20100_REV_B			0xb2
> +
> +#define ICP20100_REG_PRESS_DATA_0	0xfa
> +#define ICP20100_REG_TEMP_DATA_2	0xff
> +#define ICP20100_SAMPLE_BYTES		6

> +static const struct regmap_config icp20100_regmap_config =3D {
> +	.precious_reg =3D icp20100_precious_reg,
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D 0xff,
> +	.cache_type =3D REGCACHE_NONE,

Why no cache?  Usually good to have a comment for anyone looking at
this later.

> +};
> +
> +static int icp20100_end_sequence(struct regmap *map, int status)
> +{
> +	unsigned int dummy;
> +	int ret;
> +
> +	/*
> +	 * DS-000416 section 4.1.3: finish the last transaction with a read
> +	 * of 0x00. On a shared bus the host also needs one such read per
> +	 * 255 reads to other devices, which this driver cannot observe.
> +	 */
> +	ret =3D regmap_read(map, ICP20100_REG_BUS_IDLE, &dummy);
> +
> +	return status ?: ret;

See below. I'd open code this.  If you want the helper for the comment
that's fine, but not this passing through of return values which is too sub=
tle.

> +}


> +
> +static int icp20100_boot(struct regmap *map)
> +{
> +	int ret, lock_ret, standby_ret;
> +
> +	/* DS-000416 section 6.5, steps 5-6: power the OTP domain first. */
> +	ret =3D icp20100_set_mode(map, ICP20100_POWER_MODE);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(4 * USEC_PER_MSEC);
> +	ret =3D regmap_write(map, ICP20100_REG_MASTER_LOCK, ICP20100_UNLOCK);
> +	if (!ret)
> +		ret =3D icp20100_load_trims(map);

If any of the accesses fail do we care about getting back to a specific sta=
te?
I'd just expect to fail probe without trying to continue.  Whilst sashiko
in particular loves to suggest recovery paths from this sort of thing, in
practice if you get access issues during probe, no point in trying to do
anything more.  What we want is to not be stuck in a state where a rebind
of the driver wouldn't recover from some temporary issue.

Skipping this sort of stack of ret handling makes the code simpler to maint=
ain
at the cost of something we aren't recovering from anyway.

> +
> +	/* Steps 23-25: relock and enter standby before marking boot done. */
> +	lock_ret =3D regmap_write(map, ICP20100_REG_MASTER_LOCK, 0);
> +	standby_ret =3D icp20100_set_mode(map, 0);
> +	if (ret || lock_ret || standby_ret)
> +		return ret ?: lock_ret ?: standby_ret;
> +
> +	return regmap_set_bits(map, ICP20100_REG_OTP_STATUS2, ICP20100_BOOT_UP_=
STATUS);
> +}
> +
> +static int icp20100_init(struct regmap *map)
> +{
> +	unsigned int value;
> +	int attempt, ret;
> +
> +	/* Section 4.1: clock the interface until it acknowledges a write. */

What does acknowledge mean for SPI?

> +	for (attempt =3D 0; attempt < ICP20100_WAKE_ATTEMPTS; attempt++) {
> +		if (attempt)
> +			fsleep(2 * USEC_PER_MSEC);

We don't care about a bonus sleep on final exit as should never
get there, so can just put this after the regmap_write().

> +
> +		ret =3D regmap_write(map, ICP20100_REG_MASTER_LOCK, 0);
> +		if (!ret)
> +			break;
> +	}
> +	if (ret)
> +		return ret;
> +
> +	/* Check the part before VERSION can select a trim procedure. */
> +	ret =3D regmap_read(map, ICP20100_REG_DEVICE_ID, &value);
> +	if (ret)
> +		return ret;
> +	if (value !=3D ICP20100_DEVICE_ID_VALUE) {
> +		dev_err(regmap_get_device(map), "Unexpected DEVICE_ID 0x%02x\n", value=
);

Can we make any assumptions about newer backwards compat devices will
work with whatever is latest trim procedure?  If not I guess it is fine
to just fail probe unlike normal cases where we don't fail on ID match
failure because we want DT fallback compatibles to work.

> +		return -ENODEV;
> +	}
> +
> +	ret =3D regmap_read(map, ICP20100_REG_VERSION, &value);
> +	if (ret)
> +		return ret;
> +	if (value !=3D ICP20100_REV_A && value !=3D ICP20100_REV_B) {

This because we know REV_C won't work?  If REV_B is the 'fixed' one
I'd expect later versions to be fine and not need this explicit defence.

> +		dev_err(regmap_get_device(map), "Unsupported VERSION 0x%02x\n", value);
> +		return -ENODEV;
> +	}
> +
> +	/* Direct reads poll the FIFO, so keep the interrupt pin inactive. */
> +	ret =3D regmap_write(map, ICP20100_REG_INTERRUPT_MASK, ICP20100_INTERRU=
PT_MASK_ALL);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(map, ICP20100_REG_INTERRUPT_STATUS,
> +			   ICP20100_PRESS_DELTA_INT | ICP20100_PRESS_ABS_INT |
> +			   ICP20100_FIFO_WMK_LOW_INT | ICP20100_FIFO_WMK_HIGH_INT |
> +			   ICP20100_FIFO_UNDERFLOW_INT | ICP20100_FIFO_OVERFLOW_INT);
> +	if (ret)
> +		return ret;
> +
> +	/* DS-000416 section 6.5: Rev A needs OTP once per power cycle. */
> +	if (value =3D=3D ICP20100_REV_A) {
> +		ret =3D regmap_read(map, ICP20100_REG_OTP_STATUS2, &value);
> +		if (ret)
> +			return ret;
> +		if (!(value & ICP20100_BOOT_UP_STATUS))
> +			return icp20100_boot(map);
> +	}
> +
> +	return icp20100_set_mode(map, 0);
> +}

> +
> +static int icp20100_measure(struct icp20100_state *st, u8 *sample)
> +{
> +	struct regmap *map =3D st->map;
> +	int ret;
> +
> +	if (!st->settled) {
> +		/*
> +		 * Stop any prior measurement before flushing stale data on
> +		 * rebind or after an interrupted transfer (section 6.3).
> +		 */
> +		ret =3D icp20100_set_mode(map, FIELD_PREP(ICP20100_MEAS_CONFIG,
> +							ICP20100_MEAS_MODE4));
> +		if (ret)
> +			return ret;
> +
> +		/* DS-000416 section 6.3 step 7: wait 10 us before flushing. */
> +		fsleep(10);
> +		ret =3D icp20100_wait_mode_sync(map);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D regmap_write(map, ICP20100_REG_FIFO_FILL, ICP20100_FIFO_FLUSH);
> +		if (ret)
> +			return ret;
> +
> +		/*
> +		 * DS-000416 section 6.3: with FIR off, discard the first pair
> +		 * after changing MEAS_CONFIG. Keep Mode 4 between triggers.
> +		 */
> +		ret =3D icp20100_convert(map, sample);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D icp20100_convert(map, sample);

I'm not sure why an error from that all means not settled? A comment might
clear that up, or a rename of settled to something that indicates more.

> +	st->settled =3D !ret;
> +
> +	return ret;
> +}
> +
> +static int icp20100_decode(const u8 *word)
> +{
> +	return sign_extend32(get_unaligned_le24(word) & GENMASK(19, 0), 19);

Mask not needed given sign extend will wipe out the higher bits anyway.
Without that, I'd just put it inline.


> +}
> +
> +static int icp20100_read_sample(struct icp20100_state *st,
> +				enum iio_chan_type type, int *val)
> +{
> +	u8 sample[ICP20100_SAMPLE_BYTES];
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +	ret =3D icp20100_measure(st, sample);
> +	ret =3D icp20100_end_sequence(st->map, ret);

As below. I'd burn a few lines and and bit of repetition to improve
readability here.

> +	if (ret)
> +		return ret;
> +
> +	*val =3D icp20100_decode(type =3D=3D IIO_PRESSURE ? sample : sample + 3=
);
I think more readable as something like
	if (type =3D=3D IIO_PRESSURE)
		*val =3D sign_extend32(get_unaligned_le24(sample), 19);
	else
		*val =3D sign_extend32(get_unaligned_le24(sample + 3), 19);

	return IIO_VAL_INT;
> +
> +	return IIO_VAL_INT;
> +}


> +static int icp20100_probe(struct device *dev, struct regmap *map)
> +{
> +	static const char * const supplies[] =3D { "vdd", "vddio" };
> +	struct icp20100_state *st;
> +	struct iio_dev *indio_dev;
> +	int ret;
> +
> +	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st =3D iio_priv(indio_dev);
> +	st->map =3D map;
> +
> +	ret =3D devm_mutex_init(dev, &st->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies), suppl=
ies);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable supplies\n");
> +
> +	/* DS-000416 Table 8 gives 2 ms typical power-up time with no maximum. =
*/
> +	fsleep(5 * USEC_PER_MSEC);
> +
> +	ret =3D icp20100_init(map);
> +	ret =3D icp20100_end_sequence(map, ret);

That passing in of ret obscures what is going on here - which is just
some return value shuffling after the actual call is made unconditionally.

I'd just have a tiny bit of duplication
	ret =3D icp20100_init(map);
	if (ret) {
		icp20100_end_sequence(map);
		return ret;
	}
	ret =3D icp2010_end_sequence(map);
	if (ret)
		return ret;


> +	if (ret)
> +		return dev_err_probe(dev, ret, "Sensor initialization failed\n");
> +
> +	indio_dev->name =3D "icp20100";
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +	indio_dev->info =3D &icp20100_info;
> +	indio_dev->channels =3D icp20100_channels;
> +	indio_dev->num_channels =3D ARRAY_SIZE(icp20100_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static int icp20100_i2c_probe(struct i2c_client *client)
> +{
> +	struct regmap *map;
> +	size_t max_read;
> +
> +	/* Byte-only SMBus adapters cannot read a coherent sample pair. */

This is relying rather more strongly than we'd normally do so on the
internal implementation details of regmap.

> +	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C) &&
> +	    !i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_I2C_BLOCK))
> +		return -EOPNOTSUPP;
> +
> +	map =3D devm_regmap_init_i2c(client, &icp20100_regmap_config);
> +	if (IS_ERR(map))
> +		return PTR_ERR(map);
> +
> +	max_read =3D regmap_get_raw_read_max(map);

Unusual to see this for such a small read.  I'm not saying it is
necessarily wrong, just that we would normally assume absolutely everything
will come with 6 bytes!  Is there something unusual here that might make
that less likely than normal?  i.e. is this another part of the checks
to ensure you can do a single coherent read?

> +	if (max_read && max_read < ICP20100_SAMPLE_BYTES)
> +		return -EOPNOTSUPP;
> +
> +	return icp20100_probe(&client->dev, map);
> +}

>=20

