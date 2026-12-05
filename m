Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433039;
	b=Ai/x3OvU9JKPi9yZ4GW+eQiZmYBEEf2np43jPsxhbbxNUdOuAa8DRMc3/JlatCBVFslw
	 kuOp70qqzP8xSct+LExX8LmzxlJdb525ic0ZoVP0RiKCS7zQFU9xsMVQ9xWmkxKaiBtFO
	 d6jJF12ySZmqlQrd5CPN1FpqYGrQlnaEI3Y3p9XHQhqrC5370YaaqvZMmBRyUA+OLhyt6
	 75EXOVwr4MGEMD9PTogS7UHSCHMdhJvWWt2oLryU6rI1O56mHaoOOmkSYI8UNfxg+um0E
	 swBAzloi5DGNHRe7UMgdLSodRXepDczduXfdAmEitDfrPjqF4+le3h6GHUEbx+Yi7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8Czwot0YHExg1N7s2tZ1PbCWYSMZCM/YRYZMUkCO0lQ=;
	b=V88hb90PA5oKQNuZtSAsH8jGSv6ymRU7B6eaBzl94oH+s406YpuGL5eqtgEOcW16v672
	 CABKlWrkxs0CC9LsrlDCu6Tp5+u665NETJ7gCylFPOVbCMyjf93M4qsdKDLHIKDjdHDf2
	 O7P7NaeXhs0T67CfdZsB0VF4Uc42r+Ue2v8+YmFIvMt1tn5jbBLsKWTVj05s55SD7qiEw
	 UOeEBYPCzC2/dGv9CaVoPhX27ftnlS+3Ta1bcBjGotKz6drQrgwH7iWadT4RA0c39+zvI
	 8bwgqnaOFqlOTZnVbtHpwIwpfh4FG6sPin5qQbD3jCQ7KWDQLJ8TxGkNMTa7KAnkERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmujWyyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409D8606A682;
	Sat,  5 Dec 2026 01:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmujWyyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF421F00A06;
	Sat,  5 Dec 2026 01:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433039;
	bh=8Czwot0YHExg1N7s2tZ1PbCWYSMZCM/YRYZMUkCO0lQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZmujWyyTlZHX0RQVs5vEr3VtzXDb4SC8SAuLQgTqQpyHFJrmdd+EsNccQPb0PThmd
	 lgKdeaN2O2IpjX6OhPH4PC74HuYYxpzQS4M7C3BdiHp3fOV2QMvRIQmdAk2AzUfv9F
	 K7ZrbeOht0vkVSxaMvwfCGOz0wmI52gDJY5gxV+aCtOCmiyiU10We7gO6NBzv+ebUV
	 bnXINbbzlW2gR+wJAFOEAiPaPmwnOj4e8vLZmSMnQpo+XoXzr5hauP019HNNIwaXc2
	 ULLgUjWOU7ijqtnuFbBc1BCSH0FjQoFKtJ4K7EMyQuqyZdDeUIuEBA8+2qTBoHKjFw
	 lRtgS98aGuN8w==
Date: Sat, 5 Dec 2026 01:10:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads112c14: select triggered buffer support
Message-ID: <20261205011031.08d41dd1@jic23-hlaptop>
In-Reply-To: <20261130123754.73282-1-hppiscas@163.com>
References: <20261130123754.73282-1-hppiscas@163.com>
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

On Mon, 30 Nov 2026 20:37:54 +0800
Pengpeng Hou <hppiscas@163.com> wrote:

> The ADS112C14 buffered-read path uses the IIO triggered-buffer
> helpers. Continuous mode also registers and polls an IIO trigger.
> TI_ADS112C14 does not select either buffer support or the
> triggered-buffer provider, so configurations without another IIO
> driver enabling them cannot build the driver.
> 
> Select IIO_BUFFER and IIO_TRIGGERED_BUFFER. The latter also selects
> the trigger and kfifo support used by these paths.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 31640de34d5a ("iio: adc: ti-ads112c14: add support for buffered read")
> Fixes: 3e274d73aada ("iio: adc: ti-ads112c14: add continuous mode support")
A bit of fuzz on this one due to passing with some new support.

I'm not rushing these in so applied to the testing branch of iio.git
ready for the next merge window.

thanks,

Jonathan

> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/iio/adc/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index a802d8e..29db3da 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1881,6 +1881,8 @@ config TI_ADS112C14
>  	depends on I2C
>  	select CRC8
>  	select REGMAP
> +	select IIO_BUFFER
> +	select IIO_TRIGGERED_BUFFER
>  	help
>  	  If you say yes here you get support for Texas Instruments ADS112C14,
>  	  ADS122C14 ADC chips.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 

