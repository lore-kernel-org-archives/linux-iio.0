Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954343;
	b=4RqQ6jKYKw6lBKtpdkXDJ3N7K+O8ivXdDZg8hp9prT9oEWUY/HfSywzsPV1tr8PEm1ms
	 mAKRFqnVgKA4DNWB0giD4Ow8h9EeLjFjg9+6D6iOvCBTCg18mpCerZsFuKoHW0koelrPU
	 8aGWETMrts2oOocRZVu5mGMUKoAgylVE9Y/xTEsGaPE0HMF9xGg3OSvCTo3X+H1M+2yX1
	 D3S1PhZlozuA0IFhZvitFNr1uB/GrREiocPK2ns0Rq7caIVp9dRI4JeLXvE/fvceJRwUp
	 C7xUuQINc3JEO3pmyygpbxqUh3WkUi+GneivFwf+58V3snNWisJq7xE/LHJVDVobgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954343;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RIhpHtDZ7DvU1Xhb7JRXifpvqmm+iyCdkUVpIFTdd7M=;
	b=LXtdkn+dQe1OprK6MQRxQTsDhRenn/IOvUc9DXRWkhs8ifLWUCOq8cwgFIQXldt5f1uH
	 1NQ541c9FJRgoh4C3/jhOEBmxdBzByoqughrNcWf2xjMOJEvG9Oh21zhl0YrZz0/5C1xJ
	 m1A4pvwDLv1i17UUvsphxCBlavfZuzx/+TIB7jW1QzaALjsTQcMoV13kYcfAWiF6qhOEH
	 /OSD2DHy5UN6Qie5kkTrhtGIKwBAvr7xgFG+W2Z4erYWzEQizxkfnJLwNiAEg0utxwo+Q
	 hSqpUvvP1hjbgfJwblSuPLzJR22GQRZHHrj4Oye+A3kel50SBtL/kWYT7Ikh73uJH4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNr9pSHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF4C606A31D;
	Fri, 11 Dec 2026 01:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNr9pSHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F3F1F0092B;
	Fri, 11 Dec 2026 01:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954343;
	bh=RIhpHtDZ7DvU1Xhb7JRXifpvqmm+iyCdkUVpIFTdd7M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XNr9pSHSuvwLbDyK4ohtVH7kmLcicclHlqzbPcTjpFieuGD9GN7VVSzO7/6zV0hs1
	 Ch73Br94Io+lfAH96JLj9i51GCHtsxU1veQyObqZVKbiU+s0IBX9t5b6QCKNNRpw2i
	 Yo3DpPO+osTwartieezqI3EzBSs9MV8Vd0Q+qdAsYwNwd4AsYG+dhrZRUa9kcHXGqt
	 0nciG0QzXK/fSDu244f+2I6aFfhpRayQVu9rKze/ahqW8TbRzrxiW3XfwvHCY0VCOQ
	 A8ijMqPPp6Yr5QDHu0mqIX05FT/Jkf/itT45R5QRh97iGdqyQ/nCflbEGa1bMmPqvd
	 T9nSn/08OBDfQ==
Date: Fri, 11 Dec 2026 01:58:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>, Benson
 Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, Gwendal
 Grignou <gwendal@chromium.org>, mwojtas@google.com,
 linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
 mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
Message-ID: <20261211015759.698b4a81@jic23-hlaptop>
In-Reply-To: <axqd7QKlal1MZ8Rt@tzungbi-laptop>
References: <20261208115556.3427527-1-dbalint@google.com>
	<20261208115556.3427527-2-dbalint@google.com>
	<axk87KPkjKPdnHep@tzungbi-laptop>
	<20261210111106.1332754-1-dbalint@google.com>
	<axqd7QKlal1MZ8Rt@tzungbi-laptop>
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

On Thu, 10 Dec 2026 20:41:17 +0800
Tzung-Bi Shih <tzungbi@kernel.org> wrote:

> On Thu, Dec 10, 2026 at 11:11:06AM +0000, Daniel Balint wrote:
> > On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:  
> > > The patch looks good to me, but Sashiko raised [1] a few issues worth
> > > addressing:
> > >
> > > - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
> > >   latches
> > >   - I'm not sure there is a good way to prevent delayed MKBP events from
> > >     corrupting subsequent latches given the current protocol.
> > >   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
> > >     to handle the suspend/resume case.
> > >
> > > - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
> > >   wakeups
> > >   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
> > >
> > > - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
> > >   EC suspend
> > >   - Stop latching during system suspend.
> > >
> > > - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
> > >   snapshot
> > >   - Check received < st->num_channels instead of !ret, in case the last
> > >     event arrives right at the timeout.  
> > 
> > Hi Tzung-Bi and Jonathan,
> > 
> > Sashiko findings have some relevance, mostly when it comes to
> > userspace triggers tied to suspend events, which we don't implement yet,
> > but plan to. Since for both of you the driver looks good, should I
> > address these findings in a separate follow-up series and apply v4
> > as-is, or would you prefer these folded into a v5?
> > 
> > I was planning to send a dedicated suspend/resume-related follow-up at a
> > later date after the initial driver lands. This would keep the initial
> > series focused while cleanly covering wakeup filtering,
> > queued_during_suspend handling, device PM ops separately, and let us
> > test our userspace pre-suspend latch flow end-to-end.  
> 
> That plan sounds reasonable to me.  I'm fine with addressing these in
> follow-up patches.  I'll defer the final call to Jonathan.

Follow up is fine.

> 
> Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

I'll queue this.  Assuming nothing shows up in build tests etc and the
one run it should get through linux-next tomorrow it'll make the pull request
I send out late tomorrow.  So fingers crossed :)

Jonathan

