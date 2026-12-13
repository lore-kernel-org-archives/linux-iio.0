Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191302;
	b=B/C0Ei6TwyQLCAYvbf11bPb1KsBIENLAdFlBp4BdQDkk3qvE+dyxAqk4buioj7LNp1Sq
	 RBF2cceTHKar660rdVYms/XVxwUPDEvwr2C5ADWzwrPd+ApvAZY7tcK3Fb5jAWXZxOi6p
	 Uv+4LJBU6YGsv8ZG40YOVKpnMICIPXUj/KqI2PAbxInmKu49z7cZA/7ABaGJRAum+kD4D
	 7qbLXoMRz7hpMSFKxbnP8mn89E1Lv2q+i5U0VvpGIWZ64b5xw2btVbxswFwX9P/3i1Uzp
	 kszj6Ac148o8lX8lvD/ET5Mi02//PQ2w0xi1WM+CBWkWYh43T00IQc8RHi+HQTl07yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6M21k3zUSCHBYmUAVm3hKBIiFcNpjZe4wPbcexVOJng=;
	b=gDMqevz3hMFWS+k1ewMlj560DRQQ3HT2kE7SycRTxxL+v3yB0zCpN4dVCIWNjXZfS5Xt
	 W1ecOFVy3a6aqae3mLEcRvkJeBrZa91x9HhDoYJZMdiIFrdJj8vaQXRLlDPWYYPpGk9U1
	 1snt0j5yRk8bYWO9ozGBvIxZDnDWy0Dw88A83Ifa0uewFisMBNHG7NcYikvOGQtiCFewD
	 i+m0/cFZ0H5kMXqGdgvIB307/yQLvAkKzqI6fIhrGfTPRkyBRtOxY8aUr4cImoGiymv9Y
	 SNA+czd3bmpXnv6k4W9eTxdlJYwVfIGiONHBACcoKl5kBv9IQEDeb1hHcAweK22K+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLgTizLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D40606A31D;
	Sun, 13 Dec 2026 19:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLgTizLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97861F00936;
	Sun, 13 Dec 2026 19:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191302;
	bh=6M21k3zUSCHBYmUAVm3hKBIiFcNpjZe4wPbcexVOJng=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kLgTizLeQyqo8wg+DbyCE4bSuE/c6ae9mRIAEfCmDb7ZQDbKKxh9TVn1K9tNRs1ny
	 Ys8I2LJX6Um0TjgC5p1H7MMB/yZGT3qdM3FoQw/zMiIhpfBShR5rNcZpj33ASbTZ/F
	 Yq9l3hd38nIEk2Pk3BSYLOtqFCmb+D9YdgTx/kq2OzSxiUtV42jRpK3JhEZECgfEmj
	 ygRM5qylDoxbQ1czr9PkQNpZYQfMLkGCPDtdeOFW1CZkwgMcKbn0GwE6yphjldyeek
	 BiJxzXJqpiNwHTfQ9lrnOmLzvnQ/HXBTxVL8kqIwegToqiaqvTuj2bNGx3XQ1K231E
	 xFHBl25xbmhQQ==
Date: Sun, 13 Dec 2026 19:48:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ariana Lazar <ariana.lazar@microchip.com>
Cc: Guenter Roeck <linux@roeck-us.net>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-hwmon@vger.kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Marius Cristea
 <marius.cristea@microchip.com>
Subject: Re: [PATCH v6 3/4] dt-bindings: iio: adc: add support for PAC1711
Message-ID: <20261213194810.721e9108@jic23-hlaptop>
In-Reply-To: <20261210-pac1711-v6-3-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
	<20261210-pac1711-v6-3-2be708c1376d@microchip.com>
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

On Thu, 10 Dec 2026 16:34:07 +0200
Ariana Lazar <ariana.lazar@microchip.com> wrote:

> This is the device tree schema for Microchip PAC1711, PAC1721, PAC1811 and
> PAC1821 single-channel power monitor with accumulator. The PAC1711 and
> PAC1721 devices use 12-bit resolution for voltage and current measurements
> and 24 bits for power calculations, while PAC1811 and PAC1821 have 16-bit
> resolution and use 32 bits for power calculations. The 56-bit accumulator
> register accumulates power (energy) or current (Coulomb counter).
> 
> PAC1711 and PAC1811 measure up to 42V Full-Scale Range, respectively 9V for
> PAC1721 and PAC1821.
> 
> The accumulation-source property aims to specify what kind of hardware is
> intended to be used/available for the user. There are two main cases here:
> - the user wants to measure also the current/power consumed before the
> driver insertion (e.g. from the boot to user control) and if this is a
> runtime setting, the hardware accumulator will be reset by the default
> configuration the driver starts with.
> - the driver does not know what type of hardware it's dealing with. In
> case the part is monitoring the charge/discharge current it does not
> make sense in user-space to change the accumulator to calculate energy.
> Same if the hardware is intended to calculate energy it does not make
> sense in user-space to change to Coulomb counter. Changing the setting
> from one mode to another will reset the hardware accumulator inside the
> chip.
> 
> Signed-off-by: Ariana Lazar <ariana.lazar@microchip.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3a19da74d00c9dfb48e900df71a86d4686d3ec2c..ebba9b0b3f834576b422b96283f9a3cc79405c3a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17889,6 +17889,12 @@ F:	Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
>  F:	drivers/nvmem/microchip-otpc.c
>  F:	include/dt-bindings/nvmem/microchip,sama7g5-otpc.h
>  
> +MICROCHIP PAC1711 POWER/CURRENT MONITOR DRIVER
> +M:	Ariana Lazar <ariana.lazar@microchip.com>
> +L:	linux-iio@vger.kernel.org

We are dropping the L entrees across the tree. The top level IIO one will
provide that assuming anyone is using standard scripts or generally awake
if they are gathering addresses by hand.

> +S:	Supported
> +F:	Documentation/devicetree/bindings/iio/adc/microchip,pac1711.yaml
> +
>  MICROCHIP PAC1921 POWER/CURRENT MONITOR DRIVER
>  M:	Matteo Martelli <matteomartelli3@gmail.com>
>  L:	linux-iio@vger.kernel.org
> 

