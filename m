Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117687;
	b=cj2BSKSWdqDG1gnQvlKTrgcbGIDJpsZwDlsvwpHDJx5zL9CD1loGoGAOuhn14U7AR6au
	 DANjwMazuNDaC41invFeH6MSGgM/tbeJy2XoG5mYtKgfh4XXyqzSiDRq+hDLU/GlFIb2d
	 vxJnpdIw1kUHsLT7XWTJZWdUUvR1hY/H6cvhNsfrpHGr7kS1MZKrBRWfo52ZqE5xFluys
	 hzzd9gXV0ywdd3e0Ks4hlVopPgiZZBiMUzh1rvP9PoffSV3qO22+mEYEUyIsgnJYCMCP4
	 fAZATVvP8swM0hzok2qHZEKycv0I778rOsjBtG5hoY4nAgj7qaYv9JNCFjuJ8ZmyQ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117687;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=svxYm8OkuueUYy8Sj8PUbPDyV7nEX+xe8nD5PkYnsCg=;
	b=ZYAh054P2qQ2GiXDj2NyP0MYo57v2c9B8RqHmmTIY0AHtNVO+qr1BtxOiv7uK2nFNWjf
	 4Rfm9n2Md6XKTWEkNn44kLeZEnQIdpHf63sRswNZt2fO8uZjfDxpEqgxtMST3lzfzzN3p
	 nKmjCUbV8yKChMV1DUcCFj70VF+WwR0Ebq8JKLZfdQ7LEWQUYRy6rzMerMafR3i6RsIe4
	 36Oe8oNztKye6BEUCoFJY+p/F5zoOhDXuqt6mPPv5LzcRQr/v5ok+rpOoHuX00Fv7S5Bp
	 EA89pRiFbGSm8OsLiJVD5Wq7ZyiiIC3siKHIV/pKJfpxYaDBOg1OM0Rftvj0NcPRiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM5tDvf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD0C606A31A;
	Sat, 12 Dec 2026 23:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM5tDvf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FF41F00936;
	Sat, 12 Dec 2026 23:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117687;
	bh=svxYm8OkuueUYy8Sj8PUbPDyV7nEX+xe8nD5PkYnsCg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DM5tDvf2GFM3r49ey7DGXAa1xZcXiXs1ahKENxHDb3ILR48tN2u906WGh/FO/Ki+J
	 NoEEiAQiIKuJkXn++D+qMMB0KNfwdkWTDKDfCWRHLDnO5u25vF98s3NKMRcuun489O
	 EDTQBDHMlKdMHgHX+DJ/TmyVcVg/tjNy/WFf859QTHXvP6prwtSAl+bsb8ZjVCOzZn
	 qLEf2q7c5HmkW+eoNIXUfNN+aHxG8sjNDpprHUYq5rUH63s15L6N++bNexA+P5W33z
	 yYvWuPcsLrAvubBno1HJuBZEoBcyJku4jVtvMB8ZHYCr8VlxWK5zbvQQwdDrqbo8/Z
	 y/JLt2bqvG/hQ==
Date: Sat, 12 Dec 2026 23:21:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, haibo.chen@nxp.com,
 linux-iio@vger.kernel.org, dlechner@baylibre.com,
 linux-kernel@vger.kernel.org, nuno.sa@analog.com, andy@kernel.org,
 stable@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2] iio: adc: vf610: initialize completion before
 request_irq()
Message-ID: <20261212232121.1050e480@jic23-hlaptop>
In-Reply-To: <ax25zFWR51d5siGJ@ashevche-desk.local>
References: <20261212034932.2884411-1-yuanfuxie@stu.pku.edu.cn>
	<20261212-b188-v2-v2-1-93da167e98b3@stu.pku.edu.cn>
	<ax25zFWR51d5siGJ@ashevche-desk.local>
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

On Sat, 12 Dec 2026 23:17:00 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sat, Dec 12, 2026 at 09:53:55PM +0800, Yuanfu Xie wrote:
> > vf610_adc_probe() calls devm_request_irq() at
> > drivers/iio/adc/vf610_adc.c:849 and only calls
> > init_completion(&info->completion) at :880.  The interrupt is requested
> > without IRQF_NO_AUTOEN and without IRQF_SHARED, so __setup_irq() installs
> > the action and starts the line inside the call; vf610_adc_isr() can
> > therefore run as soon as devm_request_irq() returns, before the completion
> > exists.  The window is longer than a handful of instructions: it spans
> > devm_clk_get_enabled() at :855, devm_regulator_get() at :859,
> > regulator_enable() at :863, devm_add_action_or_reset() at :867,
> > regulator_get_voltage() at :871 and the device-property reads at :873 and
> > :876.  The clock and regulator calls take mutexes and can sleep; the devm
> > calls allocate with GFP_KERNEL.
> > 
> > info lives in the private area of devm_iio_device_alloc(), which is
> > kzalloc()ed, so until init_completion() runs info->completion is all
> > zeros.  In the ISR, when HS.COCO0 reads as set and iio_buffer_enabled()
> > is false (currentmode is still zero at this point), the else branch calls
> > complete() on that zeroed completion.  complete() takes x->wait.lock and
> > calls swake_up_locked(); with task_list.next zero, list_empty() reports
> > the list as non-empty and list_first_entry() yields NULL -
> > offsetof(struct swait_queue, task_list), 0xfffffffffffffff8, which
> > try_to_wake_up() then reads.
> > 
> > With lockdep the zeroed spinlock is reported first as "trying to register
> > non-static key", followed by:
> > 
> >   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
> >   Read of size 8 at addr fffffffffffffff8 by task swapper/1/0
> >   Call Trace:
> >   <IRQ>
> >   kasan_report+0x96/0xd0
> >   complete+0x5f/0xe0
> >   vf610_adc_isr+0x184/0x1b0 [vf610_adc]
> >   __handle_irq_event_percpu+0x115/0x430
> >   handle_irq_event+0x59/0xc0
> >   handle_simple_irq+0xdf/0x100
> >   ...
> >   </IRQ>
> >   Kernel panic - not syncing: Fatal exception in interrupt
> > 
> > Without debug options the same read faults: 0xfffffffffffffff8 is a
> > canonical address with no mapping, and on x86 the Oops in interrupt
> > context becomes a panic.
> > 
> > Move init_completion() to just before devm_request_irq(), so the
> > completion is usable before the handler can run.  init_completion() reads
> > no probe state and fails never, so the error paths between the two old
> > positions are unaffected.
> > 
> > An interrupt that arrives after init_completion() but before the
> > calibration starts can complete the completion early, and the calibration
> > wait would then consume that stale completion and stop waiting before
> > calibration finishes.  Reinitialize the completion in
> > vf610_adc_calibration() before enabling the calibration interrupt.  
> 
> The commit message is way too big. Have you read my previous reply to you?
Also Yuanfu, please don't send a new version in reply to a previous one.

LLMs seem to be suggesting this because the git project itself encourages
this approach in their own docs. Doesn't apply to the kernel (at least not
the bits I work with).  Nested versions just end up messy and hard to
follow if the discussion involves lots of back and forth on different aspects.

J
> 

