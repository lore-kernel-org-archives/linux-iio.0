Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038601;
	b=p95QpieZeCFTuvBm0vyBaZgpddkmMPccpionv68imRxoZ3J3Zu4w53ahIqR/vYn6Iyy+
	 tYTrYFArIU8ut+Fxn+vn/hLQqnstEj5w5XYv4tETQnluXgQ7Yig2o323zYJ+BYXSL6pVt
	 QLReOp0zgsNSqKUxZauicARioyVbjD+fuzq23/abluO0aFueK2aHAFfpeqbl27UYRcLKB
	 p0n3FiZD1ZQ3+WCs2UN+aluXdd1zf95h+zB0i8yd7Ksh63G0IYTvFwuDnt3njmbuxAkUN
	 7q8Qg8F6SZvbgvGGko6edbZkS/JeomXcRns9b+8OcghSy0n3JIZ35FojG8IZG39KkaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rPAIh0RnNubiLXNQU4wWEWTJZoWJJTflFaMJw7a4iVU=;
	b=DoHL7l+t7cv5RcFYW7KJgphmOqYCydVxRh2Qrb92MwUC4b+u06eeflyrZv6dNZPy/BuM
	 ZQiOkiPrRyAZMySIEuRsAPLeCE3B0zRUxY9FzK5OBMNLOmBHRRKzrjiZUQME+UtQ2ug9i
	 Ca/80r9m/Xi7sgC4Oz4FGtA86M21vw7kCkAJC2GIGzuQou8oUYDXy075v+iuEZG9TooHu
	 HLJATLY8AIrTKejajrAzPoFiqID4I5+nni3Lbymp4Qbi1nUmW+b/ou2nI2o5KFpBFhziz
	 nebljQKs2bMb/GnNIN6CU8aCvuLK210gnkh1kxIWdIvgph/++IFZ+pEr3wrxftikjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYwuG+3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38955606A31A;
	Sat, 12 Dec 2026 01:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYwuG+3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE3B1F01562;
	Sat, 12 Dec 2026 01:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038600;
	bh=rPAIh0RnNubiLXNQU4wWEWTJZoWJJTflFaMJw7a4iVU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CYwuG+3fGLeZYxB9PR0hI72uvG5JE3ltbrVoVtmeN9N9YxhXI/5kNkhy8uonunZcZ
	 r5+bCHzwjlPyEixq6G2UOjJ5bF6fBn4jbdHmmLiTjiw1ZqB2zx1q0YWFCOEZg10BhW
	 k+hu5wzNqKfaXAxn9kKlUC4pkHWmBHxmha4Mfs7UURRqJNZj0glA3fI4Kaj52RIhmH
	 ET1bbL4LfXNJ9KPWHXzLsGg524zn1sUduy6nfqOhNy9bnvrkB2aEiQLRLifoXj4pMa
	 jzoSYOSnjLgF8LsJGQs1VmqzizA6fcQWAOI82iIHo1cSGkFO1VPdjV7GGnXaJmAyX7
	 mF7MBrGyQBZuA==
Date: Sat, 12 Dec 2026 01:23:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: light: vl6180: init completion before requesting
 IRQ
Message-ID: <20261212012315.45cb0715@jic23-hlaptop>
In-Reply-To: <20261211192534.2248271-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192534.2248271-1-yuanfuxie@stu.pku.edu.cn>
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

On Sat, 12 Dec 2026 03:25:33 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> vl6180_probe() calls devm_request_threaded_irq() at
> drivers/iio/light/vl6180.c:719 and only initializes data->completion at
> :726.  The handler is live already when that call returns: the driver
> passes IRQF_ONESHOT without IRQF_NO_AUTOEN, so __setup_irq() runs
> irq_startup() and the interrupt is enabled before
> devm_request_threaded_irq() returns.
> 
> vl6180_threaded_irq() runs from the IRQ thread in that window.  It takes
> the else branch of iio_buffer_enabled(indio_dev), which reads the zeroed
> currentmode during probe, and calls complete(&data->completion).  The
> completion comes from a zeroed allocation by devm_iio_device_alloc(), so
> wait.task_list.next is NULL.  list_empty() compares that next pointer
> with the head, sees the list as not empty, and list_first_entry() turns
> the NULL into 0xfffffffffffffff8, which swake_up_locked() dereferences:
> 
>  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>  Read of size 8 at addr fffffffffffffff8 by task irq/26-vl6180/83
>  Call Trace:
>   <TASK>
>   complete+0x5f/0xe0
>   vl6180_threaded_irq+0x5d/0x70 [vl6180_bundle]
>   irq_thread_fn+0x45/0xb0
>   irq_thread+0x28f/0x4b0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> A kernel without KASAN faults on the same address, so the IRQ thread is
> lost either way.  On a lockdep kernel the zeroed wait.lock is also
> reported as a non-static key just before that.
> 
> Move init_completion() into the client->irq block ahead of
> devm_request_threaded_irq(), so the handler always finds an initialized
> completion.  init_completion() cannot fail and allocates nothing, so no
> probe failure path changes; a complete() that arrives before the first
> measurement only sets done, which vl6180_measure() clears with
> reinit_completion().
> 
> Fixes: 3a545861716b ("iio: light: vl6180: Added Interrupt support for single shot access")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Similar comments to the opt4060 patch on commit message.

This one looks to be easier to hit on a spurious interrupt.
Good to know if there is any other path that gets us there and have
that in the commit message.

Thanks,

Jonathan


> ---
> 
> Tested on 7.4.0-rc6 (292ac9b693fa) in QEMU, with the driver built from
> unmodified source as an out-of-tree module named vl6180_bundle (KASAN,
> lockdep, DEBUG_SPINLOCK), and the window after devm_request_threaded_irq()
> widened to 1500 ms by a kretprobe.  Before: 3/3 runs produced the report
> above, with the same signature in all three.  After: 2/2 runs fired the
> handler 14 and 15 times inside the same window, produced no report, and the
> guest shut down normally.  checkpatch --strict is clean.
> 
> A reproducer is available privately on request.
> 
>  drivers/iio/light/vl6180.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
> index aef8a5333442..219345866a9a 100644
> --- a/drivers/iio/light/vl6180.c
> +++ b/drivers/iio/light/vl6180.c
> @@ -716,6 +716,8 @@ static int vl6180_probe(struct i2c_client *client)
>  		return ret;
>  
>  	if (client->irq) {
> +		init_completion(&data->completion);
> +
>  		ret = devm_request_threaded_irq(&client->dev, client->irq,
>  						NULL, vl6180_threaded_irq,
>  						IRQF_ONESHOT,
> @@ -723,8 +725,6 @@ static int vl6180_probe(struct i2c_client *client)
>  		if (ret)
>  			return ret;
>  
> -		init_completion(&data->completion);
> -
>  		data->trig = devm_iio_trigger_alloc(&client->dev, "%s-dev%d",
>  						indio_dev->name, iio_device_id(indio_dev));
>  		if (!data->trig)

