Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134026;
	b=IRf5mdX6EIodVp27KlsP0vyUDEWAHt0BxQvyVglLJv7gDXB4EkPuqyIF42BzAwc7sEmn
	 Tux09X0QfapzpOzo8AbaG268qNF1dz6jE5G6j79oCboYP7kJ2PEjoEVH0ZnaScKW6s2iT
	 k75ngJN3u2JfKfLphALqU/y7A2Ir7fgDFiGB6YiwvmIDEWYfUZWhetBnW+NcG7njD4DWT
	 s797cJGiC3gujseLcfNuAERGY/EudgcXSA8FGDQ0s5mwItUBJg7ITXxfJsayyWQT0NJ/2
	 kIcgJsiaHyN0S/YtSknJkhGz30s19mAP0JnTb6GEDiKsSTyIJ9p3ZWukzcqu+6jzFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4it/Hag+vG/3HtfPkX6QoslGMjoLSdhXzcQOc4p6w58=;
	b=BAZX1M2nzct04BZTjxSKVQimtcv9b0SIrWv1og2sZESDUVWjjQRoxn7idRgkModZB7Jt
	 s8lysa17tKXQOWFhRD1abTSMoUgz2XEDOGBzUTXzOXkxNT1EqC7/TIKE9H//DawKiyRvt
	 BVs7YU3zlthMOTROcdPXk29YwrbRFhBuQsPwvU1QG0s0iZBT+h/aIpOcf4a6WkVs583hO
	 QuuRNRZS8yPKqqIj6d0V9Jj0rLBz2Y4FN5X1QWPLgty6b0g3Ci5TAtK0HEsWCtSU6zIOq
	 af7xwSCIraCS/lDCuGfFSZWcPBY7ngw2NbYjVwvRTkysjIRnEYW3LvfqvuymZmoL2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLS3ZJfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C98606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLS3ZJfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157771F01562;
	Sun, 13 Dec 2026 03:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797134026;
	bh=4it/Hag+vG/3HtfPkX6QoslGMjoLSdhXzcQOc4p6w58=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FLS3ZJfvw55kirJ67ue6I+g76V/Bi1jWDQA3/PSMtdoY2m7Pq/U+JrMZxexOITxQZ
	 q/Ce+f+Yt4jOjQrrCRmOk3tlpMFlU69g7w3siagZ9ZQx/qDqKhSQ3utYdG999nTMS1
	 0JKNYbT4bcwaSDRrXAJfzlgvOVPRdT9UgyQmi1PzpKjKVfhOHbKxAqVM/wro5a62PT
	 l1fG2/CTU1f0WivEjy1bsSbwNDf4TO2ax1HsLk3O3OR829J53Tw0jsTJ2ZvTckx3Cz
	 TKDn0GdDra/FwMYLeWjyTyFJfEvN+3M7FbHWsoGmQzY1wXAv2CSbOxTkgHzQLW2Yvr
	 cjsIv2JdBE46Q==
Date: Sun, 13 Dec 2026 03:53:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, Patrick Edwards
 <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: fix data-ready trigger setup
Message-ID: <20261213035343.19a7f3a4@jic23-hlaptop>
In-Reply-To: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>
References: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>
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

On Thu, 10 Dec 2026 16:59:18 -0600
"David Lechner (TI)" <dlechner@baylibre.com> wrote:

> Fix the data-ready trigger for devicetrees that give only one of
> interrupts and drdy-gpios.
> 
> The interrupt handler reads drdy-gpios to tell a real data-ready signal
> from edges caused by SPI data on the shared DOUT/DRDY line. With only
> interrupts, gpiod_get_value() returns 0, so the handler ignored every
> interrupt and the trigger was registered but never fired. Only set up
> the trigger when drdy-gpios is present.
> 
> With only drdy-gpios, the IRQ comes from gpiod_to_irq() and nothing set
> its trigger type. Request it on the edge where drdy-gpios becomes active
> (falling edge for the usual active-low DOUT/DRDY). And if the GPIO has
> no IRQ, skip the trigger instead of failing probe, since direct reads
> still work.

I'm lost. What is aim of this?  Prevent corner case that fails but
appears to work, or enable a case that was accidentally broken?

First sentence should tell us what 'fix' means here.

> 
> Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

https://sashiko.dev/#/patchset/20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73%40baylibre.com
wasn't happy but I disagree with necessity to care about the corner
cases it refers to.

> ---
>  drivers/iio/adc/ti-ads1018.c | 36 ++++++++++++++++++++++++++----------
>  1 file changed, 26 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..3bc4af9ae83a1 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -577,28 +577,44 @@ static irqreturn_t ads1018_trigger_handler(int irq, void *p)
>  static int ads1018_trigger_setup(struct iio_dev *indio_dev)
>  {
>  	struct ads1018 *ads1018 = iio_priv(indio_dev);
> +	unsigned long irq_flags = IRQF_NO_AUTOEN;
>  	struct spi_device *spi = ads1018->spi;
>  	struct device *dev = &spi->dev;
>  	const char *con_id = "drdy";
> -	int ret;
> +	int irq, ret;
>  
>  	ads1018->drdy_gpiod = devm_gpiod_get_optional(dev, con_id, GPIOD_IN);
>  	if (IS_ERR(ads1018->drdy_gpiod))
>  		return dev_err_probe(dev, PTR_ERR(ads1018->drdy_gpiod),
>  				     "Failed to get %s GPIO.\n", con_id);
>  
> +	if (!ads1018->drdy_gpiod) {
> +		if (spi->irq > 0)
> +			dev_warn(dev,
> +				 "Ignoring interrupt without %s-gpios, data-ready trigger disabled\n",
> +				 con_id);
> +		return 0;
> +	}
> +
>  	/* First try to get IRQ from SPI core, then from GPIO */
> -	if (spi->irq > 0)
> -		ads1018->drdy_irq = spi->irq;
> -	else if (ads1018->drdy_gpiod)
> -		ads1018->drdy_irq = gpiod_to_irq(ads1018->drdy_gpiod);
> -	if (ads1018->drdy_irq < 0)
> -		return dev_err_probe(dev, ads1018->drdy_irq,
> -				     "Failed to get IRQ from %s GPIO.\n", con_id);
> +	if (spi->irq > 0) {
> +		irq = spi->irq;
> +	} else {
> +		irq = gpiod_to_irq(ads1018->drdy_gpiod);
> +		irq_flags |= gpiod_is_active_low(ads1018->drdy_gpiod) ?
> +			     IRQF_TRIGGER_FALLING : IRQF_TRIGGER_RISING;
> +	}
>  
>  	/* An IRQ line is only an optional requirement for the IIO trigger */
> -	if (ads1018->drdy_irq == 0)
> +	if (irq == 0 || irq == -ENXIO) {
> +		dev_warn(dev, "No IRQ for %s GPIO, data-ready trigger disabled\n",
> +			 con_id);
>  		return 0;
> +	}
> +	if (irq < 0)
> +		return dev_err_probe(dev, irq, "Failed to get %s IRQ\n", con_id);
> +
> +	ads1018->drdy_irq = irq;
>  
>  	ads1018->indio_trig = devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
>  						     indio_dev->name,
> @@ -619,7 +635,7 @@ static int ads1018_trigger_setup(struct iio_dev *indio_dev)
>  	 * to keep it disabled until we actually request data.
>  	 */
>  	return devm_request_irq(dev, ads1018->drdy_irq, ads1018_irq_handler,
> -				IRQF_NO_AUTOEN, ads1018->chip_info->name, ads1018);
> +				irq_flags, ads1018->chip_info->name, ads1018);
>  }
>  
>  static int ads1018_spi_probe(struct spi_device *spi)
> 
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
> change-id: 20261210-ti-ads1018-drdy-setup-03744d8dcf89
> 
> Best regards,
> --  
> David Lechner (TI) <dlechner@baylibre.com>
> 

