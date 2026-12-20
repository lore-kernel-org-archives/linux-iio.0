Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790007;
	b=HyPUFiezykGTMFrAlT3hpyV9jpuCeVN1ZL6gd9B5VCFhZJVAAl0lNxU48hKurhhm9L8i
	 PdGtpcR6zUiBIP6N8A1HRX5B9ozIUp+1Eq6aJtCDlsj38hv5lexTYEvb1Suui/MjpWx9z
	 oEiSJfzXy/TSV3/wbRVdASy4yC9P8c1vls9Vw4B0v5vD9HkIY0xNUpJwaV1iUxd67CjfD
	 Nl3SY+6XbEe+rYghgh/M8u8GCfTkjg0/PykSJenUM6qU0rhFw+z78r/srEdU++9xArod+
	 81eSv2bp0nKbYAGIulXWl7mgUxGJHJMFyJI4sszcycOAZohQuVkXbGCfEXtd+OyX+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KZwWydaoZ/zTAer0SrowHRHyHq+E/01MMLV1MIWAb/o=;
	b=zbnwzAV3fPgSqxtBJpRB0fISWFRzVVLhFOfgcbWRQu3hHIL+gVAeelHM6J8PI2+l08tI
	 Cc/Pba19oKhBlOJMQhIzN92p2vEW5JFiZzJ8mUuB7MgwmqqQg3eVhS6VfU/NjkcYgm+t4
	 BtRNYiniMKYx7iYcFAJzlYuxFvr6ZaXnpBFI77MNAfh7/iLFKnAYhaPwRnCSO4V/EdFWf
	 vMIr64/lECknq3ZMMLkKSW17phY85NYo1eZn0p6yi15rBEcEYKvFywebKLbF7jeyDqvgP
	 TOHDBaeTj1euflOuPggGBIwAKNRnUP97Da+6X4djq38C03el9I9uhdfnH6FJxpNho8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHDxDxmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE81606A6A4;
	Sun, 20 Dec 2026 18:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHDxDxmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 955311F000E7;
	Sun, 20 Dec 2026 18:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790007;
	bh=KZwWydaoZ/zTAer0SrowHRHyHq+E/01MMLV1MIWAb/o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PHDxDxmV0qGoNOwz+4HmXCdGOxvDzkY+UqLF0U1HO8jj/p0MwvWx6cvZNrdPxvIyT
	 ls7ixMv0+GsbocHpZC1Qu9araBL0eDR6rCG7TyNbZLNxMHHwFsjcE+7CYr3MU/v4U3
	 5bzdb9szCvJl/QiP/BIH4w5Azb+7P3FQUxAlk4OwC0XW8ZM/QKftbolmMhcvefzau6
	 PU9GhgUwxnP92PCYNLFZOm0DnoeLuvmSDN+Xj3FMai0UkChfcXwPkd2cXxeLXQ8kMt
	 gb7DMzfudoA0F9QOxhuOsdupbNZQtAV5S301ohpBbjcQKstv9eXzYw/slHyd6s3HCK
	 effiSiuBE7fLQ==
Date: Sun, 20 Dec 2026 18:06:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siratul Islam
 <siratul.islam@linux.dev>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <20261220180637.5c59e2cf@jic23-hlaptop>
In-Reply-To: <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
	<20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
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

On Fri, 18 Dec 2026 13:14:23 +0800
NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:

> From: NanamiKite <nanami@yosoro.hk>
> 
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads along
> with scale, shared 6DOF ODR configuration, and mount-matrix.
> 
> This initial submission covers I2C direct-mode reads and keeps both
> sensors enabled while bound; hardware FIFO buffering and runtime PM are
> left for follow-up patches.
> 
> Datasheet: https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datasheet%20Rev%20A%20%281%29.pdf
> Signed-off-by: NanamiKite <nanami@yosoro.hk>
One really small thing I noticed on a fresh look.

Thanks,

Jonathan

> diff --git a/drivers/iio/imu/qmi8658c.c b/drivers/iio/imu/qmi8658c.c
> new file mode 100644
> index 000000000..d897004cd
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658c.c


> +
> +static void qmi8658c_power_down(void *ctx)
> +{
> +	struct qmi8658c_data *data = ctx;
> +	struct regmap *map = data->regmap;
> +
> +	/*
> +	 * Disable accelerometer and gyroscope (CTRL7 = 0), then disable the
> +	 * internal high-speed oscillator to enter Power-Down mode (Table 31).
> +	 */
> +	regmap_write(map, QMI8658C_REG_CTRL7, 0);
> +	regmap_write(map, QMI8658C_REG_CTRL1, QMI8658C_CTRL1_SENSOR_DISABLE);
See below. I suspect these want to be split.

> +}
> +
> +static int qmi8658c_chip_init(struct qmi8658c_data *data)
> +{
> +	struct device *dev = regmap_get_device(data->regmap);
> +	struct regmap *map = data->regmap;
> +	unsigned int odr_field;
> +	unsigned int ctrl;
> +	unsigned int val;
> +	bool change;
> +	int ret;
> +
> +	odr_field = QMI8658C_ODR_6DOF_MIN_REG - QMI8658C_DEFAULT_ODR_IDX;
> +
> +	ret = regmap_read(map, QMI8658C_REG_WHO_AM_I, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to read WHO_AM_I register\n");
> +
> +	if (val != QMI8658C_WHO_AM_I_VAL)
> +		dev_info(dev, "Unexpected WHO_AM_I value: 0x%02x\n", val);
> +
> +	ret = regmap_read(map, QMI8658C_REG_REVISION_ID, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to read REVISION_ID register\n");
> +
> +	dev_dbg(dev, "QMI8658C revision ID: 0x%02x\n", val);
> +
> +	/*
> +	 * Exit Power-Down before soft reset: on tested silicon, a reset
> +	 * written while SensorDisable = 1 stayed pending until SensorDisable
> +	 * was cleared and then wiped CTRL1 back to 0x20. After exiting
> +	 * Power-Down, wait t0 (max 15 ms) before writing RESET (Section 7.3).
> +	 */
> +	ret = regmap_update_bits_check(map, QMI8658C_REG_CTRL1,
> +				       QMI8658C_CTRL1_SENSOR_DISABLE, 0,
> +				       &change);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to clear SensorDisable\n");
> +
> +	if (change)
> +		fsleep(QMI8658C_RESET_DELAY_US);
> +
> +	ret = regmap_write(map, QMI8658C_REG_RESET, QMI8658C_RESET_CMD);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Soft reset failed\n");
> +
> +	/*
> +	 * Soft reset: ~200 us startup (Section 3.3.1) + max 15 ms init
> +	 * (Table 7, Section 7.4).
> +	 */
> +	fsleep(QMI8658C_RESET_DELAY_US);
> +
> +	/* Enable auto-increment and clear default big-endian bit */
> +	ret = regmap_write(map, QMI8658C_REG_CTRL1, QMI8658C_CTRL1_ADDR_AI);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to configure CTRL1\n");
> +

I think this also clears QMI8658C_CTRL1_SENSOR_DISABLE

Which means that any failures after this point won't set that and will leave
the device powered up?  If that's the case the ideal is probably to split
the devm_add_action_or_reset() call into two parts and call the one here that
deals with this and the other one at the end of the function rather than the
current unified call after this function is done.


> +	data->accel_fs_idx = QMI8658C_DEFAULT_ACCEL_FS_IDX;
> +	data->gyro_fs_idx = QMI8658C_DEFAULT_GYRO_FS_IDX;
> +	data->odr_idx = QMI8658C_DEFAULT_ODR_IDX;
> +
> +	ctrl = FIELD_PREP(QMI8658C_CTRL2_ACCEL_FS_MASK, data->accel_fs_idx) |
> +	       FIELD_PREP(QMI8658C_CTRL2_ACCEL_ODR_MASK, odr_field);
> +	ret = regmap_write(map, QMI8658C_REG_CTRL2, ctrl);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to configure CTRL2\n");
> +
> +	ctrl = FIELD_PREP(QMI8658C_CTRL3_GYRO_FS_MASK, data->gyro_fs_idx) |
> +	       FIELD_PREP(QMI8658C_CTRL3_GYRO_ODR_MASK, odr_field);
> +	ret = regmap_write(map, QMI8658C_REG_CTRL3, ctrl);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to configure CTRL3\n");
> +
> +	/* Keep accelerometer and gyroscope enabled while bound for 6DOF ODRs */
> +	ret = regmap_write(map, QMI8658C_REG_CTRL7,
> +			   QMI8658C_CTRL7_ACCEL_EN | QMI8658C_CTRL7_GYRO_EN);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable sensors\n");
> +
> +	return 0;
> +}
