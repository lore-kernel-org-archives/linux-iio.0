Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795895674;
	b=ZeSameiDxhBMipPVTAWmdB802e+dUaTHYtCVyRmxCFLWFMmpJT21NotQm7N29AWXFPn2
	 i34jf2zBPlBJUJJbKl4JUrQ4Zh7t3euTmBtwKz03bXbV66c0AX/R91DE4RsnmlT5QH9k6
	 KNIjs7tY2m7Xg8RG6QOjDOV25R4PF856sZuvyRK0Yil2NYb01yS5hO2MsW9Y5mgtJSwYU
	 brX+UEReudC5BuajDPUO2svEK4hCjwnWW7O1UXi39F5auL1Z3gbJN1z4D0/XJv84pG1sJ
	 Z9XFVONJYrwE6zF+KDzNS7mO4um8+dVd3a0roK1t9R37TSIeCAyJXKTD5tRTnDGe+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E/Z7vLOiulS1AOlrjslz9Tbw3PQWl8nplq6RRoM9Ev0=;
	b=Bz9FNaj/jzb9DgvGhitqNytTcs9Vix8IlBZepKaM4tF6CRKC0OtVP2EXFU+be8QfJWac
	 NQV7jtjlzjv0UJXYxpUfqnxre0XxwJQZwDaVlRE32FkzGXrmNRYzPDg2SVmJhE4c4sOSR
	 YKRK8pA7gPjueoPPuDUTy+2QRyXFj32lDGIsP8KYVxf9ZMvJnNA4IX7qA4GHu6IxznJ/I
	 Go/rXV5L+/XlGRuuGgJYy9lgBeg/f5dwAlvaZpbIOK7RVIgSQVUIinSIHtt2xtfPnpHRY
	 f3wgmxzmYBfyGQ/9p+jXObhvFcU4SzWvMzntSq6KKZNIdIix78DiI0PnpbpRCsr8aeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROE97GQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF913606A31C;
	Sat, 28 Nov 2026 19:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROE97GQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05261F00893;
	Sat, 28 Nov 2026 19:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795895673;
	bh=E/Z7vLOiulS1AOlrjslz9Tbw3PQWl8nplq6RRoM9Ev0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ROE97GQU1j5JTt4/VTxrcPxfYHA//SL+Ix0A+8fsURcrmrxJskiB3egVPkHdVGZ3K
	 zQ7bOMT+7vZZzs6FQ7jCDCldkmfIpu94IFZccSJ7wB+Dqs9H3t0czOrltPWWjhuX7r
	 G/bFmXUBldPHzhVN+yA7AaF32BSZ2HIihjfj4N0jDAPAb2/+Zy448viuapb3C2HXsu
	 x7CTgdwSXvAm+eQWZFCwL9n3HRS2j5nVmWwmOo21rsTRG/Xbyuvgi0eeR1FJG8QTCD
	 QF6N2Bh7zIRKlBmNnvSEb0WCBG/EN+z6xUrTEAv3AokBZj2Urj6WC/MhwbALU4BVCq
	 5KSOx7YAvXyiA==
Date: Sat, 28 Nov 2026 19:54:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: Gerard Marull-Paretas <gerard@teslabs.com>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, <robh@kernel.org>, <conor+dt@kernel.org>,
 <mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <andy@kernel.org>,
 <krzk+dt@kernel.org>
Subject: Re: [PATCH 0/2] iio: adc: stm32: describe the STM32H7 temperature
 sensor calibration
Message-ID: <20261128195430.4560b9ff@jic23-hlaptop>
In-Reply-To: <40e3077d-8562-4340-804a-43691b62a9cb@foss.st.com>
References: <20261124202220.23721-1-gerard@teslabs.com>
	<89f43760-01c7-43e8-9682-b7363ffc931f@foss.st.com>
	<20261125135500.5306-1-gerard@teslabs.com>
	<40e3077d-8562-4340-804a-43691b62a9cb@foss.st.com>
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

On Wed, 25 Nov 2026 17:13:35 +0100
Fabrice Gasnier <fabrice.gasnier@foss.st.com> wrote:

> On 11/25/26 14:55, Gerard Marull-Paretas wrote:
> > On 11/25/26 13:56, Fabrice Gasnier wrote:  
> >> The DT is deprecated and are going to be removed [1].
> >>
> >> [1] https://lore.kernel.org/linux-arm-kernel/2afd5f78-0174-4955-8c1b-be18aea3800b@app.fastmail.com/
> >>
> >> So I'm not sure the dt-bindings update is useful.  
> > 
> > Hi Fabrice,
> > 
> > Thanks, I wasn't aware of the removal. I'll drop the dtsi patch then.
> > 
> > The binding itself stays, as it covers the STM32MP1 ADCs too, and it is  
> 
> Hi Gerard,
> 
> Yes,
> 
> Well, on STM32MP1x, there's a dedicated "Digital temperature sensor (DTS)", used
> in Linux for thermal protection. Hence the ADC based temperature sensor has not
> been pushed/supported here, as ADCs are usually kept for other usage. I don't know
> of usage for it in Linux currently, I think it's quite unlikely.
> 
> That why I wonder on this is useful or not, w.r.t. stm32h7 dts removal.
> 
> > used outside Linux: PebbleOS describes the STM32H747 with it, so the  
> 
> I don't know PebbleOS. Just for my own understanding, I guess you're using kernel dt-bindings
> to validate the external h7 dts ?
> 
> > temperature sensor calibration cells would still be useful there. Would
> > you be fine taking patch 1 alone? If so I'll send a v2 with just the
> > binding.  
> 
> The binding (patch 1) seems correct to me, also regarding STM32MP1x.
> Just as mentioned above, I think it's unlikely going to be used here.
> 
> I hope others can comment, on taking patch 1 ?
> 
I'm fine with carrying that. Perhaps a little bit more info from this
discussion is useful though.  So send a v2 with just that and the additional
background and we'll see what dt maintainers think.

Jonathan

> Best Regards,
> Fabrice
> 
> > 
> > Best regards,
> > Gerard  
> 
> 

