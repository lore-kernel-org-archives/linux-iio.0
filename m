Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930063;
	b=nNNKkMDKyRfDuHRa63f54cV/Bn4Ko91V0/2p5pwUF6G1RhfLlQnt5jbvSUi54vm/P9Zj
	 nQdKFRIE6imv6JG5bKioZ+s9C1d9WiQSTGdG5LReoY7hpEr0rDEks1H8av2cNG5rMrxXB
	 /vzu/Ix8x8PZmbkvIKufg/OXpicBRtegY/geelNxRaHA4mPW7za3UYpQUNNsqCFBtvTme
	 KmdFojl4GcuezNjg5uSuSZoCHr67ohrkJ3R2ddyVvhXD4Q36+yzrnpwOGUW4IwMkf8vmh
	 P70CW3YzNprgS7Yp0puBpluYtWRgqJ7mu0z/2jTMEGLSmS53re1zfI1MD1opKdLUR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930063;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sElWTHU6BSS2smUPd+KOX4QDbMJi59jb85eDE5HgDG0=;
	b=p2AuIE5/1haTl7PKb6ik6EgsYlpcUqPVUK+ar7tFgNiRr+TVtFKxG2vPvQfAi5G6WHR9
	 Y8tjH+a2OV5sWm3VWq6Bx3sHS9sGZgNcLuulLuFL9/vE++nRhkIvnLa6lSkQPEgahZCks
	 YLkWi5nnkHRUlCta9rSo4OjtTzbgYHfmPfsuaCdYWXW9YNpzedKiATH0tV2cDS4xntLOs
	 P8p49I2nOa3A8DgEvJhnLoMZzV9BOH9CHyco5ebkjdvtrOx1FijVkVrE9AVK79OgboVJY
	 5fNOS+f/dYj5T15g29Y6J9b70mPi6FqOQ+vLuN8GWrEh4xAPZ8NmbFWdPKhDeCe/DnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krdwL8XK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916D6606A31A;
	Tue, 22 Dec 2026 09:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krdwL8XK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76001F000DA;
	Tue, 22 Dec 2026 09:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930063;
	bh=sElWTHU6BSS2smUPd+KOX4QDbMJi59jb85eDE5HgDG0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=krdwL8XKh/E4GIV0O+52lhwPVbeVUBcSmebWzGPwmK7LEHNbAXTNE89XYC/NHlVUT
	 nZO+7rPRWRo2EgEnQMiKndK11xD7Brc1IW8PjuOl/lSb7cxXSYoAuuq0+yhdG+XR5Z
	 AY0OOXvLRYNF/DdgnXpTIbdwbgbTa0/SgmCaKUs0x3Kv6mcHnUfrtY8PcaCrE+goxS
	 XZ/0kyxUtbUgGEBAR8AbAnyt1we8WyO/ZoZJBMyk8HLrYXg2TQZ1jVZtpl9Gz7nn7I
	 4IOzeNQsYFuhk8t/SvF1hfYzNhP7Le8hvY5SGTkJJIa/azbM1LQzgBUMQ0g4JVrbi4
	 ClCc8QHgrw2pQ==
Message-ID: <97b54e81-d704-4ba2-be8b-d089fcc2d2d0@kernel.org>
Date: Tue, 22 Dec 2026 10:00:58 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v7 1/4] iio: adc: xilinx-xadc: Add helper functions for
 the device setup
To: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Conall O'Griofa <conall.ogriofa@amd.com>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
 <20261221-togreg-v7-1-543f4ae2a589@amd.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261221-togreg-v7-1-543f4ae2a589@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-Dec-26 7:26, Dileep Kumar Nagavarapu wrote:
> Refactor the platform driver probe function by extracting device
> setup and configuration logic into reusable helper functions:
> xadc_device_setup(): handles IIO device allocation and basic setup
> xadc_device_configure(): handles device tree parsing and bipolar mask
> configuration
> 
> Move the bipolar channel mask calculation immediately after
> xadc_parse_dt(), as the channel information used to build
> the mask is populated there and remains unchanged before it is consumed.
> 
> This refactoring reduces code duplication and prepares for sharing the
> common setup logic between platform and I2C drivers.
> 
> Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
> ---
>  drivers/iio/adc/xilinx-xadc-core.c | 115 +++++++++++++++++++++++++------------
>  1 file changed, 79 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
> index 8463b6268c89..60aa4e6ef52d 100644
> --- a/drivers/iio/adc/xilinx-xadc-core.c
> +++ b/drivers/iio/adc/xilinx-xadc-core.c
> @@ -899,7 +899,7 @@ static int xadc_read_raw(struct iio_dev *indio_dev,
>  			return ret;
>  
>  		val16 >>= chan->scan_type.shift;
> -		if (chan->scan_type.sign == 'u')
> +		if (chan->scan_type.format == IIO_SCAN_FORMAT_UNSIGNED_INT)

I'd probably do a separate patch which changes sign to format. These changes aren't even
mentioned in the commit message.

...

>  static void xadc_cancel_delayed_work(void *data)
>  {
>  	struct delayed_work *work = data;
> @@ -1293,15 +1355,19 @@ static int xadc_probe(struct platform_device *pdev)
>  
>  	ops = device_get_match_data(dev);
>  	if (!ops)
> -		return -EINVAL;
> +		return -ENODEV;

Should be -ENODATA really.

> +
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
> +	if (IS_ERR(indio_dev))
> +		return PTR_ERR(indio_dev);

-- 
Kind regards,
Joshua Crofts

