Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383133;
	b=MNV8URbDfqC2A4k0TLrb5WSgLaB1PBs35cZBIEuDepytK4n1b7ce47+lv3awtB+ynnEt
	 Hv0oo780CEhdPJ+2AjnBm3opZD9hRWaXyly+AvnkXpUJRuReoczc8jPICDLHw2hnkycsK
	 nX55UIrPP3r88xwTG4aAAUIlZyvgfO4cWmVHeAMe8z8fCzduLXGHmjVO4m9voDQGRUcR/
	 sagGYrc1SFLlPB8hveclu1NoOXqOdhh89AF2/YNOajFRJ7V1m/xTwRmHrC9WyGf0Y0kco
	 ihLTuNlug4pHtXkhFtJZqwTPTy4TDQcYOziaHDzLdeAv1qncxmiXtzwZ/fJc54ONJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BQqFg9mK1OU/Or+jAQ+STVlG2jwypKJg2iGcIHglQwo=;
	b=Kj4b26sDQb0HwhBpLLF6ULx/P0y1Gu9HMCvF5Ke1ToANszyqjdxBCSgPeh6PWq5jDE+c
	 tdMNNTN4ldiPktarG9ZGTPUvkdbNgEgr1UFpPI3PMtrkwJRxu/iG9hHbZnXWndzeSZc1f
	 y7vZY4LQaieZgbLG4gIZLV/0dC6G897fsCXDQxiptGp25FV8dhfs8m4nJR0ELLaj0NIHh
	 yupnSY3nn6m5lp+yBxyXJnGHUWjxP7CPNp+TO0dItXEwrqVbZ7zDsnieh6lnJrqu2MDnv
	 FG/uhgaY1kDNPH9vTPbHLqtarprt/fYDD896p5Uqcy2juHKBBSg3W28ds1Ke/GUX4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFw6ysHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB8C606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFw6ysHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BDCF1F01566;
	Wed, 16 Dec 2026 01:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383133;
	bh=BQqFg9mK1OU/Or+jAQ+STVlG2jwypKJg2iGcIHglQwo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oFw6ysHEYt3KGZPtfFLdujlFKjCvw7esjVbMozj4CYIeZk0lKMy5Wq8XBnerpNaFT
	 Pw9y1pZmyRbG4VGlvKnmTZd5ujV+2JSHH6QRpr/IsenNzY+uD74qt/ro50ePeYk+lj
	 MGOj4Kt9HyiK6Fr31QeQXhGV5O63eKiVBDbeMKc+3R+zVnD4buxN7rT86fnre+acO/
	 XmsbXw20d10fsLIAkva2nRYqxBekogj/8f3DMHnWma2sP8Qw5jea3MNOmzFP7iJLY5
	 yAqjrDm4Pbe51EpXfUJbHnD8eioxPOfKeBXc65mu/FIWjZWz6u3LDUyFkr0SAhkEIK
	 Y+YvcAgubiCnw==
Date: Wed, 16 Dec 2026 01:05:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Kurt Borja" <kuurtb@gmail.com>
Cc: "David Lechner (TI)" <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>,
 <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: only set MUX for voltage channels
Message-ID: <20261216010530.7ba48480@jic23-hlaptop>
In-Reply-To: <DNKWPVTQF1S7.2OSTZDONIFNZ@gmail.com>
References: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
	<DNKWPVTQF1S7.2OSTZDONIFNZ@gmail.com>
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

On Mon, 14 Dec 2026 22:14:57 -0300
"Kurt Borja" <kuurtb@gmail.com> wrote:

> On Thu Dec 10, 2026 at 8:01 PM -03, David Lechner (TI) wrote:
> > Leave the MUX field at 0 when reading the temperature sensor.
> >
> > The MUX field was set from the scan index, which is 8 for the temperature
> > channel and does not fit in the 3-bit field. FIELD_PREP() masked it to 0,
> > so the chip got a valid value, but only by accident. TS_MODE selects the
> > temperature sensor instead of the input mux, so set one or the other in a
> > helper shared by single-shot and buffered reads.
> >
> > Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>  
> 
> Reviewed-by: Kurt Borja <kuurtb@gmail.com>
Added. Thanks,
