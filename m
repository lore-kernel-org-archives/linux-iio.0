Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689858;
	b=mPBdWyJxNZY4lS7JjT5bqZlv51EznNG22yKIdcDKfG9tb6rq3E1k5Alx9I/682dKbRnl
	 dw3tTPlgIWAXYXmJyVRMotiwNfxHgvdb1vPjFvFBezZXS8okNN5/uxURXIq7KzgY0lsYi
	 ubGpk9XgKHJzMrLxRKcWmH62AxNwoSPaeKesXmDGbqqKbcmkELr7rvPkrTPcoCw6+LKuL
	 2Ma/P0nh04QfqjCSLRQeBTIv88WyEFbza7UJvTcPOzsdxUCBgzwzYZ5ujsMvL3mHxxVJJ
	 MYJJDrFKDF3MWNnzWAM9flTJjvA/hT5tEqcnh51NOCQNMaSVR5qJ1cS1ZEekJRbfR/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZVeL6QNHvTsXLftYH42XoiTjvKuQgLnfnOXHWXH9ps=;
	b=N+05Mb9eKnnuqC0jTmoOaTJsgTzR7cfnyev2bNRWF4Z8MnKGnGEFCZ8QcrJ6NakXJCg1
	 F93G7gjUpq5QWl/kQ+kJh4KUvxxFW4I6mu8/wi0O/F0/+kfyHtmSmppo7lMnsrjiBTugT
	 32mq/KSZPPHKq+HFBsHVQCd/IwZf+Ld44ydyMYAUVRdHG+6gw80IBzKFmFjPtgbJuVxAc
	 maK85rqhcedI/4KKMcBulcK8XXSMYYF4fPQ97s01FJMm6zXrhUPUUX5cM21Q/ZDqQ1+Zt
	 9rq+3m9Fyoxc1f3qahZlYmdIIzMOrNkXueLz7qY19ZEgLKKMdzIIwGMxYfhxpVi8Rzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I45bqyId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CAF606A31D;
	Tue,  8 Dec 2026 00:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I45bqyId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE71E1F0092B;
	Tue,  8 Dec 2026 00:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689857;
	bh=sZVeL6QNHvTsXLftYH42XoiTjvKuQgLnfnOXHWXH9ps=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I45bqyIds/dNWNbbI6AG6xozwjqM/zt7RogFUUqMTJ7j7dS7e8s7UHCBoiTNwYd5T
	 TLo5UxBzUDiH9UvrRq1emjW1z45q+mMYUJEoCMP6iaSi5I1ZHfuj6viRmOOWgrSOq7
	 ZM765xscoldPCqRvazbDq5PnGIrSutU//pDPo+jnr1agSvGBod/36hv8xodhffiimC
	 D74baU8WClUhGXIePxOHDDD25aEmxpygV6UmrWH3AiP0s8dmDOfryONE6rEqzA+d1N
	 51hDMbXZxIZmgNI/cQFi4QgqKcm/sRJtxicoX+fPDY91OCdqr2eLNS4EiPufV8Km8R
	 JjUO89OyR7IWw==
Date: Tue, 8 Dec 2026 00:30:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Robert IJtsma
 <robertijtsma@gmail.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and
 ambient light sensor driver
Message-ID: <20261208003049.64c21036@jic23-hlaptop>
In-Reply-To: <axbbpqhi7GNlwPtV@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
	<20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
	<axafvRaD8vIEnxzP@ashevche-desk.local>
	<CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
	<3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
	<axbbpqhi7GNlwPtV@ashevche-desk.local>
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

On Mon, 7 Dec 2026 18:15:34 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:
> > On 07/12/2026 15:18, Robert IJtsma wrote:  
> > > On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:  
> 
> ...
> 
> > > > > +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> > > > > +						     prev_time, val2,
> > > > > +						     &new_gain, &gain_in_range);
> > > > > +	if (ret)
> > > > > +		return ret;
> > > > > +	if (!gain_in_range)
> > > > > +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);  
> > > > 
> > > > Why is it not a problem? new_gain is still supplied below...  
> > > 
> > > When the ideal gain needed to keep the scale constant at a longer
> > > integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> > > sets gain_in_range = false and clamps new_gain to the minimum supported
> > > hardware gain (1x) so the integration-time change still succeeds without
> > > saturating. I'll add a brief comment and clarify the dev_dbg() message in
> > > v6 (and move 'i' into the for-loop header in probe).  
> > 
> > I think you're using this API for the exact purpose it was written for. I
> > see this exactly same usage pattern in all drivers using it. I don't think
> > there is anything exceptional here. Hence, I am not sure it warrants a
> > comment. (Not against one though, assuming people see it worthy. It's just a
> > bit 'meh' to me, if we end up replicating the same comment in all drivers
> > using this API. Especially so, because it seems to me this is the sole
> > purpose it exists.)  
> 
> Means that API is not ideal. Or this debug message is confusing and should not
> be put in the first place.
> 
> Taking your comment, Matti, I tend to suggest dropping the debug message
> altogether. If we ever need that, the GTS APIs should do that for all users
> (if it's considered helpful).
> 
Dropping the message works for me.  Longer term could indeed move it into
the call so everyone gets the 'unsolveable maths problem' message.

Robert feel free on this occasion to turn around a v6 responding to this
after perhaps 24 hours so Matti has time to come back.  It might just sneak
in this cycle but cut off will be somewhere in the middle of this week and
I don't guarantee to get back to any specific series before then!

Jonathan


