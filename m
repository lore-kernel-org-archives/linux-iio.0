Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518511;
	b=QYEa5ji1hCzCDr9d+fC6nfIpsus9Z3N+TGAFtx7BTQw/FSQIWanOVjmp+Aghuq64SoT7
	 NdwF2wBtUovmWZAOsxW61KsBPpCDsuHYEusbRL8jVgieaRlNkF1f0CDLliDG0iNUOIZDc
	 sXcJ2ZdbjEd+acnROgpQy6ISZD95774NV2oi6ljdDBT6Bd7FDHnt6lJFZBIeOZbFcdmnl
	 KC0JjYuetOnwjOp/c51r3n6pHZJFvhJD1GTTqMx2TmcPtFIYtyO+DZZgNSgbJNX47VaLR
	 IfnlMMtKSj+c04FbRc0GY11oG6sY2uGVxCvp7g57+VX1k2DtNdH5yEYB28oDTLnHdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DqznTVcRTBuF7UZFkT356xSixdNVurHIpObSZiNMoVc=;
	b=NaCCIdScX8EYB4PUjIZJA9ZoKk6XyIUOAbJu7MN+4u+Fgb5CtGk5OE2kl3+0t4hPsQlG
	 E862Cu6I2zG4U0+W/y+eaA3sfJIcpI6KWIWriLDtoTaQNi1LiHHSagA75bXHMWcsRZ9lu
	 Dj6F1IcRTKAAu6mAAIhc4IMCYTPyejKEReVrOGWCxLXhggoJ1aAFjCeoBHu63zHaIH3CN
	 VhEC2Pq7gprmoXbXOc8XuNVhpRoBNQZ0NLds0LheAIx10kYloX8Qm1k+TY9sHrO6v6Bhd
	 hCVCnRPhlMiZbLJ2AICd2N7P58KK4EcMEy8Hizi3nxIJ3FwQOSMXl+I7cDhVSh+387w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvK6gGHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3368E606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 00:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvK6gGHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776531F0092B;
	Sun,  6 Dec 2026 00:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796518511;
	bh=DqznTVcRTBuF7UZFkT356xSixdNVurHIpObSZiNMoVc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lvK6gGHL5pJdFvuD4k6ZXN9yrz/B70iQh2IwcuSJJvR7EgyymwWA6ZjPDrzn0TEl3
	 o7d5OcsHso3dtJTKKr5OytVmH+vNzcLy1eTNmX1kyjTPZsuIn1jYAjRotBmyLBHTx+
	 m1ZUwFYu2ilqkCuaIe+EpRzjK1NYFlXIb6vFN2DeBtAy0sCtgkZvQttom2RN/Vb63D
	 YI1eDTKmiw2oMesEr4i5wqFXe1SukbBqHGhwu/vSqhczZ2sSSDqO8sNGBqAygcN5uB
	 nEZwvBNv9zFZVtELknwJch3biD7Qf5blF2bPPg6c0yjqDXNWgOoOOs3Q4Nym+RaoYb
	 hNO3bKv7FnQCA==
Date: Sun, 6 Dec 2026 00:55:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Maoyi
 Xie <maoyixie.tju@gmail.com>, Andrea Merello <andrea.merello@iit.it>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: imu: bno055: Fix reset pin operation
Message-ID: <20261206005505.7dd3ee3c@jic23-hlaptop>
In-Reply-To: <87se0ds4g1.fsf@henneberg-systemdesign.com>
References: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
	<20261204092525.690676-1-kapoorarnav43@gmail.com>
	<87se0ds4g1.fsf@henneberg-systemdesign.com>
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

On Fri, 04 Dec 2026 11:52:46 +0100
Jochen Henneberg <jh@henneberg-systemdesign.com> wrote:

> Thanks for the quick feedback,
> 
> > On Fri, Dec 04, 2026 at 09:48:43AM +0100, Jochen Henneberg wrote:  
> >> The reset input is low-active and this is how the dt bindings example
> >> configures it. However, the driver code treats it as high-active
> >> because the gpio functions set the logical state not the physical
> >> state.
> >>
> >> Instead of using the gpio the driver now probes for a reset
> >> controller.  
> >
> > Thanks for the respin. The logic looks right to me now: reset-gpio
> > requests the line asserted, probe deasserts it after 5-10 ms, and
> > bno055_system_reset() asserts then deasserts. It applies to
> > iio/testing, and checkpatch --strict and a W=1 build are clean.
> >
> > Some comments:
> >
> > - The DT still describes the line as reset-gpios, so it now only works
> >   when CONFIG_RESET_GPIO is enabled (see my reply to your question on
> >   v1). Please say that in the commit message. It would also help to
> >   say why the driver switches to the reset API (Andy's request) rather
> >   than only flipping the values.  
> 
> Would it make sense to also leave a note in the bindings description
> that the gpio is used by a reset controller? Because then it's obvious
> that a reference to a reset controller would also work. Or maybe add
> such an example to the bindings?

I think this one is common enough that we typically don't call it out.

> 
> >
> > - Fixes: and stable. The reset-gpio driver only exists since v6.9
> >   (cee544a40e44), but the bno055 driver is in v6.1. If this goes to
> >   6.1 or 6.6 stable as is, the reset is silently lost there. One option
> >   is a 2-patch series: your v1 polarity fix with the Fixes: tag first,
> >   then the conversion to the reset API without it. Jonathan may prefer
> >   something else, though.  
> 
> Will wait for further feedback then.

What normally happens in cases like this is we add a comment to the
Cc: stable@vger.kernel.org # Requires different solution before 6.9

General rule is don't bother expending too much effort to make a fix
easy to backport if it has impact on how we fix it today.  Just do
a separate patch to backport if we need it.  If you don't care, not
your problem to do that though!

> 
> >  
> >> +#include <linux/reset.h>
> >>  #include <linux/module.h>  
> >
> > Please keep the includes sorted: this goes after linux/regmap.h.
> >  
> >> +	else if (!priv->reset)
> >> + dev_info(dev, "No reset controller, fallback to reset
> >> register\n");
> >> +	else
> >> +		dev_info(dev, "Using reset controller\n");  
> >
> > I'd drop these two messages (or make them dev_dbg()). The driver
> > already warns when there is no usable reset method at all, and
> > otherwise a successful probe shouldn't need to print anything.  
> 
> I prepared the requested changes for the next version. I dropped the
> messages, I wanted to remove them anyway, just used them to get an
> explicit feedback during testing.
> 
> Regards
> -Jochen

