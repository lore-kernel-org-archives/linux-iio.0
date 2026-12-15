Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364091;
	b=Kr/pyu/Lc25l7C4tZvpT5ZXllDdGlmM+vqbdvjfDpYXXPNGaT+Xz0r4nkuurNfsGRf3e
	 m5sejSPfPfditXwOFzggh46+tiaQBjMmLX7c74rszcf8wQb3308kUSmyzNDSr7qn/e/vG
	 CyIwgNBnCCAxIxgOMbxD1q2/u9d3A8sjubt87fKe89CfJxLQr2Qk6MdqPLhIEDCvf21zq
	 CK0Ia55ohj3kthQ+3q0oTZ33gnXMnV1TA5H4nevY/S3bLgFXVU/L7Ppvkcu74OBfuIUYz
	 XDUqhSoI5Qra0kHeRHeGmi68IK+S6Xjp9dBG1m+e5Y4tTdiNvBt9S7SkNMRL4NzOPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GeQxOHQ6W/siBxSZJdfURcVcOvMRB6Yf0p2mUQJXeUg=;
	b=n1z5BlvNXGrmHkHA3Atqpl+AY1u/wXEosiYRCsQnezO6/zoFpWiECqZmTSZ1du82poig
	 QI/vSW2wvxthKCWHNyXSBOY3MK4AmfV+Oru3l6+HHH4IBF0lFS091KoFBWy722oaJdMGu
	 pNepZkN+CfMa/vqGtwb5jHi9Bcz2MoW19p73k+GZxr9i6q61nrUFhw4zbmGvSW8y2m4+M
	 MnD2HEAQPHOSCAWlTjiKI4uac/ii00e5pq/zhceobIqaJK0D+671NPRFiP4Clj+wsM9YR
	 rsDI1kSl5L+0Q+ZRgrWpRc5uAIylp0+LQL6ymcWfT42ZdIzgyRpyegOyl7EvLOe6g3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBXzI0qz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C477A606A31F;
	Tue, 15 Dec 2026 19:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBXzI0qz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305871F01564;
	Tue, 15 Dec 2026 19:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364091;
	bh=GeQxOHQ6W/siBxSZJdfURcVcOvMRB6Yf0p2mUQJXeUg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BBXzI0qzl0BNT/0bE8SO1S6W1JrnUUdIRwcFsciqW4ge2SZzdJ+QNgB5TBPY+tlJb
	 44VApUWG7w+HeHQNBcR6GQS70JtC30p17Uc0kMrm5TpwTB7V2QHuZ+iL3cFyEvGKtP
	 jjLt/ah2TmuREjsoIFNSnnSWLzNv3CnR82Wun1Boip+W5VQ+THfwv+UN2V28sTXbZ6
	 PVvR/WEVrVNSr6ONZHoWq9YR7CQwZpgDerasxB66w0HoxUH+tmfFS1tTzQTaAwA5t9
	 zzOlw0Y7DnMm97TAOXswF+yOszV/nNhNl2T4G5eMUV5MAxO/RhrrOI+HjDvuwOq2A6
	 DWuaixOZHZQBA==
Date: Tue, 15 Dec 2026 19:48:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7779: write the fractional decimation rate
 to SRC_IF
Message-ID: <20261215194803.0ee5b7bc@jic23-hlaptop>
In-Reply-To: <20261207224240.391130-1-kapoorarnav43@gmail.com>
References: <20261207224240.391130-1-kapoorarnav43@gmail.com>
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

On Tue,  8 Dec 2026 04:12:39 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> ad7779_set_sampling_frequency() writes the integer part of the
> decimation rate to SRC_N_MSB/LSB, and then writes the fractional part
> (or zero, for an integer rate) to SRC_N_MSB/LSB again instead of to
> SRC_IF_MSB/LSB. So every sampling frequency change loads N = 0 for an
> integer rate, such as the 8 kHz default (2048 / 8 = 256), or N = the
> fractional part otherwise, and SRC_IF is never written.
> 
> Write the fractional part to SRC_IF_MSB/LSB, as ADI's no-OS driver
> does in ad7779_set_dec_rate().
> 
> Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> ---
> Compile-tested only (W=1, checkpatch --strict clean); I don't have
> AD7779 hardware. The register names (SRC_N = integer part, SRC_IF =
> fractional part) and ADI's no-OS driver agree, but Nuno or Michael,
> could you confirm against the datasheet? I first raised this in review:
> https://lore.kernel.org/all/20261205091856.59696-1-kapoorarnav43@gmail.com/
Whilst this seems fine, I'm waiting on an review from one of the analog
folk as Arnav is asking for here.

Thanks

Jonathan

> 
>  drivers/iio/adc/ad7779.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
> index 53e4a9a19b60..579bc703e36c 100644
> --- a/drivers/iio/adc/ad7779.c
> +++ b/drivers/iio/adc/ad7779.c
> @@ -301,20 +301,20 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
>  		 */
>  		decimal = ((mult_frac(div, KILO, freq_khz) - dec * KILO) << 16)
>  			  / KILO;
> -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
> +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
>  				       FIELD_GET(AD7779_FREQ_MSB_MSK, decimal));
>  		if (ret)
>  			return ret;
> -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
> +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
>  				       FIELD_GET(AD7779_FREQ_LSB_MSK, decimal));
>  		if (ret)
>  			return ret;
>  	} else {
> -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_MSB,
> +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_MSB,
>  				       FIELD_GET(AD7779_FREQ_MSB_MSK, 0x0));
>  		if (ret)
>  			return ret;
> -		ret = ad7779_spi_write(st, AD7779_REG_SRC_N_LSB,
> +		ret = ad7779_spi_write(st, AD7779_REG_SRC_IF_LSB,
>  				       FIELD_GET(AD7779_FREQ_LSB_MSK, 0x0));
>  		if (ret)
>  			return ret;
> 
> base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955

