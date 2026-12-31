Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736506;
	b=o5PSr6AqrXm68CdwKPCZhzKB5paL5dBGnbONR1PbZMkbwfbuGrucedtR7CPe+hZ8GV+Z
	 hYlO69E3wW8nbumRRUxwBG+LeVg6gXPJnMPn6RXFJr01xJ5pkQ2mRDapsOFDvO5JeyDyE
	 /xJQS/CuoH5WJknHnHmFj2ppOnqmkbAEckfjg337pb75Ijpq1UhdbDBsKfJUbBQuT/iNm
	 y7j/PeKO2yLdLCQbaL7ykni4hlsYOtrYjNnkIIFAbN13rbltzmLslrkHEFMY8wmqSQtIL
	 ++W35ByNlCPK318ZXjCB8DzdpQjL0r2Ku+A/8ZlsTkGjfyh87gtXSzZRt1HWKwRALqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qXdsym4+7dZyWyBykUK8u3mwBJdZbyCOpgf3dZ9F11E=;
	b=DX5eYa2gmToNZtia2DgKuTL+bjYWbvYlKbr3NH7w7gi7UwZ7iAg0TiMLwQDDvv+LBgD9
	 rbwQ7Wko9O7AFqmuD4pAraUIC7GiSMVaruoDYweKuGux4NYsLJ2hW+OJCsKp5844w1VPb
	 0bkusV6GX1XV0JdD8O74E3Dc/OOjdb9LFL8tW6SPgpin9n1ZS17d6tqRfSeyewrpWznM9
	 YbsoejQl9rhYKD0re5Dkwp6bxyetR2mxdxSRocQ0k96KKl6STd528GSIKoUwE+IC2BRwc
	 C1dKSt/1Kpjy1nx19Cx+cwDJ3TOotXQ+8L+q+kKx8n09OIN3lVzqOS0R1SE8WO6RMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgGrTCEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92B2606A31F;
	Thu, 31 Dec 2026 17:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgGrTCEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597A51F000C4;
	Thu, 31 Dec 2026 17:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736506;
	bh=qXdsym4+7dZyWyBykUK8u3mwBJdZbyCOpgf3dZ9F11E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QgGrTCEY1OfR0XwLzSPQRsNEXjqb8PWeZFm3D8UEawGsvQdbAGltTbqrk6YZu3qc4
	 y0kSVlGeappfhT+Cfe0R+meOsBFd9RoX+27pHjYBz62sCxR9wbZUJM174eT0CtRN+W
	 ALMD6NSbHrsho3wdDt9SnKHyrIj4AiEsgJFfvk7m8HZPJKMMbUFaVbJatzjt5hMKBo
	 7Nx5dJGbSQP7iJY4A5BvgTS3V0+d4UrfPr8lZrKngGlL7x+enhYmmfPnO+G13VCsYU
	 2Kw8DVSTbb5K4B9+HLPGkCoksLJR8LKbIM6dleZO42KC2NGQsZ2LkBm2meETFliq38
	 I14AWFQr5hSig==
Date: Thu, 31 Dec 2026 17:01:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] iio: accel: bmi088: add data-ready trigger
 support
Message-ID: <20261231170136.662abe0a@jic23-hlaptop>
In-Reply-To: <20261230082334.1664618-5-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-5-jerrysteve1101@gmail.com>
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

On Wed, 30 Dec 2026 16:23:25 +0800
Jun Yan <jerrysteve1101@gmail.com> wrote:

> The BMI088 accelerometer driver only supported direct sysfs reads,
> which prevents using the sensor with a triggered IIO buffer.  Add a
> data-ready trigger and a triggered buffer so samples can be captured at
> the sensor output data rate.
> 
> The data-ready interrupt is mapped to INT1 and the pin is configured as
> an active-high push-pull output.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Hi Jun,

This is looking like fairly dated code. Are you working against an old
tree and forward porting to upstream?  Please check you are following
latest upstream conventions and interfaces.

Various comments inline.

Thanks,

Jonathan

> ---
>  drivers/iio/accel/bmi088-accel-core.c | 174 +++++++++++++++++++++++++-
>  1 file changed, 173 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
> index 995eaba4784a..ea4c4acc5eed 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c
> @@ -11,7 +11,11 @@
>  #include <linux/bitfield.h>
>  #include <linux/delay.h>
>  #include <linux/iio/iio.h>
> +#include <linux/iio/buffer.h>
>  #include <linux/iio/sysfs.h>
> +#include <linux/iio/trigger.h>
> +#include <linux/iio/trigger_consumer.h>
> +#include <linux/iio/triggered_buffer.h>
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/pm.h>
> @@ -126,6 +130,12 @@ struct bmi088_accel_data {
>  	struct regmap *regmap;
>  	const struct bmi088_accel_chip_info *chip_info;
>  	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
> +	struct {
> +		__le16 chans[3];
> +		aligned_s64 timestamp;
> +	} scan;
> +	struct iio_trigger *dready_trig;
> +	bool dready_trigger_on;

Look at the line above what you just added and make sure you understand
what the __aligned(IIO_DMA_MINALIGN) is there todo.
This breaks that.  You might never see the problem on a particular platform
but it leads to really odd data corruption on platforms where it does
matter.

>  };
>  
>  static const struct regmap_range bmi088_volatile_ranges[] = {
> @@ -443,6 +453,12 @@ static int bmi088_accel_write_raw(struct iio_dev *indio_dev,
>  	.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
>  				BIT(IIO_CHAN_INFO_SCALE), \
>  	.scan_index = AXIS_##_axis, \
> +	.scan_type = { \
> +		.sign = 's', \
> +		.realbits = 16, \
> +		.storagebits = 16, \
> +		.endianness = IIO_LE, \
> +	}, \
>  }
>  
>  static const struct iio_chan_spec bmi088_accel_channels[] = {
> @@ -494,6 +510,133 @@ static const unsigned long bmi088_accel_scan_masks[] = {
>  	0
>  };
>  
> +static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
> +					 bool status)
> +{
> +	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
> +				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
> +				  status ?
> +				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);

regmap_assign_bits()

though if following suggestion below, I'd just use regmap_set_bits() and regmap_clear_bits()
in the two separate paths that will result.

> +}

> +
> +static int bmi088_accel_data_rdy_trigger_set_state(struct iio_trigger *trig,
> +						   bool state)
> +{
> +	struct iio_dev *indio_dev = iio_trigger_get_drvdata(trig);
> +	struct bmi088_accel_data *data = iio_priv(indio_dev);
> +	struct device *dev = regmap_get_device(data->regmap);
> +	int ret;
> +
> +	if (state) {

This suffers from normal problem of these set state that it mixes
up too many things.  I'd just have a pair of helpers, one each
for turning it on and off.  You'll repeat about 2 lines of code
but loose a bunch of conditional stuff.

> +		ret = pm_runtime_resume_and_get(dev);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = bmi088_accel_set_new_data_irq(data, state);
> +	if (ret) {
> +		if (state) {
> +			pm_runtime_mark_last_busy(dev);

Look at an up to date tree. You'll find this pattern is no longer there...

> +			pm_runtime_put_autosuspend(dev);
> +		}
> +		return ret;
> +	}
> +
> +	data->dready_trigger_on = state;
> +
> +	if (!state) {
> +		pm_runtime_mark_last_busy(dev);
> +		pm_runtime_put_autosuspend(dev);
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct iio_trigger_ops bmi088_accel_trigger_ops = {
> +	.set_trigger_state = bmi088_accel_data_rdy_trigger_set_state,
> +};
> +
> +static irqreturn_t bmi088_accel_data_rdy_trig_poll(int irq, void *private)
> +{
> +	struct iio_dev *indio_dev = private;
> +	struct bmi088_accel_data *data = iio_priv(indio_dev);
> +
> +	if (data->dready_trigger_on)
> +		iio_trigger_poll(data->dready_trig);

Why would we see an interrupt if the trigger isn't on? If it is race
conditions on the edges then this won't help beyond narrowing those
races.

> +
> +	return IRQ_HANDLED;
> +}
> +
> +static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
> +				      struct iio_dev *indio_dev, int irq)
> +{
> +	struct device *dev = regmap_get_device(data->regmap);
> +	int ret;
> +
> +	ret = bmi088_accel_config_irq(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_request_irq(dev, irq,
> +			       bmi088_accel_data_rdy_trig_poll,
> +			       IRQF_TRIGGER_RISING,

Why are you forcing it to be TRIGGER_RISING?

> +			       "bmi088_accel_event",
> +			       indio_dev);
> +	if (ret)
> +		return ret;
> +
> +	data->dready_trig = devm_iio_trigger_alloc(dev,
> +						   "%s-dev%d",
> +						   indio_dev->name,
> +						   iio_device_id(indio_dev));

wrap to 80 chars, so multiple parameters per line.

> +	if (!data->dready_trig)
> +		return -ENOMEM;
> +
> +	data->dready_trig->dev.parent = dev;
> +	data->dready_trig->ops = &bmi088_accel_trigger_ops;
> +	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
> +	ret = iio_trigger_register(data->dready_trig);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->trig = iio_trigger_get(data->dready_trig);
> +

Check the current tree. How this is done has changed.  There are a few instances
of this pattern left because the final conversion patch set is under review.

> +	return 0;
> +}
> +
>  static int bmi088_accel_chip_init(struct bmi088_accel_data *data, enum bmi_device_type type)
>  {
>  	struct device *dev = regmap_get_device(data->regmap);
> @@ -579,14 +722,38 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
>  	pm_runtime_use_autosuspend(dev);
>  	pm_runtime_put(dev);
>  
> +	if (irq > 0) {
> +		ret = bmi088_accel_trigger_probe(data, indio_dev, irq);

Bunch of devm calls in here. Cleanup of those will run out of order with the cleanup of
stuff before this point.  All fixed if you take everything over to devm.
There are probably not bugs here but it wastes time reasoning about things that
are avoided by ensuring simple remove that is reverse of probe ordering.

> +		if (ret)
> +			goto err_pm_cleanup;
> +	}
> +
> +	ret = iio_triggered_buffer_setup(indio_dev,
> +					 iio_pollfunc_store_time,
> +					 bmi088_accel_trigger_handler,
> +					 NULL);
> +	if (ret) {
> +		dev_err(dev, "Failed to setup triggered buffer\n");
return dev_err_probe() will be appropriate after making other suggested changes.

> +		goto err_trigger_unregister;
> +	}
> +
>  	ret = iio_device_register(indio_dev);
>  	if (ret) {
>  		dev_err(dev, "Unable to register iio device\n");
> -		goto err_pm_cleanup;
> +		goto err_buffer_cleanup;
>  	}
>  
>  	return 0;
>  
> +err_buffer_cleanup:
All this stuff goes away if you follow the devm cleanup suggestion that
needs to preceded this and use devm calls in this new code.

> +	iio_triggered_buffer_cleanup(indio_dev);
> +err_trigger_unregister:
> +	if (indio_dev->trig) {
> +		iio_trigger_put(indio_dev->trig);
> +		indio_dev->trig = NULL;

Why set it to NULL?  Probably because you shouldn't be setting it in the first place.
Take a look at the current upstream kernel tree. How this is done has changed this
cycle.

> +	}
> +	if (data->dready_trig)
> +		iio_trigger_unregister(data->dready_trig);
>  err_pm_cleanup:
>  	pm_runtime_dont_use_autosuspend(dev);
>  	pm_runtime_disable(dev);
> @@ -602,6 +769,11 @@ void bmi088_accel_core_remove(struct device *dev)
>  
>  	iio_device_unregister(indio_dev);
>  
> +	iio_triggered_buffer_cleanup(indio_dev);
> +
> +	if (data->dready_trig)
> +		iio_trigger_unregister(data->dready_trig);

Having made the devm changes I suggest in the previous this all get simpler.
Don't add new stuff to remove() functions in IIO drivers. There is almost
always a cleaner solution!

> +
>  	pm_runtime_disable(dev);
>  	pm_runtime_set_suspended(dev);
>  	bmi088_accel_power_down(data);

