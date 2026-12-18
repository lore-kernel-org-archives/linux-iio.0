Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619111;
	b=WJ0ns4bKgVmBWqp3iq7F7miaYMkii3Jf2Kt8CyLXpLX/YyvpHbQP0DS2qK3vySU+5eD0
	 MMh9dTa0/+H7qpi+ZFt3DqmvMEd56x6STf0jAcDBIniB+HxegzonjcTpSiQVqRWO/uC+z
	 LRmjIq88sjdvSkg+c0ODCQTHaRLZVtjQccoFT/+OtxcEK7h9DdubPcOJYy36fA2KZnGvK
	 Xo6ciZPJXLRKLyFJtaZyWGzG8TOJPGz5vA6mHbKBMjISAxIh1I8cqfUEZnIhrK0rAHwSC
	 JGQX3kOatXqcYPrKeQeIB/kp1ELtXzWyKEU7jusfwzMG+rMFeIA68tgOlhumhS559Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lc7Lkpe0on68rHCvl/PB9ZJQksBUXE58Q7+VFWEWu3I=;
	b=jCU8mPGsgz+qpAc+VGusrTOEWaCuEKqGwZrofx5H3NNHMh75suR7oKoLc6l17VQSIncZ
	 2pf/XjM8IqbkKRcDD0KuGYqWleg7EXxxiCyGzFAVH91/TJ+NnRjsi1JjGsMGT0JjFT4jt
	 2EzGX820K8e6lqi5fLhiiaKFWPbwkM6hDREJmsiRsftOA/xNsDOwCeGMYewv1vVbwKrr3
	 DFd0CygrUKht+lvsFt5bd1LW8oQLCB6SmIsfx5gmm4jeLRJKf7wwRhGsO+w9pAhlm2H7f
	 7jaIE/3+g45+dTnT27O/dHesBtUqnjaEQZK6ZHl9a4cgst3YsEQsgmNoQysWiP50SxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEsUIFWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6960606A332;
	Fri, 18 Dec 2026 18:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEsUIFWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0391F000DD;
	Fri, 18 Dec 2026 18:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619110;
	bh=lc7Lkpe0on68rHCvl/PB9ZJQksBUXE58Q7+VFWEWu3I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OEsUIFWKxo+kZYXsYwFqxu7lA4jevktEz7mxdYE3LaP7fpB3Yf1PWly/axfODpqy1
	 Xp8EPMzEW85rAIvkDfYTj6Eybt5++1SCA7v9dBRPllCZimfqSMdNNIXkm/vuCxyOic
	 HMjpscsDX+vhjFCVwCKtYZxNwwfSXi+vPuQQImHGvpx0vYN9bKBEu2xuh8L2M99AAy
	 HnbHW1EqduxzYRc2rB61p5KvOAe50Nmc1/7eAzdqAZqRZd8doPEDb2Rx7q/96ChPb1
	 wx5amYf+6hZDKvp9+69b/wK3tWPuQVMWCZ/tmfrJWfHQRVJ0X1rQXhFRjuUaPFJUsU
	 f9TEhqccIGw4g==
Date: Fri, 18 Dec 2026 18:38:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: st_uvis25: allocate trigger before
 request_irq
Message-ID: <20261218183825.09645ace@jic23-hlaptop>
In-Reply-To: <20261213-b191-v2-v2-1-85c9c515dbcc@stu.pku.edu.cn>
References: <20261213-b191-v2-v2-1-85c9c515dbcc@stu.pku.edu.cn>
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

On Sun, 13 Dec 2026 16:21:42 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> The interrupt thread can run as soon as request_threaded_irq() returns
> and dereferences hw->trig, which is allocated later.  Allocate the
> trigger first.
> 
> Fixes: 3025c8688c1e ("iio: light: add support for UVIS25 sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Similar to other patches, have you verified if this is a spurious
interrupt only case?  The driver does some stuff that looks like it
might be resetting state before this (sadly I can't find a working link
to the datasheet).  

As with the others, I'm fine with tidying this up as an ordering
improvement / hardening of the driver, but perhaps not as a fix.

Jonathan


> ---
> Allocate the trigger before requesting the IRQ.
> ---
>  drivers/iio/light/st_uvis25_core.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/light/st_uvis25_core.c b/drivers/iio/light/st_uvis25_core.c
> index 94d5261b2663..d9d0ff5d09dc 100644
> --- a/drivers/iio/light/st_uvis25_core.c
> +++ b/drivers/iio/light/st_uvis25_core.c
> @@ -192,13 +192,6 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
>  	if (err < 0)
>  		return err;
>  
> -	err = devm_request_threaded_irq(dev, hw->irq, NULL,
> -					st_uvis25_trigger_handler_thread,
> -					irq_type | IRQF_ONESHOT,
> -					iio_dev->name, hw);
> -	if (err)
> -		return err;
> -
>  	hw->trig = devm_iio_trigger_alloc(dev, "%s-trigger",
>  					  iio_dev->name);
>  	if (!hw->trig)
> @@ -206,6 +199,13 @@ static int st_uvis25_allocate_trigger(struct iio_dev *iio_dev)
>  
>  	iio_trigger_set_drvdata(hw->trig, iio_dev);
>  
> +	err = devm_request_threaded_irq(dev, hw->irq, NULL,
> +					st_uvis25_trigger_handler_thread,
> +					irq_type | IRQF_ONESHOT,
> +					iio_dev->name, hw);
> +	if (err)
> +		return err;
> +
>  	return devm_iio_trigger_register(dev, hw->trig);
>  }
>  
> 
> ---
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
> change-id: 20261212-b191-v2-9835ae361537
> 
> Best regards,

