Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518057;
	b=CmuW+KEBtcYP6+uyORLwXWC60y+gRHhWai7YDYm7GWJY5TMcE34+ZP0QUN+1LQh1qcMC
	 cspc0229XZxZ9u2kCR8QA9dO23E9qlgIQCwLIjE3RvgJ27XKn2jGkn9izlbLWvuLW//F9
	 BmJ6n1SuQmWc+V1DrYiGilOE0NGPaKtpJb8pDC2pOB89onxb+QZ207YpKdnh5NfEcpuV/
	 U5ZqzEqjKvkic8zJVnd2ZXrx0ZpH+eMVDEYUL3StVc0u3wzwr+EZWc3ia7joM/XuBAHY5
	 dXkb7fmKuHnKkTewc6eXCKTTI+Ifo7oqrVGPc0pnSVntYft2fh4q4vqLKuw6MCxgYsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ObYky8AqG0FPcV3Kgf3PvgxkeWSxPrEtnKS8MCvhQ7c=;
	b=xa0ipxB1Us8qZvLWYE0j73xuJPd8TqUpns6mlkn215wAMjx7jJQ0OHmuv8EkwYps0V7W
	 gfoguKfqjTkr02u+xiKyUvDnHDi4d7SIDx1mO6EiBFhDhS2iJJ0EQ45mk4C+yq63IBRD9
	 LMKaABTqyHcKrNcHidHK3r5qU6/0BreOVNslUyPWtt1CWOrjJ4XCyBqjAuz2LnH205zxG
	 vEWsoiPmt1DzAigVaC7S25aZHUQfDjYyB60Kk71YDsQ7RP7AXFCQeOUwgS7ahwbwkjXQx
	 P5fRSouHt6RX6xrsx84xbdrWw9TH2sXMTyd/oVvHHJBEF1QKMjZvWTug5+NHYZJnDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6U7U5gu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E32C606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 00:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6U7U5gu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431E21F0092B;
	Sun,  6 Dec 2026 00:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796518057;
	bh=ObYky8AqG0FPcV3Kgf3PvgxkeWSxPrEtnKS8MCvhQ7c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R6U7U5guPeSCRQ8kIIJQ1+Uk8aBjdebHWrAxObYmd1jyWPJ3DLZFa7wObdu435ETi
	 oSO6woKvvwRtvVeouypuFmqVz2ULSrhECBp6yfwnLWkx5dWdI1xuu6XRGWbfpzQWD+
	 npKKz8J4c77YZGB9OpCtPmyPmvdUyzNWYI8W+mahrlplbnWcAJljLvtDJaIysiaJig
	 ehrK6EOSlsNi4wri+JoEQwzJrny382feXvX0eTtNVvNcQ9a2BTotfHrEKhvqUam6aL
	 OI47ReQs8m6TajNC2bBqxhuHZM8pz2vUTDnzR8KFp+4mW8DUi7wKWIVcaAQmGbzb3E
	 /YQawtK/YyJxQ==
Date: Sun, 6 Dec 2026 00:47:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, linux-iio@vger.kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 kapoorarnav43@gmail.com, gizero@gmail.com
Subject: Re: [PATCH v2] iio: adc: mcp320x: Fix scale of the MCP3301
Message-ID: <20261206004732.0bda4195@jic23-hlaptop>
In-Reply-To: <axLvoWy4n5aaaZZR@ashevche-desk.local>
References: <20261204014023.19018-1-me@jakkapong.dev>
	<axLvoWy4n5aaaZZR@ashevche-desk.local>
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

On Fri, 4 Dec 2026 18:51:45 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 08:40:23AM +0700, Jakkapong Saksrisuwan wrote:
> > mcp320x_read_raw() reports the scale as Vref / 2^resolution: it returns
> > Vref in mV and chip_info->resolution as an IIO_VAL_FRACTIONAL_LOG2 pair,
> > and the IIO core shifts right by the resolution.
> > 
> > The sign bit of the MCP3301 should not be counted toward resolution, so
> > set it to 12.  
> 
> Looks perfect now, thanks!
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 
Applied to the testing branch of iio.git, so lined up for next merge window.

thanks,

Jonathan

