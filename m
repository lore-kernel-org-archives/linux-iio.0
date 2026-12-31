Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722109;
	b=g7vKGJkvaWHgkFSE/T+57otzxVftlvWePIsy6VnkTF5EvJ2uTCDT6Fq2DsSkUiqFiNUR
	 CUKeViMGaSpncPitirSiLogbS8bCg2wQsh2f/RcqvB224mGVVMk5F1KSMa498ODz5Dnna
	 8dRsQ1nV1p9wYEeKAVmHb0NnUfyc7KXrMTuhz2u0lugWzgg4Cx4W6kdfgaistwkDkMyGz
	 9b/iDNFdOAJFhW2M8f1MPv6Quq1VICaQoZbUW8OmnKsAPWBuLc8v/YjI1P4Eq5a2+SgRZ
	 G7fsTE1s4pAXmXerxXlWvt1YbjLuhkHfjyNd7789V4cZpyZSCIZQrNqSgQpXOB7v07Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DREJ4aeTWvQ6iOAzUGyIG4mSdUsafsUEVWd1YQVOG7Y=;
	b=FBaz3Bxo2tTyNfxZTiwWNVi5rgHQitgpLGrppxIqxeTmPI11wvUv6KsOimw87DuEQNqa
	 htt0gqMRXblkXtGnSJVjo4iOXbzabdSBUm/FRk0L1cczQ2lM9lHQvWi1aPEmlrP+t4INz
	 ohELepRsgKWtpdSBRSGY0aXHSxS8uno8scu/Mw7PYLg/fCK4IOuYPXz0zq5fvwcE5mCek
	 B5gRMb9fSDQtVjXuA1bGj8fA+HCqWf4pFUbyyffdHAvGostGzpwN33ZynytfvGwcobtpa
	 y3j/mxZm9pJ+UvuWoqj5quBkG4dsLt7TM5lAN7eUSi2YTTJq+95HRD0hELuAys8ARTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfXMhIrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB265606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfXMhIrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B151F000DB;
	Thu, 31 Dec 2026 13:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722109;
	bh=DREJ4aeTWvQ6iOAzUGyIG4mSdUsafsUEVWd1YQVOG7Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SfXMhIrQ9ZYLKhwJJZHARPKHerHo1UQPUIdEZQQXgC6o8KWu+dkNV0/rm9jRy7jn8
	 Ykm824Yh78ZRDNl9fGKkWDrJO5f6iuIiebtLQBmVgR1qAIovIwlf4PsWES/yMpYvX/
	 3HC2n5VQMGoQ1XQkIxY8vmO4xYTLsVAyYxed5UzI3XtZc7cHLAUfa+VsAb0z1L5B1C
	 EuKwbaJlRxTALhM6rl1v6N3PrCbZa3PTGHNjCQEic3S8qs04gU/5jZkfs0MvRNdLTJ
	 nz3pRiutVSshDIvzNVqpTVAIWObj0j+gLde/McG9P/eaYJIEmEjTspz7Gl9+B3G27T
	 MGym+q7UEJV4A==
Date: Thu, 31 Dec 2026 13:01:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 2/6] iio: gyro: fxas21002c: Report the scale in rad/s
Message-ID: <20261231130142.2a5998f5@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-3-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-3-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:07 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> The IIO ABI defines the unit of in_anglvel_*_raw after applying the scale
> as radians per second. The driver reports the sensitivity in mdps/LSB
> instead, for example 62.5 rather than 0.001090831 in the 2000 dps range,
> so the result is about 57296 times too large.

Ouch. Pre llm we relied to a high degree on people actually checking their
driver against the ABI docs for scalings. This one should have been obvious
but I guess I was half asleep when reviewing it.

>=20
> Use a table of scales in rad/s and look up the range from it on write.
>=20
> This changes the values user space reads from and writes to
> in_anglvel_scale.
>=20
> The problem was found, the fix written and the checks done with the
> assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
> claude-opus-5-6), operating as Claude Code under developer supervision
> and review. The values were checked against the data sheet. Build tested
> only, no hardware was available.

Same as first patch for this. All these blobs of llm usage need to move
below the ---.

The solution seems a lot more complex than it needs to be.
I can't see why you can't just get rid of the old range table and
use your new one where it was previously used (with a few tweaks
to parameters).


>=20
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>
> ---
>  drivers/iio/gyro/fxas21002c_core.c | 71 ++++++++++++++++++++++--------
>  1 file changed, 53 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21=
002c_core.c
> index b48dd886e..6c1bb055c 100644
> --- a/drivers/iio/gyro/fxas21002c_core.c
> +++ b/drivers/iio/gyro/fxas21002c_core.c
> @@ -38,7 +38,6 @@ enum fxas21002c_mode_state {
> =20
>  #define FXAS21002C_ODR_LIST_MAX		10
> =20
> -#define FXAS21002C_SCALE_FRACTIONAL	32
>  #define FXAS21002C_RANGE_LIMIT_DOUBLE	2000
> =20
>  #define FXAS21002C_AXIS_TO_REG(axis) (FXAS21002C_REG_OUT_X_MSB + ((axis)=
 * 2))
> @@ -135,6 +134,14 @@ static const int fxas21002c_range_values[] =3D {
>  	4000, 2000, 1000, 500, 250
>  };
> =20
> +/* Range / 32000 per LSB, converted from deg/s to nano rad/s */
> +static const int fxas21002c_scale_nano[] =3D {
> +	2181662, 1090831, 545415, 272708, 136354
> +};
> +
> +static_assert(ARRAY_SIZE(fxas21002c_scale_nano) =3D=3D
> +	      ARRAY_SIZE(fxas21002c_range_values));
> +
>  enum fxas21002c_channel_index {
>  	CHANNEL_SCAN_INDEX_X,
>  	CHANNEL_SCAN_INDEX_Y,
> @@ -506,11 +513,12 @@ static int fxas21002c_hpf_set(struct fxas21002c_dat=
a *data, int sel)
>  	return fxas21002c_write(data, F_SEL, sel_bits);
>  }
> =20
> -static int fxas21002c_scale_get(struct fxas21002c_data *data, int *val)
> +static int fxas21002c_scale_get(struct fxas21002c_data *data, int *nano)
>  {
>  	int fs_bits;
> -	int scale;
> +	int range;
>  	int ret;
> +	int i;
> =20
>  	guard(mutex)(&data->lock);
> =20
> @@ -518,20 +526,34 @@ static int fxas21002c_scale_get(struct fxas21002c_d=
ata *data, int *val)
>  	if (ret < 0)
>  		return ret;
> =20
> -	scale =3D fxas21002c_range_fs_from_value(data, fs_bits);
> -	if (scale < 0)
> -		return scale;
> +	range =3D fxas21002c_range_fs_from_value(data, fs_bits);

Why do this bit?  Modify that function to simply return the scale instead.


> +	if (range < 0)
> +		return range;
> =20
> -	*val =3D scale;
> +	for (i =3D 0; i < ARRAY_SIZE(fxas21002c_range_values); i++) {
> +		if (fxas21002c_range_values[i] =3D=3D range) {
> +			*nano =3D fxas21002c_scale_nano[i];
> +			return 0;
> +		}
> +	}
> =20
> -	return 0;
> +	return -EINVAL;
>  }
> =20
> -static int fxas21002c_scale_set(struct fxas21002c_data *data, int range)
> +static int fxas21002c_scale_set(struct fxas21002c_data *data, int nano)
>  {
>  	int fs_bits;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(fxas21002c_scale_nano); i++)
> +		if (fxas21002c_scale_nano[i] =3D=3D nano)
> +			break;
> +
> +	if (i =3D=3D ARRAY_SIZE(fxas21002c_scale_nano))
> +		return -EINVAL;
> =20
> -	fs_bits =3D fxas21002c_range_value_from_fs(data, range);
> +	fs_bits =3D fxas21002c_range_value_from_fs(data,
> +						 fxas21002c_range_values[i]);

This seems to be going in circles as well.  Why can't we get this directly =
form
the match?


>  	if (fs_bits < 0)
>  		return fs_bits;
> =20
> @@ -558,12 +580,12 @@ static int fxas21002c_read_raw(struct iio_dev *indi=
o_dev,
>  	case IIO_CHAN_INFO_SCALE:
>  		switch (chan->type) {
>  		case IIO_ANGL_VEL:
> -			*val2 =3D FXAS21002C_SCALE_FRACTIONAL;
> -			ret =3D fxas21002c_scale_get(data, val);
> +			*val =3D 0;
> +			ret =3D fxas21002c_scale_get(data, val2);
>  			if (ret < 0)
>  				return ret;
> =20
> -			return IIO_VAL_FRACTIONAL;
> +			return IIO_VAL_INT_PLUS_NANO;
>  		default:
>  			return -EINVAL;
>  		}
> @@ -586,7 +608,6 @@ static int fxas21002c_write_raw(struct iio_dev *indio=
_dev,
>  				int val2, long mask)
>  {
>  	struct fxas21002c_data *data =3D iio_priv(indio_dev);
> -	int range;
> =20
>  	switch (mask) {
>  	case IIO_CHAN_INFO_SAMP_FREQ:
> @@ -603,9 +624,10 @@ static int fxas21002c_write_raw(struct iio_dev *indi=
o_dev,
>  	case IIO_CHAN_INFO_SCALE:
>  		switch (chan->type) {
>  		case IIO_ANGL_VEL:
> -			range =3D (((val * 1000 + val2 / 1000) *
> -				  FXAS21002C_SCALE_FRACTIONAL) / 1000);
> -			return fxas21002c_scale_set(data, range);
> +			if (val)
> +				return -EINVAL;
> +
> +			return fxas21002c_scale_set(data, val2);
>  		default:
>  			return -EINVAL;
>  		}
> @@ -616,6 +638,18 @@ static int fxas21002c_write_raw(struct iio_dev *indi=
o_dev,
>  	}
>  }
> =20
> +static int fxas21002c_write_raw_get_fmt(struct iio_dev *indio_dev,
> +					struct iio_chan_spec const *chan,
> +					long mask)
> +{
> +	switch (mask) {
> +	case IIO_CHAN_INFO_SCALE:
> +		return IIO_VAL_INT_PLUS_NANO;
> +	default:
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	}
> +}
> +
>  static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("12.5 25 50 100 200 400 800");
> =20
>  static IIO_CONST_ATTR(in_anglvel_filter_low_pass_3db_frequency_available,
> @@ -625,7 +659,7 @@ static IIO_CONST_ATTR(in_anglvel_filter_high_pass_3db=
_frequency_available,
>  		      "0.018750 0.009625 0.004875 0.002475");
> =20
>  static IIO_CONST_ATTR(in_anglvel_scale_available,
> -		      "125.0 62.5 31.25 15.625 7.8125");
> +		      "0.002181662 0.001090831 0.000545415 0.000272708 0.000136354");
> =20
>  static struct attribute *fxas21002c_attributes[] =3D {
>  	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
> @@ -677,6 +711,7 @@ static const struct iio_info fxas21002c_info =3D {
>  	.attrs			=3D &fxas21002c_attrs_group,
>  	.read_raw		=3D &fxas21002c_read_raw,
>  	.write_raw		=3D &fxas21002c_write_raw,
> +	.write_raw_get_fmt	=3D &fxas21002c_write_raw_get_fmt,
>  };
> =20
>  static irqreturn_t fxas21002c_trigger_handler(int irq, void *p)

