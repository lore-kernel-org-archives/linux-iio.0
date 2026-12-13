Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120164;
	b=2LcefLev8lqzBN4Pjcz2xFxdIfN2Wl7RVVkgfIbG4motUySuAZ8m12iDpnE6VVVMQ/re
	 4NAreFJNwoWVQq8XxSugllHk6pATBfG/DhuI8igdO0a6qdAq7QNDtTDpgtLrdKmpyI6Mj
	 fheaCCPu7uTj9GUCC0xgDi5fofOp1XDa/vRShbHto5dG2j8kDEN6mfwyF+q99Gwy1g4oi
	 e8odqGB5kPEzz16cI+xBjqrLBstf+2uN6jfkzOSofbLCaebK5hEgIRP+5acAhGkD+RK9r
	 E/KRGPiJBU8TPeaBuW1qW861YjK95sOuC1CS99Yqvbu+ijjDE53Ivayq4L/h+iWzPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120164;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D/M+siozKAL1H8YplhkWJXlJfdRxq1IoM8k9bk8BnIQ=;
	b=AGqJOlwgepGl92f0olY4XSF7r73RLfRTyqojtPEi5vpDWTdDOAqleTpbbq+ng5W8PJ4T
	 4bD1T59bo0ewuZyEqV6KbUwan9Dk3EQy5EC9Qf+2gqGcZwWCtksGMftyHP3oKiIS6JBMF
	 n4DZ7F9SU0GWhYvmXaMS2hJ7zAXvdgyB7fGKT2k/kAwfZA0ROKWSUakb/1fde+UC79xTa
	 FUvEOGvbyKYo29y26K39KxhkInySlS7K+fE1G08LTxvfjajDsCAws46c6BC3inwTQ+VLm
	 ZX0texCOpiAOJL41c9CVyr7i8qe3wQh5wKyLff2a8H2G0uu2m8UNaJBmLbe9oaEvSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+6TdjCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87B3606A31A;
	Sun, 13 Dec 2026 00:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+6TdjCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD88D1F00936;
	Sun, 13 Dec 2026 00:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797120163;
	bh=D/M+siozKAL1H8YplhkWJXlJfdRxq1IoM8k9bk8BnIQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P+6TdjCApTjPktJdkxtxCouFZcG2qAE4oAdKbtDp9sdKiZ2KKV25xYdGWlCHx0CSl
	 zvpBqz/BOaHLLHrh8WTT127mT49rLXn+ePVjYPCJIXkYn3fJfzCcAX+3/r4zh8I6vs
	 p4TXn/mVjJ20VvjtN41VLkeUV4IQSlzck2CGu7ujtDJJlhKFe69D1naXPQHTUdOiZN
	 xi4dvQ4bokRnFKoZ4R4t0UNV/6a3YER/u9Ed1CtV0cxrHumGS7DJ7I2fFPaXxpJktJ
	 s3w3366vO4GdZTc1+HhqqTvQqx/TTB7rSmFEp0tFW6a1BozCSbX99L/gk8iMzgfO4Z
	 nIySOEHE4LBQw==
Date: Sun, 13 Dec 2026 00:02:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: berlin2-adc: init waitqueue before requesting
 IRQs
Message-ID: <20261213000238.03e3e9ed@jic23-hlaptop>
In-Reply-To: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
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


> Fixes: 70f1937911ca ("iio: adc: add support for Berlin")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/iio/adc/berlin2-adc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Tested on a 7.4-rc6 kernel with KASAN and lockdep in QEMU, with the
> berlin2-adc module built from unmodified source and the probe held for
> 1000 ms right after the first devm_request_irq() (the ADC handler at
> :319) returned, while an ADC interrupt was raised on the other CPU: the
> "trying to register non-static key" report and the null-ptr-deref in
> __wake_up_common() appeared in 3/3 runs.  With this change applied the
> same test gave no report in 1/1 run and probe completed.  The system used
> lacks a Berlin2 SoC, so the syscon regmap, the two interrupts and the
> interrupt source come from a test module; only the environment is
> replaced.  checkpatch --strict reports no style problems (the sign-off
> is added before sending), and the change applies to master
> b3b75d4f18c4.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/iio/adc/berlin2-adc.c b/drivers/iio/adc/berlin2-adc.c
> index a67edf0bddaa..8a2531a652bb 100644
> --- a/drivers/iio/adc/berlin2-adc.c
> +++ b/drivers/iio/adc/berlin2-adc.c
> @@ -302,6 +302,7 @@ static int berlin2_adc_probe(struct platform_device *pdev)
>  	}
>  
>  	priv = iio_priv(indio_dev);
> +	init_waitqueue_head(&priv->wq);
>  
>  	priv->regmap = syscon_node_to_regmap(parent_np);
>  	of_node_put(parent_np);
> @@ -326,7 +327,6 @@ static int berlin2_adc_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>  
> -	init_waitqueue_head(&priv->wq);
>  	mutex_init(&priv->lock);

Whilst not necessary for the fix, I don't like leaving the mutex_init
down here.  Shift that up as well so init of basic stuff in
priv all continues to happen together.


>  
>  	indio_dev->name = dev_name(&pdev->dev);

