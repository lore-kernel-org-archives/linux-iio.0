Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781896;
	b=nroRDNbu+gJK7Wtck4ft1qBAaiKa3uTTRh5qQvMuJTYk75MV6bS9GRhUUuAGy+P91FBd
	 wgaOIIomc+WcF5FIrDas/b/tV15c5HjLrPYb4Y/9FaGJGK51/TV89jPyW5bz8XwN0S3le
	 QE7TBATmf+OEPP8auElXa2kygR52nAGMh4SO1kuhvCSb6tUgh40n0anNsLuHS9LuMTcAD
	 Zr4OGgILCMnds0bFdjwbkfo4h+QbUjkrXGxg+B9SL2NxwaWYBWBVechBNIX19uAvzXZeJ
	 QQbGPH+/UgT+JdQrow/rI+3d+xLI7hcCHU4TS4KE7wa8yHpoU7fQn92Z7pPes1y//KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781896;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g8YV6lY/x807A4ogEks2d0O7RTJAAyzfcAz2VYpqC0s=;
	b=XZnLGTcs+1uZ6Kltqs9Yjb8Mb9lOhHovft30Jll8IWQqg+4x7VWBzvCjKQu01XuriIQ3
	 1s3EWUJPof0bWsct2iE7jmm1I0tXmQDqkXDQhyarPyRIUxaFf1h7dL60ZrMFmqZNxiy9Q
	 DyF4XZPEj2rH1CDU8aTf2ognsXwyY8he4ucLIGUkj0ujBn7km16dQoqJPOIXFAx3XjGBL
	 gHOTN0eRTaKE0CD9HV9FI+66k1bGFuctcVpL1Mj6SlVJYK/erTaSMCXd3P0/aJVy/prMy
	 tQmtjIBwc3abhIPtj6WXHK/SxPhgDtLMqjxqs8w3pWbGF8aU7jR6k1ABICxZ+Z8BFGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DP/yEmpG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DEE606A31A;
	Sun, 20 Dec 2026 15:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP/yEmpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6531F000DA;
	Sun, 20 Dec 2026 15:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781895;
	bh=g8YV6lY/x807A4ogEks2d0O7RTJAAyzfcAz2VYpqC0s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DP/yEmpGtDktMYONOuky5AeV8NHljnLIqfeEei9eFy1FLQI+qTEtD/DsVfDkzj/BK
	 4kYIc6AIoA9G+od1Nfsv0D2cRrvNPpwEllzh4DcQmTGbEa1D7HhwJ+EHtC7iPVTTjw
	 PYl1GKwRo084/atOcfEsyk5Lz4tnIGsNxLB8ZnIaT02aueHPMGhddv9+9dI05i44ES
	 RXB3mgpdYHtcGdx8Ouy+TpTddqR/sHGdVfPc51yiy1Pr6m75i2QnPuKxVxk8sigW5h
	 gg56CIke5IO6rGmr2SP5e2aOGVu346e1nmjZg7f+GjB0/FcpPY2SNN2AdG/qy3yhtE
	 8Zl997qSEfImg==
Date: Sun, 20 Dec 2026 15:51:26 +0000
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
Subject: Re: [PATCH v3 11/21] iio: adc: ad4170-4: Fix overflow in sample
 rate fractional part
Message-ID: <20261220155126.2e41e2aa@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-11-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-11-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:31 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> ad4170_fill_sps_tbl() uses mult_frac() to convert the division
> remainder to millionths of a sample per second. MICRO is 1000000UL,
> so the multiplication takes place in unsigned long. On 32-bit kernels
> the product wraps when the remainder exceeds 4294. With a 16 MHz clock
> and FILTER_FS set to 65532, the driver reports 7.001085 Hz instead of
> 7.629860 Hz.
> 
> Widen the remainder to u64 before multiplying by MICRO and use
> div_u64() to divide by the 32-bit filter divisor.
> 
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
applied.
