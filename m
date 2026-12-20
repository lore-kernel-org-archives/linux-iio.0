Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784218;
	b=QlsBR+wBegmbbVVMtW08MuyGoh8q3QRcuImjzzNGMxCc0hD1SfN8HfFimHdC8yd80Mck
	 hsR086925wuX2fbvsLTv8yKJPHhz/Z2lp8iL/p+kJt3eCmxz0Q+Tcu4N7iXuR0YoPwiGR
	 CCECB/JeYP/+Ayry1MrvvQeSwGaTQmB+WFloYiOEcbA2/zMbUc1EvhoQGgrV8kcvCjnbg
	 bsYmlfHFwwVmv/GgpW916FKCP/henyV/l78bbkHGOex+pZ2tcP+jc5L2uU0NkJunT1LNJ
	 kOwGXELWAsydSWrKW1e4lskllmhpEEKrl0f4dX0a4zPT19ocLD7uxM8TBMyGrc0fjXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LEkuR/9Ew89L3x5efMZSveJpquYSZ6DpM5y4TyFf5s0=;
	b=cKslSpNgWoy4l4RBvdfTVKM9sNSGrhLI64fGYXM6VuB1L2WI8LYua6Ht+A5mxC7Rq6DP
	 XqE7BJ9bjNENtjRLWPaH2RVQV9DvXr3fEqz+7SZYirClYvAZrOwhBBL8YnfBjMxOiNUSx
	 wJbS42v6F3t52B8btyyJph+ayTNf9yCzvexTNJnWz0ph+NgtBE8uve9mt/16jjjQ2MGhU
	 kKbskEYVu9au59xIViPbdOwAmNTi6GiutH/T4o0XQP72hxrsuoO7AFWiQWcWS1qDYlvAQ
	 l4WVzSN8Bjgl+pbEqF/G41O8pVYmiZpImF31iF6BBRlpjI80t1qXLqaCL0JOxBTXz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIVKyshU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834EF606A337
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIVKyshU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A431F000D9;
	Sun, 20 Dec 2026 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784218;
	bh=LEkuR/9Ew89L3x5efMZSveJpquYSZ6DpM5y4TyFf5s0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gIVKyshULJhWjwaaGdy/EeV13t+p/XG+X0wdDyogE76kLZxLlFY3kt1/mcdvfuq8S
	 YCdWXEN41Biyhqz+yaHBP9WltVUvgr4WCs+OMRUvqGNXqJgzEgbzZLz8Cp/7vcioFo
	 T20IwZW71jf19j5dZ/ROhsLMY9tdNX8GaTwZ/yA0ZKhFlgbkxs/PtOTRHsdLq1Pkoz
	 bC5aHAV6L/aY00KVH7NiGY/743rAzhe2gwxoWBDVrZCOevB/4FRkNP52u+3BYb5VJR
	 xeRwnp0N1svwURUUl2eBv9XxEIW37qtrkZn3ynJWEfD2WatRWUl10arwf3GnhuljqB
	 ifEv5TFhdugDg==
Date: Sun, 20 Dec 2026 16:30:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Kevin Tsai
 <ktsai@capellamicro.com>, linux-iio@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 1/3] iio: dac: ds4424: use devm_regulator_get_enable()
Message-ID: <20261220163009.63e51669@jic23-hlaptop>
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
	<20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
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

On Fri, 18 Dec 2026 10:17:45 +0100
Paul Louvel <paul.louvel@bootlin.com> wrote:

> The VCC regulator is only enabled for the device lifetime and the handle
> is not used after probe. Replace the manual get, enable and disable calls
> with devm_regulator_get_enable() and drop the error cleanup label.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>


>  static void ds4424_remove(struct i2c_client *client)
>  {
>  	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> -	struct ds4424_data *data = iio_priv(indio_dev);
>  
>  	iio_device_unregister(indio_dev);
> -	regulator_disable(data->vcc_reg);
If you fancy adding the devm_iio_device_register()  / drop of remove
entirely for your next version that would be great. No problem if you
want to leave that for someone else!

Thanks,

Jonathan

>  }
>  
>  static const struct i2c_device_id ds4424_id[] = {
> 

