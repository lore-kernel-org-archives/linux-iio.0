Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549085;
	b=obfzjFFNHiaWDJ36EzJQsEcNs/gcBHO2amTn7dBCvnr6CMpXoKq1yJqaKN/lxvDOyQ1E
	 o5Is9eMVyZQ3X9fEnl7PMuM8Xoxp8lWUOMwUvb8le3aIGGuMy8T3vI3hSS+OCBDBoWW2H
	 79+sGUDf7WV3enc/m5PtvMzp5qk/N6Z5n5W5Do59I7M0NKw6McVVaTBZ9dE/l7qqKo2RJ
	 0+ljJziF1AToWeh2OJt8ZsdQAp2UsaivCbA49NWckJ/PNgOVuB+CPeaH1cSvr6a06WBd+
	 JKzXwCwHCfKqfjH6g7xCsoCRTlfnLVj1Q3RvsGO94ye/GdAbvkfkJyEz74DUONAJlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549085;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HRQ3aNLXia7aXUkq8Kj9bNZWmLfQEz+79gsljw8jQXw=;
	b=iXLBcjuSJVHgackWc5+sqKKGvTKcuiyZtMVo/bQ7oXWuGN6cNeQthMi3z3MJr+K71VAK
	 wiPg3EVAnN+04DQ9QL3uvo8EFSSqG+OsXb4HfLLL6aBf/kWd8Al2qtqgbtmKr1xuj9I3X
	 g8HgkbWcAS9QawivnoDdGjiThzodqGkrzVC8u7lJp+MUzLOSdQfBx93ReeD2vw+4/V8xB
	 NfxcAIYd1SpTNiCN6/K3dsMiWkfe141i/sQxc7u2gE+fTiSE70GCkP7I8c1kGRegf8vCN
	 ElJOMI4zGl/KoMUQHFAd8SYCK/lNtw8XGU23gHXQ+0sJikF33qhwsBLMNRrYGpf71gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1m7ghVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5A606A31F;
	Tue, 29 Dec 2026 12:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1m7ghVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2A51F000D9;
	Tue, 29 Dec 2026 12:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549085;
	bh=HRQ3aNLXia7aXUkq8Kj9bNZWmLfQEz+79gsljw8jQXw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l1m7ghVzQ2RyOx5gqzCeICEpO01Ieg6FFFRtOnr+b4AkW2CGAFrtcasNsA4WW73Gs
	 McgoVY10BmJp/8003N4R3V4uXI8Jpe1EGqcrxaayBXiPPG7Wx7xlnWt+SlsfOK/pxA
	 SvFOsSd1viEx0GJgGhMQmsOwkOpb92yBwT29XwAh97j+A0f23bydO/h8BB2ZS2X7rW
	 JSERdHkQqFHinxSL82alb/Tp7xby9Vamf+gC2Pvid/GxrWAir5IXMaw96cmmDctzdY
	 fPbDG53bVg0nEjZzXFuQX8fc2q7DzuLfQfRwSm6x6oeSY+kAe10QCls0ohR5J55KLV
	 FEk1F7ppGQLAQ==
Date: Tue, 29 Dec 2026 12:57:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akshat Chandra <notmissinge@gmail.com>
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/3] iio: chemical: Add support for Sensirion SGP41
Message-ID: <20261229125756.0937b451@jic23-hlaptop>
In-Reply-To: <20261229094756.105166-3-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
	<20261229094756.105166-3-notmissinge@gmail.com>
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

On Tue, 29 Dec 2026 15:17:55 +0530
Akshat Chandra <notmissinge@gmail.com> wrote:

> Add an I2C IIO driver for the Sensirion SGP41 sensor.
> 
> Support raw VOC and NOx measurements, temperature and humidity
> compensation, sensor conditioning, CRC validation, and runtime
> power management.
> 
> Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
https://sashiko.dev/#/patchset/20261229094756.105166-1-notmissinge%40gmail.com

At very least the extend_name comment is entirely correct.
That was a design error way way back and not how we do things at all.

Various comments inline. Make sure to look for other places they apply
as I only called out some instances for some of them.

The biggest thing here is I very rarely let in sensors that will require
a vendor provided library to get to a value anyone can use.  The only time
I have relaxed that was for pulse oximeters where the readings are in
standard units of light intensity but converting the resulting signal
to a pulse is much more complex and requires a set of readings over time.

If there were a standard multi vendor library them that might be a different
matter but I'm not aware of one.  The SGP40 driver has an example of
the sort of thing I'm looking for and it seems the github has fixed point
maths code for this so shouldn't be too hard to bring into the driver.

>  obj-$(CONFIG_SPS30_SERIAL) += sps30_serial.o
> diff --git a/drivers/iio/chemical/sgp41.c b/drivers/iio/chemical/sgp41.c
> new file mode 100644
> index 000000000000..3f83be060dd9
> --- /dev/null
> +++ b/drivers/iio/chemical/sgp41.c
> @@ -0,0 +1,571 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Sensirion SGP41 Gas Sensor
> + *
> + * Copyright (C) 2026 Akshat Chandra <notmissinge@gmail.com>
> + *
> + * I2C slave address: 0x59

Not useful in the driver and maybe some compatible part will have a different
address.

> + *
> + * Datasheet can be found here:
> + * https://www.sensirion.com/file/datasheet_sgp41
> + *
> + * The driver supports the following functionalities:
> + *
> + * 1) Read raw logarithmic resistance values from sensor
> + *    --> useful to pass it to the algorithm of the sensor vendor for
> + *    measuring deteriorations and improvements of air quality.
> + *    The values can be read from the in_resistance_voc_raw and
> + *    in_resistance_nox_raw attributes.

Generally we don't support raw values just to allow for a vendor specific
userspace. Doesn't buy us anything over just using a custom out of tree driver.
IIO's major role is ensuring those interfaces are unified.

Given there is a github reference, can we figure out at least a reasonable
algorithm to bring in kernel? (subject to checking license terms etc).

> + *
> + * 2) Compensation values for relative humidity and temperature can be
> + *    configured through the output attributes out_humidityrelative_raw,
> + *    out_temp_raw.
> + *
> + * 3) Conditioning runs before the first raw measurement, once per second
> + *    for a total of 10 seconds.
> + *
> + * 4) The sensor heater is turned off when the device is removed or suspended.
> + *
> + * 5) Runtime PM suspend the device after 1s of inactivity.

What is the power up time after that?  Runtime suspend is fine if the times are small
but rarely makes sense if we are talking long delays to power up again. There we
tend to need manual heater controls.

> + */
> +
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/crc8.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/i2c.h>
> +#include <linux/iio/iio.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/once.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>
> +
> +#define SGP41_CRC8_POLYNOMIAL	0x31
> +#define SGP41_CRC8_INIT		0xff
> +
> +#define SGP41_COND_ITERATIONS	10

Why?  Datasheet reference for things like this is useful.

> +
> +#define SRAW_VOC	1
> +#define SRAW_NOX	2
> +
> +/* The datasheet defined a maximum power-up time of 0.6ms. */
> +#define SGP41_POWER_UP_DELAY_US	600
> +
> +/*
> + * Command definitions for sgp41.
> + * sgp41_common_msb represent the common msb of
> + * both execute_conditioning and measure_raw commands.
> + */
> +#define SGP41_COMMON_MSB		0x26
> +#define SGP41_EXECUTE_CONDITIONING_LSB	0x12
> +#define SGP41_MEASURE_RAW_LSB		0x19
> +#define SGP41_TURN_HEATER_OFF_MSB	0x36
> +#define SGP41_TURN_HEATER_OFF_LSB	0x15
> +
> +DECLARE_CRC8_TABLE(sgp41_crc8_table);
> +
> +struct sgp41_data {
> +	struct i2c_client *client;
> +
> +	/* Device has a single external voltage source vdd. */
> +	struct regulator *vdd;
> +
> +	/* Protects sensor state and I2C transaction. */

Mention transaction sequences rather than simply transactions
for which the I2C bus locking would be sufficient.

> +	struct mutex lock;
> +
> +	/* Prevents repeated sensor conditioning after successful completion. */
> +	bool conditioned;
> +
> +	int rht;
> +	int temp;
> +};

> +static const struct iio_chan_spec sgp41_channels[] = {
> +	{
> +		.type = IIO_RESISTANCE,
Resistance is a little unusual.  Particularly useless as they
are logarithmic.  There are references in the datasheet to
a library that calculates gas index values from the various raw
signals. Look at that. It may still make sense to expose these
raw signals, but I'd expect to see something userspace can use
moderately directly as well.


> +		.channel = SRAW_VOC,
> +		.extend_name = "voc",

IIO_MOD_VOC.

> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_RESISTANCE,
> +		.channel = SRAW_NOX,
> +		.extend_name = "nox",

I don't think we have a NOX modifier yet. Add one in a precursor
patch that includes ABI documentation to cover it.

> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_TEMP,
> +		.output = 1,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_HUMIDITYRELATIVE,
> +		.output = 1,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +};
> +
> +/*
> + * Provides the sensor with needed humidity,temperature
> + * compensation values using the formula described in datasheet
> + */
> +static void temp_rht_payload(struct sgp41_data *data,
> +			     struct sgp41_tg_measure *tg)
> +	__must_hold(&data->lock)
> +{
> +	u64 ticks;
> +	u16 ticks16;
> +
> +	ticks = div_u64((u64)data->rht * 65535, 100000);
> +	ticks16 = (u16)clamp(ticks, 0u, 65535u);
> +	tg->rht_ticks = cpu_to_be16(ticks16);
> +	tg->rht_crc = crc8(sgp41_crc8_table, (u8 *)&tg->rht_ticks, 2,
> +			   SGP41_CRC8_INIT);
> +
> +	ticks = div_u64((u64)(data->temp + 45000) * 65535, 175000);
> +	ticks16 = (u16)clamp(ticks, 0u, 65535u);

Why is the cast needed? The clamp ensures assignment doesn't loose anything.
Perhaps I'm missing something.

> +	tg->temp_ticks = cpu_to_be16(ticks16);
> +	tg->temp_crc = crc8(sgp41_crc8_table, (u8 *)&tg->temp_ticks, 2,
> +			    SGP41_CRC8_INIT);
> +}
> +
> +/*
> + * SGP41 has an integrated hotplates that must be
> + * turned off when no longer in use.

Wrap comments to 80 chars.

> + */
> +static int sgp41_heater_off(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	u8 heater_off_cmd[2] = { SGP41_TURN_HEATER_OFF_MSB, SGP41_TURN_HEATER_OFF_LSB };
> +	int ret;
> +
> +	ret = i2c_master_send(data->client, heater_off_cmd,
> +			      sizeof(heater_off_cmd));
> +	if (ret != sizeof(heater_off_cmd)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_send ret: %d sizeof: %zu\n",
> +			 ret, sizeof(heater_off_cmd));

Error, fix all these with dev_err()

> +		return ret < 0 ? ret : -EIO;
> +	}
> +	data->conditioned = false;
> +
> +	dev_dbg(&data->client->dev, "heater turned off\n");
> +
> +	return 0;
> +}
> +
> +static int sgp41_run_conditioning(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	struct sgp41_tg_measure tg = {
> +		.command = { SGP41_COMMON_MSB,
> +			SGP41_EXECUTE_CONDITIONING_LSB },

As below on formatting.

> +	};
> +	int i;
> +	int ret;
> +
> +	for (i = 0; i < SGP41_COND_ITERATIONS; i++) {

	for (unsigned int i = 0; ...

> +		temp_rht_payload(data, &tg);
> +		ret = i2c_master_send(data->client, (const char *)&tg,
> +				      sizeof(tg));
> +		if (ret != sizeof(tg)) {
> +			dev_warn(&data->client->dev,
> +				 "i2c_master_send ret: %d sizeof: %zu\n",
> +				 ret, sizeof(tg));
> +			return ret < 0 ? ret : -EIO;
> +		}
> +	/*
> +	 * Delay for every conditioning cmd execution: 50ms.
> +	 * For maintaining the 1sec gap we add 950ms delay.
> +	 */

Fix indent.

> +		msleep(50);
> +
> +		if (i != SGP41_COND_ITERATIONS - 1)
> +			msleep(950);
> +	}
> +
> +	data->conditioned = true;
> +
> +	return 0;
> +}
> +
> +static int sgp41_measure_raw(struct sgp41_data *data,
> +			     u16 *voc_raw, u16 *nox_raw)
> +{
> +	struct sgp41_tg_measure tg = {
> +		.command = { SGP41_COMMON_MSB,
> +			SGP41_MEASURE_RAW_LSB },

That is a bit ugly.  Either align the sencond line below the
S on the line above, or just have it on one line (my preference)

> +	};
> +	struct sgp41_tg_result tgres;
> +	u8 crc;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	temp_rht_payload(data, &tg);
> +
> +	if (!data->conditioned) {
> +		ret = sgp41_run_conditioning(data);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = i2c_master_send(data->client, (const char *)&tg, sizeof(tg));
> +	if (ret != sizeof(tg)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_send ret: %d sizeof: %zu\n",
> +			 ret, sizeof(tg));
As below.

> +		return ret < 0 ? ret : -EIO;
> +	}
> +
> +	msleep(50);
> +
> +	ret = i2c_master_recv(data->client, (u8 *)&tgres, sizeof(tgres));
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret != sizeof(tgres)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_recv ret: %d sizeof: %zu\n",
> +			 ret, sizeof(tgres));
It's an error. so dev_err appropriate.

> +		return -EIO;
> +	}
> +
> +	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.voc_res_ticks, 2,
> +		   SGP41_CRC8_INIT);
> +	if (crc != tgres.voc_res_crc) {
> +		dev_err(&data->client->dev, "CRC error during voc measurement\n");
> +		return -EIO;
> +	}
> +
> +	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.nox_res_ticks, 2,
> +		   SGP41_CRC8_INIT);
> +	if (crc != tgres.nox_res_crc) {
> +		dev_err(&data->client->dev, "CRC error while nox measurement\n");
> +		return -EIO;
> +	}
> +
> +	*voc_raw = be16_to_cpu(tgres.voc_res_ticks);
> +	*nox_raw = be16_to_cpu(tgres.nox_res_ticks);
> +
> +	return 0;
> +}
> +
> +static int sgp41_read_pm_managed(struct sgp41_data *data,
> +				 u16 *voc_raw, u16 *nox_raw)
> +{
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(&data->client->dev);

PM_RUNTIME_ACQUIRE_AUTOSUSPEND()

> +	if (ret)
> +		return ret;
> +
> +	ret = sgp41_measure_raw(data, voc_raw, nox_raw);
> +	if (ret) {
> +		pm_runtime_put_autosuspend(&data->client->dev);
> +		return ret;
> +	}
> +
> +	ret = pm_runtime_put_autosuspend(&data->client->dev);
That return value is both useless and going away. See the many

patches removing it on the list.  The ACQUIRE approach above
removes this anyway so just do that.


> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}

...

> +
> +/*
> + * Allow userspace to configure the relative humidity and
> + * temperature compensation values through the IIO sysfs
> + * interface. These values are used during sensor measurements.
> + */
> +static int sgp41_write_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan, int val,
> +			   int val2, long mask)
> +{
> +	struct sgp41_data *data = iio_priv(indio_dev);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		switch (chan->type) {
> +		case IIO_TEMP: {
> +			if (val < -45000 || val > 130000)
> +				return -EINVAL;

What about val2?

> +
> +			guard(mutex)(&data->lock);
> +			data->temp = val;
> +			return 0;
> +		}
> +		case IIO_HUMIDITYRELATIVE: {
> +			if (val < 0 || val > 100000)
> +				return -EINVAL;
> +
> +			guard(mutex)(&data->lock);
> +			data->rht = val;
> +			return 0;
> +		}
> +		default:
> +			return -EINVAL;
> +		}
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static const struct iio_info sgp41_info = {
> +	.read_raw = sgp41_read_raw,
> +	.write_raw = sgp41_write_raw,
> +};
> +
> +static int sgp41_suspend(struct device *dev)
> +{
> +	struct i2c_client *client = to_i2c_client(dev);
> +	struct iio_dev *indio_dev = i2c_get_clientdata(client);

See below.

> +	struct sgp41_data *data = iio_priv(indio_dev);
> +
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = sgp41_heater_off(data);
> +	if (ret)
> +		return ret;
> +
> +	if (data->vdd) {
As below. This goes away as the regulator is always there.

> +		ret = regulator_disable(data->vdd);
> +		if (ret)
> +			return ret;
> +	}
> +	return 0;
> +}
> +
> +static void sgp41_cleanup(void *arg)
> +{
> +	struct sgp41_data *data = arg;
> +
> +	sgp41_suspend(&data->client->dev);
> +}
> +
> +static int sgp41_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct sgp41_data *data;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	i2c_set_clientdata(client, indio_dev);
> +
> +	data = iio_priv(indio_dev);
> +	data->client = client;
> +
> +	DO_ONCE(crc8_populate_msb, sgp41_crc8_table, SGP41_CRC8_POLYNOMIAL);
> +
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Default values for rht and temp. */
> +	data->rht = 50000;
> +	data->temp = 25000;
> +
> +	/*
> +	 * VDD is the only managed supply and may optionally be
> +	 * controlled through a regulator.
> +	 */
> +	data->vdd = devm_regulator_get_optional(dev, "vdd");

Power isn't optional. If the regulator is an always on one that's fine.
If the DT doesn't supply it (it should) then you may get a warning but the
regulator core will provide you with a stub that it is safe to make these
calls on - though not the voltage setting one...  So just use
devm_regulator_get().  The optional form is for when we do something different
if it isn't there.

> +	if (IS_ERR(data->vdd)) {
> +		ret = PTR_ERR(data->vdd);
> +		if (ret == -ENODEV) {
> +			data->vdd = NULL;
> +		} else {
> +			return dev_err_probe(dev, ret,
> +					     "failed to get VDD regulator\n");
> +		}
> +	}
> +
> +	/* As per datasheet the vdd,vddh must be between 1.7 V to 3.6 V */
> +	if (data->vdd) {
> +		ret = regulator_set_voltage(data->vdd, 1700000, 3600000);

We rarely force regulator voltages in a driver.  That's normally a problem
for firmware / DT. 

> +		if (ret) {
> +			dev_err(dev, "failed to set VDD voltage\n");
> +			return ret;
> +		}
> +
> +		ret = regulator_enable(data->vdd);

How is the regulator disabled on error?  Note that you need to take into
account both when we hit exit paths with the device runtime resumed
and runtime suspended. That complicates things a little.

> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					"failed to enable VDD\n");
> +	}
> +	fsleep(SGP41_POWER_UP_DELAY_US);
> +
> +	pm_runtime_get_noresume(dev);

Why do this?  The device is on anyway and the core will autosupsend
it if it leaves probe with out an elevated reference count.  Older LLM
feedback used to complain about this because it didn't find that path.
Things have gotten better recently though so I haven't seen that false
issue for a while.

> +	ret = devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +			     "failed to activate/enable runtime PM\n");
> +
> +	ret = devm_add_action_or_reset(dev, sgp41_cleanup, data);
> +	if (ret)
> +		return ret;
> +
> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_put(dev);
> +
> +	indio_dev->info = &sgp41_info;
> +	indio_dev->name = "sgp41";
> +
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = sgp41_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(sgp41_channels);
> +
> +	ret = devm_iio_device_register(dev, indio_dev);
> +	if (ret) {
> +		dev_err(dev, "failed to register iio device\n");
> +		return ret;

return dev_err_probe();  This has been the preferred way of doing things
for a long time. Make sure to compare your code to a recently accepted driver
before submitting as you'll catch a bunch of things like this and save
everyone time.

> +	}
> +	return 0;
> +}
> +
> +/*
> + * If the regulator is available, transition the sensor to
> + * idle mode before disabling its power supply.
> + * Otherwise the sensor just goes into idle mode.
> + */
> +static int sgp41_runtime_suspend(struct device *dev)
> +{
> +	int ret;
> +
> +	ret = sgp41_suspend(dev);
	return sgp41_suspend();
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static int sgp41_runtime_resume(struct device *dev)
> +{
> +	struct i2c_client *client = to_i2c_client(dev);
> +	struct iio_dev *indio_dev = i2c_get_clientdata(client);

	struct iio_dev *indio_dev = dev_get_drvdata(dev);
removes the dance to the i2c device an back again.
This may seem a little odd, but it's such a well known pattern reviewers
will expect it.

> +	struct sgp41_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	if (data->vdd) {

Vdd will always be valid with the changes above, so this can be simplified.

> +		ret = regulator_enable(data->vdd);
> +		if (ret) {
> +			dev_err(dev, "failed to enable VDD regulator\n");
> +			return ret;
> +		}
> +	}
> +	fsleep(SGP41_POWER_UP_DELAY_US);
> +	return 0;
> +}
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(sgp41_dev_pm_ops, sgp41_runtime_suspend,
> +				 sgp41_runtime_resume, NULL);


