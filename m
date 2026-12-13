Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135357;
	b=jurnEjHVSS1QGcS+rsZsTQDyG2yI1v1UCEMn5wANPiHptgz+sh0IJDFQBohTx4kUzx3i
	 Yb+N9wbXoIrEg048Q9bqaT97LKoJvYQY+vyQOd1SataNhZMQ02CTS45psIJeaFgampAwB
	 6Kqc7soex9P9spNkiN45yyHf72Ez+xLkivV1hooHa2/A6+FwvMel8xk03fjkE3LFjxjrY
	 OXSueGJlsgCxpWGn8107HfBu5slbC1sqG/qfwwq2Thil/kEAhrwsTCkn7cJfkk5OfPiIx
	 qB2zCVbyMoICvfA/sC4ud5E4zIWMRa7Ohrf1tmXoK9aJZZmio4v1PqXyQYYu9RGceAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135357;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yY19GmBRLenGiGPL5HmabMRA7msNIl9ek9moQ+/r+UQ=;
	b=jDC33D3MWj5hDAfqB4SSp71n6/2G6islxljNz9WnTQ69qHIN5k/fZlHC98JquaKwgi2W
	 ygl+naoeNDuMWFeppmIhucc5UDsnvLjLSk+ZsmdB+6hUO1S4mTQAkQAkeWvBaZP1YhVYb
	 WMcenJDuwDy0IvAgPXYiscu+BEN+b9u+yjMusHIpbXON0V+HK6xhrsNsO7uT5WGi6c1rL
	 gG4mym3V5/AJFuS94ijOhyYvbjl50eYu8dn5v0dX4zNeTvwUpb20Mu8mqjOoGwLYaQCS4
	 hMjFac07Dqy+CGQ7IMD1ttWQulHym9luxbxcs+uPStxC4Unsv990QtEZ3EOVwiOJj9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN5uzL0L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D64A606A31D;
	Sun, 13 Dec 2026 04:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN5uzL0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8FFD1F00936;
	Sun, 13 Dec 2026 04:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135356;
	bh=yY19GmBRLenGiGPL5HmabMRA7msNIl9ek9moQ+/r+UQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PN5uzL0LQZVOS9U+j/4ns+l5FTFL8jF5fbdzA7DC4TXjDg/sMBddiqthhe7+oK6Ep
	 hPiYE3EOSb9+QXHQunCFh+T4SJPqiY6YU8kcrjdq9eLQwFHr1+DuFCVCG5f+urmh7h
	 q7JPZ+4ZcCPEy4OsRoP5A38XI1AoO3MtYorV0pKpgHUrpz0wpfs5oG8/P+v28wkSTN
	 irMDE5lMqwXtXEk7Y2jrRdyuztW5hjeIj+ZsqzmjVtNUVVL28Qc5E9Yceib9/iFQ+u
	 zCLTzmGoK047n1pB9nCAxRXCZ4eK3SjSM254SkWeNauuDjbhiOH87jQ/So0NcKFNpE
	 AzMiupv377Vyg==
Date: Sun, 13 Dec 2026 04:15:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Chris Hall <c-hall@ti.com>, Patrick Edwards
 <pedwards@ti.com>
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: ti,ads1018: add
 ti,dout-pull-up-disable
Message-ID: <20261213041550.29a8c38a@jic23-hlaptop>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
	<20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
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

On Thu, 10 Dec 2026 17:12:33 -0600
"David Lechner (TI)" <dlechner@baylibre.com> wrote:

> Add a property to disable the internal pull-up resistor on DOUT/DRDY.
> 
> The chip has a weak (400 kOhm) pull-up on DOUT/DRDY that is enabled by
> default and only active while CS is high. Some boards may need the pin
> to be high-impedance instead. For example, when another device on the
> shared MISO line drives it low, current flows through the pull-up. Or
> the board may already have its own pull resistor or bus hold on MISO.
> 
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
Can we use any of the pinctl standard properties for this?

bias-high-impedance seems to exist for instance.

> ---
>  Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
> index 81ee024be2e3f..4c86b5560a4c0 100644
> --- a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
> @@ -45,6 +45,12 @@ properties:
>        interrupts triggered by an SPI transfer.
>      maxItems: 1
>  
> +  ti,dout-pull-up-disable:
> +    type: boolean
> +    description:
> +      Disable the weak internal pull-up resistor on DOUT/DRDY, so that the pin
> +      is high-impedance while CS is high. By default, the pull-up is enabled.
> +
>    '#io-channel-cells':
>      const: 1
>  
> 

