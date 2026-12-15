Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294233;
	b=rr2+6RaqgpiWchiXRhEKCvbNtxdQI9L8+eqCgXamdShjGzFvW1vUXEHN05E/Fknz/gQr
	 zLDRAMlqjzbxoHAfG2Z75AnTo0SvJWVHGBXgUtihPyTd1KHKlhhS0EVvwzcdLztno6rnW
	 ga49GVfue+8/RFXpIZHzAoDd5ohxhOOVRCE1Ww9OiYYJfA7Na08JT5olwuWyUYv5dWypF
	 KFt76lJ55RhzwnD6qI4r9we3hhhoPcgvMA4M8dt+vL7GkHF2M3oczf3PEAKrxFfNLE7Xj
	 TM/Uc9Wzg2q1HzevIteERqSC196X8/M4fmr+CVScYKQxYyPLmcNw7BxOAnQ2I6I0uoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=c5B5tpGMvmVWyhtd9BzqCq1+d+1er8A/oF1CU2VOJX8=;
	b=BCEtSQ95auQmyFfhxDS2jk8yeOxrL7qzkS+R3iW5SnPHIqPt80eEcUvgrOUrfifgTPJI
	 tk3k+1tuuLSSHDh08KAGFiuIupPcFnIJCnaeq3HXxNjF8PXVa6milwFc2EDkQl2wEd3BF
	 +TGg9EquGzcr8DiAoq0k/GG1ltEcMT+RQs9Cy74ItXBxJfEfp7woQU9KQrlAkKyvZ5JBC
	 oQGwzeMev/bBMT/4l+XrJes6IHPVt5PJu0W9DTby8caMA489f69CM/cdZDAXgH9ckYoB8
	 NNEdeg6awd1LrQ3zGFVapryF+qYlpjsT+Do9778/rbSzC9peDw7jk0CCEVZZOkBKffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWPIcqL;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23640606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23640606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWPIcqL
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d86f5328so1601267b3.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294232; x=1797899032; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c5B5tpGMvmVWyhtd9BzqCq1+d+1er8A/oF1CU2VOJX8=;
        b=IbWPIcqLkVwmP005t8TxidbDxMLMmMKGlDcMyMIsttyj+BNNJSpcncu0bE/6kZ91Hz
         BFAM58KFNqWrZ8jHJgrDDn/0ZycxEDHJiB2b64e/elRnG5AMygsckbyRRML7MpXZj/Th
         38Z10RbZTC1BfPzHvVGNzvMHHZAWJrOvIkmU7xKpVvLhGfs1Pqx+bvQHlOXazscI8Z9a
         V6HDNdfT8uzso5Yioja7Wch32c0FmOcjX76uZJYIrarvBKcTa3P5VcjkkLuNAzeAmg1r
         XiiOAAQOwmD9tpeqtdQLY4Btf1/kbPLtBXSdBxdOUGkZzgh8hUm3is7Ccnm4XsrjoCE1
         YMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294232; x=1797899032;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5B5tpGMvmVWyhtd9BzqCq1+d+1er8A/oF1CU2VOJX8=;
        b=FP6ufmyF696ZVfYXZ/8UaylpHqfseMYZ39WNkkSxKGgdMEizkW1Q83JI/nKv6Tr5YM
         BWh9bWY5h6SezkTVMpUhBNxGyb0+gdlUzE1Rnqml22ykVN5n/2e11/1fTUj0glkkyTwn
         QQ/Y+VqXMYgkSKIwBRhACaWvOt5WLZ5tvQXJ2mw/dwzHeZbd/dngkLr9Ehu14YXlRiQ+
         x5mkJVE0WraY1r7dLyrybXKgmKUZB5fFr/SxhAieIhduAXTEkX9x84Ap3LCZ+O2l5JCx
         hvdBB0ewXjuPdDcrl7ZT1BkF3hHFE206Dwo4K7fYPESSljrTe9RCqX0RRZdxmt2Qrxkc
         1qbg==
X-Gm-Message-State: AB4q+uElhQBHYQkuAyCpOS9JvbsvIf/K0tM+4Ln324DjEItYXv6k6BZt
	MbJvmaIvPgPkUd8+8Zko9wBJGZGD+ZaHBJlAMcPZaku4tk+9VZgVAf0H
X-Gm-Gg: AZFdTZcgn/ftVGg2Vj0m10zmf3rAmXdFzQMNKoxo/+zAvrY14xWm+CS7C9MZ5kCf6we
	EFKin4kYY5d0yZwyJ1N1Nrf+z3dBeOaEvwt7R9v5OjQ09Yycroa8ida6wAWJdqbMcYRuPChCYLO
	mZoryr/056hCS/lajxxE3ZyVsyrbjiGdNzJCxU4GueM31bwYs0/MWFBmoqB4/qVaXBGq4bHJclF
	VbDkwrjMQqHEjmCEybS698YP/gQyhDMBnwP2MlsXyBAMwSIFbkafQ+b/Mcsw0YZy0hyxpx4Jtif
	aHiN3fu0OO3zA1HRllEydtgsOWTA06b/nofng1KtXiVLJI9XW0Ydb3eTlAl6oDBf6G9DvWTyKIN
	Ex7uzcZ7cM0DnqO/Xme354eOF8YbXqUTG2kUwxTUauMA1d8ScPaXuUAPfHqkMA+64WSWdO54EU5
	N3wRsxTzQsW9n6UbbFoBCuKpW+PuUd0tZBLSBIrADnYbcnXE4wV+M9SyhOK/2nRFqbhawvMsAfi
	0DKoMuXbRw96qdFfpLqcwelBS4AeTyZLYC4FhYyqAqkAvLul2wNIcXUc29ew5+Ij3wM7LdzwRvq
	3od3zq9K2Ps7GvqW3AFudYQ=
X-Received: by 2002:a05:690e:4512:20b0:67d:b197:82eb with SMTP id 956f58d0204a3-68093d1f88amr165827d50.70.1797294231910;
        Mon, 14 Dec 2026 16:23:51 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953c6233sm113707d50.22.2026.12.14.16.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:23:51 -0800 (PST)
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
Date: Mon, 14 Dec 2026 21:23:49 -0300
Message-Id: <DNKVMQS72YY1.DF5WYMG2OBXD@gmail.com>
Cc: <linux-iio@vger.kernel.org>
Subject: Re: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
In-Reply-To: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>

Hi David,

On Wed Dec 9, 2026 at 6:23 PM -03, David Lechner (TI) wrote:
> Use the data rate of the channel for single-shot conversions.
>
> Previously, direct reads of in_*_raw always converted at the fastest data
> rate of the chip and ignored the per-channel sampling_frequency attribute=
,
> which only took effect for buffered reads.
>
> On these delta-sigma ADCs the data rate sets how much the modulator outpu=
t
> is averaged, so ignoring it makes direct reads noisier than requested. On
> an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
> sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
> noise. With this change, they have 3.9 uVrms, the same as a buffered
> capture at 128 SPS.

Thanks! This makes a lot of sense.

>
> The conversion delay was the delay of the first SPI transfer, in
> microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
> does not fit in the u16 value field of struct spi_delay and would wrap to
> a much shorter delay. This could be made to work by chaining several
> delays, but that would make the code more complex. Instead, split the
> operation into a config write and a data read with fsleep() in between.
>
> On ADS1118, direct reads at the default 128 SPS now take about 9 ms
> instead of about 1.3 ms. Setting sampling_frequency to the maximum
> restores the old speed.
>
> Fixes: bf0bba486b5b ("iio: adc: Add ti-ads1018 driver")
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

> ---
>  drivers/iio/adc/ti-ads1018.c | 32 +++++++++++++-------------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..be99565a82847 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -8,6 +8,7 @@
>  #include <linux/array_size.h>
>  #include <linux/bitfield.h>
>  #include <linux/bitmap.h>
> +#include <linux/delay.h>
>  #include <linux/dev_printk.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/interrupt.h>
> @@ -247,24 +248,9 @@ static int ads1018_spi_read_exclusive(struct ads1018=
 *ads1018, __be16 *cnv,
>  static int ads1018_single_shot(struct ads1018 *ads1018,
>  			       struct iio_chan_spec const *chan, u16 *cnv)
>  {
> -	u8 max_drate_mode =3D ads1018->chip_info->num_data_rate_mode_to_hz - 1;
> -	u32 drate =3D ads1018->chip_info->data_rate_mode_to_hz[max_drate_mode];
> +	u8 drate_mode =3D ads1018->chan_data[chan->scan_index].data_rate_mode;
> +	u32 drate =3D ads1018->chip_info->data_rate_mode_to_hz[drate_mode];
>  	u8 pga_mode =3D ads1018->chan_data[chan->scan_index].pga_mode;
> -	struct spi_transfer xfer[2] =3D {
> -		{
> -			.tx_buf =3D ads1018->tx_buf,
> -			.len =3D sizeof(ads1018->tx_buf[0]),
> -			.delay =3D {
> -				.value =3D ads1018_calc_delay(drate),
> -				.unit =3D SPI_DELAY_UNIT_USECS,
> -			},
> -			.cs_change =3D 1, /* 16-bit mode requires CS de-assert */
> -		},
> -		{
> -			.rx_buf =3D ads1018->rx_buf,
> -			.len =3D sizeof(ads1018->rx_buf[0]),
> -		},
> -	};
>  	u16 cfg;
>  	int ret;
> =20
> @@ -272,13 +258,21 @@ static int ads1018_single_shot(struct ads1018 *ads1=
018,
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
>  	cfg |=3D FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
> -	cfg |=3D FIELD_PREP(ADS1018_CFG_DRATE_MASK, max_drate_mode);
> +	cfg |=3D FIELD_PREP(ADS1018_CFG_DRATE_MASK, drate_mode);
> =20
>  	if (chan->type =3D=3D IIO_TEMP)
>  		cfg |=3D ADS1018_CFG_TS_MODE_EN;
> =20
>  	ads1018->tx_buf[0] =3D cpu_to_be16(cfg);
> -	ret =3D spi_sync_transfer(ads1018->spi, xfer, ARRAY_SIZE(xfer));
> +	ret =3D spi_write(ads1018->spi, ads1018->tx_buf,
> +			sizeof(ads1018->tx_buf[0]));
> +	if (ret)
> +		return ret;
> +
> +	fsleep(ads1018_calc_delay(drate));
> +
> +	ret =3D spi_read(ads1018->spi, ads1018->rx_buf,
> +		       sizeof(ads1018->rx_buf[0]));
>  	if (ret)
>  		return ret;
> =20
>
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261209-ti-ads1018-single-shot-samp-freq-9a18fa4756af
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>

--=20
Thanks,
 ~ Kurt
