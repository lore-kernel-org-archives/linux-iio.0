Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205658;
	b=0cUY+XyraMOZdeFxvcCjyJSkKJPcfMOxsfxLWohXT0WDZSl4Zl3hZCVjAMnGXGwKMDAh
	 FLx+KI2oCjraw/1GJxOFgGe1Md3s5hGFh+nDxG9E54El51M+yNHGRAnXLHd6ooRIqDKZX
	 7r6t5RAXifs4mujUOtHOioPW74zbJOs1Gh7l7J2Fu5Gv9grCkcJvDqJSGU/8GD79eltVR
	 IhGZIrahQ63w4NJHxHc8O/SFixXBsf7tQu7eWP+S9OXBVG4DTEzOg6AYlie9D0Xv+QCT/
	 a+3TnjjEXW4tipv/WpTlXkWgR+uq2SqnEoUDSHfeWApcJWisfrKaJaUOzA7hCsaXxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e3QdlIbxUPqu4gOeMF+JETLzIP4acuVTk3622fykoec=;
	b=ve06WC2j5ObDYKUfaglwt76CrrApRhYnKXD6LUMEc5Xuw6+5iMAmUotVv8YQGW0FVwk6
	 /xulF5vfIgEV9z09d09p1LSNtTc4jB3DmhHy5vMuybBYCJSPpSEP7bYCj0Lsdxe78cTMn
	 7qGBOVqXypa/gFf+um2CRdaaoDCbfIqScyvnHxe8/dDtYe4r2YSmPjmbgmxEz/24aFp/A
	 SSgMU8RU8AHGZYNy6PdYuwVo8UObw3bliYWqiA35Aq9EAvRNLI5ZCYMdtEo7YiZKwy8PU
	 ITM0AgLWwDF+lUqf/8W/0EQhPNs0cSbHKcGx7RBbpayZte/7T/lcsURhSPLkhlmitDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNwcv36H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58A9606A31D;
	Sun, 13 Dec 2026 23:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNwcv36H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53B771F00936;
	Sun, 13 Dec 2026 23:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205658;
	bh=e3QdlIbxUPqu4gOeMF+JETLzIP4acuVTk3622fykoec=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BNwcv36H/3eQJS9XtWaYppwifsg7X3jHuK3FZgHnRxjhc5F90ziMOznfZHEtuDCK0
	 xV7OFq/hL6UIXizeBPoVZKaiB6rx+xcLmXQ4OiWCA2LpkRPdPoUlfB7UojYvr3Oi5p
	 qxmwvyjKgZpOXdFvm14/cNqsIes/cEk4kaDtHmDsvZaBzEH0g/CDvgKFZruKAb7m1W
	 giPx1B5VLKNgaTSf/k4TLCsJewEV//bBTrUPk7mEilmlXwmUYdS4g6Dv3BRB7UZBXB
	 EXnw8h2yNR2pu1pw4n3tZY2rUvw2aClgZD5YiIM/8Df8k2a2swU87NfLqlangAHs0H
	 v42BZo0wo0SJw==
Date: Sun, 13 Dec 2026 23:47:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Message-ID: <20261213234732.41342c2a@jic23-hlaptop>
In-Reply-To: <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
	<20261214-isg5320a-v5-2-de5c0b012d65@gmail.com>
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

On Mon, 14 Dec 2026 00:40:51 +0300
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
I'm curious, why no support for control of the thresholds?


> diff --git a/drivers/iio/proximity/isg5320a.c b/drivers/iio/proximity/isg=
5320a.c
> new file mode 100644
> index 00000000000..caff13d886d
> --- /dev/null
> +++ b/drivers/iio/proximity/isg5320a.c


> +/*
> + * No register cache: configuration registers are only written as whole =
bytes
> + * from fixed sequences, never read-modify-written. The only reads are t=
he
> + * threshold registers, once at probe, and status and data registers tha=
t the
> + * chip updates itself.

That makes me wonder, why not control over the thresholds?

> + */
> +static const struct regmap_config isg5320a_regmap_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.max_register =3D ISG5320A_MAX_REG,
> +	.writeable_reg =3D isg5320a_writeable_reg,
> +	.precious_reg =3D isg5320a_precious_reg,
> +	.cache_type =3D REGCACHE_NONE,
> +};







