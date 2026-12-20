Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783181;
	b=gsYn/Dlp+HKoOViiTwfpHLdfs9NvpSLMB9PdABYwuK4LdbKmrS229WXfbPUOT1opUaed
	 BK+g/r5oUOnsiXwMDyQ47EO/wgAZ3hEfRiE/F6fqumnn8Mi9aJXgYnG11t505UGoAOrGG
	 VCnhOlcOIcUinysmc9dDk65X/sGn2q2sLeCtqd3aDXCc0jVknxQtvjiyliOSzh9gEIFMP
	 7fwcVHAQS6Kf8zFj5VhCLvHMRi9zS94tJxqqbojjVUBcg53XPLVhmo+cah1c/dqgqeswX
	 YeUmznh/Nbay+yOAOl5LEciP20iMt7SK/frbnRoNU97QzT/5nuHBgAp0dGOrgoYPLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SxJFHQDBiYA5JVoaEZBrdXg7nwado0mgDjqmJKbdiZw=;
	b=BpJzajOw4lTBzlz6543Lc7yl125ncZsEA4Uk6z8YFh33hrcaocxyTp4MibfQw3bbMbP6
	 KMA6dYxAIx05wuCYUNay8s1+7UQUboX6y7fa3vpyOlirUG36XjX0ntIy6hYBIMsr8SLZA
	 ubCUnJrH+B/RjJkUekG1f6eVAjaK/bd2ADStaSDrZtkkd9fGhuGYMpgY14j9T8QqRFcwV
	 Ek+Bkt4WJwLFDo7HIbFM8tCRAvegDoyYUXBIVU/+BN0Z75UWNv81B3jV+EOBsOMkI9J0n
	 bNGpcQ8fDxq+qZEu0tKTlCRlu1qYzyUfSg1+p7TXQLfaxYy5pzOmOeZqK4iyccnUbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P9KdR/HM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8C606A31A;
	Sun, 20 Dec 2026 16:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9KdR/HM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CAD61F000D9;
	Sun, 20 Dec 2026 16:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783181;
	bh=SxJFHQDBiYA5JVoaEZBrdXg7nwado0mgDjqmJKbdiZw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P9KdR/HMEtzbC+uXDRXrsRSRW1KrcSda9Tn5W6Cgaepbgq75n0ezrMFTsTmmfbV+8
	 2nb7eyxjKfM7keo5UGbQBi3ftK2d+es2IQ2Tv5ukSXyI/XizyV5gx9XzePTS5y4T3Q
	 4l3kyz8LPJ1D6HaENQo7gH/rtlFBizDl4mDdy4vvHgmVc0m0fFHmvjB4fh7dsFC+u9
	 eqJ32QZCv0eywfS0fJgPRaXi7pbndppil+tSZQ3UB7XBWy5+4vz+G+OWMO+GaSEUK7
	 rgDPkCieU7wAAeBR1Y4egu0KRIKZijbHIH5f655SRTLMGfL+411x5UlO8DYRvSCPPw
	 Nn961hdIHswHg==
Date: Sun, 20 Dec 2026 16:12:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: Puranjay Mohan <puranjay@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>, =?UTF-8?B?TWlxdcOobA==?= Raynal
 <miquel.raynal@bootlin.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: temperature: tmp117: add support for HIGH
 and LOW alerts
Message-ID: <20261220161251.5b7b7ba6@jic23-hlaptop>
In-Reply-To: <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
References: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
	<20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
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

On Fri, 18 Dec 2026 15:53:33 +0100
Thomas Bonnefille <thomas.bonnefille@bootlin.com> wrote:

> The TMP117/116/119 chips allow the user to set an alert if the
> temperature reaches a HIGH or LOW limit.
> 
> Add support for setting the high and low alert limits.
> An IIO event is generated when the temperature crosses either limit
> thanks to an interrupt on the Alert pin.
> 
> Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Hi Thomas,

I was curious about the lack of enable / disable control for these events.
Generally it is nice to be able to start with them off and have userspace
opt in to one or both.  Whilst there is no explicit control for that, I think
the nature of the limit registers is such that you can do it by using
the extreme values.

The definition talks about exceeding the high register value (which can't happen
if you set it to max value) and lower than the low limit register value (which 
can't happen with the minimum possible value).

I don't know if you can actually test this given the temperatures involved
but if you read the datasheet the same way can we add that enable / disable control
for these and default to off?

Thanks,

Jonathan


> ---
>  drivers/iio/temperature/tmp117.c | 119 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 119 insertions(+)
> 
> diff --git a/drivers/iio/temperature/tmp117.c b/drivers/iio/temperature/tmp117.c
> index 74cb8d62bef3c..ca90a8b71586a 100644
> --- a/drivers/iio/temperature/tmp117.c
> +++ b/drivers/iio/temperature/tmp117.c
> @@ -22,9 +22,12 @@
>  #include <linux/regulator/consumer.h>
>  
>  #include <linux/iio/iio.h>
> +#include <linux/iio/events.h>
>  
>  #define TMP117_REG_TEMP			0x0
>  #define TMP117_REG_CFGR			0x1
> +#define TMP117_CFGR_HIGH_ALERT		BIT(15)
> +#define TMP117_CFGR_LOW_ALERT		BIT(14)
>  #define TMP117_REG_HIGH_LIM		0x2
>  #define TMP117_REG_LOW_LIM		0x3
>  #define TMP117_REG_EEPROM_UL		0x4
> @@ -52,6 +55,95 @@ struct tmp11x_info {
>  	int num_channels;
>  };
>  
> +static irqreturn_t tmp117_interrupt_handler(int irq, void *private)
> +{
> +	struct iio_dev *indio_dev = private;
> +	struct tmp117_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	ret = i2c_smbus_read_word_swapped(data->client, TMP117_REG_CFGR);
> +	if (ret < 0 || !(ret & (TMP117_CFGR_HIGH_ALERT | TMP117_CFGR_LOW_ALERT)))
> +		return IRQ_NONE;
> +
> +	if (ret & TMP117_CFGR_HIGH_ALERT)
> +		iio_push_event(indio_dev,
> +			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
> +						    IIO_EV_TYPE_THRESH,
> +						    IIO_EV_DIR_RISING),
> +			       iio_get_time_ns(indio_dev));
> +
> +	if (ret & TMP117_CFGR_LOW_ALERT)
> +		iio_push_event(indio_dev,
> +			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
> +						    IIO_EV_TYPE_THRESH,
> +						    IIO_EV_DIR_FALLING),
> +			       iio_get_time_ns(indio_dev));
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static int tmp117_get_alert_reg(enum iio_event_direction dir, u8 *reg)
> +{
> +	switch (dir) {
> +	case IIO_EV_DIR_RISING:
> +		*reg = TMP117_REG_HIGH_LIM;
> +		return 0;
> +	case IIO_EV_DIR_FALLING:
> +		*reg = TMP117_REG_LOW_LIM;
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int tmp117_read_thresh(struct iio_dev *indio_dev,
> +			      const struct iio_chan_spec *chan,
> +			      enum iio_event_type type,
> +			      enum iio_event_direction dir,
> +			      enum iio_event_info info,
> +			      int *val, int *val2)
> +{
> +	struct tmp117_data *data = iio_priv(indio_dev);
> +	u8 reg;
> +	int ret;
> +
> +	if (info != IIO_EV_INFO_VALUE || type != IIO_EV_TYPE_THRESH)
> +		return -EINVAL;
> +
> +	ret = tmp117_get_alert_reg(dir, &reg);
> +	if (ret)
> +		return ret;
> +
> +	ret = i2c_smbus_read_word_swapped(data->client, reg);
> +	if (ret < 0)
> +		return ret;
> +
> +	*val = sign_extend32(ret, 15);
> +	return IIO_VAL_INT;
> +}
> +
> +static int tmp117_write_thresh(struct iio_dev *indio_dev,
> +			       const struct iio_chan_spec *chan,
> +			       enum iio_event_type type,
> +			       enum iio_event_direction dir,
> +			       enum iio_event_info info,
> +			       int val, int val2)
> +{
> +	struct tmp117_data *data = iio_priv(indio_dev);
> +	u8 reg;
> +	int ret;
> +
> +	if (info != IIO_EV_INFO_VALUE || type != IIO_EV_TYPE_THRESH)
> +		return -EINVAL;
> +
> +	ret = tmp117_get_alert_reg(dir, &reg);
> +	if (ret)
> +		return ret;
> +
> +	return i2c_smbus_write_word_swapped(data->client, reg,
> +					    clamp_t(int, val, S16_MIN, S16_MAX));
> +}
> +
>  static int tmp117_read_raw(struct iio_dev *indio_dev,
>  			   struct iio_chan_spec const *channel, int *val,
>  			   int *val2, long mask)
> @@ -112,12 +204,27 @@ static int tmp117_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec
>  	}
>  }
>  
> +static const struct iio_event_spec tmp11x_obj_event[] = {
> +	{
> +		.type = IIO_EV_TYPE_THRESH,
> +		.dir = IIO_EV_DIR_RISING,
> +		.mask_separate = BIT(IIO_EV_INFO_VALUE),
> +	},
> +	{
> +		.type = IIO_EV_TYPE_THRESH,
> +		.dir = IIO_EV_DIR_FALLING,
> +		.mask_separate = BIT(IIO_EV_INFO_VALUE),
> +	},
> +};
> +
>  static const struct iio_chan_spec tmp117_channels[] = {
>  	{
>  		.type = IIO_TEMP,
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
>  				      BIT(IIO_CHAN_INFO_CALIBBIAS) |
>  				      BIT(IIO_CHAN_INFO_SCALE),
> +		.event_spec = tmp11x_obj_event,
> +		.num_event_specs = ARRAY_SIZE(tmp11x_obj_event),
>  	},
>  };
>  
> @@ -126,6 +233,8 @@ static const struct iio_chan_spec tmp116_channels[] = {
>  		.type = IIO_TEMP,
>  		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
>  				      BIT(IIO_CHAN_INFO_SCALE),
> +		.event_spec = tmp11x_obj_event,
> +		.num_event_specs = ARRAY_SIZE(tmp11x_obj_event),
>  	},
>  };
>  
> @@ -150,6 +259,8 @@ static const struct tmp11x_info tmp119_channels_info = {
>  static const struct iio_info tmp117_info = {
>  	.read_raw = tmp117_read_raw,
>  	.write_raw = tmp117_write_raw,
> +	.read_event_value = tmp117_read_thresh,
> +	.write_event_value = tmp117_write_thresh,
>  };
>  
>  static int tmp117_probe(struct i2c_client *client)
> @@ -208,6 +319,14 @@ static int tmp117_probe(struct i2c_client *client)
>  	indio_dev->num_channels = match_data->num_channels;
>  	indio_dev->name = match_data->name;
>  
> +	if (client->irq) {
> +		ret = devm_request_threaded_irq(&client->dev, client->irq,
> +						NULL, tmp117_interrupt_handler,
> +						IRQF_ONESHOT, match_data->name,
> +						indio_dev);
> +		if (ret)
> +			return dev_err_probe(&client->dev, ret, "irq request error\n");
> +	}
>  
>  	return devm_iio_device_register(&client->dev, indio_dev);
>  }
> 

