Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781711;
	b=JiNQN3uyYp19FGulcXp9OuYPaZP+4jJgPOAuRD3Yl7Wbqya8xntYpUHs2mEBspZ5h1e8
	 UPzOJetSgoRyBImIMactuPXeTRKf2Sbq077sadagKb+cJ0HRW4kpzdiZjwITguFKxXZkQ
	 uywd1KP3Kxcg0E/yRC+I+EC8X1LAQK6tIk9xnjQm4QjAnZCWGs5OQaY7toc7IWKR1960n
	 /8JV9bKtxt9VQ2F8Wm2PyT8ubma+TGpkv/VWoNHXzTAC9MzU8YrrxpC00uDNwyCjURNWE
	 j9KtC8XTL6r+DZ0zaU5iOh3DntDlxEciRUxuh4zLl3hDNGsS4FHAzuKTsMkinjbq0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781711;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fLGMWE0SgrYczgnzF/QykyMEm1DgKgqgaGzxwNeGNoc=;
	b=PKnZX73iu8I2ahV3oE2b6YAKUicP29UNwRuGhpu5TEc+3OScDuE6BccbhA7Iua4HZ/0k
	 COBtEyI9eI8/2HC72LXudffy4kEykkp8BQC9QGvppmNRm7xQGd86vTlDxoxjpdPCH+bNI
	 lRcKOLn8g9vF3UcNPpP2G+xfmFOULWdVMD12xxVqRooauSf8H62zoxBPUbrwWOySY3O53
	 b6DicEw/rnZzDbiVP0W2DXBcxYZI07TQ9q5CkJr3z71/k7XJ30NYylgJNuQOimUpmBvwc
	 kzsfJl1L07v7vqJfAo+OyROITBPVCUruMKfkrxbX/wzBDKhfG90D+IgWiaVwKG2SiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3QOErcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87FA606A31A;
	Sun, 20 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3QOErcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E74B1F000D9;
	Sun, 20 Dec 2026 15:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781711;
	bh=fLGMWE0SgrYczgnzF/QykyMEm1DgKgqgaGzxwNeGNoc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=c3QOErcqUNyX5HzL/CFRej1Mn+NJ3xj4Uxl2UWBdG4JyKI+l9yOQpGbrjKw0HqsFZ
	 OLr+vinkusofYP0FAS5mFT5OyHTiHKICmgNkI8JS9QFatVu5XUQKmmJ7vVOyRGLS3g
	 T0Ak+/UAMbAGt3T89oGI8qh9799y9Awju0kh2bKBBMjRoG1Q/f/koVUf7cxwxvRXvh
	 3Qzr1ofD9FGGTQ5dNHHXez+2LcC+9IY/zxur8V/K6kk9upuq+E6dpJFukJhEjTRWOr
	 nZo3/t0E1TcGHWhO5MTWgKFf4PfabK4+Q9Cf3fTd8rHTBJoftNRR2S/A9iiwM5cJj2
	 haW+0C5D2PebQ==
Date: Sun, 20 Dec 2026 15:48:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 09/21] iio: adc: ad4170-4: Fix lock order inversion
 with IIO direct mode
Message-ID: <20261220154820.0597cc28@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-9-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-9-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:29 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> ad4170_read_raw() and ad4170_set_filter_type() take st->lock before
> claiming direct mode, while ad4170_write_raw() and the IIO core claim
> the mode lock first and then take st->lock. A raw read or filter_type
> write racing with a sampling_frequency, calibbias or calibscale write
> can deadlock, each holding one of the two locks.
> 
> Claim direct mode before taking st->lock in both functions.
> 
> Fixes: 5731f2a06c0f ("iio: adc: Add basic support for AD4170-4")
> Fixes: a770f70b4f5b ("iio: adc: ad4170-4: Add digital filter and sample frequency config support")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
