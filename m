Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638046;
	b=CGm4dN6xtZHZwl0ChHgQvleWkMshmb+mwy+mAteC1pddINQFcke47uk/mLp/zgnkxeYD
	 QHJl437+WicBbVyqZXFrOoZLAp09dd3Y9r+D3mJkcFf5nEpqNs4Z++MwpHYkaPxvvw2z6
	 ykn7C243tyQrqIhOEXSlLg8qtGvV2908jFhTpcb+IVkO+habksFoiZOtHnl0duNW9BTdX
	 eiJ5eZ6WhdgJWFHGBHtoCz2g/ethpg/Z2JMkTn2vA9rmvgCVHfcrR2JkYp7KbL9qsoQKk
	 phW15geqGL58gEAj967Z1aAGE5vAQRY4OEVzlIvsygSzQNadtirdJMu6Gm4maNzO4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638046;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JVxYvc9bKyfUrxucFNwUIrTePw7562jqHE09bsutrO4=;
	b=lsDzd7I5la0+xZMt7tchd8uT1oj/cr+Bm2ZACElWxB48tmbMygbsfBFBcxBdEPlNqB34
	 vAzA8QO0I1sX4lIo1VLtYioPczWK3sqNKYTnv6aiHPbDRAp3C8s07dpoA9znrYjM8p9R7
	 KTXhKwIS7y6P6NyGgmlDWUq96i/2lHObo9hSR0XZEzgFFtft8dSu8fbQ8a76UBQKaBbml
	 MvF3L5V6hrHRY74VzVpCDnKvmKrzudmeKJ6zIu2eVjyMUH79oVyWKNOEQnuXpuxxMaSxe
	 uWcxkyECyYRq0KF6X7FLy3S9PkL+ofy4xrbPv3uH7cTPK7xQAog38SBI6fxMk6FIqng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaAKB22L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA40606A31F;
	Wed, 30 Dec 2026 13:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaAKB22L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01F81F000D9;
	Wed, 30 Dec 2026 13:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638046;
	bh=JVxYvc9bKyfUrxucFNwUIrTePw7562jqHE09bsutrO4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PaAKB22LVE1e66WZUDl525hOmk+G2EvdllEdVwTA0iyHmWFxY11d3ArmtpE7xqf01
	 9eQmgdIou/J+XI9dJrVkS2P3PmStL3aZFP5cMsfjhrrf8MAW1uc81bzFCU9RWk3HYr
	 clfeuHmdu5ybobN7cbyHr4pSASiWibKPrd6esJJ7zsX+CRd9MunAaCnNxZHpesAnJj
	 QBs9DeeUi4Z/1yZKtYv573T3cKLcjntQM8t9Aa8rxtBqTB1moUpvd/U1j+cub2NLvW
	 z1rfEbSA35lIujKkfA67xE5SJuEZplCKovZg31qlcMM2SikZ4Mj2+bMGiv0jkQzxUW
	 P2hun24vOXEaQ==
Date: Wed, 30 Dec 2026 13:40:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Cc: jimmie.lin@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: accel: add a driver for the Bosch BMA530
 and BMA580
Message-ID: <20261230134036.1d81e455@jic23-hlaptop>
In-Reply-To: <20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
	<20261214-b4-bma530-v2-2-b309a8948973@gmail.com>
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

On Mon, 14 Dec 2026 19:15:51 -0500
Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
> 
> Add a basic I2C driver for the BMA5 family of accelerometers with raw
> acceleration and temperature read on demand with selectable range and
> output data rate in continuous mode, and a mount matrix.
> 
> Feature engine and FIFO are not implemented and left unused.
> 
> Add the driver to the MAINTAINERS entry.
> 
> The datasheets specify BMA530 (0xc2) and BMA580 (0xc4) so these IDs are
> recognized by the driver.
> 
> Feature tested on Motorola Moto Pad (2026) XT2575 with BMA530 (0xc0).
> The feature-engine configuration registers of the chip on this device
> accept the BMA530's documented reset values but has ID 0xc0 for an

Probably yet another variant that was never on general release.

> unknown reason.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

https://sashiko.dev/#/patchset/20261214-b4-bma530-v2-0-b309a8948973%40gmail.com
Has some useful feedback, particularly around locking.

Fairly clean for a new driver submission so only minor feedback inline.

Thanks,

Jonathan

> diff --git a/drivers/iio/accel/bma530.c b/drivers/iio/accel/bma530.c
> new file mode 100644
> index 000000000000..83192ff5f2c8
> --- /dev/null
> +++ b/drivers/iio/accel/bma530.c

> +/*
> + * Wait for a valid sample for up to two periods of the slowest output
> + * data rate (12.5 Hz) after a configuration change.
> + */
> +#define BMA530_ACC_DATA_POLL_US		2000
> +#define BMA530_ACC_DATA_TIMEOUT_US	160000
> +
> +#define BMA530_ODR_MIN			3	/* 12.5 Hz (0x3) */

Not sure we need this when we can just use the define you'll be adding for 12_5

> +#define BMA530_ODR_DEFAULT		6	/* 100 Hz (0x6) */

Add defines for the various ODR values rather than having a _DEFAULT + comment.
Then we can see at the call what you are setting it to by default.

> +#define BMA530_RANGE_DEFAULT		1	/* +-4 g (0x1) */

Same for this.


> +static int bma530_set_config(struct bma530_data *data, u8 odr, u8 range)
> +{
> +	unsigned int status;
> +	int ret;
> +
> +	/* The accelerometer must be disabled while it is being configured. */
> +	ret = bma530_set_enabled(data, false);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(data->regmap, BMA530_REG_ACC_CONF_1,
> +			   BMA530_POWER_MODE_HPM |
> +			   FIELD_PREP(BMA530_ACC_BWP, BMA530_ACC_BWP_NORMAL) |
> +			   FIELD_PREP(BMA530_ACC_ODR, odr));
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_update_bits(data->regmap, BMA530_REG_ACC_CONF_2,
> +				 BMA530_ACC_RANGE,
> +				 FIELD_PREP(BMA530_ACC_RANGE, range));
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(data->regmap, BMA530_REG_CONFIG_STATUS, &status);
> +	if (ret)
> +		return ret;
> +	if (status & BMA530_ACC_CONF_ERR)
> +		return -EINVAL;
> +
> +	ret = bma530_set_enabled(data, true);

Sashiko calls this out.  Roll back is tricky on error and another attempt
to set the config should clean things up. So probably leave it as it stands
rather than attempting to get back to a valid state.

> +	if (ret)
> +		return ret;
> +
> +	data->odr = odr;
> +	data->range = range;
> +
> +	return 0;
> +}

> +/*
> + * The first transaction selects the I2C or SPI interface after power-on.
> + * The result is invalid and is not acknowledged on I2C.
> + * Discard it and read the chip ID again.

This is odd enough I'd not hide it in this helper which one day may get called
in other locations than power up.  Just put this code inline in both places
it is used with the comment on why the first read is there.

> + */
> +static int bma530_read_chip_id(struct bma530_data *data, unsigned int *chip_id)
> +{
> +	regmap_read(data->regmap, BMA530_REG_CHIP_ID, chip_id);
> +
> +	return regmap_read(data->regmap, BMA530_REG_CHIP_ID, chip_id);
> +}
> +
> +static int bma530_read_accel(struct bma530_data *data, unsigned int axis,
> +			     int *val)
> +{
> +	__le16 sample[BMA530_NUM_AXES];
> +	int ret, err;
> +
> +	/*
> +	 * ACC_DATA_0 through ACC_DATA_5 must be read in a single burst.
> +	 * Reads as 0x8000 (ACC_DATA_INVALID) until ready.
The datasheet is a little unclear on whether this sequence is needed to prevent
individual axis value tearing or whether it is just about consistent sets.
Ah well, I guess doing it this way avoids any potential problems.


> +	 */
> +	ret = read_poll_timeout(regmap_bulk_read, err,
> +				err || sample[axis] != BMA530_ACC_DATA_INVALID,
> +				BMA530_ACC_DATA_POLL_US,
> +				BMA530_ACC_DATA_TIMEOUT_US, false,
> +				data->regmap, BMA530_REG_ACC_DATA_X,
> +				sample, sizeof(sample));
> +	if (ret)
> +		return ret;
> +	if (err)
> +		return err;
> +
> +	*val = sign_extend32(le16_to_cpu(sample[axis]), 15);
> +	return IIO_VAL_INT;
> +}
> +
> +static int bma530_read_temp(struct bma530_data *data, int *val)
> +{
> +	unsigned int regval;
> +	int ret;
> +
> +	ret = regmap_read(data->regmap, BMA530_REG_TEMP_DATA, &regval);
> +	if (ret)
> +		return ret;
> +	if (regval == BMA530_TEMP_DATA_INVALID)
> +		return -EAGAIN;

Add a comment on why we'd expect a future read to succeed.

> +
> +	*val = sign_extend32(regval, 7);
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
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW: {
> +		if (chan->type == IIO_TEMP)
> +			return bma530_read_temp(data, val);
> +
> +		guard(mutex)(&data->lock);
> +		return bma530_read_accel(data, chan->address, val);
> +	}
> +	case IIO_CHAN_INFO_OFFSET:
> +		*val = BMA530_TEMP_OFFSET;
> +		return IIO_VAL_INT;
> +	case IIO_CHAN_INFO_SCALE:
> +		if (chan->type == IIO_TEMP) {
> +			*val = MILLIDEGREE_PER_DEGREE;
> +			return IIO_VAL_INT;
> +		}
> +		ret = regmap_read(data->regmap, BMA530_REG_ACC_CONF_2, &regval);
> +		if (ret)
> +			return ret;
> +		regval = FIELD_GET(BMA530_ACC_RANGE, regval);
> +		*val = bma530_scale_table[regval][0];
> +		*val2 = bma530_scale_table[regval][1];
> +		return IIO_VAL_INT_PLUS_NANO;
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		ret = regmap_read(data->regmap, BMA530_REG_ACC_CONF_1, &regval);

It came up in v1 review. I'd enable the regmap cache from the start.
Whilst doing so adds a fair line count, it is all easy to check stuff and
then we don't need to think about whether it makes sense to cache data here etc.

> +		if (ret)
> +			return ret;
> +		regval = FIELD_GET(BMA530_ACC_ODR, regval);
> +		if (regval < BMA530_ODR_MIN ||
> +		    regval >= BMA530_ODR_MIN + ARRAY_SIZE(bma530_odr_table))
> +			return -EINVAL;
> +		regval -= BMA530_ODR_MIN;
> +		*val = bma530_odr_table[regval][0];
> +		*val2 = bma530_odr_table[regval][1];
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	default:
> +		return -EINVAL;
> +	}
> +}

> +
> +static int bma530_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct bma530_data *data;
> +	unsigned int val;
> +	size_t max_read;
> +	int ret;
> +
> +	/*
> +	 * All three axes must be read in one burst so that they belong to
> +	 * the same sample. Require I2C block reads.

Hmm. As above. The data sheet is vague on whether appropriate register pair reads
are guaranteed not to tear or if that protection only works for the whole
6 register set. 

> +	 */
> +	if (!i2c_check_functionality(client->adapter, I2C_FUNC_I2C) &&
> +	    !i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_I2C_BLOCK))
> +		return dev_err_probe(dev, -EOPNOTSUPP, "burst reads required\n");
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
> +	/*
> +	 * Recommended waiting time before the first register access
> +	 * (BMA530 Datasheet Figure 1)
> +	 */
> +	fsleep(3000);
> +
> +	ret = iio_read_mount_matrix(dev, &data->orientation);
> +	if (ret)
> +		return ret;
> +
> +	ret = bma530_read_chip_id(data, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read the chip ID\n");
> +
> +	if (val != BMA530_CHIP_ID && val != BMA580_CHIP_ID)
> +		dev_info(dev, "unknown chip ID 0x%02x\n", val);
> +
> +	ret = bma530_wake(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to wake sensor\n");
> +
> +	ret = devm_add_action_or_reset(dev, bma530_disable, data);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(data->regmap, BMA530_REG_HEALTH_STATUS, &val);
> +	if (ret)
> +		return ret;
> +	if ((val & BMA530_HEALTH_OK) != BMA530_HEALTH_OK)
> +		dev_warn(dev, "sensor health status 0x%02x\n", val);
> +
> +	ret = bma530_set_config(data, BMA530_ODR_DEFAULT, BMA530_RANGE_DEFAULT);

See above. I'd rather see defines used here that tell me what those default values
are than a magic _DEFAULT.

> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to configure\n");
> +
> +	indio_dev->name = client->name;

Hard code this, or get it from a chip specfic table via data in the tables.
There are all sorts of fun corner cases that occur in getting names from other
sources.  You might be fine here, but I'd rather not think about it!

> +	indio_dev->info = &bma530_info;
> +	indio_dev->channels = bma530_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(bma530_channels);
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +
> +	i2c_set_clientdata(client, indio_dev);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static int bma530_suspend(struct device *dev)
> +{
> +	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
> +
> +	guard(mutex)(&data->lock);
> +
> +	return bma530_set_sleep_state(data, true);
> +}
> +
> +static int bma530_resume(struct device *dev)
> +{
> +	struct bma530_data *data = iio_priv(dev_get_drvdata(dev));
> +	unsigned int chip_id;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	/*
> +	 * VDD may have been cut while suspended, e.g. across hibernation,
> +	 * which resets the interface selection and the configuration
> +	 * registers.

If we are supporting vdd getting cut, good to actually control it.
So do a regulator disable in the suspend path and reenable it here.
That may allow it to power down on devices where it isn't just cut
during suspend.  That will mean you can't use devm_regulator_get_enabled() though
and will have to register your own disable callback.


> +	 */
> +	ret = bma530_read_chip_id(data, &chip_id);
> +	if (ret)
> +		return ret;
> +
> +	ret = bma530_wake(data);
> +	if (ret)
> +		return ret;
> +
> +	return bma530_set_config(data, data->odr, data->range);
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(bma530_pm_ops, bma530_suspend, bma530_resume);


