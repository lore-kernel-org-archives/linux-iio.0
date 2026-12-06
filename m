Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601345;
	b=GwtkzahrZh2Kp6MLacEXkPuTOGHlI2wYxHlfVBwlGW+hZlVlC/6zQrui8gEP5mRwSih5
	 2jSCCad30crjpBs9R2VphC9ObrAermJ//XZDgRPLk6GHIvbGQYVvffti1oAh8ECOVmrEr
	 kPX5pPY258UGL6tbkFKrRmg2nKnFuBjgPSI1oKBWEP7+Dz5Qrb285JJnhDk39SH1gI1W2
	 5xSNOtJw4vARf5vw9pfqyiSi+mFNhxj8l4i981T+Ni/W4a7+8EaS5V50Jk2cKVYWbJt4n
	 Yx6+oSFElfPYZkemLbTIc9Wc7YUjOG45zz79K+tc1mEn+KbGm+I0WaYyr6j5K/1zv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0WLj6aNrb2DR1sXllbDz67K0BX30y0/op/swL0jN7jc=;
	b=OueZXsufqpxHhKfPaP24KZr8vBilwI04SeZRvF/v7SohY9NFII5went7zYm8qRSfpl0c
	 r9B82ZnI/RJCxl6HyBAGanN+LzpH28ZGvpZTFaQHyqg71CmpWxjGUB9xGfJnMgE2YMu7r
	 3WQ3sjBuOkLNAZYyj6NSenSIvzzt7JLQdmG3+sWVPng2t7SvaugUuQfv0hnGk7GGkiJdO
	 6gDjIvnGlppn+IgssqjLMhAJTB5ggBsXLDeH0uGBkro9hQ1sD1fM+Je1OxYlaDgAq83cH
	 D3gV0FbYLi1lqUC2s3sVWxpY8vg6T4GQO2K4oqv+unAmJQ5l1gldcuwfzQuOCJrI+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6tcK6TQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF77606A31F;
	Sun,  6 Dec 2026 23:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6tcK6TQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FDA1F0092B;
	Sun,  6 Dec 2026 23:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601344;
	bh=0WLj6aNrb2DR1sXllbDz67K0BX30y0/op/swL0jN7jc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J6tcK6TQxd99DFbbmZDU9vomm1n460yw58gH9S17Tloj2o7B0LrAV/XsvSMu2jw0M
	 qKIHLxk9yhO09m4EdII4rKzCvoDgYrzI1LxpjuT1+uZb4xoh0IUXGTDkmUfvqXQ+vh
	 NdFP5Ub4rhupVO5eAE3hUL6mOcTQY3dDWSowSa3wZMPnLDt72qzkP79FkZCr3htyxZ
	 qSLwnAC6lPKWVcF18kRX+HZKLit3yzX80ozMjIPwvp/gMwo4IadXlk3ewmlKOMLCx8
	 rPqTCggUxHMmaO5WgQ81xG1D5j4bCyypxknED83lfFwx27f4gVN1ENrcinLOiZgxcW
	 T9O+qsWzdaRrQ==
Date: Sun, 6 Dec 2026 23:55:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux@analog.com, Marcelo Schmitt
 <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 2/7] staging: iio: impedance-analyzer: ad5933: reject
 frequency code overflow
Message-ID: <20261206235540.304fc958@jic23-hlaptop>
In-Reply-To: <20261205072727.72026-3-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
	<20261205072727.72026-3-punnaysharma805@gmail.com>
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

On Sat,  5 Dec 2026 12:57:22 +0530
Punnay Sharma <punnaysharma805@gmail.com> wrote:

> With a 500 kHz external MCLK, writing 30000 to
> out_altvoltage0_frequency_start succeeds, but the chip starts at about
> 14375 Hz and the attribute reads back 14374.
> out_altvoltage0_frequency_increment has the same problem.

Starting with an example just hides what is going on.  Just state
that the written value is masked to lowest 24 bits but that we don't
check freq 2 ^ 27 / (MCLK / 4) fits.

Otherwise, only the bit about moving code is necessary.

> 
> The start and increment registers are 24 bits. ad5933_set_freq() turns
> the frequency into a code, freq * 2^27 / (MCLK / 4), and writes only
> the low 24 bits, so a bigger code just loses its top bits.
> ad5933_store_frequency() only checks the fixed 100 kHz limit, and with
> an MCLK of 3.2 MHz or less 100 kHz already overflows. The datasheet
> suggests a 500 kHz MCLK for measurements between 100 Hz and 1 kHz.
> 
> Move the conversion into ad5933_freq_to_code() and use it in both
> ad5933_set_freq() and ad5933_store_frequency(), so the check and the
> value sent to the chip use the same math. Return -EINVAL from
> ad5933_store_frequency() when the code doesn't fit in 24 bits.
> 
> Leave the 10 kHz probe default as it is. It also overflows when MCLK
> is 320 kHz or less, but failing probe there would break boards that
> work today.

Can we modify the default in those cases to avoid the overflow?

> 
> Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
> Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
> ---
> 
> Notes:
>     v2: use >= BIT_ULL(24). Fix the example frequency in the message (about
>     14375 Hz, not 14374), and say that the 10 kHz probe default also
>     overflows at 320 kHz or less.
>     
>     Tested in a virtme-ng VM with i2c-stub and a fake 500 kHz "mclk" clock.
>     I have no AD5933 hardware, so this does not check the real output
>     frequency.
>     
>     Before: a write of 30000 to frequency_start returns 0 and reads back
>     14374. A write of 15625 returns 0 and reads back 0.
>     
>     After: both writes fail with -EINVAL, and the register keeps its old
>     value. 15624 still works and reads back 15623. frequency_increment
>     behaves the same. With the internal clock, 100000 works and 100001
>     fails, before and after.
> 
>  drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index bd85cb37ca4b..f675b52eecc4 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -187,6 +187,11 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
>  	return -EAGAIN;
>  }
>  
> +static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
> +{
> +	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
> +}
> +
>  static int ad5933_set_freq(struct ad5933_state *st,
>  			   unsigned int reg, unsigned long freq)
>  {
> @@ -196,7 +201,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
>  		u8 d8[4];
>  	} dat;
>  
> -	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
> +	freqreg = ad5933_freq_to_code(st, freq);
>  
>  	switch (reg) {
>  	case AD5933_REG_FREQ_START:
> @@ -307,6 +312,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
>  	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
>  		return -EINVAL;
>  
> +	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))
> +		return -EINVAL;
> +
>  	if (!iio_device_claim_direct(indio_dev))
>  		return -EBUSY;
>  

