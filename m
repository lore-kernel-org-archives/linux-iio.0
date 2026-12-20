Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782410;
	b=MOZLhhG4BQOkuOJvO/ocxFhjifWT27M9d7+Vp69YfkaCoLvlJy+wVl5DkTpLS6YLCkmk
	 ur8RJvtsBj7PSfW+rJ00ItSKkUXvnKGcOIWCUkIWTgZ39H3AW6wLf1O6XJHKCGQWfg0PC
	 0TINRKfyQf83osr0HcUKgsCTe2B55MoJMPYbzPKLdnBFu59SnjfwcdNTcjPhdsKguBzO0
	 9Th49NKZTatiK/lfhTC3tCPM37xIwTbaYG4XKKMGJ2VlthGxeGXurii266zWB8P7sKnne
	 BYlqtdgHVE+h7POI0cwxXqKeQ2BuYbaz7dqqXevqc7jX+xrmXFab0q2xOmaMl3AXAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=quHC1b5fVqxz6iUHfBZvJMSkxItPlwvxrOLNGqn6M5Y=;
	b=cx0kZ7OIVebJglIc3uOy7JYPXuPUfCahd4RWpo29wuhoC9FXCQ2I4KUQcO3pVlNCUfkZ
	 wF/srOpuYWCjStw2w9GWkOWYwav1TYgYCYnDa54WqZHwuF/SpnzMTds4xZdLqnQKdX6b1
	 1CBTgylVsrl5f3XPS4IJBp+sG8jUqqyPwAyS+PyZTZFcMC6QTB4tMge791ICBzY2brqyO
	 4hzxHIWVlcJQVDUV5NpEBXbNv7CUGqDtsxTMVF/IcM6SCJ+/gwD5QBH9673XS38MFJ+R0
	 t0Nx02rcJ6+KckHpge4X2y83dKZq7JaVUUGoFl8mVRn+X8A/m1AYzYfKmkNvyJQsBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ad/gg6VA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F15C606A337;
	Sun, 20 Dec 2026 16:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad/gg6VA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E14941F000D9;
	Sun, 20 Dec 2026 16:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782409;
	bh=quHC1b5fVqxz6iUHfBZvJMSkxItPlwvxrOLNGqn6M5Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ad/gg6VADgj0kFyXiywwpLm1GjHrfx0iWPalYIQNgLMJdZnCBpUTP7WaCDtt2KbqT
	 f/PjgyOWgsHT0PFtUGsveV6xmxDKnMR9pBRWV2pz1BUFUjo7Xw2bzDCWM7gl6iyL7+
	 QzCHNNBdQU+Jw+45YhucWXG/OSf9NYf8VZ9ptVbUKROlIhg/Fr2gJlodfrFt1VGe54
	 JcOhKcvbi1j4BhEMSN9Ephsg5Ln3aLtrNIgkVIPGiXZ/qV/GuMyto8eEJzj+26sNsP
	 RqEVp3Ky2G7WYik79+mXHSinudsYl/ZCRmJpf43LR5Cz8pGgRcQ5P25y1FNM1On6Np
	 QKthtu+h1h6Sw==
Date: Sun, 20 Dec 2026 15:59:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Janani Sunil <janani.sunil@analog.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor
 Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 19/21] iio: adc: ad4170-4: List supported devices in
 Kconfig
Message-ID: <20261220155958.2a76ee67@jic23-hlaptop>
In-Reply-To: <ayWqQQwZUn05HbgQ@ashevche-desk.local>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-19-8c0cc98464b5@analog.com>
	<ayWqQQwZUn05HbgQ@ashevche-desk.local>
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

On Fri, 18 Dec 2026 23:48:49 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 18, 2026 at 04:10:39PM +0100, Janani Sunil wrote:
> > List the AD4170-4, AD4190-4 and AD4195-4 on separate lines in the help
> > text so it reflects the devices supported by the driver.  
> 
> ...
> 
> >  	help
> > -	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
> > -	  to digital converters (ADC).
> > +	  This driver supports the following Analog Devices SPI ADCs.  
> 
> Why not leave the full spelling of ADC? This is a help text for any
> kind of users, not everybody knows or remembers by heard ADC acronym
> (yes, even if we are in ADC folder :-).
I put it back whilst applying.

Applied.
> 
> > +	    - AD4170-4
> > +	    - AD4190-4
> > +	    - AD4195-4
> >  
> >  	  To compile this driver as a module, choose M here: the module will be
> >  	  called ad4170-4.  
> 
> ...
> 
> Shouldn't Kconfig be updated immediately when support is added?

> 

