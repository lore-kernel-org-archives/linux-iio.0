Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704759;
	b=HcrMNdNazpUkLabap3UFEuDjuXdoW/XkGEGXPxJU4GjHPeyqPOOtfx9U4Fuu3jvwLZM1
	 ZxvLNhZ9HE1tUtsHgTCjCHiW9EahgJ4wxbBQXjaJUuHR/vjVvTnOgDRtU0DeAuC0GZ1h3
	 gtCIif9iRqw75pJgSTN4F1oCCmvoWy9to5fSc7VRb/pBx47iO9fFJjiEaJi+KovQQ2tPF
	 T5qxlh7JKgJAoo3hzdMzfIotqvXeeY5Fqy5SE+HZyDXBjhZ1rmZEVA+uGw+gGqhr4eV4h
	 U7X5Se62ScboUALOtkRSh4ORY1PM1AB4qNrC0mficUShto3J2LtVKNFGXohI6sL7psQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Aj9UBMTWlJ2eUIFBQhD/+xE2mzf7GFPLaDfAl1Bw/Jc=;
	b=JiZhh1zXsdkwvPCLEBgfiLemYU8Nwm+KSJVXaYEAnSfC793bbRSmN8Gj5yUOk2oNs4Cf
	 r2LSLVdji++LzARi4npdGnSOS+n55vx/hn2rxIT3ZwzSKmlHaorPub62GhLCnt8gaK5lA
	 guRULO4rereV1UAYq1bD2VCNGFOLZrKkGWr0ZnrtdqudB9sriqMJo3YG14XU2yAjWgiwU
	 aRbWwA84Ys/HnLLwjjnjMDHfnOY7eDLS0AInjKQdn/QWCbRqgxSs7/z5gTQK3FMpFVk8M
	 M1Y9J331C8Zn61T2uQISGPeLZ7anDD46JyNLenEvZzwEBoG+lxRQgNcTHjugH5EVCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLXuwYj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551DD606A31F;
	Thu, 31 Dec 2026 08:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLXuwYj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2381F000DB;
	Thu, 31 Dec 2026 08:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704758;
	bh=Aj9UBMTWlJ2eUIFBQhD/+xE2mzf7GFPLaDfAl1Bw/Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KLXuwYj2VCd+cIhhoTd3nz2aZZe5PVFEU5OiXvjIpqGccclryuUQdSQKAZ7yzfmUf
	 m3Uilkn/V0SHczOK2nnvKNfjYjkN2/ULxCachl8P9wfNm+bD8/dp0KilqqHQoznmvi
	 3S1ElkY2lhJrzZMlqO2058ih5RIDfNmeGuSvBug8Lqw9Oaqc4lswxdQ0Zngl1ku1Dp
	 CtZ58cPsMzvCczHgcZVeWr6ccrOgcYJXOyXQ2H/fJcsOjouh6Y28XYMT21pqa8xFbb
	 c0sUVzLHsM9JbC19gnJ55WdqB4yuhS/8S6JEMdXfszhb70QzzpeERZgI1ALzn+MQST
	 xzxZKdgG1eHOw==
Date: Thu, 31 Dec 2026 09:12:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: magnetometer: bosch,bmc150: Add
 BMM350
Message-ID: <20261231-significant-quizzical-hyrax-caabcc@quoll>
References: <20261230095035.33492-1-me@jakkapong.dev>
 <20261230095035.33492-2-me@jakkapong.dev>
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
In-Reply-To: <20261230095035.33492-2-me@jakkapong.dev>

On Wed, Dec 30, 2026 at 04:50:34PM +0700, Jakkapong Saksrisuwan wrote:
>          };
> +
> +        magnetometer@14 {
> +            compatible = "bosch,bmm350";
> +            reg = <0x14>;
> +            interrupt-parent = <&gpio1>;
> +            interrupts = <0 1>;
> +        };

This is the same example as previous one, drop and keep only i3c.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

