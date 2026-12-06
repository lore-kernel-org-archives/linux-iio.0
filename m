Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591571;
	b=T2VVceUA7O5BIu68jlnff19HcH5Ztb93uIpQbnbVXXeBbbrS0hNDOOR0EbeyPT6LNkSw
	 0XArc5squGTALh2QpzDxYHLZhYJLyKXMdaENGkYx/y84rDq62Qx1/4rR4B4v0SVKj5v1y
	 B5EFFYvxHIfQHs9PH3I4hQi/vLrPhpZoReCZsNcKXiAPzc/jn8hoKSGGRq+ECR0KO4ZqS
	 +yNeEp4i323ksXjJmUZ9uumSgX8TLQYJwa1OlFCram2n0mZPf4GJTXPipgr9HVKjb+crr
	 KuYkvy6rtwIe7pRrk75QNoiFiDR0jqk8EBC3S2mgo7UAtSfwyjL8CoTlfb+VtrqjlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591571;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dhgQXWB9hpYDx3naE8pXQR8JZzj/j1UgDapQJo0wSrs=;
	b=z1iREN6u229hsDtq1d5DXhe3cyYdGxxNlnamAV0TSKeoHyn1KT9xRhV2wKCLgL+GGXN0
	 uKHzRUMEaBeZ0eXGRWCruK3w1S5SZnZLeurSqVjaQyJdj/5U7cNykpgIzchCZolNrdqis
	 yOH7Hw7tjueBSf9+v6/u4r5fcCVcROwPWOzn8f8QQB9hG9Op6sRJpSdq64/3SUpQgtwym
	 bZ25c7ovqn2bfERgjDdHDw+NLcZRVeqdk//tRwhIOYVWvlAd341Vp7YurcsnB2Kg/gM9+
	 HcpPgAz903dvpDdwyNchNBzN0jKU55/La+zk2PoRELsvamaXb9Guv5dz9rjbAAlQ9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jweGKl5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAB6606A31F;
	Sun,  6 Dec 2026 21:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jweGKl5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA3F1F0092B;
	Sun,  6 Dec 2026 21:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591570;
	bh=dhgQXWB9hpYDx3naE8pXQR8JZzj/j1UgDapQJo0wSrs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jweGKl5Jf5HBY4fECcSKmJDFLeBqqJ1+GIZQ0W+2rbQFoocO4ynY2+DKIEQlsSsRM
	 fZ7swE7hTm/mzd1LZ8qRYIrTJpXsiWNQLdXJb8DLSyWW0OszPeGdZPQREo3ofYJnyi
	 y3fGNyKLdoNai7ZxePYpd5SmgwOZY0hnqVtAB09aie8rJ/Yfq9P30xlczO5V/RiZp1
	 5/DNc/U8PdJ3t6brusNRu4I/mghrOG7zr9yhVBiwoOqX50GLynwEWGYaBWd4X1G5hs
	 NGx6ctXhgHgziAUVslSHZrojnKRn+sxNZT1Bun44HXJchpve22KN1tfD1VLX5VhHS3
	 OF9TMJfAqJ9Ow==
Date: Sun, 6 Dec 2026 21:12:41 +0000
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
Subject: Re: [PATCH 10/18] iio: adc: ad4170-4: Fix lock order inversion with
 IIO direct mode
Message-ID: <20261206211241.219b7dfe@jic23-hlaptop>
In-Reply-To: <20261203-ad419x-release-v1-10-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-10-18578ab50524@analog.com>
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

On Thu, 3 Dec 2026 16:19:50 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> ad4170_read_raw() and ad4170_set_filter_type() take st->lock before
> claiming direct mode, while ad4170_write_raw() and the IIO core claim
> the mode lock first and then take st->lock. A raw read or filter_type
> write racing with a sampling_frequency, calibbias or calibscale write
> can deadlock, each holding one of the two locks.
> 
> Claim direct mode before taking st->lock in both functions.

Switch to the ACQUIRE form for the direct mode claims and this will end up
somewhat simpler.  That does make life a little harder for those backporting
a long way, but it gives us nicer code going forwards so I'd prefer we
just deal with backports separately as needed.

> 
> Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---
>  drivers/iio/adc/ad4170-4.c | 19 +++++++++++--------
>  1 file changed, 11 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index 25a47fae9ebb..419bef6e16e7 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -882,10 +882,10 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
>  	 * filter_fs value affects the ODR (sampling_frequency), changing the
>  	 * filter may lead to a change in the sampling frequency.
>  	 */
> -	scoped_guard(mutex, &st->lock) {
> -		if (!iio_device_claim_direct(indio_dev))
> -			return -EBUSY;
> +	if (!iio_device_claim_direct(indio_dev))
> +		return -EBUSY;

		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
		if (IIO_DEV_ACQUIRE_FAILED(claim))
			return -EBUSY;

>  
> +	scoped_guard(mutex, &st->lock) {
Make this a guard()

>  		if (val == AD4170_SINC5_AVG || val == AD4170_SINC3)
>  			setup->filter_fs = clamp(setup->filter_fs,
>  						 AD4170_SINC3_MIN_FS,
> @@ -900,8 +900,8 @@ static int ad4170_set_filter_type(struct iio_dev *indio_dev,
>  					    filter_type_conf);
>  
>  		ret = ad4170_write_channel_setup(st, chan->address, false);
Then you can return directly here.

> -		iio_device_release_direct(indio_dev);
>  	}
> +	iio_device_release_direct(indio_dev);
>  
>  	return ret;
>  }
> @@ -1290,15 +1290,18 @@ static int ad4170_read_raw(struct iio_dev *indio_dev,
>  	unsigned int pga, fs_idx;
>  	int ret;
>  
> -	guard(mutex)(&st->lock);
> -	switch (info) {
> -	case IIO_CHAN_INFO_RAW:
> +	if (info == IIO_CHAN_INFO_RAW) {
>  		if (!iio_device_claim_direct(indio_dev))
>  			return -EBUSY;

Same as above. Combine the ordering fixes with an ACQUIRE() for the direct mode.

>  
> -		ret = ad4170_read_sample(indio_dev, chan, val);
> +		scoped_guard(mutex, &st->lock)
> +			ret = ad4170_read_sample(indio_dev, chan, val);
>  		iio_device_release_direct(indio_dev);
>  		return ret;
> +	}
> +
> +	guard(mutex)(&st->lock);
> +	switch (info) {
>  	case IIO_CHAN_INFO_SCALE:
>  		pga = FIELD_GET(AD4170_AFE_PGA_GAIN_MSK, setup->afe);
>  		switch (chan->type) {
> 

