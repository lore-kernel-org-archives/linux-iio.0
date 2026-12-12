Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038891;
	b=TlOR8PDmpyvNh35Kv9gs7cCbWf6OM0peRl43TMGuErHrkO3VZgz2nmSc1avalnoMP+sx
	 BFpH2cA2EhrBr4eHb3y8g44dtGoSw0rWkKGg9DGCVPSGubBYZ6eOd8fPKdSTJ/ThgMFTN
	 vRJwHPjItmWHE9YhleHKgR01tvB/msmbIrCoixA6vj025iNInt8UWW4ERXbemSBWiuH+C
	 5HWzERF3E9ENNUTcVVAp9yoOwm01YX0IMxdft9wcHipUvm7or+KFWheIGGBPAjzp/th7+
	 lVmr0lZvYXJZ2HbNEDvkG+9mUBmxAcaLrMBkSFbzeZ9t8Vn96bbtoGrgNUZUCX5GsBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K7G89Co39QwwzsaO1XHfGNKBDJd2y6Q5VXgkamQx+0Q=;
	b=oGGtxEn+xawLk6jfYNdZZMz3HWclT/Vnt+tqIv9xXhOtVpgL6pSaNORnz++/siUriVdJ
	 /6AD4HnCz5jTpEq8wRm5AhRrD8qXBYsjBE1ktkAO8lzGec47G6Q6NkqKSF7SHmHXPYWP7
	 1gKf5KJZvvo7SwViBPdtdtsvFLB//YitTpItqXqk28V/cjffiw5uj9BkzQJNLsb2erCMN
	 mCy3YMU7ZfRCLxK5IQR7h8fjLSL5Zgxti4Olmm4oG66iDvggVjWusKwfuGFKcQatqiJa1
	 9Al53m7V4m0eU33Q1qevYKc931iIOy+YdaG99QtLNKMFteVIbqnwlsos4WMX1Qb4Lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXvSdNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BBC606A31A;
	Sat, 12 Dec 2026 01:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXvSdNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275661F01564;
	Sat, 12 Dec 2026 01:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038891;
	bh=K7G89Co39QwwzsaO1XHfGNKBDJd2y6Q5VXgkamQx+0Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ODXvSdNjtv35BXVYXJazv17Rcu03eqz1RsIDoFeAUS2ih8qlxJ8ixUJu82AZp1CY9
	 FQhjHGuHNZeDFdUcrYlLVPCWmnuKdQ0lnytn1hJv344xK36YCa8iGKN4+ZWW/HVDmS
	 d8TFWLLugH8ALmjpaFIJlNTSGW2nCCRqwRpzqD0c2SI8UccSFJx0y19BO1hfhxx8o2
	 di2zwFseyqC9jdD4mIGNt+hevIh0gvKeelNh1ZXG79FMBoycbd9fLKVpM+HckxdFc2
	 k97tzznKMokMdi2F0TUts41JOuNY+EunHJ70kMmY0pNH5DeHU35SBrnCXxQW4H4Sj8
	 iGcvMif3gSHSw==
Date: Sat, 12 Dec 2026 01:28:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: light: st_uvis25: allocate trigger before
 request_irq
Message-ID: <20261212012805.714fb2bb@jic23-hlaptop>
In-Reply-To: <20261211192511.2247936-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192511.2247936-1-yuanfuxie@stu.pku.edu.cn>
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

On Sat, 12 Dec 2026 03:25:10 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> st_uvis25_allocate_trigger() requests the threaded interrupt before it
> allocates the trigger whose pointer the handler dereferences:
> 
> 	err = devm_request_threaded_irq(dev, hw->irq, NULL,
> 					st_uvis25_trigger_handler_thread,
> 					irq_type | IRQF_ONESHOT,
> 					iio_dev->name, hw);
> 	if (err)
> 		return err;
> 
> 	hw->trig = devm_iio_trigger_alloc(dev, "%s-trigger",
> 					  iio_dev->name);
> 
> The driver does not set IRQF_NO_AUTOEN, so __setup_irq() calls
> irq_startup() and the line is live before devm_request_threaded_irq()
> returns. The interrupt thread can run from that point on: when the
> STATUS register reports UV_DA it calls iio_trigger_poll_nested(hw->trig),
> which reads trig->use_count. hw is iio_priv() of a zeroed iio_dev, so
> hw->trig is NULL in the window before the allocation, and nothing between
> the handler entry and iio_trigger_poll_nested() checks it.
> 
> Allocate the trigger and set its driver data before requesting the
> interrupt, so the handler always sees a valid hw->trig. The allocation
> only needs dev and iio_dev->name, both available at that point, and a
> failure unwinds through devres as before.
> 
> Fixes: 3025c8688c1e ("iio: light: add support for UVIS25 sensor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Patch looks good but much less is needed for description. Something simple along
the lines of:

The interrupt handler dereferences hw->trig which is allocated after
the interrupt is enabled. As such a spurious interrupt can dereference
a NULL pointer.  Reorder so the allocation and setting of the trigger
drv_data are both done prior to interrupt request.

> ---
>  drivers/iio/light/st_uvis25_core.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, built with
> the IIO core as modules and with the st_uvis25 driver unmodified. A test
> module held the probe for 2 s right after devm_request_threaded_irq() with
> a kretprobe and raised a virtual interrupt from another CPU every 50 ms in
> that window: the NULL dereference in iio_trigger_poll_nested() followed by
> the Oops below appeared in 5/5 runs, with the trace landing in
> st_uvis25_trigger_handler_thread().
> 
>  BUG: KASAN: null-ptr-deref in iio_trigger_poll_nested+0x28/0xf0 [industrialio]
>  Read of size 4 at addr 0000000000000500 by task irq/26-uvis25/85
>  Call Trace:
>   <TASK>
>   kasan_report+0x96/0xd0
>   kasan_check_range+0x39/0x1c0
>   iio_trigger_poll_nested+0x28/0xf0 [industrialio]
>   st_uvis25_trigger_handler_thread+0xcb/0xe0 [st_uvis25_core]
>   irq_thread_fn+0x45/0xb0
>   irq_thread+0x275/0x470
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000500
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> With this patch applied the same test gave no report in 2/2 runs, with 39
> interrupts injected inside the window each time. The module builds with
> W=1 and with the default options, zero new warnings, and
> checkpatch --strict is clean. The patch applies to master b3b75d4f18c4
> with git am, where the order in st_uvis25_allocate_trigger() is unchanged.
> 
> A reproducer is available privately on request.
> 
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

