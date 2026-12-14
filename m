Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206572;
	b=gCWCi8aagdBfI+ZeUqH0ITalk5+T20owSx3sJ8jUEAHvazO+khJ3DewzCyTQuw1eBjRF
	 i7rNvGSRLLaqKR7p6Jvik4e4SPn/xh7aRb4lL09HYwu/EDzaSSGngell18sT/kqP34aY5
	 NJHeRocvzUOyxVjNlWAidL84zWfhaMe7KJ6WrzHl3oUQlrl4kUUo6nYMpISlKXjravYE5
	 V1SCXXgCYa4RfMC0O2ASAgXqKEj7mx30gPhT8wLFqAme1c/5SSAqbptaJOxNAwkKGTYJ+
	 4rc6WpaS0dBsJLgFTaxDHDFZUsfIWXnueuZryf6R5hqi1u1yaoSQ7qxHP0/ysNcO88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LZGcgMzsmq4zpvJyIuNiBFqxuDK/U5H0T61Oc/Lb3mk=;
	b=fwJ0BP5Ar93kcHZlmDt5jT8NNl/Y+Pz350b2KkvBtekbzrs2+/bFq6IzJcEoirvWLJeX
	 W27jVvF+rDNCxj8/9C0UBIjhjM0pqcr0VqT/ayyoA+Mwxhh2CDiy1LdeMQO9nZTZ5HErz
	 15IveJyi6FyEuIuO7Nb5UNibbsvvji2M/DZe0yLFy0tC7+QdRH1a3vyaG30jgmEaZ3v8i
	 cuTKT4xSY9oBpdnlv2jPpJS5FahmqdFNBJbJ0pIaTyI6CWgZIMzEO4g064IqmnXxM99EN
	 jI0dnMMkOhRZhyaVBwFs5UgEHi5dGNovnVLHeKlSr0Zn/1vXccdrJP9nSPpQRBTHmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU7spOrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0967D606A329;
	Mon, 14 Dec 2026 00:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU7spOrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196271F00936;
	Mon, 14 Dec 2026 00:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206571;
	bh=LZGcgMzsmq4zpvJyIuNiBFqxuDK/U5H0T61Oc/Lb3mk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YU7spOrG/2es19AbgRIWBmP403PDfSjPSA/872IlsxBLl3LpNEBUzERZctnUHGh/P
	 I1IaYoCXzEsT/Vn11SQuvkyfO9Kx1EJpC1AJs51t0Q1tEyygWEQ/lrXyb0zf2vE4CC
	 eLFUwEVcUhGe9mPWUZL+jzPh8i/CgpydRALMSr6cd6xliYnOoWUnpj+Jt5LRfbhKBT
	 O5XCws4pPK4o9JU2eSHO2BpBDQQmR+xKrs6qUP/Vek8/+KmQWFzPU3odR5BZaA6d4V
	 2uQR4A0kXYqaUl3mVteL65IwzfV8U/T0F6qv0Wi+xDMvazeuTAPJuq1WxAUxE495sW
	 2Sb9hlG/YUJEg==
Date: Mon, 14 Dec 2026 00:02:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, "=?UTF-8?B?TsOtY29sYXM=?= F. R.
 A. Prado" <nfraprado@collabora.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] iio: adc: mt6359-auxadc: VIN, temperature and
 descriptor fixes
Message-ID: <20261214000244.6d92a802@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:42 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> Fixes for the MT6357, MT6363 and MT6373 AUXADC support, found while
> reading the board NTCs of the OnePlus Pad (MediaTek MT6983):
> - the MT6357 dcxo_v channel has no descriptor, so reading it writes to
>   register index 0 and a scale read divides by zero;
> - the VIN input select register is missing from the MT6363 and MT6373
>   register tables, so reading a VIN channel indexes past them;
> - the VIN result is read from the wrong register;
> - the MT6373 buck temperatures are read at the MT6363 offsets;
> - the VIN pull-up stays connected when a conversion fails.
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
Hi Venkat,

Enthusiasm is good but please slow down.  Depending on complexity
of the set, convention is to only post a second version after at
least 48 hours for simple stuff, and a week for more complex.

That lets you gather multiple reviews and handle them all at once
(along with sashiko feedback).

Jonathan

> Changes in v2:
> - New patch 1/5: reject channels without a descriptor (Sashiko).
> - 2/5: the commit message describes the out of bounds read (Sashiko).
> - 5/5: keep the pull-up result in its own variable instead of reusing
>   adc_stop_err, and check the conversion error first, then the pull-up
>   one, after the block (Andy). Add a Fixes tag.
> - Link to v1: https://patch.msgid.link/20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com
> 
> ---
> Venkat Yadlapati (5):
>       iio: adc: mt6359-auxadc: Reject channels without a descriptor
>       iio: adc: mt6359-auxadc: Fix the MT6363 VIN input select register
>       iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN result register
>       iio: adc: mt6359-auxadc: Fix the MT6373 buck temperature registers
>       iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on errors
> 
>  drivers/iio/adc/mt6359-auxadc.c | 55 ++++++++++++++++++++++-------------------
>  1 file changed, 30 insertions(+), 25 deletions(-)
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-auxadc-fixes-dfeacd5486d3
> 
> Best regards,
> --  
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 

