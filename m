Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722992;
	b=vwIC6Uq/ei7t0Femmj1SQ3mUnwQ7zjoENXsH05rM+4KywcoyoZ6xfpvUXMZVlaijPW+c
	 pgf3dWsN19VH2Hlqy3W2u9WBWEniRUs60stN5aSOc3j0Oo9K7ansDwraR6XOqD5Y9GVTp
	 LG0j+WFkkUs0tTzjjfJEJzMmS/QZdAkvrhNYEt+H4tm/TNEyyb/84hvDG67bBzw9OI/wa
	 ywGmZxrqlokx/XXeBRA2jiwfoq+I40gjT84yXA+w+Tog03NcMRkARJ0GAVs1zN9XFQueR
	 zJiEr4jTQlZ6Q33FpJcFlKoATfAAR9yYuxOMLdTqrUf8QOBRwekzyeqCtu/SGiIuhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722992;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q4vmV+2JcCI950w1h0rcXEtHNVIa9yeDKCFmkS73WXc=;
	b=qBOXcOaEqrNjFi2SoguqKzSr4jXpPUiBRzx1fcPq+S8VrGai48QVc9mOjJXcDRINRqSQ
	 amHjWZ9NgMZHAjfARtPUf/7zC1VERHODloPaLbBgEpl+lBqOJajpqfFha0yJMBTvqdSXS
	 lLZYHgxp6GotupzmmbfeC+DTtMQtmKbiUUqXCauz4CRkzep9Yl4EiqbeOWQfNgaPYq/l4
	 DvGG1mIjGN/ZA2lhN5ujy9poQaozcSgKfRLYd3H+cDmVksko8ap2+6LEF8z3WtW8KbPgT
	 LuFkU8SvAdctaTQCSnjYnpXqagBZ8NfrMBqNIrrSwP4NU4YV4KPCMQjViWacqglSU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGzr5LJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF43F606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGzr5LJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 969581F000DA;
	Thu, 31 Dec 2026 13:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722992;
	bh=Q4vmV+2JcCI950w1h0rcXEtHNVIa9yeDKCFmkS73WXc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TGzr5LJQbnRz9sBvyiNZd1mgxGAFXoitX5Cp+YIvH9IPRSiD6zXgKSpmibS+ap1OD
	 9Qmp5dTkQZLgDvq/tsgJPv9gkE1jFEuOwuoJlHhQlzVyAra40A3NcWk0jTdTtTgklP
	 GoBJMfl2RqFIlj1athcYg6yRl/FWXA629VJqG3/aQ6y/IaKcZoQoWHzJYZ3lUvfh/8
	 k75CAeg52JhbHqIXkv4qfDM4n9Fx0EwAoIxSV1mWb3AAW87MYOSb8FiYKdLUHNFrwO
	 1E5TraTX66Ut+p5fSLjqXYWbZqiqjbDahusobRy2cDCkWryln/JzutWne4gy/GYqPh
	 lBD2hl5TTQ7uA==
Date: Thu, 31 Dec 2026 13:16:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org, Jianping Shen
 <Jianping.Shen@de.bosch.com>
Subject: Re: [PATCH 6/6] iio: imu: smi330: Report the scales in m/s^2 and
 rad/s
Message-ID: <20261231131627.664a3a38@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-7-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-7-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:11 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> The IIO ABI defines the units after applying the scale as m/s^2 for
> acceleration and radians per second for angular velocity. The driver
> reports g and degrees per second instead, which is off by a factor of
> 9.8 and 57.3.
>=20
> Convert the scales, which follow from 16384 LSB/g in the 2 g range and
> 262.144 LSB/dps in the 125 dps range, to the ABI units.
>=20
> This changes the values user space reads from and writes to
> in_accel_scale and in_anglvel_scale.
>=20
> The problem was found, the fix written and the checks done with the
> assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
> claude-opus-5-6), operating as Claude Code under developer supervision
> and review. The values were checked against the data sheet. Build tested
> only, no hardware was available.
>=20
> Fixes: 6f3d8de8886d ("iio: imu: smi330: Add driver")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>

+CC Jianping Shen who wrote this driver.

Same comments on moving the llm text + add a datasheet reference for those
who are looking to check the numbers

Thanks,

Jonathan


> ---
>  drivers/iio/imu/smi330/smi330_core.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/iio/imu/smi330/smi330_core.c b/drivers/iio/imu/smi33=
0/smi330_core.c
> index de9a0ea15..b48751c6a 100644
> --- a/drivers/iio/imu/smi330/smi330_core.c
> +++ b/drivers/iio/imu/smi330/smi330_core.c
> @@ -248,19 +248,21 @@ static const unsigned long smi330_avail_scan_masks[=
] =3D {
>  	0
>  };
> =20
> +/* range / 2^15, converted from g to m/s^2 */
>  static const struct smi330_attributes smi330_accel_scale_attr =3D {
>  	.reg_vals =3D (int[]){ SMI330_ACCEL_RANGE_2G, SMI330_ACCEL_RANGE_4G,
>  			     SMI330_ACCEL_RANGE_8G, SMI330_ACCEL_RANGE_16G },
> -	.vals =3D (int[]){ 0, 61035, 0, 122070, 0, 244140, 0, 488281 },
> +	.vals =3D (int[]){ 0, 598550, 0, 1197101, 0, 2394202, 0, 4788403 },
>  	.len =3D 8,
>  	.type =3D IIO_VAL_INT_PLUS_NANO,
>  	.mask =3D SMI330_CFG_RANGE_MASK
>  };
> =20
> +/* range / 2^15, converted from deg/s to rad/s */
>  static const struct smi330_attributes smi330_gyro_scale_attr =3D {
>  	.reg_vals =3D (int[]){ SMI330_GYRO_RANGE_125, SMI330_GYRO_RANGE_250,
>  			     SMI330_GYRO_RANGE_500 },
> -	.vals =3D (int[]){ 0, 3814697, 0, 7629395, 0, 15258789 },
> +	.vals =3D (int[]){ 0, 66579, 0, 133158, 0, 266316 },
>  	.len =3D 6,
>  	.type =3D IIO_VAL_INT_PLUS_NANO,
>  	.mask =3D SMI330_CFG_RANGE_MASK

