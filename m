Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939399;
	b=gx9BnY7jYvCNEQ91qdyvfP1/EIpP+IZfPp2W2oxWSItqiq4nLGnbbqpyqdVUKKSyvc2x
	 a/aspffPXA7+NO+x9TotKdZAr0q40IWRIZ2C04iyN3u3S/hk1hq2n8YVpi2tdcb/6QzNQ
	 bz5iPBs4XjSPbc53MV5MyWiRb/JkK2RlJly6yQjtrEItUSPOI/7Vd7pJqAWxlgwFF6cyn
	 Vr2cl5AYAbppMRZLb0bd18FEWXS6Mqs6qV7j7moPZMlf4c1QuLBClIPuCmfVcLVVsfJWD
	 Z8KPDeHC/syU358/pi3SA3vzlc8P5vK9FMP0A72G7Fw5Xih8c9O9OujhlaNZnkTtOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vo28uPa4fJrzcUSi0ZJQlSp3ar/XdTp5J5nVM/J7zWw=;
	b=IAkpiDFXjmrMosD7bNLreLzdoPmHeZJyhQ+G9mwWP/Y+V4RubQgUUft4AolKThPvRV1M
	 SM7wirRwxHnJirx+54m5lQlEX+m/jQQpE2Or3Av10CQ/n4DZ6U2zEnGeadVbETNJfW15/
	 CcrfCOHTtxS1mrB/Y1G5be/blQtWHkhuLG4UfEb/QTq54gIBvNRnYU301KN2kKzfAGiMc
	 TUFTMmUTxc2cUhKkBeeWGewZL86DPlq1ze+RBaheDETYZKEnjQDHLsp04iQGHr2Z+B7Jf
	 p538ZZ6IGgoBagomFmTOJwpJQ4o7D9N1nIBZuQwPLK9YA96NdvZQbkOg6RV8ObfY8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeNFztTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF75C606A6BB;
	Tue, 22 Dec 2026 11:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeNFztTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89701F000DD;
	Tue, 22 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939399;
	bh=Vo28uPa4fJrzcUSi0ZJQlSp3ar/XdTp5J5nVM/J7zWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TeNFztTH9BckuYy12vygxa6qlEuK3ZP/Xgq8Ax1UtfBpjBIFiXoG/sEp9PENNjU6/
	 XleyT909Mk6IBfCD03nFodrsGzBOvlzz4RL237xqmobK1BxdyZRyKVQgEe+kMe4yNz
	 COHPtRICMn5dDFS4tIM793KzUWr2eK3cGGegEL9Q+ubwI7RMaQVlsBDI0SEreVAooI
	 3DnwDfgr+XoQ2Lfmf6G1wXKFTrsw5JR1sh/MnGShcCZd2EBmbULaXLThIDtjODuWsO
	 O8u+cN7lVP2d6VMa9GHX++4qyxE7wrBFr+/TlCOAB4IMYTUVTTAjWKWUviLTISMNvB
	 zzRZL1jwby8/A==
Date: Tue, 22 Dec 2026 12:36:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Philip <dieselnutjob@tuxtab.com>, Andy Shevchenko <andy@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
	David Lechner <dlechner@baylibre.com>, Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
Message-ID: <20261222-cautious-jaguarundi-from-tartarus-b2b50f@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-6-dieselnutjob@tuxtab.com>
 <20261221192808.0eafbe56@jic23-hlaptop>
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
In-Reply-To: <20261221192808.0eafbe56@jic23-hlaptop>

On Mon, Dec 21, 2026 at 07:28:08PM +0000, Jonathan Cameron wrote:
> On Sun, 20 Dec 2026 22:37:18 +0000
> Philip <dieselnutjob@tuxtab.com> wrote:
> 
> > The MXC4005 and MXC6655 are listed as trivial devices, which rules out
> > the mount-matrix property that the mxc4005 driver already reads and that
> > boards need to describe how the sensor is mounted. Move them to a
> > binding of their own that allows it, together with the optional
> > data-ready interrupt and the supply.
> > 
> > Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
> > set externally by the pull-ups. The supply is optional so that existing
> > device trees without it stay valid.
> > 
> > Written with the help of an AI assistant (Claude); reviewed and tested
> > on the hardware by the submitter.
> This AI tool use section now belongs under the --- 
> > 
> > Signed-off-by: Philip <dieselnutjob@tuxtab.com>
> 
> Sign off needs be a recognisable name. Whilst it doesn't have to be a ful
> legal name, there are a lot of Philip's in the world. 

It has to be a known identity, so if not full legal name, then known
identity requirements are applicable (e.g. signed key, vouched identity
etc).

Best regards,
Krzysztof

