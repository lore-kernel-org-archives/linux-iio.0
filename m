Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784126;
	b=owTNF5282kooQaXulWBLN/y7NhoOKJCuBjjDv271oMMfwznuc5iN9c+icAVc+WbitRwz
	 8W4z9kkySDWNB9/DSzqT05JluFBP5ihxGyEzaFZPH/6UMjhM+VEuzzR9cTtaIGIovA7gM
	 OEaIQIO3eOK3zgZGCfoM59jwxlJBcuWR+ZYk2plPwJ1uJRa5FkrGVCt17EBWNTzyyfQAu
	 dZLkcDJAAFaZF1ZBAIUaIHusv4UqGzMkxIyI/x9/1UYmIP1RGcGLtNR04zScayEp+tvTy
	 3ebBd4Kvmn27R2A3aSuOG8EEmWulkAGkxyh2GZIKihPGnFSPh4kQpuE7sRsJXLg8GHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784126;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m6Mzm1M5KI3y7p0TnzE/K5dI55Ega0DHR6WBMwbCTOE=;
	b=1gZBhE5folQ8SXg1SJAZ9kuPA+rRNdFOcTx1XBPUE3aIzVeJVUFAKLEzsBwS3yNYNEhw
	 DEFaRHW/ngSodNHBxqXCgbL8wfxsQYutYeUoWnaVQ2GOr0P2vRaWz3/JOa6SdeA58hoeD
	 i1psX/JUj+Xrz7n6o5EXgKfRbLEzc6b63iXZ3aCOd9BeZu/1c13+lodBVv+tfzmFApqqQ
	 p3ZV8+svEmvxQqeN7pGDU/QZya6loVaFEnfpI4tF0k8kx6O6UiNnAnZNZLtMeWfOcLdil
	 WCDmQQCgT7YHCBVsBGU6FZ6YES54AeNFayPZ6hatfq7yQumkwzB6ycZbs+0GsECwSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAIWMShm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30BD606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAIWMShm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2601F000D9;
	Sun, 20 Dec 2026 16:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784125;
	bh=m6Mzm1M5KI3y7p0TnzE/K5dI55Ega0DHR6WBMwbCTOE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jAIWMShmZwQhCehoNpd0PGNWzXBoZCDfm69VgucxyuJpv3oP6TnWbCVBHfmHYhd/b
	 BrsxeRfjCOZsNAngkybwIMQiTMPYuVCDGf5nni2Ws5J7OI5qayfitmYtV6rkLuJUMk
	 ck6eo1KQ/fFyfUwDf9/vyA1lYiKoFH7aJclYkd5oPF0rT147353De/jcSTPO5pTcQg
	 V8Y7EXcQg9ajP4xTIc/98ZZF/5lK6p5Y7UIFVw6itJW65YtJcsoBoJ63uWisSc8TdQ
	 IiN9mJuPOdfFnsNmhl+kUoDrVl4YtG/VjV4PW9yq4wmLK0in5DPiDCP/qSdXK3fID9
	 6lu2yp2WIyvlg==
Date: Sun, 20 Dec 2026 16:28:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] iio: adc: twl4030-madc: use devm_regulator_get_enable()
Message-ID: <20261220162837.6a623ff1@jic23-hlaptop>
In-Reply-To: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
References: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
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

On Fri, 18 Dec 2026 10:03:42 +0100
Paul Louvel <paul.louvel@bootlin.com> wrote:

> The 3v1 bias regulator only needs to stay enabled for the device
> lifetime and its handle is not used after probe. Use
> devm_regulator_get_enable() instead of manually getting, enabling and
> disabling the supply in the probe and remove paths.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
Applied to the testing branch of iio.git.
I'll be rebasing that on rc1 in a few weeks time before pushing it out
as togreg which linux-next picks up.

Thanks,

Jonathan

