Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692552;
	b=zIa7ebyQPyH1TXMyy4fMZMydVjV0H/je7l8sFBO6sX5iw8nOKTxg65eqQZO17mqbcO++
	 V0vohF6rU9F6wzkEw7z61o4Wf3nJXjzFnprZFInONfLLh1JHPfiPOxO+kHKSlnWInVXRB
	 I0sKpaW0Dlox/nDPu/tW9fH+oIGxquuetxe1MPxzONYld21z5bJ6weKOFL/NWIOPYvGKI
	 fkI+35cllcmmghf8O+aeaw43bai8G2H4FeDT0feX1mqpUghRnTbzwVe2x+eXtoRCsZ0T8
	 51xEwPn+5zrAldN5l/ODFZgE78LafgL0AK1WzLJCfGNmZ3QT8WNRu8Ue+wuM0b57icw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692552;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j9bsx0jKYn5FUKBxGuNcHa281fbhZxGmCjfj3HrOROc=;
	b=Twt98sKofLQImcKf6xgMt2dIPe7hUpUUxk+XKOV0/p+0IMGqV12QTgB4jHn8VQ1KkqGP
	 +gNWuHu3FEiCnDyQ7Nu3kILz6T+24QhmFLx5kndJMtwK4FeohsM5EhHjKeEQYrQfYw36J
	 7tHpYs5SmcpSQOcyLbnUBrb1CROUpRXVXOLseQZDEnHBltY30NlbuicBG/xOyC5VeLzDp
	 wm+34vauVqnmQng1/FisRnNi8VQ13NdhzVdeW5mWq7g0tPgbNRtLbVk/Tcevq+eJfNjXb
	 jKGlSwA6CsIi75DcnDHWL971vpDs/sSHhueRoPcNEvlQ36RsoiONHe3+7liIQITsOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ELsdW1/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012B5606A31D;
	Tue,  8 Dec 2026 01:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELsdW1/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0021F0092B;
	Tue,  8 Dec 2026 01:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692551;
	bh=j9bsx0jKYn5FUKBxGuNcHa281fbhZxGmCjfj3HrOROc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ELsdW1/M4J4nImLO59i7vQjPQUruJySd4VEcmD4ZCViUpb97y5Xar5bkhgsUkPR3v
	 M5xZFHFujko60UBdaDbqb3S+3paHFT83nCQiuRPE6JC/seJAG0xADPYIyjtVmjsd0X
	 L6AshBpfSgAOW2OG7FtTPAi3UICWvoj+jFJe6YGDoVBMNwpQEViQf9L2MXpZQbWwsV
	 gKU0Ufp6FCaFlWlUNfFhYLZGHUhXimE0uIiP4jGTM9qNam9AsSTIXw6kGGIdqUTUuv
	 zs5PSnqTjz9GoBmuaB59ij1zc6kOAOUUWXoC16ZMavZ+3rbgY3hrnSCy9Lt3YBYeOl
	 hjTN4Foz66AHA==
Date: Tue, 8 Dec 2026 01:15:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Matti Vaittinen
 <matti.vaittinen@fi.rohmeurope.com>, Matti Vaittinen
 <matti.vaittinen@linux.dev>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kim Seer Paller
 <kimseer.paller@analog.com>, Ariana Lazar <ariana.lazar@microchip.com>,
 Rodrigo Alencar <rodrigo.alencar@analog.com>, Joshua Crofts
 <joshua.crofts1@gmail.com>, Janani Sunil <janani.sunil@analog.com>, Alexis
 Czezar Torreno <alexisczezar.torreno@analog.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
Message-ID: <20261208011545.63dfb548@jic23-hlaptop>
In-Reply-To: <e6077e77-1fce-4316-8704-06fb04a84071@gmail.com>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
	<02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
	<axaU_7h35oD_UNG_@ashevche-desk.local>
	<297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
	<axahl_Ad1Ren2Ytz@ashevche-desk.local>
	<e6077e77-1fce-4316-8704-06fb04a84071@gmail.com>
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

On Mon, 7 Dec 2026 14:29:12 +0200
Matti Vaittinen <mazziesaccount@gmail.com> wrote:

> On 07/12/2026 14:07, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 01:48:08PM +0200, Matti Vaittinen wrote:  
> >> On 07/12/2026 13:14, Andy Shevchenko wrote:  
> >>> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:  
> > 
> > ...
> >   
> >>>>    config BD79703
> >>>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
> >>>> +	tristate "ROHM Semiconductor BD797xx DAC driver"  
> >>>
> >>> This...
> >>>  
> >>>> - * BD79703 ROHM Digital to Analog converter
> >>>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.  
> >>>
> >>> ...this...
> >>>  
> >>>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
> >>>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");  
> >>>
> >>> ...and this have three (!) different texts. Please, unify to have
> >>> the same or very similar one.  
> >>
> >> I suppose I can do this, although my personal opinion is that this is again
> >> a _very_ silly requirement. I am wondering what artificial problem this
> >> solves...  
> > 
> > It solves these:
> > - whenever we change one text, we may see that there is another that most
> > likely needs an update
> > - grep on the tristate makes it easier to find the driver without parsing
> > Makefile
> > - the same information in the `modinfo` makes user easily to see if the
> > module at the config is the same that is mentioned in the module description.  
> 
> Thanks for the explanation. I don't think I agree with the first bullet 
> though.
> 
> For the second one, I think it is valid to some extent. I am not at all 
> worried that people seeing:
> 
> tristate "ROHM Semiconductor BD797xx DAC driver"

FWIW  I really don't like wild cards. They'd be fine if device manufacturers
didn't love to name new devices in the middle of what felt like a reasonably
well defined range.

Strong preference for a real part number and then weasel words like
'and similar'.

> 
> and
> 
> Driver for the ROHM BD79703 and similar Digital to Analog converters.
> 
> or
> 
> Driver for ROHM BD79703 DAC et al.


