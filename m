Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516476;
	b=JYM7NW0yN35SUm7tpUe1j0HvWl7Z26RsvC+cWGH19nVnnStX+xXnosX94sveZHKftktA
	 TYjTPxVmO+NDKBiGSXw+OCQPnUI90JCslLi36fYrzyvTlGJbFvcjdV5ISRXFPrRJi1Wgh
	 BqMnIB0SdJ/ENysi6mRzWpvni70HbJomD57mqFDPhaUj1kXXgu1QyDqeUOvzVtpm4zGjT
	 N2aSElYFly1bbmHaXryuL+F6C2tL+IwWMVvppZiqkEyfmvgMxgO0Zit5POSQ8Y8mDWPK4
	 PMecObTLGas+AG4q8LMsKD1nhUNqdy2lcljHKUV8jeeUO5DgqxxY/WFB1tiJgvxNzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yqJY8dA8ofqenC8NlJB7iWacYrgPLxzJaXRQRJCXsw0=;
	b=SQ/cesKQHnnFYOevIWQQ/2PcpGXvzj5tquf4HqsJ1pcPdo6sRoLX+kiDYcUyfqidkziO
	 Vwjlzwr0auVLXAV6sqyfq7+VyB5xOpeY/+lFbvIZnIIE3aHoCv1zj39Z4ClvBt2ExyA5z
	 VPDt9FWmfamKEgLX5PX9g0tgOMrBWeW5ak5rm0sChs+2gpMOollp1+sf9DcIdpSQLmVBP
	 LW3P0nKzarLR9sKgaZXXqVQgZmDxtuGCS2barLwrZnCOQd2lbA0EYEgJgWV4MCYUtIplw
	 AE9g6wP7nA8LlBw4IiMsPqohAKglOSJQrkRRCZZ8P0iM77ba0g9DuSALYdWxhsXXhcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNVuNKlR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41624606A31F;
	Sun,  6 Dec 2026 00:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNVuNKlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DEBD1F0092B;
	Sun,  6 Dec 2026 00:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516475;
	bh=yqJY8dA8ofqenC8NlJB7iWacYrgPLxzJaXRQRJCXsw0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jNVuNKlRB7/MZ5MJpbKMkx3ljACtlj78lETpc2SgmTPuyvmsJux9e0szTkssj+1Fu
	 BdI2Uxmi+kJ5KL4iCjxM9kOzg2/zHnhiLQffdxJ3dIDKamiR6i9O2DGbqV3Gsx5uf7
	 VS7vE6fef1wdiptfWbPj4LvoSEXnAaksQ2sx3LPljihWXIP7womiyBDJApyPHWzKK7
	 1jSXZw2HeC1Od+P335oavAA/OuMkwlxj7tn5w2+GJN5IDoDbDb9dMJAepgBbaB882O
	 kfNB+aTc0em4pPsgthMskI30xsFXwbkLSIA706nrhtPLzhe/JIX55ccTKFgEWEotMx
	 tXVkwfDqtQG+A==
Date: Sun, 6 Dec 2026 00:21:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Matti Vaittinen
 <matti.vaittinen@fi.rohmeurope.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
Message-ID: <20261206002108.2caa9e4f@jic23-hlaptop>
In-Reply-To: <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
References: <cover.1796049052.git.mazziesaccount@gmail.com>
	<dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 15:39:21 +0200
Matti Vaittinen <matti.vaittinen@linux.dev> wrote:

> From: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> The BD7971x are logically similar to BD7970x. Main difference is the
> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
> BD7971x use 10-bit DAC word.
> 
> The SPI data format differs. The BD7971x requires two least significant
> bits to be zeroes, and carries the DAC word in following 10 bits. The
> channel number is in highest 4 bits.
> 
> Add support for the BD7971x family of DACs.
> 
> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
Trivial stuff only inline.

Thanks,

Jonathan

> ---
>  drivers/iio/dac/rohm-bd79703.c | 91 ++++++++++++++++++++++++++++++++--
>  1 file changed, 87 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iio/dac/rohm-bd79703.c b/drivers/iio/dac/rohm-bd79703.c
> index b6508e1e1c4f..32f283714852 100644
> --- a/drivers/iio/dac/rohm-bd79703.c
> +++ b/drivers/iio/dac/rohm-bd79703.c
> @@ -17,6 +17,8 @@
>  #define BD79703_DAC_BITS 8
>  #define BD79703_REG_OUT_ALL GENMASK(2, 0)
>  
> +#define BD7971X_DAC_BITS 10
> +
>  /*
>   * The BD79703 uses 12-bit SPI commands. First four bits (high bits) define
>   * channel(s) which are operated on, and also the mode. The mode can be to set
> @@ -38,11 +40,27 @@ static const struct regmap_config bd79703_regmap_config = {
>  	.cache_type = REGCACHE_MAPLE,
>  };
>  
> +/* The BD7971X uses 16-bit data transfers. Four high bits define the channel

 /*
  * The BD...

> + * and following 10 bits define the DAC word. Two last bits must be zero.
> + *
> + * Let's try having the 4 channel-bits as an address and following bits as data
> + */
>

> +/*
> + * The BD7971[0,3] have same amount of channels as BD7970[0,3]. Also the SPI

same number of channels

(ever so slightly clearer English).


> + * command number for 'set DAC and output fir channel N' is same, although
> + * bits where the value is placed differ. We can still use the same channel
> + * config and only provide a different regmap config.
> + */
> +static const struct bd7970x_chip_data bd79710_chip_data = {
> +	.name = "bd79710",
> +	.regmap_conf = &bd7971x_regmap_config,
> +	.channels = bd79700_channels,
> +	.num_channels = ARRAY_SIZE(bd79700_channels),
> +	.num_vfs_chan = 0,
> +	.num_bits = BD7971X_DAC_BITS,
> +	.l_shift = 2,
> +};

