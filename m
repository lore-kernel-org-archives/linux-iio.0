Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513159;
	b=vTc/H6gPXjlF1I0JIoJ1ZwRa5Q5PQVz5gIwfyg6XmCn8PVhmtJ7hBpJc8VxFlKaVOcKl
	 lJirc1haANhck7N8yWGJzu1Zt1ezWNOXaYB3BB3QlbbzameU41Kr35qnViiZb7p9m1aBX
	 F4gRWj8x4rDAfJFogQoZ/VV4fxaNUgQHm49cMBWAkZSB7RkaKKvuRQfcQpr5DiCn8Bx5E
	 ImdTLRrKIBsLt3QBGD1EvwbUAa/emCqlnpOGRweQ6N1f0gTVhHGrH4K1tm5goPyCVQsEj
	 q1a1rd0QY7ny3FGcgjxGBQEYYWa0VUitRbxhOXr4qoELHuNjAJw26JOEXwvZDhPuI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513159;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/fjJbAvvmqlK5NGvcifnpGcayDjAhGq2evPm79oLGN8=;
	b=PbZ1hKHlISaycbkJxqeD2q8+Te1QNKg4419V9s7sqaVieVC5WqdmNqg566h5oBlpXL0b
	 P8MoA9k6Wfivo/mZVyzZWNNunKJCLBGdV1LWOE6hON1iovV+QPFCCf3OzJcDdecz6WbAk
	 znXnjjzQbyzQdN78AKq+chnX4J4s0fdbGX38eS3sgJWP84MCI12n5TWvHGWnDU2mBZsCQ
	 1TZc7pjU4+kJtZulzG0ghxs5Tgc51wBxh4fnWk4D5fxLo5FJ7lYpUAx/OD+E1yq/WX8Po
	 CuMYfuTe16sF9fEJVEdR5f5bgnAj4sdp/BdPMIs+IXFfz3vco9XF2yldCOlNhib11VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEhv4kSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B16606A31F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 23:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEhv4kSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAEB1F00A07;
	Sat,  5 Dec 2026 23:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796513158;
	bh=/fjJbAvvmqlK5NGvcifnpGcayDjAhGq2evPm79oLGN8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NEhv4kSV+ksPldCo9FJmF2LBr9kv2y9LlVF/qA45robnvit7h/4yw9D9WqEin5Iwq
	 he8TfyY4no1CK9PUpxquthWo8bCxxEk3ZMNR2lM86TF5R4hT1M32H3ixbTY+UnKWlF
	 CaHf1tkAdbWCOgBe5KqFpbn0I6ZD8Ch+++riZ5aRDgOGtA3CVZ7GbYy8EBh8UTA5s5
	 Ozzgs4WeXsXUK3m4FaGdpax0Qx4xuBh8OKGCP+EPHLh/WxGfyfwUdynnXxAAv24/My
	 n8cZgwTUUa9aEPDTX3+Fi/D4pmjP/G2UjriFg2N/RQRD3hmGGzLKg58JjBsjfWRc/A
	 6jyTQLSb7QuOA==
Date: Sat, 5 Dec 2026 23:25:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v3] iio: light: tsl4531: Use device-managed cleanup in
 probe
Message-ID: <20261205232556.653f33c9@jic23-hlaptop>
In-Reply-To: <20261205100146.51608-1-vineet789thakran@gmail.com>
References: <20261205100146.51608-1-vineet789thakran@gmail.com>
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

On Sat,  5 Dec 2026 10:01:46 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> The sensor is switched to normal mode during probe, but if a later step
> fails (writing the config register or registering the IIO device), probe
> returns an error and the sensor is left powered on, because remove() is
> not called for a failed probe.
> 
> Register a devm action that powers down the sensor right after it is
> enabled, and use devm_iio_device_register(). This also lets the driver
> drop its remove() callback and the now unused i2c_set_clientdata() call,
> while keeping the same teardown order: unregister first, then power down.
> 
> Fixes: aab9ba7eb263 ("iio: Add tsl4531 ambient light sensor driver")
> Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Applied to the testing branch of iio.git.

Thanks,

Jonathan

> ---
> 
> Notes:
>     Compile-tested only; no hardware available.
>     
>     v3:
>     - Use the local struct device *dev only in the lines added by this
>       patch; leave the existing &client->dev uses untouched (Andy)
>     - Move the compile-tested note below the --- line (Andy)
>     - Add Arnav's Reviewed-by from v1
>     - Link to v2: https://lore.kernel.org/linux-iio/20261203170900.161939-1-vineet789thakran@gmail.com/
>     
>     v2:
>     - Use a local struct device *dev in probe() (Andy)
>     - Link to v1: https://lore.kernel.org/linux-iio/20261201162217.111071-1-vineet789thakran@gmail.com/
> 
>  drivers/iio/light/tsl4531.c | 32 +++++++++++++++++---------------
>  1 file changed, 17 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
> index 2f91ed8a9876..c7de208e3e54 100644
> --- a/drivers/iio/light/tsl4531.c
> +++ b/drivers/iio/light/tsl4531.c
> @@ -160,8 +160,20 @@ static int tsl4531_check_id(struct i2c_client *client)
>  	}
>  }
>  
> +static int tsl4531_powerdown(struct i2c_client *client)
> +{
> +	return i2c_smbus_write_byte_data(client, TSL4531_CONTROL,
> +		TSL4531_MODE_POWERDOWN);
> +}
> +
> +static void tsl4531_powerdown_action(void *client)
> +{
> +	tsl4531_powerdown(client);
> +}
> +
>  static int tsl4531_probe(struct i2c_client *client)
>  {
> +	struct device *dev = &client->dev;
>  	struct tsl4531_data *data;
>  	struct iio_dev *indio_dev;
>  	int ret;
> @@ -171,7 +183,6 @@ static int tsl4531_probe(struct i2c_client *client)
>  		return -ENOMEM;
>  
>  	data = iio_priv(indio_dev);
> -	i2c_set_clientdata(client, indio_dev);
>  	data->client = client;
>  	mutex_init(&data->lock);
>  
> @@ -186,6 +197,10 @@ static int tsl4531_probe(struct i2c_client *client)
>  	if (ret < 0)
>  		return ret;
>  
> +	ret = devm_add_action_or_reset(dev, tsl4531_powerdown_action, client);
> +	if (ret)
> +		return ret;
> +
>  	ret = i2c_smbus_write_byte_data(data->client, TSL4531_CONFIG,
>  		TSL4531_TCNTRL_400MS);
>  	if (ret < 0)
> @@ -197,19 +212,7 @@ static int tsl4531_probe(struct i2c_client *client)
>  	indio_dev->name = TSL4531_DRV_NAME;
>  	indio_dev->modes = INDIO_DIRECT_MODE;
>  
> -	return iio_device_register(indio_dev);
> -}
> -
> -static int tsl4531_powerdown(struct i2c_client *client)
> -{
> -	return i2c_smbus_write_byte_data(client, TSL4531_CONTROL,
> -		TSL4531_MODE_POWERDOWN);
> -}
> -
> -static void tsl4531_remove(struct i2c_client *client)
> -{
> -	iio_device_unregister(i2c_get_clientdata(client));
> -	tsl4531_powerdown(client);
> +	return devm_iio_device_register(dev, indio_dev);
>  }
>  
>  static int tsl4531_suspend(struct device *dev)
> @@ -238,7 +241,6 @@ static struct i2c_driver tsl4531_driver = {
>  		.pm	= pm_sleep_ptr(&tsl4531_pm_ops),
>  	},
>  	.probe = tsl4531_probe,
> -	.remove = tsl4531_remove,
>  	.id_table = tsl4531_id,
>  };
>  
> 
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d

