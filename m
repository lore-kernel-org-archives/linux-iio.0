Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739153;
	b=ZvUtGVf+MWuYyqEQpYb11HHyzDTJcdvzU+OTP69kJ8F2U1NPr7SEEsoUGA0fpxQ2vD7R
	 ptIV0pdh9KBOP2xj2ceM5O9W3Gb+YKGS/mhgyNFQrx75c2dxH77lQpoViYcaJgqzH3JEj
	 +zvoMD30nJNfpbNmLbDoJasb5Jwy62ktJdhZl8gR8qaLARS2OkFbna46cxzY0VSvwkTbH
	 Ko8Dfi9znhs54sN2kVdb67R9GkRHISKK37h5AdK63zW+q7NQ4ewu8AMALwEjHfYIzudC1
	 MA1p07u5xWiiogEZLlI5ej12+nVk4yFm9HCC2iJJhTXjkfeCmktuGx/VUHTNdmfOPeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739153;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DYSdj+jFcOId90dT3gYqx68HzvbJxj8VXEX0Fc12RTM=;
	b=RXC2RkziW0UoDQkAotXXDB+dpTlMoc6JE5Mm8yB8tqyrQg4CyhQVLAJYW7Z86AxPOuWZ
	 Xp1hTDFFy8/uNNZysNNbdrce7LDMLkHsSQCOWq1H9vAtfQ7LQMFnL6raGg++ya6oqkTGw
	 zdJr2xX53DS5WxRtqRgHLxQmdoswuB3N46OnFKvzeezKZtCbH8PxXnITyO/6dCRguxPGG
	 yqTQL+qOu8VCK119ZP/lGf2XTmkRhRBBs59rfZqbmbqnzK9zyu3lgndRAC81alIflmEX5
	 lKKI7ymQrIkgUde0C9ge7qLyIcWPTMr7NB5K+vkMMPFCwic0wzc12kzfxOl9YgJMc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpR5aNpb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920F6606A68A;
	Thu, 31 Dec 2026 17:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpR5aNpb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0637F1F000D0;
	Thu, 31 Dec 2026 17:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739153;
	bh=DYSdj+jFcOId90dT3gYqx68HzvbJxj8VXEX0Fc12RTM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bpR5aNpbyTsXVSmoA/baW+qpvxpnLC/F+ce0oa72bQEvzxarMgFG2L6EPcMSVw0Yq
	 5Y8KskLdWMkgYD/sFJ2AYHCezYaxdo0ndy6PKhV4iFzChS8rxnfo2byiJtCD+KcHM9
	 uun4vvLNvlIt5UeuBGDEGVyh/AuPHRaRdjjm03WPPYeHin+kz8osGBASJQn9+mdqPp
	 Z1r3VcI4vBplMKA6VhKxV3vvfFrHQHBbUOIUrYpyaRv9sqkeA9x3qvaYWhjYGRm+/D
	 heGQvwIgIaK8MuKJidZKKzkR20RS34IjeWe3/M8/Gw7BpNxrSEvKjr8f51Toefl/0R
	 U7novnacHkI7g==
Date: Thu, 31 Dec 2026 17:45:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Salah Triki <salah.triki@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: hi8435: propagate SPI read errors before
 decoding values
Message-ID: <20261231174546.00a3205f@jic23-hlaptop>
In-Reply-To: <20261229232106.42575-1-salah.triki@gmail.com>
References: <20261229232106.42575-1-salah.triki@gmail.com>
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

On Wed, 30 Dec 2026 00:21:06 +0100
Salah Triki <salah.triki@gmail.com> wrote:

> Avoid writing uninitialized data into *val when spi_write_then_read() fails
> in hi8435_readw() and hi8435_readl(), and return the error code directly.
> 
> Fixes: 72aa29ce0a59 ("iio: adc: hi8435: Holt HI-8435 threshold detector")
> Signed-off-by: Salah Triki <salah.triki@gmail.com>

It is indeed passing on garbage and we should change that, but what is the
effect of this bug?  Far as I can tell nothing as all reads are into
local buffers and only return of a negative they all get dropped unused.

So probably just drop the fixes tag.

> ---
>  drivers/iio/adc/hi8435.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/hi8435.c b/drivers/iio/adc/hi8435.c
> index 9fa63de4b9ca..c0c07db412dc 100644
> --- a/drivers/iio/adc/hi8435.c
> +++ b/drivers/iio/adc/hi8435.c
> @@ -62,9 +62,12 @@ static int hi8435_readw(struct hi8435_priv *priv, u8 reg, u16 *val)
>  
>  	reg |= HI8435_READ_OPCODE;
>  	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 2);
> +	if (ret < 0)
> +		return ret;
> +
>  	*val = be16_to_cpu(be_val);
>  
> -	return ret;
> +	return 0;
>  }
>  
>  static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
> @@ -74,9 +77,12 @@ static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
>  
>  	reg |= HI8435_READ_OPCODE;
>  	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 4);
> +	if (ret < 0)
> +		return ret;
> +
>  	*val = be32_to_cpu(be_val);
>  
> -	return ret;
> +	return 0;
>  }
>  
>  static int hi8435_writeb(struct hi8435_priv *priv, u8 reg, u8 val)

