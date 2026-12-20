Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793079;
	b=CPOxeWMUtVSzaVhciIg+yGkONUXS1XOP8gQ5EIjTHmwn71AjTIalKbfRZuqUkDzswNtZ
	 BCk6W+v0OjfOZX+RxDwoCpUlJoZi3hdWn7YodtOkScp3R+rK2IMD/v3dKmlPgxv2aaTVS
	 YgIRnF61yU64LYV3veCTcfbc8D9cdUpAFqHmS6byZbR2x9IfcemtJqp7orPpX2gnIRG5K
	 sTcm8/WvrQkwX5MoCupMlaPCvKWY2l4RvShMK6w31DETiWzaOilaODnjLgrM3nNen+drK
	 l+Ewuw+NXh4JltNDaYNZkznVSbRdsiqNzKHy9MD8SfhYvOLB2a4Lapxwta51WYyxgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ddg+24q9EIipngKLanJiemHTGH/RsL5TgHmXsbmeB0c=;
	b=Ex9r/ooFvGjesKWBW71fAmzaMG7d5FWY37De/YJLUaRYDuNbmnLekdrbig399pxlgE4v
	 96ZocFiNQyhzUlNXWTZzyi8hPZTg/PNM9Y9C5VnRCYDSp4FfjWgFxioaUjuHlXpTuJIKc
	 fykYVNlU6pDYcyNzXFfiQQdzHiqhtA/3fbMN4kyMegPunao6M3J7S653za562OgNSXisI
	 XAEWWCU7GcVHXkgDAZEqdyo9NRMkMh07ZNVgYYiMZnr5WaNebhwUe2scYEMCkWtnq1ron
	 Y/bMmXOB1X8h0Utz6zNAvU4macQjdXlq+nOiKV1qa7BevE8QRu3w3EZh6JctfZtjNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXpTkDBQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FD0606A31A;
	Sun, 20 Dec 2026 18:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXpTkDBQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0841F000D9;
	Sun, 20 Dec 2026 18:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793078;
	bh=Ddg+24q9EIipngKLanJiemHTGH/RsL5TgHmXsbmeB0c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RXpTkDBQBzAtMFnaR1V3vEttzj6JtyCbvzyslWUWvEjtZryyhSYXX1GrHBHEO1XNi
	 ox5sRLL8Khgpk/7KM56X7tmR4cl0m273u5JPtYhjaSxDL3+eacgho7AfL89uJ+g2Ez
	 SDheFFptPTubeTCjllH3kd9D1Yfr6FPO0zA5rHdf54FsL9SQZo7f/0+Iu/XC5VBLY1
	 bs0yB+7Hcyyn6z0UmSKxTeXRT1d6yPedih4cffvS5Q7yDA4A+sHOCpz/rBXk+mH6GD
	 PVHm7CuWode1879NpIiO44iEYHvT12mBmshWbJcNZ7cg+OSFnR11s6LQbKMSuN2Kws
	 0SiqV5f0EIqUQ==
Date: Sun, 20 Dec 2026 18:57:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
Message-ID: <20261220185746.4660f74c@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 22:34:10 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Expose per-channel sampling_frequency attributes via info_mask_separate
> because the internal ADC and external delta-sigma modulator use two
> different rate domains: internal rail power/current and voltage channels
> configure the shared internal ADC rate (7.8125 to 1000 Hz), external
> shunt current channels configure the shared external delta-sigma rate
> (7.628125 to 122.05 Hz), and external power channels report the slower
> of the two as a read-only effective rate.
>=20
> Track the active internal rate in hardware: after an increase of the
> internal sampling rate, the meter reads zero for up to ~132 ms on
> Pixel 6/6 Pro even when INT_SAMP_RATE is updated before METER_EN is set.
> Wait 2 sample periods plus 140 ms after a rate increase, and at least
> 150 ms plus 6 periods of the external rate when measuring external
> rails.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
Various small things inline.

Jonathan

> ---
>  drivers/iio/adc/s2mpg10-meter.c | 192 ++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 177 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 2929c02472f3..1bed1bf27f90 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c
> @@ -13,13 +13,13 @@
>  #include <linux/bits.h>
>  #include <linux/build_bug.h>
>  #include <linux/cleanup.h>
> +#include <linux/compiler.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/device-id/of.h>
>  #include <linux/errno.h>
>  #include <linux/limits.h>
>  #include <linux/lockdep.h>
> -#include <linux/math.h>

Why remove it here?

>  #include <linux/math64.h>
>  #include <linux/mfd/samsung/s2mpg10.h>
>  #include <linux/minmax.h>
> @@ -71,15 +71,9 @@
>  #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
>  #define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
>  #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
> -#define S2MPG10_METER_INT_SETTLE_DEFAULT_US \
> -	(S2MPG10_METER_INT_SETTLE_PERIODS * 16000UL)	/* 16 ms @ 62.5 Hz */
> -/* Measured external rail startup settling: 150 ms plus 6 sample periods=
 */
> +#define S2MPG10_METER_INT_RATE_INC_SETTLE_US	(140UL * USEC_PER_MSEC)
>  #define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
>  #define S2MPG10_METER_EXT_SETTLE_PERIODS	6UL
> -#define S2MPG10_METER_EXT_SETTLE_DEFAULT_US \
> -	(S2MPG10_METER_EXT_SETTLE_BASE_US + \
> -	 S2MPG10_METER_EXT_SETTLE_PERIODS * \
> -	 DIV_ROUND_UP(USEC_PER_SEC * KILO, 61025))

Perhaps move this inline in earlier patch so that it becomes more obvious
what the change made here is (parameterizing that last element).


> +static bool s2mpg10_meter_is_ext_rail(const struct iio_chan_spec *chan)
> +{
> +	return chan->channel >=3D S2MPG10_METER_EXT1 &&
> +	       chan->channel <=3D S2MPG10_METER_EXT3;

Maybe good to make this take simply a number as then you can use it
for patch 7 where there is a very similar check - assuming you don't follow
my advice there to just use a switch statement.

> +}


> @@ -500,11 +556,106 @@ static int s2mpg10_meter_read_raw(struct iio_dev *=
indio_dev,
>  		default:
>  			return -EINVAL;
>  		}
> +	case IIO_CHAN_INFO_SAMP_FREQ: {
> +		const int *freq;
> +
> +		if (s2mpg10_meter_is_ext_power(chan)) {
> +			const int *int_freq =3D
> +				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
> +			const int *ext_freq =3D
> +				s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
> +
> +			freq =3D s2mpg10_meter_freq_uhz(int_freq) <=3D
> +			       s2mpg10_meter_freq_uhz(ext_freq) ?
> +			       int_freq : ext_freq;
> +		} else if (s2mpg10_meter_is_ext_current(chan)) {
> +			freq =3D s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
> +		} else {
> +			freq =3D s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
> +		}
> +
> +		*val =3D freq[0];
> +		*val2 =3D freq[1];
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	}
>  	default:
>  		return -EINVAL;
>  	}
>  }

> +
> +static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
> +				   struct iio_chan_spec const *chan,
> +				   int val, int val2, long mask)
> +{
> +	struct s2mpg10_meter *st =3D iio_priv(indio_dev);
> +	bool ext =3D s2mpg10_meter_is_ext_current(chan);
> +	int idx;
> +
> +	if (mask !=3D IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(cha=
n))
> +		return -EINVAL;
> +
> +	if (ext)
> +		idx =3D s2mpg10_meter_find_freq(s2mpg10_meter_ext_freqs,
> +					      ARRAY_SIZE(s2mpg10_meter_ext_freqs),
> +					      val, val2);
> +	else
> +		idx =3D s2mpg10_meter_find_freq(s2mpg10_meter_int_freqs,
> +					      ARRAY_SIZE(s2mpg10_meter_int_freqs),
> +					      val, val2);
> +	if (idx < 0)
> +		return idx;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (ext)
> +		WRITE_ONCE(st->ext_rate, idx);

Might be worth a comment to say why the lock isn't sufficient, which is bas=
ically
where is it not taken when these are accessed?

> +	else
> +		WRITE_ONCE(st->int_rate, idx);
> +
> +	return 0;
> +}
