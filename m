Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909565;
	b=RxITphYRrQtju1GquPP4Gt6TmmRGR1/9Mqf1SEPM1eK8s8rhvow9TdZu2e3VCvUZcTw0
	 WPs5LnUlcwQqiPLNf56tysf2daRAQPz+01zJNwrhetG5c1U2ca/9rY37vtvbDtyR0gnn3
	 aB1GYOJr4m9VI207Mg9Z7gX6uofiYrKw5odHVOYsgrwsgI+9DUNOq7y5REgLntxxoKtYT
	 NCVvgz0nfsNyxNmpamWWwKF594ZXBJZ32SaHpU5XZofggczy3hzmsKXSXc8nsrrKfyCUK
	 aBPJs0+z/MgYXB6cmpZYfQQKEQR3/w+UyHr6+/iyUK4TcnRUUenG7G2N2GcOmGM7g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jaIvQ2+zAURh9JoNszZfcyT0WZcaPVRY7yIRSW0gQ4I=;
	b=zdDDDepVs9bHdIwbKx/Cc7bcb23mL8/RAvU18fNTrK5qW9RJjRgZ5qnMBWZmYYOU/VUC
	 f9kMK25OjlmN1dUQYDlRyAWw9PLDwC0FieEIwrI4cFKvYtJ4y/xzEJoyFPi4dOY+K5/U8
	 ejFOmEU30RZpw8oB+hAFfZOFPnQVsQifQ77wavUxXJ41bNSBSQ/7gD15bIrgrYCIy/Wel
	 sQsLhfGZcyUrl9Cz+fKf+AVT0BOjvSa4UDavamh/T9tj6p4EHmmRaE8zhswmeLEY+0EdY
	 7FQQ7H2twks8eioTtighUlF35iavf4ZN9nHRD9bu5J+ims5WYObv8AdFS/3vWIDs19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oX3nGbML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569A3606A31C;
	Sat, 28 Nov 2026 23:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oX3nGbML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F601F000C1;
	Sat, 28 Nov 2026 23:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795909564;
	bh=jaIvQ2+zAURh9JoNszZfcyT0WZcaPVRY7yIRSW0gQ4I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oX3nGbML3jxI5kvkgVgUAKWBoXSbv8uAeLy3FHC78VUTdarfweSLvwfNI//24GUi9
	 gteih1K17C+XPOa20ZzNa7zby4wJdl0Rt0Inld58pX4eNnkr9TLhX7GVN0aCyYSkR3
	 mh49OlvBtTKi6RMu1GW1HZtRmPXgBmjbz19JegCVO9anOj7VkZ+uV+HK6SpdYgHD5I
	 KT9K7wuNq4h/MvCraRmg6ROlGTvwLjg/7QoYeuyhw/sUob7PXpZYnxNs4Chlg+TDyw
	 yhV4bgLatvDgqctcp6CjsDkolZCzq7Ei8MOWLuFFe9D9Q+zFVbjfoOTJyoM1nyg387
	 mhfq7v7nZAwgw==
Date: Sat, 28 Nov 2026 23:45:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/6] iio: proximity: sx9324: reject negative
 hysteresis values
Message-ID: <20261128234558.280961b6@jic23-hlaptop>
In-Reply-To: <awQg6X1ay0zyyyaf@ashevche-desk.local>
References: <20261122074649.239441-1-kapoorarnav43@gmail.com>
	<20261122074649.239441-4-kapoorarnav43@gmail.com>
	<awQgWmI3HmyqTcrS@ashevche-desk.local>
	<awQg6X1ay0zyyyaf@ashevche-desk.local>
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

On Mon, 23 Nov 2026 13:18:01 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Nov 23, 2026 at 01:15:42PM +0200, Andy Shevchenko wrote:
> > On Sun, Nov 22, 2026 at 01:16:43PM +0530, Arnav Kapoor wrote:  
> 
> ...
> 
> > >  static int sx9324_write_hysteresis(struct sx_common_data *data,
> > >  				   const struct iio_chan_spec *chan, int _val)
> > >  {
> > > -	unsigned int hyst, val = _val;
> > > +	unsigned int hyst, val;
> > >  	int ret, pthresh;
> > >  
> > > +	if (_val < 0)
> > > +		return -EINVAL;
> > > +
> > > +	val = _val;  
> > 
> > You can validate assigned value instead as there are no side-effects.
> > But while I wrote it, I have noticed that there is actually one, we
> > modify the sign of the value. With that in mind maybe better to have
> > 
> > 	/*
> > 	 * Assume only positive input, negative, after conversion to unsigned
> > 	 * is unsupported. // or something like this
> > 	 */
> > 	val = _val;
> > 	if (val > INT_MAX)
> > 		return -EINVAL;  
> 
> On the second thought, the original < 0 check might be cleaner... Dunno.
> Jonathan, what do you think?
I think the < 0 is indeed cleaner. Hopefully that is what is in v3!

This series lost under my usual approach of working backwards through
my inbox whenever I get time to do IIO review!  Sorry for delay.
> 

