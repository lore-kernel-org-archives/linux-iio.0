Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712165;
	b=Tfqzd8t+BGYQRHGDmtdnaS9/d4sHkJP6aFWyM7iz1gqIkFc7Xcby08fDGsxJIgobZKUr
	 4BnDaq/zeWbkIRCddNQxm+zpd70vJpFr469BScDTuuqLO1aT/bLWw/ZbPIYfm4vNoy682
	 hbOWUyhhnf6AaN3oap4PZGPUF2Pz9kFxKYFKI3AjyzU5HNMs9F49Glr8WtlK9ImtztkLk
	 DTirLkJ3II/xs9lavMcbEVuAF2rcvzO13+tkXq91xSHXP5sfqRDEK9QifFI8fWYK2PI7V
	 A5NNEGABi17W/1T0lEaBFUKrs7LuI7AwYBZSxmtCNDF2lfCTOE5OoG6dt8l7r5SWzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oi2o6MPDdHcpN1C0sjzdJ2bMMc+bDGdG3yiZMK+eB6E=;
	b=Juw+rrrrTuIsGrL9vlqJAAeYLA+aK9W78aARLBKI/mPKk3RzCiY9vk+TIam6Awow8M/Z
	 O90ECbIp5MbP07NGb2p4aS2NyONLy2cJlEFmocVa4zgLYnQiNtFmVJbqllKRCeOwUd/Cd
	 YTSysKsMgkaglepeQlKo/5QXduW0EBaMjE4b8Oo0Asy3mS/r3SF6lJSyiyvbDJ64Oresi
	 Ne7D3mbblN6t22WF+26Quj1kbJRS89sQpoQ5ocPcI5JtXCotAnQx2J23Pdcozj0Vmss3+
	 WrLCZMT3bXa/3IkM+TMHB0K5wShXQnuAnrQGzKxLqOr08GoDZ7oQkSEzXohf7BvPALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfF6GFBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8676606A31F;
	Thu, 31 Dec 2026 10:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfF6GFBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8F01F000DB;
	Thu, 31 Dec 2026 10:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712165;
	bh=oi2o6MPDdHcpN1C0sjzdJ2bMMc+bDGdG3yiZMK+eB6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LfF6GFBfplgIYXrvmB7VQ49Q8vTPuyvetj4tRdbW/n5SIOJNkjMRN5irP5jXRwc/q
	 Azehc2IvNA3UExPpCxFLsjFuqH8yR2UgA3ffEHv7WMk2ba6szHKANAAC2cYUG9EJ5g
	 vpDAqDmRXi6SlC4arcZH8cqD0mwchHPx9i4lSe4NvWb1YTWcqaozLLdZ1hpi2Q2Fij
	 advPNNfS6ouCXIBneA+WMmL4iqXeQ+kd+EmrwRb0JqYALa5iPaBcRGTiESnoEq57vP
	 f+4Bs3nyD9n7IHdZ/NO8I2yUbVOKqmp7QXQVqCfiMVxxQ0HP3S8kyHfGA5kBOmcUmx
	 TKO5rI+Z8Ch9w==
Date: Thu, 31 Dec 2026 11:16:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/12] dt-bindings: iio: gyroscope: bosch,bmg160:
 document interrupt-names
Message-ID: <20261231-vegan-calm-pegasus-a5f87b@quoll>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-9-jerrysteve1101@gmail.com>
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
In-Reply-To: <20261230082334.1664618-9-jerrysteve1101@gmail.com>

On Wed, Dec 30, 2026 at 04:23:29PM +0800, Jun Yan wrote:
> The BMG160 routes its interrupt sources to either INT1 or INT2, and
> boards may wire either pin.  Without interrupt-names the driver cannot
> identify the wired pin when only INT2 is described.
> 
> Document interrupt-names with the INT1 and INT2 values so the wired pin
> can be selected.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  .../bindings/iio/gyroscope/bosch,bmg160.yaml          | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> index e298443de933..d044ba06f0ba 100644
> --- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> +++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> @@ -38,7 +38,16 @@ properties:
>      description:
>        Should be configured with type IRQ_TYPE_EDGE_RISING or
>        IRQ_TYPE_EDGE_FALLING.
> -      If two interrupts are provided, expected order is INT1 and INT2.
> +      Without interrupt-names, the first interrupt is assumed to be INT1
> +      and the second (if present) INT2.
> +
> +  interrupt-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:
> +        - INT1
> +        - INT2

Same comment as first patch.

Best regards,
Krzysztof

