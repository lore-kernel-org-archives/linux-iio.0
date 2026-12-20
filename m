Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784307;
	b=ZFKY5Oe3/Q/ZA1aKbFe7TPXu6A1YcHQGtEajoZhGdhCmGlUdhRlAe96r2P8xfp3Fc5ZR
	 AG1xaSumew1nDzE1DLZvdRlmXnYmtKL5SPFMBkX1ZHgK2B2DA7qOd42b4AhK73ds/wVx7
	 Uwhiy9d6vtEMuxBl9KIkGT0FlRLXhzTXUid+Ys324QMAaVFXvruvkzISwrGUZA/F+IEBJ
	 01d9jHp+lsVvt/RnCeGnEG5tHwFtBZAV4QtwgCz/gM+BYS4wFBSKIGufRDpgbpcIJX3ba
	 OuCrV8vleWCcACUkJWuwj649ydGeFo8f3Nif0xXHf1+XqgkLEjUvRCxTP6+cEB8xoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdd9t9o1E1LsgQo3N7XrZ6FVRnvJBxVa+qb6e2vVZ8E=;
	b=3NMdXzClheIV1mpgsl2mfpxu2rnGxW65DQ3xWJz1cqzTU4L3VPzp4+t849Eh4zqHOZk/
	 8CRXNYFYJi5J3gliTiGKbBT+YFZ81Xh4A8byZp8IDmiTjikXsrBJV9xh6uTHO39elw6yD
	 FA1ldf2fJwns0eXU6iVc+8OTUfAKzsANKke/nGwnH1JZo6+VT/QGQK9v0oGhAah+hYTST
	 B2psx85oMRulS4GaAoA8C5Af/WYrQPZ715Vi3TDpgMJoWh/bNg1cfIZooEriKs1YVilzY
	 /gIctEnCKDOOIWV+jMTB0QuAhcGqu3yLmH1GkRmhX+lFj9GBX34yv3hmltp8Ho/q98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAdgRsN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE840606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAdgRsN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94181F000D9;
	Sun, 20 Dec 2026 16:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784307;
	bh=qdd9t9o1E1LsgQo3N7XrZ6FVRnvJBxVa+qb6e2vVZ8E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XAdgRsN54VWonFOXsq9fhwP3srM0rYMkrYD2t11GPj7m/H2Gzufdb1Ra/tJfvaX3P
	 k1Oc4yYWsY9nvUFmGIH1zQjisLnvyv5/cOVkv10M346+9KfBzHmfMmu/7Cv7dtnDpW
	 kFlX7wozXGOJe6DxLEoAgyL+ULwukSlFS7kDPRWMlmLJBZwOLRZXNJ9H8EzUPl60Ao
	 uQOTKxVgA03Ztk2heNFOD8SoMYT6GoOAQqD9uNRRJ48+sJZxdGJjYAEnac9IQec/nx
	 oiEHkmgWhRzf9Qd6hmCbHlImmBVG4ZARVMyOMUVpmxpfELwImHi8m91TNt2N/cQuw3
	 PMyvh04sDptXw==
Date: Sun, 20 Dec 2026 16:31:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Kevin Tsai
 <ktsai@capellamicro.com>, linux-iio@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 2/3] iio: light: cm36651: use
 devm_regulator_get_enable()
Message-ID: <20261220163139.34475f5d@jic23-hlaptop>
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-2-b00a80ef4864@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
	<20261218-iio-devm-regulator-get-enable-v1-2-b00a80ef4864@bootlin.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 10:17:46 +0100
Paul Louvel <paul.louvel@bootlin.com> wrote:

> The VLED regulator is only needed while the device is bound and the
> driver does not use its handle after probe. Use
> devm_regulator_get_enable() to manage the supply for the device lifetime
> and remove the explicit disable calls.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> ---
>  drivers/iio/light/cm36651.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iio/light/cm36651.c b/drivers/iio/light/cm36651.c
> index 6ebd8ce4ca12..7d0931184bdb 100644
> --- a/drivers/iio/light/cm36651.c
> +++ b/drivers/iio/light/cm36651.c

>  
> @@ -650,7 +643,7 @@ static int cm36651_probe(struct i2c_client *client)
>  	if (IS_ERR(cm36651->ps_client)) {
>  		dev_err(&client->dev, "%s: new i2c device failed\n", __func__);
>  		ret = PTR_ERR(cm36651->ps_client);
> -		goto error_disable_reg;
> +		return ret;

		return PTR_ERR()

you could use dev_err_probe() if you like as well.


>  	}
>  
>  	cm36651->ara_client = i2c_new_dummy_device(client->adapter, CM36651_ARA);
> @@ -695,8 +688,6 @@ static int cm36651_probe(struct i2c_client *client)
>  	i2c_unregister_device(cm36651->ara_client);
>  error_i2c_unregister_ps:
>  	i2c_unregister_device(cm36651->ps_client);
> -error_disable_reg:
> -	regulator_disable(cm36651->vled_reg);
>  	return ret;
>  }

