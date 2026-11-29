Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912866;
	b=izke/UcDw6FhBwcj91PSfwg9GQCyrtYEcsTv84iDEtkzHSyTSuDWBl6mKk/LSTbSR0ib
	 ZEBZDw/yVNAAcaEebz7Z7mhhYJnmwsSvtAK4wJlT/WEKijPnjLaMDR0VUoYwc20gDz3cb
	 p/lKq65sfaoWGfdPTIEB7V/V+njjQ1iTOqgsxxKCJ5/lH0oNadkCg/4ftSe3+bJEpwSjx
	 jzOWPVLGaIT6nn5XK5rBZA7dwFQYec7rR3/EYv9CdD3RXc5stWiJLALJG3mzFUVf0rYYV
	 fweP1HocOj41nCdVAbSzvl6cw+jvoFFDVfjvy2KbzeTw5h9yKJltpISNxrD7waVZ3yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IoKkyh1DYSw8OZv6Bn3GPnHthamo8QozO9AYlSoKQ44=;
	b=UwO6BdYwznqgUAbRTHWR2nSjBSDxAnU3a3KDbcI0W+v2xwSEneGxZ9vXc/ioHpxXXVWC
	 S1dviVqX60EOen0oIChcV3QasrVkZJf4K0TD5qiLGeGkmzO/NVp1/kzVkc8yaQq66/Z3F
	 BDKN4H3Bn5G4JwgQkW7Xnbk22Lg6l6FAQlp+Sqn+kTy2T1LJxc5VWd0iB5wOcEzABwzr8
	 NjD/zX/eAbquTMZQWsYbDSPo541NfVx63cq9YdwMWs+07pV0DQtiO1KqZKs/cnGgGfeGn
	 gRs0DC8h94yTjCROlk7WwLQJlzgBTMFNwuhTuzEx61ORysAkq5Do45qG+3bNHbmQLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGnrHTvt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374B8606A31C;
	Sun, 29 Nov 2026 00:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGnrHTvt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66CB1F00896;
	Sun, 29 Nov 2026 00:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795912865;
	bh=IoKkyh1DYSw8OZv6Bn3GPnHthamo8QozO9AYlSoKQ44=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cGnrHTvt8CKW1ElQd9zu4/DA7NEUj2Z/IT+eZZZ4weEctySeTd+BmnYVFjZnxve8W
	 ywnJ4adSFPX/hQBe8haxoCyQbAbGNmw8ZC9nmIPwKq4W1nAZdCCfPGTzJXCDoMGHyQ
	 bBZym+WjTyF7WhNKzd2O5+F/7I7vrXl196BqyLa+0/BfVJY71xTnqO4PGncb8XYDzu
	 b/Ac2XpY82qtK07ZWjnBhaDJrC+OG2fl4sdwH0WSGXDwdiH/FUd5ty531crJyA16sU
	 hWmHQfoTHN9rpJpeq+ve83BNkLtSv8Pj5rM0sbwAGXMk2DKnajPqH1A9bo24XgqYwy
	 Pkn+mDRsr7WXA==
Date: Sun, 29 Nov 2026 00:40:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nicolae-Daniel Deaconescu <Nicolae-daniel.Deaconescu@analog.com>
Cc: Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <ukleinek@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob
 Herring <robh@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michael Hennerich <michael.hennerich@analog.com>, "Trevor Gamblin"
 <tgamblin@baylibre.com>, Joshua Crofts <crofts@kernel.org>, "Sergiu
 Cuciurean" <sergiu.cuciurean@analog.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-pwm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 6/6] iio: adc: ad7625: add LTC2387 and ADAQ2387x
 support
Message-ID: <20261129004058.07adfef8@jic23-hlaptop>
In-Reply-To: <20261123115346.33745-1-Nicolae-daniel.Deaconescu@analog.com>
References: <20261121234834.2f6cc9bf@jic23-hlaptop>
	<20261123115346.33745-1-Nicolae-daniel.Deaconescu@analog.com>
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

On Mon, 23 Nov 2026 13:53:46 +0200
Nicolae-Daniel Deaconescu <Nicolae-daniel.Deaconescu@analog.com> wrote:

> > > +	/* VS- of the ADAQ modules is left out if it is tied to ground. */
> > > +	ret = devm_regulator_get_enable_optional(dev, "vs-n");  
> > Does it hurt to just a non optional call here?  
> 
> regulator_get() prints "supply vs-n not found, using dummy regulator" at
> dev_warn() level. That would show on every probe if VS- is tied to ground.
> I'd keep the optional call so that case stays quiet, unless you prefer the
> warning.
Huh. That's irritating.  Ok. Then carry on with this.

> 
> Thanks,
> Daniel

