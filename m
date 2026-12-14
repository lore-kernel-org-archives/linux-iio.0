Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236161;
	b=NfIlSdb3mHnClxGQweNqGKDuClg9K3kRSayToibL4EeJzfaRKAHsLHTkGdzxJYuGYEA5
	 aNuiR+vymwWFZ5eCib/TMXXCI99ieWvnyMkeZS/KhSCuYfxXI/mlVgQlBPQuOTXp2OMqW
	 FXejX23sr/XXXwp7aH2kQ0A8UBFJ0H2MbDtfutSrbdfYeJhdo4OVV8Xg8wi9QnMzcaHb2
	 o3398p6AGH62nFf9s1NGGFaip1QMaAwVWoLzwCnaWxWD+mXsHB/pv+QrUNxdVqdpYnptG
	 RvgOXIVar+OjcMlQZJb91EjKa03gCbFwGXN4pIjhhprhBdPxVnu4d/vag/11EcI1TAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236161;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dvn11JiqAH0yHjj63vlVRkLpnKe64QVQHMooYaymN/8=;
	b=zRNhlTKh1+m5uZKnXOjvQXefpAGoutLAXg4IWCQwoLoMnsCvDW2jzRQW//Rd4DukJAg0
	 5SY20MzfvIOHzzhz+imSviQ9lneILLooSb5hi98kLIG8UcSOPsBWV1upjIca2aYgAwlnK
	 U808emYAkU09XO3gKENQOJcUDMGZsxFlGt57xL0aCIN59jWtD51ykckEBCLiTuoDbcTA/
	 8bQdOOrO74wpt9nDjZ+JFkwYggdClT986MTIuy7i+iTDGvlpnSS1ZHOLXnEKZZ9qG9Cyb
	 Tkoi7JZmpmQsEsKzWvLw8cTE/KeBBJiih1fuFEeQpitFV9kY0GMMKvjPhf/FBRnH6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NYs+r8T9;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA731606A338
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA731606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NYs+r8T9
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2FrUwSSUH1rbHarGh45J91vqcrsw95CAVe0C/cvbWVQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236158; v=1; x=1797840958;
 b=NYs+r8T9GdlshOjTMhFybD48QdO7p6UnRjM+tHeb9nil5r4S+yln/nYH937zPAwdqqM8uAqE
 6ic4JyITpmoFwQ+dNIkO9F1KDPzpsmqe+lDvXZ6Gl98KhHCrawRX6PeMfP0+VJLaezIX6p5q2//
 6FHTirvMSwwvYla7y2wUw9Aw=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d2e9070d34681663;
	Mon, 14 Dec 2026 08:15:58 +0000
X-Mizu-Trace-ID: d2e9070d34681663
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
From: Siratul Islam <siratul.islam@linux.dev>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
Date: Mon, 14 Dec 2026 14:15:42 +0600
Message-Id: <179723614277.1816.13837966147431726003.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797236145; l=10141;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=2FrUwSSUH1rbHarGh45J91vqcrsw95CAVe0C/cvbWVQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDSz7ea7Awwdqd409jUH1rKw3yZr4M8AXK83k5FiQ6J8FwADWpLNtoHtPgtSCt9NkJrTOVTSjbV
 jdQeXZ1TIJAA=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> Add a basic I2C driver for the BMA5 family of accelerometers with raw
> acceleration and temperature read on demand with selectable range and
> output data rate in continuous mode, and a mount matrix.
> 
> Feature engine and FIFO are not implemented and left unused.
> 
> Add MAINTAINERS entry for the driver and dt binding.
Remove it from this commit
> 
> Register layout based on datasheets.
I don't think this needs to be stated.
> 
> Feature tested on Motorola Moto Pad (2026) XT2575 with BMA530 (0xc0).
> The datasheets specify BMA530 (0xc2) and BMA580 (0xc4) so these IDs are
> also supported by the driver.
I took a look and only found BMA530 (0xc2) and BMA580 (0xc4). How did
you find BMA530 (0xc0)?
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
>
...
> +++ b/drivers/iio/accel/bma530.c
> @@ -0,0 +1,543 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Bosch BMA530/BMA580 triaxial accelerometers (BMA5 family),
> + * I2C interface.
> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + *
Add datahseet links here preferably with "Datasheet: " tag.
> + * This driver uses the accelerometer in the continuous (high performance)
> + * mode and reads samples on demand.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/i2c.h>
> +#include <linux/iopoll.h>
> +#include <linux/iio/iio.h>
Include iio headers separately, after all generic headers
> +#include <linux/mod_devicetable.h>
This header we don't use anymore.
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/pm.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/units.h>
Please follow IWYU. From a quick look you are missing "linux/array_size.h",
"asm/byteorder.h", "linux/dev_printk.h", "linux/types.h", possibly more.
> +
> +#define BMA530_REG_CHIP_ID		0x00
> +#define BMA530_REG_HEALTH_STATUS	0x02
...
> +
> +/*
> + * Wait for a valid sample for up to two periods of the slowest output
> + * data rate (12.5 Hz) after a configuration change.
> + */
> +#define BMA530_ACC_DATA_POLL_US		2000
> +#define BMA530_ACC_DATA_TIMEOUT_US	160000
> +
> +#define BMA530_ODR_MIN			3 /* 12.5 Hz (0x3) */
Align comment for this one with the others
> +#define BMA530_ODR_DEFAULT		6	/* 100 Hz (0x6) */
> +#define BMA530_RANGE_DEFAULT		1	/* +-4 g (0x1) */
> +
> +struct bma530_data {
> +	struct regmap *regmap;
> +	struct iio_mount_matrix orientation;
> +	/* Serialize sample reads and configuration changes. */
> +	struct mutex lock;
> +};
...
> +static int bma530_update_config(struct bma530_data *data, unsigned int reg,
> +				unsigned int mask, unsigned int val)
> +{
> +	int ret, ret2;
> +
> +	ret = bma530_set_enabled(data, false);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_update_bits(data->regmap, reg, mask, val);
> +	ret2 = bma530_set_enabled(data, true);
Why do this instead of reusing ret and handling the errors separately?
That's the more established pattern. Just a nit.
> +
> +	return ret ?: ret2;
> +}
> +
...
> +static int bma530_read_accel(struct bma530_data *data, unsigned int axis,
> +			     int *val)
> +{
> +	__le16 sample[BMA530_NUM_AXES];
> +	int ret, err;
> +
> +	/*
> +	 * ACC_DATA_0 through ACC_DATA_5 must be read in a single burst.
> +	 * Reads as 0x8000 (ACC_DATA_INVALID) until ready.
> +	 */
> +	ret = read_poll_timeout(regmap_bulk_read, err,
> +				err || sample[axis] != BMA530_ACC_DATA_INVALID,
> +				BMA530_ACC_DATA_POLL_US,
> +				BMA530_ACC_DATA_TIMEOUT_US, false,
> +				data->regmap, BMA530_REG_ACC_DATA_X,
> +				sample, sizeof(sample));
> +	if (err)
> +		return err;
> +	if (ret)
> +		return -EAGAIN;
Why not return the error? Also I'd check ret before err for readability.
> +
> +	*val = sign_extend32(le16_to_cpu(sample[axis]), 15);
You need "linux/bitops.h" for this
> +	return IIO_VAL_INT;
> +}
> +
> +static int bma530_read_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan,
> +			   int *val, int *val2, long mask)
> +{
> +	struct bma530_data *data = iio_priv(indio_dev);
> +	unsigned int regval;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
Don't do this. Use it only where needed. i.e., in each case scope. 
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		if (chan->type == IIO_TEMP) {
> +			ret = regmap_read(data->regmap, chan->address, &regval);
> +			if (ret)
> +				return ret;
> +			/* 0x80 indicates that no valid temperature is available. */
> +			if (regval == 0x80)
Should be a define?
> +				return -EAGAIN;
> +			*val = sign_extend32(regval, 7);
> +			return IIO_VAL_INT;
> +		}
> +
...
> +static int bma530_write_raw(struct iio_dev *indio_dev,
> +			    struct iio_chan_spec const *chan,
> +			    int val, int val2, long mask)
> +{
> +	struct bma530_data *data = iio_priv(indio_dev);
> +	unsigned int i;
Just initialize it inline
> +
> +	if (chan->type != IIO_ACCEL)
> +		return -EINVAL;
> +
> +	guard(mutex)(&data->lock);
This is not needed when you are still looping. Narrow its scope down.
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_SCALE:
> +		for (i = 0; i < ARRAY_SIZE(bma530_scale_table); i++)
> +			if (bma530_scale_table[i][0] == val &&
> +			    bma530_scale_table[i][1] == val2)
> +				return bma530_update_config(data,
> +							    BMA530_REG_ACC_CONF_2,
> +							    BMA530_ACC_RANGE,
> +							    FIELD_PREP(BMA530_ACC_RANGE, i));
The indent here looks to deep. You can extract the lookup into a
helper function if you want.
> +		return -EINVAL;
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		for (i = 0; i < ARRAY_SIZE(bma530_odr_table); i++)
> +			if (bma530_odr_table[i][0] == val &&
> +			    bma530_odr_table[i][1] == val2)
> +				return bma530_update_config(data,
> +							    BMA530_REG_ACC_CONF_1,
> +							    BMA530_ACC_ODR,
> +							    FIELD_PREP(BMA530_ACC_ODR,
> +								       i + BMA530_ODR_MIN));
> +		return -EINVAL;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
...
> +
> +static const struct iio_info bma530_info = {
> +	.read_raw = bma530_read_raw,
> +	.read_avail = bma530_read_avail,
> +	.write_raw = bma530_write_raw,
> +	.write_raw_get_fmt = bma530_write_raw_get_fmt,
> +};
> +
> +static const struct regmap_config bma530_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = BMA530_REG_CMD,
No caching?
> +};
> +
> +static void bma530_disable(void *data_ptr)
> +{
> +	struct bma530_data *data = data_ptr;
> +	int ret;
> +
> +	ret = bma530_set_sleep_state(data, true);
> +	if (ret)
> +		dev_warn(regmap_get_device(data->regmap),
> +			 "failed to put sensor into suspend (%pe)\n",
> +			 ERR_PTR(ret));
> +}
> +
> +static int bma530_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct bma530_data *data;
> +	size_t max_read;
> +	unsigned int val;
Reverse xmas tree.
> +	int ret;
> +
> +	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C) &&
> +	    !i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_I2C_BLOCK))
> +		return dev_err_probe(dev, -EOPNOTSUPP, "burst reads required\n");
I'd explain with a comment why we need this check.
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	data = iio_priv(indio_dev);
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	data->regmap = devm_regmap_init_i2c(client, &bma530_regmap_config);
> +	if (IS_ERR(data->regmap))
> +		return dev_err_probe(dev, PTR_ERR(data->regmap),
> +				     "failed to set up the register map\n");
> +
> +	max_read = regmap_get_raw_read_max(data->regmap);
> +	if (max_read && max_read < BMA530_NUM_AXES * sizeof(__le16))
> +		return dev_err_probe(dev, -EOPNOTSUPP, "short maximum read length\n");
> +
> +	ret = devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable VDD\n");
> +
> +	/* power on time before stable register access */
> +	fsleep(3000);
Cite the source of this value. i.e., table of datasheet etc. 
> +
> +	ret = iio_read_mount_matrix(dev, &data->orientation);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Datasheet instructs to read chip_id with one initial transaction,
> +	 * which is NACK by the sensor in I2C.
> +	 */
> +	regmap_read(data->regmap, BMA530_REG_CHIP_ID, &val);
+blank space
> +	ret = regmap_read(data->regmap, BMA530_REG_CHIP_ID, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read the chip ID\n");
+blank line
> +	switch (val) {
> +	case BMA530_CHIP_ID_XT2575:
> +	case BMA530_CHIP_ID:
> +		indio_dev->name = "bma530";
> +		break;
> +	case BMA580_CHIP_ID:
> +		indio_dev->name = "bma580";
> +		break;
> +	default:
> +		return dev_err_probe(dev, -ENODEV,
> +				     "unexpected chip ID 0x%02x\n", val);
Don't fail here. Since the register mapping is the same, we don't need
to confirm which one it is. Just continue with a dev_info().
Or you cant just use client->name.
> +	}
> +	dev_dbg(dev, "chip ID 0x%02x\n", val);
> +
> +	ret = bma530_get_sleep_state(data);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get sleep state\n");
> +
> +	if (ret) {
> +		ret = bma530_set_sleep_state(data, false);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to wake sensor\n");
+blank line
> +		fsleep(3150);
What is this?
> +	}
> +
...
> +
> +static int bma530_resume(struct device *dev)
> +{
> +	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
+blank line
> +	ret = bma530_set_sleep_state(data, false);
> +	if (ret)
> +		return ret;
> +
> +	/* Start-up time from suspend to first valid sample (3.15 ms typ) */
> +	fsleep(3150);
This looks the same logic as in probe. Can you extract it into a helper?
> +
> +	return 0;
> +}
> +
...

-- 
Best regards,
Sirat

