Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897898;
	b=MKRUGjSIwMRitpVsUT2mvd7Xny6lamtlHJtwuZwflm90qp44DCnZm3A5hM98koKc09A7
	 AurTyXWr05+4oO1HYWU0wa1PsLobdVOmLtMNOi3iLvTP0/+uOT+eDl2Z/aCTG23mGy5cv
	 dpJbN1X6lSxS0qbS2cP61OeMt3iO7oNlEjetbT4wd6923e+qsFCc39xgpKpgI5x4jxAC7
	 0mnw6TeJPM7KFcTbrqqxXWFe3rOxFPJGzvLA7qm/Ou+MuIqYsXB/Y1Cammv8K83GaBgxZ
	 y0cO4oZgQTu9YXw2eX9u2LM8rIQdK2MAk6uWCfiKiFtlbejbqIexEpLWIXQPgF+Q6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BFeJRcV/EO3/ZS5xThgjIshdRhmaSgq2bKA3JGnGnz8=;
	b=GEZaTnDlIlNbHXKZjlUbx4tXuNIfVUjwwZKgAcJYgMM4cTGWAE4X26EMT6QXAjfyK6V/
	 +0SeQZ47F0IE+CMAcsqgxyASwXIupnZRdRZC1m1cSzcD9PDa7fcXZpxGY/G9YyBGGbCm4
	 tl8nCBSBLVTwfYSBlzEbPVD2V2doyyiGNgC22wC1/EPwcne6UDt2UMrA7yySItCHO/h4N
	 jvAjxWuwPojR3M5D5NBb2fcma5zx69arIMwQ4H8FTAdX+qT1JGW0Tk5eamAIRXpWjIoht
	 Iqrjv14TGAZX5zRhI5QsG1zp8883ULRMl+bJwrZHRK03VMrcp+dcVjKbwbCQ/u2M6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGPuPR3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0208606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 13:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGPuPR3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF5B1F000C4;
	Sat,  2 Jan 2027 13:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897898;
	bh=BFeJRcV/EO3/ZS5xThgjIshdRhmaSgq2bKA3JGnGnz8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dGPuPR3Ehq4Cm87BDnf1fvOZbc9CsbpM9Up4d21hdUEaJgL5a8WBCqDAzg5jKkUWi
	 JpzN9wZqc9zUwmHah8Mc/npHIXygoaC8X784ZjIv7ZQLXXLqDmTfS9cCWvIsR2L/3v
	 Wi3zbutW7xE8SE2nGgmsG3Df9X4fA0J24YS/XAVDmWKzCqLg4ePMr/kjO/UkoEsMSX
	 Ad38ScwedyD+52UlZIHaFe1bY7iEuse4yyxfK8yoXIdMASLYE0AVuMhI9ji+ER4cTB
	 Zlf78xnbScKC9Rdbyv5djEsdDHJ2V2j6iFCKoOJyqL9mrHvyplEeTZ3Rbv01YkrBmP
	 eBmdy9UJWAn+g==
Date: Sat, 2 Jan 2027 13:51:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: af8133j: Keep range unchanged on
 write error
Message-ID: <20270102135130.1a096031@jic23-hlaptop>
In-Reply-To: <20270101074557.478-1-liu1298662399@gmail.com>
References: <20270101074557.478-1-liu1298662399@gmail.com>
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

On Fri,  1 Jan 2027 11:45:57 +0400
Jiawen Liu <liu1298662399@gmail.com> wrote:

> If an active AF8133J range write fails, af8133j_set_scale()
> returns an error but still stores the requested range. A later scale
> read can report a range that may not be programmed, and a later
> power-up may apply the failed request.
> 
> Update the stored range only after a successful active write. Keep
> the deferred update while suspended, where no I2C write is made.
> 
> AI helped review and draft the changes. QEMU failed the active write; no
> AF8133J hardware was tested.
> 
> Fixes: 1d8f4b04621f ("iio: magnetometer: add a driver for Voltafield AF8133J magnetometer")
> Reported-by: Jonathan Cameron <Jonathan.Cameron@Huawei.com>
> Link: https://lore.kernel.org/r/20240214170136.00003a22@Huawei.com
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
> 
> diff --git a/drivers/iio/magnetometer/af8133j.c b/drivers/iio/magnetometer/af8133j.c
> index 352f53edad9a..683f4f3c84d8 100644
> --- a/drivers/iio/magnetometer/af8133j.c
> +++ b/drivers/iio/magnetometer/af8133j.c
> @@ -320,7 +320,8 @@ static int af8133j_set_scale(struct af8133j_data *data,
>  
>  	pm_runtime_enable(dev);
>  
> -	data->range = range;
> +	if (!ret)
> +		data->range = range;
>  	return ret;
Trivial but strong preference in IIO code is keep error paths out of line.  Hence.
	if (ret)
		return ret;

	data->range = range;

	return 0;
>  }
>  

