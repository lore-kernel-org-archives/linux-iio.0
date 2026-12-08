Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743496;
	b=XQk00WMcyo6cs6pn+/E1oXzfhQZW5g3xh/FiHDh0Fz87Kb9BzTquUsARG1v8Ap7XfUzY
	 1YHWWg7MFO8T2HljZJt/Xjw/cVZjfYjqBmX4444ASWf1UeXYiVyWGjHlN4+R5cOfgDiUN
	 mnlL3tT7j5umHQn5BuCKYepyn28xwB2u7DUYLpboufYp2sIJAgo0Op5eW3EoDU/TO9lUt
	 WGX3rtnUjCbmWvLnoAymR7g98DXad4E6AOIML0JCm545X9Uq0/5FPPVIMamwBuWZB+XXk
	 K6twSdFcOmvKAxBZFkq/kSSvFxDa/bfzpFkqnzM8NiJu3QVhbyJXwx0mjFr8+gME/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743496;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1/M5qjpYhaNDAntNmU7UBVynYQN3bM7cPn2euuAl9kg=;
	b=C40z4TS4dC6+u+0adFVjnoes3eur967PlWnD9Hkz9GIH73NuFIBQunPJml7S4aTjJdu4
	 y2Y908KPwzs0w5fJ3ZOQMvobdp0x1VeJjE43AOmgd2X/dt51xKi8EPVn3OuRbWGjVdzU5
	 j/WKaMCwF/t316FuTh4/ReWnuWof8Yo0Hm8sfTLgFdf7jnMNPNJIG9sqm65Va4pIOt7rh
	 fWAyUMWGGiMKoE/Zi6JHSZALZePV9KvZvx2CfOJroOq5iXROO3TF1PzcyGqh9WPTfskdY
	 HMN7Uqp3zGNqL+0GFg4r3PGNwMmRm8+E0773BxLKucL2XmuhoNdO+nH2kiTfRTE8j/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFAfGtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D077A606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 15:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFAfGtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5781F00936;
	Tue,  8 Dec 2026 15:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743496;
	bh=1/M5qjpYhaNDAntNmU7UBVynYQN3bM7cPn2euuAl9kg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DEFAfGtNTUsWjPXsna6f5CrGJL0O14lmdcwkErWPTC5CCwSZ66bPP18nrB6UhtFCx
	 zLOrWZbdBR6B3aev/IPOBuPCiUdyhNb1sF3lYviVes1DV+e6gfv1T8Q3dXj+PzL2f1
	 2Nuy+q8XeMwh/KYTrINpS+KEuOT3Dlf3ypIDogw6do0PtdSqWel5Ik87YiQbqHLpl1
	 bFSTNAVKeTe4DT7Gyyd3gxAiV0fYegYUetW6Sm3d4/PJA9SF0S7V5mGhK31sWt8Dwo
	 Jwpxih2JXo3+2d0CFm6fn4cOfadPqmYiplKSPv7Kx5IqpdIV0BdaFX2pDEwR8XqJ/y
	 jnJtd7zSVtNJQ==
Message-ID: <e20cc4fb-737b-409f-ac64-49806cf2e602@kernel.org>
Date: Tue, 8 Dec 2026 16:24:54 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: max320210 Fix missing header in max30210
To: Mark Brown <broonie@kernel.org>,
 John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-iio@vger.kernel.org
References: <20261208151957.1079882-1-broonie@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261208151957.1079882-1-broonie@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08-Dec-26 16:19, Mark Brown wrote:
> The new driver implicitly relies on linux/interrupt.h:
> 
> /tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
>   231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
>       |        ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
>   241 |                 return IRQ_NONE;
>       |                        ^~~~~~~~
>       |                        TT_NONE
> /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
>    18 |         TT_NONE         = 0,
>       |         ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
>   248 |                 return IRQ_NONE;
>       |                        ^~~~~~~~
>       |                        TT_NONE
> /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
>    18 |         TT_NONE         = 0,
>       |         ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of undeclared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
>   255 |                 return IRQ_NONE;
>       |                        ^~~~~~~~
>       |                        TT_NONE
> /tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declared here
>    18 |         TT_NONE         = 0,
>       |         ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of undeclared identifier 'IRQ_HANDLED'
>   274 |         return IRQ_HANDLED;
>       |                ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to undeclared function 'synchronize_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>   645 |         synchronize_irq(st->irq);
>       |         ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to undeclared function 'devm_request_threaded_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>   825 |                 ret = devm_request_threaded_irq(dev, client->irq, NULL,
>       |                       ^
> /tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of undeclared identifier 'IRQF_ONESHOT'
>   826 |                                                 max30210_irq_handler, IRQF_ONESHOT,
>       |                                                                       ^
> 
> Signed-off-by: Mark Brown <broonie@kernel.org>

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

