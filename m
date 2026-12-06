Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597011;
	b=N5YVj1EcunKXpRr6Xy8tu7sR1yWgbaG9NgztJ2bGPlNqy3I5tTzKXYyMvdrWFz4QTASd
	 I7QCG6iYMoXhj5cnrgULdImmAu71xfn3+uuEZik0mxj553oLi48FqoDM1EGO8G0LzDZRc
	 xSl0C/qt2RwTuxdbtNv2gilthIi7au+xvaCw+QPpwdwoLLXlf5GbVQzkvxhfRViM0xE09
	 nTlXRmUCIS4Es+QUfd3DNpt6X6J9VHL0mDEtWy7wCVoNEo7KSqbIQrnDbC+THIXqkowFp
	 jcvoVK5bQXQ1lsDQkun+jRTQPLHM9TELAaCd302x0Tdv5mpqfpMyZiIesHTpmryuNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597011;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R+Arm+YD8E38aqd6iOnNpbZC1Vmt1pw+zoDyfpsulkU=;
	b=OosljTB6OijaqomtoLSVPP+I5gidXYHD9LmiW78MVkk/Z9Fat/0WpC24aZrh4Xm2QrDx
	 YogXKrLr2SAJ+k+TXAcu5IBRQm+ihW88H2cvbSFz5ghGrVotP9pynyOMaOFca8nZDaPxt
	 j+ZgG53akVmD3hhirxts+tRSY0oIf7Rs6LORbdPJukMX3MlyIMkg9vkxVFkWxjlVEbgl3
	 vF+P6nynF4+GcCCWxt4FI5T3bpIfpJYzysZrcApSc/WuV5WW+d6cvSVqzEQuHZl6vth4N
	 fnsopk46KRNfVbrg0w8X7ty6Wgml+NJzfHyZgq0Ptj3CvDL+0+nLJVywJL8nBNj/diw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GLV/xvKN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B45B606A31F;
	Sun,  6 Dec 2026 22:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLV/xvKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B0B1F0092B;
	Sun,  6 Dec 2026 22:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597010;
	bh=R+Arm+YD8E38aqd6iOnNpbZC1Vmt1pw+zoDyfpsulkU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GLV/xvKN+NejAhCprRhUKGM0fBABmmW5QqFC+LFHERdxfrL1xClG2UxZ3EPjxpLPW
	 IyHDBxCAPSQVP8jIf3qkP9Y5QtJGfF02Bd83uQcGRBu+jmIbVpBJojMhLiHL+fL8kE
	 N8uDopTtw7opRJ7tcgTeXADoJKZBYM72jEP2S7/n9jFe5G5K0H4dvKXICxCaEdFSip
	 cxh+CsablGdwfjoYcnoE9zLusrNAaslYzYbMbOUGxdslEUTb3m4MEhQfEkHf/rakjU
	 biQoUDtHa/GJy5/7f54wXk9S6Qi/Q1Ehf0S3fMO80lcAJ3rA/b/JW/EYQcuXP1nqA6
	 l10OpIynNKL4w==
Date: Sun, 6 Dec 2026 22:43:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: akshatrawat095@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno Sa
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, linux-iio@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume
 failure
Message-ID: <20261206224323.2efe3caa@jic23-hlaptop>
In-Reply-To: <20261204202812.1049983-1-kapoorarnav43@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
	<20261204202812.1049983-1-kapoorarnav43@gmail.com>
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

On Sat,  5 Dec 2026 01:58:07 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> On Fri, Dec 04, 2026 at 11:12:37AM +0000, Akshat Rawat wrote:
> > In rockchip_saradc_resume(), info->vref is enabled before preparing and
> > enabling info->pclk and info->clk. If enabling either clock fails, the
> > error paths return without disabling info->vref, leaving its enable
> > count unbalanced.  
> 
> I'm not sure the count is unbalanced today. probe() doesn't release
> vref or the clocks in a remove() callback; it hands them to devm:
> vref to devm_add_action_or_reset(rockchip_saradc_regulator_disable)
> and the clocks to devm_clk_get_enabled(). So with the current code,
> after a failed resume:
> 
>   probe:          vref enabled (1)
>   suspend:        vref disabled (0)
>   resume:         vref enabled (1), pclk fails, return
>   unbind (devm):  regulator_disable() -> 0, balanced
> 
> With this patch the error path drops vref to 0, and the devm action
> then disables it a second time on unbind, which the regulator core
> warns about as an unbalanced disable. pclk already behaves like this
> since 560c6b914c6e ("iio: adc: rockchip_saradc: fix missing
> clk_disable_unprepare() on error in rockchip_saradc_resume"), which
> predates the devm_clk_get_enabled() conversion. A following suspend
> would likewise disable all three again.
> 
> So whether resume should unwind at all here seems to be a question of
> what state the driver assumes after a failed resume. Jonathan, do you
> have a preference? If unwinding is wanted, I think the commit message
> should say that it trades the leftover enable for a double disable at
> unbind (or the devm teardown would need to know resume failed).

We should balance in resume. Once that fails suspend is not called on
a later suspend path, but resume I believe can be called again.
Thus we'd get an extra resume.

If we happen to get a failure in the resume just before a remove, then
indeed we'll get an underflow.  I'm not that bothered about pretty
handling for that failure path.  IIRC it's not fatal, we just get
some error prints from the regulator framework.

Things get messier for runtime pm, but here it's suspend and resume
only.

Jonathan






