Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639219;
	b=K4LH5AgSKetO4SFzFKMEGBU6IptMyXu6x29ZO8g2kBzvYSuO04/Z+QMmrVPkQl9w5pqI
	 cNYwv3xhf8v6bsC8Cq0N0sFxEMC8Mtaip/LFO3HLQ4puE0VuXwdwCuqGN79JUIIRW4qTL
	 29XRFnaobqjvJ1VEwg46OkjCBIcXIYiSj+Z6pDmFEeybLZsdZ+oefnul8Glw98YCf6ac3
	 JgttUjLfVWvK1LYMSU/izd7IvWAHt4z0xaQdbeohXWut5jvl4EThbIj8tA8JmgGXsp7BZ
	 amA116fGMg27U5QVPdAqntsAHB5vJFUb/PLpTcu/MBAb+iIGA9F1PvgvmJJe90bBLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qWxIdRA31bts0aRGGyzJ4tOlsPe3pVgcJA7SVFP/cQE=;
	b=4iq6hIt6m6aWw421Knzr7fwP0u3cCfAT/a/Lh+orxCUS5/K6fIJ2R2RbtXacn+p7mwk/
	 ZPJEnkyEN2+sbUGw85YS4uSUBks+JY1xdxeVNgl5Wf9v3oqeiJPokjAGvP5mNxVAVs3Qh
	 RB174Y++Dl5VGfCL1DglXU4rbKbh7t7qVT+ts1MF5o0CYdrWN8mSlgK4nCxSYEog/Am0K
	 8EOUOF94Kmj4BFJCAEmCyfDs8XfGMq5xJKJLm/nt2/nTx8eHyBzvy8QGxfhDqV9rhPGuI
	 SLz3Zi0NjQk+RboFYXcUpxJYEaVM31dN40N7wO21Ke6BsXZSajPv3yj0Ka6PdB2nf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UogwUFzB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696BC606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 14:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UogwUFzB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3861F000D9;
	Wed, 30 Dec 2026 14:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639218;
	bh=qWxIdRA31bts0aRGGyzJ4tOlsPe3pVgcJA7SVFP/cQE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UogwUFzBadSYDQCzSdZz5piZ8Mczn9NsJzR9A/5ibjbYXYAex8ZoZoBoq59vMIfBt
	 dkLjgswkLCqYY3HmaOX9g9UAazAJaHHHE7TPfggdWWVlWWYY64IC4wWwMs5VN/m4sh
	 4NGMW9uxLG9grXnglsq4G5TyIvTG9BMhvMUkI0sWnfbjS634NcIKInIR3gTeeLj4iA
	 1KK5yLe3726TyJoUCWaTLg0xHEm62y1OZvYa996lsdPvYkbaeD9SqEVIxMLmNtKBrT
	 gPAGp4BxKZkkV/8hDBEgfZr/Ti8YGvzuAATUAa/X/BDG/vYggYWkEtSix+ft+s3Ni9
	 XTKYWI3UbmqAA==
Date: Wed, 30 Dec 2026 14:00:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 7/8] iio: gyro: adxrs290: check the HPF index in
 adxrs290_read_raw()
Message-ID: <20261230140013.0c2f9ad5@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-7-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-7-2b1df35ea10b@gmail.com>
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

On Mon, 14 Dec 2026 14:44:07 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> adxrs290_probe() caches the 4-bit HPF field of the FILTER register.
> adxrs290_read_raw() uses it as an index into
> adxrs290_hpf_3db_freq_hz_table[] without a check. The table has 11
> rows, so codes 11 to 15 read past its end. The data sheet defines only
> codes 0 to 10, and the driver selects no other code. So this needs a
> chip or bus that returns a value it should not.
> 
> Check the index against the table size and return -ERANGE.
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied.
Thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan and UBSan. Not tested on
> hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/gyro/adxrs290.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/iio/gyro/adxrs290.c b/drivers/iio/gyro/adxrs290.c
> index 4e6977ece304..e1bba27760b5 100644
> --- a/drivers/iio/gyro/adxrs290.c
> +++ b/drivers/iio/gyro/adxrs290.c
> @@ -333,6 +333,9 @@ static int adxrs290_read_raw(struct iio_dev *indio_dev,
>  		switch (chan->type) {
>  		case IIO_ANGL_VEL:
>  			t = st->hpf_3db_freq_idx;
> +			if (t >= ARRAY_SIZE(adxrs290_hpf_3db_freq_hz_table))
> +				return -ERANGE;
> +
>  			*val = adxrs290_hpf_3db_freq_hz_table[t][0];
>  			*val2 = adxrs290_hpf_3db_freq_hz_table[t][1];
>  			return IIO_VAL_INT_PLUS_MICRO;
> 

