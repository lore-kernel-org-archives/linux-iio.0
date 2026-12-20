Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793734;
	b=TNgg4X1XPniHxNq3H1fr3mkhQ04hgMjweOrILm/NtuHp70wSGVT7MsejOaMU6VKlg42V
	 8Q8LgZUhUFbfN6uMLFssFKJYUnn1IAO1zDhn1FaH2/UUEm9LvzQcHHzC95z2IFYyQ4DAs
	 8ImID4ImL8qpKcgJjNsrLPASfNRbcDnnZTMlTbBhR5+ZVEDCC1zdcuPEEO93Aw1z8BRUP
	 rdp5hdDHfNqBtDG8yTCo6kCwsR+SSmoy9brbAcUV6eer0smIvU/wTR7TwYGZMU6K2qn79
	 YJdbbD4xZC6pg/Efp1xezneC/NwFXMw4FE9+qxnj0bQMJfRA/OZ+iBmWH0nQ+MZ4cRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dbBNvPIYkN3i9vzzm/jpkaecZdXwcgl3ji7hXURm30A=;
	b=x2Al+3dDMiwN/x56DEoDpsXRKxJd/EgSQEbndNAKnbOjeESDWrp/ylwUNR82rflLYQuM
	 sXn3Hwur9ZH2K28UzKba/eqGakQWjQpRmFmVOF45N/fa/HrhpLjq9mipm9ZBGpnP2KgC0
	 4k9Gxp/FrM8Ie9kOl/r+zcH5phWtxjnWL3LPbQb16YrIVc2dqaMp+99lWvkBbwZbMN9R7
	 xwMH4OXDmbVs6813G06MleZYQx+/zOgeg5lgs6pJiRM8RbAzHpG7ncNleErnGtJW/PVH/
	 FIGbDwcFoeENI7B5PN25q//F2iWjfJLOts30ylCFaQpk6ahy0xAH/dsaKMQ3Kn7EmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+lQPxv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3016606A31A;
	Sun, 20 Dec 2026 19:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+lQPxv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5F11F000D9;
	Sun, 20 Dec 2026 19:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793733;
	bh=dbBNvPIYkN3i9vzzm/jpkaecZdXwcgl3ji7hXURm30A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J+lQPxv5Crzyv/NbtPydqcATeLP6KGY57AyXfHJ5iXpOrNdLJBA2uMJZ9MYjVx+2k
	 +bUon4PjEAuuWBpkgqzJy3oDNWavRmmNB+L483HUXFntKKkYJFwG416pIKp1F8teaP
	 xH1CbMtrk1Sf0aHgq8Gmti/+8BbHwGhDBDbEE/wZlNUnypieGT+LauMMShv/GGaxf3
	 R7EN8zmkkMvpcIvC/Fa8fSDO+gZqwmMHtlrLlMgpJIZVrPlfphYRCCUILVwE8L/RnD
	 xgtXuLa09PbYUdayuc39AeXGTSGFDGVdhy7ZEX8NWQIHV1BwtXoGtQ4kRATu8GkqbV
	 56PX3/sQV9bSw==
Date: Sun, 20 Dec 2026 19:08:45 +0000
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
Subject: Re: [PATCH v2 10/18] iio: adc: s2mpg10-meter: add triggered buffer
 support
Message-ID: <20261220190845.30b10cf6@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-10-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-10-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:11 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Add triggered buffer capture for up to eight simultaneous power,
> current or voltage inputs, using a triggered buffer because the PMIC
> has no data-ready interrupt.
>=20
> Power and current of the same rail are mutually exclusive because one
> hardware slot reports only one of the two. Direct reads and sampling
> frequency writes are rejected with -EBUSY while the buffer is active.
> Timestamps are captured in the trigger handler after acquiring the lock
> and checking that the meter is running, right before the LPF bus reads
> (a top half such as iio_pollfunc_store_time() does not run for nested
> triggers).
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

Hi Andr=C3=A9,

A few comments inline.  I vaguely recall the thing about validate_scan_mask=
s not
being called when there are multiple consumers with different requests comi=
ng up
before but I can't remember any reason we didn't fix it other than perhaps =
no
one got to it.  I may be wrong though as it wasn't recently...

Jonathan

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 1bed1bf27f90..eb75d273d805 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c


> +static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
> +					  const unsigned long *scan_mask)
> +{
> +	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
> +	struct s2mpg10_meter *st =3D iio_priv(indio_dev);
> +	int num;
> +
> +	/* The IIO core does not call validate_scan_mask on compound masks */

That's an interesting point... It probably should. That intrastructure
tends to get used for onehot and it is definitely a problem if we end
up with consumers requesting different onehot configs.

If you want to fix that up that would be good. If not I'll add it to the
never ending list :(

> +	num =3D s2mpg10_meter_assign_slots(st, scan_mask, slots);
> +	if (num < 0)
> +		return num;
> +
> +	guard(mutex)(&st->lock);
> +
> +	memcpy(st->slots, slots, num * sizeof(*slots));
> +	st->num_slots =3D num;
> +
> +	for (unsigned int i =3D 0; i < st->num_rails; i++)
> +		st->rails[i].slot =3D -1;
> +
> +	for (unsigned int v =3D 0; v < st->num_volts; v++)
> +		st->volts[v].slot =3D -1;
> +
> +	for (unsigned int s =3D 0; s < st->num_slots; s++) {
> +		const struct s2mpg10_meter_slot *slot =3D &st->slots[s];
> +
> +		if (slot->volt)
> +			st->volts[slot->idx].slot =3D s;
> +		else
> +			st->rails[slot->idx].slot =3D s;
> +	}
> +
> +	return 0;
> +}

> +
> +static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
> +					 struct iio_dev *indio_dev)
> +{
> +	u8 lpf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_LPF_BYTES];
> +	unsigned int bit, w =3D 0;
> +	int ret;
> +	s64 ts;
> +
> +	guard(mutex)(&st->lock);
> +
> +	if (!st->running)
> +		return;
> +
> +	/*
> +	 * Capture right before the LPF reads so the timestamp aligns with the
> +	 * bus read without lock-wait or transfer jitter.
> +	 */
> +	ts =3D iio_get_time_ns(indio_dev);
> +
> +	for (unsigned int slot =3D 0; slot < st->num_slots;
> +	     slot +=3D S2MPG10_METER_LPF_SLOTS_PER_READ) {
> +		unsigned int n =3D min(st->num_slots - slot,
> +				     S2MPG10_METER_LPF_SLOTS_PER_READ);
> +
> +		ret =3D regmap_bulk_read(st->regmap,
> +				       S2MPG10_METER_LPF_DATA_CH0_1 +
> +				       slot * S2MPG10_METER_LPF_BYTES,
> +				       &lpf[slot * S2MPG10_METER_LPF_BYTES],
> +				       n * S2MPG10_METER_LPF_BYTES);
> +		if (ret) {
> +			dev_err_ratelimited(st->dev,
> +					    "failed to read slot %u: %d\n",
> +					    slot, ret);
> +			return;
> +		}
> +	}
> +
> +	memset(st->scan, 0, sizeof(st->scan));

Is the risk stale data?  We don't normally worry about protecting against t=
hat
as any userspace reading it is buggy and it is probably never security sens=
itive.

> +	iio_for_each_active_channel(indio_dev, bit) {
> +		/* Array index =3D=3D scan_index, see build_channels() */
> +		const struct iio_chan_spec *chan =3D &indio_dev->channels[bit];
> +		unsigned int slot =3D chan->type =3D=3D IIO_VOLTAGE ?
> +				    st->volts[chan->address].slot :
> +				    st->rails[chan->address].slot;
> +		const u8 *p =3D &lpf[slot * S2MPG10_METER_LPF_BYTES];
> +
> +		st->scan[w++] =3D get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
> +	}
> +
> +	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
> +}
> +
> +static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
> +{
> +	struct iio_poll_func *pf =3D p;
> +	struct iio_dev *indio_dev =3D pf->indio_dev;
> +	struct s2mpg10_meter *st =3D iio_priv(indio_dev);
> +
> +	if (READ_ONCE(st->running))

This smells racey. Under what circumstances do we hit this?
It's checked again in the function called, and on that occasion there is a =
lock
held that might help close any races - so this feels like a micro optimizat=
ion
for a corner case?


> +		s2mpg10_meter_capture_sample(st, indio_dev);
> +
> +	iio_trigger_notify_done(indio_dev->trig);
> +	return IRQ_HANDLED;
> +}

> @@ -853,17 +1103,18 @@ static int s2mpg10_meter_build_channels(struct s2m=
pg10_meter *st,
>  {
>  	long lpf_sep =3D BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
>  		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
> +	unsigned int vbase =3D s2mpg10_meter_volt_base(st);

If these are worth having, introduce them in the earlier patch to reduce
churn here.

> +	unsigned int cbase =3D s2mpg10_meter_cur_base(st);
>  	long freq_avail =3D BIT(IIO_CHAN_INFO_SAMP_FREQ);
> -	unsigned int vbase =3D 2 * st->num_rails;
> -	unsigned int cbase =3D st->num_rails;
>  	struct iio_chan_spec *chans;
>  	unsigned int num_chans;


