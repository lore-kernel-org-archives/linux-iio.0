Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592651;
	b=PTNsDJdBOtPuffDr7IkXtY4vCglCDv0IUYXRwcRrLvpEl2og3SDGxk1W6zRtpgcZDUhC
	 TM9SuXROd++cBiYaflqz7Jr8fuqIexNIO50olWO0W3IZoCJxpSBaJ3AcRFJAHcAFA4iRx
	 fYswsInHd936pKsGeSPZaVUYW70O4NTPJuViQlnaCw7n8lKyLiTNJjZwNIGG1m/WeNe7p
	 n2UJYuMmexEhGb4h8YNJcyDAcYHB38gIH6clMyqWKL5NZDOeu96RQx/9GjTFVFILrYHCf
	 hjf+c86e9QBMVx01XwjcuBMkhbH2TzVOHncpUvpGEFigDnUdk6+QSfgo/mLqUhIpIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J8+CzmOcO0b20UpHH/k2DUttwbE4nbm5dSv3XjT5tdQ=;
	b=sNyj520PJ3nOYYE0WIegWEgrWsnF/742e6cfGw52wLXCyTGCTWRxaoeYGVd284C/Md1x
	 2pggIG+bveltsHusm0vkJMH3hXMK/YUc7rjjlmw8XLt6noPR/VsO4a1j6mCedDzTKbHHN
	 EDEAuaOefvFm9hLZOzliu/V+AzfQGsQcl6u8XEoc9N+6WjdGRdvk90iK6mRDS5tz9o1oB
	 OwOars4zCym1Y2ydrxveG5RpUasEfK6BdGajSwu5yn+0CCIcpk8RMJOgA6EDKJlBjDJaQ
	 CnXCylKMaibAEZTzq9Tdg/f1H1JFCsYUSoJGK78TqieGhA9Jo6frHXqKGB+/YQPJcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuOmNUcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40314606A31F;
	Sun,  6 Dec 2026 21:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuOmNUcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B06A1F0092B;
	Sun,  6 Dec 2026 21:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592651;
	bh=J8+CzmOcO0b20UpHH/k2DUttwbE4nbm5dSv3XjT5tdQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SuOmNUcFzQ9fM59PkaHYZ1GpV5hO2IcHy5Kaop38HJk9+XUBy9r1xHMJWAg+Ggtpw
	 uplCwS5zNRG8ngrKWCUHRxYwrcwZHtKZKXB4vWnakiBk5o+dCp467h3CdghRhlOvv/
	 G/kifa7LN8FWhQn0TIwnKV5ZFkWFWytHrOvimMBdqO9g3Qs9ijw0TTbVoLU/YVpA4+
	 F3OKlGAl5o8mWHzZiW4fHpgQ7P7D61VlbL5UqsQdC9Ce9eBFJayJ39hcboUx69a1qu
	 I2gwfbT5vHyt8iEucL7ec2IKa2sdz9wo7XdGCdjkL0P+JKFUsz+JezIZj7q+DqplXD
	 g2cxclR5GS7Kw==
Date: Sun, 6 Dec 2026 21:30:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, Kevin Tsai <ktsai@capellamicro.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Joshua Crofts
 <crofts@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iio: light: cm3232: unregister the device before
 powering it down
Message-ID: <20261206213044.05a52f54@jic23-hlaptop>
In-Reply-To: <20261205095909.47225-2-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
	<20261205095909.47225-2-vineet789thakran@gmail.com>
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

On Sat,  5 Dec 2026 09:59:07 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> cm3232_remove() shuts the sensor down before calling
> iio_device_unregister(), so the sysfs attributes stay live for a
> window after shutdown. A read of in_illuminance_input in that window
> reads the ALS register of a sensor that is shut down, and a write to
> in_illuminance_integration_time rewrites the command register from the
> cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
> turns the sensor back on after remove has shut it down.
> 
> Unregister the IIO device first. Once iio_device_unregister() returns,
> the sysfs attributes are removed and no IIO callback can run, so the
> sensor stays shut down.
> 
> Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
> Cc: stable@vger.kernel.org
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Hi Vineet

Please slow down with new versions.  For a first posting of any patch
leave it a week before moving on to v2. That gives time for multiple
reviewers to take a look and saves everyone time in the long run.

Enthusiasm can be a good thing, but at the traffic volumes for linux
kernel patches, it is better to reign it in a little!

Anyhow, see my feedback on v1 that says to do this differently.

Thanks,

Jonathan


> ---
>  drivers/iio/light/cm3232.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
> index 5f25452633f2..7e81b1c8ce9c 100644
> --- a/drivers/iio/light/cm3232.c
> +++ b/drivers/iio/light/cm3232.c
> @@ -358,10 +358,10 @@ static void cm3232_remove(struct i2c_client *client)
>  {
>  	struct iio_dev *indio_dev = i2c_get_clientdata(client);
>  
> +	iio_device_unregister(indio_dev);
> +
>  	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
>  		CM3232_CMD_ALS_DISABLE);
> -
> -	iio_device_unregister(indio_dev);
>  }
>  
>  static const struct i2c_device_id cm3232_id[] = {

