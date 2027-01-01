Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822149;
	b=tdbrhWMX0jEYVzFUasVHV7wp2xA09vjWSa/1NgNbuMlS+WNR3VkK4rAwP+YyxFMnIMK+
	 0+IuvJOHWBgE0AsqLd3FBYFrKFz0Hu+MLlAGKb96ZqRBndBAuxIcB0+IKskB8tNiPXte2
	 M5t5p82btyBrKtpFAubfVb7RNDLEwWPSvTjfOhf3+jX7C3YWsQxUc5c8FtfxRzNenTlYw
	 GZL42MA6bkwGjrajBqleJ/yEZ5smjzInCOwyQ7RnxwsfQKTnK3y+qgttZQw4K+t2av14y
	 j7U77q/IZx4IPylIVLkQG/xFE73eVsFqb6N/F1G+1Hueja7ssDTsprDyZ4ea1Pakk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HvkIaHML2eputWyc1Uj4NDCRG57TBuqLM088KJyQfLg=;
	b=gEiyhdSUeGtz6+Z3b0qbtz87ciGbBZcuf/IR5cpwALC1cCJAKZyhD6Qi0YybIerzqT/U
	 SF5i+/GCqPRmZEeTGJT0zbuSXy1nb+6zm/uhYhrovn+/FPz61RBG3mEeSo2MWp9lBTU8a
	 sSqGfBgsTva8KrGS45tJ7fVVTmwOGuFn1Ptblve2XCf28o9N9i5XZz69q9cJwS+CtJtcI
	 lCviUlSjqORaof97KBA9gwFHeybJPZQj0IXCDVip6KjuklwY244XchepwENF/j7pXG3KK
	 iH57fhTVnCfaKZNjoskskPuOanPJTKk4E2pBTRTCYEyDVRxRa4HfRPDvQdoNQ92vvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5DK2Zse;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7238606A31F;
	Fri,  1 Jan 2027 16:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5DK2Zse
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48FD1F000C4;
	Fri,  1 Jan 2027 16:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798822149;
	bh=HvkIaHML2eputWyc1Uj4NDCRG57TBuqLM088KJyQfLg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B5DK2Zsez0kUB3gBDvSwG+386TN6NaPfZLC9VLnLiYxWLXQR2DDWTefwInb+vA8mP
	 YdN/z9WxM8LG0rXAGmFFi0VG28JR2RkG+28grG1bvEsopIXqqiaJGaKQZke8FT/0Ah
	 PAZtiu40G2rsaSOENWn/nzfPyLBVnulSs5r/JZ42b8/P4FL+bbEGOeXaRYjg73V0v7
	 PQWvbrwxL3NcYR+J0ppyigD2m3cr0MVcxOvihtE8wxf6bG9AwsiMM6CqjscDtOFcNN
	 m25EtNMeniQpT+qJhS86b1jh43ecffyIlTw4NK52AbMzJm2Mg7tIzmZ7mMKClro0md
	 NoP2FZ3jVG3Gg==
Date: Fri, 1 Jan 2027 16:48:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Message-ID: <20270101164859.3e31310e@jic23-hlaptop>
In-Reply-To: <20270101-isg5320a-v6-2-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
	<20270101-isg5320a-v6-2-1b6733222110@gmail.com>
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

On Fri, 01 Jan 2027 06:08:24 +0300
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
A few bits from me inline and a few comments on what sashiko called out.
https://sashiko.dev/#/patchset/20270101-isg5320a-v6-0-1b6733222110%40gmail.=
com

> diff --git a/drivers/iio/proximity/isg5320a.c b/drivers/iio/proximity/isg=
5320a.c
> new file mode 100644
> index 00000000000..a4c6d0b74cd
> --- /dev/null
> +++ b/drivers/iio/proximity/isg5320a.c
> @@ -0,0 +1,806 @@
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
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/pm.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/time.h>
> +#include <linux/types.h>
> +
> +#include <linux/iio/events.h>
> +#include <linux/iio/iio.h>


> +
> +static int isg5320a_read_irq_status(struct isg5320a_data *data, bool *cl=
ose)
> +{
> +	unsigned int val;
> +	int ret;
> +
> +	/*
> +	 * Read IRQSRC first: it releases the INT line, so acknowledging the
> +	 * interrupt must not be gated on anything else. The CLOSE/FAR state is
> +	 * in IRQSTS; the sample registers are read on demand by read_raw().
> +	 */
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
> +	struct i2c_client *client =3D to_i2c_client(dev);
> +	unsigned int val;
> +	int ret;
> +
> +	/* One reference, held until isg5320a_events_off(), keeps the chip awak=
e. */
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	scoped_guard(mutex, &data->lock) {
> +		/*
> +		 * Read IRQSRC first to release the INT line, then seed the
> +		 * CLOSE/FAR state from IRQSTS so the first event is not a
> +		 * duplicate of the state at enable time.
> +		 */
> +		ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSRC, &val);
> +		if (ret)
> +			goto err_put;
> +
> +		ret =3D regmap_read(data->regmap, ISG5320A_REG_IRQSTS, &val);
> +		if (ret)
> +			goto err_put;
> +
> +		data->close =3D val & ISG5320A_IRQSTS_PROX;

Sashiko points out you can just use isg5320a_read_irq_status()
for the above and that looks sensible to me.  With that in place
it may be better to use explicit locking rather than scoped_guard()
given that generally shouldn't be combined with gotos.


> +
> +		ret =3D regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +				   ISG5320A_IRQFUNC_ENABLE);
> +		if (ret)
> +			goto err_put;
> +	}
> +
> +	/* The IRQ is requested with IRQF_NO_AUTOEN; unmask it with the events.=
 */
> +	enable_irq(client->irq);

Any chance of the race that sashiko asks about.  Get first event before
you've turned IRQs on.  Which makes me wonder, why are the not always on if
there is an IRQFUNC_ENABLE bit to write.

> +	data->ev_enabled =3D true;
> +
> +	return 0;
> +
> +err_put:
> +	pm_runtime_put_autosuspend(dev);
> +	return ret;
> +}
> +
> +static int isg5320a_events_off(struct isg5320a_data *data)
> +{
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	struct i2c_client *client =3D to_i2c_client(dev);
> +	int ret;
> +
> +	scoped_guard(mutex, &data->lock) {
> +		ret =3D regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +				   ISG5320A_IRQFUNC_DISABLE);
> +		/*
> +		 * On error leave ev_enabled set, the IRQ enabled and the
> +		 * runtime PM reference held: the chip interrupt may still be
> +		 * active, and a retry is not short-circuited by the
> +		 * state =3D=3D ev_enabled check in isg5320a_write_event_config().
> +		 */
> +		if (ret)
> +			return ret;
> +
> +		data->ev_enabled =3D false;
> +	}
> +
> +	/*
> +	 * disable_irq() masks the line and waits for an in-flight handler to
> +	 * finish, so none can run against the chip once it autosuspends.
> +	 */
> +	disable_irq(client->irq);
> +
> +	/* Drop the reference kept by isg5320a_events_on(). */
> +	pm_runtime_put_autosuspend(dev);
> +
> +	return 0;
> +}
>
> +
> +static void isg5320a_events_off_action(void *arg)
> +{
> +	struct isg5320a_data *data =3D arg;
> +	struct device *dev =3D regmap_get_device(data->regmap);
> +	struct i2c_client *client =3D to_i2c_client(dev);
> +
> +	guard(mutex)(&data->ev_lock);
> +
> +	if (!data->ev_enabled)
> +		return;
> +
> +	/*
> +	 * Teardown path: the IRQ is freed right after this devm action. Mask
> +	 * and drain it first so no handler runs against the autosuspended chip,
> +	 * then disable the chip interrupt (best-effort, the IRQ is going away)
> +	 * and always release the runtime PM reference isg5320a_events_on() took
> +	 * so it stays balanced even if the regmap write fails.
> +	 */
> +	disable_irq(client->irq);
> +
> +	scoped_guard(mutex, &data->lock) {
> +		regmap_write(data->regmap, ISG5320A_REG_IRQFUNC,
> +			     ISG5320A_IRQFUNC_DISABLE);
> +		data->ev_enabled =3D false;
> +	}

Why the different ordering in here vs _events_off()?  I'd expect the disabl=
e_irq()
if it happens at all to be here.  If the ordering is changed to match, it m=
ight
be wroth a common helper that just has a 'continue_on_error' parameter to a=
void
the early exit in this one.

> +
> +	pm_runtime_put_autosuspend(dev);
> +}
> +
> +static int isg5320a_probe(struct i2c_client *client)
> +{
> +	struct device *dev =3D &client->dev;
> +	struct isg5320a_data *data;
> +	struct iio_dev *indio_dev;
> +	int ret;
> +
> +	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	data =3D iio_priv(indio_dev);
> +	i2c_set_clientdata(client, indio_dev);
> +
> +	/*
> +	 * The event interrupt is mandatory. Reject a missing or bad IRQ before
> +	 * powering and calibrating the chip; a device instantiated via the
> +	 * i2c_device_id table (sysfs new_device) would otherwise pass irq 0 to
> +	 * devm_request_threaded_irq().

I'm not that keen on insisting on interrupts. People have a habit of not
wiring them on some boards.  I suppose we can fix that up as a follow up
if it becomes necessary.

> +	 */
> +	if (client->irq <=3D 0)
> +		return dev_err_probe(dev, client->irq ?: -ENODEV,
> +				     "no usable IRQ\n");
> +
> +	ret =3D devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_mutex_init(dev, &data->ev_lock);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable vdd\n");
> +
> +	/*
> +	 * The chip's start-up time is not documented. The vendor driver waits
> +	 * 5 ms before the first access with the supply already on; 15 ms is
> +	 * used here and works on the XCover5.
> +	 */
> +	fsleep(15 * USEC_PER_MSEC);
> +
> +	data->regmap =3D devm_regmap_init_i2c(client, &isg5320a_regmap_config);
> +	if (IS_ERR(data->regmap))
> +		return dev_err_probe(dev, PTR_ERR(data->regmap),
> +				     "regmap init failed\n");
> +
> +	ret =3D isg5320a_reset(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "reset failed\n");
> +
> +	/* 300 ms between reset and init, to match the vendor driver */
> +	fsleep(300 * USEC_PER_MSEC);
> +
> +	ret =3D isg5320a_initialize(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "init failed\n");
> +
> +	ret =3D isg5320a_mode_normal(data);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "start failed\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, isg5320a_sleep_action, data);
> +	if (ret)
> +		return ret;
> +
> +	pm_runtime_set_autosuspend_delay(dev, ISG5320A_AUTOSUSPEND_MS);
> +	pm_runtime_use_autosuspend(dev);
> +
> +	ret =3D devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name =3D "isg5320a";
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +	indio_dev->info =3D &isg5320a_info;
> +	indio_dev->channels =3D isg5320a_channels;
> +	indio_dev->num_channels =3D ARRAY_SIZE(isg5320a_channels);
> +
> +	/*
> +	 * IRQF_NO_AUTOEN: the line is left masked and only unmasked by
> +	 * isg5320a_events_on(), so a latched or spurious interrupt cannot push
> +	 * events while they are disabled, and it cannot race the IIO device
> +	 * registration below.

See above. This potentially introduces a different race. We'd normally
just add protections (register read to see what state is) in the interrupt
handler and leave the interrupt control to the source end.

Lol. Sashiko tells me I asked this on v3.  Though I'd take a careful
look before using the runtime pm gate it suggests.

Also, the race with registration is probably a false positive as sashiko ca=
lls
out.



> +	 */
> +	ret =3D devm_request_threaded_irq(dev, client->irq, NULL,
> +					isg5320a_irq_thread,
> +					IRQF_ONESHOT | IRQF_NO_AUTOEN,
> +					"isg5320a", indio_dev);
> +	if (ret)
> +		return ret;
> +
> +	/* On unbind: after the IIO device is gone, before the IRQ is freed. */
> +	ret =3D devm_add_action_or_reset(dev, isg5320a_events_off_action, data);
> +	if (ret)
> +		return ret;


> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}


=09
