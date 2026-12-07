Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647355;
	b=fP2zvZdBB+aUPeNoQyQev+2iZbRdub0EYQ2SOR0i4Qa/VbHka5ko6o8LgxqDBm4gn235
	 WKyMumszZcT73cSEkg1UA7pTBbvzwl4ZgAPtUeyzyfcfpIKGgjvOORzMIUdBwhQXjh10P
	 KaOWWKah4dmEAtLep71eKs7Rvr/bCleRoIX5aCFRiQfbRGMNnC8vOGFCcghgPOORFKNv8
	 Fb4xdhm9htyZcRUwk4q4Y9xGBZdQPLj7sDNU4884m74Al0feD6kP2ocvI4hY6bJyG5SNK
	 Yyy+iYJHeDCd5/G1A8xAAwXWpnpWvbJbZ2jJVNWHKw4zeG8FPdc+EHVr6LBTx7Az2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
	b=fLORCqrJD6ar5tzcduNaWsnmd7DcmGRwnaRqiRYx0Clujl/01JVRMhAQVMfeoFBXjf1u
	 hGKO9HH9kmUkQf5YIoAoetNpdqHe6rfC09teBLS4b5A8esP4QSTCfD4wCU2sUDclXwYSb
	 5rw7etY25L4yke89O7+Rx5eedXzShgPHfWf65U672vUSVh5SKByTQyZXOWjOgSvKUpFkU
	 euCO0FFVgA28mmOl2nXFFGEO+Wh14DBwY7sAjwlDiV+kNrLsvTAljf/WCa18oyS6EI9y6
	 QTT+bS+uXV5hGLwOXMhuC6lGgRBApPCVYoR4xlDANgrr5KWJVBxyURpO3p6HSUhl1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68033606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 12:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68033606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+hzj1h+
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5273da69b9so393224266b.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 04:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647354; x=1797252154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=p+hzj1h+1Z8G/IoXWxspMJUU2W/4qN85CPN8FlLv9LreQ27sLr459bIfikzNi5q0Fk
         HhLoRyO23cIBgRF+xrgJcl/2JbKmCIEuU3aOhKpy1xpb2ul3J4MYzAO9JhhNpsx0dJ6J
         i4KvaarOA8G14m6W0OC9yXeqW0xEe+3wwkCRSkHXU33r683O8ZYXS6uxePnLToefr8Sl
         atlJajVeaNoyczlK1b5iM+f8j5gi84d2qjsCSUboyz+/Y8l8EDlAsUiExhVglZLC+SBT
         pJoeWghlrDNZIQGzoF/ahT/dxAEDx0mR+33uVG0JAMEVYXTFyIjwrVpWvLMjrtuaNDJQ
         BiWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647354; x=1797252154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMZxT6Lt5wQSWUe5zb7zxtfyYQATmj2CiZAyY5l0qQM=;
        b=MR7msJ5MFDJbuA4IjL4wx9/TBdsDBMpf0Hr3EPIGC5yO53APYwzFXcFC252FPmYhOw
         eVX7VDGbrtVE0mDOfVLYEviiyyHH3YJ7M9mc1D7IKAtfYaDX4aYXZUYfIoiTeEi0Ia7q
         Nk1Ji426emvEB5BbzJddLBCVh3RXZtLN4u/Ri143PI/Z5DwyxASchPfEvJaWBjxI52F0
         Bh/AIfyftmHXTVB2jUvmNpfefepo2nHB1v6UadWKPKEpYeluSlm+QXC6HQqucO/SDfvi
         u6ZV5WOh5jTRBOwslAN8XgiuvoSZ5EQOMeE5oFlI+OvlJsDwQDV6q4RxN8Ig8zd+WfzZ
         SzoQ==
X-Forwarded-Encrypted: i=1; AL+hErGi7AxdIZXTG2tIv2dAVINjDQgrdeslpQJdFa5+OQprcKPtJVquSYe8IQ2leCsNlvWrnrC3Opkffto=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zESEhUsYugnz8PaVd3uCn2+FW5g8SOCwj1gb06jLbYeI9buCm
	IEWkL8vLkW7XBeiCVp9FtP7RpVlD2yzEiEZm0gQs3jEL63oBLQeE+aYE
X-Gm-Gg: AZFdTZdHhDu2Nv7XbA8hDgI1DqT8dzlNR2cvMBIGe0R5+yFJVfAcEb4Y+qitTkBEYUM
	/RPJEtMji6WtqGoXUNEqUdcbjQXKFWNb+IvmJlFO48+y9TGf4eZ2KMGit6dUkD7FYbAl5NplGxj
	7+EobTT/k0cgKNHo3PBI4LW5gTWbarcW1wCUPV1epuIXlCh01J2GoJmEweZ3ABnAlqt0NX6BRjH
	5gIHV1Oui8kibWfMXxGGIep3nmXU+4o2qqvkT6IjDPqdq5iYXX6Sl3uznbeqY2HmDLqjeLPysnL
	f7vNa5Wj/I1xCoKT+4ES/E+BA+QriOkO/LEVAER5kEnp0IdN6iNLHulBxon6lGE3UlkELXk2aLd
	yxpn2fGdRryXv7/21aoocQCN1pa0F39CEEpwaJLZvHlrXLrpfU90tvJMhneVHUL/CDzYI/wbL+o
	jXGoHFFrHmbmi6Woc7ABIicG6fRylUrAfUEKw2XdxsSu3QjIoOwC9AW61dkvdiZXUM/JMRT/W4o
	ENGdex7c5z4drFKOgJNdoIvm5LY1KOoZqCUGrDUvKjcwhahObtFIxQwhfDEHlvtkgf9ku4ry9iO
	CZHK8ANsb9KTOS6wQ+z8ffwpQ5xSJlf6rK8wuWnncksJWvKy3rBgHvN4ZdAFwCQL
X-Received: by 2002:a17:906:595a:b0:c54:c9de:953c with SMTP id a640c23a62f3a-c54c9dea567mr275364666b.24.1796647353706;
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3fbc2asm424992266b.46.2026.12.07.04.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:42:33 -0800 (PST)
Date: Mon, 7 Dec 2026 12:42:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Janani Sunil
 <janani.sunil@analog.com>, Marcelo Schmitt <marcelo.schmitt@analog.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor Dooley
 <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <20261207124231.7ba72193@pumpkin>
In-Reply-To: <axZ_tQ6rH7UtdRm8@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-7-18578ab50524@analog.com>
	<axGjK6SiqLf3lzKd@ashevche-desk.local>
	<20261206201358.57b7a7c2@jic23-hlaptop>
	<axZ_tQ6rH7UtdRm8@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Mon, 7 Dec 2026 11:43:17 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Dec 06, 2026 at 08:13:58PM +0000, Jonathan Cameron wrote:
> > On Thu, 3 Dec 2026 19:13:15 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:  
> > > On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:  
> 
> ...
> 
> > > >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
> > > >  				   &tmp1);
> > > > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> > > > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > > > +			       32 * ad4170_sinc3_filt_fs_tbl[i]);    
> > > 
> > > A single line is okay in this case.
> > > 
> > > 		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);  
> > 
> > Sashiko calls out some issues with the patch description.
> > 
> > I also wonder if we can tweak mult_frac() to deal with 64 bit division?
> > Would be some fun __builtin_choose_expr stuff.
> > 
> > Not sure we need all the options, but some lazy LLM usage later
> > (this was more or less what I was thinking it might look like!)
> > 
> > /* n / d, using math64 helpers only when operands are wider than a long. */
> > #define __div_auto(n, d)						\
> > 	__builtin_choose_expr(						\
> > 		sizeof(n) <= sizeof(long) && sizeof(d) <= sizeof(long),	\
> > 		(n) / (d),						\
> > 	__builtin_choose_expr(is_signed_type(typeof(n)),		\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_s64((n), (d)),				\
> > 			div64_s64((n), (d))),				\
> > 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> > 			div_u64((n), (d)),				\
> > 			div64_u64((n), (d)))))
> > 
> > /*
> >  * mult_frac(x, n, d) - compute x * n / d without overflowing x * n,
> >  * safe for 64-bit operands (including a u64 divisor) on 32-bit arches.
> >  * Requires (d - 1) * n to fit in the type of x * n.
> >  */
> > #define mult_frac(x, n, d)						\
> > ({									\
> > 	typeof(x) __mf_x = (x);						\
> > 	typeof(n) __mf_n = (n);						\
> > 	typeof(d) __mf_d = (d);						\
> > 									\
> > 	typeof(__mf_x) __mf_q = __div_auto(__mf_x, __mf_d);		\
> > 	typeof(__mf_x) __mf_r = __mf_x - __mf_q * __mf_d;		\
> > 	__mf_q * __mf_n + __div_auto(__mf_r * __mf_n, __mf_d);		\
> > })  
> 
> We need David to take a look...

A quick look before lunch...
There isn't (usually) a big advantage in using __builtin_choose_expr().
The code for ?: is pretty much the same unless you need the type of
the result to differ.
That then lets you use statically_true() and check the compiler-known
ranges for the value rather then the limit for the type.

If you are calculating a 'sample rate' can the values ever be negative?

If not there is already a function that does 'a * b / c' for u64 types
with a u64 result (allowing for a 128bit product).
(Something like mul_u64_u64_div_u64())
It doesn't come with a compile-time check for small values.
But there are run-time checks.
OTOH I didn't check whether it's division code is actually better
then the u64/u64 code on 32bit archs that don't have a 64/32 divide.

David


