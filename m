Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953092;
	b=mu1lpnRgMJOdJ7/jfSIDB6nyRXvjEjtqi+YuulOZgKbRxz7Hrn9DIGascPqrpq+q6lDm
	 6BW+qdh5yCWc78JnHzdkPd0ZkBlpKoegETlFzhwCyIzJIYI62KK8GfVCdHrMWsuMQWIRI
	 Hoy4HDeHaGVdRbF8rYUVualg8mW49MXTAJReIBMUA4MBCaUsr4R59oEKTwzdpIMgwhD3n
	 QSPey4zQsmwIvmqzcckiAjbJWu7hQy4DtJoiyexT1VRsuQ8c7y5bLY26m/CA9hV+bJ99H
	 jV9isL5mVETWTk15rxduf+U7XTSwOhgjCgHPwymhnSEuKkQCZcBmnEJkUD4Kl8ifTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mLerRv+ys7DdXJNgi90NKGd3AaLxGRKqaa5aMHicW8s=;
	b=Du57FD36jtLM0StRPM6xGVrRti1WtEcL/dwU9lfg+ZZTV9VPTOiRUkQzPYQMUzAfl0qw
	 yy3fihHZn/MYo/KbvNhT/W+4BbDfDBtG9S4vouWb16wx3zLfPI8UqVIoyBUcI/b7/eBfC
	 XIGRf73kLQ2x4T2Miht0YN5qe4aTLNWrZwEPepR1IBLd4Td1dHMtYgieciOI0Fq9cWdce
	 VI0JuAo21YS5Av5bsfRjLoLz6J6Ipx/bFPouqXJXeGxr/mRpYD0XT33PD32UJuBsmAGhh
	 GaHIprNMA9dkQZRABXqnTyb8fY1WAQX7dJTouR6fZvaLTxaOZDLqd1OWzv7w2q8az9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFVOP69Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC4D606A333;
	Tue, 22 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFVOP69Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AF51F000D9;
	Tue, 22 Dec 2026 15:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953091;
	bh=mLerRv+ys7DdXJNgi90NKGd3AaLxGRKqaa5aMHicW8s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cFVOP69ZrJmBs0NXGGY5nbXxieKfAeivmC2c1fU3AQVyZT+wTIv/letdMj4cdlmws
	 fGWqC+Y0kMJZnLeo8RFbeE6IyoXmRrMI468Thr9T7BhN5JFjjSkqzrVKunNTrtx8Jy
	 +pYXB5Ezh5vL9TkqT4PmVdLCQBghRYtBWlo6peLYrXAwJAi3eHw38p6jD6v6tVXgaB
	 RNxFLlRUvBCd+H/lRONai6e6SSiJldHK/8qZyp4+j/L37r7eB07bih2TStCKBL4bEp
	 JXoVLm68OnVRkpFNGL8n9So6ltO9VRuxUeW6Oo7xXmua3Uhv02UwESe02etR6FVTh8
	 M0LvN763TbAtA==
Date: Tue, 22 Dec 2026 15:24:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: magnetometer: Add Bosch BMM350
Message-ID: <20261222152442.640f8b41@jic23-hlaptop>
In-Reply-To: <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
	<70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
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

On Tue, 22 Dec 2026 21:04:45 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> Add a devicetree binding for the Bosch BMM350, a three-axis magnetometer
> with an I2C interface. The chip needs a VDD and a VDDIO supply, and has one
> interrupt pin that signals data ready.
> 
> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bmm350-ds001.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>

Whilst a separate driver might make sense due to lots of functional differences
the binding looks very similar to the bmm150.  Bindings and drivers are
in a many to many relationship, so it is fine to combine this with the
bmm150 binding and still have a separate driver. 

I think that probably makes sense here.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index db097828036f9..ff1ab117b02ef 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4953,6 +4953,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
>  F:	drivers/iio/imu/bmi323/
>  
> +BOSCH SENSORTEC BMM350 MAGNETOMETER DRIVER
> +M:	Jakkapong Saksrisuwan <me@jakkapong.dev>
> +L:	linux-iio@vger.kernel.org

Don't include the list.  We dropped that last week from across the tree
as it adds no significant value.  The top level IIO binding covers this
anyway so tooling and observant humans should pick the list up from that.

If just adding it to the bmm150 binding as suggested, no need to
have a separate maintainers entry until patch 2.  Sometimes binding additions
are complex enough to justify listing them in two driver MAINTAINERS blocks
but that's not the case here.

Thanks

Jonathan

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
> +F:	drivers/iio/magnetometer/bmm350.c
> +
>  BPF JIT for ARC
>  M:	Shahab Vahedi <list+bpf@vahedi.org>
>  L:	bpf@vger.kernel.org

