Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738674;
	b=GFP7bXbTS1s4u9CTV4WpBtannSz82bWKkDBkMd5p3bOud8TjwdpQA+ap7m7GBAV2/hQw
	 t86B9mhRxlDjqAHC0FPEd3ojspqA+0CSfy8kE73Au13oHPAOlgtKdEWL/x9P5P4jb1ixq
	 zythtaISN3XyKcKUP7Kk4qahRX/OpEnY/R5JWxskUZFYUnT880XTt0eNl/eTpjzqaLe74
	 2mgmRxsAhlgx50i7meWK2Wzs1WnZ7Yj4C5O5sys6nYGrAUkJld2pZcupAS6H1Q8bl46+D
	 cb7nm19Vlr+OyEl4VA18qXh4KI8l71jx9fkoT/eqVMspXrvgjMEtdzTOI17co/tBg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tUdYL/rGXV53TjoO3ODO/a28ro7tFNZuzRAKwwlAEjA=;
	b=mm9JwUhOVEJYxHAvYEX6Tm17PuiIQyKLTEnfKPfVhMvirnSzTxfcIktXJBeMegzHCTCn
	 rv4x1VFyGG9HUI4YI7MCrVkHPeQCs602wciacbunA0L2mxaCKPiA6gNz3TakP20gtBN76
	 GcR92fzzNhPhM6lnplpR5BUwHxXlmH/8ka+g13AuyFTZMI3ujikbeqlpuSbz3+XFRLloQ
	 r0SOORbybL0Dih5Ws7UigrrtM70sdwOl8cj+nf2KoxvjwUb0r0vSro1hI2LRe6ShYF1aY
	 ZLe/ssgk+g5budvQoRMT4SoV+p373AiJG/3Z+OtpHOHTKFlfEud9DcZlARaXawfiPOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI3PsOw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC68606A31F;
	Thu, 31 Dec 2026 17:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI3PsOw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF621F000CA;
	Thu, 31 Dec 2026 17:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738674;
	bh=tUdYL/rGXV53TjoO3ODO/a28ro7tFNZuzRAKwwlAEjA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HI3PsOw2a5wC6FNImA2x31a0jIH818/3rjJsSN/ueWE4+6cmqpX/XPrnC9r0n8my6
	 +9tK0pt470fWxTp7q8DkFaDiqsOs28E4M0F855TSMMNDlhhp5UXTg4RdVAlqe5geY0
	 zskTuUW7cbJaJToJUEot4WVzoa/ptADXHl/xbA9m07qUORYlo5eioFkGA2lIFNQiqL
	 rvF+XSB68h+sRsF1epU0LTRylRqI4MIN8EvXT7tRtZq/oFESTxN720dXoq5QbslKCo
	 9kBXtTdNTJDItu/qHVWjPnYZGitZAsnv4mBCf3a4rPoaUN+PSvCSk7mHDdhC/P1g9N
	 NhoRT4j74IBXw==
Date: Thu, 31 Dec 2026 17:37:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Zhang Zichun <zichun.zhang.dev@gmail.com>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
Message-ID: <20261231173744.4719672c@jic23-hlaptop>
In-Reply-To: <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
	<20261230042634.107495-3-zichun.zhang.dev@gmail.com>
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

On Wed, 30 Dec 2026 12:26:34 +0800
Zhang Zichun <zichun.zhang.dev@gmail.com> wrote:

> Add initial support for the Bosch BMI423 6-axis IMU over I2C.
> The driver provides basic accelerometer and gyroscope raw data
> reading and fixed scale values. The implementation is split into
> core and I2C modules to allow adding SPI support in the future.
> 
> BMI423 differs from BMI323 in register layout (two 16-bit registers
> per 24-bit axis), FIFO framing and extended register access,
> so add it as a separate driver instead of extending bmi323.
> 
> Tested on Raspberry Pi 4B over I2C.
> 
> Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
https://sashiko.dev/#/patchset/20261230042634.107495-1-zichun.zhang.dev%40gmail.com
has a correct point about making sure to use right types with regmap.

A couple of trivial things given you'll be doing a v3 for those headers Joshua
spotted.

Thanks

Jonathan
> diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi423/bmi423_core.c
> new file mode 100644
> index 000000000000..f39448b0c1e5
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_core.c
> @@ -0,0 +1,311 @@

> +
> +static int bmi423_configure_imu(struct bmi423_data *data)
> +{
> +	int ret, val, error;
> +	struct device *dev = regmap_get_device(data->regmap);
> +
> +	/*
> +	 * Per datasheet section 5.6.3, FILTER_CONF changes only take effect
> +	 * after a subsequent write to ACC_CONF or GYR_CONF.
> +	 */
> +	val = FIELD_PREP(BMI423_GYRO_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR) |
> +	      FIELD_PREP(BMI423_ACC_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR);
> +	ret = regmap_update_bits(data->regmap, BMI423_FILTER_CONF_REG,
> +				 BMI423_GYRO_FILTER_TYPE_MASK |
> +				 BMI423_ACC_FILTER_TYPE_MASK,
> +				 val);
> +	if (ret)
> +		return ret;
> +
> +	val = FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_ACC_RANGE_8G) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
> +

Inconsistent spacing. I don't mind if you have a line here of not but you don't
on the one above and you do here. Pick one or the other.

> +	ret = regmap_write(data->regmap, BMI423_ACC_CONF_REG, val);
> +	if (ret)
> +		return ret;
> +
> +	val = FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_GYRO_RANGE_4000) |
> +	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
> +
> +	ret = regmap_write(data->regmap, BMI423_GYRO_CONF_REG, val);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(data->regmap, BMI423_ERR_REG, &error);
> +	if (ret)
> +		return ret;
> +	if (error & BMI423_ERR_ACC_CONF_MASK)
> +		dev_err(dev, "Invalid accelerometer configuration\n");
> +
> +	if (error & BMI423_ERR_GYRO_CONF_MASK)
> +		dev_err(dev, "Invalid gyroscope configuration\n");
> +	if (FIELD_GET(BMI423_ERR_ACC_CONF_MASK, error) ||
> +	    FIELD_GET(BMI423_ERR_GYRO_CONF_MASK, error))
> +		return -EIO;
> +
> +	return 0;
> +}

> diff --git a/drivers/iio/imu/bmi423/bmi423_i2c.c b/drivers/iio/imu/bmi423/bmi423_i2c.c
> new file mode 100644
> index 000000000000..d32db2269485
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_i2c.c

> +static int bmi423_regmap_i2c_write(void *context, const void *data,
> +				   size_t count)
> +{
> +	struct bmi423_i2c_priv *priv = context;
> +	u8 reg;
> +	int ret;
> +
> +	reg = *(u8 *)data;
> +	ret = i2c_smbus_write_i2c_block_data(priv->i2c, reg,
> +					     count - sizeof(u8),
> +					     data + sizeof(u8));
> +	/*
> +	 * The BMI423 requires at least 2 us of idle time between a write
> +	 * and the next register access (datasheet section 6.3.1).
> +	 */
> +	if (!ret)
> +		fsleep(2);

I'd do that unconditionally.  It adds a trivial sleep on error and who
knows where the error occurred it might need it anyway!

> +
> +	return ret;
> +}
