Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593291;
	b=uD05UoFXImVZYepPFSG4dnG5B7sDo+OQkdiukxfNnihceKoTKiwkEQP7yws189hbNoiw
	 d7ZbOdM3iLuOkwxldzEqvSeikBStWFiInCBZI0+AIZrjT2fuDf5KiSNSE7Y6uCKDNDUlX
	 gZ/3fRLM5MAqHdgCIOpkaP8yJ+24iMfoaS88zOAX9sRClU/NPgpwUY8lHfQNysn+sS5Wz
	 sumqef9mlkE07JJUpPpUBHVOESE5t1LzsfmronvxfUuyxAw3ewYOkxPGQ3FQYz+eTDheR
	 srtwIq7RF5fYkB8MwcCVg6cXDHle1YBXu4+A0cZbMR5cJip2gBMNLycgMdGzErOFKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UD4u5qjz6wq3von6MQdHlrcaLz1QlmcdP9tenHYJy0s=;
	b=PXw2g7McTeb/CWcVE8kU57SWU9SA8MOwXYiLLYTUZTYJRFqIid1fz7Mlun2ER7sfNCvy
	 PKvRK6a0wrr4kqCx8cI4+N4tP+mnPikc/t58MHz5snm1Q3FCQtk1lcSJ7QgPfijEPyMiP
	 npr52VdBXwKnGz8evYHvOhHyXADRGIAmEQZWVtlI/cT4FNqExYaHUgGyS5XdByFJQX40o
	 LvDbVzrXjBMQSypqbpRq9ii/NGW6O9tHd2DbHUJrctCAUIN1dj49y3XC0O7YsH/LkX3A4
	 YPLR+xaTbB5lliSTIEfbkErd8JuLQPyRh1lX+bup9wL63cB31muZlHlNs4w4CLPC95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hWyFOuJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8955B606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 21:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWyFOuJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC8C1F0093B;
	Sun,  6 Dec 2026 21:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593291;
	bh=UD4u5qjz6wq3von6MQdHlrcaLz1QlmcdP9tenHYJy0s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hWyFOuJ/SjW7Jv3Z9tzge/sTXiTKqz0b9vdnumUBZNoI+mp2jYnQ1abRukcPch0if
	 aJ0zeEa5zlBtLbVlM9HwfLXTiivjnjQBTbATv3IYt/mmq7jQeRwXDovEHehgHvwrqW
	 bG+F9Q+TXgIf200YNXKNKqg30xu+H+nb1inEGFHV76+pb54Z4wKC3bEUSaYgSz6xmx
	 T2xxD2gth+PXpFy6GQmiJkDb+Leq56NdcpYxUduOzaNY5g+o5Ds6Zjrm4N8PBDn589
	 c6a3y1LCZrCMFR2VagU9vcTVJ4s+AMjRdoEA9X2yzywqV+9kGeWOwzM52Y8zofLilR
	 B/ynGdBUdligQ==
Date: Sun, 6 Dec 2026 21:41:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH] iio: light: tsl4531: Use local struct device pointer in
 probe
Message-ID: <20261206214123.428d7d0b@jic23-hlaptop>
In-Reply-To: <20261206113424.94257-1-vineet789thakran@gmail.com>
References: <20261206113424.94257-1-vineet789thakran@gmail.com>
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

On Sun,  6 Dec 2026 11:34:24 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> tsl4531_probe() already has a local struct device pointer. Use it for
> the remaining &client->dev uses in the function too.
> 
> No functional change.
> 
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
>  drivers/iio/light/tsl4531.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
> index c7de208e3e54..d0d178c9469c 100644
> --- a/drivers/iio/light/tsl4531.c
> +++ b/drivers/iio/light/tsl4531.c
> @@ -178,7 +178,7 @@ static int tsl4531_probe(struct i2c_client *client)
>  	struct iio_dev *indio_dev;
>  	int ret;
>  
> -	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
>  	if (!indio_dev)
>  		return -ENOMEM;
>  
> @@ -188,7 +188,7 @@ static int tsl4531_probe(struct i2c_client *client)
>  
>  	ret = tsl4531_check_id(client);
>  	if (ret) {
> -		dev_err(&client->dev, "no TSL4531 sensor\n");
> +		dev_err(dev, "no TSL4531 sensor\n");
Whilst here make this
	if (ret)
		return dev_err_probe(dev, ret, "no TSL4531 sensor\n");

It isn't worth the churn of leaving this for another patch.

>  		return ret;
>  	}
>  
> 
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> prerequisite-patch-id: ebc775e205bba8f865def035673350511aeed8ec

