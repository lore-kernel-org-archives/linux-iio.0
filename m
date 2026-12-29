Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576539;
	b=Bo/AJVtjCE2NSzpOz0nBPOrHW5I6b3cyWzbonHv74TddPiMgLvHNfd4MyyEuqA3c/7Gi
	 ssu2QNdj0ns9ezVi3mRhIk27w1VXb2WHIuU9EHVXC2Ua3/c0WxV2X7YlCavb3BI+V5zEw
	 NA1eczDg3jckvs3vkDd3mhN+c4BqBAEA5qBATyHa7xM29j6ONGwxoHIvbBeZAtj0cyY/5
	 /nZhxwywdjFOcrMpoKkTY7DGMx2GkGRD02EeobLHQJ5s2t3P23txlCgEJRzhqAb7XWSnm
	 /Qcq6hQi5mRm1PVW1q2fO9iVOL/v7uhTxkQQNDQdJ0crXSyZ+S4H54IO0/Cc21IZu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576539;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kr1FJLhqtJoxeLVijzIhooUpX6EOGnLmGIRI6Nic0h0=;
	b=NY8VRSckE7UiwfGSaCxfuUyn5MEHpUkw2bZQO/Rl4qV1WQSxv5LHpzFFvf9KeHpyI5JM
	 s90g2mjx0Kn3DDQi06/lWDIaTUx61+8t7tS4riSfroaez2HN0jxMFvkn34Ty3RX9qY/fx
	 ouDONgyKX3E5rq8k4/KurzRpXWi94hQlkdmzHDY+hSWcp3GpKJ8D5SCdLjk0OHVr0GXik
	 8R9T5IQpHMf7Wl1gMhWP6v1u3pOpZytraPOkJUr8O1BnOR5XmuBPjmp5R1VNxx9GdB9hO
	 51oAgoBBXG512UghaTt6y0bfvlwI9FwcqEMJU75uI4Pgv+iwAh9x77l5w1LODWQesdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Fo0eJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BADC606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Fo0eJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39571F000DA;
	Tue, 29 Dec 2026 20:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576538;
	bh=Kr1FJLhqtJoxeLVijzIhooUpX6EOGnLmGIRI6Nic0h0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f3Fo0eJd8Pmg56rfM4Uqt0h6QhnsPv0c7j9Od4Jp+4ONLLLonRPw1uMr7V44sKgOF
	 EdCnfLnYXHlfh8Rul5aqsyKaD3cmltc4hx9i4ophhL4pbT+GtfXG0Jxi3LlT6pael/
	 CpzxTEjiAGHbv5g5ZSIBDj6pfIOW7Q1o6NhlAVf8B6XOIJhgm04I+GgNAz3uELouzZ
	 qvwDewb3p45VlXboPpMhPW9+ICFsrQRR0WO30FQw70NRAJ1KO6tXyP5z946OhFrLx0
	 qkbcj0ia1IWn+hy+8g6k1byZ865NIclZJqJ4aXbaqcNXzdGsoTtUAPWNQAA2jSWuXs
	 wa0KUXTqtZIqw==
Date: Tue, 29 Dec 2026 20:35:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jorge.marques@analog.com>,
 <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
 <dlechner@baylibre.com>, <andy@kernel.org>, <linux@analog.com>
Subject: Re: [PATCH] iio: adc: ad4062: Reject non-power-of-two oversampling
 ratios
Message-ID: <20261229203530.50b9ae8b@jic23-hlaptop>
In-Reply-To: <DNPMD8DKA3A0.3POMTN4WY5K5J@jakkapong.dev>
References: <20261220093714.23284-1-me@jakkapong.dev>
	<20261220125319.50970478@jic23-hlaptop>
	<DNPMD8DKA3A0.3POMTN4WY5K5J@jakkapong.dev>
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

On Sun, 20 Dec 2026 21:11:34 +0700
"Jakkapong Saksrisuwan" <me@jakkapong.dev> wrote:

> On Sun Dec 20, 2026 at 7:53 PM +07, Jonathan Cameron wrote:
> > On Sun, 20 Dec 2026 16:37:14 +0700
> > Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
> >  
> >> AVG_CONFIG register only support the oversampling with the power of 2.
> >> Reject values for which is_power_of_2() is false so the driver does
> >> not silently program a different averaging ratio.
> >>   
> >
> > So what happens today if another value is programmed? What happens at the
> > edge conditions?
> >  
> As the output is the average of the over-sampled datapoints, the impact
> is not really visible as output, likely rounding differences.
> 
> curently it takes the floor of log2 and write that "val - 1" as register
> value. When the value of 3 is used, we get "ilog2(3) - 1" , which is 0.
> From the datasheet 0 equal 2x oversampled.
> 
> To summarize. When users asked for non supported oversample values, They
> get the highest power of 2 of what they asked.
> 
> |   asked                  |   oversampled    |
> |    3                     |        2         |
> | 5, 6, 7                  |        4         |
> | 9, 10, 11, 12, 13, 14, 15|        8         |
> 
> I can see that this is more permissive, and the change would break any code
> currently asking for non supported values. 
> 
> 
> >> Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ad4062.pdf
> >>   
> > No blank line here.  
> >> Fixes: d5284402d28f ("iio: adc: Add support for ad4062")  
> >
> > Unless something actually breaks (rather than giving slightly unexpected rounding)
> > no fixes tag.  
> understood
> 
> >
> > I'd have been keen to have this protection in the original driver
> > that we merged but now we have had code out there a while, I'm less than
> > certain we want to reject out of range values.  Probably fine to do that
> > for this driver as it provides oversampling_avail and so hopefully only
> > values that match were ever written.  Even so, needs a commit message
> > that talks more specifically about that ABI change.  
> Will do.
> Can you confirm if v2 is warranted based on the potential drawback of
> the patch?
> I'll look forward to other comments as well.
It doesn't seem clear cut, so let us not change this interface.
Thanks for the extra info!

Jonathan
> 
> >>  1 file changed, 1 insertion(+), 1 deletion(-)
> >> 
> >> diff --git a/drivers/iio/adc/ad4062.c b/drivers/iio/adc/ad4062.c
> >> index 8dadb978d762c..3c69dbe3a6dc4 100644
> >> --- a/drivers/iio/adc/ad4062.c
> >> +++ b/drivers/iio/adc/ad4062.c
> >> @@ -333,7 +333,7 @@ static int ad4062_set_oversampling_ratio(struct ad4062_state *st, int val, int v
> >>  	const u32 _min = 1;
> >>  	int ret;
> >>  
> >> -	if (!in_range(val, _min, _max) || val2 != 0)
> >> +	if (!in_range(val, _min, _max) || val2 != 0 || !is_power_of_2(val))
> >>  		return -EINVAL;
> >>  
> >>  	/* 1 disables oversampling */  
> 
> 
> 

