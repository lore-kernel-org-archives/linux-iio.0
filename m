Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797608;
	b=VNS7GNZx6DxUbzqU1uUiQ1JOrdciHDph1SUbi2AeqI7WsoWjRWYiqS4ZfDErJKvOVDm9
	 TIyvSUpxgSkMV3YDbweGmPBRk3bUE/60W+oMmVJ2rSONoLl/UOt/leBt1T4qQZFzh9G4/
	 AZEGPIhZ7iEWaIQzoiZw/T0+zHfBoNCVwApWCpNeXwgz8FeC9cqYuNtfEFmMbwfRu4iOJ
	 WaqWHjPAb6B0wOYhpHERh1pBbmkN9x+Ch836MXSCbgozV1kDsxFYcLb8qOL9B5+bd+3Od
	 tFYBef3Iu5U9baOipg7UfMqtQB9xJzaSePaWpSr5DTejT+C7vL2iFGn7IKgdiZpe3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1A/EaULkPxM7XOyy5aQYg5WkFsjKGVf7maR/QHO8tDA=;
	b=tFEDGUYeUnxSQAPIOBkVAcuTtHrakphazlxWo2c0CcSLlSl80yn99BU55B33dmhUWy9G
	 e4llEQ3qUYRyTu4M/1SkEbSn8wIhO8rHrW6A0kcgKalABuAaWQ4f+OcDmvK60n0alnt78
	 Az+aRg0AldOpV4rbRz5kjvKGqtmtdHaVxzPfaxYJqjT9ARaMqs3aWmQGnmSvWRZZYhm/d
	 pY4m3/7yTrF/kdwVYkBgDQC5ZU6vs1iASnjyU6U8Wg4Pt34CTbv0Q8eExNtvBY2hDa8K+
	 BL5n7E/f0rMTYw2/C8/HZ3yf0T2eK+5K7Ih769rTBtliqB1XqjbsQS8zZK/vTq+kO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDva8j2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6DB606A31A;
	Sun, 20 Dec 2026 20:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDva8j2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB481F000D9;
	Sun, 20 Dec 2026 20:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797608;
	bh=1A/EaULkPxM7XOyy5aQYg5WkFsjKGVf7maR/QHO8tDA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oDva8j2WWimxTany0egktTbu8WN94VvKMAxNW8EXteCtZQ3bVt7ngZrhMWv9NbAbr
	 aXdpoc12nOE1UbJml9QiXaPqe24Btq7KIzm+Ho0H4z6p2IoLlOmbEVaSZsy4EqIAA1
	 yadmumXzWQUNFCuMICNbGoLXGqbbi1uAOJ2jyNnGxY8JoihyDDFtNfXhRs70xWElWL
	 ysiHL5BzqdU/y260gGvA42ng/lM5hMp4SY2ijotmYvCD6VarfSzK9mfqJWyOC19/J/
	 ee8IBZkUZ+UN7YfvUpNWEfSdES846uXm0LPIbrPFCkwcPX3zMUcde07/ogL6XMbTxu
	 aeXHpIsPphDvA==
Date: Sun, 20 Dec 2026 20:13:16 +0000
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
Subject: Re: [PATCH v2 12/18] iio: adc: s2mpg10-meter: add suspend and
 resume support
Message-ID: <20261220201316.4ffb06b9@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:13 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Stop the power meter during system suspend if a buffer is active,
> latching the hardware accumulators first since they cannot be read
> while suspended. Energy consumed during suspend is not counted.
>=20
> On resume, re-enable the meter and wait for settling asynchronously via
> a delayed work so system resume is not stalled. Triggers arriving while
> settling is in progress are skipped via st->running so shared triggers
> and task freezing are not stalled, and the delayed work reschedules
> itself on transient initialization, bus, or latch errors so an active
> buffer does not stall.
>=20
> For hibernation, restore the DSM trim offset on freeze and poweroff
> (propagating errors) and invalidate the regmap cache before re-running
> hardware initialization on thaw and restore so the offset is not applied
> twice or lost across power loss.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
This ends up rather complex, but seems one or two bits probably belong
in earlier patches which will help a bit wit that.

More generally take a look at the Sashiko feedback.  Not bad for a driver
of this size and complexity but there are some things in there that
probably need addressing.
https://sashiko.dev/#/patchset/20261217-s2mpg1x-odpm-v2-0-662d53412758%40li=
naro.org


> ---
>  drivers/iio/adc/s2mpg10-meter.c | 353 ++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 324 insertions(+), 29 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 0c4624e4f1cc..0a3fc465315f 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c


> +static int s2mpg10_meter_dsm_trim_write(struct s2mpg10_meter *st, u8 val,
> +					u8 rollback)

This helper seems useful before this patch, push back to where it
first becomes useful.

> +{
> +	int ret;
> +
> +	lockdep_assert_held(&st->lock);
> +
> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> +				 S2MPG10_METER_DSM_TRIM_LOW, val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
> +				 S2MPG10_METER_DSM_TRIM_HIGH, val);
> +	if (ret) {
> +		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> +				   S2MPG10_METER_DSM_TRIM_LOW, rollback);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
>  static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
>  {
>  	unsigned int lo, hi;
> @@ -531,6 +578,9 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10=
_meter *st)
> =20
>  	lockdep_assert_held(&st->lock);
> =20
> +	if (st->dsm_trim_applied)
> +		return 0;
> +
>  	ret =3D regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
>  	if (ret)
>  		return ret;
> @@ -544,36 +594,32 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg=
10_meter *st)
>  	trim =3D orig;
>  	adjusted =3D min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
> =20
> -	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> -				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
> +	ret =3D s2mpg10_meter_dsm_trim_write(st, adjusted, orig);

As below, push back to original patch.

>  	if (ret)
>  		return ret;
> =20
> -	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
> -				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
> -	if (ret) {
> -		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> -				   S2MPG10_METER_DSM_TRIM_LOW, orig);
> -		return ret;
> -	}
> -
>  	st->dsm_trim_orig =3D orig;
> +	st->dsm_trim_adjusted =3D adjusted;
>  	st->dsm_trim_applied =3D true;
>  	return 0;
>  }
> =20
> -static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
> +static int s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)

Push this signature change back to original patch to reduce churn.
It is fine to always return 0 at that point.

>  {
> +	int ret;
> +
>  	lockdep_assert_held(&st->lock);
> =20
>  	if (!st->dsm_trim_applied)
> -		return;
> +		return 0;
> +
> +	ret =3D s2mpg10_meter_dsm_trim_write(st, st->dsm_trim_orig,
> +					   st->dsm_trim_adjusted);
> +	if (ret)
> +		return ret;

This can go back to the earlier patch as well.  No need to justify factoring
out a helper that you are going to need later in the series.


> =20
> -	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> -			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
> -	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
> -			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
>  	st->dsm_trim_applied =3D false;
> +	return 0;
>  }


> +static int s2mpg10_meter_restore(struct device *dev)
> +{
> +	struct s2mpg10_meter *st =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	/*
> +	 * The boot kernel or a power-off cycle may have changed or reset the
> +	 * PMIC registers; clear dsm_trim_applied so hw_init() reads fresh.
> +	 */
> +	st->dsm_trim_applied =3D false;
> +	st->needs_hw_init =3D true;
> +	ret =3D s2mpg10_meter_ensure_hw_init(st);
> +	if (ret) {
> +		dev_err(dev, "failed to reinitialize meter on restore: %d\n",
> +			ret);
> +		if (st->buffered)
> +			schedule_delayed_work(&st->resume_work, HZ);

Perhaps a comment on why carrying on with this makes sense?

> +		return ret;
> +	}
> +
> +	if (!st->buffered)
> +		return 0;
> +
> +	ret =3D s2mpg10_meter_restart_async(st);
> +	if (ret) {
> +		dev_err(dev, "failed to restart meter on restore: %d\n", ret);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

>=20

