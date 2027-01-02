Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901082;
	b=YKr75K94YeF8udM2K2Kcvv/dBNVpa7a5iXwh8O4J5+NUoI3ZTK0cY7hofkt3bNfXwaD8
	 I7O4A0bdLcQisbuaW0cW9revqqI68fpJb8xdLEBKYCyih/EI9Z9GzIgUjmvrcnEMDAdmd
	 LEPoCNgt5ejpzRNHbCj0r/uhk7JunyIkrsU4Bf8IpmPmpqrm8TTN27d+H3VmHBuuQpfF5
	 cwweeOhiTFj7zAyewDUFrUox2K+f3G3fPHFMunrVcsmkmC/BKx0xvwksucaV/Jo56jzyk
	 P3BetuYeVRs6smkynRBMYqBaXUZg+TCXuZWZ0eoc6NDke4d+tSikx+o/wje4zmJw7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901082;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zXqhdzq52H9/WUpTC5mRLeZl+3N3ZdfNfXiHuju1CuI=;
	b=nOCDT6Pnu1OY2ALKczWWx2RJ8sXrlSPqj69lmTJApdOw07xO7vYe4kF5e/6qoszmGHdw
	 G/E7eKULYdyBtCvTR2PDal9M7a1Uvd3tTHLlY9uVRb0FdzKfL/inRnnenEceZeRwuKv9Z
	 gaJI4nqWDyk/nb+KEmOx8BWZ71p6kut1DUnXpcnL+rzn//eh3e65sizu/n6otbfvbtIxs
	 qJwa/FQqXTFxgVGQStfiak5X3KqbxLosmyYwdQIsW6blrm3Z4zxneG1sViRCK3Ln9URPo
	 xzFBJXqP1M2cnNxO1lYLpiBEk+emsvj4SCp+Sr0WKBJ7ULk+9ky/bdJ+0e5k5v1atGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oi9zkqch;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394B2606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oi9zkqch
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C4B1F000C4;
	Sat,  2 Jan 2027 14:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901082;
	bh=zXqhdzq52H9/WUpTC5mRLeZl+3N3ZdfNfXiHuju1CuI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Oi9zkqchJwvygr282YZ+85mxsiAcVdhxNiEIULLR/9cpY3Pqa+8iiHaTReWSAFZzN
	 s1ETRC18/2E8S29UmY4tu3xV+pM2b3EPTyvSL6dCfPmhC6NcoEyGCGMcD37nQ3Y0f4
	 cEgtrxwDy9n4Dlo8MOc96LF56fEHi0vwGGox+PLJEK/aeDneJ8iT7b2/PbmWOS0TGM
	 NaeP8xVfco4Mk3ADeNkWk0tsK1oH8anIph4JHB88hEr6A/lWFE0HWwlRgpqyYyMWF8
	 Y8c4iRIlj6EqCOH6CqKWG0Xi6edHED2RMA/asBCZmWeXnulXydKQRYNRV3ts7sMq6l
	 i60eLHkaWt/BQ==
Date: Sat, 2 Jan 2027 14:44:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: rmfrfs@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: gyro: fxas21002c: Support the advertised 12.5 Hz
 rate
Message-ID: <20270102144433.24f0114a@jic23-hlaptop>
In-Reply-To: <20270101141439.1713-1-carsonwhite060@gmail.com>
References: <20270101141439.1713-1-carsonwhite060@gmail.com>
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

On Fri,  1 Jan 2027 23:14:38 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> The sampling frequency list includes 12.5 Hz, but the write path
> rejects any fractional part. The read path reports 12 Hz for both
> DR encodings of 12.5 Hz.
> 
> Store the integer and fractional parts in the rate table and use
> both for matching and readback. Keep integer formatting for whole
> rates and continue to accept 12 as an alias for 12.5 Hz so that
> existing users can still select the lowest rate.
> 
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>
Really small thing inline.

This is another one where it would be good to move to read_avail
and avoid duplication of the source of truth for these values.

> ---
> See table 47 of the FXAS21002C data sheet:
> https://www.nxp.com/docs/en/data-sheet/FXAS21002.pdf#page=46
> 
> The KUnit fixture checked the seven advertised rates, both low-rate
> encodings, the legacy 12 request, the 200 Hz default and the filter
> restriction at the lowest rate.
> 
> Coevon helped trace the driver callbacks. Codex assisted with the
> analysis, changes, local tests and write-up. No hardware test.
> 
>  drivers/iio/gyro/fxas21002c_core.c | 62 ++++++++++--------------------
>  1 file changed, 21 insertions(+), 41 deletions(-)
> 
> diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
> index c2feac450..78befe332 100644
> --- a/drivers/iio/gyro/fxas21002c_core.c
> +++ b/drivers/iio/gyro/fxas21002c_core.c

> -static int fxas21002c_odr_set(struct fxas21002c_data *data, int odr)
> +static int fxas21002c_odr_set(struct fxas21002c_data *data, int odr, int micro)
>  {
> -	int odr_bits;
> +	int i;
>  
> -	odr_bits = fxas21002c_odr_value_from_hz(data, odr);
> -	if (odr_bits < 0)
> -		return odr_bits;
> +	for (i = 0; i < ARRAY_SIZE(fxas21002c_odr_values); i++)

	for (unsigned int i = 0; ...

> +		if (fxas21002c_odr_values[i][0] == odr &&
> +		    fxas21002c_odr_values[i][1] == micro)
> +			return fxas21002c_write(data, F_DR, i);
>  
> -	return fxas21002c_write(data, F_DR, odr_bits);
> +	return -EINVAL;
>  }


