Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=hUJmmKdFwGf1Q2ChHGp4BvYFwZVcxV26QJceaPiiLSkjZAqM4q090kc63vEppTPeSNZL
	 I/O0lY0SA2sYfi/c2YlehRjfm10xQBft8HQ2SJ1AvD1+FB5oyRdHcqPmHOi4WL+MIYMTK
	 BWL/57APnJQOORhtJGf307qX13qpcp8dcLtDRalWOUTarMgVBpIcgq/7/sv1DGlgngPzS
	 qNRRla0acYcHP2yEbgHcQA7Pm8tGwNt3V8kCie3EN+t1gtyzjBuspb0nzY4OwUq+XxvCW
	 ODYzcoX1jqStWD3Pgf+DJokvN0uUJf50UdWxtS0Xy750jRi9ZovoiLOAjqm6bQUs5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fil2uKrzja4K4UQZzrE41jximdiYnvD3CVOnPAP6klM=;
	b=tbSy+mxyBhpH3phY9p4DpmFZERx0i3W77ENyht1fCJI3UXYCs65HMv9R4gl++GTaqyDl
	 LPNVEZN3W5rWy2ckgGp8D7GxTC90rB86ZtjTgMsIUx5h2ryre62q/0ZGPb4Ii5DTQEBcx
	 xtIjnfyuuqdDlEtIf4t8+eO1S9q5cB0aUxL8jdo63cnzAH45Me2kk8Saa2ycqGidudO37
	 IbkXodkjt8/BPRbKulBk0LpEN55dAVFdupx3rHt1bPpwIluUVKyh3mEE+wSKXTy5AqH2S
	 R+mRqnFitbz4Hu2YaJmIlXBwXT4+7ckzB+s9m8j5WqoZmGF2Ehub+ed8gmxQK9/CntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZknfCl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E946E606BF6B;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZknfCl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C54E1F01D62;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=Fil2uKrzja4K4UQZzrE41jximdiYnvD3CVOnPAP6klM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hZknfCl0We4ohQ7oz8A0HeW209orumge94LOoitf08475m7gGRuOx5lqspo5fTRPW
	 Thp7/vL0nhbrCcaEW9WNLwYmrtrWG0hKUfT0W5jNg8oOraU48gkNJJs771PqjtTnBr
	 JLwyKIcjJTjMGABAM2SR3HiaPReB41q1cw7SVjggp6QYHtcyS/zu/485MF/AHpN2bf
	 s/Pi8beHFbONfzvSdMMuDzGuKlbkXELBJ6ggxWQer/KLBubHBGDa9Xvj4e3OBAwb0r
	 VfP4UoivVrMY24KvLeDyPqhDTOrYOOYfEVOfsKPGlExCW3e3+8DwYRxoEK22xn1+xu
	 oj/FgC0qLVKMw==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: adc: berlin2-adc: init waitqueue before requesting
 IRQs
Message-ID: <20261214-elite-fluffy-leopard-f0ac33@quoll>
References: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:48:10 +0800, Yuanfu Xie wrote:
> berlin2_adc_probe() requests the ADC and temperature-sensor handlers at
> drivers/iio/adc/berlin2-adc.c:319 and :324 but initializes priv->wq only
> at :329.  __setup_irq() publishes the new action with *old_ptr = new at
> kernel/irq/manage.c:1796 and releases desc->lock and request_mutex before
> it returns (kernel/irq/manage.c:1814 and :1816), so the ADC handler can run
> as soon as the request at :319 returns, with probe still anywhere between
> :319 and :329, including the remaining steps up to the second request at
> :324.
> 
> priv comes from the zeroed allocation in iio_device_alloc()
> (drivers/iio/industrialio-core.c:1755), so during that window
> wq.head.next is NULL and wq.lock has no lockdep class.  If the handler
> sees DATA_RDY set, berlin2_adc_irq() calls wake_up_interruptible() at
> :254, __wake_up_common() (kernel/sched/wait.c:97) walks wq.head at :105
> and dereferences the NULL list entry.  With lockdep enabled the zeroed
> spinlock is reported first as "trying to register non-static key"
> (kernel/locking/lockdep.c:1024); the dereference itself is reported as
> a null-ptr-deref in __wake_up_common().
> 
> The report from a KASAN and lockdep kernel with an unmodified module:
> 
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
>  Read of size 8 at addr 0000000000000000 by task repro/90
>  Call Trace:
>   __wake_up_common+0x5f/0x140
>   __wake_up+0x36/0x60
>   berlin2_adc_irq+0x14d/0x160 [berlin2_adc]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  RIP: 0010:__wake_up_common+0x5f/0x140
>  CR2: 0000000000000000
> 
> Move init_waitqueue_head() to just after iio_priv(), before the
> interrupts are requested.  It only writes priv->wq, needs nothing that is
> set up later in probe, and allocates no resource, so no error path
> changes.
> 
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

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




