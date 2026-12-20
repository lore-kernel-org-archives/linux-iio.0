Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781663;
	b=I3RbG81Cs2C5g7laDIsxnOEuqYyPmaGlntsV8SojYlACS1DSg/fqw+RmvLJ4Wr9gMacZ
	 TCxvd9MSAmTpCBu+HmmhsmTtSk6vkcTbBF//+aKpJLjBUz9O1Yxf834N2hGCJ70gaYYFU
	 ATh/CUyfSzmx0w8FOCtDPL0zZhNoV0qkqWuEgj9FQtzjwHUsh1g82asHXJyEiPTmDSkl0
	 fG9+epHm9Nmho+RGqq06pv5Pluyct+LOr5Dv1M6RnibMcQnLh8qM4HFFZiANby/leX76q
	 j+vPhMSOKjWOk7e0p7DKzcdVevehHlommfQwbkw02E+dAUgRSTMR/dPne9qkFgtbcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lwe/E9wfOAqXZzzlfjbii0d34mHtm1vjhBuA+I0uRxM=;
	b=Hgmz8eWSbJGj9QGXeIppHZgxc2oNU5X+j9ynfOvrFcHiwiZUA7nElBUvRMKGjbkMS69r
	 0njIOXoKdfXYG0RYLXhQ2zcxonsS9zVDRHIFhX03mNnXIwa2lf5NmZNc5t3yw/5OqxDTw
	 +VM02fZ4GBRww0EGqp2TOMYeXh3op57rDFpiKy1ttfuGkQzwYFFwjRLanofvlt6X2fC2o
	 a7MqhNJC20dGZ3SoEsMD8PfiQLMRLMG0S6GDMNYs4l45rwo8vW9XqEKgh6CtpSdhiSSpi
	 5Fe/oSqzBMOa7Z6PaOKVCydMs71rXFif6ZAWqzhKJQaMLIIByfhqWrKJTOXM4ZM5Qqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdIWdDIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74210606A31A;
	Sun, 20 Dec 2026 15:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdIWdDIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0401F000D9;
	Sun, 20 Dec 2026 15:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781663;
	bh=Lwe/E9wfOAqXZzzlfjbii0d34mHtm1vjhBuA+I0uRxM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gdIWdDImgoKkaCT0Nw3bCPlslE/EPBJo2A+FLjVg5gNXNW/WjcoDqBh0kGHOjdEVp
	 BjEzZJp3y9v9htAk6c71SMLFLu6wfCJgNTMcIQ+ALjUIBwVj6xSXmmvEB8mlR29ldb
	 GCbp1vaUN/YCT/4UX3SqQUstMc/sSfDeMFYdr1hGvm2uofoTPK4xI7KzhPOtXPDqJ+
	 Y9IHBoS+cQ6ackS2xlrxYkVFQoOy3rTCLgwCsb5wa4/w533k6qD8F5x2aQjLEaG2Gx
	 /cBDrzROn4p9p7V15rgkUz3ZVY9kQSg2tEvSCFCi+roe4++cEWzxZhuBpKeRZo2l8x
	 ungj5CjmF0U3Q==
Date: Sun, 20 Dec 2026 15:47:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 08/21] iio: adc: ad4170-4: Fix filter_fs adjustment
 on filter type change
Message-ID: <20261220154731.17921d17@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-8-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-8-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:28 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> Each digital filter has its own FILTER_FS range, so filter_fs has to be
> brought back into range when the filter type changes.
> ad4170_set_filter_type() means to clamp filter_fs but passes val, the
> requested filter type, to clamp(). Filter type values are 0 to 2, below
> both minimums, so the clamp always returns the minimum and writing
> filter_type discards the configured sampling frequency, setting it to
> 500 kSPS or 125 kSPS on AD4170-4.
> 
> Clamp filter_fs, as intended.
> 
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
whilst this one curiously has had not obvious review, it's been there
unchanged since the start so I guess no one found anything wrong with it!

Applied to the testing branch of iio.git.

Note I'm taking these fixes that path both because there are lots of them
and because we want to land the new support on top and it is easier to
do it that way.

If there is a strong reason to rush these in, then shout and I'll queue
the fixes up for after rc1 rather than the merge window after the one that
probably opens today.

Thanks

Jonathan

> ---
>  drivers/iio/adc/ad4170-4.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index d4a7654bb28b..57f6a1c6a063 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -885,10 +885,12 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
>  			return -EBUSY;
>  
>  		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
> -			setup->filter_fs = clamp(val, AD4170_SINC3_MIN_FS,
> +			setup->filter_fs = clamp(setup->filter_fs,
> +						 AD4170_SINC3_MIN_FS,
>  						 AD4170_SINC3_MAX_FS);
>  		else
> -			setup->filter_fs = clamp(val, AD4170_SINC5_MIN_FS,
> +			setup->filter_fs = clamp(setup->filter_fs,
> +						 AD4170_SINC5_MIN_FS,
>  						 AD4170_SINC5_MAX_FS);
>  
>  		setup->filter &= ~AD4170_FILTER_FILTER_TYPE_MSK;
> 

