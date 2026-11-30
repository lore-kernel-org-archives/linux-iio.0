Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029903;
	b=rCOAtF+R+z8QFCf/sshvtp1iahA5zTDApE/p5773ciZnPhE/mkJstUkKd6nyg+2NlEzF
	 oqoEzAZp4mL25K42ZyjGjgwF1ztRwvNpia1g1EcmlwhdY9qyrykjg7yNRF4uUqnNWXsyb
	 b86kgUBmziePoaDGJH7/jDy91LCpOGxgQGjaejcEJOnySViu3uNoelYVRrDgzdd5dNQl9
	 brd9zqdBdg5cmPeU4tCrsgDNQdrAowfYwUK2iT880ycokLE+UCVTZneVPwk2IPAIkGTPy
	 F9Dbo4UYVYDcScBUgdAVcdillPPOofX/K8qYPQvgjcuYZHvPq9hy/svIwLLJhtasBLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029903;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dalKK0pCbB0hv30b8OVfBmWoWnqj6z6+SYZBG5oleaQ=;
	b=FmExAgu7dBJioxANc5n/8Kb/UK9aGLm1BVIpOOaEVMxouW7maDx5a+xzf1bQC61R9RUB
	 b+KkW5H3rFDROYP+KwNHenAdoIG6SumwHcpJ+A2UDJTI5NAYOgp1TE7aK9gL1xWMw0rnr
	 VLtwA9S84mC6QRyhiUeawjXJSaV3xWLjhLKROOg/UIzMfSdmFj5Gk8AHS/4EhHJN6qudj
	 eLc92tE5x2zoD0hthgLGV1vyVdjsJvyXcoKySd/BsNm/Ymil0twZeJRQ39w/7GQay28u1
	 ZRZOCfqDx3ChOjAm2SUioOUksGSBVfK7pBappd/kgsjNTMAud7Y5jAX68MSC7X27nSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDa8ycQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96F5606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDa8ycQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415081F0089F;
	Mon, 30 Nov 2026 09:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029903;
	bh=dalKK0pCbB0hv30b8OVfBmWoWnqj6z6+SYZBG5oleaQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CDa8ycQBMMJfaX5KM2KUHe0x7sBumooabhhkYDaVuQkG5Nsb4KzvUkzZ2dH2VwScm
	 RcBQgwJm44+t23Rxj7yYaO1U87YtFUtB8KNVkQj0/z/LLHsFCBQ8Fxl7RAFj0fTzt7
	 u02FJg7TDmSHNNvBQkCde08Jf5Ra8VS/zItDeDlOnSqQwiPCj4ADJjGXycH0IkEyrG
	 YVWSrMc8ecn4IU7XgRJMeIUg2IIyXDy3j3wkjlQrrIvshpVSMihPljzAbnRvLhsX8f
	 0CRG23INBZTarNLwkn5QT8ld8NSK+i7zIBxSbrR7sewGOYmfomSJJN2nxi4WLqwN86
	 IzkB+K7zxMYMQ==
Message-ID: <c0afa76f-0798-44f4-9e90-b757ce88459f@kernel.org>
Date: Mon, 30 Nov 2026 10:11:42 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/3] iio: adc: twl6030-gpadc: switch to
 devm_iio_device_register()
To: Wanhui Fu <fuwh1120@163.com>, jic23@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, bhelgaas@google.com,
 giorgitchankvetadze1997@gmail.com, o-takashi@sakamocchi.jp,
 kees+treewide@kernel.org, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org
References: <20261130030359.2144888-1-fuwh1120@163.com>
 <20261130030359.2144888-3-fuwh1120@163.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130030359.2144888-3-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 4:03, Wanhui Fu wrote:
> Convert iio_device_register() to devm_iio_device_register().
> This allows dropping the now-empty twl6030_gpadc_remove() and
> the unused platform_set_drvdata() call.
> 
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/iio/adc/twl6030-gpadc.c | 11 +----------
>  1 file changed, 1 insertion(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
> index 786059cf7513..591c7b3322c7 100644
> --- a/drivers/iio/adc/twl6030-gpadc.c
> +++ b/drivers/iio/adc/twl6030-gpadc.c
> @@ -904,7 +904,6 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
>  	gpadc->dev = dev;
>  	gpadc->pdata = pdata;
>  
> -	platform_set_drvdata(pdev, indio_dev);
>  	mutex_init(&gpadc->lock);
You should also switch to devm_mutex_init() since you're doing a devm_*
conversion.

-- 
Kind regards,
Joshua Crofts

