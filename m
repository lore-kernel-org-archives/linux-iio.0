Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792110;
	b=ITSqZwdF/T6RfaB27alToR1Qzd8+WR9LxU31Wikm5hiSOF7SkcqncbwN9ixZGvt+TXrp
	 xeI12AtmA5+zqK0IGF5Ik0DuY05LizrhmmLzCucz55g2Cs63MKM8jQvz48MZ030mNukTT
	 kfEvSzaI1APKvwX9lCepyi7rEk+kEwRWshUfwjcRjljiNtf7B5/MpS/hQhaRKa1pe9J9n
	 EtaTjB869Sxz0I2fyHf6VUOk/Z5R2EA/phfnEjVqSpDqlK8c8WWHN8tbkCzmUOxp703sq
	 5y6zVFcq/FoSSYhiZZYYQfvApkYQzlHHgHyFy8C9IYg9L6t5bz3w6DxEO3IYd8R3LOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B5coyHE1cQybBD5MsShTbChkW8YGAFE98lkd43A869I=;
	b=X55bIhXp43c3PFmuu5Ox+QOhymZ3nc0cnp24DxJ115A2eoAb2zz+WcuAp7aW1IYLMgfH
	 8TsQ/bh7wblh8H2ThXhhlJGFFfhGjy9p/qPUWOcWN30jI5sXZBLheT9cxVkaL1HXqv1+K
	 ijXafFDhHnYqancQpq5GWu3nzBaMG8bx1LfKYeZJ5yzEddCZsE6womFNBL2O4vBFzQcyS
	 Lm1pTwHfskg1iLcNWrfe9o53xy5EMYwrUvjWeHitrEn/PjILvzddErjyMDuWXOVyLYx03
	 X2k3GJOUs2sVFGe6I/9LqlFJBP5prlzcgWEusZKGoTwRC7tTvmFKcvSxdX44wY0m7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fqx/aYiD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B63606A31A;
	Sun, 20 Dec 2026 18:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqx/aYiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E501F000D9;
	Sun, 20 Dec 2026 18:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792110;
	bh=B5coyHE1cQybBD5MsShTbChkW8YGAFE98lkd43A869I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fqx/aYiD4pCBf9sWz+tWOKNOTfL4G2l2/sOGTQgQZuulrdd/e05eVSIQZeUCsgW7d
	 1cQ05S0QyIEoVpjYtQ1/Ar1QrxgT10/4mOw+fL9BmPXnGWPLFps6rxXSZkaC0Nq1Rb
	 qKWWdlrkxvAH/moFH5g5U1K4qHAcU0Tp3sZJentOSk7KKLLXVLPJboiw3LdjJif/Lp
	 q8ypuoD5hrVbXXVa3NFyB+JgCNLJG/qcKMLs7OheiwtHy2M9gxpVFfDMHDOr5R15va
	 pFHxWHGODiUU7Gt4wWAZvBHo5R5Yiuz36yoWpdlOANnPzBI/A0UgquDH0Tg9gcnkzg
	 YaQYfoygNZb7A==
Date: Sun, 20 Dec 2026 18:41:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 06/18] iio: adc: add Samsung S2MPG10 power meter
 driver
Message-ID: <20261220184136.5df5287f@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-6-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-6-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:07 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Add an initial IIO driver for the Samsung S2MPG10 PMIC power meter.
>=20
> This initial version supports single-shot power and current readings
> for all S2MPG10 buck converter and LDO outputs, as well as the battery
> voltage (VBAT), using slot 0 and stopping the meter while idle.
> Optional devicetree channel nodes can override rail labels, and
> fwnode_xlate exposes the channels to in-kernel consumers such as
> iio-hwmon.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
A few small things inline.

Generally looks pretty good to me

Jonathan

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> new file mode 100644
> index 000000000000..43454ad430ed
> --- /dev/null
> +++ b/drivers/iio/adc/s2mpg10-meter.c

> +
> +#define S2MPG10_METER_CMS_BUCK \
> +	.current_lsb_pa =3D 976800977, .power_lsb_pw =3D 6105006
> +#define S2MPG10_METER_CMD_BUCK \
> +	.current_lsb_pa =3D 1953601954, .power_lsb_pw =3D 12210012
> +#define S2MPG10_METER_CMT_BUCK \
> +	.current_lsb_pa =3D 2930402930U, .power_lsb_pw =3D 18315018
> +#define S2MPG10_METER_150MA_DVS_NLDO \
> +	.current_lsb_pa =3D 36630037, .power_lsb_pw =3D 228938
> +#define S2MPG10_METER_150MA_NLDO \
> +	.current_lsb_pa =3D 36630037, .power_lsb_pw =3D 457875
> +#define S2MPG10_METER_150MA_PLDO \
> +	.current_lsb_pa =3D 36630037, .power_lsb_pw =3D 915751
> +#define S2MPG10_METER_300MA_NLDO \
> +	.current_lsb_pa =3D 73260073, .power_lsb_pw =3D 915751
> +#define S2MPG10_METER_300MA_PLDO \
> +	.current_lsb_pa =3D 73260073, .power_lsb_pw =3D 1831502
> +#define S2MPG10_METER_450MA_DVS_NLDO \
> +	.current_lsb_pa =3D 109890110, .power_lsb_pw =3D 686813
> +#define S2MPG10_METER_800MA_DVS_NLDO \
> +	.current_lsb_pa =3D 195360195, .power_lsb_pw =3D 1221001
> +#define S2MPG10_METER_800MA_NLDO \
> +	.current_lsb_pa =3D 195360195, .power_lsb_pw =3D 2442002
> +#define S2MPG10_METER_800MA_PLDO \
> +	.current_lsb_pa =3D 195360195, .power_lsb_pw =3D 4884005
> +
> +#define S2MPG10_METER_INPUT(_id, _mux, _name, _res) \
> +	{ .id =3D S2MPG10_METER_##_id, .muxsel =3D _mux, .name =3D _name, _res }

Maybe use ... and __VA_ARGS__ from c99 rather than magic last parameter.

> +
> +static const struct s2mpg10_meter_input s2mpg10_meter_inputs[] =3D {
> +	S2MPG10_METER_INPUT(BUCK1, 0x01, "buck1m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK2, 0x02, "buck2m", S2MPG10_METER_CMT_BUCK),
> +	S2MPG10_METER_INPUT(BUCK3, 0x03, "buck3m", S2MPG10_METER_CMD_BUCK),
> +	S2MPG10_METER_INPUT(BUCK4, 0x04, "buck4m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK5, 0x05, "buck5m", S2MPG10_METER_CMT_BUCK),
> +	S2MPG10_METER_INPUT(BUCK6, 0x06, "buck6m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK7, 0x07, "buck7m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK8, 0x08, "buck8m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK9, 0x09, "buck9m", S2MPG10_METER_CMS_BUCK),
> +	S2MPG10_METER_INPUT(BUCK10, 0x0a, "buck10m", S2MPG10_METER_CMT_BUCK),
> +	S2MPG10_METER_INPUT(LDO1, 0x21, "ldo1m", S2MPG10_METER_150MA_DVS_NLDO),
> +	S2MPG10_METER_INPUT(LDO2, 0x22, "ldo2m", S2MPG10_METER_800MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO3, 0x23, "ldo3m", S2MPG10_METER_800MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO4, 0x24, "ldo4m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO5, 0x25, "ldo5m", S2MPG10_METER_150MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO6, 0x26, "ldo6m", S2MPG10_METER_150MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO7, 0x27, "ldo7m", S2MPG10_METER_450MA_DVS_NLDO),
> +	S2MPG10_METER_INPUT(LDO8, 0x28, "ldo8m", S2MPG10_METER_300MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO9, 0x29, "ldo9m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO10, 0x2a, "ldo10m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO11, 0x2b, "ldo11m", S2MPG10_METER_150MA_DVS_NLDO=
),
> +	S2MPG10_METER_INPUT(LDO12, 0x2c, "ldo12m", S2MPG10_METER_800MA_DVS_NLDO=
),
> +	S2MPG10_METER_INPUT(LDO13, 0x2d, "ldo13m", S2MPG10_METER_800MA_DVS_NLDO=
),
> +	S2MPG10_METER_INPUT(LDO14, 0x2e, "ldo14m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO15, 0x2f, "ldo15m", S2MPG10_METER_800MA_DVS_NLDO=
),
> +	S2MPG10_METER_INPUT(LDO16, 0x30, "ldo16m", S2MPG10_METER_800MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO17, 0x31, "ldo17m", S2MPG10_METER_800MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO18, 0x32, "ldo18m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO19, 0x33, "ldo19m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO20, 0x34, "ldo20m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO21, 0x35, "ldo21m", S2MPG10_METER_300MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO22, 0x36, "ldo22m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO23, 0x37, "ldo23m", S2MPG10_METER_300MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO24, 0x38, "ldo24m", S2MPG10_METER_150MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO25, 0x39, "ldo25m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO26, 0x3a, "ldo26m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO27, 0x3b, "ldo27m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO28, 0x3c, "ldo28m", S2MPG10_METER_300MA_NLDO),
> +	S2MPG10_METER_INPUT(LDO29, 0x3d, "ldo29m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO30, 0x3e, "ldo30m", S2MPG10_METER_150MA_PLDO),
> +	S2MPG10_METER_INPUT(LDO31, 0x3f, "ldo31m", S2MPG10_METER_300MA_PLDO),
> +};


> +
> +static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
> +				     struct iio_chan_spec const *chan, int *val)
> +{
> +	struct s2mpg10_meter_slot slot =3D {
> +		.muxsel =3D chan->type =3D=3D IIO_VOLTAGE ?
> +			  st->volts[chan->address].muxsel :
> +			  st->rails[chan->address].muxsel,
> +		.lpf_current =3D chan->type !=3D IIO_POWER,
> +	};
> +	u8 buf[S2MPG10_METER_LPF_BYTES];
> +	int ret, stop_ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (st->shutdown)
> +		return -ESHUTDOWN;
> +
> +	ret =3D s2mpg10_meter_start(st, &slot, 1);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_bulk_read(st->regmap, S2MPG10_METER_LPF_DATA_CH0_1,
> +			       buf, sizeof(buf));

I'd just duplicate the tiny bit of cleanup.

	if (ret) {
		s2mpg10_meter_stop(st);
		return ret;
	}

	*val =3D ...

Avoids the dance of many rets.

> +	if (!ret)
> +		*val =3D get_unaligned_le24(buf) & S2MPG10_METER_LPF_MASK;
> +
> +	stop_ret =3D s2mpg10_meter_stop(st);
> +
> +	return ret ?: stop_ret;
> +}


> +static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)

Given you've used property accessors throughout rather than of specific ones
(which is good) rename this to parse_fw() or something like that.

> +{
> +	struct device *dev =3D st->dev;
> +	u64 seen_int =3D 0;
> +
> +	st->rails =3D devm_kzalloc_objs(dev, *st->rails,
> +				      ARRAY_SIZE(s2mpg10_meter_inputs));
> +	if (!st->rails)
> +		return -ENOMEM;
> +

...


> +static int s2mpg10_meter_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct iio_dev *indio_dev;
> +	struct s2mpg10_meter *st;
> +	struct regmap *regmap;
> +	int ret;
> +
> +	regmap =3D dev_get_regmap(dev->parent, "meter");
> +	if (!regmap)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "failed to get meter regmap\n");
> +
> +	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st =3D iio_priv(indio_dev);
> +	st->dev =3D dev;
> +	st->regmap =3D regmap;
> +
> +	ret =3D devm_mutex_init(dev, &st->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D s2mpg10_meter_parse_dt(st);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(dev, s2mpg10_meter_stop_action, st);

Why here? Seems unlikely that anything before this point turned it on?
We should be able to assume any call that fails is side effect free so I'd
expect this after some call that was likely to turn the device on, or a com=
ment
on why it has this unusual ordering.

> +	if (ret)
> +		return ret;
> +
> +	scoped_guard(mutex, &st->lock) {

Push that into s2mpg10_meter_hw_init()

Then no need for lockdep / __must_hold etc. In there a simple
guard() at the top should do the job nicely.


> +		ret =3D s2mpg10_meter_hw_init(st);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to initialize meter\n");
> +	}
> +
> +	ret =3D s2mpg10_meter_build_channels(st, indio_dev);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name =3D "s2mpg10";
> +	indio_dev->info =3D &s2mpg10_meter_iio_info;
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +
> +	platform_set_drvdata(pdev, st);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

> +static const struct of_device_id s2mpg10_meter_of_match[] =3D {
> +	{ .compatible =3D "samsung,s2mpg10-meter" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
> +
> +static const struct platform_device_id s2mpg10_meter_id[] =3D {
> +	{ "s2mpg10-meter" },

named initializers for these.

Most IIO drivers have this done now because it is needed for some
cleanup Uwe id doing across the tree.

Good practice anyway!

Jonathan

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);

