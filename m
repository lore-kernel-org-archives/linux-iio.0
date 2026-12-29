Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568451;
	b=v6nPxp1tdQCcDTI08GOne7MxWnpcrgraIppgRRedcS2EWSTnbxnwcvg7QIn/km77rOw5
	 VwT8teiCyNlTIX9h+fN7SjTpiTw/yvbqxxvGMLFeHTGpHOnxn67kHvf7S4ITD0+cehnm3
	 cl92Qkwx3788ZZUnSePMIhAldFbSwMja1YAQW/KNFD7j684+uaXldYMtDbHd5krPiD794
	 xe0hSUpCrpvHRAumgKQPODuyJ3imfl+iyM23SVNXvltoWgpuqS8KqhX9qKrBPgLgIuQsI
	 Jbropm/69yBCaycSmoOtUtBqjx9G5s7D7x4L2jrxfNZpMz7bovKtWQw5Ny2KVB+8Vcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568451;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZKF3ZX8ePIk3wtG9AkdILfwFTIxRDsNLhJh/KstZ3Q=;
	b=FBs5tihajknfTLYfihQjeKypy8lGOPgzxoWjIGtm5JDf9KdCG8nhxohW82wuoZbCr9xf
	 Kb3bPdMXbXibZ4Uz8pHKITKtTLkgjCtyXDstnYYY9BaZI6ouwH7MxFnOGn+G8+q8RGbSw
	 iOGggle8wj7tZTi9DDVYNT162rT2AZxixVetoL78TpZGe+xPnMlgIbL7nChDtJLDO5iXS
	 99cIC9ghAh1Z5Mwwi5/jvmM0V1PQXrA7GzkiST+gVE9EgkSvhd7JqqCO5pO78SQoILt7c
	 8HwSl46+8LuM0wv5xAZP2821YTeeni11OMOt9YKBRRiunBdVI4KnXQEzIcKktAQ7hxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXwk+Xah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D71606A69D;
	Tue, 29 Dec 2026 18:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXwk+Xah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6461F000D9;
	Tue, 29 Dec 2026 18:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568451;
	bh=QZKF3ZX8ePIk3wtG9AkdILfwFTIxRDsNLhJh/KstZ3Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dXwk+XahssirDlhh/QXhZI0LLEHjFIhyo1Lu9GBu3n4hvZKtNk06D9fClin+bJI4i
	 ic3dF8CPs2Kp0mewkDFj82uZKS90LDy95a93/N/e0pX6F4Gc9pRxvu44gpkkyTkdn7
	 LDVuvPeZajrAeOu9XQksYLOzWNas7LhCogIdmy2CocGyjsHP7arYn3rhtEY6kUGuIT
	 D9f6wZ3pLdU3JBeI8WwylP1JPzxiltTQ7QtVzDrNL7z6yFOhTXcuGJzuFNaK8IW9Az
	 yu//xOwevqSA9UNJA1ldO6CLcB6xktEcgox1uYqgbrD8tmlDO1GSMjQvzpa7ZjBRJ9
	 7MzNs4WNuwHWw==
Date: Tue, 29 Dec 2026 18:20:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: msingh2127@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Nick Xie
 <nick@khadas.com>, Christian Marangi <ansuelsmth@gmail.com>, Mauro Carvalho
 Chehab <mchehab+huawei@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
Message-ID: <20261229182038.4141cc93@jic23-hlaptop>
In-Reply-To: <20261223-magnetize-snack-2926ade141be@spud>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
	<20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
	<20261223-magnetize-snack-2926ade141be@spud>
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

On Wed, 23 Dec 2026 23:09:04 +0000
Conor Dooley <conor@kernel.org> wrote:

> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> pw-bot: not-applicable

Applied to the testing branch of iio.git. I'll rebase that on rc1 once available
and then push it out as togreg that gets picked up by linux-next.

thanks,

Jonathan
