Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753122;
	b=RFZFu4mRKmB21qw61flpjJeZtbZ1pZUPks53SMdQgmu7ROYnyLU00DNUKPY4+lDP5iKi
	 BH2ifoVS1ui5SDwIflkCuQfSZ6sqpZhS4jdM/jEuQ50/+hW/rEEv+OTcZRxTzBqsPLTlY
	 wwkabrdn2ICHVkd6O+Pbzi1FdMqJ1KC75I4F0cSpO/uQgT0YBaLMh+09tbaZNKuYqTdnh
	 ZLXmO3E6LSH8Vj/hYxRxEShVxrzEJph41ooHhtP4Y70sjzN0GLmWQKPPkrdXXjgpb5QNG
	 AJ2w7DairlQYmhoSMPLrX1xEwWH7DJhZAeVNC5SePaqwqdWudlhmLuDibTvS7E56eBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1a2o8rFw9SqQ8guLbDvskRx3LlLQuQhr7sZkDndhvdE=;
	b=oXfgopDDNxm6dd53gmG4hR6u0ZSCKANWmFeXIqekdMGLCqAFryvhBIuyFI0Q/xWFEKV6
	 x+md485B04+t2vbAXq9/R9I1R45u+a1yKvFyFtXBNCeA2eKqnJ8ug0UXHuOzp0YcMWs50
	 1O0mL8k0Uw3YWSX6gbr9O0TeqniH5JpgDO/FJB2S7jjW2k4YiErgcTUukyQP5Z4sWcjgK
	 3PZP/31b8ooFl/GCexsuJQSYgRCe/hCXe/FJQRsVk1nEV8zxGYYbHfiXlzs/njZDsE84A
	 KlltqE81Xwi2732R8RdAQiva/g4OnKfygPfYENfD/tnP1tItvizfm+IiUjeIgqlAnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkW1zGZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970C8606A31D;
	Tue,  8 Dec 2026 18:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkW1zGZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC97B1F0092B;
	Tue,  8 Dec 2026 18:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753122;
	bh=1a2o8rFw9SqQ8guLbDvskRx3LlLQuQhr7sZkDndhvdE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dkW1zGZafiVU2a1LQksEJVyKVF9fHzD6KTuHvc4SRLW/UfYZLiIZ7j52uLYM3Pxlh
	 CN2l/0YPKBPU8OIACk/ECSkOnAS9JdJY02z+9wfKrXf+8BgPvGZGMKBmRGmIGOdmpS
	 kE4vAPlPIB9ErEvfYuQfSzD18MENUmgBEP3YBQdYjN4yzXKmnbrY9WZMXBqHGQNbdL
	 bgs6E0/RK0w2JwCrmnyjdsEzKBUpPg9YexmTbLhCFE3hPja0NGTYCPZmDmHn5YW3sG
	 Uc13amQu9d8JJIJcNNv+u4KGMSurkKG6yDl0m4JF8idoUdQnJChZX+O+o3BUC4S7eI
	 Hxh5tUlLjiS5g==
Date: Tue, 8 Dec 2026 18:05:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, John Erasmus Mari Geronimo
 <johnerasmusmari.geronimo@analog.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, "Matthew Wilcox (Oracle)"
 <willy@infradead.org>, Mark Brown <broonie@kernel.org>,
 linux-iio@vger.kernel.org, linux-next@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: temperature: max30210: include linux/interrupt.h
Message-ID: <20261208180520.1c32ea80@jic23-hlaptop>
In-Reply-To: <4311f58d-9479-490e-a484-defc407995eb@kernel.org>
References: <20261208141042.2466839-1-sashal@kernel.org>
	<4311f58d-9479-490e-a484-defc407995eb@kernel.org>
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

On Tue, 8 Dec 2026 15:26:42 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 08-Dec-26 15:10, Sasha Levin wrote:
> > The driver uses irqreturn_t, synchronize_irq() and
> > devm_request_threaded_irq() but does not include <linux/interrupt.h>.
> > It gets the header indirectly, through <linux/regulator/consumer.h>,
> > <linux/suspend.h> and <linux/swap.h>.
> > 
> > The pagemap-headers tree in linux-next removes the swap.h include from
> > <linux/suspend.h> ("headers: Remove swap.h from suspend.h"). With the
> > two trees merged, an x86_64 allmodconfig build fails:
> > 
> >   drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
> >   drivers/iio/temperature/max30210.c:241:24: error: 'IRQ_NONE' undeclared (first use in this function)
> >   drivers/iio/temperature/max30210.c:825:23: error: implicit declaration of function 'devm_request_threaded_irq'; did you mean 'devm_request_region'? [-Wimplicit-function-declaration]
> > 
> > Include <linux/interrupt.h> directly.
> > 
> > Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> > ---  
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Ah.  Whilst Sasha's patch was first, I saw Mark's version first and already
picked that up!  Thanks though for quick fix for this.

Jonathan
