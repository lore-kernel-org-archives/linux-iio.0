Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697491;
	b=jCy72Wmmb2cSbg+Rlf7SJ5G2QOhKEJbULSBWVqYD2i6ZPSyVWHGQaK2UpnCro2/4OIqc
	 2uHD7+ENO5+KPrmkn/WYLohZN/yHJUEaRSBOi8Fk2HOYZBYZTzIGrb8Lf5bZ96Tv4cn0d
	 kKW4puW5koaFiPhYQxs2s6wgrBMjGeEVoJvxCULK7nC1BucIRAplHE7PSeeh8wKRHKJpc
	 ziHDEXxHzHKhpoHkDSEwtcqhc9CC2oSzeRhvqzgNaxFvr5t8lcCu6rPlqvzrCZuC5scmT
	 PqfPjwfpzJoAjrg3xf3s1ibG7Whs8IMGlvaRn0Nl5phpZiYx4Eg380/mP6FfwfXqA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697491;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jg/OjQGCkBMlizPcYe/BBWihiU/gGZryNmDhlkPa5R4=;
	b=w034OcuTJc8Z/tXyPfKC8bEBsQKTINwQhrbQ3kCTwKlvzApf2RPND1SJkK6sVHWItKV2
	 o4MH2VSunPkvsL2NAqsV247hEAik0ErfSUzWBQPeZ94zQ5SqlJjTMfGDaawF1OHA/SGVG
	 TTBgZk7XGhNig+yxmivvEJSNj1KNFpdiMiFdo1GF2PqQerKMI+030X9UiUmA6z9Cnn615
	 L9oQGGuiYJUpcPsEkAGIs8kNvknkAO+0RJzOiMUntJRIV14bVSqmHMy9UMYOvZsvR6T1N
	 k/ebcepsqyeloqqLO6cDLSAzXaEKaGiY3h7cCP40jWpOoynkTrxg2uF+HDlnluBUA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMAbLUkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59128606A31D;
	Tue,  8 Dec 2026 02:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMAbLUkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E391F0092B;
	Tue,  8 Dec 2026 02:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697490;
	bh=jg/OjQGCkBMlizPcYe/BBWihiU/gGZryNmDhlkPa5R4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lMAbLUkBKSxRZYXN8gHT+k4n8v3yks5AssT1i4zUBhKzMVozXc7WA9KNmqFWe+joG
	 8wCa3ZR2Dq6YipdFroMzONLCYdZhYZyWcCEaxO0GrtGQW50REQo02BzJik86nh8upt
	 m15T+KYDbUUynz/QbjM16ZfBpXg1Bhv3QVQR/4vx973q7a7hgspHxNVKDwWG7w34UD
	 AKjMXjL/uhM82d0YWuU/44aA8OrFM29rrAypFS5lyr4NsyRUkjizwzkE81LdsSIdcr
	 prZLxkmU7AV6P2jlG8vo45J5dJZEI5bK8gXrJl+PzjtVGSjAmm5sgO9PJ4Wii2N8BB
	 riPssKWjAN/WQ==
Date: Tue, 8 Dec 2026 02:38:02 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, Stefan
 =?UTF-8?B?QnLDvG5z?= <stefan.bruens@rwth-aachen.de>, Arnav Kapoor
 <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v2 2/2] iio: adc: ina2xx: Avoid negative sync poll delay
Message-ID: <20261208023802.23326589@jic23-hlaptop>
In-Reply-To: <20261207141441.7488-3-yuti@eastwillow.dev>
References: <20261207141441.7488-1-yuti@eastwillow.dev>
	<20261207141441.7488-3-yuti@eastwillow.dev>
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

On Mon,  7 Dec 2026 22:14:41 +0800
Yu-Ti Kuo <yuti@eastwillow.dev> wrote:

> On INA219 with synchronous readout, 84 us shunt and 84 us bus
> integration times give a 168 us sampling period. Subtracting the fixed
> 200 us early-polling margin makes sampling_us -32, which sign-extends
> to u64 in timespec64_add_ns() and hangs kthread_stop() on buffer
> disable.
> 
> Halve sampling_us when the period is 200 us or less so polling starts
> halfway through conversion with a positive sleep on non-sleeping I2C
> buses. Keep the fixed 200 us margin above 200 us, as halving longer
> periods would wake early, over-poll I2C, and risk unverified side
> effects on other INA2xx chips.

This seems like a reasonable explanation now, thanks.
I have nothing to add to the review Andy did already for patch 1.

> 
> Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
> ---
> Tested on Orange Pi 5 Plus (RK3588) with TI INA219AID (84 us shunt +
> 84 us bus, sync) over i2c-gpio (100 kHz) and i2c-rk3x (400 kHz).
> 
>  drivers/iio/adc/ina2xx-adc.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
> index 9df5452c4471..ff08d0a60781 100644
> --- a/drivers/iio/adc/ina2xx-adc.c
> +++ b/drivers/iio/adc/ina2xx-adc.c
> @@ -806,8 +806,17 @@ static int ina2xx_capture_thread(void *data)
>  	 * Poll a bit faster than the chip internal Fs, in case
>  	 * we wish to sync with the conversion ready flag.
>  	 */
> -	if (!chip->allow_async_readout)
> -		sampling_us -= 200;
> +	if (!chip->allow_async_readout) {
> +		if (sampling_us > 200) {
> +			sampling_us -= 200;
> +		} else {
> +			/*
> +			 * Poll from half the period when <= 200 us to stay
> +			 * ahead of conversion ready with a positive sleep.
> +			 */
> +			sampling_us /= 2;
> +		}
> +	}
>  
>  	ktime_get_ts64(&next);
>  

