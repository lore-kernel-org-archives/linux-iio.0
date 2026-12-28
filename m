Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478125;
	b=koTgsW7Ejav9nrsjujz1Q40WtQt5Y3DCRHVQuACpXQwqvOSYEqbNF8v7plf4fG4dV807
	 b1McpKlkgbxO8muF5OSV7HOcKQmXmkoHJmfL2sSU0+UJWWE9dzJMQRB8wZkhUd833kX8d
	 zgsFm7WpckpsZP9sHHvNY3yNO72BXkDAghR2GiHPh9z6Gn4RgQFw2kup2z6vtCoVBFesU
	 So5fSUGQRloQX7dIRaN3hPI5MsWkWrUToBWtYwjoZ4CEoAw7vn0HhyIRNKQ9GZLkroiY1
	 bJ7ehQmajzJkVjr9JBV7wg319gvrecLdAWIqLob+riUwf9CbwT2zh47jUQNwFW3guzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478125;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hJ+dilYNpu6zBsZgvE38XefiqgnrsPfDK+Bt1duACn8=;
	b=1E+ompSXpIgLzM29dozPQMWgx2XdtRTuM55ntP9FvvwfiuYQHUWACDsWE8KedmwVl7GA
	 m2Dlj/We6AbONoF5HoIhZOE+52+OJ/TXhCWIvvXezu45vfR+BW9dsW5OEijsIRP9k2Mw7
	 EFNwSKLR0h+2AIhOC59jtpUK09em3vAoeDdZhOaWWcampNhten/N1RI3pAVYIcQlhAKLb
	 8yka5e56ck4BZ6fR8d8B301KakidwgQ3pvClyAYx0xAafxiB56/oYkYc0lIPQxq0XTXCA
	 r8NOgX38omLDJ/zTCXLOjcWE9Xhe/0rq3q9VzMC9z0coVb7y1KchJ1wQC09Kpur75KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhgvUiVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721F7606A31F;
	Mon, 28 Dec 2026 17:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhgvUiVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629C61F000DA;
	Mon, 28 Dec 2026 17:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478125;
	bh=hJ+dilYNpu6zBsZgvE38XefiqgnrsPfDK+Bt1duACn8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JhgvUiVy90heHC8WtcRQVkREuj8gQ5mP3ltZVydRv9slkrGp68SbJ/OXmms2cpnjI
	 JowqFcu0zeEMH3PuBZsHG2t9xYWB0pawF0GKMVZUokl98vC6nLxsk5MuIPhXwEvqf8
	 oIKwwqzyqxnU6cbAUPxCQxAtN/s/xAiuJ3XKVmXrrN84hIvK37HORCG4USjebXRrVT
	 Vz9g8DREAfZTo1j54JeWkayRZpby3xaPwH8RXoQlhyBsq3EfY3X07/+moI4auXcmL7
	 KuCJ/Z8CWv5wwXF1Vee99P+NsYl74a28ercHXjhypBN7Md3xb5h/sQ57Xif/AoLBQj
	 21zPPY6yw6YGg==
Date: Mon, 28 Dec 2026 17:15:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Zhang Zichun <zichun.zhang.dev@gmail.com>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: imu: Add initial support for Bosch BMI423
Message-ID: <20261228171516.40bc89b3@jic23-hlaptop>
In-Reply-To: <20261225122054.64442-1-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
	<20261225122054.64442-1-zichun.zhang.dev@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 25 Dec 2026 20:20:54 +0800
Zhang Zichun <zichun.zhang.dev@gmail.com> wrote:

> Add initial support for the Bosch BMI423 6-axis IMU over I2C.
> The driver provides basic accelerometer and gyroscope raw data
> reading and fixed scale values. The implementation is split into
> core and I2C modules to allow adding SPI support in the future.
>=20
> BMI423 differs from BMI323 in register layout (two 16-bit registers
> per 24-bit axis), FIFO framing and extended register access,
> so add it as a separate driver instead of extending bmi323.
>=20
> Tested on Raspberry Pi 4B over I2C.
>=20
> Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>

Sashiko made a few comments, in particular around enabling the supplies.
For a first driver keep it simple and just do devm_regulator_get_enabled()
for them before accessing the device.  You may need a sleep if the datasheet
suggests some time between power up and device ready.

This is a fairly complex device, so we need to be a bit careful that we don=
't
wall ourselves into an ABI corner.  In particular the FIFO framing.
Thankfully it seems that this particular device just fills in repeats of
earlier sensor readings if a given sensor is at a lower ODR than the maximum
one across all sensors.  To me that means we loose little by keeping this
as exporting a single IIO device, which makes things simpler than some other
IMU drivers!  So I can't immediately spot a problem with what you have here.

A few minor things inline.  A nice simple starting point for supporting this
device. If you plan to add more features feel free to add additional patches
in v2.  That probably won't slow me down in taking this one but might show
any pitfalls that lie ahead.


> diff --git a/drivers/iio/imu/bmi423/bmi423.h b/drivers/iio/imu/bmi423/bmi=
423.h
> new file mode 100644
> index 000000000000..31721d00477e
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +#ifndef _BMI423_H_
> +#define _BMI423_H_
> +
> +#include <linux/regmap.h>
> +#include <linux/iio/iio.h>

why the iio header in here?

> +
> +extern const struct regmap_config bmi423_regmap_config;
> +
> +struct device;
> +int bmi423_core_probe(struct device *dev, struct regmap *regmap);
> +
> +#endif  /* _BMI423_H_ */
> diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi42=
3/bmi423_core.c
> new file mode 100644
> index 000000000000..e0efcacc23bb
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_core.c
> @@ -0,0 +1,276 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/module.h>
> +#include <linux/regmap.h>
> +
> +#include <linux/iio/iio.h>
> +
> +#include "bmi423.h"
> +
> +#define BMI423_CHIP_ID_REG			0x00
> +#define BMI423_CHIP_ID_VAL			0xAB
> +#define BMI423_CHIP_ID_MASK			GENMASK(7, 0)
I'm a great fan of using indentation to make it easy to tell
that we have different types of define. E.g.

#define BMI423_CHIP_ID_REG			0x00
#define   BMI423_CHIP_ID_MASK			GENMASK(7, 0)
#define     BMI423_CHIP_ID_VAL			0xAB

Note the reorder to have the field (which is defined by the mask) before
the value that can be found in it.

> +
> +#define BMI423_ERR_REG				0x07
> +#define BMI423_ERR_FATAL_MASK			BIT(0)
> +#define BMI423_ERR_ACC_CONF_MASK		BIT(5)
> +#define BMI423_ERR_GYRO_CONF_MASK		BIT(6)
> +#define BMI423_STATUS_REG			0x08
> +#define BMI423_STATUS_CMD_RDY_MASK		BIT(1)
> +#define BMI423_STATUS_POR_MASK			BIT(7)
> +
> +#define BMI423_FILTER_CONF_REG			0x25
> +#define BMI423_GYRO_FILTER_TYPE_MASK		GENMASK(9, 8)
> +#define BMI423_FILTER_3RD_IIR			0x3
> +#define BMI423_ACC_FILTER_TYPE_MASK		GENMASK(1, 0)
> +
> +/* Accelerometer/Gyro data register */
> +#define BMI423_ACC_DATA_X_LSB_REG		0x09
> +#define BMI423_GYRO_DATA_X_LSB_REG		0x0F
> +#define BMI423_INVALID_SAMPLE			0xff800000
> +
> +/* Accelerometer/Gyro config register */
> +#define BMI423_ACC_CONF_REG			0x26
> +#define BMI423_GYRO_CONF_REG			0x27
> +#define BMI423_ACC_GYRO_CONF_MODE_MASK		GENMASK(15, 13)
> +#define BMI423_PWR_MODE_HP			0x7
> +#define BMI423_ACC_GYRO_CONF_RANGE_MASK		GENMASK(6, 4)
> +#define BMI423_ACC_GYRO_CONF_ODR_MASK		GENMASK(3, 0)
> +#define BMI423_ODR_200HZ			0x9
> +#define BMI423_ACC_RANGE_8G			0x2
> +#define BMI423_GYRO_RANGE_4000			0x5
> +
> +/*
> + * Scale factors for 24-bit samples (datasheet Tables 4 and 7).
> + * Accel (+/-8 g)      9.80665 / 1048576 * 1e9   =3D 9352 nm/s=C2=B2/LSB
> + * Gyro (+/-4000 dps)  (pi / 180) / 2097.152 * 1e9 =3D 8322 nrad/s/LSB
> + */
> +#define BMI423_ACC_SCALE_NANO			9352
> +#define BMI423_GYRO_SCALE_NANO			8322
> +
> +#define BMI423_CMD_REG				0x7E
> +#define BMI423_RST_VAL				0xDEAF
> +
> +#define BMI423_SOFT_RESET_DELAY_US 1200
> +
> +struct bmi423_data {
> +	struct regmap *regmap;
> +};
> +
> +const struct regmap_config bmi423_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 16,
> +	.val_format_endian =3D REGMAP_ENDIAN_LITTLE,
> +	.max_register =3D BMI423_CMD_REG,
> +};
> +EXPORT_SYMBOL_NS_GPL(bmi423_regmap_config, "IIO_BMI423");

> +
> +static int bmi423_get_data(struct bmi423_data *data, int chan_type, int =
axis,
> +			   int *val)
> +{
> +	__le32 raw;
> +	u8 reg;
> +	int ret;
> +
> +	switch (chan_type) {
> +	case IIO_ACCEL:
> +		reg =3D BMI423_ACC_DATA_X_LSB_REG + (axis - IIO_MOD_X) * 2;
> +		break;
> +	case IIO_ANGL_VEL:
> +		reg =3D BMI423_GYRO_DATA_X_LSB_REG + (axis - IIO_MOD_X) * 2;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	ret =3D regmap_raw_read(data->regmap, reg, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +	if (raw =3D=3D cpu_to_le32(BMI423_INVALID_SAMPLE))
> +		return -EAGAIN;

Sashiko wasn't happy with this but I couldn't follow what it is going on ab=
out.
Perhaps it will make more sense to you.
https://sashiko.dev/#/patchset/20261225121641.64137-1-zichun.zhang.dev%40gm=
ail.com

> +	*val =3D sign_extend32(le32_to_cpu(raw), 23);
> +
> +	return 0;
> +}
> +
> +static int bmi423_read_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan, int *val,
> +			   int *val2, long mask)
> +{
> +	struct bmi423_data *data =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		ret =3D bmi423_get_data(data, chan->type, chan->channel2, val);
> +		return ret ? ret : IIO_VAL_INT;
Elivis if you want to do this,  return ret :? IIO_VAL_INT;
Though mostly I find it more readable to just do
		if (ret)
			return ret;

		return IIO_VAL_INT;

as it  makes it more obvious there is a good exit path!

> +	case IIO_CHAN_INFO_SCALE:
> +		*val =3D 0;
> +		*val2 =3D chan->type =3D=3D IIO_ACCEL ? BMI423_ACC_SCALE_NANO :
> +						BMI423_GYRO_SCALE_NANO;
> +		return IIO_VAL_INT_PLUS_NANO;
> +	default:
> +		return -EINVAL;
> +	}
> +}

> +
> +static int bmi423_configure_imu(struct bmi423_data *data)
> +{
> +	int ret, val, error;
> +
> +	/*
> +	 * Per datasheet section 5.6.3, FILTER_CONF changes only take effect
> +	 * after a subsequent write to ACC_CONF or GYR_CONF.
> +	 */
> +	val =3D FIELD_PREP(BMI423_GYRO_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR)=
 |
> +	      FIELD_PREP(BMI423_ACC_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR);
> +	ret =3D regmap_update_bits(data->regmap, BMI423_FILTER_CONF_REG,
> +				 BMI423_GYRO_FILTER_TYPE_MASK |
> +				 BMI423_ACC_FILTER_TYPE_MASK,
> +				 val);
> +	if (ret)
> +		return ret;
> +
> +	val =3D FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_ACC_RANGE_8G) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
> +
> +	ret =3D regmap_write(data->regmap, BMI423_ACC_CONF_REG, val);
> +	if (ret)
> +		return ret;
> +
> +	val =3D FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_GYRO_RANGE_400=
0) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
> +
> +	ret =3D regmap_write(data->regmap, BMI423_GYRO_CONF_REG, val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(data->regmap, BMI423_ERR_REG, &error);
> +	if (ret)
> +		return ret;
> +
> +	if (FIELD_GET(BMI423_ERR_ACC_CONF_MASK, error) ||
> +	    FIELD_GET(BMI423_ERR_GYRO_CONF_MASK, error))
> +		return -EIO;

Probably a good idea to decode the error and print something if we ever see
one. Might give a user an idea of what broke and whether it is recoverable!
Particularly wrt to configuration errors vs fatal errors or the i3c ones
when support for that is added.

> +
> +	return 0;
> +}

> diff --git a/drivers/iio/imu/bmi423/bmi423_i2c.c b/drivers/iio/imu/bmi423=
/bmi423_i2c.c
> new file mode 100644
> index 000000000000..e2122b2fa430
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_i2c.c
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/regmap.h>
> +
> +#include "bmi423.h"
> +
> +#define BMI423_NUM_DUMMY_BYTES 2
> +#define BMI423_SCAN_LEN 15
> +#define BMI423_I2C_MAX_RX_BUFFER_SIZE \
> +	(BMI423_NUM_DUMMY_BYTES + BMI423_SCAN_LEN * sizeof(s16))
> +
> +struct bmi423_i2c_priv {
> +	struct i2c_client *i2c;
> +	u8 i2c_rx_buffer[BMI423_I2C_MAX_RX_BUFFER_SIZE];
> +};
> +
> +static int bmi423_regmap_i2c_read(void *context, const void *reg_buf,
> +				  size_t reg_size, void *val_buf,
> +				  size_t val_size)
> +{
> +	struct bmi423_i2c_priv *priv =3D context;
> +	int ret;
> +
> +	if (val_size + BMI423_NUM_DUMMY_BYTES > BMI423_I2C_MAX_RX_BUFFER_SIZE)
> +		return -EINVAL;
> +
> +	struct i2c_msg msgs[] =3D {
> +		{
> +			.addr =3D priv->i2c->addr,
> +			.flags =3D priv->i2c->flags,
> +			.len =3D reg_size,
> +			.buf =3D (u8 *)reg_buf,
> +		},
> +		{
> +			.addr =3D priv->i2c->addr,
> +			.len =3D val_size + BMI423_NUM_DUMMY_BYTES,
> +			.buf =3D priv->i2c_rx_buffer,
> +			.flags =3D priv->i2c->flags | I2C_M_RD,
> +		},
> +	};
> +
> +	ret =3D i2c_transfer(priv->i2c->adapter, msgs, ARRAY_SIZE(msgs));
> +	if (ret < 0)
> +		return ret;
> +	if (ret !=3D ARRAY_SIZE(msgs))
> +		return -EIO;
> +
> +	memcpy(val_buf, priv->i2c_rx_buffer + BMI423_NUM_DUMMY_BYTES, val_size);
> +
> +	return 0;
> +}
> +
> +static int bmi423_regmap_i2c_write(void *context, const void *data,
> +				   size_t count)
> +{
> +	struct bmi423_i2c_priv *priv =3D context;
> +	u8 reg;
> +
> +	reg =3D *(u8 *)data;
> +	return i2c_smbus_write_i2c_block_data(priv->i2c, reg,
> +					      count - sizeof(u8),
> +					      data + sizeof(u8));
> +}
> +
> +static const struct regmap_bus bmi423_regmap_bus =3D {
> +	.read =3D bmi423_regmap_i2c_read,
> +	.write =3D bmi423_regmap_i2c_write,
> +};
> +
> +static int bmi423_i2c_probe(struct i2c_client *i2c)
> +{
> +	struct device *dev =3D &i2c->dev;
> +	struct bmi423_i2c_priv *priv;
> +	struct regmap *regmap;
> +

Given you are using some what unusual i2c calls, would be good to have
a sanity check on them being available. There are lots of examples in tree
of how to query supported i2c features.

> +	priv =3D devm_kzalloc_obj(dev, *priv);
> +	if (!priv)
> +		return -ENOMEM;
> +
> +	priv->i2c =3D i2c;
> +	regmap =3D devm_regmap_init(dev, &bmi423_regmap_bus, priv,
> +				  &bmi423_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "Failed to initialize I2C Regmap\n");
> +
> +	return bmi423_core_probe(dev, regmap);
> +}


