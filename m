Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881301;
	b=Io80xPUNbWAbG5OQMkqxPQP/BFh2KIudOWPslv3793ng4AQ20WmwWHRyagPBwQRmj8kB
	 5DFqaFAodXs5/4FT6+gVBtHQGbU7FDeCltMG3UIG5y9eLy+r8fFtBiwxfjggR7Rv6w/gO
	 asQRJYJyTcz3ZCnFDLzSAwlIOD7gWQFaaX6e/OJ9v1rwtk4WEIQlVBUs9oAjsbexPHmjo
	 YfmAR0mnFoV0eRGOZ6S7EMmYQJr/anysdzN9IjhRgWYKf1cP6IHJ4UOYu2u0oQPX2WtFG
	 y6MoT7Gl9KzNNWnu12zLx+LXVSNugLfroWSEfXUDA/bXkVlzgj7X/26gCb4CwGLuvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ugZ/bk1zh4L5aFJQeDv4Iu3HvV53+Cm7EvKy2zi0p2Y=;
	b=3KzCaXnPDEhL6jFcNtvVIDvvls4n7iQpdBHu6CwZZZtgC2IilwB0ES7JbpJPpATRDfCm
	 gGVflsgEVhDPkeLR95mEL4w15UPmJunr2GvmrAUFy+haW23IvE1jlkf27NPrPkwEsf27s
	 6kOX/heGSqr7Kynx6QZu8Cfo7OAXbgqrK40031fYutH+O+VNo/AR2H1FJvsRyZTdzTFcw
	 UwrQYw/0UHbNZ6dtsNwQaj1ZIwL6o/1uYAYyo9XZlVl5SwZIUPtp6BU/mrLA0PxURZn06
	 VLGJl8QgGr4/Tl3joo0GjSXVNfHvzKUMIcruGAg8iNW148Opg29FRQYRKgi3Cf32ssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1YGendT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1BF606A31A;
	Mon, 21 Dec 2026 19:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1YGendT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D041F000D9;
	Mon, 21 Dec 2026 19:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881301;
	bh=ugZ/bk1zh4L5aFJQeDv4Iu3HvV53+Cm7EvKy2zi0p2Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=e1YGendTGeiPxcg43uUVTkjgOz+3+696rzrBGZL0gOOdA2sMl7Ibe/C9awYfZ9cyV
	 fFatxPqxAr5tEOIbPvmp7Bt1rCGJ41AOGcyn+f3wsb9CqufVNVQGkvhOOM37CtTV/Z
	 7y6zD0/i25HIuxVWK/rZK30tLxDHirZmlgYeIXz4VH4VGGfinjuofVEv2YJSA75XKj
	 uRvDj4ePMzlny0CwmmDf3iYdx2ReqJTDpHOmoK9AwHHAKuM0+wiueHoRL/ZXdaiiBH
	 0ICgPhucgj/qI6fmMFFJEuwMPDhK9p0xZQkrF5jR5C/r4Wy/2jGBO9z2Oz14Bp4Xtn
	 upyW4lcsllsnQ==
Date: Mon, 21 Dec 2026 19:28:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, Jessica
 Zhang <jesszhan0024@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
Message-ID: <20261221192808.0eafbe56@jic23-hlaptop>
In-Reply-To: <20261220223720.483103-6-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
	<20261220223720.483103-6-dieselnutjob@tuxtab.com>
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

On Sun, 20 Dec 2026 22:37:18 +0000
Philip <dieselnutjob@tuxtab.com> wrote:

> The MXC4005 and MXC6655 are listed as trivial devices, which rules out
> the mount-matrix property that the mxc4005 driver already reads and that
> boards need to describe how the sensor is mounted. Move them to a
> binding of their own that allows it, together with the optional
> data-ready interrupt and the supply.
> 
> Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
> set externally by the pull-ups. The supply is optional so that existing
> device trees without it stay valid.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
This AI tool use section now belongs under the --- 
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Sign off needs be a recognisable name. Whilst it doesn't have to be a ful
legal name, there are a lot of Philip's in the world. 
It does seem that with your email adddress / dieselnutjob is easy to
associate with you. So maybe that's enough.

> ---
>  .../bindings/iio/accel/memsic,mxc4005.yaml    | 56 +++++++++++++++++++
>  .../devicetree/bindings/trivial-devices.yaml  |  4 --
>  2 files changed, 56 insertions(+), 4 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> new file mode 100644
> index 000000000..d652fa534
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> @@ -0,0 +1,56 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/accel/memsic,mxc4005.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MEMSIC MXC4005 and MXC6655 3-axis accelerometers
> +
> +maintainers:
> +  - Philip <dieselnutjob@tuxtab.com>
> +
> +description:
> +  3-axis I2C accelerometers with selectable +-2G, +-4G and +-8G ranges and
> +  an optional data-ready interrupt.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - memsic,mxc4005
> +      - memsic,mxc6655
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  vdd-supply: true
> +
> +  mount-matrix:
> +    description: an optional 3x3 mounting rotation matrix.
> +
> +required:
> +  - compatible
> +  - reg

We'd normally require vdd-supply whether or not the driver
actually turns it on, or fallbacks can be used.

Otherwise this looks fine to me.

Jonathan

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        accelerometer@15 {
> +            compatible = "memsic,mxc6655";
> +            reg = <0x15>;
> +            interrupts = <12 IRQ_TYPE_EDGE_FALLING>;
> +            mount-matrix = "-1", "0", "0",
> +                           "0", "1", "0",
> +                           "0", "0", "1";
> +        };
> +    };
> +...
> diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
> index a8b2b9dea..49de805f5 100644
> --- a/Documentation/devicetree/bindings/trivial-devices.yaml
> +++ b/Documentation/devicetree/bindings/trivial-devices.yaml
> @@ -265,14 +265,10 @@ properties:
>            - memsic,mmc5603
>              # MEMSIC 3-axis magnetometer (Support I3C HDR)
>            - memsic,mmc5633
> -            # MEMSIC 3-axis accelerometer
> -          - memsic,mxc4005
>              # MEMSIC 2-axis 8-bit digital accelerometer
>            - memsic,mxc6225
>              # MEMSIC 2-axis 8-bit digital accelerometer
>            - memsic,mxc6255
> -            # MEMSIC 3-axis accelerometer
> -          - memsic,mxc6655
>              # Menlo on-board CPLD trivial SPI device
>            - menlo,m53cpld
>              # Microchip differential I2C ADC, 1 Channel, 18 bit

