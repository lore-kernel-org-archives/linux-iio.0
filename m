Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782102;
	b=WWKcvftsyoG1R77t2gBAzE7kaU2Ypd5hZIOJRPE9YMEBP77Dc7LOoZ+CorfgD/Vhoueb
	 RaZgIRLEJnZ8a6sOG782Flt8i5R0Vk7eO3v5BCkBUgtezAp27E0+9XAaWO796nu9OJjbd
	 zC5/PPADKR0ogwpVkRVSU8dpDyevFpG7J8qZSeEEjHbMAjNRqnmqYlBltemNtdv+ErPQk
	 oGXNixQGX++SfGrMdlshtUt9WoY2pFQnTBC/SzVrU7w8hhS4lpJHx33tsGrR1o318yzPP
	 s+mpkpO+ZkLdPmltpbSJpuLbwgOCLKnKPd7YB/3YFUs5vyz9jr2vogsBGPkSo6UE++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+vDqjO9wCBhZzR1pfT4R/ZUWYL9+056pGvk8n65yHFE=;
	b=h1wrht2ddv2S3XWqR76AmlPMhnJ8T8spF4tlUTsfnal/KbwwOEIn6d355fJ4XuSP+nDG
	 8COIPy1ppfTmcRIy8t07dED4lMpoDKqRIBHZ57AXjH4uI3/ZuFjv1QupJtBiFG9gjCfBq
	 E8BIET8DCpS7HYtKt5hSMRpaYLoe7N54WPgGFbqF98+KW0r+kF2t4xezOHgoV3LLQbyqW
	 N5wLnIIlq5VA4wg55QmyfvZVFSuATVwmlD0NdL88aajOo5tg7O9UPAPkGYHEgpaGYtk5d
	 7F37w78EG3PNQfJKujwaiCyKqBjPSYglN8hUr3pdq5hiwVYkIiUMC2aiP4AkjTw1FWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMbe636X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84086606A31A;
	Sun, 20 Dec 2026 15:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMbe636X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336831F000D9;
	Sun, 20 Dec 2026 15:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782102;
	bh=+vDqjO9wCBhZzR1pfT4R/ZUWYL9+056pGvk8n65yHFE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eMbe636X1AGWYnsM5tdH7rnjEHph3B3peo9BuOKY9y9fvPqJi6Let0nDBekNSMc45
	 hxaMSibvXrnmyEj7iwjTGTQnPkPnL6Beeqe3szF6vO3gJOIlxrQFJM2yQTB08kxpf9
	 otXKoXkuC4GKSnPHr3Bu9jQYsNbysRakmsePe4iZ8SUsPj5JOK5HwyRr+Ou5OkpEjK
	 BoGK7dHT22s5d/baM6Kgcu+Yn6wcm+RLBJX/Ug5p4OVO8Ssz8Gi0WehCVBy8pB8/Rw
	 WgasI/uSZz/2htgkZWzGwyM0xxlwMMtXx23zNsDmgBUg5PmDWiIi4M3xgbN5SnpBdK
	 XWyFMEL+ZKzMg==
Date: Sun, 20 Dec 2026 15:54:51 +0000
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
Subject: Re: [PATCH v3 15/21] iio: adc: ad4170-4: Fix channel count with 15
 external channels
Message-ID: <20261220155451.1b5c2b94@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-15-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-15-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:35 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> ad4170_parse_channels() decides whether to append the temperature
> channel from the child count already incremented for it. With 15
> channel nodes the count reaches the 16 channel limit, so the
> temperature channel is skipped while num_channels still accounts for
> it. The timestamp lands in slot 15 and the advertised slot 16 is left
> zeroed, which duplicates scan index 0 and makes probe fail.
> 
> Decide on the temperature channel from the number of channels actually
> populated and derive num_channels from it.
> 
> Fixes: 03223844b8f2 ("iio: adc: ad4170-4: Add support for internal temperature sensor")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
