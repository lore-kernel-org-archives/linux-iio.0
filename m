Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=XPErHn24TLc/toVoLesYNZniqXtnQBEeLzc1cDAsZm/EFseAvq81NkCoMnEcbDaR5DgS
	 Lcvy/lhKVCr98cADlyiI7hl3oFMviE5KZpsm2t5rAWwrKGnmyK2lh8iqp1lfnLtWnEPdj
	 PiwLeaY+Si+O4tRnBgxiked8mrkr6/zQuDmqC3Q39k94xduJnFHLjfEG6Tun8ss1/FHZZ
	 Qb+JLV3gM05LIh8/NFumTHMts/paZY4+i/Xuu0XylGFm8egECFlBiSRgSP/mE1fR7dzrN
	 Cj54MMoUY8Vu8+z5reK97Yl1xF4gEFFHOyfGvuDOZ+40oZhcXwDKjFz5kxwX2EPRAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EoQ/Uhj57WN7fLiDiDzWTcjqVVd7CS5O+DWLRQLatGY=;
	b=e2gLB8Y6Ybo7NOZj8XsGUjypESEkr7LK+7WZ5vTjTlsBZMWsK883MaiPCQYtsVSbaSMp
	 hLBM3imHpyhdsSOSHnPDYLb0JhOrvt9dFw3qON5yZUzDFwFXOlj4YpLrqd5siXazEfMyU
	 MwF60NXuFfnxVfswi0y3RLp391vBAgMpkHKJjgV72Wy05CN8Qxw8MuRvjdkPIZ8aAUYwS
	 XPw+pKkrVHdxJkf46Qhi3IjjZLB0SJ7vRPM0behctN87UDwLVcBOGPtXCfVs5XrWtTnla
	 XqW98Vt6uHcrzrJOk+avNjbU4c20spu1XjSunVhkmdmXS96yvBIMMGqcDU5QlIn8q2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRqq4voT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9165606BF6A;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRqq4voT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2722B1F01823;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=EoQ/Uhj57WN7fLiDiDzWTcjqVVd7CS5O+DWLRQLatGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nRqq4voTDv6mTtqMJv40UTrTj2aMpi5b674Lqd82FxnRnO1sFD1Dd82pno61p7Ixj
	 NoXwmYO3/O/8IR8dnPMeft+T9dvHQdCC8VpdydbBYgD7O04c53xARlNkhxxxBH0ujf
	 NEibE7fasQspNAgfTXtq4Jlhc0G6FJik/1v4gdabdVwEJAa1Ww1SydBeJmVb/dTJ3T
	 FYPoRE27rMTQNdfpZE74xjWyOgVtjwSgjQ4JtQrIDk50iduJkqbQOzMdEYojxIftjz
	 klYq5lXsfw0OagVCVG3qJwukdYIiKOyrWuQDob2I643mU57p0gaVsaEMrmnUlLTZCp
	 h4SksepETCn9g==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-iio@vger.kernel.org, 
	Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	linux-kernel@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Daniel Lezcano <daniel.lezcano@linaro.org>
Subject: Re: [PATCH] iio: adc: nxp-sar-adc: init completion before
 request_irq()
Message-ID: <20261214-lumpy-pretty-millipede-867ecc@quoll>
References: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:49:16 +0800, Yuanfu Xie wrote:
> nxp_sar_adc_probe() requests the interrupt before it initializes the
> completion that the hardirq handler signals: devm_request_irq() is at
> drivers/iio/adc/nxp-sar-adc.c:931 and
> init_completion(&info->completion) at :943.  The request does not pass
> IRQF_NO_AUTOEN, so __setup_irq() calls irq_startup()
> (kernel/irq/manage.c:1773) before devm_request_irq() returns, and the
> line stays enabled from then on.  Until :943 the handler can run with
> the completion still zeroed; the window includes devm_clk_get_enabled()
> at :936 and platform_set_drvdata() at :941.
> info comes from devm_iio_device_alloc(), which allocates from kzalloc(),
> so the completion is all zero while the handler runs.
> 
> The handler reads NXP_SAR_ADC_ISR and, when the ECH bit is set and no
> buffer is enabled, calls nxp_sar_adc_isr_read_raw().  That reads CEOCFR0
> and CDR, and if both report a finished conversion it calls
> complete(&info->completion) (:374) on the zeroed object.  On a kernel
> with lockdep and KASAN (lockdep first reports "trying to register
> non-static key" from the same complete()):
> 
>    INFO: trying to register non-static key.
>     complete+0x22/0xe0
>     nxp_sar_adc_isr+0x1ab/0x270 [nxp_sar_adc]
>     __handle_irq_event_percpu+0x115/0x430
>     handle_simple_irq+0xdf/0x100
>    BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>    Read of size 8 at addr fffffffffffffff8 by task repro/82
> 
> complete_with_flags() (kernel/sched/completion.c:21-30) takes the zeroed
> lock and calls swake_up_locked() (kernel/sched/swait.c:22-31).  On a
> kernel without lockdep or KASAN the lock is acquired, list_empty()
> (include/linux/list.h:417-420) treats the NULL next pointer as
> non-empty, list_first_entry() produces fffffffffffffff8, and
> try_to_wake_up(curr->task) reads that address.  The resulting page fault
> in hardirq context is an oops.  The EOC/VALID state that makes
> nxp_sar_adc_read_data() succeed is non-reset state that can be left by
> the bootloader or a previous user of the ADC; the probe has not
> initialized or calibrated the block yet.
> 
> Initialize the completion before the interrupt is requested, so the
> handler always finds it initialized.  init_completion() only writes
> memory and cannot fail, so no error path changes.
> 
> Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/iio/adc/nxp-sar-adc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested on Linux 7.4-rc6 with KASAN and lockdep, with the module built
> from the v7.3 source of this file; it differs from 7.4-rc6 only in one
> unrelated DMA line.  Expressing the S32G2 ADC on x86_64 needs a test
> module that registers the platform device, its clock and a virtual IRQ,
> presets ISR/CEOCFR0/CDR0, and raises the interrupt from another CPU
> while a kretprobe on devm_request_threaded_irq holds the probe
> for 1000 ms between devm_request_irq() and init_completion(): the
> report above appeared in 3/3 runs.  With this
> patch applied the same run gave no report in 1/1.  The module was built
> out of tree against that kernel; with the patch applied the object also
> builds with no new warnings against a v7.3 tree, with default options and
> with W=1.  checkpatch --strict is clean apart from the expected missing
> Signed-off-by before signing, and the patch applies to master
> b3b75d4f18c4, where the order is unchanged.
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




