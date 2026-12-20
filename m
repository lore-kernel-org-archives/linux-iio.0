Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794009;
	b=Ih5JkeLvqfjf8afwAZAvIxgplFc15EwCiVgwHfCpsd5RHVekVMl5+g+tLkcxFNIhGGbT
	 GGCAcRoZI0DOZmj6cUX4G8MlSlT+VNxgdliFQl0mYfJ5BWlSwMlkFwJ+tobG03u7fFPjP
	 jJleb+lA73uAHbrPmdc+opLW+P6G93qksbIp9TwjpdlZ5zT4sqLjTu/bAcQkRJ2IyvrYZ
	 nr85bpoZUaMImMR8H5aGZKPvoHBEdAkW+jT1qgOUvfB07fpMu7KJWqg2DSCIcpWA5tSXU
	 NiAt6gmYvxvDwv/uHOya56fEBrKTQkwSF26amoJ+BWgaE5NZTmBXxAaYSYTeDD95xGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794009;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+gByUBYOCwGlE/Xaj1i9u5QaqQpZJrdyYIH5S40tP6I=;
	b=pHkz49Tu9Ww2X99eU1gd8LiPdf0v/uzOWhlT3f61m3T/NIP8+qxvSRwaUgGSfYT/RIhG
	 Uwbs1mB1iln5VfFT0tdSkV1czBD5+pXZ5YvTXyBEtsTFBu9Qtc5LaDAktvRdGPoHGQLQ9
	 MlzgKV564mZQqgCHPA6iaiZRHcrfl42WDcHIIw8PjkHGbyKd5jGof+fTyFTjM8nc3i3IK
	 9/WBUE3VOS4aGKYrPlf0J+oJAOSjIPth5stWAm4bX7iceFZrHUw/PKf8/92bmq2rXmR4r
	 SNzinNboBobW+rvJsZoYxf9UONYUiusGSkDXoYO5Pxuab9TJBk+Vz+At+kQQE5MGorA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDXBvY1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10858606A31A;
	Sun, 20 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDXBvY1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278AD1F000D9;
	Sun, 20 Dec 2026 19:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794008;
	bh=+gByUBYOCwGlE/Xaj1i9u5QaqQpZJrdyYIH5S40tP6I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UDXBvY1GKLLGiz5WhCjRC5PQqh3XYXYIJ1gx+DmSuoS37cGlzdZHy8eCuxLzJjjda
	 Kifv5I2UE7cXhcQM3jzGaisOnLRdJSNddtwmvzK9oMjgMsXMoFK2sTEp1xgMTg7N4k
	 Ai2rw3itqqGGY4iY1ZxqZFrdzFmgL7ZXYYgnhxQL5Vo7geI1HvsrqfBl9gwVRPZTJu
	 70Zu15IiV9WfCwawIc3ZDmZ5PLJFvnYwIBPtcXEm+ev6pDty+aexvL7Hhus8Cing2n
	 p5ETBp9mZMVZLvXzAOQD4yQ6XY29PZUKObd8l1x7EY5sOd9u84nrLYiM9zt6ZQLIBE
	 zW48dGwMGB/Nw==
Date: Sun, 20 Dec 2026 19:13:16 +0000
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
Subject: Re: [PATCH v2 11/18] iio: adc: s2mpg10-meter: add accumulated
 energy channels
Message-ID: <20261220191316.55c3bcaa@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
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

On Thu, 17 Dec 2026 22:34:12 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Expose the PMIC's hardware power accumulators as buffered-only
> IIO_ENERGY scan elements, accumulated from the time the buffer is
> enabled.
>=20
> A delayed work latches the accumulators halfway through the 20-bit
> sample counter to prevent overflow. Because the PMIC sample clock can
> be several percent off nominal (-5.9 % to +7.7 % measured across six
> PMICs on Pixel 6/6 Pro), derive the sample period from the sample
> counter and elapsed monotonic time between snapshots instead of the
> nominal sampling frequency.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>


> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index eb75d273d805..0c4624e4f1cc 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

> @@ -176,7 +201,8 @@ struct s2mpg10_meter {
>  	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
>  	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
>  	u8 hw_int_rate;
> -	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
> +	/* Record layout: see s2mpg10_meter_cur_base() */

Can that comment go back to earlier patch. Not obvious why it comes in
now.  Also with a mix of channel sizes, using IIO_DECLARE_BUFFER_WITH_TS()
isn't that obviously correct. May not make sense to use it at all,
but at minimum I'd put some comments here.


> +	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, 3 * S2MPG10_METER_NUM_SLOTS);
>  };

