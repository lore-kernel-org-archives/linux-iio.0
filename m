Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754081;
	b=1LAiL5/BYYu3HgajkGeVa5tyGONPjmlQY5kCdmAXUiw+CinQ61Tb1dQNnU9riZ0XGY2Q
	 h6HoPPuBX9/SVTl/LWCEoku+Fg5YXZ7DCg5+LuJT8f9k/mMF5syVAQxOFIUeuGTPyMeGj
	 RephIJYZ71YbffV8Wyz+dYVxaM5l+taWeZzW9tCIcGYM+Sful7MljQUna0DDVeRTvkXMW
	 6ALGrPLWDrvwDHLe0GfbNXSOlhjZLM1zCPRA0HNC1OIJPPhT3lM87/Utbao9kUsXS54Vo
	 qAdsWsJGijxsG2xnuky+qKxYSFKD3MeUV0CA6ZpoLKE4Ch03EwKig/1HUrRw8leX/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754081;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=luYkm7J7RUykGZF47Knu5aF+9il1la9NPlKCRqdF7j0=;
	b=Iqh1oVOGySTXDrL5YWu86mZ7FwDl5yLQvMabjs3llOAy2zmtW3MweQR8ZtvX8h/LPWMM
	 EdGJ/tHtuKZuzl07KoDs9wtmR7fra4k4CZRbEdhqtiuvDQB7BRX2Vjl5UTMbJV6rrDI1L
	 rzzmmPFvD5AfSgpHb7bDEaxWXAuRnR8xFfc0eymMBhp2K+uMDJhbBQzJ/MM+0IK73720L
	 2TClhtYlkZ5jRLkvUGyx+uDF5gUw5xOUNriJCvTuLM9rLAbZRD20xHpgikjCYiEJNUb+B
	 vc2xaGtgWQ/t1+PzhUSghb287Tbtde7kUmy4c04NJ502H13D/dQOQwZSDVuUN05nPTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D50rfY0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D345606A31D;
	Tue,  8 Dec 2026 18:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D50rfY0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FA91F00936;
	Tue,  8 Dec 2026 18:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754081;
	bh=luYkm7J7RUykGZF47Knu5aF+9il1la9NPlKCRqdF7j0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=D50rfY0PtWKoR5yhyBHXpiS8qqpWsi4OlwWyeHou2nVP+KefzrMKLbeiKAtgVe38H
	 My7doHVdA5ymd8AObxMVNdf5Ep3d5MNOXyfiv9SUB+wneRrLAIRUSZnQkZl9RQfaNt
	 Z4GqwOtazh2mwnxXSbuYtiC9EIxSTzexnrO/j7CXrXy71oDZRYdFfwrQIUZPHYiSuZ
	 Y7XUSkZ0NeVFu9pjb042UwUzLI/dsFi33+iqJ3HTU3fZyxBxtRtHq4NcltNPYAdzgc
	 WBnAhgqCyH+PGYfym8Ju4PnaxuqKMgGVSfsLz6LWUBSNwBQndLetADFcLqOtVVex+Q
	 HOR4ZWrwCuf1A==
Message-ID: <05d89705-9018-4e61-95ab-4450e86cc588@kernel.org>
Date: Tue, 8 Dec 2026 19:21:14 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iio: temperature: max30210: include linux/interrupt.h
To: Jonathan Cameron <jic23@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
 John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Mark Brown <broonie@kernel.org>, linux-iio@vger.kernel.org,
 linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208141042.2466839-1-sashal@kernel.org>
 <4311f58d-9479-490e-a484-defc407995eb@kernel.org>
 <20261208180520.1c32ea80@jic23-hlaptop>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261208180520.1c32ea80@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/2026 19:05, Jonathan Cameron wrote:
> On Tue, 8 Dec 2026 15:26:42 +0100
> Joshua Crofts <crofts@kernel.org> wrote:
> 
>> On 08-Dec-26 15:10, Sasha Levin wrote:
>> > The driver uses irqreturn_t, synchronize_irq() and
>> > devm_request_threaded_irq() but does not include <linux/interrupt.h>.
>> > It gets the header indirectly, through <linux/regulator/consumer.h>,
>> > <linux/suspend.h> and <linux/swap.h>.
>> > 
>> > The pagemap-headers tree in linux-next removes the swap.h include from
>> > <linux/suspend.h> ("headers: Remove swap.h from suspend.h"). With the
>> > two trees merged, an x86_64 allmodconfig build fails:
>> > 
>> >   drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
>> >   drivers/iio/temperature/max30210.c:241:24: error: 'IRQ_NONE' undeclared (first use in this function)
>> >   drivers/iio/temperature/max30210.c:825:23: error: implicit declaration of function 'devm_request_threaded_irq'; did you mean 'devm_request_region'? [-Wimplicit-function-declaration]
>> > 
>> > Include <linux/interrupt.h> directly.
>> > 
>> > Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
>> > Signed-off-by: Sasha Levin <sashal@kernel.org>
>> > ---  
>> 
>> Reviewed-by: Joshua Crofts <crofts@kernel.org>
>> 
> 
> Ah.  Whilst Sasha's patch was first, I saw Mark's version first and already
> picked that up!  Thanks though for quick fix for this.

Huh, I just realized I reviewed both patches without noticing they are the
same. Oops.

-- 
Kind regards,
Joshua Crofts

