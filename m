Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592468;
	b=SkfbH9G+PaoTfCOArzl6lxytZOzouYPQGZ8wtJROvoN66mB0JF+xeyTod1lJwbu7NHiF
	 uuy5AhSoeNSG+jn9LXLC+Xvdu81gwfF8IsTcxR6PzRKLqMjNkvC/7FV57VtnN/3oftI78
	 v1lRWxasgsSTldw/daxkk2GraNLQ0ATN7pPtMEv4pPXv3z6WoLDj+zkUbh9/ykcXlSokY
	 eU1DAeOlFWJUzGtCBbTEYqT/LRc8RBjHH4glSU9+OAPpfLoNi3LixESwNeUK0TwRJVETn
	 rjIn/pvBhA+iUzhE/N0Wvsa9640jY8KCBMGM74DJPonSA00DrEpgYUHXPURKx7k6g2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592468;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3X1AEkp2S30QmZzlwD5sqmmYyr6ON+n52XC1gjcQR0g=;
	b=p9JFj7PjSXFw/geZqU8ui+xMk1y5VuVmqhNjixH5EuU8c5Ptqwl0ENjeQyrHPRWwXXTQ
	 owCvqcI4Ahw8R78zIw5YKE1k4nT/f/YbQWGfSCFFeLk4Pe1CNCV9F4YRdCELnVmcCxf8K
	 gSZmN8B4Z+In1ygELqChRTOZfNiw+grpvAtzVKJ2cLmFGrOW6OgEsDumKPnNQM+iVKz1i
	 hF0Ew5Si8TaKB3lPVg69rNvGMn1kRtJL+2zQDoC+j1KN8pVVU9eUrgagI64mimMk2/lqp
	 jkAMMmpOW6il8DyvuKCRGWUAWK2t6GR0qxKJUMCGjyrw/DxdFH1y3CWVYy3JTtpM8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YztzWAHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CCB606A31F;
	Sun,  6 Dec 2026 21:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YztzWAHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE501F00A07;
	Sun,  6 Dec 2026 21:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592467;
	bh=3X1AEkp2S30QmZzlwD5sqmmYyr6ON+n52XC1gjcQR0g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YztzWAHgDck70hrHrPH8R93Eh0Jt2iaOqOSH6PugAWdz4HVtWl9MHVcFNRTpD83dF
	 EsCb7B944x3VEVjb/q00z1nqI5uGgUdM9DQxbaTYRo/+e5LAZwHfjCWgnaIPfacuGS
	 jAUxjV7E2La10Lz6zxw6uX0ug7NY2ryLG4yRqwWPCDldX50Wc5j0Fn2lqJI2qDO1s9
	 0N8mHDzM5T5c/bnEzF+0Zn23XOqJyK6zeAVDNa7VkwM8VcaftcKrC6pM59bg4FR6x4
	 omdgnBcLv2XoYFkxYtnLfwelX6HYRl2Ydm7YV/sPtXlADyaXYmRpmY5vmfZe4+Ymjp
	 VfbTqSk+ghidw==
Date: Sun, 6 Dec 2026 21:27:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, Kevin Tsai <ktsai@capellamicro.com>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: light: cm3232: unregister the device before
 powering it down
Message-ID: <20261206212742.5a688294@jic23-hlaptop>
In-Reply-To: <20261203165254.135545-2-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
	<20261203165254.135545-2-vineet789thakran@gmail.com>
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

On Thu,  3 Dec 2026 16:52:52 +0000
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
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

I prefer that we just use devm for this.  You will just need one driver
local callback passed to devm_add_action_or_reset()
and to move to devm_iio_device_register()

This also resolves what looks to be a second bug related to this one
where we leave the power on if iio_device_register()
returns an error and probe fails.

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

