Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=MpWBFYw+XIH3UIg8JG7PHQgbkcV4zAX+9e0kBBAROUiO50v0NjVVzJEjxqSnOmVUUzH7
	 Ft2RIJYu4Ap835MBPlOHM+JpbwpyuqXSZSnEYjXXuJdp8NywMDvfzIjeXT5j49oiWJuPl
	 FeLppsAeZCTxjnwpvrtYQX9SO4cnp6AVIxZLA7ZbMw+3RI+KWv3p8AOQjLLbdSDYjXLf8
	 QKiN0/5GtoyDgKn4+nl6UtnhhXIm7RIle2tjk6DRHMXMnhV8/eAU29GXNntufMWRmlqeq
	 hoQ5DDSkKYTLC/cy23QPH7xiIs83tUd+n1msY4TBqZqV3QuLfuOzoVoX1X8Gmz6dIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aov1G5ljs40UPiMtxmQwywm8SucpM19HMAGhfOddT0k=;
	b=sAaqvd8YV0Hz/9gl/XWhJSJlpkI6J0C3cUfJV3yFtuvZ4fs6ESx9e8GYlTl/mE3m2Np3
	 fJ/GyysKivAMEUbeZw7WnJT/e4CjdjyfaOKbgnnm2W4wz0tr1A8JVKAkVlN3XoqXJeIHD
	 9LW5HgAzdRQAuQcpgch6gkbcNfNBadKcXNfg6QV5qfwmYy4ibnjAVmD1+e7AOo13iN2Ns
	 F+eir3pVONnnms3PsbAyAGaeGcepoE3AATKKBmBpyyDH4eXBBG9CVIfK0N/YgVxKQBK5+
	 7TWo7hDJl8FoXmxwnjp3plK1oiI4WX6L4tPX9XgKz8NFYRL2LG+58v8pYmnbd0TbDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZT0xISg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3442A606A6B7;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZT0xISg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69ED41F01566;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=aov1G5ljs40UPiMtxmQwywm8SucpM19HMAGhfOddT0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YZT0xISgTiIvobIqFwlgAarD/UrmWTUUdm0ewFMFc4wpHlzi86SEbUIjpKcqr3LDD
	 oAbPlK8YrBX16rOW/QWpHC/lOzPQWJmOsFs+YALZYUChSNRaw9tTng0bUkphBLIfR3
	 udALOk6vk4LW7rXB4VT5ubDKusTD+yF4d4njCGth6t0EIiwz8yiRZMxk2rF7q31Hz5
	 TswiZlItnPYl05D09fx2anO5wO5x7ix8rnlG+eCzU5fR1DJ+IAa+gb7cB9y86Ox1mf
	 DNG/yu6IXYXdYo4I/ox1E+n8xNSKAi1wahvHyq817fPsrB1uyjA+59zTQHOGOS0v2S
	 CwfS+9z/BOxWQ==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, nuno.sa@analog.com, haibo.chen@nxp.com, 
	stable@vger.kernel.org, dlechner@baylibre.com, linux-kernel@vger.kernel.org, 
	linux-iio@vger.kernel.org, andy@kernel.org, jic23@kernel.org
Subject: Re: [PATCH v2] iio: adc: vf610: initialize completion before
 request_irq()
Message-ID: <20261214-venerable-jacamar-of-thunder-c1ca3d@quoll>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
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
In-Reply-To: <20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>


On Sat, 12 Dec 2026 21:53:55 +0800, Yuanfu Xie wrote:
> vf610_adc_probe() calls devm_request_irq() at
> drivers/iio/adc/vf610_adc.c:849 and only calls
> init_completion(&info->completion) at :880.  The interrupt is requested
> without IRQF_NO_AUTOEN and without IRQF_SHARED, so __setup_irq() installs
> the action and starts the line inside the call; vf610_adc_isr() can
> therefore run as soon as devm_request_irq() returns, before the completion
> exists.  The window is longer than a handful of instructions: it spans
> devm_clk_get_enabled() at :855, devm_regulator_get() at :859,
> regulator_enable() at :863, devm_add_action_or_reset() at :867,
> regulator_get_voltage() at :871 and the device-property reads at :873 and
> :876.  The clock and regulator calls take mutexes and can sleep; the devm
> calls allocate with GFP_KERNEL.
> 
> info lives in the private area of devm_iio_device_alloc(), which is
> kzalloc()ed, so until init_completion() runs info->completion is all
> zeros.  In the ISR, when HS.COCO0 reads as set and iio_buffer_enabled()
> is false (currentmode is still zero at this point), the else branch calls
> complete() on that zeroed completion.  complete() takes x->wait.lock and
> calls swake_up_locked(); with task_list.next zero, list_empty() reports
> the list as non-empty and list_first_entry() yields NULL -
> offsetof(struct swait_queue, task_list), 0xfffffffffffffff8, which
> try_to_wake_up() then reads.
> 
> With lockdep the zeroed spinlock is reported first as "trying to register
> non-static key", followed by:
> 
>   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>   Read of size 8 at addr fffffffffffffff8 by task swapper/1/0
>   Call Trace:
>   <IRQ>
>   kasan_report+0x96/0xd0
>   complete+0x5f/0xe0
>   vf610_adc_isr+0x184/0x1b0 [vf610_adc]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   ...
>   </IRQ>
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Without debug options the same read faults: 0xfffffffffffffff8 is a
> canonical address with no mapping, and on x86 the Oops in interrupt
> context becomes a panic.
> 
> Move init_completion() to just before devm_request_irq(), so the
> completion is usable before the handler can run.  init_completion() reads
> no probe state and fails never, so the error paths between the two old
> positions are unaffected.
> 
> An interrupt that arrives after init_completion() but before the
> calibration starts can complete the completion early, and the calibration
> wait would then consume that stale completion and stop waiting before
> calibration finishes.  Reinitialize the completion in
> vf610_adc_calibration() before enabling the calibration interrupt.
> 
> Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Reinitialize the completion in vf610_adc_calibration() before enabling
>   the calibration interrupt, so an interrupt delivered between
>   init_completion() in probe and the calibration wait cannot satisfy the
>   wait early.
> 
> Link to v1: https://lore.kernel.org/r/20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was run in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and
> lockdep, with vf610_adc built from the kernel tree source, a stub platform
> device whose HS.COCO0 reads as set, and a 1000 ms kretprobe after
> devm_request_threaded_irq() so the IRQ fires inside the window: the
> unmodified driver produced the zeroed-completion report in 6/6 runs; with
> the v1 patch the same run completed with no report in 3/3 runs. v2
> compile-tested with default and W=1; v2 runtime negative control was not rerun.
> 
> A reproducer is available privately on request.
> ---
>  drivers/iio/adc/vf610_adc.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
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




