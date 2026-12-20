Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791018;
	b=4bUKfL8+uHdJN3vhPioHEnwSdfKyOgpB5ndfaekFQqwYCIvrICFLnp67VQzA8dYHhD9I
	 +liYWGZee8tfZ/DA8XHQ3/ht1liyjcv8n3stH92VqF+HkRXwDEgJxkK9734o5hGK4jCFQ
	 /3VNrq24k+CoZyNS8Qd08NqoTKSi+kMRx9Qcg8UHJbcYO+tafCdUadD6S4YiQLfZ9dhyH
	 Mx1enX+rhHf4Ujz7gvm0LNQ8BbKm66ruWb3mHIrR0QcjVRlrA2m/WeV4FWx+yfsL0OZDJ
	 +9tkA8CY2Zc0QavEuiOuy8dOL6gFI20ah9KJpNskmqyhxiQzqX16j8cgXTbCzLQKamg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2wK2NZ5MPM82Jj0hwB/bFHt0KNEbo+29AlxVWe/Fwbg=;
	b=wkasYUGGqGPktkFUVtJwwAAq4lQTBYvS/vgpbtlc7UCFQjBTBkzKrzU/T9tDNrfryIKN
	 pRSBTy6+mjJmes7xAtysXaykceEgF6l0WcqbjImHmQfnXMHFtOKu5HO2n+N3x2caDjvy/
	 pJ5z0t+7rfsO8NpckqdhqyT0KaQw+Ah4tdphlm3yRoUrV80bQj+0dkfN+ZB35jqdWgdDU
	 kQqPYqXapENfP6ngQ80RmDimq9W3tW6ExxSIFo0WwTIPHnZ2oWI8zz/GtUeRxELQyIGYQ
	 rHvR3/wm61BQA9X24NkADar+OmaBaQaV91oZ0NJTI2iO23O6LgPU89ylUharXi1sP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbSsYYSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371C8606A31A;
	Sun, 20 Dec 2026 18:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbSsYYSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831891F000D9;
	Sun, 20 Dec 2026 18:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791017;
	bh=2wK2NZ5MPM82Jj0hwB/bFHt0KNEbo+29AlxVWe/Fwbg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gbSsYYSrmlOFJC0/s2RSCqAjjH/WIALDGaaUb24r5y6SFtSNG9TJZst+4bmR9Wc0W
	 HED8t7urk1K7ppIYZ95r13nlMzV0uSFgdVtf8yZqXR76N85W6bSLuULsbsV3q1QPfi
	 HNl19QjhB2ZHKqFgwVr0OdEdzBH2+LERb6dakqsVmM6pg9+4wsamTSCROHag9ZSQbw
	 T4i1M4uWbJo9yK7Hx33KXbCVI9QrKRZ1gyps8dmAFv7rNKJVWPMSuKMYSpLNhLkvY7
	 vTlHJRt+m8WwhNbNn8TgvzUcdMcYLPoBR+lzEPzpNFsTw4AYTkRlZTyYk9G3b94V8f
	 x5vAir1qnGAGw==
Date: Sun, 20 Dec 2026 18:23:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 05/18] iio: ABI: add power, current, voltage and
 energy attributes
Message-ID: <20261220182325.77d7e2e9@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 22:34:06 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> in_powerY_scale, in_energyY_scale, the per-channel
> sampling_frequency_available attributes for current, power and voltage
> channels, the label attributes, and the indexed buffer scan-element
> attributes for current, power and energy channels are missing from the
> ABI documentation:
> * Existing drivers already create the scale and label attributes
> * ad74413r creates in_currentY_sampling_frequency_available
> * rtq6056 and ad4695 create in_voltageY_sampling_frequency_available
> * buffered multi-channel power monitors (such as rtq6056 and
>   cros_ec_pwrmon) create the indexed scan-element attributes.
>=20
> in_powerY_sampling_frequency_available is created by the Samsung
> S2MPG10 power meter driver added later in this series.
>=20
> Add them next to the entries they belong to.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
I guess you missed Joshua's tag.

Anyhow, I added that whilst applying this one as it is good even
without the rest of the series.

Applied to the testing branch of iio.git which will be rebased on
rc1 once available.

Thanks,

Jonathan
