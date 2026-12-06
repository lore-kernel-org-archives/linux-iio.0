Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596076;
	b=0kOhB0qvD6l9CAjUah2tCvKHbdh7FroLS5t6qq+V1z3+qONHvW+kG46FZitB3K2/M+0d
	 rPOcF4oUbF9Jy1t0AjmDOH+FgDyCCcxcUrM1wj6QWaB05xwWLhkP3Ozbh1kPzxp1EUM2O
	 Sy15e/HyA6xPcGl3LEQ5y7YI67hA5bdGNvNtsZwe+fmVY1fs0JZRfqYuyrXj7llZInZzA
	 2FSQYsC9yJL9y9fJO+4h2DInTx6w0HUAkwLFhKNWeJP6OY4lgsZQTpQw7QgwjuAVyTnbn
	 BZwx/Sayg0FrNHbwdm6XhIXbO7ZaBNLlx3q22uA3/1OxA8MW/fcqlWCdbV2nVwx5Cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JUFmCael8MP7FBPFyHuU7QaiWigjzqgPsMc3BHrsnZ0=;
	b=Uv/hYG5sR7pnLMpb3Gty7x1Jx14HkKeVBmkt4ZAf6G4SnbITAk4gJfXGvmgWNcqkdxTd
	 x81xAn+y4f+wwenDBDuO5Am+cXJkDrCR75fPyG33GeVBSCxXPpkI2ki2rD/taYLb/qJGn
	 yGbG7UDhaFdYuMYRf64AtqlOt4aJHL6zIRFqH7Zse01fHWEFoMqMoDgZzoEXQqW4ZIhHI
	 rnJVlgbMVO/4Wl9+eMkTq1Y2LAiGw9oM9NYelaIoHlAjNLZypK0REvqSOIXy7axSp+11W
	 Vuij2KL7k3RXHOqFdtraid6xmPFn9liUBOSM4zqYT8i+595HpIfjfu1/WIt+3ULCTlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo4KkrW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31002606A31F;
	Sun,  6 Dec 2026 22:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo4KkrW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0319F1F0093B;
	Sun,  6 Dec 2026 22:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596076;
	bh=JUFmCael8MP7FBPFyHuU7QaiWigjzqgPsMc3BHrsnZ0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mo4KkrW6+Vih9t8GQ71vPIU93xb1aBWxeuljhSRygm4RAofCi+HSY90Sja+PqBQyV
	 qEEBXoWf9s0MdhjCONPZz5cLDGInzqvIItaWBURRYCuINX77drAzPA43f12IYTTTWi
	 fYCCMG1A+0P85F+7nk48aCAISd13Z7yVjik9Eat4t80RWULRtDds2EMzRYZvNQjbd2
	 nfyMo+gnyDEJZO+eR7BQmjXBzQPhlawFVbVHBmLyTBak90i1VTDF0g60od/XHqNjLl
	 EworNQ+gR2ixUY7UYxBuG/wAB4V/VLGMumXUPnQQcjfUurJLLm6DfBWqmmoV9gnzGc
	 qJfYAEz+LIelw==
Date: Sun, 6 Dec 2026 22:27:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: NanamiKite <nanami@yosoro.hk>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <20261206222749.1947f38f@jic23-hlaptop>
In-Reply-To: <tencent_9200994207A2F601959504D19340EC540707@qq.com>
References: <20261204085504.184447-1-nanami@yosoro.hk>
	<tencent_9200994207A2F601959504D19340EC540707@qq.com>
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

On Fri,  4 Dec 2026 16:55:04 +0800
NanamiKite <nanami@yosoro.hk> wrote:

> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads, along
> with scale, 6DOF ODR configuration, and mount-matrix.
> 
> Signed-off-by: NanamiKite <nanami@yosoro.hk>

Hi NanamiKite,

In line I talk a bit about how we would add buffered support to this.
I 'think' it is the simplest of the possible cases where in practice
sampling frequencies are fixed for that (so provide buffer/sampling_frequency
as well as the per channel type ones. However, I only briefly glanced at the
datasheet today so I may be missing something.  The reason this
matters now is it is very hard to correct for design choices that
may make buffered support complex later.  I think we are fine but please
take a close look at that.

Other comments all very minor.

Note that for an RFC I would have expected to see questions that needed
answers or some other explanation of why you consider the driver not
ready to be considered for merge.  Makes sure to include those for v2
or just drop the RFC tag.

> diff --git a/drivers/iio/imu/Makefile b/drivers/iio/imu/Makefile
> index 3268dc237..898fdb1ed 100644
> --- a/drivers/iio/imu/Makefile
> +++ b/drivers/iio/imu/Makefile
> @@ -31,6 +31,8 @@ obj-y += inv_mpu6050/
>  
>  obj-$(CONFIG_KMX61) += kmx61.o
>  
> +obj-$(CONFIG_QMI8658) += qmi8658.o
> +
Not sure why we ended up with blank lines in here. I'd not bother adding
another one!

>  obj-$(CONFIG_SMI240) += smi240.o
>  
>  obj-y += smi330/
> diff --git a/drivers/iio/imu/qmi8658.c b/drivers/iio/imu/qmi8658.c
> new file mode 100644
> index 000000000..6ccb67dcf
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658.c


> +
> +static int qmi8658_read_raw_val(struct qmi8658_data *data,
> +				const struct iio_chan_spec *chan, int *val)
> +{
> +	__le16 raw;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = regmap_bulk_read(data->regmap, chan->address, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	*val = (s16)le16_to_cpu(raw);

Small preference for
	*val = sign_extend32(le16_to_cpu(raw), 15);
as makes intent a little more obvious than the cast + looks like
all the cases where sizes are such that cast isn't an option.

> +	return IIO_VAL_INT;
> +}

> +}
> +
> +static int qmi8658_update_locked(struct qmi8658_data *data, unsigned int reg,
> +				 unsigned int mask, unsigned int reg_val,
> +				 unsigned int *target, unsigned int idx)

See below. I think this helper is hurting readability.

> +{
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = regmap_update_bits(data->regmap, reg, mask, reg_val);
> +	if (ret)
> +		return ret;
> +
> +	*target = idx;
> +	return 0;
> +}
> +
> +static int qmi8658_set_scale(struct qmi8658_data *data, enum iio_chan_type type,
> +			     int val, int val2)
> +{
> +	unsigned int *target;
> +	unsigned int reg_val;
> +	unsigned int mask;
> +	unsigned int reg;
> +	int idx;
> +
> +	switch (type) {
> +	case IIO_ACCEL:
> +		idx = qmi8658_find_table_idx(qmi8658_accel_scales,
> +					     ARRAY_SIZE(qmi8658_accel_scales),
> +					     val, val2);
> +		if (idx < 0)
> +			return idx;
> +
> +		reg = QMI8658_REG_CTRL2;
> +		mask = QMI8658_CTRL2_ACCEL_FS_MASK;
> +		reg_val = FIELD_PREP(QMI8658_CTRL2_ACCEL_FS_MASK, idx);
> +		target = &data->accel_fs_idx;
> +		break;
> +	case IIO_ANGL_VEL:
> +		idx = qmi8658_find_table_idx(qmi8658_gyro_scales,
> +					     ARRAY_SIZE(qmi8658_gyro_scales),
> +					     val, val2);
> +		if (idx < 0)
> +			return idx;
> +
> +		reg = QMI8658_REG_CTRL3;
> +		mask = QMI8658_CTRL3_GYRO_FS_MASK;
> +		reg_val = FIELD_PREP(QMI8658_CTRL3_GYRO_FS_MASK, idx);
> +		target = &data->gyro_fs_idx;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return qmi8658_update_locked(data, reg, mask, reg_val, target, idx);

As below. I think this ends up more complex to ready than just having the code
inline.  If appropriate you could even do the regmap reads in the case
blocks above and just hold the lock a little longer than currently.


> +}
> +
> +static int qmi8658_set_samp_freq(struct qmi8658_data *data,
> +				 enum iio_chan_type type, int val, int val2)
> +{
> +	unsigned int odr_field;
> +	unsigned int *target;
> +	unsigned int reg_val;
> +	unsigned int mask;
> +	unsigned int reg;
> +	int idx;
> +
> +	idx = qmi8658_find_table_idx(qmi8658_samp_freqs,
> +				     ARRAY_SIZE(qmi8658_samp_freqs),
> +				     val, val2);
> +	if (idx < 0)
> +		return idx;
> +
> +	odr_field = QMI8658_ODR_6DOF_MIN_REG - idx;
> +
> +	switch (type) {
> +	case IIO_ACCEL:
> +		reg = QMI8658_REG_CTRL2;
> +		mask = QMI8658_CTRL2_ACCEL_ODR_MASK;
> +		reg_val = FIELD_PREP(QMI8658_CTRL2_ACCEL_ODR_MASK, odr_field);
> +		target = &data->accel_odr_idx;
> +		break;
> +	case IIO_ANGL_VEL:
> +		reg = QMI8658_REG_CTRL3;
> +		mask = QMI8658_CTRL3_GYRO_ODR_MASK;
> +		reg_val = FIELD_PREP(QMI8658_CTRL3_GYRO_ODR_MASK, odr_field);
This is allowing the different channel types to have different sampling frequencies.
That makes things quite a bit more complex when you come to add buffered capture
support - given we can't retrofit some of the solutions to that later, we need
to think about it now.

What works depends a bit on how the hardware deals with it.  I took a quick look
at the datasheet but please look into this a little deeper.

options:
1. When using buffered mode we assume fifo is in play and that fifo can take
   one of several forms.
   a) ODR is same for both accel and gyro and we get them in same order every
      time (I think that's what we have here?)
   b) Data is tagged.  So each fifo entry tells us what it is. This means separate
      iio buffers.  Given the multi buffer support isn't really all there for one
      iio_dev, we either need to finish that work or do what most drivers do today
      which is multiple child iio_devs.
   c) Ratios of ODRs.  So fixed pattern but different rates.  This is the worst
      to handle but thankfully rare.
2. Non fifo buffered modes.  Differing ODRs allowed?  Same problem as 1.b.


I think we have the easy case, but I'm not sure what that means for
the ODRs here.  Are they just about filtering or do they reflect real rates
at which data can be read?

The quaternion support is probably best done by just leaving that as sysfs
access only given it runs at max 64Hz.



> +		target = &data->gyro_odr_idx;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return qmi8658_update_locked(data, reg, mask, reg_val, target, idx);

I think this is factoring out too small a chunk of code to be worth doing.
This is particularly true because it's not obvious from the function
name why it gets idx.  Just have the small about of repeated code of
having the calls directly here and at the other callsite.


> +}


> +
> +static int qmi8658_chip_init(struct qmi8658_data *data)
> +{
> +	unsigned int odr_reg;
> +	unsigned int val;
> +	int ret;
> +
> +	odr_reg = QMI8658_ODR_6DOF_MIN_REG - QMI8658_DEFAULT_ODR_IDX;
> +
> +	ret = regmap_read(data->regmap, QMI8658_REG_WHO_AM_I, &val);

Consider local variables from regmap and device pointers.  Tends
to improve readability for this sort of code.

> +	if (ret)
> +		return dev_err_probe(data->dev, ret,
> +				     "Failed to read WHO_AM_I register\n");
You mention in your reply to Andy wanting to keep these in probe()?
I don't see that as appropriate here where init() is only called from
probe and the messages are much more useful than we would have out there.

Keep them in here.

> +
> +	if (val != QMI8658_WHO_AM_I_VAL)
> +		dev_warn(data->dev, "Unexpected WHO_AM_I value: 0x%02x\n", val);

dev_info() at most.  We expect this to happen if a new device is implemented
in future that is suitable for a fallback compatible in DT.

...

> +
> +	return 0;
> +}


> +
> +static const struct i2c_device_id qmi8658_id[] = {
> +	{ "qmi8658c" },

Uwe already covered this. To reiterate, named initializer.

Thanks

Jonathan


> +	{ }

