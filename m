Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909284;
	b=ce0oqYMyEIs9tPNbmrZ9GWOrLXxq0xB727nk5vE5fybVSwNKVW4o8Ql1P5PQRR/DHbQx
	 mar3k+AewX8l+cNI3h6XbrQjxYs2i2gqS9NCOBAzEpQGB+df98OzsAHly+0r8UisBOsbw
	 JRkaLKBNpKNhoNTiTKrFsJ2Fr+G0cxStsn8wypTaAD4STv/wEqO63jDP4LFTNtgY8l9fT
	 AfuATORV3PZRf1MifGW5ipQLKqfQOU1yjmQ2KmztKN8n2LwoVxBo6ihVSSDxx/q8HeyvZ
	 gugBOHaMEde6wr7USw2zXwirTJ9nLFVWbutcuQ82fPvTWGxR/E9V2cEFDWeUupTJ/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XBTTihrUOqoq3+nCisje4AUeiy7tt9vvzaJH3AwjEZg=;
	b=SAXkydvdP/xsFknbEciWAmtgkT2vt3dEvo/8x3Z8d0Tmq5cfKBw8+JZAi8W+srTwJURb
	 OxUmNC/6XNcMyadHI+D3StYwJxntZT1cBr/8NL+2DfzV8SrdkB61fmrsO/Byq458ojsIj
	 H+MfaTqSEx6fYM9L5xryG1uQX/OBhhzMCbe+py6V/VOBy3sD592FlP1tf6d3Lp5R+Txsi
	 V+xNb8OYEYx/Izmuo3cHSubYWT5Y424cq38wM4+DJvkk0BqLvsml7i3rL19DOoZfbXuie
	 KAxTS650Cgdi+q0snPA/tFN8epZBzsLakbA7h+aNrbS1G0hFU5kcZQXnsue8EAPLo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ev7VZD05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70093606A31C;
	Sat, 28 Nov 2026 23:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ev7VZD05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0775C1F00893;
	Sat, 28 Nov 2026 23:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795909284;
	bh=XBTTihrUOqoq3+nCisje4AUeiy7tt9vvzaJH3AwjEZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ev7VZD059+caC5gXylS/ap4MYLzJRiSrDMladvzRVUpn6n5wsK3jsIkZKolVeMSlr
	 bTMjJfN1UhYCBAdJOTrbYRTx3ukC5xrkRqq7zfH1MSp3LvqXty+pZc2FCg6nzV7Rv2
	 rnc+hky5XQ4217eWWs7kaHHP/ixaATlsK8UQYBMYoZg8g/53KxHbEfnIwTKnknJQ+D
	 l9EEFc5Z/5slKVgIwPVfB0FiONCR18D9Kzc6NrDurq/i4BWIPM6A5hCKlMuqpI3ioh
	 QNJqmtmRmybiQEhyPRWB14jM26mwPNg6zuYlAQx15mkUjC9gGJ8YQMAA+mmPzh18x4
	 yymuO2vCIMEvw==
Date: Sat, 28 Nov 2026 23:41:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Joshua Crofts <crofts@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v3 0/7] iio: light: stk3310: refactoring and new chip
 support
Message-ID: <20261128234116.1b80809b@jic23-hlaptop>
In-Reply-To: <20261122-6768-stk3337-v3-0-b0d0a924e843@protonmail.com>
References: <20261122-6768-stk3337-v3-0-b0d0a924e843@protonmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Sun, 22 Nov 2026 19:15:41 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> This patch series adds support for stk3337 light sensor, found in the
> Xiaomi Redmi Note 9 phone. The sensor is compatible with stk3310
> registers, while having Clear channel, similar to the stk36c61.
> 
> It also adds support for stk3331-a sensor in Realme C3 phone.
> It's stk3337 but in a different package.
> 
> Additionally, there's patch for vdd-supply property, since sensor can be
> wired to the shared power supply.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Applied to the testing branch of iio.git (so lined up for next merge window)

Thanks,

Jonathan
