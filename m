Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483440;
	b=v6y+cieGX201kJwDlapS7xlJapYvTNCoejlzwVAvYWdIYbTxUttYpsi/686jcvVGg/qf
	 2NR5amXfttISnQ7sXKafiUdHRf41ROpyQV+b9LHFV3vDXVsqokCKXOo3TPe5/BcKIt/od
	 N1yMojAkrTkhN5k0BPy+szBdP+ROzRWZNeV49qUCUDeKsYNKSGbMTfaV2mZToOTP2Fcld
	 b56opqNr97ODMbtwpQjuPkwu3HUfhxSPog6sL8VKrr10wGQJ2UQhpMO+XKOan4lASfwJm
	 L9p1s12tnnca4ChpNCxyYCsZLvvYUCkjdNCFBMflQerM+YFRLg7cwnjuWOGprGsE4ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
	b=ffoIh5K0MczBbNtjmGYXhwgn6Opo3Qy0HXeVUV86ZzGjMb4k2Yf7PhbS4RfLrX7RE56+
	 Z4B4/fjd0X3iZPq+vQsn80gEjShXafK+/lOR8xH+94kUgYvLMmAF4MndIyaJJNJsOe0mb
	 K9n5E9XO2fcWoteG4kRtq2KGNUvh2l0aOpby2aac+BfcUmUYM2fZscmzrcX46kYuoJpom
	 cGMIWumvTam0K5J1cyvorqr0DxWgKeycfbiRfVAmO1BdPVhbOQbWsJzulOySU8pB2xtex
	 9xv68vD8WQsNW7fec0CtIWCGRBbcliKmwsShZM6J+ZRKfKyrTNzyMVq3lkemb+GHoQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAGZgtNe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE81606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 04:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAGZgtNe
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b6fc6923f7so2509907b3.3
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 20:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483439; cv=none;
        d=google.com; s=arc-20260327;
        b=ByZhbsuXFeqxsxvNA+ZrBBDuOLxvn6Fcq1bU65YsBg2Y8inAOD6L8LkbVVXA6ZpzZ7
         Y7Z+DaMSGHy4/vsOn/RD+K1tS/gtQJt533q5wHDEKU7y15/VB9o9eL30Qhx/rQgE2Apb
         FxwiZZIMMIvOW0JEawHn5WW1emIPAa3O3/8icOdlDXH3wdYPWlGFruV2Q+D7lLMdeA/9
         8VzZx8i7wFRqqFpzioEwbLPdO3hreofibXTroa3SGUNGqJZmQ8OdX5hsmjaaYa6bWcsh
         BPz11hoef5D02E89bBUrRvv3GYvRB+JLFZD6KhYJ678a+SKClXhjlcevNltPngbsscGU
         e+uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        fh=ultFvDL29xJvOQm4h5TfY8iA7BfgA7QCyimWC8LK7EI=;
        b=bhcY9glIO/+oaNRHOyV7HWKLNEAqwWSvKojSxBlm5P07qmLH4UBwiaNo6DLH9TG7ZX
         yyLpSIyQjRttBJw+JXjGejBW1n08AR3HDrTtOEpI7YJUNTum0Q3tdQWiHS8w9iAz7hze
         MYccb+g9tXvVSKTLQRfIrYFeyEobDyhdVVrPKubsjnEA60kc09l3iTng0qI7z05ytEUj
         3CJZ5FhvDgSTOXt0ZSLZtqRaFcxLCsT0/OSFRQT05dimFIDvGhSHbKlMtZ90Kz8yLeHn
         /AIDjTkyWRPbElCsZF1gCoV0+kQS/aiwRIvntQ+VWrRQPZ6a5r6mf7D9W9ZEFYBdYILO
         hfaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483439; x=1798088239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        b=oAGZgtNe9plXCgiWkZ/Zd2/0u5GDn45Gm9IFzCx4i4Y46b2N1inkqtXbFZHBSdjk4v
         pVQ6EE4r1vDbI+/6MwXosqSCBWPV0uj8Gfkt6SYquAoaptwzB0b9FtU93a04kVLMMwpr
         OtjJljXs8yjf2B3/bx1aA6h9/+NpUptkTKrqShDZZjZOS9UO+nXaJaoI2O+gvue8WmSf
         4mMe8HNR+27oGQnKzNGx9y7MT4tOun9TbcknjINAWT4oike1NCA82i3SE9Q+Nce6IsPE
         cGgeFcrJ2BUFjeHyEmV6oX0wSgW1mUzHwU8stz7Zo47iNGhwI8SYQUjKELcCs+aVmLj3
         Ja/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483439; x=1798088239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        b=wBZEYKwi+Oiw9OvDPvkM7sfXDg1bzRPKdEt6C8O4GssmtbF5sxRUBx/N4W8JifGUAO
         jmar24KgNR9VhWrgXy0nm9C2MSHHBVrLwJPpu6qWsMcpxp4y6J0SBfF7sphx9HBxd2Xf
         eeWSjeN4dtnKnVz6DocZxoDoSXFOLXIWQviQpocLzvWOacoSfN07EQEKwuUCoLsmEVx6
         /qB/Whtgt7ZIBzqnqPAL0Xc0NPpmoaz/V2BIVcya8yjVEomS6UvOrAS7R098Hanud71U
         1x5jhPFbSpnRaDPaRFrnyaJzGgbuRqYcYkWg0aAev7TnnLlb6bj4tmq1LcGvKMQgydxJ
         8qsw==
X-Forwarded-Encrypted: i=1; AL+hErEOz3oXeDK+ARs7yTJKqROLIZoQQqLYLABt4ltOwPxdM26pf4d5ffvyUI57cEbGV8yjgP5om7k1734=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+a5tVcL1XqZLPp5wm56BWqgPQVoJu2hWZjrWtcR7ROmwqK7pn
	XUlaBF78cicaJ3u/dNOvqotbOzk3A71EShRouFLuzoJ4HRawKyM7BZZV9OgqG9wLCkSpOz4yGJM
	LQjrS0bjNl2te0LGdbbxiNdpQ1PjWa2M=
X-Gm-Gg: AZFdTZdLHVAMx8P4Vod2Za0QsY7rvBuJakIUFz2Ksotsgm+euWv0DxuOtOzTjshcF6b
	VyIbqSbbc/jqndRCunkUWEOTuuNqRaiDsgonC/lKMWBbR7ATC6ctfI37Q5BhpF3ZB2wXtdJccmN
	xf0yHyUve1DIByruHS5jR2WoOcDXT/Iox7/U0NMU1QbIK3ouA0VIdfgXhzj1MAKUDbMhXmIyxE3
	nkRlH9MH5k8HDO/8ZJC6lUEv0hrRIPZjKccPgozXwzpa191XH0QgsAs13wnsUHuQao7Q2L2lb9Y
	pChM8TpqwTbCjuHFdkovhZtf3FMEiqxdJ12Ma1OHwo8Twp9wYvYZWL33uio819OwYqPnA1H7j1S
	MmEBGZAqRaLCJXqMhijptn0ugEuVIdAled3eWsb+Z3AkNKOPNAwzAYplTGdvQoN5EvTNk/SCrVr
	tXs6uMtXy0/Mtsfxm2vaKFyW7Q6dMFwqeObiKtrs2xG80WaUsG
X-Received: by 2002:a05:690e:13ce:b0:67e:a0c1:4aea with SMTP id
 956f58d0204a3-680bd5ce455mr267026d50.78.1797483439482; Wed, 16 Dec 2026
 20:57:19 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-9-punnaysharma805@gmail.com> <ayBAS9Rj6qJfRpqe@ashevche-desk.local>
In-Reply-To: <ayBAS9Rj6qJfRpqe@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:27:07 +0530
X-Gm-Features: Aa3M54qMPoGmZh4o91gi2OKsiS07ukHeKxfvHliLuTlfAm8nEspCbJE3EBAgFRE
Message-ID: <CANw-i3mn26940U=Kzr4eA4uC5LPHSzpo2dM=n=XsyK0BD6rj6A@mail.gmail.com>
Subject: Re: [PATCH v4 8/8] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 09:15:23PM +0200, Andy Shevchenko wrote:
> > +#include <linux/bitfield.h>
> > +#include <linux/bitops.h>
>
> > #include <linux/bits.h>
>
> Now this one can be dropped, it's guaranteed by bitops.h.

Ok, will drop it. bitops.h stays anyway since the driver already uses
sign_extend32() and test_bit(), and I'll add log2.h for
roundup_pow_of_two().

> I would suggest to move 511 to the comment, and use here the (BIT(9) - 1)
> form that gives a hint why this limit has exactly this value =E2=80=94 bi=
t field
> limit in HW.

Hmm, with your version below nothing uses AD5933_SETTLING_CYCLES_MAX
anymore, so I'm thinking I'll just drop it and put "0 to 511" in the
comment. Hope that's ok.

> I think the 2047 which is actually
>
> AD5933_SETTLING_MUL_MSK | AD5933_SETTLING_CYCLES_MSK
>
> is okay, which gives me a thought that all this magic is only due to
> the reserved value of 0b10 in multiplier part.

I will clamp to that too

> /* Get the order of the value in terms of multiplier */
> mul =3D FIELD_GET(AD5933_SETTLING_MUL_MSK, val) + 1;
> /* Round it up to the closest power-of-two as required by HW */
> mul =3D roundup_pow_of_two(mul);
> /* Rebuild value using calculated multiplier */
> val =3D FIELD_PREP(AD5933_SETTLING_MUL_MSK, mul) |
>      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val / mul);

Oh nice, this is way simpler, I'll use it. Just two small things though.
The field holds the multiplier minus one (x4 is 0b11), so it needs to be

FIELD_PREP(AD5933_SETTLING_MUL_MSK, mul - 1)

like the (4 - 1) << 9 from your v3 mail, otherwise x1 goes out as x2 and
x2 as the reserved 0b10. And

cycles =3D round_down(val, mul);

stays before val gets rebuilt, for the readback. With both of these,
every value from 0 to 65535 gives the same register and readback as v4.

And yeah, I'll keep the division as is.
