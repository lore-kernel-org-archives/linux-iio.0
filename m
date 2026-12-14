Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213698;
	b=RSFYzakLLeIaL8UyEot+qJT7e601R8vcAFGaVQdfEAs7ff3UN8FeExFCS140o0N7taAA
	 R4VFYDT+7FNPq8321wS5DQzSa2QFEGZrrbn8Xa8e2og0ZGsFFMXWcySr1PvpPwbz2T94v
	 w032VgpUGSrwvT/zXCO9oSeYm2p+cgdjR9CUaiFIM8fAHscB5AxADqt8f08oaRckYRx/7
	 K9wdQg2nDctzRzw8JPqPOFycCQU9n+HL/2/d3Ub8eHZmAET6NfvB7vQuga4fWp4BttfbT
	 +ePDAc3ccUPMDxHxoZAoLFj6KY4cCZPMLybvJhGmeZsK43wAjQxJByi3TwYupR+9u0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F8AVu+Korcy2QqoRw34g/qKACbty36rnU8m1WPBuznc=;
	b=4FKmq7dc5O0+C6y/CyuZkLaTuryC/ZtD1X7oOZofqHPBQBwaxyj3a6HjzIaToXJaa82Y
	 WYbHsHBAU3WXSGGAK0jsnjoQRZqYRPFgOlTzGjJBOWcDoasv0yJSVbyoxP15kSql4prvN
	 +hCRg2/fPUjB1CVOPYwwn3MIXZhNWTR8qeyFgAtL75v66aly23WZfyvr9yESxsknr4NEQ
	 jiWAqCH+QR+Nnl7vXoPXL7Rg/8/whPO5GQ0BpCztjIZ2wMxD+dZ/IyOlb/2in87Pq679P
	 oPuJySA3c3LccThvRoqRjEbyPAqEKHPOs5WlxcyciB09bKxk/g7HFrDXPFmz/SVzUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDLM18Ti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E0F606A31D;
	Mon, 14 Dec 2026 02:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDLM18Ti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4397D1F00936;
	Mon, 14 Dec 2026 02:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213698;
	bh=F8AVu+Korcy2QqoRw34g/qKACbty36rnU8m1WPBuznc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BDLM18TiEwaNwseqK6Q073L9lmPtKIACID6ArGdj17q0Xv5ablzq1JQ1h+yHIDCWz
	 o7c3Qr4tPE3/KhZva+0sVopWRxW6AGOQhmFh5S//9k/df0aEMPA/b4JgUGmGPM4rK6
	 P/N1EdOesghq9DE0XLUG+88YvLf7Nhdv/ySa+7W9IhymuP9Xa3dMW33vbE1N8npWYr
	 kk0A4w6hV2Sj2bqV30wd0KFPJR5s6x4oyTLC/shGea7FJhlrScfmmi0A5/IjUgNve2
	 7SQyVhZMWPHFQQDqonxopFwDtK54IUhzhos1DghjIOnsgjC6mEwYeohh1nF9LC4Quy
	 1Kp9g7mLIFdNg==
Date: Mon, 14 Dec 2026 02:01:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: light: gp2ap020a00f: fix the lifetime of the
 scan buffer
Message-ID: <20261214020132.6c3e315e@jic23-hlaptop>
In-Reply-To: <20261213105148.236017-2-vineet789thakran@gmail.com>
References: <20261213105148.236017-1-vineet789thakran@gmail.com>
	<20261213105148.236017-2-vineet789thakran@gmail.com>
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

On Sun, 13 Dec 2026 10:51:47 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> The scan buffer used by gp2ap020a00f_trigger_handler() is allocated at
> the end of the postenable callback and freed at the end of the
> predisable callback. This has three problems:
> 
> - predisable returns early if disabling the trigger mode of a channel
>   fails, so the buffer is leaked, and the next buffer enable allocates
>   a new one.
> - predisable runs before the IIO core detaches the poll function, so a
>   trigger handler that runs before the detach writes to the freed
>   buffer. The driver does not restrict which trigger is used, so with
>   an hrtimer trigger, for example, the handler can run at any time
>   while the poll function is attached.
> - postenable runs after the poll function is attached, so a trigger
>   handler that runs before the allocation writes through the pointer
>   left over from the previous buffer disable, which was freed.
> 
> Allocate the buffer in a preenable callback, which runs before the poll
> function is attached, and free it in a postdisable callback, which runs
> after it is detached. The IIO core calls postdisable even if predisable
> fails, and also if enabling the buffer fails after preenable succeeded,
> so clear the pointer after freeing it to avoid a double free.
> 
> Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
> Fixes: a305b0c9edd2 ("iio: light: gp2ap020a00f: fix iio_triggered_buffer_{predisable,postenable} positions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Simpler fix. Think about how big that buffer is at maximum.
Does a runtime allocation make sense here?

Note that scan_bytes is marked for internal use only but due
to bits of code still needing tidying up we haven't quite got
to the point where we can enforce that yet.

Jonathan


