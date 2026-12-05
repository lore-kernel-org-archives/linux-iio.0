Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432739;
	b=mfStiOlO2NFtd7GpyHqQXrNUkPUK6OZa3biioFK0QS8aN6ULZBBennZeO0PAn/gPVkKC
	 bcGuaQKbD6fmXMQGZxxNukMJKwyYh0pJuN7puzoK/B7dM4Lia4/xfBUe5x0FbdhFV+fcP
	 zfjRxngCf352+ToStoWto36vpgvTXhW7arqeEfg5YlY70UrhIn3U31yPWnw8y51jOa+rI
	 JG1ZBFe4iOBk/I7aZ4elXmsawKPOVswjXGOoGlTUqGisHnjg4wFxUEdJ54ofPB3UvFljo
	 VLh0+IZPyx3S7zZl7SXu0llYGaRsFlaAE4/8kOZZ/KQ1qerUr3MNrwaFfbKyu8MGPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wI6AbDnIl1cY6OeEk530FyeUraBaCuRR4erKWKQdRqY=;
	b=PUviDb2DVHkPY2qbNKxuI3CkbFHyC6sJx+mLtFuaIV/ZPil11I6+kIXRZhjoFQQ4ZOlE
	 XR1HyVASigwlXYOSNMmlnHxcOzNAns5kjNu4XoEOkLB3Y0Z1IFNhIpHkvONUb50focfKw
	 /VAdAko2qEpHZ8B+8ZfyKtOQNrcwJJ9os+5/t4wgKSPqjfWM0yZBxzwJ7zE89FrMYkjgV
	 oEXzFOi9GLTJz6dHbdvkNSz7qFXUE+3lkhin1qQN8ERl9rW1BIaHWemqro1Jvnt6ncSxj
	 zLc3cr9GSvJpNUw5EOYPFm12OoOaPKpE5bsJkPl4yjQZl7Ixtk1I4LLdMgE5RUyuHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml4XvDXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561A0606A322;
	Sat,  5 Dec 2026 01:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ml4XvDXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95DE1F0092B;
	Sat,  5 Dec 2026 01:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432739;
	bh=wI6AbDnIl1cY6OeEk530FyeUraBaCuRR4erKWKQdRqY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ml4XvDXJP3uyqEGI+JIYkLz6wyduaFp0joapFs9J3kuFnfdPLcr3Xk4LHcbrDE8sd
	 u/LBhPusaHi+IL6P/Bzs9uSHRiLh5yYPjmc5tRoeABiQyNKIBfE1bj2wQXEByzNX5I
	 4usccFSxOUeBb1XbQOEei73NBS1wmD8Ml49yisoZJyDPPa7APlZ8zZjHMax/7tpAh9
	 z2JF2jDf+JKt0AdyG8BdKGpgcvbqYOyJkk8cWOMgylXHoQDTUAeQGfhy3YyStt3AO4
	 e2lKD1WjwoGXLduBAy09TgYGtp97a30Ihu9PMgE9QCwnVOyhBej9f6LrGKqrYU51jz
	 1iuayK7t2zdoA==
Date: Sat, 5 Dec 2026 01:05:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Cc: <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michal Simek <michal.simek@amd.com>, Sai Krishna Potthuri
 <sai.krishna.potthuri@amd.com>, Prasanna Kumar T S M
 <ptsm@linux.microsoft.com>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
 <amitrkcian2002@gmail.com>
Subject: Re: [PATCH v2 0/3] iio: adc: versal-sysmon: Fix interrupt teardown
 and hysteresis, update maintainers
Message-ID: <20261205010519.3ebe3627@jic23-hlaptop>
In-Reply-To: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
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

On Mon, 30 Nov 2026 15:49:34 +0530
Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com> wrote:

> This patch series:
> - Fixes a race between the interrupt teardown and the interrupt handler
> - Validates the temperature hysteresis written by userspace and read
>   from hardware at probe
> - Updates the Versal SysMon maintainers: removes Salih Erim, who is no
>   longer with AMD, and adds myself

The fixes branch of iio is more or less closed given where we are the
cycle and approaching holiday season.

As such I've queued this on testing branch of iio.git for the next
merge windows + marked for stable so it gets backported after that.

Thanks

Jonathan

> 
> Changes in v2:
> - 1/3: Mask all interrupts and clear masked_temp under irq_lock before
>   cancelling the worker, instead of using disable_irq() (Jonathan)
> - 2/3: Explain where the probe-time thresholds come from (Andy)
> - 3/3: Collect Acked-by from Michal and Sai
> - Drop "disable interrupts on shutdown": no concrete failure without it,
>   as the next kernel's probe masks all interrupts before requesting the
>   IRQ (Jonathan)
> - Drop "add over-temperature alarm events" while the userspace interface
>   is still under discussion on the v1 thread
> - Drop "arm64: versal-net: Add SysMon and thermal zone", sent separately
>   to go through Michal's tree
> 
> v1: https://lore.kernel.org/all/20261102122112.1723130-1-amit.kumar-mahapatra@amd.com/
> 
> Amit Kumar Mahapatra (3):
>   iio: adc: versal-sysmon: fix race in interrupt teardown
>   iio: adc: versal-sysmon: validate temperature hysteresis
>   MAINTAINERS: update Versal SysMon maintainers
> 
>  MAINTAINERS                          |  2 +-
>  drivers/iio/adc/versal-sysmon-core.c | 19 +++++++++++--------
>  drivers/iio/adc/versal-sysmon.h      |  4 ++++
>  3 files changed, 16 insertions(+), 9 deletions(-)
> 
> 
> base-commit: 92c9d64c0cf749c8369403a32630562f0e855a6c

