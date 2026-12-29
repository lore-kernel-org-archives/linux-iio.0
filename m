Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=f6v0hbK+YQWIon/G9Nwkntbv8G36fysqqBSTyD39LFklLZ6VKZFja/K6Nrn1GMJxG+QZ
	 ymSI9zq0sM4/FUvl/rjKMXIeXIrpNp4vkV4vSLIJWta5wacRUGtyY9Bm4DA8/GCd0Oi96
	 /Sqa67N78BoQP0+1I7aj5MmO3Vj04hcb/KSeepZO9QKBXY2u/Rjk9VAjNqD/AeBlR/bsS
	 eKiQS4uc08CY5XnLj2qaD/iidjdwvvhE1anBFSDAsMy8DS5+rTct59kf9RRBihZWtir3C
	 7xUkGT6toxVrbmdj+oRW7uPVX3pGaGf0EjVan0GBW+0XRyqgCZWEQUwUT1iiIF7ktPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dhRvBUMETlxHKCyOgPpLkPmJxd9T+WU1AKQBtqMEj08=;
	b=0isafZMT1zyvbZi9Qzcy1HTUqJhlZfkceTvq96vhi1ZCbksK/fQaUjQ0EpUXHhUuxSQV
	 H1z/ZyYNVvNLqD1AEq/6eelRH3qzehh5AKbP8o+k/q86WD7D2OWPVAwVgNcmWNAinNdBG
	 KJm/UnL8pnEHh7HUF3uPVbVNvRbkqwieDT6tDGNQGidfR09bT5r6BLlmLX0b0W2MaxZUy
	 jSk1LSo39VrnGKTEksrUuUUKfxQiamPYRe1+wm5UGsbcIe1qE+fJskUuoVCA+wLIRqU+V
	 WqEEhrit04zegW7POUMj++fEiYk/xomB0CsRRPmLMaEDzsLMk/0t/syuaSaYV6IRm3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4dVYGr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB41606A69A;
	Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4dVYGr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9741F000DE;
	Tue, 29 Dec 2026 20:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575811;
	bh=dhRvBUMETlxHKCyOgPpLkPmJxd9T+WU1AKQBtqMEj08=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=c4dVYGr1Zo6Xfr4Xz+EUXCA7RgjREaVmc0bGVSROmeFMiSMvC2xQnGaSDlLF9Uowt
	 63R9cXMkF4xYqBAMtqNWWHWp8CKfbRQSx7svbbh1o8JVBndxJ8isnKI21woheXuYyH
	 f48fHTv9PlQ4DY1brIFe7QDaWPEAzUte1QyJMLDvAzeV2mFkylwnE+bp8Dz5zNcEUB
	 B0M1KFOC19rI6V5s3djT/Bp4JI/lZqtRhY7aYEAcTgax3+A487zphCJDrU7t9F8Ubq
	 TrkRSZSqXt9Lu59iAW5XiNMNGbbDGbONEajYaYXiAn5QIpY6WssVXVCeh4wFyhFUAE
	 M2/pb1J/h1qgQ==
Date: Tue, 29 Dec 2026 20:23:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno Sa
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Esteban Blanc <eblanc@baylibre.com>,
 linux@analog.com, linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: adc: ad4030: do not divide by a
 zero-rounded PGA gain
Message-ID: <20261229202325.523cee7f@jic23-hlaptop>
In-Reply-To: <20261221094625.69396-3-vineet789thakran@gmail.com>
References: <20261221094625.69396-1-vineet789thakran@gmail.com>
	<20261221094625.69396-3-vineet789thakran@gmail.com>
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

On Mon, 21 Dec 2026 09:46:25 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> ad4030_set_pga() turns the requested gain into a fixed-point divisor
> and divides the reference voltage by it:
> 
> 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
> 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
> 
> The only range check is in_range(gain_nano, 1, ADAQ4616_PGA_GAIN_MAX_NANO),
> which lets very small gains through. With mag_bits = 19 a gain_nano of 1
> gives tmp = DIV_ROUND_CLOSEST_ULL(524288, NANO) = 0, and the division is
> by zero. Architectures that trap an integer division by zero, x86 for
> one, oops on a sysfs write. arm64 silently returns 0.

Sashiko suggests that mag_bits is never 19. It is correct that if so a better
example would pick a value seen in the driver. It is always either 23 or 15
I think.

> 
> Return -EINVAL if the divisor rounds to 0.
> 
> Fixes: 185f7b6cee61 ("iio: adc: ad4030: Add support for ADAQ4216 and ADAQ4224")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Changes in v2 (Andy, Jonathan):
>      - Split the ad7768-1 and ad4030 changes into one patch per driver.
>      - Add Fixes: and Cc: stable.
>     
>     v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
>     
>     No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
>     SPI slave emulation rig for them, so this is a code reading fix with no
>     kernel-level reproduction. The arithmetic was reproduced in a standalone
>     userspace program that uses the kernel's real constants and the
>     DIV_ROUND_CLOSEST macros: built with -fsanitize=undefined it reports
>     "division by zero" for these inputs, and it is clean with the guard added.
>     Gains that did not round to 0 are unaffected.
>     Compile-tested (no new warnings) with the driver and its dependencies
>     enabled; checkpatch --strict is clean.
>     
>     In ad4030, gain_nano = 1 with mag_bits = 19 gives tmp = round(524288 / 1e9) = 0
>     and passes the in_range() check.
> 
>  drivers/iio/adc/ad4030.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
> index d619501290831..7847d6e278b09 100644
> --- a/drivers/iio/adc/ad4030.c
> +++ b/drivers/iio/adc/ad4030.c
> @@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
>  		return -EINVAL;
>  
>  	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
> +	if (!tmp)
> +		return -EINVAL;
> +
>  	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
>  	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
>  				     ARRAY_SIZE(adaq4216_hw_gains_vpv));

