Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115585;
	b=3vMvxZMD25cMCSsuqFvIJwh7j/jYl2vuk17lyliJobf4ok8s0fsCthb1zHzuDlAH61k0
	 2WNrhoylazB7vH7aRD62pqlfxLoXH+oZDKzI5ejnwBiUDJr7ot+GzMTIv2/tdSBd2JiKx
	 G/nRWhpB9kpXYyPnJyPgvOko8vHt3tUTpzNM2JTsg6GGnAMLLjmMp5LgYeP2BkEPmrmZU
	 fsS/kXWrdWo/g4grSwJpdiTwjvhVccxjUHzqX958WQ/fsu+h1LjXcDAaN5pwpOCkbSpYs
	 HJaDMF95PQAAxi7Ree3Gufft1108vKXhOtJ1dcE0c5IJhTBra0cxu+wvmk7xJFc5e9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115585;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bzL382/N2/riTI83oziCv8oX6GkM+A6eCZuPmKZJTCQ=;
	b=QqMbXJKiAzTX+tw1sRvr8XvzCiLVrCdM1AeltPby4wtslZD+WqSPCv3GEBV630Jcyxkw
	 iUbIlPnQTaBQBAStEYcVyPsWC+1tJIifqtfkGLFMcxJvFH1MM9i0PUD5G7sOU3cWWjKIH
	 Y5da+safXjpQ8c2+VZhvNW06Q63JE1hhS2gaLOwtHEwZ1CsgwhKxubUJNZpKxAzG0g2A0
	 nE54ULVy/TFocMfelXEHva/8J9xXybNWGifQKhdME3PHJcgMmvhVzCQ5QMKQly8/yAngc
	 7EJ/PvX6h/N2Lqg8OwyPY/y5F6U6LHSpuRHgpx7wXyXw3OUvqDlciP6k1xQOtA+3F6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBSppMzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2EA606A31A;
	Sat, 12 Dec 2026 22:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBSppMzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B183E1F00936;
	Sat, 12 Dec 2026 22:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115585;
	bh=bzL382/N2/riTI83oziCv8oX6GkM+A6eCZuPmKZJTCQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nBSppMzqa0umBAyJGeiSs4DiZMXy9wRTaVydQ+nc3t2ilJCCRfPH/k95FemAgVlH6
	 5iDJ+ZK24X74w4j3PELr7khIKirtZR5bknLIydqUYpVOS1sYfxzxI58hAEUidH5zXt
	 PkWdVyXRLuGTf5FsfCN5SIpPZx/3vnTRRLUePl0OIhyQ2SNGCoSfU1EPuIfkhuzK0C
	 hFodu6nBfu+E2+LeG8AN3OkaMw4gF7mIX+GUeFQH1NYHktAEMiXoB6o0xLXTQ6suMJ
	 EkxmNUyp/s7jlfS5W6NN2AIw9MSiEsXnx0GbvmaqsK+VsWwbfvcClxsYWUzgaPI275
	 JeD8IB7YiHxUA==
Date: Sat, 12 Dec 2026 22:46:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dan Carpenter <error27@gmail.com>
Cc: Ashmit Kumar <work.ashmitkumar@gmail.com>, Mark Brown
 <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
Message-ID: <20261212224619.4d6845d1@jic23-hlaptop>
In-Reply-To: <ax1FJUgJaZDjTYu7@stanley.mountain>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
	<ax1FJUgJaZDjTYu7@stanley.mountain>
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

On Sat, 12 Dec 2026 15:59:17 +0300
Dan Carpenter <error27@gmail.com> wrote:

> Let's add Mark to the Cc list.
> 
> On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> > In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> > buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> > controllers may perform DMA directly on spi_write() buffers, passing stack
> > memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> > when CONFIG_VMAP_STACK is enabled.
> > 
> > Replace both spi_write() calls with spi_write_then_read(), which uses an
> > internal DMA-safe bounce buffer.
> > 
> > Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
> > ---  
> 
> The problem is that spi_write() needs the "buf" argument to DMA-safe
> memory.  Claude suggests that "there is already a helper function
> spi_write_then_read() which uses a bounce buffers and that the usual
> upstream response is to move callers to it rather than add a new one."
> There are some examples of people doing this such as commit abf221d2f51b
> ("gpio: max7301: fix driver for use with CONFIG_VMAP_STACK").  I suspect
> that new vibe coded drivers are doing this for sure.
> 
> I don't like doing the unnecessary read.  So probably we should add a
> bounce buffer version of spi_write() like spi_write_bounce()?

It doesn't do any reading when size is 0 so this just a case of a wrapper to give it
a more meaningful name?  Provide an spi_read_bounce() as well for same reasons
if you go this way.

Jonathan


> 
> regards,
> dan carpenter
> 
> >  drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
> > index 459dd7416b1d..92836075e2c7 100644
> > --- a/drivers/staging/iio/addac/adt7316-spi.c
> > +++ b/drivers/staging/iio/addac/adt7316-spi.c
> > @@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
> >  	cmd[0] = ADT7316_SPI_CMD_WRITE;
> >  	cmd[1] = reg;
> >  
> > -	ret = spi_write(spi_dev, cmd, 2);
> > +	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
> >  	if (ret < 0) {
> >  		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
> >  		return ret;
> > @@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
> >  	for (i = 0; i < count; i++)
> >  		buf[i + 2] = data[i];
> >  
> > -	ret = spi_write(spi_dev, buf, count + 2);
> > +	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
> >  	if (ret < 0) {
> >  		dev_err(&spi_dev->dev, "SPI write error\n");
> >  		return ret;
> > -- 
> > 2.43.0
> >   

