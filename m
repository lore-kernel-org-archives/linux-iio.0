Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600658;
	b=J1QGunk50Mh69FzgmBw0wXRGG24hPXSyJTVHDbM8DlIPIE2aq0aHn872udhKrcPxhJao
	 liTGn9Z9SjXkBnerSMelT6NWG8XjjHZy+n3ugnJ3wCVZK1MvtC9wO9W1om8hfEeYHoZdW
	 FE9rUd9Ijt4U15FV77P+Fm9QUBLwuxpaLiODAR32h8MRv0vimAgb0vCPF0LNtV4c1Lawj
	 x3+7h/MDJjs7P0AHfmBbAWiY2T0/XU+Xg5rIVAJtqRmvOGcwDh0tMs8ozzxGOj2PPRuBE
	 x8PuM3RI9r5GY6VZkomp7WcAQGraN7R1IHadDqFGwNj02X+qpYWV+vefdazPMqahjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IXarL0dZxkGElSYz8C2gn9h7bACyX1yniPpt9UTegpY=;
	b=TVV0NsO0nBc12bpvg2SWQFlnlpwKIJiTMGKgETpotSxkVHhOzPEH24GFfv+bp03InNqf
	 J0Aa4906dk33sIDln4b7MuKC+pxDA/16F03FpUyfwkBI7Pu8sYgfj6Afb9QcXVCI/S8HK
	 jQWKue60aS6k1LVmrffTPp/c7/EZwG3gbHjLaYpaaU82NIqGuakSD81ewmbBV8H/Wg9ts
	 FdIiEfxiAqPlNSAiL7yi4NfAaoiOrDBlN8O0np2a6LmxB8a86BDnadP54Fg+FwC+pUINE
	 oJb9lHr9vI1aYh4t7EEUhkCJcRQQ/25bRdy0kE0EnzXUD97p2s6wm8kPui54VvKkDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4F+4agX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF15B606A31F;
	Sun,  6 Dec 2026 23:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4F+4agX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACE21F0092B;
	Sun,  6 Dec 2026 23:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600657;
	bh=IXarL0dZxkGElSYz8C2gn9h7bACyX1yniPpt9UTegpY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G4F+4agXcz1XwBxGzoDRoUQBSxbZnB1GdugvmXyPZgFS8zBUNu2978rmKYISOl6hG
	 31jldPXYjYRH+MXpo6KDBKPPX2KOxPgp9DKn6b6e4FPmXtzTnnG3Iem+HoCsgH5ZfI
	 0X0qSwJksy0YmnII/YJ3HKvFrU3BOsIgBnB3PL3T20TcLEPvlOL9cr+2X8D2lKwyq1
	 yPl/mVHn9WcCFfQaEKCwIiIxCxC2xHbRifLpXZbiOBYT0q4Brk+3L7ka88s0EvnKhr
	 P9WsTV8mGPzgh6nmGIsW3WVK4FmiNmfM6Hjg9AU1Zgjdp2cWRZE3MPmQFpkT42YShx
	 3iYojZq7XVouA==
Date: Sun, 6 Dec 2026 23:44:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Message-ID: <20261206234409.0ac7d635@jic23-hlaptop>
In-Reply-To: <20261205-isg5320a-v4-2-a9bb8573c064@gmail.com>
References: <20261205-isg5320a-v4-0-a9bb8573c064@gmail.com>
	<20261205-isg5320a-v4-2-a9bb8573c064@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 05 Dec 2026 06:35:41 +0300
Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com> wrote:

> Add an IIO driver for the Imagis ISG5320A capacitive SAR/grip sensor
> (I2C), as fitted on the Samsung Galaxy XCover5. It exposes one
> IIO_PROXIMITY channel (the B-channel signal minus its baseline) and a
> rising/falling threshold proximity event.
>=20
> There is no public datasheet; the register map, init table and the
> reset and calibration sequences follow Samsung's vendor driver.
>=20
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
https://sashiko.dev/#/patchset/20261205-isg5320a-v4-0-a9bb8573c064%40gmail.=
com
Some stuff in here is good.
The lack of synchronize IRQ in the events shut down for example.
For some of the corners of error handling it may not be worth trying
to paper over them.  If we have to reset the device to recover that is fine.

Also the need to check there is an irq.

I stopped looking in detail after that.

A few comments from me below.

> diff --git a/drivers/iio/proximity/isg5320a.c b/drivers/iio/proximity/isg=
5320a.c
> new file mode 100644
> index 00000000000..407f2c7e2d8
> --- /dev/null
> +++ b/drivers/iio/proximity/isg5320a.c
> @@ -0,0 +1,745 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Imagis ISG5320A capacitive SAR/grip sensor.
> + *
> + * The register map, init table and the reset/calibration sequences and
> + * their timings follow Samsung's vendor driver for the Galaxy XCover5
> + * (drivers/sensors/isg5320a.c, Copyright (C) Imagis Technology); there =
is
> + * no public datasheet.
> + *
> + * The chip is used as one proximity channel: the B-channel signal minus=
 its
> + * baseline is exposed as in_proximity0_raw, and the chip's CLOSE/FAR
> + * interrupt is exposed as IIO threshold events (rising =3D grip, fallin=
g =3D
> + * release).
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/lockdep.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/pm.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/time.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +
> +#include <linux/iio/events.h>
> +#include <linux/iio/iio.h>

> +
> +static int isg5320a_initialize(struct isg5320a_data *data)
> +{
> +	unsigned int val;
> +	u8 buf[6];
> +	int ret;
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(data->regmap, ISG5320A_REG_SCANCTRL1,
> +			   ISG5320A_SCAN_STOP);
> +	if (ret)
> +		return ret;
> +
> +	/* The vendor driver waits 30 ms after stopping the scan. */
> +	fsleep(30 * USEC_PER_MSEC);
> +
> +	ret =3D regmap_multi_reg_write(data->regmap, isg5320a_setup_reg,
> +				     ARRAY_SIZE(isg5320a_setup_reg));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_bulk_read(data->regmap, ISG5320A_REG_B_PROXCTL3, buf,
> +			       sizeof(buf));
> +	if (ret)
> +		return ret;
> +
> +	data->thresh =3D get_unaligned_be16(&buf[0]);
> +	data->close_hyst =3D get_unaligned_be16(&buf[2]);
> +	data->far_hyst =3D get_unaligned_be16(&buf[4]);

Any reason to not just make buf __be16 and be able to use
be16_to_cpu() as well as making it obvious what the data type is.

> +
> +	return 0;
> +}

> +
> +static int isg5320a_mode_normal(struct isg5320a_data *data)
> +{
> +	unsigned int tries, val;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The chip clears ISG5320A_CFCAL_BUSY once the calibration has run.
> +	 * Now and then the bit stays set and nothing is measured. Running
> +	 * the sequence again on the running chip does not help; it has to be
> +	 * put to sleep first.
> +	 */
> +	for (tries =3D 3; tries; tries--) {

	for (unsigned int tries =3D 3...

Might as well make the scope of that obvious.


> +		ret =3D regmap_multi_reg_write(data->regmap, isg5320a_normal_seq,
> +					     ARRAY_SIZE(isg5320a_normal_seq));
> +		if (ret)
> +			return ret;
> +
> +		ret =3D regmap_read(data->regmap, ISG5320A_REG_SCANCTRL1, &val);
> +		if (ret)
> +			return ret;
> +
> +		if (!(val & ISG5320A_CFCAL_BUSY))
> +			return 0;
> +
> +		ret =3D regmap_multi_reg_write(data->regmap, isg5320a_sleep_seq,
> +					     ARRAY_SIZE(isg5320a_sleep_seq));
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return -ETIMEDOUT;
> +}

> +
> +static int isg5320a_read_irq_status(struct isg5320a_data *data, bool *cl=
ose)
> +{
> +	unsigned int val;
> +	int ret;
> +
> +	lockdep_assert_held(&data->lock);

I'd be tempted to use the __must_held() marking for the function
rather than runtime checks for this. That should still avoid any bugs
where we forget to take that lock.

> +
> +	ret =3D isg5320a_read_sample(data);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSTS, &val);
> +	if (ret)
> +		return ret;
> +
> +	*close =3D val & ISG5320A_IRQSTS_PROX;
> +
> +	return 0;
> +}

> +
> +static int isg5320a_events_on(struct isg5320a_data *data)
> +{
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	unsigned int val;
> +	int ret;
> +
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dev, pm);
> +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSTS, &val);
> +	if (ret)
> +		return ret;
> +
> +	data->close =3D val & ISG5320A_IRQSTS_PROX;
> +
> +	/* Release the INT line before unmasking the interrupt. */
> +	ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +			   ISG5320A_IRQFUNC_ENABLE);
> +	if (ret)
> +		return ret;
> +
> +	/* Enabled events keep the chip awake until isg5320a_events_off(). */
> +	pm_runtime_get_noresume(dev);
ok. Not sure I like the getting two references part of this to ensure
it is elevated when the cleanup happens.

Go back to old style manual handling of the pm state for this one. =20
That may also mean manual unlocking depending on how you do it.

> +	data->ev_enabled =3D true;
> +
> +	return 0;
> +}


