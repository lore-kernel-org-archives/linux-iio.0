Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781223;
	b=xhC15k82W9Ijxw5+M4K+EhniKJojwh5105SbaGM15uGUOrWEL+2c9R8tzI1IjtKDRaVP
	 TqX+GdF3S1D2EN1Z8Ip+kHCXF7ZQ730K+RptjOhxw191zzD6ywwwSMqstvntf2hj1GfJR
	 kqbTRSW3ZX07SNgvoWdLdgyZNTizyd9v2M5s3OScmyeCd4e6RWxR0yhZhWa4JvkeNp8Cp
	 oUDXbN3xQd6qIgSf9wUiBRH45Ws48n4X4SdOBm3j+xChf6HAZB/pOZ1GEREKShZ/3RL5o
	 XAEW4XSkaErhR1BSSbVz0PBYQr86/ptua7l9MTc0a7enSVFVAfQa1VpHZDtMYvApX3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YBtbm1siLfPRT8L/nqKae9yGXpIctXlgRcoS0t5q4QA=;
	b=MZo5DMFa+q8Omi8yTtIWxWASJI2piAzrOZMkeTx7XRuGjfIBUzG89AvnlmltuVaWl0wW
	 j3H1zJ1Oc1XQlg4Sx+PG0eQ9UVJBH1V13jwgQ1/TxoYAlS+WtUlC4YGpfwQxfYra5x8Gd
	 GJXNZWJgNwNrffSskqdyx1WYk9kD7k+ehgvzOjCP1J6Co3F4oAtDFKjundhGvbnNQZRr2
	 4zFybQc/u5hBvaa6qAvp2QfxYNXYPtHUQBl9R/EFQ32lu+OA50EOBG+tLSjMGXRGivayL
	 xxdr+kpi4Iu1PojFgLeq2LlA2HnF91IJ7tUrkTHsGqUnhKCFD9SCIQdK2eoOsO1zhhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZZUKsb/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C7606A31A;
	Sun, 20 Dec 2026 15:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZUKsb/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFBB1F000D9;
	Sun, 20 Dec 2026 15:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781223;
	bh=YBtbm1siLfPRT8L/nqKae9yGXpIctXlgRcoS0t5q4QA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZZUKsb/Ei7pr5tC1m2wb5+teZf2qRWDMpya1o3yvTE1FBhxoLyXeS/SvOCHOwTtf0
	 PI1cIT3P8hK8Yri3gFWdQMVCl2970HW9YsKP4WQLUVYEK9FmnA3X3t0BsIfuXJGX5y
	 xr/UM7SC/PcFAyNECfjrZodmQILHxOOF3+pQGXBCaBQ0YSAwKysq7vpGOSZaWuby0x
	 sq3Algxvgjj/+NDKS29dB20vHxhbE4cV3kUEnhxm3Fapj/OuVRxGff2Zk4zz2GpnmH
	 oOUkExMSSgct3bfSnh+bhmG/+AM8L72gkoCf/TM12x77HnJtkiXoB7Nwr5nk/xEKSs
	 NfJqDi3PyBylw==
Date: Sun, 20 Dec 2026 15:40:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 03/21] dt-bindings: iio: adc: ad4170-4: Allow running
 from the internal oscillator only
Message-ID: <20261220154012.287c61b6@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-3-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-3-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:23 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The binding requires exactly one of clocks and #clock-cells, so a node
> that neither takes an external clock nor provides the internal clock
> output is rejected, although the driver supports running from the
> internal oscillator without exposing it.
> 
> Keep the two properties mutually exclusive, since the external clock
> input and the internal clock output share the same pin, but allow both
> to be absent.
> 
> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied to the testing branch of iio.git.

Note will be rebased on rc1 once available.

Jonathan
