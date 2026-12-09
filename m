Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805542;
	b=rkaKXjC1bOaRMHcuTwR+1iaS4Kpdu1IWI51LwAPDVshGV2lc4EvuCymwTp3MfGi3LYOz
	 Hv15MrT33zQQUX9rD5MkUYRQRTqrgomnLppD3D9l01zMAzh8zccCeGRrqJv7YGiK8fjfs
	 N7+xSAc6DIbPLhCGItWYvg/J4/kiFmxwvla87iWmreGRQ72cceThpuWZB7SsuMUAxm7nt
	 12BTYSWALDzBIGrSo6Di99vmyujpC2QRhwVRPZVns9XMUKIMxAAEVZd7vdphZFLIc6XPx
	 5LOZyHrsP4v366wGRYqCLV7AQieGJKrXq3rTH80DwHnwNa5+7gM1GGDRz0D4PihV28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805542;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yPnoQ6AQlFp4TjHzmensAN24BOYILL7VjDuBiYR/Wmc=;
	b=v/x37UadPuC+rGzKPtOh6jzwLt+BgFSujTQEAeDKP8ush2kLCMQOw5JGG/MyO5PYK/h7
	 /ItW8o8lFWteRYhu2UmVt0iuIuN+XX+y9JcyRyyAYEpLzZhfoHaZ0s5obwCVGQpfKX24S
	 UyY4IL3qIuPJAEBonSuVt2WUnU7AnpfNrwjF+gvCXuu6EUtMCCOsDETwYbu88WurnEQY5
	 buwQB6/ONHPL5Uilg1EiNgeUJrYpUlQndfo7WJJlNA//KcRSXU0nlVUHb7dsj+RmvjKxU
	 fXN2FzjOxo19A0Sc35HPmT7kzGnbsY4bYC0NbjolLf2vD/AEc1WN4ywfJAJ/daX9o6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IWaucB9n;
	arc=none smtp.remote-ip=91.218.175.69
Received: from mta0.migadu.com (out-69.mta0.migadu.com [91.218.175.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22F606A335
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 08:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E22F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IWaucB9n
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cyCL4rAN1ButidsjTM3rW0wxsvayHNMDiKre53A5ggM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796805539; v=1; x=1797410339;
 b=IWaucB9nGmApMe3z+e2BhNMjbM4Iim7OqxeRt/+dtWdvhaI4RF+2JrvcvHno98+fPBlLEtz7
 1bf9HpYaz0kxNEggX0AjUeqI9rLmRjU59ezAJ+ESHv0vtFB0sS7ymL1e+lwXqZv+fqiD7dw+a04
 JEmKhxFgILg2gffbHmWbzHwE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 499cb014199a9d46;
	Wed, 09 Dec 2026 08:38:59 +0000
X-Mizu-Trace-ID: 499cb014199a9d46
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 1/3] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
From: Siratul Islam <siratul.islam@linux.dev>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <20261209-max5481-cleanups-v1-1-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-1-c9a76d882c65@gmail.com>
Date: Wed, 09 Dec 2026 14:38:51 +0600
Message-Id: <179680553128.4554.4944603722684073708.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796805537; l=2064;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=cyCL4rAN1ButidsjTM3rW0wxsvayHNMDiKre53A5ggM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QOYKq/1gftObpcWd0BEWCygKFDETtvzViQky0JShF3VKvatb+zwR4Fs3sfDftTcSh4scAT3ABS8
 c5Az7DnGvlgM=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> max5481_write_cmd() modifies the DMA-aligned buffer data->msg and
> submits an SPI transfer without any serialization. Concurrent sysfs
> writes to out_resistance0_raw or simultaneous module removal can corrupt
> the transmitted SPI frame.
Not sure about the module removal part as this driver uses devm_
> 
> Add a mutex in struct max5481_data initialized via devm_mutex_init()
> and serialize max5481_write_cmd() using guard(mutex).
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
> index ec1b7bdc706b..4bbb7a9c1347 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -9,7 +9,9 @@
>  
>  #include <linux/iio/iio.h>
>  #include <linux/iio/sysfs.h>
> +#include <linux/cleanup.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/property.h>
>  #include <linux/spi/spi.h>
While at it, move the iio specific headers a line below the general hearders
>  
> @@ -42,6 +44,8 @@ static const struct max5481_cfg max5481_cfg[] = {
>  
>  struct max5481_data {
>  	struct spi_device *spi;
> +	/* Protects SPI transfer buffer msg */
> +	struct mutex lock;
>  	const struct max5481_cfg *cfg;
>  	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
>  };
> @@ -63,6 +67,8 @@ static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
>  {
>  	struct spi_device *spi = data->spi;
>  
> +	guard(mutex)(&data->lock);
> +
>  	data->msg[0] = cmd;
>  
>  	switch (cmd) {
> @@ -143,6 +149,9 @@ static int max5481_probe(struct spi_device *spi)
>  	data = iio_priv(indio_dev);
>  
>  	data->spi = spi;
+ blank line here 
> +	ret = devm_mutex_init(&spi->dev, &data->lock);
> +	if (ret)
> +		return ret;
>  
>  	data->cfg = device_get_match_data(&spi->dev);
>  	if (!data->cfg)
Besides those nits, LGTM.

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

--
Best regards,
Sirat

-- 
Siratul Islam <siratul.islam@linux.dev>
