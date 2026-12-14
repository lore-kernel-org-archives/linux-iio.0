Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=j+JvgIGEwwnRqJR4iOqSpQoCCKWz7NdU2G0seDRU33xNn1v6lTBK1CUrWtRedBJ3st1l
	 JB0fmkBzTXBFHqgsrDSzrh0oiQ6VK3YP/NJ/SZCt5hGfYDn8ipzW/nN8pNA9jnKGgYb7h
	 e3EANY/z0H8v9TK3POCb2VnhdgmE/7ACAOKrAo/GEK0B4nDirvnAI2slMu8T2abYGiOMX
	 2CGsNzZRogwSdrUKA8+z3Ixxm8acEtSKRgFh/8+GjKmg0+9oi61CoBfmMZHMtZzp+KMso
	 6VspzkHbteT/HGcIsxhscPWvs9HZfdHqeM++pUD5zPp+TnbsDuwR8hQqlk3ZDdvXhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VlGzd+UKn6+tB/d7Wt4/bPf+EqEIgM74JxU/hrwJyiI=;
	b=H/cUA59xKsXX6RmNgp3SLdW2E6x7LAbogWHp6s9cReTWwAjrb4JBewzMpr3vs8Fs2pSr
	 1UqvUoRwvi/IlNMWBQky9nJ8v+ukj597tiyGTO62g0afUKOon8hqqn43jG4GAOwRD2fGs
	 2HYT3+dXoY2k2tQgHPBPdolNtZYMB5TWU1xh1RzYR8eyZWlqfV56QT98PvaRDtG4y7n1D
	 7FomnzDr/IQhGW63BswqNk5jzTrXvJaQvwD/mINNrogezQLl1OcQP4ug8SqXRhcQwx7nh
	 YC6/TIFW4vmsI1Wvq0RKZT2fSh2hjPIa+YKmFMprV7KmSEUh9UQwQVCE0+u/RQW+9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbjrD0qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CC8606C820;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbjrD0qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831A11F01574;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=VlGzd+UKn6+tB/d7Wt4/bPf+EqEIgM74JxU/hrwJyiI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NbjrD0qe4M8la59YZSp/HOPZTO7WuSxprO/cUbfW8fmLc4FTm4nRARYOcQKq3KWYG
	 kcyON62UBqvKswRdn6I4NW+XKw7K8yqriUhwrOZKBR5mgKzQQR4wKIJlhTPRjUTQzq
	 aNwkUvjCcByVDb7NK9i83tJSlUQeGayya8DmotztF0ReMBVN7oUyvGiTkYJNyAsbPR
	 /aeyiO4QWMm+jphKdgxm8U5dioA80O1YzdMFBLCHRafGGuvv3L7h53rR5k9tIhm0hW
	 jT3PHom52Nwe+lhQ+o6nnaK8JJIBRKmV+0wXeSIlrw1IGlWPx/g+o1OnXQwJwIr3bh
	 GnUyfDZR48QSQ==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, imx@lists.linux.dev, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Haibo Chen <haibo.chen@nxp.com>
Subject: Re: [PATCH] iio: adc: vf610: initialize completion before
 request_irq()
Message-ID: <20261214-inscrutable-annoying-wrasse-7a7937@quoll>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:49:31 +0800, Yuanfu Xie wrote:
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
> Fixes: a775427632fd ("iio:adc:imx: add Freescale Vybrid vf610 adc driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and lockdep,
> with vf610_adc built from the kernel tree source.  QEMU has no Vybrid ADC,
> so a stub platform device provides the fsl,vf610-adc device, a fake
> register page in which HS.COCO0 reads as set, and a virtual IRQ; a
> kretprobe holds probe for 1000 ms right after devm_request_threaded_irq()
> returns, and the IRQ fires from CPU 1 in that window.  Unmodified driver:
> the report above in 6/6 runs.  With this patch applied, the same run gives
> no report in 3/3 runs (the window is opened the same way, the IRQ fires,
> and the probe completes).  Runs without the widener were not tried.  The
> driver object builds with no new warnings on v7.3 and on 7.4-rc6, with
> and without W=1, before and after the patch;
> checkpatch --strict is clean, and the patch applies to master b3b75d4f18c4.
> 
> A reproducer is available privately on request.
> 
>  drivers/iio/adc/vf610_adc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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




