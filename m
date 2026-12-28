Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479480;
	b=gB4CzPLeS6LTnOzqDOlp8pmvxv7HbooAMUGF+AQ3s0wVvU9fjS+k72xzEs/QmuCK5tp7
	 O2F2LoN9U0/ehuuSjPUMA2rBt4JNSJnyuRIFczFtiUymRRlqbS6GbUSlBdG2J5Nn9DwWR
	 yvM93pzwcDl8k6AzoUSt0lYjzkwO1Uxx/LKhKK74FzHDnlOblbY2zTgXdxbD0/Lc3WF6a
	 GDm9yPO3ExNh+liljPPehurQMandr7OUl1zk5+XQPS2BbfgXYLi6onWwPWK7XLyXI2y2/
	 XkrxyaN9RKdUrPLrNK6KgX8Ru+Cz+ZKABgezHrWsmqQQp5jCgsoHQ+OvZwWEkK+r8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kMwR54lk94eRnV1RgTgAGwVWN53RmcSbU8P2wJJc+mw=;
	b=E1enHDyLKkeV6uBiNQXzvst2IfOjOahJgeqCv5SYcVAVSnCdzZ14GJrzpbz4u3bPzn0x
	 2x6pJAuIZ7Yh2lsp4A7H6bsWl+ZtMPBRfeYVVp8XuMz4q4VkxYTCvytNMQfnWUS9jpgdn
	 5ytnAHHf9LoCWPZoXvHGoEu5ZWXcae37aWb+mzjcJaFxDAufm8uztM7jg7tGVEBq0rlcU
	 J1QyohlV1t8AVDVXcQMkiqQTXJoMbKuiICocxK0xL+XO0O0NUQFejoWwlZ1RTVTu5Clnt
	 MhnLMYvitellJIfOOy7QsvPBU2E3JMcva9derxrl3g3+CeJugNnzUV71zL9KmqNKbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqZRG9hx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA413606A31F;
	Mon, 28 Dec 2026 17:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqZRG9hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9125A1F000D9;
	Mon, 28 Dec 2026 17:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479480;
	bh=kMwR54lk94eRnV1RgTgAGwVWN53RmcSbU8P2wJJc+mw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AqZRG9hxpIb/w+rLOXepgOBt1+FYczUNYi1uPTE9B/OC1syb7wQ0IMpZB08kVWfoj
	 dsojNYYWP0DcG+X1e5zH8ymWCfbpovbCO9u3zdZ/6Q8Jt237VpaxI+jKxsDTYuW2W0
	 iUNwiNutbKMM5tNFMA4x0634GoIiMfU17yBHGYX+zne5m2KbYe9fwpjwoIWX3vb7Jk
	 xCKG8nuGRcAwMm5YqRZGsTeq2f+BnIAJKrXIQKMO8or2Rg4V7kJkLYfdZEIrWlKikh
	 aluJg4jm0s953umiEumAAB2Uy+YBvQEKD0jmze3v8abBymTzXzXdMYlrGSaaE059NC
	 MiI1KqM91qKzA==
Date: Mon, 28 Dec 2026 17:37:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: accel: mma8452: fix unbalanced regulator disable
 in remove()
Message-ID: <20261228173755.757fe50b@jic23-hlaptop>
In-Reply-To: <20261224172538.1920205-1-congnt264@gmail.com>
References: <20261224172538.1920205-1-congnt264@gmail.com>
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

On Fri, 25 Dec 2026 00:25:38 +0700
Cong Nguyen <congnt264@gmail.com> wrote:

> mma8452_runtime_suspend() puts the device in standby and disables the
> regulators. mma8452_remove() calls mma8452_standby() and
> regulator_bulk_disable() unconditionally, which causes unbalanced
> regulator disables and I2C access to an unpowered device when the
> device is already runtime suspended.
> 
> Check pm_runtime_status_suspended() after pm_runtime_disable() and
> only put the device in standby and disable the regulators if it was
> still powered. With CONFIG_PM disabled, pm_runtime_status_suspended()
> returns false so teardown remains unconditional.
> 
> Fixes: 96c0cb2bbfe0 ("iio: mma8452: add support for runtime power management")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Please check sashiko's suggestion on the fixes tag:
https://sashiko.dev/#/patchset/20261224172538.1920205-1-congnt264%40gmail.com

Seems likely to be correct!

Otherwise, seems like a tidy solution.

Jonathan


> ---
>  drivers/iio/accel/mma8452.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/accel/mma8452.c b/drivers/iio/accel/mma8452.c
> index fe62a903f0e2..2653b97e9f00 100644
> --- a/drivers/iio/accel/mma8452.c
> +++ b/drivers/iio/accel/mma8452.c
> @@ -1717,16 +1717,18 @@ static void mma8452_remove(struct i2c_client *client)
>  	iio_device_unregister(indio_dev);
>  
>  	pm_runtime_disable(dev);
> -	pm_runtime_set_suspended(dev);
>  
>  	if (client->irq)
>  		free_irq(client->irq, indio_dev);
>  
>  	iio_triggered_buffer_cleanup(indio_dev);
>  	mma8452_trigger_cleanup(indio_dev);
> -	mma8452_standby(iio_priv(indio_dev));
>  
> -	regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
> +	if (!pm_runtime_status_suspended(dev)) {
> +		mma8452_standby(iio_priv(indio_dev));
> +		regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
> +		pm_runtime_set_suspended(dev);
> +	}
>  }
>  
>  #ifdef CONFIG_PM

