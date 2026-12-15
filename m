Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298622;
	b=CA3d2S5iq26zqxsQikiZ2kOtYsr9ZOLV4gO1U+JZjxXbjwRQwKHpCsQwmVdyaRQ79qDT
	 d9x9vBHPdfGOSJgGKFd03s+KvLYfQPLwMnYHMQdY77pfBtjFxxy91rNT75+Qs8bLoPM7t
	 vzNb7Y9ExkeueMxWjt7N1fgWBNNMOPbsoD118Gyy3+vRTcrHl+JKoz4Ry22eYvYUr6CPa
	 X5bBk+2V62AQgOVSOnJSYgVJ0DQYg19/PATxHKTa+yqXTsU5PSgJL4spjse4AOCZtTxc/
	 iS6Jk59rrAu6QKvR9pe4Ua3dIXnGQt8Td1m60+RorFLqVkSWV2nhlGqTLoKJqDu4PcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:Mime-Version:Content-Transfer-Encoding:
	 X-Mailer:References:In-Reply-To;
	bh=10t+9IqmWROxvfhbmb3AAWjdVl3hXhU5uQ4BCWjBpN0=;
	b=5XE7nSXkXbXi7WAAPgQYH7Aa0jh2kfi3Cz8BSXEzRi9rIX98KvyUEbkNrSNhLMzuz/FK
	 ISQlhkGmSVMpwk6cYN5IcKMcviqLh07jVDpkK3oKGE3zyZcCTgXmv52/U7Vrg6HI1STJF
	 6yjGT1qJ7/n5aeXsJRfaSyI5k5aJylrCe/OwV4XUtBofsjZJYi5rSxyyE9zssKPzG0k+H
	 SR4XLrugMPS9uI/n5YmBeOgzMGw8wrBrMSyLpfCbkHjCw36icUaMLaXK0epDAFSvjEI+Y
	 Q9M/DGmGkpeJKqDOursV82A14KpEC6b5dT5E5/nH8kAF+FdpkzjjZf12aGjHFGqzAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7SHYqWc;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1A0606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 01:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7SHYqWc
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f02470d653so66137e0c.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298621; x=1797903421; darn=vger.kernel.org;
        h=in-reply-to:references:content-transfer-encoding:mime-version:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10t+9IqmWROxvfhbmb3AAWjdVl3hXhU5uQ4BCWjBpN0=;
        b=a7SHYqWcwjrLQe7w+ftXxQ2r5Z+PvL6w0ozPJM7/pVaWpkBMQetHpRaNnEvmE0SyXb
         dywjSiqhkFWNVyEADauWslC8fxr+z99bO+1oa9tBxZBV6T3eHuyawCNJv0ILVp7XD7pX
         WOvOYX0FgxzWDBvN8mv2TwXYFpknoOzE0gyT4CslSdEG4stpphaCq8+Im8lE9noFcEoe
         506zF+qQC38RFxcyQyW7acb8U9Uu76Q78J+q55VVS9Q3GzZLSPScatIT/uTuubNen1+v
         RcZiut5Lh/GkoXZNTofbx+aKKQpTsTixfoONFO9ILbjKyGqXL24OV5GwhrmIPr3c5oIQ
         cKkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298621; x=1797903421;
        h=in-reply-to:references:content-transfer-encoding:mime-version:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10t+9IqmWROxvfhbmb3AAWjdVl3hXhU5uQ4BCWjBpN0=;
        b=ts0tMC4dK++ExJ8C0BTVzGcj4JGa3/wlHtku0zUC3HXmvdnw3HvhXsNek/nWwvSm83
         vx6FtW46kdICrhR8KurKNRRndp8SeNgpmBu0+pLFSxtAgff3VgGbo+iSSDY2p9XQPgKX
         XpNZJcdEj4I9PFThDKsbgisMJ0Joh+B1dMAei6rW5Q0irmbPosQWxvuyUU4Lf2bJatbV
         O9uLXF5bdwVj1SO9BfC5rxrrp2D5tm1ld2a+hFTloegFNlu2g6BkzJbB9k3WCO6Rgv9O
         n3ZNuVv28E12hkHaK9hCfgUH8E6GMADOqrZ4SCrhyJ4Mu58ngHxGKyS+wehSjvOfLZHv
         eBjw==
X-Gm-Message-State: AB4q+uHdo4B7X1dcJeqtebS9WC9Cs6IPsSZzdd8eZ4tZTFrIuklmaydC
	HRUrXFNaOtQE6M62B9khWuNw0B23XVayi8ieZ4qoWDzKObLNbmVY+mgs
X-Gm-Gg: AZFdTZfDUc7V6Kzf21PYuubDy8L36YlY7ruyTYOhSgBX19OSdV/274TK+ufHXZjTyN7
	sCoxFt1iqPZsyTLzIJpzhhkzJUs57HI5sBwu8eWSUfGlMH7Ebqba2EOoXeWizbl3p4dCU8r52cY
	akC+D9ciaAJ0kQEvZZruRzxAP8jEzu1pUnpZq7aD4v53D0R/uPvtE50fT7/6IZDKan8jW5jLUuo
	fYCwSz91pNejPyUnJHdmxl4wRn4QRigpogjPpkhsShhklkem8Q6bjBaljkTOds10Q6WLMXhqElm
	/MbWyW9lAu1fuOiyGZo9N/qYrjhhJ855/OzAm3J6huiZaIDekyrhidVeWQoPh0Wt7H8PfCQ985B
	lOws76Swmahpt39QXXhTy2bWxsjCODjtah0okafN2xx/d7pSKFrxkZFGmSaM2OnALGIWOCkaJDo
	WsstcMSL7A/ROQ8V2LZ2ndOnCshj9jvd+/Pty6FE22rjD++RcL+hRZNWx/kD2IdYwG17byXVlx4
	en1fDDssNzy1f7CbwZU7QctGl37JUAMDQghs98JeZf2mvSO/Bel7Ce+8y9pq9jlG/MTOyG2IZ02
	s5KRD9iJsoNHhI2v3WqLthc=
X-Received: by 2002:a05:6122:1352:b0:5f0:ef8:8a79 with SMTP id 71dfb90a1353d-5f17fffe343mr3789746e0c.0.1797298620932;
        Mon, 14 Dec 2026 17:37:00 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a17700c0sm184449e0c.1.2026.12.14.17.36.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:37:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 22:36:59 -0300
Message-Id: <DNKX6R6AF20F.1FCKDUIPMBPFD@gmail.com>
Cc: <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: fix data-ready trigger setup
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>

On Thu Dec 10, 2026 at 7:59 PM -03, David Lechner (TI) wrote:
> Fix the data-ready trigger for devicetrees that give only one of
> interrupts and drdy-gpios.

I think "or" instead of "and" should describe the problem better?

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
>
> Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")

I do agree with Jonathan, this commit message is a bit confusing at
first, but it is indeed a fix. Thanks!

> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

Just some style nitpicks below:

> ---
>  drivers/iio/adc/ti-ads1018.c | 36 ++++++++++++++++++++++++++----------
>  1 file changed, 26 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..3bc4af9ae83a1 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -577,28 +577,44 @@ static irqreturn_t ads1018_trigger_handler(int irq,=
 void *p)
>  static int ads1018_trigger_setup(struct iio_dev *indio_dev)
>  {
>  	struct ads1018 *ads1018 =3D iio_priv(indio_dev);
> +	unsigned long irq_flags =3D IRQF_NO_AUTOEN;
>  	struct spi_device *spi =3D ads1018->spi;
>  	struct device *dev =3D &spi->dev;
>  	const char *con_id =3D "drdy";
> -	int ret;
> +	int irq, ret;
> =20
>  	ads1018->drdy_gpiod =3D devm_gpiod_get_optional(dev, con_id, GPIOD_IN);
>  	if (IS_ERR(ads1018->drdy_gpiod))
>  		return dev_err_probe(dev, PTR_ERR(ads1018->drdy_gpiod),
>  				     "Failed to get %s GPIO.\n", con_id);
> =20
> +	if (!ads1018->drdy_gpiod) {
> +		if (spi->irq > 0)
> +			dev_warn(dev,
> +				 "Ignoring interrupt without %s-gpios, data-ready trigger disabled\n=
",
> +				 con_id);
> +		return 0;
> +	}
> +
>  	/* First try to get IRQ from SPI core, then from GPIO */
> -	if (spi->irq > 0)
> -		ads1018->drdy_irq =3D spi->irq;
> -	else if (ads1018->drdy_gpiod)
> -		ads1018->drdy_irq =3D gpiod_to_irq(ads1018->drdy_gpiod);
> -	if (ads1018->drdy_irq < 0)
> -		return dev_err_probe(dev, ads1018->drdy_irq,
> -				     "Failed to get IRQ from %s GPIO.\n", con_id);
> +	if (spi->irq > 0) {
> +		irq =3D spi->irq;
> +	} else {
> +		irq =3D gpiod_to_irq(ads1018->drdy_gpiod);
> +		irq_flags |=3D gpiod_is_active_low(ads1018->drdy_gpiod) ?
> +			     IRQF_TRIGGER_FALLING : IRQF_TRIGGER_RISING;
> +	}
> =20
>  	/* An IRQ line is only an optional requirement for the IIO trigger */
> -	if (ads1018->drdy_irq =3D=3D 0)
> +	if (irq =3D=3D 0 || irq =3D=3D -ENXIO) {
> +		dev_warn(dev, "No IRQ for %s GPIO, data-ready trigger disabled\n",
> +			 con_id);
>  		return 0;
> +	}
> +	if (irq < 0)
> +		return dev_err_probe(dev, irq, "Failed to get %s IRQ\n", con_id);

IMO moving this fail conditions under the else branch above makes more
sense.

> +
> +	ads1018->drdy_irq =3D irq;

I also don't think an intermediate 'irq' variable is necessary.

> =20
>  	ads1018->indio_trig =3D devm_iio_trigger_alloc(dev, "%s-dev%d-%s",
>  						     indio_dev->name,
> @@ -619,7 +635,7 @@ static int ads1018_trigger_setup(struct iio_dev *indi=
o_dev)
>  	 * to keep it disabled until we actually request data.
>  	 */
>  	return devm_request_irq(dev, ads1018->drdy_irq, ads1018_irq_handler,
> -				IRQF_NO_AUTOEN, ads1018->chip_info->name, ads1018);
> +				irq_flags, ads1018->chip_info->name, ads1018);
>  }
> =20
>  static int ads1018_spi_probe(struct spi_device *spi)
>
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261210-ti-ads1018-drdy-setup-03744d8dcf89
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>

--=20
Thanks,
 ~ Kurt
