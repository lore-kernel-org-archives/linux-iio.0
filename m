Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039205;
	b=f4czmNKe4P2d+iF2qmlxhlVscHnLMkgPtjmITbDEGoqpejHkb7/ImT4C6HmQxdXKcUAz
	 FBALddLSc1bCr7IRXCv60vwD51XDYi4OGb/XeE/+L59TBZyO9DJjPbVyukayFxNOT7O6N
	 PFgb74GQ3jzGpFE0tYqx0nvjt2S+ZKNDYoKFp/jRB1+9HnHd9c19jIYjBF4H/LvntKUHe
	 B5YFsIQWAEEBTOLE2i1m0dL4gi7ZojYG8XZRk6J3hn+3P4864ZLnFU1l1uBK1KAwLSTcU
	 nwbvqlJFf6VsJv6sHDzUElZqFkIHGGVvTb4WJIYIAElV/c8JMFFVWrZA9CJc33XlCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QoCyn9SmxyJZVimfuRJU17lHE1X5fJdBDqBjj+xKvMM=;
	b=si1DuDIasOloWGFWkQsfpy6HP4oYb2RgRcjoAdA4tY9tdum+EEwK+mmx+tA9+cjjEPsd
	 u1crsf5tE9neTM0HEqOCpDsfcqs6pb5fwJFxO0VCBfgutQYR87y3yBs/AI9kPGshlbcL4
	 4mq8CwJ6IMQPp1zp74Ux/32uD4z12E53AIyjrTM2SIPTXqOxkSU5syYCH3Jzf6i+XOco5
	 bJ/yV/OLm82JVrp2BEawdxYV4qNtF94P/RVAcSiAIYaNXHTJnfIXR2O5W2dOBYk3pInnF
	 7wNvVZ+EtzPSZS0KL9RRsSXZq01PWYnVV1qjumTX7gTLU/7JXiSOvlrGpc6edxFtKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvJrPJlh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D86606A325;
	Sat, 12 Dec 2026 01:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvJrPJlh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D481F01562;
	Sat, 12 Dec 2026 01:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039204;
	bh=QoCyn9SmxyJZVimfuRJU17lHE1X5fJdBDqBjj+xKvMM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gvJrPJlhCrBwsee+5AMN5+AKLYofuSAiBc5j2OM95gNdPyBl/qTT6d8YROyE2M3dH
	 galMHLPCwGnpiDTtzSIPJL+3d71WymY6JME5+aRS2pBTaK/agWZxmaRf4HoL11WmDX
	 O2filGlfPDo0F6tksXmqzQn5XVSXFB7sWtR0dP6LOOgG1A2G7kUTjs3UG7bJP7kdGL
	 E9rmG07GVIWyAUFo61qTSvVhp22Ev5LSiwoz38dlUBc4NeptYEFmnxyF+FVxuRzfSV
	 V7AtFW2oqfZGlOqC79hH9toxZ2tANru+kkgleS6dcOK3xqcgwLS99lqljTZt4Ohssu
	 cy4nwBj12O4dw==
Date: Sat, 12 Dec 2026 01:33:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, linux-iio@vger.kernel.org, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: humidity: hts221: set up the trigger before
 requesting the IRQ
Message-ID: <20261212013318.6e9a0b6f@jic23-hlaptop>
In-Reply-To: <20261211192324.2244696-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192324.2244696-1-yuanfuxie@stu.pku.edu.cn>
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

On Sat, 12 Dec 2026 03:23:23 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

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

The way that is handled is changing so that particular issue will go
away in a cleaner fashion.  I really didn't like the complex ordering
constraints to avoid leaking that reference, so fixed it properly.
This driver wasn't fixed in initial set because we can do better.
In practice it has an immutable trigger (always the same one)
so the following makes that change.

https://lore.kernel.org/all/20261130-messing-immutable3323-v1-9-f44aa3082603@oss.qualcomm.com/


> working: both objects are devm-managed and released by devres if a later
> step fails, and the interrupt is only requested once the trigger exists.

Similar to other patches, cut this down but also talk about whether this
path can be reached with a correctly functioning device.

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
> diff --git a/drivers/iio/humidity/hts221_buffer.c b/drivers/iio/humidity/hts221_buffer.c
> index df12c7a25b2e..cfc26d145912 100644
> --- a/drivers/iio/humidity/hts221_buffer.c
> +++ b/drivers/iio/humidity/hts221_buffer.c
> @@ -118,13 +118,6 @@ int hts221_allocate_trigger(struct iio_dev *iio_dev)
>  	if (err < 0)
>  		return err;
>  
> -	err = devm_request_threaded_irq(hw->dev, hw->irq, NULL,
> -					hts221_trigger_handler_thread,
> -					irq_type | IRQF_ONESHOT,
> -					hw->name, hw);
> -	if (err)
> -		return err;
> -
>  	hw->trig = devm_iio_trigger_alloc(hw->dev, "%s-trigger",
>  					  iio_dev->name);
>  	if (!hw->trig)
> @@ -134,10 +127,19 @@ int hts221_allocate_trigger(struct iio_dev *iio_dev)
>  	hw->trig->ops = &hts221_trigger_ops;
>  
>  	err = devm_iio_trigger_register(hw->dev, hw->trig);
> +	if (err)
> +		return err;
> +
> +	err = devm_request_threaded_irq(hw->dev, hw->irq, NULL,
> +					hts221_trigger_handler_thread,
> +					irq_type | IRQF_ONESHOT,
> +					hw->name, hw);
> +	if (err)
> +		return err;
>  
>  	iio_dev->trig = iio_trigger_get(hw->trig);
>  
> -	return err;
> +	return 0;
>  }
>  
>  static int hts221_buffer_preenable(struct iio_dev *iio_dev)

