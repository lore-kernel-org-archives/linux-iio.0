Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220838;
	b=KH8W51MvrKGMUtJYNPIkTyuprKSrTqbplMS6L0YdQ1M53Yt0cJz2DT9IMGYKEFVv//3k
	 HjHnDyXolJVG7ntLDxsJnGGcxIujC9UJNtTYBVd8wxU88SZfCgH6C8Aw9mU5K1MXIfTuP
	 nvjdBG9xa/tdvClbl/RqosXwp9YAtDMBQqMVhf57kNRANG1myLLBp4Zj2SZA0H7+BsRiL
	 wpBrIxuC2Ajp5m+X4ztVHUEwsJg6wXqLAlEKhUl6FXnTMBxa6Jz25hXO0smUMcuMW46qo
	 756yY+ieqlX+ki1PwttEOxSfnXucCAY2z6/1UNjnB3B092gWvAWt20G0uJyHruiaBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UlwY2oYgBjJnB+t8tDd3NabnDT04sC97ZgWaWtzCag=;
	b=XcWiwG+/VKdpvGHZVJ5elCQoyj5Oe66JGxDoIIJ0sM7U70wfL/t41GGHdhlip083BxVf
	 TAn7hGZBPyOwI4CbM6b5j7iG2SnFn0IUKdpFocDRPwB9RVvtzRvrMp0rrwiEGIJ3zvEo6
	 7ysy1LI4V0DuTZXZKUfm5vcN7oBl7PI41uG1p2aLsMe9CSO/WCpHSKVhgv0Pq7QemmsyU
	 iK/eFFImg4mu403M2H+0ycaE2U2FONLC5Lbf00EIrT/W2llvoRbiJY+MKF+kuopkx9fAv
	 EwpeLdFpmSzNgxjmnIbhGGrIPAl7l28uy1vzCFlAkemJbujuyhUa1Hs4a+GjZk7VXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjxzffyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13298606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 04:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjxzffyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517591F00936;
	Mon, 14 Dec 2026 04:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220837;
	bh=6UlwY2oYgBjJnB+t8tDd3NabnDT04sC97ZgWaWtzCag=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cjxzffyGer/5YX8Sir6jm9Lr6RMK/a57FaejZWPRcmiRC7CkeBJat++UE1bWtDGxs
	 skSGIhuqc8vRzsqG+m5cG0paDVSYo6FEglywOEQ/0POzqnbxJXSIl6NJS+3R+wi2gk
	 o3f1n4UcFYXEnTMVKwQR4oEWu4Mpmc9ug0kYpZU7KawGs6THo99PQa5P0AeAYbJpyr
	 PZDEBEiGswkCKVNBnnnRC5cnv+5mOlJ1GRBTA6LKdvYEwXeoAfkv4PijWRgLCy8ToI
	 19MHGMV1h4KrDK+eQHYhDr/eimsBpEswZ444cHckAcXCk94pPJ1HW+bDWxB6Djb5pI
	 g50fnI+mJamWw==
Date: Mon, 14 Dec 2026 04:00:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Cc: radu.sabau@analog.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 5/6] iio: imu: adis16607: Add FIFO-based buffered
 capture
Message-ID: <20261214040029.41b0294b@jic23-hlaptop>
In-Reply-To: <20261208-adis-fifo-v2-5-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
	<20261208-adis-fifo-v2-5-7641a629553d@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Tue, 08 Dec 2026 14:05:22 +0200
Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org> wrote:

> From: Radu Sabau <radu.sabau@analog.com>
> 
> Add buffered capture via the device's hardware FIFO, the only capture
> mode this driver supports. Popping the FIFO uses a dedicated command and
> payload format (FIFO_DATA_CMD, 52 bytes, no checksum). The channels are
> described as big endian words with the value in their upper bits, as the
> device sends them, so the samples are copied to the buffer unchanged.

Some of this is excessive detail.  Commit message doesn't
need to mention anything about command or data format unless you
are going to explain why they are different from what we might expect.

> 
> The samples go to a kfifo buffer set up with the adislib kfifo helper,
> filled from a threaded interrupt: the device raises one interrupt per
> watermark, not per sample, so there is nothing to trigger on. The
> watermark-met condition is signaled via DEV_NOK on the device's one
> interrupt pin, which stays asserted until DIAG_STAT is read and cleared.
> The interrupt is therefore level-triggered and oneshot, and it is enabled
> only while the buffer is. DEV_NOK fires on any DIAG_STAT flag, not just
> FIFO_THRESH_MET, so the handler checks that specific bit before popping
> anything and leaves interrupts it did not raise to the core. DR_GPIO_MASK
> stays enabled unconditionally: DR pulses drive the FIFO controller's
> internal sample enqueue, independent of pin routing.
Also too much.  Justifying the kfifo path rather than triggered is good.
The bit about all the DIAG_STAT flags is also perhaps useful.
> 
> The interrupt is optional, as it was before this patch: without one no
> buffer is set up and the FIFO related setup is skipped, so the device
> keeps working for direct reads. When there is one, its type is taken from
> firmware. As the device cannot mask DEV_NOK, the interrupt is masked on
> the host, which is fine for a level interrupt as nothing is lost while it
> is masked.

I'd skip this paragraph entirely or maybe just keep the bit about host side
masking.

> 
> Watermark is configurable via the standard hwfifo_set_watermark callback
> and the usual hwfifo_* sysfs attributes. Changing the sampling frequency
> while the buffer is enabled returns -EBUSY, as the decimation can't change
> during capture.

Drop this entirely.

This sounds like an LLM was probably involved. They are way to verbose
in commit messages. Having a full list of all the stuff in the commit
hides anything we might actually want to see, like 'why' something was done.
There is some good stuff in here but is is maybe 5 lines of relevant data
in 40 lines of irrelevant.

Jonathan


> 
> Signed-off-by: Radu Sabau <radu.sabau@analog.com>
