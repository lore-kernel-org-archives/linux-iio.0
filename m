Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166897;
	b=CXSi2po0iy1ZKr7O42FmTXWASDOtci7VI30Rer78+nY1qYHP2eF/nP6dRotXrnpPMH5B
	 dGE9nA1E7iBVRQQ8bpN+69P45kRCT5jJXri964EmSSynXe0GBKjEwOWVa6cimicj802V2
	 OHrINGZbkqzBI7MpGQ6wsZGbV9g8T2lKR24GdiGadVI9VT0oWzHeeih8z04m+NAOWwVGP
	 NQbPTYBulSYns1KYKUc6Yx0GTlVjo5dTw4RvG5zjg+2ZZ0v0s5d9Yjix+ovTIrBVxVeJw
	 wrLy7tyDo0KtHxrJw4i2o9BCYinhbhYmS8rkHqK9y6Y8e8Vd0O5SwhQQeqyUWBaM7Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MMyHKBXz5rWM8wHOByShqOoIL/827ZOxBfkUh0eq1ow=;
	b=BKSaOjpe51EoCRCF7A/F3DuGjg8DHd3Ri/TMrrseo9arDHc9P4xPmMk07rGloqmjkBkc
	 o6S+cYt5xJwzC92W1EgooHDi9cFX101tqwNQZ6KlmQA58HyPTwxfhDVk1RrL6CF7ylcMB
	 f94NV/rF0EW7ZiPx/1LC2xfDzcabt4ZZpc9HZFIgq7mXrVPYZdR3LZmZnZF99xFuj/Ktr
	 CCgLu7hduH9hN8+lQLX03D86uI06LDIG7kPOF31LOqQLXuzCAudTlfeJIFwUS4BnyUaKB
	 1myUKty99BaAOqIQuA/lZrtx6Wn3iLUh6F6gEoSrIyXS7oUTzjSrf0+WTeZMcrdcBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElBrqVTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30553606A31A;
	Tue,  1 Dec 2026 23:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElBrqVTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3081F00893;
	Tue,  1 Dec 2026 23:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166897;
	bh=MMyHKBXz5rWM8wHOByShqOoIL/827ZOxBfkUh0eq1ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ElBrqVTRFapO26T1brqcQCL1YLtAR9CANkMrnUjk40d7ENdi53xZnjhUH9BvINU0+
	 GHm/BV2hiRiPzYB5m5+6KFU+ljqk0WvKe6nAmQ8fGBYmQ1RNyW8RuZZZvW2FvPWAcC
	 xs8979Q91DN7FU15d0AWU/VJt6sAIqrFOOFkKp6iXQZIE0z60ziN3rGFdxdGhg3QRM
	 k1ToBQi3mL3sGl1aC526jsI99j0lSjXu0FkvxtnfnBuN86W156MlxxcL0bqbT56Zga
	 QTetRxgXzaqZVd+ReQ7v2gQbag8kDjYYvToIsi3wjSTTGX8rpPpQrSL2Vf7GdK9+qM
	 AP+rRDWJmfbvg==
Date: Tue, 1 Dec 2026 17:14:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	devicetree@vger.kernel.org, Dixit Parmar <dixitparmar19@gmail.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
Message-ID: <179616689030.523721.13562427863727053095.robh@kernel.org>
References: <20261121-tle493d-v2-0-92d7e57cec89@gmail.com>
 <20261121-tle493d-v2-1-92d7e57cec89@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-tle493d-v2-1-92d7e57cec89@gmail.com>


On Sat, 21 Nov 2026 11:25:10 +0530, Viral Patel wrote:
> Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
> 12-bit resolution per axis and an integrated temperature sensor,
> accessed over I2C. It is a second-generation sibling of the
> TLV493D-A1B6 with a different register interface, so it gets its own
> compatible, but it has the same supply range and the same /INT output
> sharing the SCL pin, so it fits the existing binding.
> 
> The A0 to A3 variants of the part only differ in their default I2C
> address, so a single compatible covers all of them.
> 
> Signed-off-by: Viral Patel <viral8854@gmail.com>
> ---
>  .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml   | 14 ++++++++++++--
>  MAINTAINERS                                                |  6 ++++++
>  2 files changed, 18 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

