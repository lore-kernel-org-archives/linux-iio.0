Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658344;
	b=cl5tUpNm+1OnhG5WynMdiAqjNVhpXkZDnF1bDMCw+ipbs8YnpBmHkCieluoBRzD02DjC
	 05sV3t94OJU2NZQp+vcpQV48Z5bHxMC6XTix8Moiwup2K4XBAFzAq/gJ64prNHGlbscFZ
	 P9GtaOsu1Emmm4JCtTNmw8WnxILNKaKUp6nermXU/BynclEHgXKsbYu3EEEZrrIRQD9A2
	 ZD4AgIb3Ile1phZvRkLt8Fx5Jr8ucZg0/YxNDRaJ5wsacXMsk86SFsf04j7Mbv9CuzA49
	 4yVDNrULwnLoeiiZLQBn7ZxeWnChYnGiwNUz4Xv1b28w0vyuSnqXOJG4XNFyNzQc0Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ar2FkcBerglC2PuOly0pK/BWr1i2016yI6OXXWdA6cA=;
	b=rj+KVA32mMgn55DIPNTqHw2Zpv1bxk4Y8Hy6aUmdF+fq/jqMGxvT/lFz0haEKfofRde7
	 WDDIMO+Xra4+ZNFufyoZ2i4mc3qJBpY4l/Woru0CY/j+9vL7f7FJb3bqJhyUOR0kclqTB
	 SNUmBEgjYxvVb4g0PuHI7s2dRee+Q3ZXbPtSRb0TXhPi9ZJuDlggep6GgN0QJ7YvRvjle
	 ZttVk/usykRdzeVA2OcNj3gCagiVt7g01TSaABINhP4F4Q9JvRVG6cRUcOxIj/wk/bCHa
	 Kj2gJONMT1kWimSl2HZq+GmJ8COUHVgKmtkKszgnEaD2zg1FEtqNoyV2xFGmJ/7iQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdvkKP6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D282606A31F;
	Wed, 30 Dec 2026 19:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdvkKP6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AED1F000DA;
	Wed, 30 Dec 2026 19:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658343;
	bh=ar2FkcBerglC2PuOly0pK/BWr1i2016yI6OXXWdA6cA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PdvkKP6ywxgqlkCuyY5E70Mx6zeAW57vxtiMBZmFts45JR4xNHYa1O8J2l5so35KC
	 NqnXRxSmV/fHaExTduoTTME9GYWtPBVz0BAOBMDJkfM5myBWo5LJ6IlxS7vCjgP2Bv
	 Iqn2hNePxG815fWmjy5NgnKWAiwQboDIah/FjCTEhDZy2IkotxrqENxQsYabWHdRfr
	 DHIOqxIuNKMTkx3VTTo8rpZwb158K6uS/ERzReH0pG9QCBgDmJVFCGLuYCG3ly98Yv
	 F30NCEClQRX2I5eU7RXCicNdOauq6nbEla55E7YHvQemjoQfAo0Wk9oBFDjDWcUPB7
	 eTAOwQnXJWTaw==
Date: Wed, 30 Dec 2026 19:18:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Tsao, Bruce" <Bruce.Tsao@analog.com>
Cc: "Hennerich, Michael" <Michael.Hennerich@analog.com>, Philipp Zabel
 <p.zabel@pengutronix.de>, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>, "Sa,
 Nuno" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, linux <linux@analog.com>
Subject: Re: [PATCH v2 4/4] iio: dac: ad5758: add support for AD5413
Message-ID: <20261230191853.53efeff2@jic23-hlaptop>
In-Reply-To: <DS2PR03MB8418FACD86BA870006182F1FFB22A@DS2PR03MB8418.namprd03.prod.outlook.com>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
	<20261220-ad5413-upstream-v2-4-d4ec64d1431c@analog.com>
	<20261220143035.3c3a7291@jic23-hlaptop>
	<DS2PR03MB8418FACD86BA870006182F1FFB22A@DS2PR03MB8418.namprd03.prod.outlook.com>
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

On Mon, 28 Dec 2026 10:34:24 +0000
"Tsao, Bruce" <Bruce.Tsao@analog.com> wrote:

> On Sun, 20 Dec 2026 14:30:35 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > Andy raised this. Flip to the reset controller approach with fallback to software
> > reset.  If it turns out there is a corner case this breaks on the older device
> > (would probably be a path to getting that hardware wedged so software reset isn't enough)
> > then we can strengthen the Kconfig dependencies to ensure we have the reset stuff
> > available.  
> 
> Hi Jonathan, Andy,
> 
> I looked at this for v3 and found a case that breaks the older device,
> so I would like to check the direction with you before I send it.
> 
> The existing AD5758 code uses the GPIO flag as the line level, not as
> the asserted state. ad5758_reset() does
> 
>     gpiod_set_value(st->gpio_reset, 0);
>     usleep_range(100, 1000);
>     gpiod_set_value(st->gpio_reset, 1);
> 
> and the binding example has "reset-gpios = <&gpio 22 0>;". The RESET
> pin is active low, so a device tree written for this driver has
> GPIO_ACTIVE_HIGH.
> 
> If the AD5758 moves to the reset framework, such a device tree goes
> through the reset-gpios fallback in drivers/reset/core.c, which passes
> the flag on unchanged, and reset-gpio.c sets 1 on assert and 0 on
> deassert. With GPIO_ACTIVE_HIGH the assert drives the line high and
> the deassert drives it low, so the chip is left in reset after the
> sequence. The reset calls return 0, and the software reset is not used
> because a reset control was found.
> 
> This is from reading the code. I have not run it: my board has a
> vendor 6.6 kernel without the reset-gpios fallback.
> 
> I asked about the polarity in the patch 1 thread, and Krzysztof
> answered that the meaning of the existing reset GPIO must not change,
> while the new device should use the true polarity:
> 
> https://lore.kernel.org/all/20261228-rich-opalescent-yak-bad6e8@quoll/
> 
> So for v3 I plan to:
> 
> - leave the AD5758 reset GPIO handling as it is today;
> - use the reset framework for the AD5413 only, with the software reset
>   as fallback, and GPIO_ACTIVE_LOW in the binding example.
> 
> Is that acceptable?
> 
Yes. That sounds like it is the best we can do.

> Thanks,
> Bruce
