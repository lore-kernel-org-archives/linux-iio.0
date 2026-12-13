Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193223;
	b=uyNtwS+3n1P+JUoQIiPWP7to8YHZ6uMIOd98c566OjAl5t0I4w7tQtuISNZlSbECnQPi
	 F8GGRUReT8e4C6gyuriiOin5/dCCcQSau3/Nw4jFAmI5rUrWK0zmxxDQAN1/e0U0mg3rm
	 Z1j4s5timWzugQym3tGvxECI1ly4gO6/WVmX40GlnE+GlkJTaVNS1BelW27IiVUFHO7Lr
	 FZNZaA669rAl58Y0HyDT4X55ihh318s0pjOJmR3XbOmzyymkSjJN9PwSL9fqcEqGs5Bp7
	 8csY5W1XmZVKfwHmKnz6ZcVdICNW0Yf8RYk1q1dd7MKhdY/KUkEEEA18DLnfN3vgECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6uYKABE/OtlfyYVGXWmW4fxlQsCS5fFVBMEqR0Kt5y0=;
	b=EgN2BTGLuK9MrZfTnRPtY1QhAetzWBRCKwnJTuMNqcTBAVvJLFcAyaVm7iv85z6tjPMY
	 +fF0f6kGlrsngWIS5+vDVtcXeF7T3W5zh0Gw4eV42o88xMRf0pm5cNH7jQGhdhUcyD9BT
	 vGoTmMTSt8Y39mcLYbvX3cfUNFhCvUMQ0/0BZDAnGD5V3qbRL4Ctd55VKts54/bviId3q
	 W+kZ6Kz3jS+iCmBFY1KXD+iXIro3FpJygaNlJHdBl5WPU6EaZSA/lB7gExlmy8l4SEDcF
	 lIQMOnnyrHeIzQxj0SHdyH0JM4//vCr5+Gw7mx24+LmkgR6n3qi/dOSAujii2JIsiAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cN2OSf/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66462606A327;
	Sun, 13 Dec 2026 20:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN2OSf/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99F11F0180D;
	Sun, 13 Dec 2026 20:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193223;
	bh=6uYKABE/OtlfyYVGXWmW4fxlQsCS5fFVBMEqR0Kt5y0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cN2OSf/jtob7Ho4aLgppTns8NDyvJDtaC7+S2MkIMlh3OKYnyRui9uUCr0gSFKKKE
	 vRBaa2WvIspjBj0YalWv0UwN8RIM4aCglak0TGXlpIINIhjlU4nn1Ic0gXI9mvPzn2
	 u+xTcoKPr8XYIAwt3eQ8IXesqx7hVfrcz8SKYftXCdCy90UjY65TUaU9g7tJ/kE+CG
	 pYJIRGJ9czZz9dn5pVZSX1QYuZgchmlbfMi8nZv8SiEhQCb2J/AKd5ywkBDCtRiE0j
	 eoYSdqkUTEsKK8vCP91G2MiTJFsKakEQGjUmgYiLNLQ4M3TCCmyrcRdL0653ddaUGN
	 wkGpQpdBUCrYQ==
Date: Sun, 13 Dec 2026 20:20:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Stefan Popa <stefan.popa@analog.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Ciprian Hegbeli
 <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] iio: adc: max40080: disable the unused alert sources
Message-ID: <20261213202014.4bd9b614@jic23-hlaptop>
In-Reply-To: <20261210124656.451705-1-stefan.popa@analog.com>
References: <20261210124656.451705-1-stefan.popa@analog.com>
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

On Thu, 10 Dec 2026 14:46:56 +0200
Stefan Popa <stefan.popa@analog.com> wrote:

> The driver does not use the ALERT_ output, but it leaves the interrupt
> enable register at its power-on value, which enables every alert source.
> According to the datasheet these include the conversion ready flag of
> the single-measurement mode the driver uses, and ALERT_ stays asserted
> until the flag is cleared by a write to the status register, which the
> driver never does.
> 
> This matters in two cases:
> 
> - A chip with ALERT_ asserted acknowledges the SMBus Alert Response
>   Address (0x0c). If another device on the bus has that address,
>   transfers to that device can fail.
> 
> - If ALERT_ is wired to a shared SMBALERT# line or to an interrupt
>   input, the line stays asserted.
> 
> Write 0 to the interrupt enable register at init, which also covers
> resume.
> 
> Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
Sashiko had a nice catch on this one.  Not a bug as such, but less
than ideal so nice to add avoid it.  This is the only use of that
particular smbus call in the driver and the probe() doesn't currently
check the smbus adapters supports it.

Would be a pretty odd one that supports the other stuff used and not
this, but none the less good to add that check

Thanks,

Jonathan

> ---
>  drivers/iio/adc/max40080.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
> index c6946eb6ff5b..509dcc12c6a5 100644
> --- a/drivers/iio/adc/max40080.c
> +++ b/drivers/iio/adc/max40080.c
> @@ -41,6 +41,8 @@
>  #define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
>  #define  MAX40080_IV_VALID_MSK		BIT(31)
>  
> +#define MAX40080_REG_INT_EN		0x14
> +
>  /* CFG.mode field values. */
>  #define MAX40080_CFG_MODE_STDBY		0x00
>  #define MAX40080_CFG_MODE_SINGLE	0x02
> @@ -473,6 +475,16 @@ static int max40080_init(struct max40080_state *st)
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * The driver does not use the ALERT_ output. Mask every alert source
> +	 * (they are enabled at power-on): a chip with ALERT_ asserted answers
> +	 * the SMBus Alert Response Address (0x0c), which can be another
> +	 * device's address on the same bus.
> +	 */
> +	ret = i2c_smbus_write_byte_data(st->client, MAX40080_REG_INT_EN, 0);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Use single-measurement mode: the device stays idle and converts once
>  	 * per SMBus Quick Command (see max40080_trigger_measurement()), so each
> 
> base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112

