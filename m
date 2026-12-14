Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=S9dhUzYyWBLJaDSA4dt5NEaKMvFREwsOg27D6NEmROoATYczHiOWh7tUdHDopluHa7Qw
	 wsnNI5OHKelWwItqAkqeKwdg5iz0hNUjFWVYKRDWIQGT5V/xStVmP9uZhG2AaUJIC6DZj
	 I1/RWhTnsGSr+fes9VuKGaRFkSO2F97zcVCCyZBafCztS7/zZttRYM6GPuIRGDONMnqvk
	 yNk1+OnmXkhDrabSs6I8ot+4t4p8yZjbEnAyCamDszXa1GaT57jQJrXX1QGLPHZWH1HNq
	 NCPpjHX85vqwyzAHMWnS/Ckq8P7Nw8lOAc+O7f4FPQpjFMCgWIHydROs1wUSY1D/G0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9FlaywQ/yhp3SJ+JOdqxxGC0mJJHmxEPQchFe75oRaE=;
	b=sZRSqdOgNk0NDXYChDY5QM6BhCCaIrNzXU5sPO/8+nxO6jya4yiyfLugvsQb9HLCrllP
	 e33AtwMeMh2dPXHbyrDqWxg70oMUFiAgBh83suFMgMXdaKBps3UkP8VUyWvsc0N7KSH6b
	 so3Wjl4thf1sPL/9HuKSjJ3KWlmlKxn9gBmlvheOKPnNfbsJaM1RTBTV/HNDFbZ1M2R5U
	 M/BmI1+lIYq1SPZKfvDYcmOZs+rwKWhjzdp0te7dKm4GBfcrqKAqDtaRSiSUZ+1gp3s7o
	 U2u+zDnUoTRPUniNe7jjz/w3P+ccx1Hp1EIqWtZNAO1cZ/XX64XP8P88WWsldVhtIwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTYeng55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5425606A6B3;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTYeng55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1691F01576;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=9FlaywQ/yhp3SJ+JOdqxxGC0mJJHmxEPQchFe75oRaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LTYeng55vQPgy0iL57nWtAo7JzLz4KwAyx3rTEiC9MFrpOZpIOJzHt9Zv/VpX+3po
	 BS7Y+8narrgFki3mbmBZI+XhVon5yHHdlKVxPyNSjpzPOgucWyQaZUV2AftjXXPVs4
	 Riyly0gXicEvd6E7PkOWYvRfOUviehZfIqv5hax6fpQNQ60VXPzMN66AmYrxOB0HP5
	 H4IR8qwbPFyoN3ucSXSNdySKwYIXyffXe6ajyN+AE9KFtl3fGsG0e7mwYAWIMlb3OO
	 llVVhFFql50gaO29Jk1Ilw4ulpyGMaZkNTmRYnCxJnenjwk0cfw2P4DlVjYQhW9/gB
	 AfTKJTHe+i98Q==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Benjamin Fair <benjaminfair@google.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, Tali Perry <tali.perry1@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-iio@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Patrick Venture <venture@google.com>, Jonathan Cameron <jic23@kernel.org>, openbmc@lists.ozlabs.org, 
	stable@vger.kernel.org, Nancy Yuen <yuenn@google.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH] iio: adc: npcm: initialize the wait queue before
 requesting the IRQ
Message-ID: <20261214-armored-tarantula-of-contentment-fc3779@quoll>
References: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:48:53 +0800, Yuanfu Xie wrote:
> npcm_adc_probe() registers npcm_adc_isr with devm_request_irq() at
> drivers/iio/adc/npcm_adc.c:249, but initializes info->wq with
> init_waitqueue_head() only at :278.  info comes from
> devm_iio_device_alloc(), which zeroes it, so throughout that window
> info->wq is an all-zero wait_queue_head.
> 
> The interrupt line is live as soon as devm_request_irq() returns, and the
> window also contains calls that can sleep (devm_regulator_get_optional(),
> regulator_enable()).  Before :249 the only access to NPCM_ADCCON is the
> ioread32() at :240, which computes the sample rate; the first writes are
> the REFSEL updates at :263/:274, still after the request, and they leave
> the other bits as they are.  ADC_EN and INT_EN are written only at
> :281-:284, after :278.  An interrupt from the controller in this window
> therefore needs the ADC and its interrupt to be enabled already, for
> instance by firmware or the bootloader.
> 
> If NPCM_ADCCON_ADC_INT_ST is set in NPCM_ADCCON when npcm_adc_isr() runs
> there, npcm_adc_isr() takes the branch at :106 and calls
> wake_up_interruptible(&info->wq) at :108.  __wake_up_common() then walks
> wq_head->head, whose next pointer is still NULL, and follows the
> resulting pointer in interrupt context.
> 
> A trimmed report from an x86_64 KASAN build, with the unmodified driver
> and an interrupt injected right after devm_request_irq() returned:
> 
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x5f/0x140
>  Read of size 8 at addr 0000000000000000 by task repro/87
>  CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <IRQ>
>   __wake_up_common+0x5f/0x140
>   __wake_up+0x36/0x60
>   npcm_adc_isr+0x77/0x90 [npcm_adc]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_simple_irq+0xdf/0x100
>   irq_sim_handle_irq+0x165/0x170
>   </IRQ>
>  RIP: 0010:__wake_up_common+0x5f/0x140
>  RBP: 0000000000000000 R08: 0000000000000001 R09: fffffbfff0c48714
>  CR2: 0000000000000000 CR3: 000000000a36f005 CR4: 0000000000770ef0
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> Move init_waitqueue_head() above platform_get_irq(), so the wait queue is
> usable before the handler can run.  The error paths below that point do
> not change: init_waitqueue_head() initializes a field of the already
> allocated info and takes no resource, so no failure exit needs a matching
> undo.
> 
> Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU guest on Linux 7.4-rc6 with KASAN and lockdep.  The
> npcm_adc module was built from the unmodified source; a test module
> provided the device tree node, the clock and reset providers, an irq_sim
> interrupt controller and a RAM page as the register block, preset
> NPCM_ADCCON_ADC_INT_ST, and injected interrupts while a kretprobe held the
> probe for 1500 ms after devm_request_irq().  The report above appeared in 3/3
> runs.  With this patch applied, the same injection in the same window and
> again after the window produced no report and the probe completed, in 2/2
> runs.  checkpatch --strict is clean.  The patch applies to master
> b3b75d4f18c4, where the order is unchanged.
> 
> A reproducer is available privately on request.
> 
>  drivers/iio/adc/npcm_adc.c | 4 ++--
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




