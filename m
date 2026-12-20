Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798866;
	b=Y9MBv6rcIlTU+pj+miy+nZ9bSTFiJkubaKYkolCsbbpDymz8HctFnFZsisB6Gzm/je1O
	 F0cWOcQK7jXKiYvsXOHG648KgQ68ih0NRI6n05mPTnIIwC3SysgaB7ZvzTftAlWl4K8Fi
	 D/XcP84DmqHZy61jz1sB5mMYeAov0r3Rbywq67DMGg2JKeo5v0efMSc2M6wgbGme/o4WY
	 iTdwknDlZI9EnBcB0owyBCnKAyP/dasHbxAibrPgQENTKiJomE+UuglQtPohUCIXLnw7w
	 XD4w8grtg6n85k9269RKVop1dlnjT+hyhU+MYZuFmvjPwgAFkCdRawJRZvYpxOjostw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sf2PQsGzz5300AZENjgOK90RwyNRA1TYdxEWeYx2KM8=;
	b=5NuPdvWr+VnYp74x9Gm4+LTfAHeg1PgVZKGeyoMHQnKOteNx0vnm580g52bZiPNjDlo5
	 fsv3gYzXOUDCKt3jDnwU9D4WKVKsyOTaFmMYCZLuBHxxyud/xW7sLAn+qyOyrELIzOoSP
	 9nIRhdF5oncwmTtoYZmnPsyDIUGcsF3UrkwEVPLqHVJdlhgo2g3C9p89s2MdJvc7A1jeW
	 75Uq6YOD1vTYKkIsTA2R2ULF4PZ66q5XgDlTG6zSpjkgkfgOwrXGySCcxtJNxWPZOY78m
	 UnyHyx5GZx+96B9g+1R2/MKBuLlMZPzQ4JhtHZtE44/0c9+X/FpqaCetswM01TafmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0fuJrVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2D3606A31A;
	Sun, 20 Dec 2026 20:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0fuJrVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2531F000D9;
	Sun, 20 Dec 2026 20:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798866;
	bh=sf2PQsGzz5300AZENjgOK90RwyNRA1TYdxEWeYx2KM8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J0fuJrVOeLl+erYwg/X+FjKKufkO7C2PxqCBIFnXHid0vUwXtsVWDOIT6ypwWVb+y
	 odYxtZNlBdNyviJv7KnBX+e/idRIG0DfAZDve3YDtK8dru6k+epQ8EaIKTKIeqgF4m
	 rQQgyFXHkpKom+wXzgKb12/usBPyim10iGHiFITmBByTrEFLeebd8DTeNWzVgEoJV4
	 xtt/ZPQCfnfbMXoEUOwUsRTNIlimGlKFqHCDUVf3rBdOeBJb2EH+YAaN/ig3uo4TZx
	 6Ruym/X0t4qjrMi1pzZw6o9coaoToWSYFvQO3nuPVEv2OIQgUyBGA/r+9WNfMaFVmW
	 vyF0K/4kQ5a2w==
Date: Sun, 20 Dec 2026 20:34:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Alisa-Dariana Roman
 <alisa.roman@analog.com>, linux@analog.com, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7192: reject sampling frequencies the
 divider cannot represent
Message-ID: <20261220203417.419f14fc@jic23-hlaptop>
In-Reply-To: <88475940-1db0-4697-81dd-7c6f3f80456d@kernel.org>
References: <20261217180020.486449-1-vineet789thakran@gmail.com>
	<88475940-1db0-4697-81dd-7c6f3f80456d@kernel.org>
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

On Fri, 18 Dec 2026 09:51:02 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 17-Dec-26 19:00, Vineet Thakran wrote:
> > __ad7192_write_raw() computes the divider for sampling_frequency as
> > 
> > 	div = st->fclk / (val * ad7192_get_f_order(st) * 1024);
> > 
> > with val a user supplied int. The product is an int, so a large val makes
> > it wrap. For f_order 1, writing 4194304 wraps it to exactly 0 and the
> > division by zero oopses; f_order 4 does the same for 1048576. A wrapped
> > product that lands in a valid range makes the driver accept a bogus
> > frequency instead, for example 4199104 or -4189504 both select a divider
> > of 1. Negative values were never rejected either, only 0 was.
> > 
> > A divider of at least 1 needs val * f_order * 1024 <= fclk, so any val
> > above fclk / 1024 is invalid anyway. Reject val <= 0 and val > fclk / 1024
> > before multiplying. f_order is at most 19, so the product then stays far
> > below INT_MAX and every value that was accepted before without overflow
> > gives the same divider as before.
> > 
> > Fixes: a13e831fcaa7 ("staging: iio: ad7192: implement IIO_CHAN_INFO_SAMP_FREQ")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> > ---  
> 
> Makes sense.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied to the fixes-togreg-for-7.5 branch of iio.git.

Thanks,

Jonathan
