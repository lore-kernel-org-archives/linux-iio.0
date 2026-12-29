Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549348;
	b=cQoA8moB3kA5gnxXroRsKm75zoyQQ95rM6RLMGt+3Ea/QWFsXYJfFb5XZHXpogE0vOtN
	 1CC6COlFSHaLFWwJOXVDb4amKkiRhwx8mds7qUm6+MUtBSccOG/Ils63stSf+LySJvFzA
	 EnTHBaJXGIbxu0xhhnzGsAaV4HyWi0tXi0/M5AZvo7abJ/jDnZIvY5B11Q12zWGJP54xz
	 jicEc2DOwuAUkhouyfn5DvOpX6qVxxfx4enA9iAmMe45dQWsCqTzwsj1ytUFjaoyXo62X
	 wedwI941xi9k2woSZuaQCQKIUaq1ZyelZSjGack10WpYMg1ggQN6l9AUM/5Uv0Q9b2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549348;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uuJ7mqTVPKgBvYR6aELcszR0reMUMa9em3Yq4l+iVOA=;
	b=F+AuGRtdtD07wlqBlsxQHs3NPlqW7XTOUAZXnH+5UGpchnuDc7C6U+lYFIVcSQrz9I07
	 6WOsVTr4ro/HsLSB/O1330PM9DlR3+RlxADsnUTkkEFDiv4nlVEnImCQmMEE1gfs1zdFx
	 TSgTWXqWh6VrqkuM1mvvVYSbDeIAiC98Q50nH15dNMtzUf1s9wRGJe3hhWrF+532pOIZA
	 UDMiVVYOZXU6p5QrXEwVu/ID/NnHuYvr1N22dZptjec6IaPK61WNZDfajzcbSM5sxN5Vr
	 yrZAa9guSTxrUPNZWKyRpxAaZlLqZXyQONcENXhv9Itf/HQnlVP5kvikBgkvOWgGUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPWsEGfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B069606A31F;
	Tue, 29 Dec 2026 13:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPWsEGfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7841F1F000DA;
	Tue, 29 Dec 2026 13:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549347;
	bh=uuJ7mqTVPKgBvYR6aELcszR0reMUMa9em3Yq4l+iVOA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IPWsEGfZqi9MzgjfQ3kCMjub9ToGRWhXbf/uLvKq8Y7uj9gZrTOTcvfixBq/VFHTv
	 tkdN/9Dr8aT9sIfnED0L1PC4sGdKlyPyS5T8JSKDM7dsfUfG+ohuXM15s0i5hYi5YW
	 s45XUl81+vLj8rnyEcvTwFvrt2FUNTScpTijcnuFCxvey6G/hPYgvZArAIF8rFLdFc
	 iyFxv40MgiQDif36MRcWv85gR5m5TVeTbuamPcKlgSXXPppippPCvkizqsjbaE5qYh
	 PnVstWtJDXQDOrrmY6r/23Bj55Xs9bxv1WCW/D1i0S2l9fo4hupaemEgnD/8f3qpdV
	 CeCqe4k0BScww==
Date: Tue, 29 Dec 2026 13:02:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iio: accel: mma8452: fix unbalanced regulator
 disable in remove()
Message-ID: <20261229130220.08ab4aa9@jic23-hlaptop>
In-Reply-To: <20261229064508.430672-1-congnt264@gmail.com>
References: <20261229064508.430672-1-congnt264@gmail.com>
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

On Tue, 29 Dec 2026 13:45:08 +0700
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
> Fixes: f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio regulator operation support")
Your spell checker fixed a typo that commit message which would have
broken tooling.  Sashiko and my commit hooks that check fixes tags both
noticed this.
Anyhow, fixed that and applied to the fixes-togreg branch of iio.git.
Note I'll be rebasing on rc1 once that is available.

Thanks,

Jonathan

> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
> Changes in v2:
> - Update Fixes tag to f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio
>   regulator operation support") (Sashiko / Jonathan Cameron).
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

