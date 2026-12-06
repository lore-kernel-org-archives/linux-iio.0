Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593659;
	b=PQYiNgaYOIPYKxCM7yKKtTSlG+O0k2VT2OTfzrLQeL1snkXTJHRswbzJKPWLkrxj7eiM
	 8yhqAYbyC+DpEoiK/kISs4SaEAMny1rROkY3rONyOaKx/LfK/Q7x2RVsY8COR28XJHaHi
	 3aUN7v72AE4U3FS5joDcvmHMywo+CfajJEhwc5fkrZxVM7539exq0fSEYnOUtob8jGjYl
	 T7rkJ75XGuablTNmf9DNavj8nzb3YFjWQhFOKCnNJkEGRB320AffHyoGVrVOwfYSXOzU6
	 FhMns9UQVj/2BbDa0GSrXX3yejzem+eXfyy71S1+ddD3Hby7rH5ZDVDLNMmhSvpt0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593659;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/iZfMdnecTH4HKvrCtaSwJGOte7vKL69YGIHXObYEpw=;
	b=EhZ8DICoR6mgttAgvWPA/NK20YAvV3pUYO84e7ttktRnRHWbL6Xp2U2qPgnjFkGy/j+2
	 keBLmdW+oUFDnM9g6Fa7OhPaHYs7JXukjhQA7x6e6TjFr4gu3YygFGMr5q5mwAhx6UGx8
	 qigxFc8nHUpUaQNL0Zxu9I8VNuyUUy89XV7PAMhsGHKkYLT0VBLI7ybwh6rEMF29jz8aE
	 M6vh9qpmZoIiK0HOB8ZYMK0+redB8rPZGL8YrQDBZccWBlBoE3KreUvo+uOYB4k1h97nv
	 Rt2pnhjJEwwmLFXxt0igel05Px9Az2Y3TNX9pt0HasRwOuW0tEnbigm8FaooJKz2xqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcxyNlf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA140606A31F;
	Sun,  6 Dec 2026 21:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcxyNlf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EA11F0092B;
	Sun,  6 Dec 2026 21:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593659;
	bh=/iZfMdnecTH4HKvrCtaSwJGOte7vKL69YGIHXObYEpw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YcxyNlf2y6cg7Urysr91+vYcBtmIFJnxts7haUI9v9glddSCk7LgRMxKteykJ6YqJ
	 M2gzR4R4vDwHjQg+oaMi49MbggZo8uqi6DWY2YNroAMjvpCx3EGgnwyJNoNOvv1xuM
	 DRV+oqdjWlRhtHxNwTdcEH0vLbcFkR7zolvYO9HLTQMuOCM1f5yF8spkfwcbwBpUUP
	 m0izKk6YMf0/sfU9xqA5Rm8NuFGduhVMnm6Qlzy/J98Rvwdp5eOreNdfVpNmcVxSF/
	 6b2fOeP7KbBdBOHMbkc29nL/O1YVHvuWDEhrYW+oXgG/szSYRW9vP2sSyHtSrQAuyz
	 My8NVLN2eEG8w==
Date: Sun, 6 Dec 2026 21:47:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Maxime Ripard <mripard@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v6 0/8] iio: adc: at91_adc: fix NULL trigger dereference
 and convert to devm
Message-ID: <20261206214731.793486ae@jic23-hlaptop>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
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

On Thu, 03 Dec 2026 19:30:04 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> This series fixes a NULL pointer dereference during trigger teardown in
> at91_adc and modernizes the driver to use firmware-agnostic property
> APIs and device-managed (devm) resources.
> 
> When the "atmel,adc-use-external-triggers" property is omitted from the
> Device Tree, at91_adc_trigger_init() leaves external trigger slots in
> st->trig as NULL. Patch 1 provides a minimal fix in at91_adc for easy
> backporting to stable kernels, while the subsequent patches modernize
> the driver and convert it to devm_* APIs (removing the manual teardown
> code and the st->trig array altogether).

FWIW I took a look and had nothing to add to Andy's thorough review.
So hopefully we should be good to go for v7 with those minor changes.

thanks,

Jonathan

