Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781810;
	b=OU1vWSeZozE2yCJGk3CRTaC79aVVYkV36C0KYVb8quJ/VA0yViQfHHzVrjTSUwIYXYO1
	 hFw6Nv2WzngnjbjXw6i9xd1HQEnbpt7P5Fe6iHqXAOgIDsbXE+aRns8pgg7/ew6GXpKGO
	 k1t7oFXs8e195amnWuU66lZY7N4T7gY95DxAIeIArssiIAsH+PsA5jr/zcQrt4sfFv/bB
	 jFWErDgPGv5RHJJaJlwc2wEDH7lRCpZncRxzCQOQPnIvGuA8zW6voeuTT7rlJaAnNW2wz
	 kwx9P5aHmP/2uwS2RhoVPf5oX62bX81Q1U944nex3UF22otSxWtbx0T46NG3jgoEE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781810;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ss6yxa4d0Qy4MiScaMktxBmb7VyT5+zoRKE9x/6D698=;
	b=rMeUQRXSpC7GAC61KZxKaWCyyXTmtvmuuNOmASlu+7P2ftZb2Ok6g+Mi57Z9tmCe81Gg
	 G2/kvXDBWBtL2szjRQ+MZm7/u+8oZQ2h8VRLmiuu1K0+XWBzi2KpmgcVkkQ2c1CqnZrVv
	 a+6RIOS3SEvhPDFCxzBADs7/xPZcqB9a4eChW57AmKgaCElWuLNKREybrDA11GgS/M9Bw
	 bTP51gBraixH8hwdvtAUameAd9m80Dbe6J+4Cxy9NQB9oPPPz5NEnJnaLd3KT0v4YXx2e
	 15Y9ch7+BjmQOT/QVNgmzJDC+mKT4PLFl/idHKtH0ra4j/yXCbdeX+KfD6bqZ0+gtWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvchIBG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DC9606A31A;
	Sun, 20 Dec 2026 15:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvchIBG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DEE21F000D9;
	Sun, 20 Dec 2026 15:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781809;
	bh=ss6yxa4d0Qy4MiScaMktxBmb7VyT5+zoRKE9x/6D698=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cvchIBG0pDaixVySoP8eJHqXoRP5IslXDTAZjj+xtMvDpt7rGgyKcH2NKhNyltT5A
	 g2krxwza7rthqhi0ckaBLwh/EnZjFxpjv8VptK7sOxbyBibwsc4Kyjxn79hVoALqrK
	 i2WNuWn7rwlHCPIFL1S0ScKJtbUKxXh19lmdycaA2VC/pm0I+o5xNpMfpnEDd5VZtC
	 Jy6u9e/cljoC4TnDTPDlVaklAwst/NpocNZt00hyzQfXETlq8MKiyrw/WhTicgCK57
	 tVTay0GtEe/AqVoEao0GlCzJMoiq3ozFAnlRHq9mxgTojD/2uixm8axk2fVaEmN77A
	 +TDFJw+6Jq/wg==
Date: Sun, 20 Dec 2026 15:49:59 +0000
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
Subject: Re: [PATCH v3 10/21] iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS
 range on AD4190-4 and AD4195-4
Message-ID: <20261220154959.343f82e5@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-10-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-10-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:30 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The sinc5 filter of the AD4170-4 accepts FILTER_FS values 1, 2, 4, and
> multiples of 4 up to 256, but on the AD4190-4 and AD4195-4 the lowest
> allowed value is 4. The driver has a single table of sinc5 FILTER_FS
> values, taken from the AD4170-4, so on the AD4190-4 and AD4195-4 it
> builds the two highest sinc5 sample rates out of FILTER_FS 1 and 2,
> which those parts reject. Both rates are listed in
> sampling_frequency_available and either can be written to
> sampling_frequency.
> 
> When switching to sinc5, ad4170_set_filter_type() also clamps FILTER_FS
> to a hardcoded minimum of 1 (AD4170_SINC5_MIN_FS). This permits values
> below the minimum of 4 on the AD4190-4 and AD4195-4.
> 
> Give the AD4190-4 and AD4195-4 a sinc5 FILTER_FS table starting at 4.
> Use the device's table for sample rate selection and reporting, and use
> its first entry as the lower bound when switching to sinc5.
> 
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
