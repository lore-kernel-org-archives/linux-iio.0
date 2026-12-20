Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797891;
	b=Ni+1ryidBPn5KpKrpL1Ro7tMqlJCGNmVxq2VE2FhB0o11dlxRNdUOKYJdMojoHc9IfQs
	 ZpKj3vZnN754+At6cgM05Z0xDDYloVYiUqbd1zMrpnQBXXKOiUc6lNAdTePmOtr4ylx3J
	 ZNbYydRCP34faFJIeE4d0WKO/jnJBOjuhvOCtCudS7mFsHJEUkBw8Xn2iSF9/ODzMWguW
	 dQc8v8iCeYUA0W3fdaH2IpvsMF72mtO28HcXwfgQ3uRwQt+IAA/+uQkwPaa8fLm8pPPdd
	 VnnLu7rUBlXcxt+qpkqcjlp4WwiH122G3Q+nuby6AsEU/yS2sfsF7734bUmE04QMS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zsi4Ku4WDZuTFFtQIgIOspajm+D4jd7/Vf3PPHv5h68=;
	b=Yw/lxehXDTd3Xy0PCWvULnrgkUu7owNiQM6q+VdBA13pE9RsR+G6CJW3yfKf2HsCrBhe
	 8W3yNi0kO5oZFqUjGwgkCepI78Dv/fR8i3wsu7JTJ5q0IQpglbM2cuvDHjHwJL3Oh1HuQ
	 i/hZObOIQqiU8WP950a8wtwo8x+6uP1NUmjs9yNAdJE3yKia0iLp/goq0Vd1n+LKESaea
	 B1y6RgSH3WT8Kwv1uHb1O/rvguri+SBsfVJ+fY16eK1AFEpuoXSSF73Qru4t3ogftWBXB
	 5bOlZXABvj+10PMS1Xk6mHZyRxP0AGMweXoCtR3G51MdkYhTADz/pt5e2vPDDtU4SWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ0HFpLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D6C606A31A;
	Sun, 20 Dec 2026 20:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ0HFpLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC74D1F000D9;
	Sun, 20 Dec 2026 20:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797891;
	bh=zsi4Ku4WDZuTFFtQIgIOspajm+D4jd7/Vf3PPHv5h68=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iZ0HFpLIoHgIp/DU8DwD3HMAUxATDfAzjm2Tr7MN251tzy/PQnztxSU4O1qU+fPMP
	 p40Sl5hgBMtPWfh1YVSPnP5to5q6xYV8OnC4HXzspJcrG71Dnel+T6EfAOaNh2pVaW
	 ZwgzFrZbXxemlav6f6bEVW9Cpqlq0DVYczWq8kXY6udw28lssB2obFlPjfDkr5OHuj
	 YW0XD71dvahJTp1n3sfI4K6TpU5cF7sUsXMqD9yb3Y39AWQ4ixNorZH3Ewf94x5ooF
	 vhRIsD+yI8JBgDpT5avp93P4KyrDuEXNoqN425agoxf6mOJJehbAmx3qsLhCLIQcin
	 wSD/1I9jHI/hg==
Date: Sun, 20 Dec 2026 20:17:58 +0000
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
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Fabio
 Forni <development@redaril.me>
Subject: Re: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info
 structure
Message-ID: <20261220201758.2560acb6@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:14 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Move S2MPG10-specific regulator inputs, external rail names, register
> addresses and DSM trim offset into a chip info structure matched via OF
> or platform device ID data, preparing the driver for additional S2MPG
> variants.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

In my ideal world, this would have been rolled into all the earlier patches=
 rather
than changing lines only recently introduced, but in practice it is fairly =
compact
so I don't mind that much.

> ---
>  drivers/iio/adc/s2mpg10-meter.c | 89 +++++++++++++++++++++++++++++------=
------
>  1 file changed, 64 insertions(+), 25 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 0a3fc465315f..b92e9c3ac076 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

> @@ -1561,12 +1588,23 @@ static int s2mpg10_meter_build_channels(struct s2=
mpg10_meter *st,
> =20
>  static int s2mpg10_meter_probe(struct platform_device *pdev)
>  {
> +	const struct s2mpg10_meter_info *info;
>  	struct device *dev =3D &pdev->dev;
>  	struct iio_dev *indio_dev;
>  	struct s2mpg10_meter *st;
>  	struct regmap *regmap;
>  	int ret;
> =20
> +	info =3D device_get_match_data(dev);
> +	if (!info) {
> +		const struct platform_device_id *id =3D platform_get_device_id(pdev);
> +
> +		if (id)
> +			info =3D (const struct s2mpg10_meter_info *)id->driver_data;
> +	}

https://lore.kernel.org/all/20261128-iio_rescale_platform_ids-v2-1-4c35f16c=
4f77@redaril.me/
should proved helpful once it lands.

+CC Fabio.

> +	if (!info)
> +		return -ENODEV;
> +

