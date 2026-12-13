Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133403;
	b=jbFmWjFNEO7ygjaycWNQObOMOgc55xwAdokCm7crQcYKxfllA7P1XdsQhfbc8me8+XMj
	 kU75OlO2Y4DBZEk2B7imvRWIMTbgU5shs1nz4qj5ASRnOmclbHZmH8ToHjhwHBsQnp3u6
	 K2Wdi8esWqSB86FxZ5qYr4e4ulpu69ETeYm9i1cjzBQ5wWPALPbW8V2NdjrMo0Mjf6IBk
	 ed7zaNH2bjm/npGznkjBF0j4UrpLCARPgpfNvzEqCiaHTpw9JwiUgkCPIH/A197yziHKs
	 t0eYLJD9bYlWiRf+gz5zooL56zUJeY3dmAFnLtk2HpVt+p+vmaFyFm4x3oBAt2N1Xpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HpQxRTQqpP5eqfLKsKi0Q5FeO131bvFDyjkfRXSiYWg=;
	b=B3h+0F/9KFg8e7WzinH43uv1JVbZWWrSAB6p9u5fW0tSaKSbixIkUEdxReW3Ld5N8IZV
	 Th1EHJsQEVNQAuE4IZYHHlpNlj/idbpsXqErLjUmqLH3H54kb8fZVB5ga/V0ECivSLPwf
	 KUkGrEQ3BuKQXgN94K2o0nhnOwz39GXxIYg0SCvupxTAfLCYkjSdJvsj6iRvqsuoXVzrk
	 C3f7sB6XjA5a3tXRexPeN3L9vqC346Ieg1b6ye9Tz9gKHqm6aUvZjCfRuOWGQiivbDEzR
	 tlf5Gxxq4RdX887IKGJoYi5jv6SUdDPyR31wYbs6BdiSVNiczmLuXadGrTGuJwbmohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHSnrX0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1FE606A31D;
	Sun, 13 Dec 2026 03:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHSnrX0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF941F00936;
	Sun, 13 Dec 2026 03:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133403;
	bh=HpQxRTQqpP5eqfLKsKi0Q5FeO131bvFDyjkfRXSiYWg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cHSnrX0SvCh+ojxbNXh47PLvqwxupt+N+N4+2xMC/D6VxLlaK3sziQPY8OP8Yt4x0
	 v9k/ON7LO542qYd1odjWVolOYTWIiZ9vNdYuTSraGLCKbFLEST5hOO4kDS5OnZiHF3
	 vMPPdnsf8NAm9t5ZMx7OyCI42sV/CBFNXRwwliDRa+mcMVOcPomqryImLWmglMhBtb
	 /T8jTUEmTt4UIR+dnhWCX5iVdIT/hVuGJRwihLN+yEvh2rAjlvM5Nhptml+K7H396g
	 mjIoXUtaTGPo28Z4r3IZLBr8Le5Na9A8mm7dTQ8R8nZkPrw+Bj0OabrCjuDFVhoUot
	 aYOBaFyMTUKrQ==
Date: Sun, 13 Dec 2026 03:43:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Chi-Wen Weng <cwweng.linux@gmail.com>
Cc: andy@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 benato.denis96@gmail.com, linux-iio@vger.kernel.org, cwweng@nuvoton.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
Message-ID: <20261213034319.4ff9a76c@jic23-hlaptop>
In-Reply-To: <20261211000816.2455201-1-cwweng.linux@gmail.com>
References: <20261211000816.2455201-1-cwweng.linux@gmail.com>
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

On Fri, 11 Dec 2026 08:08:16 +0800
Chi-Wen Weng <cwweng.linux@gmail.com> wrote:

> From: Chi-Wen Weng <cwweng@nuvoton.com>
> 
> The suspend and resume triggering helpers check whether pf->irq
> is positive before operating on the associated IRQ.
> 
> However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> the pollfunc is first attached to a trigger. Calling these helpers
> before the first attachment may therefore operate on an invalid
> or unrelated IRQ.
> 
> Initialize pf->irq to zero when allocating the pollfunc,
> consistent with the normal detach path.
> 
> Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
> Cc: stable@vger.kernel.org
> Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
> ---
> Changes in v2:
> - Remove the blank line before Signed-off-by (Andy).
> 
>  drivers/iio/industrialio-trigger.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
> index 1078ffa8e06a..f4bfcf470713 100644
> --- a/drivers/iio/industrialio-trigger.c
> +++ b/drivers/iio/industrialio-trigger.c
> @@ -386,6 +386,7 @@ struct iio_poll_func
>  	pf->thread = thread;
>  	pf->type = type;
>  	pf->indio_dev = indio_dev;
> +	pf->irq = 0;
>  
Fix looks good, but I think we'd be better off in the long run just
using kzalloc_obj() to allocate pf.  That ensures the timestamp
is not a possible leak of data in some buggy driver.

Whilst I'm not aware of such a leak, this isn't a fast path
so a bit of paranoid zeroing should be fine!

Thanks,

Jonathan



>  	return pf;
>  }

