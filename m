Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752423;
	b=lRQjqL2tZusja3mr2l7crFlSoS9PStaoXQ/jkoTaFSzcee1iQJQ244Dv25+XIeKrgNUg
	 efKW0wpNblO9DjQw2wcXdhKDCeAa/mWh+4eXD+VRnPR5l6/HKzOOhf1OqbAzG0Q31vf6B
	 sOALf3c21EDg/CFSEGMGvvfTZp6zGMlWrADeeqWSaTV6OBHh2jD91Q0TSERkrI6qLmbpb
	 tmoksyo1oNaFRIn4JGh6u8Wbg2+xGT5qEeDIP9LioBqo9IPsInSUf6IQBiTTa7L8/8FOE
	 iL6cfkoqHPHAeM7bEqETRs2X+WMgDyJputqYKhDKDh7q7srW0OcuAVSacLaXdSIjpCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zrRJEx99PQa2GfP/XbS+6nTCN+YKrmstzYaAqW9MRpw=;
	b=iUzZEKheDcdy2wGJsLic5EkjjGq/2a/mNQZsOl6MI9pIewNS1LTplmmt/1R7crarlzUS
	 vpeuiQPZ5mGUSVC5ZWPGaHSGLMJ1OBVjGT6vKgtL75ibhE/8//J5qXigpxxiVGvL1tMcy
	 /C1vEVCLB18d8vC/J+iCM+L+8nnU00VDDcbOP4iQiaIzpFPcBeMVnStu7lKAskb2fmDFT
	 ZJTP6/MRP3F/fnGTq1eC9LTS9kAo2mn40ZsajBbQNlAI2VnEXzSuI2KK/L67Yeq35peDT
	 OvEhgl2NCU7q4mFA65xc1Qn0PFTAxQByIgJYd8zIHy9Cz5aY6+IQRByEwVpg2FfRzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6aWV8dX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115C5606A32D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 17:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6aWV8dX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C08B1F0092B;
	Tue,  8 Dec 2026 17:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752422;
	bh=zrRJEx99PQa2GfP/XbS+6nTCN+YKrmstzYaAqW9MRpw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V6aWV8dXz9vQu2QsPm3P3QPa+6X0JQMyoRWGXlN/gzwoo7VC63kgVtwN7drEKyxUU
	 gpN907LI7AAOhGV+wj/oQ9h5ZM6Jz/2q/9ew5lq7xHBpPdGFIgsXtlZZguGi89lG5x
	 Ta+YgePHMWbbAtZKfNd312591dCZFSEmgaPiD9bcUN/vqe0rL1wVh63pRe2CqUgsQu
	 dkozjWFWljO856XKd8QbudtuJ6v9iQN5uovkNrHf2S0QV7HBk34ZQmnS3MqE0H5ztF
	 Mxjv6cmfcRqq1jdz9IM8AZCu2fmp4RN3KpPbrTxA4AhqpKsaBO3jaebt1iJBexmWBn
	 UC31VEFCWorDw==
Date: Tue, 8 Dec 2026 17:53:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, John Erasmus Mari Geronimo
 <johnerasmusmari.geronimo@analog.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: max320210 Fix missing header in max30210
Message-ID: <20261208175339.1de78375@jic23-hlaptop>
In-Reply-To: <e20cc4fb-737b-409f-ac64-49806cf2e602@kernel.org>
References: <20261208151957.1079882-1-broonie@kernel.org>
	<e20cc4fb-737b-409f-ac64-49806cf2e602@kernel.org>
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

On Tue, 8 Dec 2026 16:24:54 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 08-Dec-26 16:19, Mark Brown wrote:
> > The new driver implicitly relies on linux/interrupt.h:
> > 
> > /tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
> >   231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
> >       |        ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> >   241 |                 return IRQ_NONE;
> >       |                        ^~~~~~~~
> >       |                        TT_NONE
> > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> >    18 |         TT_NONE         = 0,
> >       |         ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> >   248 |                 return IRQ_NONE;
> >       |                        ^~~~~~~~
> >       |                        TT_NONE
> > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> >    18 |         TT_NONE         = 0,
> >       |         ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
> >   255 |                 return IRQ_NONE;
> >       |                        ^~~~~~~~
> >       |                        TT_NONE
> > /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
> >    18 |         TT_NONE         = 0,
> >       |         ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of undeclared identifier 'IRQ_HANDLED'
> >   274 |         return IRQ_HANDLED;
> >       |                ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to undeclared function 'synchronize_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> >   645 |         synchronize_irq(st->irq);
> >       |         ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to undeclared function 'devm_request_threaded_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> >   825 |                 ret = devm_request_threaded_irq(dev, client->irq, NULL,
> >       |                       ^
> > /tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of undeclared identifier 'IRQF_ONESHOT'
> >   826 |                                                 max30210_irq_handler, IRQF_ONESHOT,
> >       |                                                                       ^
> > 
> > Signed-off-by: Mark Brown <broonie@kernel.org>  
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
Applied and pushed out as togreg.

I thought about rebasing to squash that into original problem but it is way back
and in a driver only introduced this cycle so unlikely to cause significant bisection
problems.

Thanks Mark and thanks for your hard work on next!

Jonathan

> 

