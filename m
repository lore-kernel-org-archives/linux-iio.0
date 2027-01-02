Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902475;
	b=z8TYSIulpYNz/jhKRXgXeSn+lhhpbVbqkrM2Sxq5KrBuMXBzMe+l6YE2GBUE+ZmAkfvY
	 RTeGScwGtHf7lG8QpKYn5+Dx3QaujM7u7rqpRpjs98+H1ruKCQtp45jDJbyoODWzcweih
	 H4VkVNCOTqVCSbYhQ9+3ERBmV9rYs4zuE0/AZshjhl8jdIN/cylIXUsrARymmBCnv2SUl
	 eV7OnuKIRlPR52PSe+6TPDA6hHdDSF0ScIgWWPo/XJ6hZIhVChsDluJH9odfCQ1dcPHAt
	 c5m3a2kAXzj/2JSrQ5muBAXAD0aasp2FcuRagi2CnNOTL/amDsI2DwoVjT/2paveYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902475;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2GXVPE+qfsDLu0RpTvqTsygOQ6C8NcL6z0CLzWDs0eM=;
	b=uonVitlKzmF0lpPXq/vOb+IOhkrcnsBWcnzSb19afLuF9h9E6Pn7CyUV0Twol1b2Glf1
	 GQ7sGg4TqkPfuAuLjOkPfeNJWPKvi6vIWB6/vr8pWWVrhtihPa5JIHhG9IVedHEBmOFLI
	 UmM6wk6Gdzn1mPkINVUGmXPpsGLZ+5wvdc/l4iZCLa9zxdUYTJdytEV5CtBjFuDHrdpxw
	 kEA8x1r1wcJuhEqBpjTsP8T/paYp7mlJdmYT26wIWZasY8FJ4FC+uqDmj9HLAkWClfVdD
	 gzdsiorbmDK41r0MjC9Z0qzP5IvnjoC6JT4pP+46TFtlF7kW+fvve/cbDwSup7KIkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fvx202O1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FA7606A31F;
	Sat,  2 Jan 2027 15:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fvx202O1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCA91F000C4;
	Sat,  2 Jan 2027 15:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798902475;
	bh=2GXVPE+qfsDLu0RpTvqTsygOQ6C8NcL6z0CLzWDs0eM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Fvx202O1jti17cMe713kMqwn6Tt4u0tgb1ckTNANC12cXXISimiYztzqDO8wv38Yy
	 1lguiJybFANVb0jGgCjWfEqBieanhgzyJ2lO+p9l4IdxdZdsZYjDQLn+XU7CnWlZm3
	 RMOmnyoOdxYHRfhl8ZtVdxi3FFab7n6JYMXrqr+qFH9GTjaXwVcZR6KaYU5fubzYlG
	 M+e4ERFJqhT1/DTOankOxe33OC8Bs15oEts9t6P3PoFUloUyhVsyymQd929IiiMO3R
	 jFexPTmotKOnywi5vYnGOXrOo8lIvR8mH3ezpK7d5MRXamFLMlV8C8GQYn3ceNPtU3
	 bjrr1wdzmIZWQ==
Date: Sat, 2 Jan 2027 15:07:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: imu: inv_icm42600: fix suspend deadlock when
 wakeup is enabled
Message-ID: <20270102150746.21d8e054@jic23-hlaptop>
In-Reply-To: <20270101154808.5976-1-wang-p23@mails.tsinghua.edu.cn>
References: <20270101154808.5976-1-wang-p23@mails.tsinghua.edu.cn>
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

On Fri,  1 Jan 2027 23:48:08 +0800
Pei Wang <wang-p23@mails.tsinghua.edu.cn> wrote:

> inv_icm42600_suspend() holds st->lock via guard(mutex)(&st->lock) across
> the entire function and calls disable_irq(st->irq) when Wake-on-Motion
> wakeup is active (st->apex.on && device_may_wakeup(accel_dev)). Because
> disable_irq() waits in synchronize_irq() for an already-active threaded
> IRQ handler to finish while inv_icm42600_irq_handler() still needs to
> acquire st->lock, a concurrent sensor interrupt during system suspend
> deadlocks:
> 
>   inv_icm42600_suspend() [holds st->lock]
>     -> disable_irq(st->irq)
>       -> synchronize_irq(st->irq) [waits for threaded handler]  
> 
>   inv_icm42600_irq_handler() [threaded IRQ]
>     -> mutex_lock(&st->lock) [blocks]  
> 
> Replace guard(mutex)(&st->lock) with scoped_guard(mutex, &st->lock) so
> enable_irq_wake(st->irq) and disable_irq(st->irq) are invoked after
> st->lock is released. Moving IRQ reconfiguration after
> inv_icm42600_set_pwr_mgmt0() also avoids leaving the IRQ disabled and
> wake-enabled if power-mode configuration fails.
> 
> A static concurrency/deadlock analysis tool flagged this issue. I
> confirmed the locking dependency by inspecting the code.
> 
> Fixes: 7586eb9b6799 ("iio: imu: inv_icm42600: add wakeup functionality for Wake-on-Motion")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Looks correct to me, but I'll wait on Jean-Baptiste having time to look 
at it.

Thanks,

Jonathan
