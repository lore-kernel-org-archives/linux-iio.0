Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=kcIogHbDBJZv2K1DovS3P9kbHdetY3ni0P/ZZkwQxqV30RdT6xoGACczdX5hchUVcgoR
	 TI7jrivTagSSlckBi5dUKJC/s3MlqjLQyFZ8NK0XnBjJ7MdeD6a9fjwSdzkKYG4zNaGRq
	 qBFlKOpERhT0XwvKyrb5/MzFVcM/Glrou1VvkPEIBwjZ31bhUOLD0ylqWd0LH726YXpJK
	 ATaFPfOeSYX8riKRdVzNjxj/FjY2uaikHRo9UTsZwNiv9mCmCb+9m1heS0YW72tiNOUFg
	 10+XD2qCvjAwWIbn7zogJAvLfjOdC3GvaLqQw8UsoACV0jl7K5pREfmN0bV5Sdjz6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ouDkjL+6z4n+mJ0QEDZnnzL6KiPC0Xq0bCZ2Lb32NDI=;
	b=rrFz6u0ogmc9P8oTPUSIau0gzlI2dHrUT93pHbAMkR02p5E/lceHfGJpsK2u5hNe4Y0S
	 BwTytz2EnIKZXBu7pHf4c0aIjFHYpSnZDAyQIymHlJRDvT4Q0Sm5vBtUd7ZfFSeFvsBBP
	 OGES1826DLlLJ+M7zPji86EAo1RCpCs7z/LnttkYuXNwf1TM94u77W0OQPMBLXSlgWDg0
	 VmgMSL+K2c+VJodwJt82OlAz8DDwrdBnbhNBC6JV3xfPFQh655n8MQkHP988ar2dX3h4O
	 PUIf1G2aJCKQCdVcyJGAOjnGjSHtEvNsApyhanQ2FdyXX+20YqyrLvEA7JtDbkh2vPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/jMZPrS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8146073957;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/jMZPrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840F11F0282E;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=ouDkjL+6z4n+mJ0QEDZnnzL6KiPC0Xq0bCZ2Lb32NDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m/jMZPrSMOft3BPgWQjmPyYrHQxcQz0zYw6qEJRX67xsoo9W281m6cEbv+ktjbOCg
	 /t9RS6vV5aHlYTilu3dBjvK30VNa+GWPB8qtUSO/DtbPUAvNkv39MzkiWLDt5O5Aby
	 CXCgdNNqRf1G70YEo+AnbXRBB111HCKvYKlwIyZkUoa3xI0RnDUDrdbMVCgTrJHIY1
	 wcCh/85cCG9OLGBydSyMdSlL6oD7dETv4/TCbGUqQIq9VC52X58Inb/eKMrk5bxoEb
	 EncaMD8rk8BADyI7nR9j0WqoJT1t/RPt/GmPNQ/MrKsbJI/HAzVvfIgMgzL2nWc5k5
	 twLzcvXV+QJtw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andy Shevchenko <andy@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, linux-iio@vger.kernel.org, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>
Subject: Re: [PATCH] iio: pressure: dlhl60d: initialize completion before IRQ
Message-ID: <20261214-flawless-archetypal-bettong-feae18@quoll>
References: <20261212035003.2884907-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212035003.2884907-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:50:02 +0800, Yuanfu Xie wrote:
> dlh_probe() requests the interrupt before it initializes the completion
> that the handler completes:
> 
> 	if (client->irq > 0) {
> 		ret = devm_request_irq(&client->dev, client->irq, dlh_interrupt,
> 				       IRQF_TRIGGER_RISING | IRQF_NO_THREAD,
> 				       st->info->name, indio_dev);
> 		...
> 		st->use_interrupt = true;
> 		init_completion(&st->completion);
> 	}
> 
> The action is installed and the line started inside devm_request_irq(),
> before it returns: the driver passes no IRQF_NO_AUTOEN, so __setup_irq()
> calls irq_startup() when irq_settings_can_autoenable() allows it.  st
> comes from the zeroed allocation of devm_iio_device_alloc(), so
> st->completion is still all zero while probe sits between the request
> and init_completion().
> 
> dlh_interrupt() calls complete(&st->completion) unconditionally.
> list_empty() on the zeroed task_list compares NULL with &task_list and
> reports the list as non-empty, so swake_up_locked() takes the first
> entry of the empty list and reads curr->task from NULL - 8:
> 
>   BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>   Read of size 8 at addr fffffffffffffff8 by task sh/85
>   Call Trace:
>     <TASK>
>     dump_stack_lvl+0x68/0xa0
>     print_report+0xcb/0x5f0
>     kasan_report+0x96/0xd0
>     complete+0x5f/0xe0
>     dlh_interrupt+0x29/0x40 [dlhl60d]
>     __handle_irq_event_percpu+0x115/0x430
>     handle_irq_event+0x59/0xc0
>     handle_simple_irq+0xdf/0x100
>     handle_irq_desc+0x60/0x80
>     generic_handle_irq_safe+0x4c/0x60
>     fire_write+0x47/0x60 [dlh_stub]
>     ...
>     </TASK>
> 
> The <TASK> and the generic_handle_irq_safe() frames are the test injection
> path; from a real hard IRQ the same read panics.
> 
> The sensor is already powered when the driver binds, for example after a
> module reload or when the EOC line is asserted at probe time, so an edge
> can arrive in that window.
> 
> Initialize the completion before the interrupt line is requested.  It
> only touches st->completion, which is already allocated, and it needs no
> undo on the error paths.
> 
> Fixes: ac78c6aa4a5d ("iio: pressure: Add driver for DLH pressure sensors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/iio/pressure/dlhl60d.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested in a QEMU guest on Linux 7.4.0-rc6 (292ac9b693fa) with KASAN and
> lockdep, with dlhl60d built unmodified: a test module provides a virtual
> I2C adapter and interrupt line, and a kretprobe holds
> devm_request_threaded_irq() for 1500 ms so that an interrupt injected in
> that window reaches dlh_interrupt() before init_completion() runs.  The
> report above was produced in 4/4 runs.  With this change applied the same
> test produced no report in 2/2 runs and the guest reached power down.
> That kernel is built without CONFIG_IIO_TRIGGER and
> CONFIG_IIO_TRIGGERED_BUFFER, so the test also built the two missing IIO
> core files from the same tree into a helper module; the driver under test
> is byte-identical to the tree.  The driver builds with no new warnings
> with W=1 and with the default flags, before and after the change.  On
> master b3b75d4f18c4 the patch applies cleanly and checkpatch --strict is
> clean.
> 
> A reproducer is available privately on request.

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




