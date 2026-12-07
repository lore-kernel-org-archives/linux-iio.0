Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603113;
	b=lXhtVzURGXa5lynhKeD43Ot0P65gXvUMnMbj8C3V5rWtdYqWsPY1WUK/XqCh4Gq1bHAS
	 VJLj3x8pEnnnxI6CL0NlKxAg2b5tYO8Rm7nq8aHini/KpIXXHr1OmnONsMQUcTuCduDo7
	 ZPjKqysUoelXVuqlt7zq7EJmjIq7/1vlEtAtrUHD0GijuwDsKGyL56tAD+ymNtKP8IIMq
	 gTNCxTeGzVc1Yyp23bfkq0tPqDKTSiWYzfIhQNMWhr8MRFGVUf6XBTV3SbM0iCuY4rZQG
	 MQZaRLrt9LJgTzd3+ercLD57WOEPmzwKLlpsf3izKAMjIUzFUnzgYf2v1INzAQ7MzLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QdXJi36WhBecNmXxIfQTDXEOuktxuleVuFwPfqNum1U=;
	b=YyuGVzx6c41eV6imZOCRz5nqaC3j6GhlUOxYuUnS8/6YqQYQ0hi1Ir2ddd4JJ/hpO3Z6
	 G2F21R1VdFeiKbHX41XyvLDoFqpkLfSMBXxgiR9AMGBw2Rnh4ytgfg0ifQuP2LiXoqZ1f
	 7h7s83fEMpGn0hk7za1VMoJTShb0t7tUtTy065ox2wfYDATwrZu8RrRVwHlhsnA0U+RgB
	 JWGJjfZSSmWmHSZYD982nbNKCsJcXnbP8u0+3EAZidoRGxByOhV8/S7Y5dXcBVPSrTB+U
	 dEj3xQ9P+N4VKQoe6oT67NdslZFiv87dIUG99qz0FCtpPBiwbfpEK8OR4AnV6lV5vUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZszTZlEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F10606A31F;
	Mon,  7 Dec 2026 00:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZszTZlEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0E81F00936;
	Mon,  7 Dec 2026 00:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603113;
	bh=QdXJi36WhBecNmXxIfQTDXEOuktxuleVuFwPfqNum1U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZszTZlEeocWlQwiYY6OPFAcrKaBP+oFR+LzLu7MNgFf5OT8mSBCSWlfwOFNX2BEa/
	 prsrX9UCeoopVi+ElvNlmxe8psEmtiw1IOkVGyuoRVD4HAK+dIdnYZvmyfBusptT+j
	 1GVHBhxKFGUAqP5+yLmJrLJz0b/B60N3Hx8vWz7aCfRlWBeZfv1O1mhHMGxNv0u8SU
	 XS716UeuqPRDsZ5RaA0/KydwQQaH0RoJn+u5GWUHPFag96gZ9UqQR29Dp0PueDPL5o
	 wxoz3jI22s3D8R4XLqTkCOOkdTYbNSpwM+EZS7f8CuqqedqEnCdi3cFLKsyJ9c9XSu
	 OGDU85DN5C4nw==
Date: Mon, 7 Dec 2026 00:25:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, David Lechner <dlechner@baylibre.com>, Eddie
 James <eajames@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Lucas
 Stankus <lucas.p.stankus@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux@analog.com, linux-doc@vger.kernel.org, linux-iio@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v4 7/7] iio: pressure: dps310: add debugfs register
 access
Message-ID: <20261207002506.50e81a46@jic23-hlaptop>
In-Reply-To: <20261206100326.45569-8-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
	<20261206100326.45569-8-zoone.rupert@gmail.com>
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

On Sun,  6 Dec 2026 12:03:26 +0200
Rupesh Majhi <zoone.rupert@gmail.com> wrote:

> Expose the registers through direct_reg_access with the core regmap
> helper, so the configuration and status registers can be looked at
> through the driver's regmap instead of around it on the bus.
>=20
> The access is not serialised with the driver beyond the regmap lock.
> Reading INT_STS or a result register clears what the driver waits for,
> as it would on the bus.
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>

Whilst completely unrelated to this patch (I think!)
https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.=
com

reflects a possible problem. Take a look (I haven't!)

J
> ---
>  drivers/iio/pressure/dps310.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
> index 74d4111b5e29..ae132c188c9c 100644
> --- a/drivers/iio/pressure/dps310.c
> +++ b/drivers/iio/pressure/dps310.c
> @@ -1557,6 +1557,7 @@ static const struct iio_info dps310_info =3D {
>  	.write_raw =3D dps310_write_raw,
>  	.hwfifo_set_watermark =3D dps310_hwfifo_set_watermark,
>  	.hwfifo_flush_to_buffer =3D dps310_hwfifo_flush,
> +	.debugfs_reg_access =3D iio_access_debugfs_regmap_reg,
>  };
> =20
>  static int dps310_probe(struct i2c_client *client)

