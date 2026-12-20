Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781277;
	b=jlMQxlv8+bSxZEX6uJuYsRqFOimIeqo9ZYUY2qQ7Y5LO4A8+zi/HDmDGXWLFCVqqc3Kl
	 5FToACg6Plf/FVCCW90g+zTzbWIwQt3oDDRL22IHiyf1hmFgJsU2rEIaTMuQDNCbDq78j
	 uIqPrlLhwBcjocBzpBNUPCenMPYghB/v0SGrUPTRomB/yfBdQEMXpn8o04Rod7zak5BGU
	 VHvxjpSoR8ep6cEmSYYUSaonAvH99/d8inFkENXhqiogjbDD2+Cp5lpRbDpv3tijBOmPQ
	 pMF/VRP22Dm6AYvDOfA5auWuHMt56ytDDDouwf7UsBsES6hcs3XBNcOCvDF0l7jSEtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=21+nG/a5plWZmmE2XwkDX+ouIgYlqNA0kUyqut/bN2k=;
	b=HZs5FOy3zrxlPujzafMcgBVqqO4hHmwQRxnQElrOeCMOY8zelvRRMY7YMMbBpLJ690Z/
	 1lH4oWIj8PzN6lG1KZ0HJexW240YeQAxAQuDntG/pTYHNMHsYj564bxOzFCrGpY5jCjTf
	 cJLFQKOGEmH38Z51NmBqwl/COSC8hwJuDqRcp43TBC/rd4N17rC5TmT0NwquwIyLEBorX
	 Gq7yHltzbDuophcgBsugTZszDmy7wmtdYJpYO3iVFOmoJ2PSQkDHJrRmRHb1Z7EQ/WP4t
	 YBBNEu/11TvPZcGNVNArMe700J8qSDad/jWxSAPXh3cbXgBWv50Sch13Dkcpo4Y1/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDZdvRN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BB4606A333;
	Sun, 20 Dec 2026 15:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDZdvRN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734E11F000D9;
	Sun, 20 Dec 2026 15:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781277;
	bh=21+nG/a5plWZmmE2XwkDX+ouIgYlqNA0kUyqut/bN2k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UDZdvRN+rGk1/pQEPZtH49DeGIKqR1IUGjRU7NjXJjNYWI0qO6vgzqrbLjdahAfE9
	 Dxi0wNO/fmcVuaa8AzAK7fMAJPiKW4LpBruT6G4Pm37CKt+Tge8x54WtdVI4VMc0zW
	 /yvCfd1AozxLWDCpufJZYZ16L1ukeltszfHO5EPFnV5dyQz27r7UMHOU2mUZsUVTse
	 QW/rMinpX5LG7g3Wx6uNOCgqhSJTybUTVvSJZ7HgOhEDkhyXCIZUqNzi/H1QU+Qvyh
	 qmHhNeWjp+NpI7YPUVTyrFjs/WHY0Hdavm8GCe6sXEpSLHI/IWITAd24sRpeiri6Mu
	 15pi+6Zt1nBXQ==
Date: Sun, 20 Dec 2026 15:41:07 +0000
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
Subject: Re: [PATCH v3 04/21] dt-bindings: iio: adc: ad4170-4: Fix the
 voltage bias description
Message-ID: <20261220154107.2190aed5@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-4-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-4-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:24 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The bias voltage generator biases the selected inputs to the midpoint
> of the analog supplies, (AVDD + AVSS) / 2, as stated in the datasheets.
> The adi,vbias-pins description gives (AVDD - AVSS) / 2, which is only
> the same voltage when AVSS is at ground and differs with split supplies.
> 
> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
