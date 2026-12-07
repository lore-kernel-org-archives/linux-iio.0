Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641010;
	b=J7yOnDiKo1x8jjcYDfSnIVyShtvlYS0jacnyJdJYnhU1VI7gD4eMtfoXwPvCEl2wtZkZ
	 iadS7JclrI/bfA53QsPPPSICqBNUej8+HjcaNKwcezFH3eyrBU7vOG+Ui1zjEiG77vbKI
	 pmNIRKw1wG7IcUr+UQd5Ucbbr87QyhviMf5rgeLTr1LQO8YgozJ8Meb5yo0nxLtRX9/mK
	 H05ftZJRss3/6QOYFfPQoCUoXBJr5pVR/WlZM5iuxCcJ7UeOqckk6vZDDPsIZNMX3xEF0
	 U3146VuN3WxF6DfB54dytY5bOTVKzexjc1JmxL9+UQ1HRhdFvGh2IIW5llGzDEJo5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1CS9xBRjfGBWGoP3zr7c724N8iQBmMedmuVLRs+3Ylk=;
	b=vsQQNemtkfWYK9Ms4/vXMOOqZj+9ObfzWnO9kScr570QeeB/IG7wVCYFOON/LwJ5Bbjp
	 VxiKZXV8W2/WJYkX+n1BD69dcXC24xwmppHYF6eGrj4xQnWpUcTJmaTM2+Ast0q4Z4nUf
	 W3hBBJgEbyD4/hRwBMdhC0WGlX9Q7B6f68C+aM9wW1xvbNQa5BXvH5FJVCBvKy4LlpHk+
	 PS3Uu2DLj/6AC74bghPE9JCLWD1ffLPS0YpVa3VU/oqIwEAhumNOi7zCvOGVIGMjnjgqh
	 J/PTC4XKNlKN2mOVZGDwI/ZKszaZSx0H4UqwUN/R6RHpVJELk0OnJMJrVhYpfviVQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8y0bcO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2A5AB606A31D;
	Mon,  7 Dec 2026 10:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8y0bcO0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2CD921F0093B;
	Mon,  7 Dec 2026 10:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641009;
	bh=1CS9xBRjfGBWGoP3zr7c724N8iQBmMedmuVLRs+3Ylk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l8y0bcO0DjC0baCSHDaxXh+EZkxpH1RY/0sD6SkOe3fUCeq77X4udXgp5agoZLK0r
	 XjRBmRpcTh2JiuJu6N/F0U70Tq6qGDOzmfHF/xBS+L5u3n/5YGPjL3PbTnuNPo/cZC
	 OHZa476ecnrgvF9tfiw2FxiOxSDFDMg3vqYRYOfqImnBTmRin0PwEU+oiS8JfZ/tEa
	 VOhFkWcy8yOFeTNwpBRs6Hu/Nm3LXoYN8O5esqOXdCRYId99GoYjGgw/YaVdWES472
	 HJxr4leOnPc/VE5SPlV9+1zhdr70MWr8YwpWIZTFj0JvuPfGaE+PrTEbt3ONWa7kKX
	 VNGXfJxFz4FSA==
Date: Mon, 7 Dec 2026 11:56:46 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Nicolae-Daniel Deaconescu <Nicolae-daniel.Deaconescu@analog.com>
Cc: Sergiu Cuciurean <sergiu.cuciurean@analog.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: add ltc2387 driver
Message-ID: <axaJhgMUbT7X-7NF@monoceros>
References: <20261027134409.76824-1-Nicolae-daniel.Deaconescu@analog.com>
 <20261027134409.76824-3-Nicolae-daniel.Deaconescu@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6zzszq7qhgjcq2rv"
Content-Disposition: inline
In-Reply-To: <20261027134409.76824-3-Nicolae-daniel.Deaconescu@analog.com>


--6zzszq7qhgjcq2rv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] iio: adc: add ltc2387 driver
MIME-Version: 1.0

Hello,

On Tue, Oct 27, 2026 at 03:44:09PM +0200, Nicolae-Daniel Deaconescu wrote:
> +static int ltc2387_set_sampling_freq(struct ltc2387_dev *ltc, int freq)
> +{
> +	unsigned long long ref_clk_period_ns;
> +	struct pwm_waveform clk_gate_wf =3D { }, cnv_wf =3D { };
> +	unsigned long long period_cycles;

u64?=20

> +	int ret, clk_en_time;
> +	u32 rem;
> +
> +	if (freq <=3D 0 || freq > ltc->ref_clk_rate)
> +		return -EINVAL;
> +
> +	ref_clk_period_ns =3D DIV_ROUND_UP(NSEC_PER_SEC, ltc->ref_clk_rate);
> +
> +	cnv_wf.duty_length_ns =3D ref_clk_period_ns;
> +
> +	/*
> +	 * The goal here is that the PWM is configured with a minimal period not
> +	 * less than 1 / freq (with freq measured in Hz).
> +	 *
> +	 * When a period P (measured in ns) is passed to pwm_apply_state(), the
> +	 * actually implemented period is:
> +	 *
> +	 *      round_down(P * R / NSEC_PER_SEC) / R
> +	 *
> +	 * (measured in s) with R =3D ltc->ref_clk_rate. So we have:
> +	 *
> +	 *        round_down(P * R / NSEC_PER_SEC) / R =E2=89=A5 1 / freq
> +	 *      =E2=9F=BA round_down(P * R / NSEC_PER_SEC) =E2=89=A5 R / freq
> +	 *
> +	 * With the LHS being integer this is equivalent to:
> +	 *
> +	 *        round_down(P * R / NSEC_PER_SEC) =E2=89=A5 round_up(R / freq)
> +	 *      =E2=9F=BA P * R / NSEC_PER_SEC =E2=89=A5 round_up(R / freq)
> +	 *      =E2=9F=BA P =E2=89=A5 round_up(R / freq) * NSEC_PER_SEC / R
> +	 */
> +
> +	cnv_wf.period_length_ns =3D
> +		div_u64_rem((u64)DIV_ROUND_UP(ltc->ref_clk_rate, freq) * NSEC_PER_SEC,
> +			    ltc->ref_clk_rate, &rem);
> +	if (rem)
> +		cnv_wf.period_length_ns +=3D 1;

cnv_wf.period_length_ns =3D DIV64_U64_ROUND_UP((u64)DIV_ROUND_UP(ltc->ref_c=
lk_rate, freq) * NSEC_PER_SEC,
					     ltc->ref_clk_rate);

and drop rem?

> +
> +	/* Gate the active period of the clock (see page 10-13 for both LTC's) =
*/
> +	if (ltc->lane_mode =3D=3D TWO_LANES)
> +		clk_en_time =3D DIV_ROUND_UP_ULL(ltc->device_info->resolution, 4);
> +	else
> +		clk_en_time =3D DIV_ROUND_UP_ULL(ltc->device_info->resolution, 2);
> +
> +	clk_gate_wf.duty_length_ns =3D ref_clk_period_ns * clk_en_time;
> +	clk_gate_wf.duty_offset_ns =3D LTC2387_T_FIRSTCLK_NS;
> +
> +	if (cnv_wf.period_length_ns < clk_gate_wf.duty_length_ns)
> +		cnv_wf.period_length_ns =3D clk_gate_wf.duty_length_ns + ref_clk_perio=
d_ns;
> +
> +	clk_gate_wf.period_length_ns =3D cnv_wf.period_length_ns;
> +
> +	if (clk_gate_wf.duty_offset_ns >=3D clk_gate_wf.period_length_ns)
> +		div64_u64_rem(clk_gate_wf.duty_offset_ns,
> +			      clk_gate_wf.period_length_ns,
> +			      &clk_gate_wf.duty_offset_ns);
> +
> +	ret =3D pwm_set_waveform_might_sleep(ltc->cnv, &cnv_wf, false);
> +	if (ret < 0)
> +		return ret;

There is an implementation gap in the pwm core. The issue is that an
inverted flag from devicetree is ignored. (This is just a note here,
it's on my todo list.) So there are surprises if that flag is used in
the device tree.

> +	ret =3D pwm_set_waveform_might_sleep(ltc->clk_gate, &clk_gate_wf, false=
);
> +	if (ret < 0)
> +		return ret;
> +
> +	period_cycles =3D mul_u64_u32_div(cnv_wf.period_length_ns,
> +					ltc->ref_clk_rate, NSEC_PER_SEC);
> +	if (!period_cycles)
> +		return -EINVAL;
> +
> +	ltc->sampling_freq =3D DIV_ROUND_CLOSEST_ULL(ltc->ref_clk_rate,
> +						   period_cycles);
> +
> +	return 0;
> +}
> +
> +static int ltc2387_setup(struct iio_dev *indio_dev)
> +{
> +	struct ltc2387_dev *ltc =3D iio_priv(indio_dev);
> +	struct device *dev =3D indio_dev->dev.parent;
> +
> +	if (device_property_present(dev, "adi,use-two-lanes"))
> +		ltc->lane_mode =3D TWO_LANES;
> +
> +	return ltc2387_set_sampling_freq(ltc, 15 * MHz);
> +}
> +
> +static int ltc2387_read_raw(struct iio_dev *indio_dev,
> +			    const struct iio_chan_spec *chan,
> +			    int *val, int *val2, long info)
> +{
> +	struct ltc2387_dev *ltc =3D iio_priv(indio_dev);
> +
> +	switch (info) {
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		*val =3D ltc->sampling_freq;
> +		return IIO_VAL_INT;
> +	case IIO_CHAN_INFO_SCALE:
> +		/* Referred to the SMA input, so divided by the front-end gain. */
> +		*val =3D ltc->vref_mv * 2 * 1000;
> +		*val2 =3D ltc->gain_milli << chan->scan_type.realbits;
> +		return IIO_VAL_FRACTIONAL;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int ltc2387_write_raw(struct iio_dev *indio_dev,
> +			     struct iio_chan_spec const *chan,
> +			     int val, int val2, long info)
> +{
> +	struct ltc2387_dev *ltc =3D iio_priv(indio_dev);
> +
> +	switch (info) {
> +	case IIO_CHAN_INFO_SAMP_FREQ:
> +		return ltc2387_set_sampling_freq(ltc, val);
> +
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static void ltc2387_pwm_disable(void *data)
> +{
> +	pwm_disable(data);
> +}
> +
> +static void ltc2387_regulator_disable(void *data)
> +{
> +	regulator_disable(data);
> +}
> +
> +static void ltc2387_clk_disable(void *data)
> +{
> +	clk_disable_unprepare(data);
> +}
> +
> +static const struct iio_info ltc2387_info =3D {
> +	.read_raw =3D ltc2387_read_raw,
> +	.write_raw =3D ltc2387_write_raw,
> +};
> +
> +static const struct of_device_id ltc2387_of_match[] =3D {
> +	{
> +		.compatible =3D "lltc,ltc2387-16",
> +		.data =3D &ltc2387_infos[ID_LTC2387_16]
> +	}, {
> +		.compatible =3D "lltc,ltc2387-16-x4",
> +		.data =3D &ltc2387_infos[ID_LTC2387_16_X4]
> +	}, {
> +		.compatible =3D "lltc,ltc2387-18",
> +		.data =3D &ltc2387_infos[ID_LTC2387_18]
> +	}, {
> +		.compatible =3D "lltc,ltc2387-18-x4",
> +		.data =3D &ltc2387_infos[ID_LTC2387_18_X4]
> +	}, {
> +		.compatible =3D "adi,adaq23875",
> +		.data =3D &ltc2387_infos[ID_ADAQ23875]
> +	}, {
> +		.compatible =3D "adi,adaq23876",
> +		.data =3D &ltc2387_infos[ID_ADAQ23876]
> +	}, {
> +		.compatible =3D "adi,adaq23878",
> +		.data =3D &ltc2387_infos[ID_ADAQ23878]
> +	},
> +	{}

{ } is more common than {}

> +};
> +MODULE_DEVICE_TABLE(of, ltc2387_of_match);
> +
> +static int ltc2387_probe(struct platform_device *pdev)
> +{
> +	struct iio_dev			*indio_dev;
> +	struct ltc2387_dev		*ltc;
> +	int				ret;
> +
> +	indio_dev =3D devm_iio_device_alloc(&pdev->dev, sizeof(*ltc));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	ltc =3D iio_priv(indio_dev);
> +
> +	ltc->vref =3D devm_regulator_get_optional(&pdev->dev, "vref");
> +	if (!IS_ERR(ltc->vref)) {
> +		ret =3D regulator_enable(ltc->vref);
> +		if (ret) {
> +			dev_err(&pdev->dev, "Can't enable vref regulator\n");
> +			return ret;
> +		}
> +		ret =3D regulator_get_voltage(ltc->vref);
> +		if (ret < 0)
> +			return ret;
> +
> +		ltc->vref_mv =3D ret / 1000;
> +		ret =3D devm_add_action_or_reset(&pdev->dev,
> +					       ltc2387_regulator_disable,
> +					       ltc->vref);
> +		if (ret)
> +			return ret;
> +	} else {
> +		if (PTR_ERR(ltc->vref) !=3D -ENODEV)
> +			return PTR_ERR(ltc->vref);
> +
> +		ltc->vref_mv =3D LTC2387_VREF; /* Internal vref is used */
> +	}
> +
> +	ltc->ref_clk =3D devm_clk_get(&pdev->dev, NULL);
> +	if (IS_ERR(ltc->ref_clk))
> +		return PTR_ERR(ltc->ref_clk);
> +
> +	ret =3D clk_prepare_enable(ltc->ref_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, ltc2387_clk_disable,
> +				       ltc->ref_clk);
> +	if (ret)
> +		return ret;
> +	ltc->ref_clk_rate =3D clk_get_rate(ltc->ref_clk);
> +
> +	ltc->clk_gate =3D devm_pwm_get(&pdev->dev, "clk_gate");
> +	if (IS_ERR(ltc->clk_gate))
> +		return PTR_ERR(ltc->clk_gate);
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, ltc2387_pwm_disable,
> +				       ltc->clk_gate);
> +	if (ret)
> +		return ret;
> +
> +	ltc->cnv =3D devm_pwm_get(&pdev->dev, "cnv");
> +	if (IS_ERR(ltc->cnv))
> +		return PTR_ERR(ltc->cnv);
> +
> +	ret =3D devm_add_action_or_reset(&pdev->dev, ltc2387_pwm_disable,
> +				       ltc->cnv);
> +

No empty line between assignment and error checking please.

> +	if (ret)
> +		return ret;
> +
> +	ltc->device_info =3D device_get_match_data(&pdev->dev);
> +	if (!ltc->device_info)
> +		return -EINVAL;
> +
> +	ltc->gain_milli =3D ltc->device_info->default_gain_milli;
> +	device_property_read_u32(&pdev->dev, "adi,gain-milli", &ltc->gain_milli=
);
> +	if (!ltc->gain_milli)
> +		return dev_err_probe(&pdev->dev, -EINVAL,
> +				     "adi,gain-milli must be nonzero\n");
> +
> +	indio_dev->channels =3D ltc->device_info->channels;
> +	indio_dev->num_channels =3D ltc->device_info->num_channels;
> +	indio_dev->dev.parent =3D &pdev->dev;
> +	indio_dev->name =3D ltc->device_info->name;
> +	indio_dev->info =3D &ltc2387_info;
> +
> +	ltc->back =3D devm_iio_backend_get(&pdev->dev, NULL);
> +	if (IS_ERR(ltc->back))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(ltc->back),
> +				     "failed to get IIO backend\n");
> +
> +	ret =3D devm_iio_backend_request_buffer(&pdev->dev, ltc->back, indio_de=
v);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_iio_backend_enable(&pdev->dev, ltc->back);
> +	if (ret)
> +		return ret;
> +
> +	/* axi_ltc2387 has a single capture channel carrying every scan element=
=2E */
> +	ret =3D iio_backend_chan_enable(ltc->back, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D ltc2387_setup(indio_dev);
> +	if (ret < 0) {
> +		dev_err(&pdev->dev, "\nltc2387 setup failed\n");
> +		return ret;
> +	}
> +
> +	return devm_iio_device_register(&pdev->dev, indio_dev);
> +}
> +
> +static struct platform_driver ltc2387_driver =3D {
> +	.probe          =3D ltc2387_probe,
> +	.driver         =3D {
> +		.name   =3D "ltc2387",
> +		.of_match_table =3D ltc2387_of_match,
> +	},
> +};

Aligning =3D in struct initializers typically diverges over time (or
results in patches that have to touch more lines than semantically
necessary). Here the alignment is broken from the start which makes it
pointless in my opinion. If you ask me, just use a single space before
each =3D.


--6zzszq7qhgjcq2rv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsWkOwACgkQj4D7WH0S
/k5N/Qf/X0/H2uvzWK3pB0wfSb4FIPMxIYMb6XOCg6T3lk2OwSMGT0EIaFTGnir0
RzTjHGzfj2ccNI/UsEfpngW9KHqzTp5+OHgZUDN0b2klZMDIwNMZvkHB10Ovcrhv
tRGnp7W6GNlZJK1mRf0xf6rzKLUuCzhTe1E1fhhRM+zODRemns8pbY8ecUD+0oEF
2Ze/aHOno5f/gBqwzw0+R09+SsNrw2joWW4KO+sHRSWfazJ64Sf0b7hzNFBczJvz
+cEyb71/qV4SVW6w+ZEmOWx3pv/KfRoc3WW0U8Rsr6NOBCUohdGeEjy7U2V8rQHJ
PNVx473PkApEcXxWThw6b8tFBRW0DQ==
=1q13
-----END PGP SIGNATURE-----

--6zzszq7qhgjcq2rv--
