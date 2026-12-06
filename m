Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599860;
	b=RT+SBKBKaN/+pBePaFMMzRBEnKB7w6jS5zTjMpwg5B1DNJa4bpB5UOzHZ8lZqyyTDUp1
	 PtUbbnGlTsdGR8MasSe4oekCB3Zs5fQBzttu/nsYsRQUGY7ffJB6fVm3ZC1E3NLoKGKpU
	 BUqbGdrSz0prhPOyfzSIicKVnNO2hnEp0hBd2USG2o39PXhNwon2M92QCRwZPK+vtoO+k
	 lSNHeCbx/n5ehX17ov8awMOuWRU5AhNz7LJaQtfSEprPqlxyXFa8Z5+gjYedJfekMXj++
	 GLgn/awslsx9kKLcYsWIFuTgLBZRIudOu5syDIj333H6YdtsAd+GDozbYFo0DVyIoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iwR7rT37+9m6U2Nu/SUP7kX57yFLmqvp5ihF4dtavz8=;
	b=Iob48rFMPBz+tqQxdh/WFJk3E7wn/mh3yxx7IvfyLyPtuZRPc1raGQQKTUhTu2GbrhIC
	 q4awGXFlSV4HJZ4KAN7hWK/LOxyet8v7jGcVAgW8EP7LQxwCMMHbFHaOxqdTLG940fuMz
	 lqQSXFccan1kCN7sIH/CGe4FbxErc51XzdomGmtYPCX4wVepmp7OsdpYPZsc4pZmzv7wt
	 5NfUyYeJlQgHZivSogdwJIY0enZCulbvNDy1X2TLaYWyCFoVDA685GVZTOItaJuXAgAo8
	 kkpJLInKtOS+cQa5zAI0iu5TwZK38UHdOw5B1aV5Cs2hSgkAiRhVKMG64YifxkWplKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKNrVy7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABF9606A31F;
	Sun,  6 Dec 2026 23:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKNrVy7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0741E1F0092B;
	Sun,  6 Dec 2026 23:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599860;
	bh=iwR7rT37+9m6U2Nu/SUP7kX57yFLmqvp5ihF4dtavz8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KKNrVy7zrnkYcAhb0ZHyN97NSVVYzrUQwmVVGdNxkwS/5GwCAihOXGq1XZg7oh8VD
	 qqT7PtpxHGhb433zkC9miifsfPVAmAMfrod5GCZyCuCZKOcXrCAj9A9PFx6cPw+b75
	 EmEnhUsa5wDwitwlV9L1HzkI0i4rnt+db1gqz1NE3hdL7H87ARiGwszSb5qAUQ83iR
	 xh91x8LQp/ecEtV8Rs38rcFEHYYgGZgMi6LgTwrp2vMsAwYuvovCGdBxl4SpHEBCb8
	 sW8PqhzHiZYP8Ehq7Ccvm9eDPV3vCj4OdVSSp8l9Z/J/Ode6P7hklyqBqhr5sIj/b6
	 2JxX/uovgIa2Q==
Date: Sun, 6 Dec 2026 23:30:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Arnav Kapoor <kapoorarnav43@gmail.com>,
 linux@analog.com, linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: ad7779: reject sampling frequencies below
 1 kHz
Message-ID: <20261206233054.1587a99a@jic23-hlaptop>
In-Reply-To: <20261205095252.18-1-shxzhaosr@163.com>
References: <20261205010555.77-1-shxzhaosr@163.com>
	<20261205095252.18-1-shxzhaosr@163.com>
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

On Sat,  5 Dec 2026 17:52:52 +0800
Shirong Zhao <shxzhaosr@163.com> wrote:

> ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
> HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only upper
> bounds are validated; there is no lower bound.  Writing a
> sampling_frequency between 0 and 999 to the attribute therefore makes
> freq_khz 0 and the following division raises a divide error in the kernel:
> 
>   dec  = div / freq_khz;
>   frac = div % freq_khz;
> 
> iio_write_channel_info() passes the parsed integer straight to
> write_raw(), so writing the attribute can trigger this.  The driver
> computes the divisor in whole kHz, so reject anything smaller than
> HZ_PER_KHZ up front.
> 
> Fixes: c9a3f8c7bfcb ("drivers: iio: adc: add support for ad777x family")
> Cc: stable@vger.kernel.org
> Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Hi,

A few process things.

1. Slow down.  Enthusiasm is good but it is better to wait a while before
   sending a new version so that you can gather the feedback of multiple
   reviewers.

2. Don't send a new version in reply to an older one. New thread every time.
   This avoids making life difficult for tooling and the humans who might otherwise
   get confused by the threading.

Patch looks fine to me, but I'm going to leave it on the list a few days
to let others look before I pick it up.

Thanks,

Jonathan


> ---
> v3:
> - Rephrase the trigger: IIO writable attributes are mode 0200, so drop the
>   "unprivileged" wording.
> - Give "the driver computes the divisor in whole kHz" as the reason for the
>   1 kHz lower bound instead of claiming a hardware limit.
> - Add Reviewed-by from Arnav Kapoor.
> ---
>  drivers/iio/adc/ad7779.c | 4 ++++
>  1 file changed, 4 insertions(+)
> ---
>  drivers/iio/adc/ad7779.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/adc/ad7779.c b/drivers/iio/adc/ad7779.c
> index 79fb38d..537c281 100644
> --- a/drivers/iio/adc/ad7779.c
> +++ b/drivers/iio/adc/ad7779.c
> @@ -278,6 +278,10 @@ static int ad7779_set_sampling_frequency(struct ad7779_state *st,
>  	if (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
>  		return -EINVAL;
>  
> +	/* freq_khz is a divisor below; it is zero for sampling_freq < 1 kHz */
> +	if (sampling_freq < HZ_PER_KHZ)
> +		return -EINVAL;
> +
>  	div = AD7779_HIGHPOWER_DIV;
>  
>  	freq_khz = sampling_freq / HZ_PER_KHZ;

