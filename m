Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693891;
	b=qB68l1EnvS+nq33atN7Y9yWcb7Bimz4NO7ymCe/PEVeFhWB++QYBkieu96O6Sjm1DcCo
	 bV1F1WBwj4MvPaZYJUiOjab3iSz1pdbEpskobyTlElpdQByom6gJfnjSsLBlwaj8T/ynh
	 92TBvRWOIn8oniSsze5JrUXkx8bginvhE4tVVuX29YnxsuL7DuA4G5QZ6W7QGykiPq9Bh
	 qla6WhRyyxkODo0MxoPKPG44YX6UfCKfow9rm40EkAkOHXPIRV06DqQ7KHBR1e+worPyh
	 ygkT1/bcB1552Wk/Lcbpd3A8+1wJYdrJaI5u6zhfe5K6Mtw3+s40AwN3tokr9KNGXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xzwzkO4xyeYfrxlmL3ejSKG3U3wfaO6Zz3edHUOOAFI=;
	b=L1uK1NiHEMoCc96a+CskVJWXpogOd47dn7iXpnjfMOhDiWTqndrBC/X+7XzX11BHiLPD
	 P4nqGV4ZAMB+x3ZGp0IzGF27ydU2qmuzCFKnp6azSn4lBgrR5YMIkvOKW3hwmMDVlBQRO
	 +o3eXM8Mt2NH4XiqVRfYfGlRrV5DFXzDCZjbyqejkMh4o9prDUr/CF6RFCz+oOw899U6Z
	 nIxpRqEyFOmpkH3eEVpzm8b/scYb6m021CNC9NShKHNt7/LXDZGmJ6dq3hE4kckeuw+AQ
	 TqLbFJThXhLxDIN0j6S6MuF9VCzenn0Q5/apI9DYg3MT8Uh1bAqWiQgWU6nHxWJSBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTaegvhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E93D606A31D;
	Tue,  8 Dec 2026 01:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTaegvhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423F71F00936;
	Tue,  8 Dec 2026 01:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693890;
	bh=xzwzkO4xyeYfrxlmL3ejSKG3U3wfaO6Zz3edHUOOAFI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OTaegvhGhPK3egS06rL95Vhp4532tpfhnufDZJs+6b9B4ofYfDarROdAxI9BBqMfY
	 kGXVd3KNhh40I0T/NkdUpJsyY/ePcQiPlh3RZDPvIX8TadglUBaiBYsgH2ZT1oHVzu
	 3OvoaQlTMVgtZrLyg+5O9r+DiGU+sR8UCmXS1JE0S1bUHgqxI3JQat+czLe3XzhE6r
	 Fntn8YxMPS0Pu4khiWQ861Pj8jJdthtxQm24ONKPq8ZXo6BPwW/JJQsmZEe4N/OTtR
	 GHJ2BAtnPwjCOt/4LEdUea0EGkHNh6eQbSAHoO4IUmFNAe6QJGw6v+S7O+w3uM7YAi
	 /KWA827TNvIIQ==
Date: Tue, 8 Dec 2026 01:38:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Aurelie Fontaine via B4 Relay
 <devnull+aurelie.fontaine.tdk.com@kernel.org>
Cc: aurelie.fontaine@tdk.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] iio: magnetometer: add ICT-1531x driver
Message-ID: <20261208013805.0b56f287@jic23-hlaptop>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
	<20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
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

On Mon, 07 Dec 2026 15:17:10 +0100
Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org> wrote:

> From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> 
> Add support for the TDK Invensense ICT-15312 and ICT15318 3-axis
> magnetometers, connected over I2C. The driver exposes the raw
> magnetic field readings through the IIO sysfs interface.
> 
> Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Andy's comment about checking for recent style indeed applies, but
I'll take a quick look and point out at least a few things
as I'm curious what is here.

Some comments inline. There are more things to sort but this will get
you started.

Thanks,

Jonathan

> ---
>  drivers/iio/magnetometer/Kconfig    |  16 ++
>  drivers/iio/magnetometer/Makefile   |   2 +
>  drivers/iio/magnetometer/ict1531x.c | 457 ++++++++++++++++++++++++++++++++++++
>  3 files changed, 475 insertions(+)
> 
> diff --git a/drivers/iio/magnetometer/Kconfig b/drivers/iio/magnetometer/Kconfig
> index d359003b248e..230b451fd743 100644
> --- a/drivers/iio/magnetometer/Kconfig
> +++ b/drivers/iio/magnetometer/Kconfig
> @@ -209,6 +209,22 @@ config INFINEON_TLV493D
>  	  To compile this driver as a module, choose M here: the module
>  	  will be called tlv493d.
>  
> +config INV_ICT1531X

As for DT, no wild cards in Kconfig, driver names or anything like that.
We've been bitten too often!

> +	tristate "TDK-Invensense ICT-1531x 3-axis magnetometer driver"
> +	depends on I2C
> +	select REGMAP_I2C

> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetometer/ict1531x.c
> new file mode 100644
> index 000000000000..bc7ea859998b
> --- /dev/null
> +++ b/drivers/iio/magnetometer/ict1531x.c
> @@ -0,0 +1,457 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * ICT-1531x 3-axis compass driver
> + *
> + * Copyright (C) 2024 InvenSense, Inc.
> + */
> +
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/of.h>
> +#include <linux/pm.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>
> +
> +#include <linux/iio/buffer.h>
> +#include <linux/iio/iio.h>
> +#include <linux/iio/sw_trigger.h>
> +#include <linux/iio/sysfs.h>
> +#include <linux/iio/trigger.h>
> +#include <linux/iio/trigger_consumer.h>
> +#include <linux/iio/triggered_buffer.h>

I doubt you need all of these.

> +
> +enum ict1531x_scan {
> +	ICT1531X_SCAN_TEMP,
> +	ICT1531X_SCAN_MAG_X,
> +	ICT1531X_SCAN_MAG_Y,
> +	ICT1531X_SCAN_MAG_Z,
> +	ICT1531X_SCAN_TIMESTAMP,
> +};
> +
> +struct ict1531x_data {
> +	u8 frame_cnt;
> +	__le16 data[4];
> +} __packed;
> +
> +struct ict1531x_state {
> +	struct regmap *map;
> +	struct mutex lock;
> +	struct regulator *vdd;
> +	struct iio_mount_matrix orientation;
> +	struct iio_sw_trigger *sw_trig;
> +	int frame_cnt;
> +	struct ict1531x_data sample __aligned(IIO_DMA_MINALIGN);
Why the __aligned?

> +};

> +
> +static irqreturn_t ict1531x_read_data(int irq, void *handle)
> +{
> +	struct iio_poll_func *pf = handle;
> +	struct iio_dev *indio_dev = pf->indio_dev;
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +	int frame_cnt;
> +	struct {
> +		__le16 data[4];
> +		aligned_s64 ts;
> +	} buffer = { };
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	/* launch single measurement */
> +	ret = ict1531x_do_single_meas(st);
> +	if (ret) {
> +		dev_err(regmap_get_device(st->map), "single measurement error %d\n", ret);
> +		goto exit;
No. See cleanup.h that has a bunch of guidance on this.

I have a bit rework that would resolve the issue you have here but it has a lot
of precursor patches so for now you can't use guard() in this function without
signficant refactoring.

> +	}
> +
> +	ret = regmap_bulk_read(st->map, ICT1531X_REG_FRAME_CNT, &st->sample, sizeof(st->sample));
> +	if (ret) {
> +		dev_err(regmap_get_device(st->map), "data read error %d\n", ret);
> +		goto exit;
> +	}
> +
> +	frame_cnt = ICT1531X_FRAME_CNT_GET(st->sample.frame_cnt);
> +	/* check only if this is not the first value */
> +	if (st->frame_cnt >= 0) {
> +		if (st->frame_cnt == frame_cnt) {
> +			dev_dbg(regmap_get_device(st->map), "data not updated\n");
> +			goto exit;
> +		}
> +		st->frame_cnt = (st->frame_cnt + 1) % 8;
> +		if (frame_cnt != st->frame_cnt)
> +			dev_warn_ratelimited(regmap_get_device(st->map), "data frames lost, cnt=%d prev_cnt=%d\n",
> +					     frame_cnt, st->frame_cnt);
> +	}
> +	st->frame_cnt = frame_cnt;
> +
> +	memcpy(&buffer.data, &st->sample.data, sizeof(buffer.data));
> +	iio_push_to_buffers_with_ts(indio_dev, &buffer, sizeof(buffer), pf->timestamp);
> +
> +exit:
> +	iio_trigger_notify_done(indio_dev->trig);
> +	return IRQ_HANDLED;
> +}
> +
> +static int ict1531x_read_axis(struct iio_dev *indio_dev, unsigned int reg, int *val)
> +{
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +	__le16 data;
> +	int ret;
> +
> +	scoped_guard(mutex, &st->lock) {
Fine to hold the guard over the bit of maths that follows.

	guard(mutex)(&st->lock);
> +		ret = ict1531x_do_single_meas(st);
> +		if (ret)
> +			return ret;
> +		ret = regmap_bulk_read(st->map, reg, &data, sizeof(data));
> +		if (ret)
> +			return ret;
> +	}
> +
> +	*val = (s16)le16_to_cpu(data);

Prefer explicit use of sign_extend32() as it makes it more obvious
what is going on.

> +
> +	return IIO_VAL_INT;
> +}
> +
> +static int ict1531x_read_raw(struct iio_dev *indio_dev,
> +			     struct iio_chan_spec const *chan,
> +			     int *val, int *val2,
> +			     long mask)
> +{
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		if (!iio_device_claim_direct(indio_dev))
> +			return -EBUSY;
> +		ret = ict1531x_read_axis(indio_dev, chan->address, val);

I haven't read only but likely the use of ACQUIRE and guard() in here
can remove need for the helper.

> +		iio_device_release_direct(indio_dev);
> +		return ret;
> +	case IIO_CHAN_INFO_OFFSET:
> +		if (chan->type == IIO_TEMP) {
> +			*val = ICT1531X_TEMP_OFFSET_UDEGC / ICT1531X_TEMP_SENS_UDEGC;
> +			*val2 = 0;
> +			return IIO_VAL_INT;
> +		}
> +		break;
> +	case IIO_CHAN_INFO_SCALE:
> +		if (chan->type == IIO_TEMP) {
> +			*val = ICT1531X_TEMP_SENS_UDEGC / 1000;
> +			*val2 = (ICT1531X_TEMP_SENS_UDEGC % 1000) * 1000;
> +			return IIO_VAL_INT_PLUS_MICRO;
> +		} else if (chan->type == IIO_MAGN) {
> +			*val = 0;
> +			*val2 = ICT1531X_RAW_TO_MICRO_GAUSS;
> +			return IIO_VAL_INT_PLUS_MICRO;
> +		}
> +		break;
> +	}
> +
> +	return -EINVAL;
> +}
> +
> +static const struct iio_mount_matrix *
> +ict1531x_get_mount_matrix(const struct iio_dev *indio_dev,
> +			  const struct iio_chan_spec *chan)
> +{
> +	const struct ict1531x_state *st = iio_priv(indio_dev);
> +
> +	return &st->orientation;
> +}
> +
> +static const struct iio_chan_spec_ext_info ict1531x_ext_info[] = {
> +	IIO_MOUNT_MATRIX(IIO_SHARED_BY_ALL, ict1531x_get_mount_matrix),
> +	{ },
No trailing comma (see below for why).

> +};
> +
> +static const struct iio_info ict1531x_info = {
> +	.read_raw = &ict1531x_read_raw,
> +};
> +
> +#define ICT1531X_CHANNEL_TEMP(_index, _addr)				\

Only one of these, macro doesn't help us - just put the code inline.

> +	{								\
> +		.type = IIO_TEMP,					\
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
> +				BIT(IIO_CHAN_INFO_OFFSET) |		\
> +				BIT(IIO_CHAN_INFO_SCALE),		\
> +		.address = _addr,					\
> +		.scan_index = _index,					\
> +		.scan_type = {						\
> +			.sign = 's',					\
> +			.realbits = 16,					\
> +			.storagebits = 16,				\
> +			.shift = 0,					\
> +			.endianness = IIO_LE,				\
> +		},							\
> +		.ext_info = ict1531x_ext_info,				\
> +	}
> +
> +#define ICT1531X_CHANNEL_MAG(_mod, _index, _addr)			\
> +	{								\
> +		.type = IIO_MAGN,					\
> +		.modified = 1,						\
> +		.channel2 = _mod,					\
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
> +				BIT(IIO_CHAN_INFO_SCALE),		\
> +		.address = _addr,					\
> +		.scan_index = _index,					\
> +		.scan_type = {						\
> +			.sign = 's',					\
> +			.realbits = 16,					\
> +			.storagebits = 16,				\
> +			.shift = 0,					\

Generally can assume shift = 0 is default so don't set it explicitly.


> +			.endianness = IIO_LE,				\
> +		},							\
> +		.ext_info = ict1531x_ext_info,				\
> +	}
> +
> +static const struct iio_chan_spec ict1531x_channels[] = {
> +	ICT1531X_CHANNEL_TEMP(ICT1531X_SCAN_TEMP, ICT1531X_REG_TEMP_DATA),
> +	ICT1531X_CHANNEL_MAG(IIO_MOD_X, ICT1531X_SCAN_MAG_X, ICT1531X_REG_MAG_X_DATA),
> +	ICT1531X_CHANNEL_MAG(IIO_MOD_Y, ICT1531X_SCAN_MAG_Y, ICT1531X_REG_MAG_Y_DATA),
> +	ICT1531X_CHANNEL_MAG(IIO_MOD_Z, ICT1531X_SCAN_MAG_Z, ICT1531X_REG_MAG_Z_DATA),
> +	IIO_CHAN_SOFT_TIMESTAMP(ICT1531X_SCAN_TIMESTAMP),
> +};
> +
> +#define ICT1531X_SCAN_MASK_TEMP			(BIT(ICT1531X_SCAN_TEMP))
> +#define ICT1531X_SCAN_MASK_3AXIS_MAG		\
> +	(BIT(ICT1531X_SCAN_MAG_X) | BIT(ICT1531X_SCAN_MAG_Y) | BIT(ICT1531X_SCAN_MAG_Z))

Not obvious to me that these macros are bringing any value.

> +
> +/* all data only: temp + 3-axes mag */
> +static const unsigned long ict1531x_scan_masks[] = {
> +	ICT1531X_SCAN_MASK_TEMP | ICT1531X_SCAN_MASK_3AXIS_MAG,
> +	0,
That 0 is always last value, and is just there to terminate this. So no 
trailing comma.

> +};

> +
> +static int ict1531x_init_chip(struct ict1531x_state *st)
> +{
> +	u8 ids[2];
> +	int ret;
> +
> +	/* unlock and reset chip */
Kind of obvious. Keep comments for where things are less obvious.

> +	ret = regmap_write(st->map, ICT1531X_REG_GLOBAL_LOCK, ICT1531X_LOCK_UNLOCK_VAL);
> +	if (ret)
> +		return ret;
> +	ret = regmap_write(st->map, ICT1531X_REG_SEQ_CTRL, ICT1531X_SEQ_CTRL_SOFT_RESET);
> +	if (ret)
> +		return ret;
> +	fsleep(ICT1531X_POWER_UP_TIME_US);
> +	ret = regmap_write(st->map, ICT1531X_REG_GLOBAL_LOCK, 0);
> +	if (ret)
> +		return ret;

For this first lot, regmap has some nice multi register sequencing stuff.
Not currently used a lot in IIO but I'd like to see more of it.

> +
> +	/* read and check ids */
> +	ret = regmap_bulk_read(st->map, ICT1531X_REG_MANU_ID, ids, ARRAY_SIZE(ids));
> +	if (ret < 0) {
> +		dev_err(regmap_get_device(st->map), "error reading chip ids\n");
> +		return ret;
> +	}
> +
> +	dev_dbg(regmap_get_device(st->map), "manu_id=%02x, chip_id=%02x\n", ids[0], ids[1]);
> +
> +	if (ids[0] != ICT1531X_MANUFACTURER_ID || ids[1] != ICT1531X_CHIP_ID) {
> +		dev_err(regmap_get_device(st->map), "device not found, bad ids\n");
> +		return -ENODEV;

Nope to this. See other drivers and think about what happens for fallback
compatibles when some future part turns up that is backwards compatible with the
ones here.

> +	}
> +
> +	return ret;
> +}

> +
> +static int ict1531x_probe(struct i2c_client *client)
> +{
> +	struct regmap *regmap;
> +	struct device *dev;
> +	struct iio_dev *indio_dev;
> +	struct ict1531x_state *st;
> +	int ret;
> +
> +	regmap = devm_regmap_init_i2c(client, &ict1531x_regmap_config);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +	dev = regmap_get_device(regmap);
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st = iio_priv(indio_dev);
> +	st->map = regmap;
> +	mutex_init(&st->lock);
> +
> +	ret = iio_read_mount_matrix(dev, &st->orientation);
> +	if (ret) {
> +		dev_err(dev, "failed to retrieve mounting matrix\n");
> +		return ret;
> +	}
> +
> +	ret = devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to get vdd regulator\n");
> +
> +	dev_set_drvdata(dev, indio_dev);
> +	indio_dev->name = client->name;

Get that from whatever is indicating the chip specific data.
If we end up with no difference between the two devices then just hard
code it to the name of which ever one you add as the fallback compatible
for the other (see Conor's comment).

> +	indio_dev->channels = ict1531x_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(ict1531x_channels);
> +	indio_dev->available_scan_masks = ict1531x_scan_masks;
> +	indio_dev->info = &ict1531x_info;
> +
> +	fsleep(ICT1531X_POWER_UP_TIME_US);
> +
> +	ret = ict1531x_init_chip(st);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, iio_pollfunc_store_time,
> +					      ict1531x_read_data, &ict1531x_buffer_ops);
> +	if (ret) {
> +		dev_err(dev, "iio triggered buffer error\n");
> +		return ret;
return dev_err_probe() for all error messages that make sense to return in probe.
> +	}
> +
> +	st->sw_trig = iio_sw_trigger_create("hrtimer", "ict1531x-timer");

Why? If userspace wants an hrtimer trigger I'd epxect it to create it.

> +	if (IS_ERR(st->sw_trig))
> +		dev_info(dev, "cannot create hrtimer sw trigger\n");
> +	else
> +		indio_dev->trig = iio_trigger_get(st->sw_trig->trigger);

This changed recently. Take a look at the togreg branch of iio.git.
The solution here has some annoying ordering issues so it is now
done differently.

> +
> +	ret = devm_iio_device_register(dev, indio_dev);
> +	if (ret) {
> +		dev_err(dev, "iio register failed\n");
> +		goto error;
> +	}
> +
> +	return 0;
> +
> +error:
> +	if (!IS_ERR(st->sw_trig))
> +		iio_sw_trigger_destroy(st->sw_trig);

Mixing devm and manual cleanup is always a bad sign.

> +	return ret;
> +}
> +
> +static void ict1531x_remove(struct i2c_client *client)
> +{
> +	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +
> +	if (!IS_ERR(st->sw_trig))
> +		iio_sw_trigger_destroy(st->sw_trig);
> +}
> +
> +static const struct i2c_device_id ict1531x_ids[] = {
> +	{ "ict15312" },
> +	{ "ict15318" },

Named initializers.

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, ict1531x_ids);

> +MODULE_AUTHOR("InvenSense, Inc.");
> +MODULE_DESCRIPTION("TDK-InvenSense ICT-1531X TMR sensor magnetometer driver");
> +MODULE_LICENSE("GPL");
> +MODULE_SOFTDEP("pre: iio-trig-hrtimer");
> 

