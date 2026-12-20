Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783989;
	b=BOqkaD/61TKOUaR+A9QdIWUvJVKpeMcPOiACNTCskbq7iswTphmiaWQ/qPrdN26WvzDQ
	 WgyIaibuVnvfKocGbDkrIyfkpaTdAzZCLdCO7HWR9GTd/ayCN16MIUkKy28y9QYDro+BQ
	 Xvg1NZNR1rGXhJ1/faOjxsLwwRAyLco1nxQ/XLaUdqjZct5kg6GwAYMAbdsu/CuP1OVwD
	 qhK4V1/a9viEg0o1DC1zT/CCzUmZJm+NSKAxWrPkkKnYbVY+cO9WpKY74kqsB5tWjE5Zt
	 hcadooPCES/jqdB9DBnUfdgyI9XhOrm6KnAKC3w6oEzw/e1hnLaNrinMQh5tCryNviA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783989;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ss6yxa4d0Qy4MiScaMktxBmb7VyT5+zoRKE9x/6D698=;
	b=fQwWLP10YABBmsGRYpeCrvaV87RB0BJw4R8efp2oK7GH1jgtYeWFy9hnBnU6Z5c18whx
	 HBj+c/EgqBBKDskSY9PTxJ+M1eiQIehqL2sxQmeYMsJK77Kk2f/k7Pw5YB2Yr2caD4dHO
	 Yy53zP6biFcV13EeGv+hKhsHq6EFcxpiNLtpJ/gCwvbqymvtkogN24NOks3QwicxuNzRZ
	 Sm4XvFE33Q38GqjZL/PHPSjQ6AWQ6t3H5FCOfpyqjM87okMg59BqtUj7jSAiYHeeUI0Vr
	 jd4xvtNn+5Xa9jIQ0Tf1ICezWOKoULSmATnBUoj12SLZqCHQi05XVSb93+ywi9+HnWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h40eq/Np";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06225606A31A;
	Sun, 20 Dec 2026 16:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h40eq/Np
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCF61F000D9;
	Sun, 20 Dec 2026 16:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783988;
	bh=ss6yxa4d0Qy4MiScaMktxBmb7VyT5+zoRKE9x/6D698=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h40eq/NpCRkNvZ5tVeeLyD1urFUR9fWLecZkf2uBa/THsSqWIrTjAmH6wJ6+jbCv9
	 qBrErZl7iVfB20jReZPJ1Ii6BhYmUEvZgga/upPD2VFSgMaqJ0Ftc7ktJaKaX7nK2v
	 m9K4wNVbKkCIlNYR23eT2eM69hdKeLh42LEjZ/qtxD9xEUcck8nHo363pr5QeCYSun
	 CNOa2Knd6EZohmdHduMA6bc+u6C33/RV3dbCBuhM1PrF7bwuel3fpj8sTGVworqIUH
	 mpmZPKiIOeMW4Ilthdj7bRqZRfgPqSuDd7r2r0DqdIgog6LnBEtjlLozUp6bbh3R6g
	 RMCoxQmqT/IxA==
Date: Sun, 20 Dec 2026 16:26:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 10/21] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS
 range on AD4190-4 and AD4195-4
Message-ID: <20261220162617.168b4247@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-10-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-10-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:30 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The sinc5 filter of the AD4170-4 accepts FILTER_FS values 1, 2, 4, and
> multiples of 4 up to 256, but on the AD4190-4 and AD4195-4 the lowest
> allowed value is 4. The driver has a single table of sinc5 FILTER_FS
> values, taken from the AD4170-4, so on the AD4190-4 and AD4195-4 it
> builds the two highest sinc5 sample rates out of FILTER_FS 1 and 2,
> which those parts reject. Both rates are listed in
> sampling_frequency_available and either can be written to
> sampling_frequency.
> 
> When switching to sinc5, ad4170_set_filter_type() also clamps FILTER_FS
> to a hardcoded minimum of 1 (AD4170_SINC5_MIN_FS). This permits values
> below the minimum of 4 on the AD4190-4 and AD4195-4.
> 
> Give the AD4190-4 and AD4195-4 a sinc5 FILTER_FS table starting at 4.
> Use the device's table for sample rate selection and reporting, and use
> its first entry as the lower bound when switching to sinc5.
> 
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.

