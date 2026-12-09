Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804275;
	b=pbn5l/fXulzB9UAMySp45tsqmc2HzvcQqeSNCxBjqT3aKlQj81GJGUp0t4zWJW9uM2gx
	 sbg/A9iDYHs4yp5ndudHGNjzNd2sxdJRbNE2l51/M1pJgjcq9wvxcqDBlVHJQsisCUhpd
	 bW90S+8Veq726nHqmaO0dB4MT1ItL61YKS4z7MiGimgYoD4b5NgdG0F6NvvY50OQWaduq
	 z94rl7H232roeCWpBtPA2zXjJeya4GerxmGR+9llv11TgY0mA7ZIFZHOCORqTTkjI75iy
	 nqTtnz7gFJJWXN6Lkx5b2I8ferqaLlX74x3l0FQFnu55XigU6XdIkUri2nA4O0ew2Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xRLa2N9zTSKmQl3/cPFdMFMvraO75mdny/X8yo5OcjQ=;
	b=jhKiFgRp2ipyNN/u4a4XSTwYQtLNAP/PE5tMXiTGTYggAilu7NQSDkvgaDN45UZcTd/G
	 XpIFik1THlQKmEJNDC/qUiFal/8h8Jy+JdPB7ANTiP11ZGLEWNkq7+OFJNA+H9A9cGNz0
	 QmrbUJOsDotlq6z1vQHgt+Uau4bQJPcnu5fHWj6D0Ea8vSIyzyC410Cu/IzGVcycyA/gG
	 jNBTRVwqsBvMzyqdBLX2KayrnLIj1MvlqqepdHYYlxJWKCtm1ExpwS1Px8j9CX/0SRzMn
	 gzGNVdfgcDga203OiqPdg/NVxdi+ewkvrDN5LBarNAf1q2YqtK6oQe/HlADi1m59NWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxGw7WKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803A2606A31D;
	Wed,  9 Dec 2026 08:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxGw7WKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A7E1F0092B;
	Wed,  9 Dec 2026 08:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804275;
	bh=xRLa2N9zTSKmQl3/cPFdMFMvraO75mdny/X8yo5OcjQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bxGw7WKT+sSLRqglSmTJsiJGcee3eP/nfElNDlvzk2s6fwuj25LJRJxkt+DtfxGzg
	 1QOCpSdU22mHaQygc5j56gbLUb0Ar7uOe6rYQzJszp0ekGRFzJt6omq2F+zbTs9rm0
	 vv3tVfCa5U1CV7DTA8d5z0QeRJ5bcEeWL2dHpPgknSrLMNI2K14My27j0eCYSI5tyh
	 akkXpjz1D3TgoqhfAZ/nEcm8y+yBSa62YJWJpArOVDGkhUaVoiN/P9dZhZqO4b4QOl
	 LYjBmus9GDPSb6nrqD94sFpgsiJeBDSWKmK2HSUsto/0pFdaxBa/Bp1KA20Y7XiYKl
	 +YCuZbPedDGfg==
Date: Wed, 9 Dec 2026 16:17:50 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Daniel Balint <dbalint@google.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: adc: add cros_ec_pwrmon driver
Message-ID: <axkOrnpPfayH-nxZ@tzungbi-laptop>
References: <20261130201635.3600292-1-dbalint@google.com>
 <20261130201635.3600292-2-dbalint@google.com>
 <axbGs0ZZAqMAOyba@tzungbi-laptop>
 <20261207202448.2750422-1-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207202448.2750422-1-dbalint@google.com>

On Mon, Dec 07, 2026 at 08:24:48PM +0000, Daniel Balint wrote:
> On Mon, Dec 07, 2026 at 10:46:11PM +0800, Tzung-Bi Shih wrote:
> > More of an architectural question: why does this have to rely on MKBP
> > events to retrieve the data?  Couldn't the EC gather the data and return
> > it in a synchronous host command response?
> 
> Hi Tzung-Bi,
> 
> Thanks for the review!
> 
> Asynchronous delivery via MKBP is mandated by the existing EC power
> monitoring interface (synced in commit b57af7f8d194 ("platform/chrome:
> cros_ec: Sync host command header with EC")). During the architectural
> review of the EC power monitoring subsystem, it was a specific
> requirement from EC firmware owners that the EC has to avoid returning
> all rails synchronously from the host command handler for latency
> reasons: after EC_PWRMON_LATCH refreshes the power accumulators,
> reading back up to 64 channels across multiple ADCs over I2C takes
> non-trivial time and would block the EC host-command task, risking
> host-command timeouts and stalling unrelated EC requests. Returning
> immediately from EC_PWRMON_LATCH lets the EC sample/read the latched
> rails asynchronously and emit each channel via MKBP.
> 
> Since this protocol is already fixed on the EC side, the driver collects
> the async MKBP events triggered by EC_PWRMON_LATCH.

I see.

Just as a follow-up thought (not a blocker): sending up to 64 separate
MKBP events per latch adds quite a bit of overhead.  If even only one
event is dropped or delayed, the driver will timeout and discard
everything.

If the protocol is ever revisited, having the EC accumulate the data and
send a single MKBP notification (to notify the data are ready) might be
worth considering.
