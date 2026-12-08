Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753076;
	b=qEQRTUEYq6htO01kTxAbKFHAToZWnp4KYWK48WaSNLTvFUOAxupSTMAUdmjQvEZoYfJj
	 3XCNM6uNn2VQh63rX0bbY2STPV+rJBv9hj3cnw6Ch6nmPETnLamaAt9NJXNuNh/4LBwtD
	 gS8mo8vdZEKqD6V1oi5KSXFLEo/6DZpTBKEiCgcQPogS+bCojrxm78du/mjEhzICWmDn7
	 WzzEGVFhvPXEpysJgPE4Khx7ysOrwBP8GxaDGrcqUhSgS+OqTmL2y4bxFqDEFuuv/h3BD
	 sv31xybN7nujXiI5X1gedQJKxU+az7/WNmMVY2UOqZQv35M+jQwh0GKLXV6arOM5ikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8yYzSl8Xz5iLzAin9jrjVo88sGRmvzkkm0Yx3PDltYs=;
	b=F5TEeGllso6OBi5mBGkLuu37gYtl6qWzajgUtgoem8DQ4D2mEYFmPa/24E6Ya1OD9LW/
	 Ew1bT1MaQdJPNvdawGadziRL5mX1ztt5+KvX7/LHebWIcDR/t/1WFIFIeA3WiViTLWB0b
	 ooEk7lmuj2DAX9vL6UFV7zPcg9s1V5Zzr/NKUIPd1/SacufbtIKo3MoKE4K2c00wIbeeI
	 BDOqVA8bWhx+swXM7cCaKTe45oPYBejttjPEE5ssMykcTWSfYdrShKLUBWc6Y9R3YD177
	 cBX6bvRZr9usZ4u/r7b0bAo8OpOBJi4IBhFhuCPm7UcECG3P7whzq1RDhBNlmM7C3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sgeea/az";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F59606A334
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 18:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sgeea/az
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BAE31F0092B;
	Tue,  8 Dec 2026 18:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753076;
	bh=8yYzSl8Xz5iLzAin9jrjVo88sGRmvzkkm0Yx3PDltYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Sgeea/azRZLtepITBmbDSV7VvMRJgnVMzeq2LpWFU63/kxDJEbRRy0VCa4IOyTA1L
	 v5psKXhV8bUN3JZdmetAsw/Y8GJzafcEoFkjO0fsLcLhMMdU+AaV5V9exWIzpUdyT7
	 GDUa9d9JUKbyqgnWK2hb9DAd4zFjDKKGZJ6SbraVs6ltrRLYOVUDauKG4pKsOMVtNt
	 KAfOEZ1drd+Y8ZAVzO6j+iS40VaiEWDhS8G7vxSweFlI/ANLZVzYcqpcwxCqRUhIgv
	 i26RKRtlrkmsFQ/2A74l2AUADzOZFDSoXO1d1FWGrtjxyERQrem+lI1ws/L/CUSDrP
	 3++UfEFQoZ7zg==
Date: Tue, 8 Dec 2026 18:04:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, John Erasmus Mari Geronimo
 <johnerasmusmari.geronimo@analog.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: max320210 Fix missing header in max30210
Message-ID: <20261208180432.6378af3a@jic23-hlaptop>
In-Reply-To: <20261208175339.1de78375@jic23-hlaptop>
References: <20261208151957.1079882-1-broonie@kernel.org>
	<e20cc4fb-737b-409f-ac64-49806cf2e602@kernel.org>
	<20261208175339.1de78375@jic23-hlaptop>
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

On Tue, 8 Dec 2026 17:53:39 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Tue, 8 Dec 2026 16:24:54 +0100
> Joshua Crofts <crofts@kernel.org> wrote:
> 
> > On 08-Dec-26 16:19, Mark Brown wrote:  
> > > The new driver implicitly relies on linux/interrupt.h:
> > > 
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
> > >   231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
> > >       |        ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> > >   241 |                 return IRQ_NONE;
> > >       |                        ^~~~~~~~
> > >       |                        TT_NONE
> > > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> > >    18 |         TT_NONE         = 0,
> > >       |         ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> > >   248 |                 return IRQ_NONE;
> > >       |                        ^~~~~~~~
> > >       |                        TT_NONE
> > > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> > >    18 |         TT_NONE         = 0,
> > >       |         ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> > >   255 |                 return IRQ_NONE;
> > >       |                        ^~~~~~~~
> > >       |                        TT_NONE
> > > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> > >    18 |         TT_NONE         = 0,
> > >       |         ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of undeclared identifier 'IRQ_HANDLED'
> > >   274 |         return IRQ_HANDLED;
> > >       |                ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to undeclared function 'synchronize_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> > >   645 |         synchronize_irq(st->irq);
> > >       |         ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to undeclared function 'devm_request_threaded_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> > >   825 |                 ret = devm_request_threaded_irq(dev, client->irq, NULL,
> > >       |                       ^
> > > /tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of undeclared identifier 'IRQF_ONESHOT'
> > >   826 |                                                 max30210_irq_handler, IRQF_ONESHOT,
> > >       |                                                                       ^
> > > 
> > > Signed-off-by: Mark Brown <broonie@kernel.org>    
> > 
> > Reviewed-by: Joshua Crofts <crofts@kernel.org>  
> Applied and pushed out as togreg.
> 
> I thought about rebasing to squash that into original problem but it is way back
> and in a driver only introduced this cycle so unlikely to cause significant bisection
> problems.
> 
> Thanks Mark and thanks for your hard work on next!
Tweaked the title to drop the extra 2 and pushed that out.

> 
> Jonathan
> 
> >   
> 
> 

