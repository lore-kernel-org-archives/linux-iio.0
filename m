Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=kJtwtaAbVu+yb+effKnSDvflM/drvG9yiho46PQDx/Kzz9CG85iL199ZXjPPpCFnsxdV
	 NV4/O3c6BSx9/x+cnTvBBwjhG6DasBUveI1Gk8Rf1bScnxfyK864xP4PaM9mUcgHqjycO
	 nee5TYEQXE/ASRswE/m2320D7I0XP7M40PaO5M+uV9685ipApjzp392OP7PGtx5GylXJE
	 EepV4JM51WvTuVC1qGjZm7hvNWj0T2IiVRjfCnUFkr4IlvcwhvfBccEaZyXm4sibZ8D/u
	 CKmTVnrLcrM9pPtQrsJOezKHQ/9IsQTJ7TARqfGFviBPGpYuK8Wts1tBiGENImcuxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wpItuZTo53bSQStXlH8KxjrQsXo6mmEG7Hmdpuux6vU=;
	b=JsQMVzuELP/0+N91IFgzIPxLTo81JzqrsXt49DX/jEtau6kg9jLhiYxACUFVQby9tx7J
	 qk4hbNssTdILAqdfjlZjXyYdCDcEINOQlYSYJh+5J4UZH3Z9sy1dqObrtYuadSJlrunHY
	 JQ2Mepi9sXbwfTbPGKfvO6vQIN68+Uwdn61KUgoej6XWm2z3GjnO5ov9RGo18JPOowxZO
	 Tl9mAveeKgGHbwRRFvBqSaXJJF6ZQXo/WzRFOCH3T3LzrTbIbmGB66g9vTo9GafNrs4G1
	 D863QWtStH2YFjTDS8dX7glN5bn/Fo+o6uBEyUADPQagVSz3bmv6J+wavqXtVdLVniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WP8exruO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCA66074053;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WP8exruO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4543B1F0180F;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=wpItuZTo53bSQStXlH8KxjrQsXo6mmEG7Hmdpuux6vU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WP8exruOXlPRKPXiBV7MdBW5JUqqpqR9w5B/TOxm3jrFa0fNppkHTV86SVQcl8APW
	 SKbXGfLJc2sGLjrNsVhUVP2AdDNz/oJx9JtMussLdQRf0tp4z+8YUlwn/36fk9OMSW
	 bonE2zRqCvkcJ3U7SmsmvmfdE3tbXGT4nLQoplJE5V7tJgjkyAeQOSUdMPsvjjiEVP
	 fPDH8Kf6EECYr8W8u/hBBdfXUc9tCR2wIxjCllXPF9YGmvxFDVLd3mlyl+/HCvpXKG
	 H7qRnJX+JgScOa9jGck+IFbSlmM9FaGoOfU4TSR9rkK5nO9og3dlfl2aV657+myQlB
	 JRZMFeSol7hQg==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: David Lechner <dlechner@baylibre.com>, stable@vger.kernel.org, 
	linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: humidity: hts221: set up the trigger before
 requesting the IRQ
Message-ID: <20261214-favorite-prehistoric-hedgehog-06e3ee@quoll>
References: <20261211192324.2244696-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192324.2244696-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:23:23 +0800, Yuanfu Xie wrote:
> hts221_allocate_trigger() requests the threaded interrupt before it
> allocates and registers the IIO trigger that the handler polls:
> devm_request_threaded_irq() is called first and hw->trig is assigned by
> devm_iio_trigger_alloc() only after that.  The interrupt is live as soon
> as request_threaded_irq() returns, because __setup_irq() calls
> irq_startup() for every action that does not pass IRQF_NO_AUTOEN, and
> this driver passes irq_type | IRQF_ONESHOT.
> 
> hts221_trigger_handler_thread() returns early only when the H_DA bit is
> clear in the status register; otherwise it calls
> iio_trigger_poll_nested(hw->trig).  hw comes from devm_iio_device_alloc()
> and is zeroed, so a data-ready interrupt that arrives in the window before
> the trigger is allocated runs the handler with hw->trig == NULL, and the
> atomic_read() of trig->use_count in iio_trigger_poll_nested() dereferences
> NULL + offsetof(struct iio_trigger, use_count).
> 
> Allocate and register the trigger before requesting the interrupt, so the
> handler always finds it.  iio_trigger_get() now runs only after both the
> registration and the interrupt request have succeeded, so the reference is
> never taken for a trigger that failed to register.  The failure paths keep
> working: both objects are devm-managed and released by devres if a later
> step fails, and the interrupt is only requested once the trigger exists.
> 
> Fixes: e4a70e3e7d84 ("iio: humidity: add support to hts221 rh/temp combo device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/iio/humidity/hts221_buffer.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) built with
> CONFIG_KASAN and CONFIG_PROVE_LOCKING, with the hts221, hts221_i2c and
> regmap-i2c modules built from the unmodified v7.3 sources.  A stub I2C
> adapter and an irq_sim interrupt drive the unmodified driver: the stub
> answers the chip ID, calibration and configuration reads and raises the
> data-ready interrupt, while a kretprobe holds request_threaded_irq() for
> 1500 ms after it returns so the interrupt is delivered inside the window.
> Without this patch KASAN reported four times out of four runs:
> 
>  BUG: KASAN: null-ptr-deref in iio_trigger_poll_nested+0x29/0x1d0
>  Read of size 4 at addr 00000000000004f8 by task irq/26-hts221/83
>   iio_trigger_poll_nested+0x29/0x1d0
>   hts221_trigger_handler_thread+0xe8/0x110 [hts221]
> 
> 0x4f8 is offsetof(struct iio_trigger, use_count).  With this patch
> applied the same test produced no report in one run, with the interrupt
> delivered inside the same window.  The file compiles without warnings
> with W=1 and with the default flags, and checkpatch --strict reports
> nothing.  The patch was applied to master b3b75d4f18c4 with git am; the
> file is identical on master and in v7.3, and it was not run on master.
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




