Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295141;
	b=YCMm/mdJ3RdxDqeywvKll/gJO9OwyospvCIxFaLt/hKE7N5m8i0lO1wNzUHB5cXK8Ed/
	 UhufrLI6ag80fKUoK9H41Ly5chyL4xIcdKA3H5Bi8VpuojwHC+qK4FmEvHwU9v9gXIbrV
	 5BepOBtKmzf8TUg0niSwx3DVkQnenrpMRvQoafe4M0WG9T4JY94YbXOJshbCBhqFj47i0
	 qQhmB3HUnhI7F0K4pU0B+JCVuUDJaFy0ygv5OEopHfOSTT2EBKelp1XFXfUD4gEOKPT6p
	 yP/dsy1i0qTToj9exMuYPSU7y6tLQwgAR9PYx9pZhO0qLpYvoegnH6IYBZAoyIr29PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=9uMC5xBpd4Lj0LX8qesHr9hTAnJVLS4TXggF6CdajzY=;
	b=AbEgoK1U4Ved+9jv3YsvkXr5HkWeDmRTVdsFfkUcn0sqb/qehebDwmsJK6g5oZ11L192
	 CE2zQFdrSSS4uWovl+0mjTC8yQ6o0nIQ4fTOEgV363Y+XODFSWOubnwkfVlWJR5Uy5Cq9
	 3LJYgXFUuoOin7twhdqtyS1rV0QpS8lMeoYdSKlwp84fr6cYtjv9BsUlG7vBuzKdg7FtX
	 4k4ruqQIxwjdEBzRlCgLrGTYLMxexKQfrTttykImlPFSqBGQ3d6BknCnIqyMS9pdb5ejL
	 KPc2MA2SyWEQkvHFuG2LhWlx6gHqpQcwcpGGYDVp1BUkC/4Nm1P/TE21Cc6po0lU/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOMMU6bC;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD80606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 00:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOMMU6bC
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7a47e4595so2457307b3.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295140; x=1797899940; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9uMC5xBpd4Lj0LX8qesHr9hTAnJVLS4TXggF6CdajzY=;
        b=sOMMU6bC5f4cXjPf/Glfjw/fDbgFj3tEecrzFRtKg0zT4psCMimIy9JSFnYh1Xn77W
         Acne9rO32hghA5D/31VySLOrM+6V3WZfm2MTlQi9fjzFBOnQfEaYoHBzcKMyfEUgZdKf
         MwULj/CBzIgevV2uVQ/pmpGL8ZS7Za8WacGoQ3gP6uRmY46vPJ2C8HGY61ZFoZHMX0pa
         TXx49HldeWO0xX3V81qrsdKjoFnmnlSZhrtGOIN5g/x5PGg5hlbAPPr+6g/+wgxWdBHk
         ZG5RJ8MjOqyH+p+Bwv4sf9EgFD5c4bHdE0Hu5mteYoVmk/5Pmc8w/uTrxC1ZeQiDN/LZ
         ETrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295140; x=1797899940;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9uMC5xBpd4Lj0LX8qesHr9hTAnJVLS4TXggF6CdajzY=;
        b=PIKIF61aK55flNFtpM36LeqvkCyUKNvHZFc2dDr9Wo279GRTKb8bpPgeUw+Ims7X/K
         OA7lv0S59q9YZTp9dcq3W01+klBn6yQ4fJC6rO7Fo7y/HHjSn7jQry9YFguFBHCsup6G
         7lJYmX0ZwjKkD1reWYYches5H19rdAUiTkBc7lofsXI76QJAhiIpocKGIgUN1EzlUejM
         NKmizwKLlXKoHomXZ41tf3RG121lbYCzGLkHEr9PUD+XpCQOiLsE5J03q0Py94eH1Z4z
         R7kXoA4MNjBly/ubVg8e4XEHdxcxYnMfDCNLKwwY03XW3RJArkQMCUt+7lLcYlS/muAz
         orRg==
X-Gm-Message-State: AB4q+uHqqFh7aZBzTmIJFn1EN+OZev6iFUyZf7OJWu9/nuuFGTS/EKMi
	3BVtSKf7So9DEUod+xnsTk34IPMA6OT2M9DC9U210LnCzlmL1sQtwlu/
X-Gm-Gg: AZFdTZcLFMmq8S7YIaAbCoTbjaemSGHxVvub/Gg0vNEO3IO2G2Aoy5Vd6SiLlPpj2Xe
	D186OUx9zMSki/5aKnyFLuSiTAyR9/bLTAYngk3xQXI+UrjyL1rKen8N4bJnAWBeYk5RRVOFtJD
	dTWnEYxxT4YrsF0q70YwubFc+NjvzADPxT9SoiHKlJJ+noWRGXq4Ruxvstv9R5awR7M8TuiO5oI
	IAaDjbBUbj0uHXDqZK1CkvFZCYMpynM7QSOTHCmwFZIvY7nK6g3vjq4HYH9COSMrsBLL4LxhpzR
	Z+rY90wC8/BIKCOJZ6BIk0lZ+XL/9m2+WgsPTTsxLoBHW9WybYZOVzX5L0bmaG4dbmVdtqWlvpS
	KykAvvnRScceuYpCZeS4eMaJ+jIVXx+2GKk349aw3YoR9Pb6293qudvH9y1V0K731hA84K9/igV
	WBc6B5iA5umZuAEiCSSZwBP+5bp9PDX1nkVjRjMb24ptfgQMNq9ePA+JO3ftle4afq4dtBDMAuh
	ZPudgfb9N17PTFxb6YRT9pjX31zaErNalGeY+rI5xORo2KA1Zxjg8YKL/F/3+xlqd/7HJBbJ+7m
	SEQUyv3SYlcwfjfvtVYqLdY=
X-Received: by 2002:a05:690c:6507:b0:8b7:3eab:cc95 with SMTP id 00721157ae682-8b7a54a89e5mr3778087b3.3.1797295139753;
        Mon, 14 Dec 2026 16:38:59 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm1344007b3.14.2026.12.14.16.38.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:38:59 -0800 (PST)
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
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 21:38:57 -0300
Message-Id: <DNKVYBODNDST.12BL3VOTLM161@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>
Cc: <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>
Subject: Re: [PATCH v2 1/2] iio: adc: ti-ads1018: add a lock for chan_data
From: "Kurt Borja" <kuurtb@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com> <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
In-Reply-To: <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>

On Mon Dec 14, 2026 at 2:18 PM -03, David Lechner (TI) wrote:
> Add a mutex to protect chan_data instead of relying on the lock taken
> by iio_device_claim_direct().
>
> This is in preparation for reading scale and sampling_frequency without
> claiming direct mode.
>
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> ---
>  drivers/iio/adc/ti-ads1018.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..9b6ece25270bd 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -13,6 +13,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/math.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/spi/spi.h>
>  #include <linux/types.h>
>  #include <linux/units.h>
> @@ -89,6 +90,8 @@ struct ads1018 {
>  	struct gpio_desc *drdy_gpiod;
>  	int drdy_irq;
> =20
> +	/* Protects chan_data */
> +	struct mutex lock;
>  	struct ads1018_chan_data chan_data[ADS1018_CHANNELS_MAX];
>  	const struct ads1018_chip_info *chip_info;
> =20
> @@ -249,7 +252,6 @@ static int ads1018_single_shot(struct ads1018 *ads101=
8,
>  {
>  	u8 max_drate_mode =3D ads1018->chip_info->num_data_rate_mode_to_hz - 1;
>  	u32 drate =3D ads1018->chip_info->data_rate_mode_to_hz[max_drate_mode];
> -	u8 pga_mode =3D ads1018->chan_data[chan->scan_index].pga_mode;

This will conflict with the sampling frequency patch [1]. Wouldn't it be
better to have a single series for all of these improvements?

>  	struct spi_transfer xfer[2] =3D {
>  		{
>  			.tx_buf =3D ads1018->tx_buf,
> @@ -265,9 +267,14 @@ static int ads1018_single_shot(struct ads1018 *ads10=
18,
>  			.len =3D sizeof(ads1018->rx_buf[0]),
>  		},
>  	};
> +	u8 pga_mode;
>  	u16 cfg;
>  	int ret;
> =20
> +	mutex_lock(&ads1018->lock);
> +	pga_mode =3D ads1018->chan_data[chan->scan_index].pga_mode;
> +	mutex_unlock(&ads1018->lock);

The change introduced in [1] will also need mutex protection.

> +
>  	cfg =3D ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
> @@ -313,7 +320,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_de=
v,
>  	case IIO_CHAN_INFO_SCALE:
>  		switch (chan->type) {
>  		case IIO_VOLTAGE:
> +			mutex_lock(&ads1018->lock);
>  			pga_mode =3D ads1018->chan_data[addr].pga_mode;
> +			mutex_unlock(&ads1018->lock);
>  			*val =3D chip_info->pga_mode_to_gain[pga_mode][0];
>  			*val2 =3D chip_info->pga_mode_to_gain[pga_mode][1];
>  			return IIO_VAL_INT_PLUS_NANO;
> @@ -328,7 +337,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_de=
v,
>  		}
> =20
>  	case IIO_CHAN_INFO_SAMP_FREQ:
> +		mutex_lock(&ads1018->lock);
>  		drate_mode =3D ads1018->chan_data[addr].data_rate_mode;
> +		mutex_unlock(&ads1018->lock);
>  		*val =3D chip_info->data_rate_mode_to_hz[drate_mode];
>  		return IIO_VAL_INT;
> =20
> @@ -394,7 +405,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_d=
ev,
>  		if (i =3D=3D ADS1018_NUM_PGA_MODES)
>  			return -EINVAL;
> =20
> +		mutex_lock(&ads1018->lock);
>  		ads1018->chan_data[chan->scan_index].pga_mode =3D i;
> +		mutex_unlock(&ads1018->lock);
>  		return 0;
> =20
>  	case IIO_CHAN_INFO_SAMP_FREQ:
> @@ -405,7 +418,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_d=
ev,
>  		if (i =3D=3D info->num_data_rate_mode_to_hz)
>  			return -EINVAL;
> =20
> +		mutex_lock(&ads1018->lock);
>  		ads1018->chan_data[chan->scan_index].data_rate_mode =3D i;
> +		mutex_unlock(&ads1018->lock);
>  		return 0;
> =20
>  	default:
> @@ -491,8 +506,10 @@ static int ads1018_buffer_preenable(struct iio_dev *=
indio_dev)
> =20
>  	addr =3D find_first_bit(indio_dev->active_scan_mask,
>  			      iio_get_masklength(indio_dev));
> +	mutex_lock(&ads1018->lock);
>  	pga =3D ads1018->chan_data[addr].pga_mode;
>  	drate =3D ads1018->chan_data[addr].data_rate_mode;
> +	mutex_unlock(&ads1018->lock);
> =20
>  	cfg =3D ADS1018_CFG_VALID;
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MUX_MASK, addr);
> @@ -642,6 +659,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
>  	ads1018->spi =3D spi;
>  	ads1018->chip_info =3D info;
> =20
> +	ret =3D devm_mutex_init(dev, &ads1018->lock);
> +	if (ret)
> +		return ret;

I think chan_data initialization below should also be protected.

> +
>  	indio_dev->modes =3D INDIO_DIRECT_MODE;
>  	indio_dev->name =3D info->name;
>  	indio_dev->info =3D &ads1018_iio_info;

[1] https://lore.kernel.org/linux-iio/20261209-ti-ads1018-single-shot-samp-=
freq-v1-1-807334b481d8@baylibre.com/

--=20
Thanks,
 ~ Kurt
