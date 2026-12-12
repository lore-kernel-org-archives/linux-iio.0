Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038471;
	b=qiShATM/Ip7lm+8zCas1oh2g7nS2LJp5Tcv9rBlTs6Giz7OywNh0j2tPNHFW9YOZ/YML
	 ECC7ECyWWp0+aX8lO1oVLykxrgu2BeCgRtj1jmBd4+44ZMxp+TfTECHZn8ipAOccXgBmv
	 2mdF8CbE5IlgHugjQPfIuvyqAINLDKgpI6whrWunQWKpZcPnT9QyWOFpMlMOVVG84+JxJ
	 X81g8sAIUmm97XMRSUJNnw4Jejcpc3sDhrG6Bi6jXFzpjbmXh0lczIcdH1BoXfOUtFn/H
	 YxzX7luSwnU3plLmhB5vjBTuf19WwM1KMHHrNxjb+y+6CUww/Q3Fb4+oqmVlrKPIWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038471;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/jP6v3oj7+bAdDySp+QWc4VSDCXN2MYG72IWLDMfKdQ=;
	b=2tBqZzzyztvOEkKwGkpMVvIegO9zEw/hRX/2ouA/Fr7CL0tAlAg+hB+X7AQ7Cnl68xL5
	 9bRecnd/V3ez7dDaPA8SxrguSFJe/meeFCuCYuK62ErxdRUqufaC9p1dvC2+w6a/dg0wb
	 UtzF3JRbr5lulccGpZfmPgGt8j2yXZmFv/zpBuMXpBgIOayRVkFiGAXI7xRJF4v85FELu
	 e2qTMaHJonM27JoFinNYXT9E4mhgEjxfYTuCiVuVNhLKzgEI0mf1nV5ieG/T3Lm66IcXn
	 bwRkfBC16KNd13IKIBHKg7glnVCd5S81HdFh6zZhvwmZqiQZnUkFwPSu2TnzW7AofuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGPTtGEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D98606A31A;
	Sat, 12 Dec 2026 01:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGPTtGEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275591F00936;
	Sat, 12 Dec 2026 01:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038471;
	bh=/jP6v3oj7+bAdDySp+QWc4VSDCXN2MYG72IWLDMfKdQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WGPTtGEihs8sYN9AyYub2JfNKSp/qjzojISiwNQKFNDW5nlazUx5eEBzCcQ8deAGG
	 yRMFCJitpiH9Mq2xQajssdIFTdBpW0h7nlv7BojLOfUgqa4GMd7f8RB8+2aIVpDD0L
	 51gUNx4J5ly+M9eKvtbKO/rtLli62VOyFsTgyw7YTxtkVqXXrVEZQKUjessf+/c+Qg
	 ZD7tO3Sn2VSgXyQkUc/4FAlA7t7bIlX+YLTiR2STiskOprnfP987Oi13PpI05vxtR5
	 Rzr0LKRwXKB3wNs6yOQqWwaIEe8jSSzSrIUJcQRUWMVYv05n63RNHltGBKfF42sbDs
	 uOObwdaaTiGrw==
Date: Sat, 12 Dec 2026 01:21:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Pan Chuang <panchuang@vivo.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: light: opt4060: init completion before IRQ request
Message-ID: <20261212012103.547354cf@jic23-hlaptop>
In-Reply-To: <20261211192729.2254076-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192729.2254076-1-yuanfuxie@stu.pku.edu.cn>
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

On Sat, 12 Dec 2026 03:27:28 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> opt4060_setup_trigger() registers the threaded interrupt handler with
> devm_request_threaded_irq() at drivers/iio/light/opt4060.c:1204 and only
> then calls init_completion(&chip->completion) at :1210.  The handler can
> run before devm_request_threaded_irq() returns: __setup_irq() links it
> into desc->action (kernel/irq/manage.c:1796, v7.3 :1789) and starts the
> line (:1773, v7.3 :1766) while the request call is still in progress.
Too much.  All we care about here is that the handler might be called.
> 
> opt4060_irq_thread() reads the interrupt status register and, when the
> CONV_READY bit is set, calls complete(&chip->completion) at :1154
> unconditionally.  chip lives in the iio_dev allocated by
> devm_iio_device_alloc(), i.e. zeroed memory, so the completion is still
> all zeroes at that point: wait.task_list is {NULL, NULL} and the wait
> lock has never been initialized.  complete() locks x->wait.lock and
> swake_up_locked() (kernel/sched/swait.c:26-30) sees list_empty() false on
> {NULL, NULL}, so list_first_entry() produces an entry at NULL minus the
> task_list offset and the following read of curr->task loads
> 0xfffffffffffffff8.
Too much on the failure case.  Just say uninitialized completion is used.

> 
> A CONV_READY interrupt delivered in that window reaches the completion
> before it is initialized; the fault happens in the IRQ thread, which then
> exits.
> 
> Move init_completion() before devm_request_threaded_irq() so the handler
> always finds the completion initialized.  The failure path is
> unchanged: init_completion() cannot fail, and a failed request still
> just returns.

So the question that all leads me to is: Is this a real path that a correctly
functioning device can hit?  The key steps are:
1. Interrupt occurs.  Is there a source other than spurious ones?
2. That CONV_READY bit being set.  How does that happen on a functioning
   device?  Looks like before we enable the interrupt there is a write to 0xA
   and I think that bit is cleared if that happens.

There may well be a path to get there via stale values from a previous driver
in firmware or similar. That path is what matters for whether this is a fix
or just good driver hygiene (which needs a different description!)

Jonathan


> 
> Fixes: 0c6db4506ad0 ("iio: light: Add support for TI OPT4060 color sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/iio/light/opt4060.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> opt4060 module built from the unmodified v7.3 source and probed through a
> virtual I2C adapter whose client IRQ is an irq_sim line.  A kretprobe held
> probe 3 s at the return of devm_request_threaded_irq() while a kernel
> thread raised CONV_READY every 10 ms: the unmodified module reported "BUG:
> KASAN: out-of-bounds in complete+0x5f/0xe0", Read of size 8 at
> fffffffffffffff8, with opt4060_irq_thread+0x1ea/0x2e0 [opt4060] in the
> stack, in four consecutive runs with the final stimulus script.  With this
> patch applied the same test produced no report in 2/2 runs and the
> interrupt counter kept rising across the window.  checkpatch --strict is
> clean.  The two mutexes initialized at :1212 and :1216 are not reached from
> the handler on this path, so they are left where they are.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/iio/light/opt4060.c b/drivers/iio/light/opt4060.c
> index 8253a6a8bee4..09cc95c0349c 100644
> --- a/drivers/iio/light/opt4060.c
> +++ b/drivers/iio/light/opt4060.c
> @@ -1201,14 +1201,14 @@ static int opt4060_setup_trigger()
>  	if (!name)
>  		return -ENOMEM;
>  
> +	init_completion(&chip->completion);
> +
>  	ret = devm_request_threaded_irq(chip->dev, chip->irq, NULL, opt4060_irq_thread,
>  					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
>  					name, idev);
>  	if (ret)
>  		return ret;
>  
> -	init_completion(&chip->completion);
> -
>  	ret = devm_mutex_init(chip->dev, &chip->irq_setting_lock);
>  	if (ret)
>  		return ret;

