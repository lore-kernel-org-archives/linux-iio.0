Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478747;
	b=o7peN4qckG1Mmx0+RoIAxVEN8GM5dDxBg0U8jDwHbSsWQk7IdsO9DVjU7msHTLVzv5jq
	 0qFWjSQrIAzdYBu0gFdNjOOTb8wYpbY6ph/M9JfNJswEp4iWDjUpDw20s0x7jOWuBP4Gr
	 PjofPXj4nnGyaKpzveg+3TlACbPjgK62PweACsNZJdY25leqvZrMm5Rmb8cg9qYrB2F8K
	 qJEMVsT6BF43iBSr2uCLs7P09cgC7rbUeGclLhPWcMTlfvDQV6ER2IHoPL4yv6pXGZsDc
	 Zh24Mwjc3TEssStole7qc7Xcx1Hail5w3gW2lIm8bEeXrgV3j4qLRCIP2e0hw+hB1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478747;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sdi4LM4P6YoEXlMNo0opnPJX9pYgpkzxH8zW90WOBRQ=;
	b=SeTes0NTHIA5ZcLccVutSGjVmJzJOVj2N4tnsguNC/1iym6PV4vz7Yraxy2OEGxMIaRI
	 WkpT650WMg0G7RWvPT4Ui38+8x8DdA54e0YhUhKvst24iLrtdhyB72AFvfL4LhBjdEhm0
	 vO2mZSPJJij7UPiTOPYddJ9VxxnzFvEMBicpSjismvivsoIPG7e8lQew/UAVt2ovLdWaT
	 PG+I3c/xTkXyvfvto6B56UxGfxUnSNCOGorxmAdwpoCAr3g0/K5QCaha0ZIovAJ2Fsfxf
	 QCHQFMpucM5lfrgPDZVgQfc06Bo2CN9VX4p2pCb0kVW5pklTrxxvV3Hi7n7BdNgpAMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sve9CqBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD73606A31F;
	Mon, 28 Dec 2026 17:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sve9CqBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112431F000D9;
	Mon, 28 Dec 2026 17:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478747;
	bh=sdi4LM4P6YoEXlMNo0opnPJX9pYgpkzxH8zW90WOBRQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Sve9CqBb4DpQSNa/g61kPv6nDfsJ2Tq6FQnH6ktgIT5ZmytQdDmLrmjIkAGarosV5
	 zDNHb52f5sojaVHL4c6hxuJnxkuAv+hMdpclhgObINcOkwZZYQmKMZx3glItVlHrc0
	 Nni09C0wY3RyxALZ8lYeKFkBqMknjHK4VY/Ae7mm6X5Q0Bilk0WX4kWIE8MqEnBUVt
	 aZ+6sU3TKm4dcAdKVg40MoaG4cH5bHUNKebyf+JP/MQjmK1fUOYVOpUH899uiSYWGN
	 U9AIlANAY27P+1+6tIgMcfWlXU6UAyqA7hHU0hg5K1Hch/07SoRxHdX/0ixwvIiLaO
	 jz62wbeMuYjsg==
Date: Mon, 28 Dec 2026 17:25:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 crofts@kernel.org, linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: humidity: hdc2010: disable automatic
 measurement with a devm action
Message-ID: <20261228172539.1a132177@jic23-hlaptop>
In-Reply-To: <20261225085417.40529-1-vineet789thakran@gmail.com>
References: <20261225085417.40529-1-vineet789thakran@gmail.com>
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

On Fri, 25 Dec 2026 08:54:17 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> hdc2010_probe() enables Automatic Measurement Mode and then returns
> iio_device_register() directly. If iio_device_register() fails, probe
> fails with AMM still enabled, because remove() is not called for a
> failed probe, and the sensor keeps converting at 5 Hz with no driver
> bound.
> 
> Register a devm action that disables AMM as soon as it has been
> enabled, and use devm_iio_device_register(). devm releases resources in
> reverse order, so on remove the IIO device is still unregistered before
> AMM is disabled, and every probe failure after AMM was enabled now
> disables it too. This replaces the open-coded cleanup in the
> measurement setup error path. Drop the now unused remove() callback.
> 
> While at it, use devm_mutex_init() for the lock, so that the probe does
> not mix managed and unmanaged initialisation.
> 
> Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

https://sashiko.dev/#/patchset/20261225085417.40529-1-vineet789thakran%40gmail.com
Notes that this enables an additional cleanup.

Otherwise, can we also clean up that the driver is doing dev_warn on errors.
Those need to be dev_err().  The one you touch in this patch should be fixed
in here, the other maybe can be as well given you touch all the lines around it!


> ---
> 
> Notes:
>     Changes in v2:
>      - Use devm_mutex_init() instead of mutex_init() (Joshua).
>     
>     v1: https://lore.kernel.org/r/20261213105125.235354-1-vineet789thakran@gmail.com
>     
>     Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
>     HDC2010 hardware.
>     
>     linux-5.10.y has no devm_mutex_init(), so that branch would need a
>     manual backport.
> 
>  drivers/iio/humidity/hdc2010.c | 33 ++++++++++++++++-----------------
>  1 file changed, 16 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
> index 82d68987556dc..a1bb8f7bf2969 100644
> --- a/drivers/iio/humidity/hdc2010.c
> +++ b/drivers/iio/humidity/hdc2010.c
> @@ -248,6 +248,14 @@ static const struct iio_info hdc2010_info = {
>  	.attrs = &hdc2010_attribute_group,
>  };
>  
> +static void hdc2010_disable_amm(void *data)
> +{
> +	struct hdc2010_data *hdc = data;
> +
> +	if (hdc2010_update_drdy_config(hdc, HDC2010_AMM, 0))
> +		dev_warn(&hdc->client->dev, "Unable to restore default AMM\n");

dev_err()  That indicates something has gone very wrong.

> +}
> +
>  static int hdc2010_probe(struct i2c_client *client)
>  {
>  	struct iio_dev *indio_dev;
> @@ -266,7 +274,9 @@ static int hdc2010_probe(struct i2c_client *client)
>  	data = iio_priv(indio_dev);
>  	i2c_set_clientdata(client, indio_dev);
>  	data->client = client;
> -	mutex_init(&data->lock);
> +	ret = devm_mutex_init(&client->dev, &data->lock);
> +	if (ret)
> +		return ret;
>  
>  	/*
>  	 * As DEVICE ID register does not differentiate between
> @@ -284,6 +294,10 @@ static int hdc2010_probe(struct i2c_client *client)
>  	if (ret)
>  		return ret;
>  
> +	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * We enable both temp and humidity measurement.
>  	 * However the measurement won't start even in AMM until triggered.
> @@ -294,26 +308,12 @@ static int hdc2010_probe(struct i2c_client *client)
>  	ret = i2c_smbus_write_byte_data(client, HDC2010_REG_MEASUREMENT_CONF, tmp);
>  	if (ret) {
>  		dev_warn(&client->dev, "Unable to set up measurement\n");

This existing code is silly.  It's a sufficient error that we are exiting.
That's an error level thing not a warning!

		return dev_err_probe(&client->dev, ret, "Unable to set up measurement\n");

However you aren't touching those specific lines so can be a follow up if you want
to do it.


> -		if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
> -			dev_warn(&client->dev, "Unable to restore default AMM\n");
>  		return ret;
>  	}
>  
>  	data->measurement_config = tmp;
>  
> -	return iio_device_register(indio_dev);
> -}
> -
> -static void hdc2010_remove(struct i2c_client *client)
> -{
> -	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> -	struct hdc2010_data *data = iio_priv(indio_dev);
> -
> -	iio_device_unregister(indio_dev);
> -
> -	/* Disable Automatic Measurement Mode */
> -	if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
> -		dev_warn(&client->dev, "Unable to restore default AMM\n");
> +	return devm_iio_device_register(&client->dev, indio_dev);
>  }
>  
>  static const struct i2c_device_id hdc2010_id[] = {
> @@ -336,7 +336,6 @@ static struct i2c_driver hdc2010_driver = {
>  		.of_match_table = hdc2010_dt_ids,
>  	},
>  	.probe = hdc2010_probe,
> -	.remove = hdc2010_remove,
>  	.id_table = hdc2010_id,
>  };
>  module_i2c_driver(hdc2010_driver);
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

