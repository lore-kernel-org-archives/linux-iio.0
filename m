Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816816;
	b=OJBbtFOk5x9Ff9BkyIOMwPiIGbOCtdNRYh7wjjKkpxITBszzCpw7Uhs7vbfM/AzIiUCB
	 2Cavas3sMpk/zsM/yU861dtzzGb8He2HG6af0A9BGIWxFVpAogEp2kDRSHcr5QjHtngTP
	 2twr9ddwcJ5kXIge6FlzRAvcejDfGXIv2whp812hc0bUyXLXVsqokqJM32smIPwzFNY4O
	 yYAn4+/163o98ogCBiEQor2dBVpNUnQAtsZPZQEWCvXusOY2KrjO2Uv8FuXeHccFRmbR5
	 pX7A5eOb8/s76F/ywFxtTyBfTFg5W3BDVfXAOm6K2vYNaTH9NOzGMCg1WuunTRsdpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816816;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JeXVif8FCNxRkuddmKKkOeLugND76aUL4itM32tmTnY=;
	b=KNwduY5PWvRWVhJoIYNyxyDeQxlEFqdTCjE2FAWQeKygWv8HbqL0Ztb4kmstBWQ9uJ5E
	 E/Lq08Ct+jjUdkhFkwLNJHUwvydNWcwi9whw1DQRiUX+bRfzhcyqgWin6P8juS1+eaWna
	 79Gd4DMw9D9hrmbC5i8EWZaofYf7WXw2/wYcPXEAZhZVQq6Nz186/Izh5o7xflKH78/NA
	 MeI8U2f68zt1sxxDsopA8Y1RC0oZuiVFb2bs6BXGVKqUfuy6+G3/SB7XYh2jEHde8T0xD
	 q21txTjnekhc2xIRd7l+YlOAOhghlMJvwoL6hAqt1K/gXjWVVbt40alP7mZsRN61k6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it3vEtHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39411606A31F;
	Fri,  1 Jan 2027 15:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it3vEtHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21851F000CA;
	Fri,  1 Jan 2027 15:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798816815;
	bh=JeXVif8FCNxRkuddmKKkOeLugND76aUL4itM32tmTnY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=it3vEtHvcj8zJk51Wf6GfWXeo+82g9dykYQLSL2PO4W1EOBl66DbtstabVg2pfZYa
	 DME289F9bncvbnuqK/E9AU/vzf6Cxh+R3CaHnh/e0ya1+qqQeyxc9HLqR60enHyYou
	 ZGjwI16PL3YfXe/r+5RmQkdVFNYBCxW6VnRpje+pps/tNa9GdhHExND/jQfxK+hwxq
	 0McnLklTh/i4AfSyNPnWOgZwgoE8RxTjDy2dekkSpz4CzNvX6LvELGltXNZWMjYpSb
	 SUhENYAHZDPJHDjcLGiwIdgsFrWRLqTgirojPMqFOckjhdq8FO3z86Kz9K4jQYXfSt
	 3lh4wO4QT+MCQ==
Date: Fri, 1 Jan 2027 15:20:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Cc: bruce.tsao@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/9] dt-bindings: iio: dac: adi,ad5758: add AD5413
Message-ID: <20270101152005.00e7741c@jic23-hlaptop>
In-Reply-To: <20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
	<20261231-ad5413-upstream-v3-2-cdb880ce3280@analog.com>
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

On Thu, 31 Dec 2026 22:45:38 +0800
Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org> wrote:

> From: Bruce Tsao <bruce.tsao@analog.com>
> 
> The AD5413 is a single-channel, 14-bit current and voltage output DAC.
> It shares the register map and the SPI protocol of the AD5758, but has
> no dc-to-dc converter, offers a single range per output function
> (+/-10.5 V or 0 mA to 24 mA) and has the SPI CRC enabled after reset.
> Document it in the AD5758 binding instead of in a binding of its own.
> 
> As adi,dc-dc-mode and the range properties do not apply to the AD5413,
> its output function is selected with adi,ch-func. The property is used
> at the top level, as adi,ad74115 does for its single channel, with the
> CH_FUNC_VOLTAGE_OUTPUT and CH_FUNC_CURRENT_OUTPUT values that
> adi,ad5710r and adi,max22007 use per channel. This follows the
> discussion of v1 [1]; comments from the devicetree maintainers on this
> choice are welcome.
> 
> Also describe the pins the binding did not cover so far and that both
> devices have: the FAULT output as an interrupt, the LDAC input as a
> GPIO and an external reference on REFIN as a supply.

This bit sounds like it should have been in a precursor path.  Even those
with the already supported devices might care about this, whilst not
caring about the new devices support.

> 
> The AD5413 needs a negative AVSS for the voltage output; with AVSS tied
> to AGND only the current output is supported. Require avss-supply for
> the voltage output.
> 
> Document the polarity expected for reset-gpios, as the examples differ:
> the AD5758 keeps the convention of its driver, with a logical high
> level releasing reset, while for the AD5413 the GPIO flag describes the
> asserted state.
> 
> Link: https://lore.kernel.org/r/20261128235457.525425a5@jic23-hlaptop [1]
> Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
> ---
>  .../devicetree/bindings/iio/dac/adi,ad5758.yaml    | 113 +++++++++++++++++++--
>  1 file changed, 105 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> index a9b040ac3dee..dbf08e393958 100644
> --- a/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> +++ b/Documentation/devicetree/bindings/iio/dac/adi,ad5758.yaml
> @@ -4,20 +4,36 @@
>  $id: http://devicetree.org/schemas/iio/dac/adi,ad5758.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
>  
> -title: Analog Devices AD5758 DAC
> +title: Analog Devices AD5758 and AD5413 DACs
>  
>  maintainers:
>    - Michael Hennerich <Michael.Hennerich@analog.com>
>  
> +description:
> +  Single-channel current and voltage output DACs with an SPI interface. The
> +  AD5758 is a 16-bit device with an integrated dc-to-dc converter. The AD5413
> +  is a 14-bit device without the dc-to-dc converter; its output function is
> +  selected with adi,ch-func.
> +
>  properties:
>    compatible:
> -    const: adi,ad5758
> +    enum:
> +      - adi,ad5413
> +      - adi,ad5758
>  
>    reg:
>      maxItems: 1
>  
>    spi-cpha: true
>  
> +  interrupts:
> +    description: FAULT pin, active low.
> +    maxItems: 1
> +
> +  ldac-gpios:
> +    description: GPIO connected to the LDAC pin, active low.
> +    maxItems: 1
> +
>    avdd1-supply:
>      description: Positive analog supply on the AVDD1 pin.
>  
> @@ -32,6 +48,19 @@ properties:
>    vlogic-supply:
>      description: Digital supply on the VLOGIC pin.
>  
> +  refin-supply:
> +    description:
> +      External 2.5 V reference connected to the REFIN pin. If not present, the
> +      internal reference is used, with REFOUT connected to REFIN.

Why wasn't this in the previous patch that was dealing with supplies?

> +
> +  adi,ch-func:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [1, 2]
> +    description:
> +      Channel output function. The values are defined in
> +      <dt-bindings/iio/addac/adi,ad74413r.h>. Use CH_FUNC_VOLTAGE_OUTPUT (1)
> +      for voltage output or CH_FUNC_CURRENT_OUTPUT (2) for current output.
> +
>    adi,dc-dc-mode:
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 3]
> @@ -93,6 +122,10 @@ properties:
>            - const: 22000
>  
>    reset-gpios:
> +    description: |

| is only needed for when we want to maintain formatting. Can't see a reason
to care about it for this text.

> +      Reset GPIO. For adi,ad5758 this property uses the legacy driver
> +      convention, with a logical high level releasing reset. For adi,ad5413
> +      the GPIO polarity describes the asserted reset state.
>      maxItems: 1

Thanks

Jonathan


