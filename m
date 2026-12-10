Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870135;
	b=ShYWzraLgg5i9p7wLsYq9+X+hm0kfMLBC9vux1OhIS0GWgb8IxIJwvszAfZaVnjPvKok
	 jci4hu5InPmePmnR7Teo36ZNAio11WhhQApf+lFAxh2BSR6oiyio9eoDzRDS/xkDmnaWC
	 33rdKTFhmqXr3pWF1CNBXOAoxhQ+0jSJmsy1kcm+/xPCBD+eXO2B0mTvBBQIyw7h6DzWc
	 DFZXqvlObbnG61PZ/njEhZ5O6WZvAlqW+ZJ5WnWvam5dHXKTOnaa1DI56XpW0jrA3VAjY
	 RSkCNXzevBIBurRjN48QdO8WwqH03l9JaTNykJYmx+gf1xscd5jTxMA1bnYQ9W7v+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EMx7l0Q67hqXX1fRLLl2jAlPEdpMh94Kbz1EvtD35r0=;
	b=hOQgi+Uj9z3vnfsMhlQ3scaFMshkeY6MW5bCTXF+e5yLI3Tkdmgn7CwYpErEC9Ny3tPj
	 xJulcZ+EnvVGSUb1LwB2uOTJSHBvyCtBb011v/s2GVGC8JhD7SZcwBIPrCqRyCFW/chxH
	 NPMhDyZSRe9Tw64gLut3rHMLuiSlMySqiKq0bL3mLG9EerLQXCVhle1ITALIOrPKH731u
	 NaNa79Pv7CromXKE2+uOFryQxR42Nu4L+7QYk3Gk+j0YbWPnYinvsezAlw2rzX8vEk8S0
	 e6k1zQQkP243M+4WMoRFIUk9QSr/HxNrwEeKXI40AWA6ZSVhrkdB6wVZcIb92548Oog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUCanRyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E898B606A323
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 02:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUCanRyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3E01F00A04;
	Thu, 10 Dec 2026 02:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870134;
	bh=EMx7l0Q67hqXX1fRLLl2jAlPEdpMh94Kbz1EvtD35r0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hUCanRyI9IgEU3LiDmmW9k4BUvNquvCC9sN5ultWwITereWnSl85L+DBo90Zq1Oqu
	 vT/Icm6KVi+26FfS+iEKreZ/FdcfNft5WbDdJ82dMFHGUiOVAIgnWFhKOKK+Hxckn5
	 2HtMwxewAF25fvrHr87VGsJXMKPYTfSvm2xyXCLfxdQUpVdDDU4FnbBkuUhmMmqgl7
	 abPSvXmcbSedXwzB8CC8UwP3ay+PL8x2Sfn/s2VUosYVU2EfQVUvnI6liqo8TrTtz5
	 67PK3WoPSNop4cIIt/QLOqrF7YFNL0mjTWx4v6vQ9K/Y1yVe1qT0MTnzr9h0J8LkDR
	 7kEyb7N9Ca0yA==
Date: Thu, 10 Dec 2026 02:35:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: hexin@hexin.host, linux-iio@vger.kernel.org, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/2] iio: accel: stk8ba50: support mount matrix
Message-ID: <20261210023530.7a8e9621@jic23-hlaptop>
In-Reply-To: <axltOAme6C_tk3ft@ashevche-desk.local>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
	<axltOAme6C_tk3ft@ashevche-desk.local>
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

On Wed, 9 Dec 2026 17:01:12 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 09, 2026 at 06:19:05PM +0800, He Xin via B4 Relay wrote:
> > Split out of the 18-driver series at Jonathan's request, so the platform
> > that needs it today is not held up by the generic handling of the mount
> > matrix in the IIO core.  
> 
> OK, it's in a good enough shape, we may add more patches later to move to devm
> and dev_err_probe() and other cleanups.
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 

Applied to the togreg branch of iio.git, so just made it in for
this cycle (hopefully!)

Thanks,

Jonathan

