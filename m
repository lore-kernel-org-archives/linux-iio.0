Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708565;
	b=MQeYYuO9gsq/H4XjtYiLL30xId8YgPuDsSL9C86LEwjARaVk18ahBv1EnXheNPo3qAK2
	 hKr7EBaXtF0UBTaay7xH6SifDl/lgzJZhu2BLHV5zKrT80e8T42CXnpMhyEeynDv1HDWG
	 AnZxkVPjTUpAj56Aek6T/8znr0fVFmiWKWY2lIHZB+dQO2bvLMwK7DgTChizAQ8AJARu6
	 NBe8RLBqK1FZCJvfKG7IG4n3+yJ6ff2vxsk9vtrKEUKZTekTLuxKQLhoQSvLecU2EcKqP
	 CiT6La13IhbhOK+AR8lSFq97gCpX/uA+ZAWXdOJwPUfjJ4ZHLr5mC6jF7FphhNdhTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YXvWPBgJClliLoiH7VfvzKdzvaoQw7R0UQHKfK7RKLo=;
	b=mx29IyVWNAdPcUebCOQx7rVuMiYQqNCKMdhsKGGtZiLnbE6wNDKHO27KmITfGEZlsTXR
	 084NR9WO/DWvWbf8ButGUl0yLnaTEeuJVxgntLMM58ZvMQlAJRiKcIoz+kXzt9jZccFeH
	 QeUOvN/PkF8UDG/F5ExM5K/PNblTHbce3JwbKQT67wCk/kwsxgWZNJIdPhbiWem60UvBw
	 aiVFh+JGhR1tfjtlWf9buQxP3jShICmBj29mL2YHyxT2Bj8MeGFfGIriDR7LK3tTqh+XS
	 4g/EXKhphulA1NvUZfx251s7Mx/NRJvG3a1DXNziPtRBoHtnlfJ549FhtnDjXy8IorA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILiNs79q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89211606A31F;
	Thu, 31 Dec 2026 09:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILiNs79q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049681F000DA;
	Thu, 31 Dec 2026 09:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708565;
	bh=YXvWPBgJClliLoiH7VfvzKdzvaoQw7R0UQHKfK7RKLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ILiNs79qHNLjg2K3H14HLInjdf2XP+4Uqiwspn4WCDxmxemJNGotfOD3tFxloWG5A
	 QUZiwm0EjRE61cvCOun71fsQT72x2ZGZ5h3X9RTPepg+V6PmKxOVvLTyolCbypPjmf
	 OXynrV1sSChEGC3Vfkpr513zMLhh9yQn1ruHnW3sXHPG5IcicUx7nzXxXEBzSYD7Hz
	 Uebkc+18JOZRbjziBHuFU/3qEYVBNZDmQaHuQs8bR6YY2wjxyejUhirzPC6yfS4w06
	 ULDmiHzgFGgg/f3i53SSXHZ8WCSGfdccvdJRrV8i9RklkP9SsJv0D3fweLRXBb83uY
	 b7I/YH1tkz0jw==
Date: Thu, 31 Dec 2026 10:16:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/12] dt-bindings: iio: accel: bosch,bmi088: fix
 interrupt trigger type
Message-ID: <20261231-diligent-saffron-myna-47abd7@quoll>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-2-jerrysteve1101@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230082334.1664618-2-jerrysteve1101@gmail.com>

On Wed, Dec 30, 2026 at 04:23:22PM +0800, Jun Yan wrote:
> The BMI088 accelerometer sets the interrupt pin polarity via the LVL
> bit in INT1_IO_CONF and INT2_IO_CONF.  An active-high output produces a
> rising edge on the host side and an active-low output produces a
> falling edge, so the interrupt is edge-triggered; the Bosch
> BST-MIS-AN006 application note also recommends edge-triggered
> interrupts on the host MCU.
> 
> The binding described the interrupts as level-triggered and used
> IRQ_TYPE_LEVEL_LOW in the example, which does not match the hardware
> behavior.  Update the interrupt description and example to
> edge-triggered interrupts, and document that without interrupt-names
> the first interrupt is assumed to be INT1 and the second INT2.  There
> are no in-tree users of this binding.
> 
> Fixes: 14aae60174db ("dt-bindings: iio: accel: Add bmi088 accelerometer bindings")
> Link: https://www.bosch-sensortec.com/media/boschsensortec/downloads/application_notes_1/bst-mis-an006.pdf
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  .../devicetree/bindings/iio/accel/bosch,bmi088.yaml        | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
> index 3cb82576d758..13f6e3a08073 100644
> --- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
> +++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
> @@ -32,8 +32,11 @@ properties:
>      minItems: 1
>      maxItems: 2
>      description: |
> -      Type should be either IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_LEVEL_LOW.
> +      Should be configured with type IRQ_TYPE_EDGE_RISING or
> +      IRQ_TYPE_EDGE_FALLING.
>        Two configurable interrupt lines exist.
> +      Without interrupt-names, the first interrupt is assumed to be INT1
> +      and the second (if present) INT2.

Then this should be expressed in schema for interrupt-names:

interrupt-names:
  minItems: 1
  items:
    - enum: [ INT1, INT2 ]
    - const: INT2

    Best regards,
    Krzysztof

