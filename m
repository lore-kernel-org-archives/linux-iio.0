Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431824;
	b=sufU0zzzs8UlWRQR0Vb87ItEySBiF8fPVlNV5vOkmImbn3lhk7Fe0jKiagHsl7jjPpn3
	 Pk/3m5ABtScD+4bbIYAjEYg16F+mD5YpUvoQ45rkRtNQzBeaiXIxEL7yqZfG6Todg+lnW
	 mYMk1QXRfjdKcg+2obXYyzfG7E/XsG+pzs8ciKi0U52++nmpvcFFFVkxgJ6GYpkjtGhfX
	 3b8V82btTw1LAnbi1uuwRxy446f9fDzQLLQnPvMHHVZa7KObcF8mHovJkEAjR+augvKM+
	 nkZHWn3HdYfxVFlaVxdmqrX6UBpOr5ZGS2Dqi0sMNzx2uAxIsNekR3BhVnTOugcas8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431824;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tpuRNEkne26rdeZPWxM/0YqELg/GK1JUciTgfComNhg=;
	b=AvA9Utv7kstd16TfxJQ0Zu/WksSOUeqKa/cHhMYE0USnIbiwV44GPgtg9pAG4SAmj80R
	 k5RgBVNZAzZMORM/hgDVZgADM/4D87CEPKc+89pIZLWSR2hFfyZk67AUbJRZ48DIwENOo
	 S8qOrOUDseUOeyEIFJZ/riFZ6lH92m5fpVJm8BO1pMt+TjRy9fQolfGLaVnqpRg3f/B8K
	 GAJzKQu612xnT/tYOvXq0IQNzXUtaKuVww0HsiC2dT/hbnUCuFll0TkxyTT1ZcMGZNuYF
	 /bgGjxDl+RC5rAntpdSVcPZbPCn9vQJc2JIIsNoZrt9iC+itIN/DoariKqKALMOEeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmX8dIUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A18606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 00:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmX8dIUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED901F0092B;
	Sat,  5 Dec 2026 00:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431824;
	bh=tpuRNEkne26rdeZPWxM/0YqELg/GK1JUciTgfComNhg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VmX8dIUU6e3T08K/vtEA/g6XSiSB9NtjjQuISWHrCxA99KuCTJXydlZZX7E/MBpEp
	 JLdfdEfGc5Ml+Y+OuACsrzPGtvmnho5v77z901z6CxusfcCiJOjc+XE0q9DIm2mAU6
	 8ZN4h/khptNeWAbpVELkGdvoW1LUigdaTWHmjd6lVjtnkBfREWa3QJKzelV/FgY2hZ
	 X0r0WliplL4CtcWYtOFRPt9iTjc7V4/f8cls3vZ/qR7ev8Z7NSiLjKRG9SvKqtEJ+2
	 1Fe/RX22MJ0HliGi719udkPPehQe6NTe5HOMcnpegNGtD1nxsPWWgTrTD1xY5sVjCk
	 jNKJsjgddEeFQ==
Date: Sat, 5 Dec 2026 00:50:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: He Xin <hexin@hexin.host>, linux-iio@vger.kernel.org, Michael Hennerich
 <Michael.Hennerich@analog.com>, Puranjay Mohan <puranjay@kernel.org>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, Ramona Gradinariu
 <ramona.gradinariu@analog.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 00/18] iio: accel: add mount matrix support to 18
 accelerometer drivers
Message-ID: <20261205005019.1a2f8b05@jic23-hlaptop>
In-Reply-To: <axKva2BMMGLJwnHv@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
	<aw6hFoXfVr_Up1ab@ashevche-desk.local>
	<6F2085CE7673A4FC+586dfd8f-33be-481d-933f-7400b20fb9d2@hexin.host>
	<axFARwOfqH7fq864@ashevche-desk.local>
	<05762C6E94144930+3fe25162-a8b4-4336-9d6b-478f3430caa4@hexin.host>
	<axKva2BMMGLJwnHv@ashevche-desk.local>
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

On Fri, 4 Dec 2026 14:17:47 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Thu, Dec 03, 2026 at 10:46:47PM +0800, He Xin wrote:
> >   
> > > The question implied was that: Is that firmware already in the wild?  
> > 
> > Yes, a lot of equipment had already been shipped before I took over.  
> 
> You should have mentioned that in the cover letter.
> It's unclear what sensors are shipped with that property in _DSD.
> Please, provide a list in the cover letter as well (ideally with the reference
> to the actual HW on the market).

Given that is out there and that it might take a while to settle on
a core solution, would you mind breaking out that one patch
on its own. Let's get that upstream with a nice clear description
of why it is unusual.  Then we are under less time pressure to deal
with the more general case!

Thanks

Jonathan

> 

