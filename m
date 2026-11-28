Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909078;
	b=PiCtianeDISspMjKIdFyOKnAjm79jQAhz5/21f0btUbJoexUP/hKofpAq86o/1Mqere2
	 N8hU7524aZxJnAxp/dEDP1EVnWWCHLPq5cZbnmhr6ctZq5H3QxtObRcYeQKj4DjGBJJ4K
	 L4VPK50GM+LDhnZtQUqjn2Ku0fCgvomzneqjRy9SCA+hDlPtaNYfX0OkrHQ3bXjuUVyM2
	 LWI6P0Oll2mdi/n6OcT67QIQTZHz7tQAluRrKtQD3xhtzX2RB/UUKXeoRAtaakM4raUy+
	 VgytM9kiPwqMozlyymhoQHqZ7WH+++wPJP1AOWQ9Q6PiIwa24i6MhVOIyiDtzQa4Rhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BKmuGSVL7pG4QOg5phkSWRm/xmK1oLDnMEBd/Ai24Gc=;
	b=ETyu3+7yHZPZCbw9jZmyiNsIKLlHJNGGZ3JLw5Y6lPoRBgOLxJ1VE+oAQobDE4SlZKAb
	 FP/1jTVNS2HZWVxSj8A9v1YB/jHUmTknmS01OU03ijUJIaBYaCBPiTd6LZHR3CyZH9MSY
	 oZpTY6iyE1zRfdi2B9zyWoN5ZRueFmDzC+1rtsDuFZxnSW8DmOrdcOEEB8Yf98nOJUz8Z
	 MGhrI+fm7iGZrebVr4bAokedBjpEfqzV7hdRs7B+FrpZKp2dKsInKu+HuKMgIftArRj29
	 IYpw+7bY8Df5U1+0j97WsBvVAKp3vsgcEXsnoFVUsdoQcmNz2eJlAwAMtA17J+Q6JzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpz6THn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33601606A31C;
	Sat, 28 Nov 2026 23:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpz6THn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56331F000C1;
	Sat, 28 Nov 2026 23:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795909077;
	bh=BKmuGSVL7pG4QOg5phkSWRm/xmK1oLDnMEBd/Ai24Gc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cpz6THn+QMinja85W6oG63CDE29XWdNzQhF8rgSKcHkeSKzRb79e9djfh7kfqxxNc
	 VcAB8CstyW8wO49KHqIFpUsmnMGxpHvCA3tDEGRRXvRpN7XWaCsNfdY0gFqP1NN93K
	 jg3tq9L/jb2NlMzrriAT44CVRwxCF3Q7bbxw+Bf1o1ZO0CC+GWnNAliYL9XktTyEkO
	 /4EKzWmwyut8TsXREe9p7hdeB+PnAEOZnwjb2TQR4KqqnvhQOD+mCgxXBCV4Qs79aK
	 4NanXSimrXt9/0xI4c0Dy7FesebxzrgmlHsw2XTrMKNoIJtybFhI5eDyPXc6I1ZRRV
	 2p0FrpnwYfFXg==
Date: Sat, 28 Nov 2026 23:37:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: linux-iio@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] iio: adc: twl6030-gpadc: delete redundant
 dev_err() messages in probe
Message-ID: <20261128233753.504dd016@jic23-hlaptop>
In-Reply-To: <20261123035331.1871875-4-fuwh1120@163.com>
References: <20261123035331.1871875-1-fuwh1120@163.com>
	<20261123035331.1871875-4-fuwh1120@163.com>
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

On Mon, 23 Nov 2026 11:53:31 +0800
Wanhui Fu <fuwh1120@163.com> wrote:

> twl_i2c_write() already logs error messages on I2C transfer
> failures, so remove redundant dev_err() to simplify the probe
> function.
> 
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
This and patch 2 both look good to me, so I'll pick them up
once we have that extra info for patch 1.

Thanks,

Jonathan
