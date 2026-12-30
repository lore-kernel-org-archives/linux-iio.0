Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630662;
	b=QEXnXLrlrILvKO1NCbQaNmG8NCtZ2anpc3Pgfgp4l0TRrVnl4PIEt25tdvCFkduWlwjb
	 TqaeLL6V/sSKkSkF0lOhxdOTvIRZGYkd6ccMfSUw5olBMsEPMw7KqYa06qimHAlUpgeNj
	 3er4LaK99+Zk5AQbw9y46qV6lwbpGF9pp4s1km2gLKPq69d+cQOa2L8dW0J6pbJcIm8Wb
	 TogNZivsXAGFRA29D2Fk46YZozhMittB0YQILj0ycRfZWL6SphRuCIkwKZxKfL3h3uXC1
	 jQfRzg+uWI2AStzDFYRYH1sZIIbd1iLr8qNXLXl9OtFW1R9qMRK6ltzKGFcnH1ZacaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630662;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lLMKkFgzQoAR53GSnyHJZr60Z929bpQb04kfvxMhHCs=;
	b=GFoQXg8yuAkrDp6iXo2BGO//KplR9WsWz8+5PSFQKpDZuw+Zm/mhz1gBATnxqZGNapO1
	 ky1B5Wf4d84QiOG1b4ROBCU5iRePM1ngCLZwLPxrgX58hvLyCtI1RvWhsVIRRWOQNEw2Z
	 4eSHq0reeBn5NhbpoEOots+JTvcY2/JmAHTqLPQu/PGMpvwuAn+QFPI0Fb2wxIl0ADrsD
	 Y3QGFNciULQNa37dssof+kVZxOVn4aLFGi9OrPClDYem3wkff7XWj0LRBocgdFLmFq6Qf
	 Ov61hYJ0dUkMlgy2qGBNXKCbMyIZUlmmTZZXZJQcEzbT156fbfefRhsLzC3jd7qCYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYlb9PBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4F6606A68C;
	Wed, 30 Dec 2026 11:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYlb9PBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6AD51F000D9;
	Wed, 30 Dec 2026 11:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630662;
	bh=lLMKkFgzQoAR53GSnyHJZr60Z929bpQb04kfvxMhHCs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SYlb9PBg6KYdbmIAaB/SIKAMcoFsQmTCG6xf8cKpEpFDwJRwcuGhsM5HCk5TteEiC
	 xaRSV92OP4zAvIEMTOu4VRszmHs0bFMH1bUu7bQ89b3NWygqQZUTZfP3OJn6R7SHs/
	 lazv9E+2hJnFhOuhKWC0UIemK6KBn/RgxoE8Gr7/vtYqGtnMWHlNS6mUKPxMLTvCwy
	 Wceek3ItapMdZi94bLSxS5seeWJIAH1qVSV8mJtEU0i8TvmIbILmGOhtxo66z14RV4
	 v7b1gh7yb0hC3IYOy4xJobmQGAdlWUe0xRh7wjsIegGGLlP28gIF6tWyBgwQL1APWV
	 dhX3T8RCu6aGA==
Date: Wed, 30 Dec 2026 11:37:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wenqiang Zhao <berringtoni36@gmail.com>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Lothar Rubusch <l.rubusch@gmail.com>,
 linux@analog.com, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: accel: adxl345: check ACT_INACT_CTRL for activity
 axes in IRQ
Message-ID: <20261230113732.19a784d8@jic23-hlaptop>
In-Reply-To: <20261207003101.09afa35a@jic23-hlaptop>
References: <20261206100513.89195-1-berringtoni36@gmail.com>
	<20261207003101.09afa35a@jic23-hlaptop>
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

On Mon, 7 Dec 2026 00:31:01 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Sun,  6 Dec 2026 18:05:13 +0800
> Wenqiang Zhao <berringtoni36@gmail.com> wrote:
> 
> > In adxl345_irq_handler(), checking whether to read the volatile
> > ADXL345_REG_ACT_TAP_STATUS (0x2B) register before ADXL345_REG_INT_SOURCE
> > clears the interrupt mistakenly tests ADXL345_ACT_XYZ_EN against
> > axis_ctrl, which was read from ADXL345_REG_TAP_AXIS (0x2A).
> > 
> > In the ADXL345 register map, ADXL345_REG_TAP_AXIS only contains tap axis
> > enable bits in bits 2:0 and TAP_SUPPRESS in bit 3, while bits 7:4 are
> > reserved and read as 0. The activity axis enable bits
> > (ADXL345_ACT_XYZ_EN, bits 6:4) reside in ADXL345_REG_ACT_INACT_CTRL
> > (0x27). As a result, FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl) always
> > evaluates to 0, so whenever activity detection is enabled without tap
> > detection, ADXL345_REG_ACT_TAP_STATUS is never read and pushed activity
> > events always carry IIO_NO_MOD instead of the triggering X/Y/Z axis.
> > 
> > Read ADXL345_REG_ACT_INACT_CTRL into a separate variable and check
> > ADXL345_ACT_XYZ_EN against it. ADXL345_REG_ACT_INACT_CTRL is non-volatile
> > and initialized during adxl345_core_probe(), so reading it in the IRQ
> > handler is served from regcache without extra bus transactions.
> > 
> > Fixes: 66a1af6d8a63 ("iio: accel: adxl345: add activity event feature")
> > Signed-off-by: Wenqiang Zhao <berringtoni36@gmail.com>  
> 
> Excellent example of why in remotely modern drivers I tend to insist
> that field names should always be named such that we can tell which
> register they are in!  Avoid this sort of confusion.
> 
> Looks correct to me.  Lothar, can you take a look and confirm?

I've applied this to the fixes-togreg branch of iio.git and marked it for stable.
Note I'll be rebasing that on rc1 once available.  Feedback therefore still
easy to incorporate if anyone has time to look.

thanks

Jonathan

> 
> Thanks,
> 
> Jonathan
> 
> > ---
> > Testing and limitations:
> > - Linux kernel Kbuild compile-tested on x86_64 (Linux v7.4-rc5, GCC 11.4.0,
> >   CONFIG_ADXL345=m, CONFIG_ADXL345_I2C=m, CONFIG_ADXL345_SPI=m) with
> >   `make W=1` and objtool:
> >   * drivers/iio/accel/adxl345_core.o, adxl345_i2c.o, adxl345_spi.o built
> >     with 0 warnings and 0 errors.
> > - Host reproducer extracting production adxl345_push_event() and
> >   adxl345_irq_handler() compiled with clang -std=gnu11 -Wall -Wextra
> >   -Wno-unused-parameter -Werror -fsanitize=undefined:
> >   * Unpatched fixes-togreg (23c47e17ad8c): 6/14 passed, 8/14 failed (all
> >     6 DC/AC activity-only X/Y/Z cases lost axis modifier, reserved
> >     TAP_AXIS upper bits triggered spurious status read, and
> >     ACT_INACT_CTRL read error was not checked).
> >   * Patched: 14/14 passed with no UBSan diagnostics.
> > - Verified clean apply on jic23/iio.git fixes-togreg (23c47e17ad8c),
> >   testing (27bae9cc834c), and Linux v7.4-rc5 (fe6ff8d5d675); full-tree
> >   checkpatch.pl --strict reported 0 errors, 0 warnings, 0 checks.
> > - Not tested on physical ADXL345 hardware.
> > 
> >  drivers/iio/accel/adxl345_core.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> > index 6c9080d88..66d96c230 100644
> > --- a/drivers/iio/accel/adxl345_core.c
> > +++ b/drivers/iio/accel/adxl345_core.c
> > @@ -1789,6 +1789,7 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
> >  {
> >  	struct iio_dev *indio_dev = p;
> >  	struct adxl345_state *st = iio_priv(indio_dev);
> > +	unsigned int act_ctrl;
> >  	unsigned int regval;
> >  	enum iio_modifier tap_dir = IIO_NO_MOD;
> >  	enum iio_modifier act_dir = IIO_NO_MOD;
> > @@ -1800,8 +1801,12 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
> >  	if (ret)
> >  		return IRQ_NONE;
> >  
> > +	ret = regmap_read(st->regmap, ADXL345_REG_ACT_INACT_CTRL, &act_ctrl);
> > +	if (ret)
> > +		return IRQ_NONE;
> > +
> >  	if (FIELD_GET(ADXL345_REG_TAP_AXIS_MSK, axis_ctrl) ||
> > -	    FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl)) {
> > +	    FIELD_GET(ADXL345_ACT_XYZ_EN, act_ctrl)) {
> >  		ret = regmap_read(st->regmap, ADXL345_REG_ACT_TAP_STATUS, &regval);
> >  		if (ret)
> >  			return IRQ_NONE;  
> 
> 

