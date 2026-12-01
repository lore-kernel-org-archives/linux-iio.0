Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102856;
	b=K5ZRhz+1OGnyR63gJJm+HmFbR7L0bxaLEr0kR9PUBvmkPHnA8cLbaikak+jeqOd9MBj2
	 KF5vkVr7HukGYbo4LxuG7urDsiHZ5yYHkYUFOzU061vYppB18czNyqDVxkwI3c0MeKEd6
	 37ZAKRSiZefXUUukC1KzdC2VS71eJ2GPNXe3jeXJpdHS5plMSriqwnE95WPufMq5hk4vy
	 /81sOU6OGlVcAQGAlpEGW9JxjK4gyz68cr6e+CONYftLMbP61IbzK8ZvcpdvH+sJ60mqt
	 jGmUq/xHkbCGC2ssQa2l2jIwPVffXHJjUruQkmwhltB3kkrt1tPTZFym3/WPnrjWkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102856;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V7P1JU5pqRwt5ocQsxuiyCvtCuBxeygC03T1tOAFJpI=;
	b=C9UA4ZS9ff4MSj5axx6RVIxC0O3WjesWxqzIqmp41wcoOO5zKYIBPARTtq7CaMcUPqOV
	 UGTa4HHGzJ8wsxJelmCdJamjJqbP2ydo2XPCz/H9K07yddcW+Ax++D07FOi8qFIL/1PLY
	 NlHq97bxu/y3MgxT/TBpfW8qJIofX5zsNieCYKtq1BfanWoqIwt17ev8swbhJ7XflQ3Qg
	 a2bNim5eWl9edf9QyU21h2AEwj3B4vyi4C1NSumJDMhZsrSbaKdXDvKf/GnUp/QjByERl
	 /p0cfqJxfxPxby79lS22fBQG7uxPtm3wT3xLHqmL4S32xhpcox2HTls4DjgBdkzx9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b70Lbrwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D86606A31A;
	Tue,  1 Dec 2026 05:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b70Lbrwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10611F00898;
	Tue,  1 Dec 2026 05:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102855;
	bh=V7P1JU5pqRwt5ocQsxuiyCvtCuBxeygC03T1tOAFJpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b70LbrwxbVLCvABksHaDajLwRVtahcOJzyrV3ny72ipLN+aRuGrgE8ayBqY2ZZ5AF
	 SYpYcBGIiWle/ZunkkTKHeXDdZJ9chTHfEvS6QZ/42taDsvm3YGN0ucZfuQ3wEb3uo
	 7EZzP9EgFKE9hhm9k6N4/uwyUZkCox/ITLM7CMD8dI5Fxxl4h8DXmSCFlDzhcSJVtm
	 5w9y5YLznuZjH8ZDELKS7iIolO+8gjkDK69B6WB3nJORWI20J6qSHwVAOqf9jrwRGQ
	 m9c58ik1fPklHFX2AK57w7yZ21FjyGqdciuaJ6EVysf6rQdmxfNWAfkrWrVYtXvWqY
	 VgQuwfY1puoZw==
Date: Tue, 1 Dec 2026 06:27:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.li@nxp.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/4] dt-bindings: iio: magnetometer: Add MEMSIC
 MMC5603 and MMC5633
Message-ID: <20261201-hummingbird-of-pragmatic-exercise-7c6fb0@quoll>
References: <20261124094632.8879-1-gerard@teslabs.com>
 <20261124094632.8879-2-gerard@teslabs.com>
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
In-Reply-To: <20261124094632.8879-2-gerard@teslabs.com>

On Tue, Nov 24, 2026 at 10:46:29AM +0100, Gerard Marull-Paretas wrote:
> The MMC5603NJ and MMC5633NJL are listed in trivial-devices.yaml, which
> allows no properties besides the register address and interrupts.
> Boards need to describe how the sensor is oriented, and the supply it
> runs from, which is often switched on wearables.
> 
> Give them a binding of their own, covering both the I2C and I3C
> connections of the MMC5633NJL.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
>  .../devicetree/bindings/trivial-devices.yaml  |  4 --
>  2 files changed, 61 insertions(+), 4 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

