Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640326;
	b=kkhs1srWjOL71jsxTfnW2M2EKbhGJq5BsyGXi9HebBQhWIGd65hmnlljZOluhwubK9vb
	 3jJea5Q6x3DkapHyR071KEhRr2Dwm9p1pGL/XTLvZAs7d7vHbEHtGOnwDYqov54J6Eo5m
	 2JxHlxE7nHaYc9KenPU8yYGNhd1g2T+PSoCoTJpmgxYp14FdOrxWmNplrktDS3IQdYoOS
	 IcCVOlazHGALVjECkxnZOU/oua2YBleZNU6dgusNEWzCwNtOsc7KWIZQsDMIWecL1+XQ0
	 96qhcBhHH4nZyM4iQLS4w1TV7tPv2VLrSbR6kWjEW3imbnNEGyhiiF/1gL43r9SWfbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640326;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ILjKVa3Pl6xUoBHkaBCu4bvhFeE+zVN4n/O8iTqIY5k=;
	b=s8Q9zTx026f7s5ftvi6E7OVRZHdFF5/f2+izyaQEWqiLdj+t2ERelcZSEipR0QzRkUvW
	 Mqnv8XMExAe3dHKnrMICOcYTtY85jgDFW8X0HUOm26XTfZH+rO+kwn2sxYud0AaLibtUr
	 IqQuxusNhz039oou3aqiFD+PLltEA+RlNux0C872KCB2v8Ad0ET0ntTc/FRnYSAMB4URF
	 IBhvGL8kNJItLZTmN335hWibTJLueDUHDTZ5VdYAvuIRc1SzMtKUX+vyao5m3Fxpwk3QT
	 6pqKG7XuHvZWpGyUG4lNoz/s2BIdGRgYc1zqEndTu3SmLYgHt/MyUwx8FMJh/OOUqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKR9vWAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC2A606A68A
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 14:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKR9vWAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B87C1F000D9;
	Wed, 30 Dec 2026 14:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640326;
	bh=ILjKVa3Pl6xUoBHkaBCu4bvhFeE+zVN4n/O8iTqIY5k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EKR9vWAoB6l2DwOPcxVBoVYEBTeC/64xhSnvjMwbugSfTrYn+9QNGSVYamSDCXHNf
	 8zo6MEF7rQh2OAvTg9WkIvzhk3FgsJaL9kNmNU6NixZF55rFwJCmNQLcbLAGf2wbo9
	 K/sHpj9kPlptTv1L/AL/M58tDg7jfrHyqrxrydXCk1J9Afc/+YZoodr2vneYv5YcgQ
	 7p7mVJzyAr1ZY7Fweel9ZlN/Rh2eP1KfVcqYsJmKyPV4XMn5n0giRQF3n+Xv0FxkTL
	 FI0dP51aaniU5C+zUhJ5d1+VbBQyP5Z5FX0CZKYRgm0iuCnOV1h6Qt3idPFWBQ4YA7
	 dNTXfnLoxzgHA==
Date: Wed, 30 Dec 2026 14:18:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Kurt Borja" <kuurtb@gmail.com>
Cc: "David Lechner (TI)" <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>,
 <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>, "Joshua Crofts" <crofts@kernel.org>
Subject: Re: [PATCH v2] iio: adc: ti-ads1018: enable vdd supply
Message-ID: <20261230141838.4ab0f16d@jic23-hlaptop>
In-Reply-To: <DNKW0JDH9E10.9SY5EV3ZXAHK@gmail.com>
References: <20261214-ti-ads1018-vdd-supply-v2-1-214c636f3c92@baylibre.com>
	<DNKW0JDH9E10.9SY5EV3ZXAHK@gmail.com>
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

On Mon, 14 Dec 2026 21:41:50 -0300
"Kurt Borja" <kuurtb@gmail.com> wrote:

> On Mon Dec 14, 2026 at 1:37 PM -03, David Lechner (TI) wrote:
> > Get and enable the vdd supply in probe, and wait for the power-up reset.
> >
> > The devicetree binding requires vdd-supply, but the driver never enabled
> > it, so the chip only worked if the regulator happened to be on already.
> > The datasheet says to wait about 50 us after VDD is stable before
> > communicating with the chip.
> >
> > Reviewed-by: Joshua Crofts <crofts@kernel.org>
> > Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>  
> 
> Reviewed-by: Kurt Borja <kuurtb@gmail.com>
Applied,

Thanks,

Jonathan
