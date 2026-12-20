Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771205;
	b=bt0irvaZZdcFtb7QTcPrqGShLKRMVNjOgTUlXdW+zY6CKrnyYJwKDZRzpxY4QocaxlRa
	 dbUhGsVd7A30N9p61xtZvd4+iUmECBs3Xy4b5fK/HCBEvt5xrBsK/ssxldI290mCxSzI2
	 lYWDXbRYGoTBYM7BxRd4zaFX0TC9q2YBvZ11uoGAeohGLaBPEAEMpU7dz5tC/CFAMLenn
	 vnW5h70iPPS+Qx1u9JTzLiMpd8aWbKP24kLUeRbXUaW0jPC8NLpMhKT0q7xfPaL2c+Mfy
	 tRwI5dErrRnBuoB5n2BZVAnnxydwm0fVugvajDJqE0APaR7ggxlmgW5EiRD9z6xjiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C07t7L27iYIN4d+VP6Vie8EMZikoudE91xJ+MHgxgjg=;
	b=hT/6pJDC1Qiclrl1YC1Mc2hqUf249OQus0dzRK5Nkb8P4gVxvXc672GXAxggRMpgDYGz
	 RWam8AFlovy7VJ36luf2wtRoaDDRDqxQ5q6WarDlK4kaKWyGSsGoWp6eN1u6vkTkbPlaO
	 FrgYZG53+6Uh1DalN6nF5P7v0o52vvbky3X7YhceEQam6DxK352bIkuMkJGfNOgtU3SVk
	 PkpK/HtCjLalbioICVY9+CGHKVmN1M/XR6fH8v7SF0Pd2Sl+rC2s8/cXerii5CZB57smV
	 N9/Ijg6sGXP0WFm0gj5xzF2X3FkSgAXnJDnowq6zNJhhZBd4N8a0/+b76jdozROEUtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsZHIoUZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A099E606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 12:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsZHIoUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6D31F000D9;
	Sun, 20 Dec 2026 12:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771205;
	bh=C07t7L27iYIN4d+VP6Vie8EMZikoudE91xJ+MHgxgjg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VsZHIoUZMqwLmOjImZer46f6ZuNTr9y+8DMk0k9myMWM+HzgsjXyLur7UQnT6W0tc
	 gMKLMAj88Tk4txer44BLtdaXdYlc1P9FPEoDU4/Xt6XaH6FCPNIEEGoObSiIToorH+
	 wkxCNNbyePz0ltRwB2JZND9R8tcfU1il8LfMZbexlmGyp6wI7RYuFNB0QSLW2FJw0f
	 DLCFq8zxMPfIsiEKvAtYmkajdGMGzANPW05c7NXFOXW0qLCBeKi5eRLoTcMld/JQ9x
	 6ebPeJDSSJSde3u/p8Y2cE4wKMXHb0Pyess9Sx7vEEYmfId5IeN2hOeGP8zaO9Sz+G
	 41pTpexjIG8Ww==
Date: Sun, 20 Dec 2026 12:53:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jorge.marques@analog.com, nuno.sa@analog.com,
 Michael.Hennerich@analog.com, dlechner@baylibre.com, andy@kernel.org,
 linux@analog.com
Subject: Re: [PATCH] iio: adc: ad4062: Reject non-power-of-two oversampling
 ratios
Message-ID: <20261220125319.50970478@jic23-hlaptop>
In-Reply-To: <20261220093714.23284-1-me@jakkapong.dev>
References: <20261220093714.23284-1-me@jakkapong.dev>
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

On Sun, 20 Dec 2026 16:37:14 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> AVG_CONFIG register only support the oversampling with the power of 2.
> Reject values for which is_power_of_2() is false so the driver does
> not silently program a different averaging ratio.
> 

So what happens today if another value is programmed? What happens at the
edge conditions?

> Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ad4062.pdf
> 
No blank line here.
> Fixes: d5284402d28f ("iio: adc: Add support for ad4062")

Unless something actually breaks (rather than giving slightly unexpected rounding)
no fixes tag.

I'd have been keen to have this protection in the original driver
that we merged but now we have had code out there a while, I'm less than
certain we want to reject out of range values.  Probably fine to do that
for this driver as it provides oversampling_avail and so hopefully only
values that match were ever written.  Even so, needs a commit message
that talks more specifically about that ABI change.

Thanks,

Jonathan



> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
> ---
>  drivers/iio/adc/ad4062.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/ad4062.c b/drivers/iio/adc/ad4062.c
> index 8dadb978d762c..3c69dbe3a6dc4 100644
> --- a/drivers/iio/adc/ad4062.c
> +++ b/drivers/iio/adc/ad4062.c
> @@ -333,7 +333,7 @@ static int ad4062_set_oversampling_ratio(struct ad4062_state *st, int val, int v
>  	const u32 _min = 1;
>  	int ret;
>  
> -	if (!in_range(val, _min, _max) || val2 != 0)
> +	if (!in_range(val, _min, _max) || val2 != 0 || !is_power_of_2(val))
>  		return -EINVAL;
>  
>  	/* 1 disables oversampling */

