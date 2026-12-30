Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654812;
	b=Bki4A8EcsYD59JNF6Woopkct+OEwJ9V4/NFOuvOMxmaaprygWLWr1Fw9LtrIqc2v3eyN
	 fl4aC2VojTTiWwOGwrKMfAC5jNK1pE7l5k9Udats/2kF13ixEHx5aOgtiElcC3OQl8Iwi
	 MTG3xymqr1xTnK1LOFiMzHhLIPVn8hLF2V/831VEVR0owPn5jqPBDchxWlD90OuRhecrP
	 IWcLpf+lR4H2ZaIUpar7j1Sq+EuaItDdmCn5Hlv5/iB8c+bzxDdtrSJq+/WSrlNvdJEc2
	 D3a1Jz8qPfAyohdzs2CvE4nyzZHknw1uKWpKoiW0bpalqAwYS8MtezoaWAudgz+/nCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tM7v3NOaF/99JkKUK6ZLLswLSvWZYTzOinHnFeqyIME=;
	b=fw8YHGRb4TDI3pd3l4rIzJULAv72cng8vWNXe+SacpgdFZO+M5eL1/UfFppe3JDMKjsc
	 C2CSssymIRhTGR4dLmxLthuJ/TJNirBS/W/PI9eiiQLFHMbac66UqR2F3QvN0sP3LZ9eP
	 7hqfxpa5DXKttNPkKSwsVEN4RFxufHxSvFXxr1Grk//EjKBiGPQmkkFDmBB3PP5nsuNeQ
	 5OwumVmVqZH4Xn4ifpPQhp/skjefH7RopHlgf4hIszwo0VYnAotl+rU3JpDGvSPzFO6Eb
	 UxR97RQkA39ita1mbRq2dWfywX/KLxI8UB5A/dpII2yb0X9ThRzXF2KTSXBKgYvyi4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSOdt0IY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5304A606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 18:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSOdt0IY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47A11F000C2;
	Wed, 30 Dec 2026 18:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654811;
	bh=tM7v3NOaF/99JkKUK6ZLLswLSvWZYTzOinHnFeqyIME=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LSOdt0IY+JPvWuZ/Q+lAdE3j0d/7+suTg6oWSXH6+YS79lRj7qiC4RQB91+wLjWVr
	 IoyADM3RgZEmwKG1tg2IGoi/AQJV6zTMEXGwqK+Q+VWqGiK7ozb09X3K6SgW65oCQ1
	 hybeaXkml0fNhS94Tx6PnY41uE3UgWJ4mc0eNS12fUcln96ySJrZo/aLyhR3EgzAmV
	 ibJr1Ap6S67mGwJMUHQUNfFFA402caEMtVGXaWg8dEgaLpocI6zVZ1DzXo9Nd2wpDs
	 bSlbvC5P2lsRYCn7y6RhwIKejY+jxjrWJqIrEkZb61oF/60b496jGOfh3oSWEG0PjT
	 L+DNrzkg6rEvg==
Date: Wed, 30 Dec 2026 18:20:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Cc: radu.sabau@analog.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v3 4/6] iio: imu: adis: Drop the FIFO handling from the
 data ready trigger
Message-ID: <20261230182003.0283c5c6@jic23-hlaptop>
In-Reply-To: <20261216-adis-fifo-v3-4-10f8af60e9f0@analog.com>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
	<20261216-adis-fifo-v3-4-10f8af60e9f0@analog.com>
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

On Wed, 16 Dec 2026 13:08:03 +0200
Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org> wrote:

> From: Radu Sabau <radu.sabau@analog.com>
> 
> No device with a FIFO uses the data ready trigger any more, they all use
> devm_adis_setup_kfifo_buffer(). Remove the threaded oneshot interrupt
> request meant for them from devm_adis_probe_trigger(), which now only
> serves the data ready devices.
> 
> Signed-off-by: Radu Sabau <radu.sabau@analog.com>
Applied patches 1-4 as I think they are good to go and that reduces what
we'll need to look at in v4.

Thanks,

Jonathan
