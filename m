Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687861;
	b=gGRWL1DrZwb1ar+JHwvJY68pvQHA2Ca6oNxNwXN6p8lX9C7dmhPpclQ2Aob57KIrbjiO
	 TBBRsbkMeYKwPxJn3Bpws8Bg/VCc30m9DRJkSApAfq4h7MVWjqwg+vyTpJXAqkosUmzQF
	 /dvgrQ4oKOcvGWxVOfbF7/o3EbH45uO5uyNARpcEpsobNrvXBAV+rPGGJFmes0o+btGIT
	 24KoiPqreHx9ZR+UXiqHe1hhWFvyf7oeicL0c5FgjzqHuz1wO+YV+H+X3GBplCVCZCI7Y
	 T50hXl9BH4Rn5kTpenmGhJwJbtIzyBm0DGM1WeJnhMlbSzDJErYiFSLQaKy7DOdMrng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3UTrbKTKa2lv4dtJkfVL/FyNjhw+w316nIZB+N+MK9Y=;
	b=fhqjnGOxDR3VyTeUME9CngAWg1mgE4ANjL9lspZ3wo4mW0ix7tgvBGtV8/a/Qs76SMVG
	 iwOGYY+xUlpIKfLFVLP9lDfHjA09wwUrXq1REJguRzk0Jt+8cfeKCDdxCZXGIsEnNfkMr
	 bsP4RguAgLgrGFRPKCFFm/v/r1qS9Q4orBj7HspxF9TNXX5wVMJYPAHQAWYr5SV/Ae4m9
	 /oLZuh0GwDAf1u7WG7bYm+N36HMaYGfWvhsp+IQduxg/GJvLhv0uraQwYRUVXRm7IjgI7
	 93VudJra0/9K1N8dF6Oj2O/W54Ksj7cxt7JfImcDwvJqbCbFs72YN7coBPO7tlJXz/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf332P5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5E8606A32D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 23:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf332P5z
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6548421c88.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687860; cv=none;
        d=google.com; s=arc-20260327;
        b=ocQshLbGB0Ri9nMjMqAzDE34PEQnXCYz4aJRaLpHOQ2Pse6hoiLLojKkg4kDxCHBcb
         NUpaibWYHVl+27PSimw44h7BOXoVJv7hgcd1yUOf77OGe0NZiQLdP+8ZVwK110qrkfMz
         9wnkR8Wik+TGaoyoJG5Ce9/YjVewTHFgfGB1qWL4OR/n/SQrT9r7Mh1Mbtr7EkoXOlzX
         79B8JkE/1WZPdPjhztT7kGGU9GOJvwisArpD+zZ4dsAlO3IlZmBsk5AC8J3CUuVpih19
         9DTYeFxwh1BNvPJhBzOqsxrfxeiBI9p3coAO07axETiTBTGIeN+rH9eCdhtccq6tqIOR
         qxaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3UTrbKTKa2lv4dtJkfVL/FyNjhw+w316nIZB+N+MK9Y=;
        fh=X/6jsiHZtguTtpf4Bwr6NdYm5YVlP2axtOZIPiJ9Mno=;
        b=kcu2JH3G9I8mmZQJUfMAOrpwoOfvn/WOLgzSnycIhPWA/nRoUdnxauUsPeIGaDwAwh
         A9vJbVi4sJE/KCYe6a2y4kmBTPrJ5XcmGCMPahlG6xTDorY/0hqL9eyy5AW2FDE9PvlA
         gsXInLaE1zeJeBGuI2wtHzrBDeJKogkKArHWfpWqfjFxqMYs8e0wIRHH/LpSLdR5Q4qr
         9M/e8PZQj1Vj1eiQ4AyIZw2N/ssiNzfJ01+nj8qY10rw7pYGbBlF9Z+CvF2R8//av3gn
         Ufhq180c/MPJRsGjoTk3MgAIJ86Z4l/VhBv+m3DXq9p/QuECFzXphLXamMoJNoqv/P97
         K+zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687860; x=1797292660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UTrbKTKa2lv4dtJkfVL/FyNjhw+w316nIZB+N+MK9Y=;
        b=rf332P5zoerS+vFQlv1WmLhxKnf03htP3m4qryZDz+0jIUND9gFujnnmB3T/zN+IAr
         ZDz/Rqb/iPmGe2q6vsBy3xS0zkmcgjEuHSCwZAqYgunLTl8s7NAtWRSAsZt/R6s7L2tQ
         4BmqJMT4YK8LKdfLVbXMzhJIja+F4wymLdDUfJQDk+IagkPRbje4TKtpnoYltD/r7tY3
         419H0cCU1lV9o+Kzpn3eKP6oG3dE3CzxjhqzDnpawV9sD59V60NlW0G5WyZlNDnqaXQ4
         9YEVMTMuzEW9XAGoeJLUM4gNcTRTrGTjA/0n/s1jX04OAeBsTvoTm2K5UX0VRHS660wy
         YYkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687860; x=1797292660;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UTrbKTKa2lv4dtJkfVL/FyNjhw+w316nIZB+N+MK9Y=;
        b=QtMGaqLG8fCjGQzqPYdmWaghgpSFaF54ks+8q7J5TP9peeg1lrhkUqRO9exLw8fTqK
         kXUPDughx/wbypU97Kpd/0V5jdm101dvgfEM7ax5qMZiSfLGaiVVVUeje8YXfOBa+3Hy
         Y4LEvOKFvwJ2GIPKM0wrkDvbl3QyClF/iJn2t+6xUVJk35mPuxtnGfeTWR+sGWxeMrJJ
         lLaRiIt8EUg7gTBw0UPEcey/iHHPKZB0pyArHWERCfULnYxQ/4wixPTEpeksjcIIIBt8
         N6d9XYOm+0UVG8c5LCfvQrR8w/eyR8RRRA220wLocR/f5i7QmInGDLzoGlGpUct28QZg
         brQA==
X-Forwarded-Encrypted: i=1; AL+hErGmKzOTzNcyrlWkXeAV/bLcM/599X/3C59cl0bIlvU0uwLn1sUH7p6NdzLGszIaL9wamu/A0N+ifks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaij8TrIptop/oO6sXvgJwD0ZJIPB5IM4DqW2yJSlYwcFLcPac
	CJYQzILRdFvMPGJAN47Qb6WYJtPHooGLS3/V9lvaFAZNs6GX3wtxZvpRI0VsNLFNDevubxAw95I
	qPlY/waMOy1QwvEOne7QFizVv/FIreHA=
X-Gm-Gg: AZFdTZe5VNW6M/QwQiQaVvKMUoZuvcux1PFMo0v0j9jXp7aTHHY6NV/8J3YbRr78KgN
	v77yrWjsmVh3InK1IH/LGzsPWMxht974stkddoXWaSgTg6PUDZw5pQ5RM1fF1531TIF1Br7+phS
	2Vc3E7nXmiO/n80Ejt9gEzaCFunOCjtbeywFKloMe6u9OtV6wn5z/y4jN+k9JO86IFcdxIadTEe
	ZzNqPrPONArm79RPAU+WclLgUmnbWb5oMvpNQk54X5bpVkp9doMZOL7uMv0wfq7+a+836ryhfSU
	I1ngmQl8tunDUmX1hgyL14jTcfZQ8TmsJVw0t3ST8Ba8RFfjmdupP/keh9pLiS5SgCxXdc3njcK
	UX/2JxSfWB5w5+KBAJZVAdSFqTRne7IPPhvjRzh5SzcK47TM0RkYKAovXjdAYqUJGWk+1fkLtxY
	gcV4GSMbouewf/y9GwJhOKg/M/sP/yb+n35jgvwCFAaaOkgamRe1+9KlU2jHrPV3PVZ5/TIL9dn
	wF9Iu/hsBdHbQ==
X-Received: by 2002:a05:693c:8211:b0:386:b823:d6c0 with SMTP id
 5a478bee46e88-38751fbefccmr12204039eec.4.1796687859968; Mon, 07 Dec 2026
 15:57:39 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206215639.104032-1-andrescgoncalves@gmail.com> <axbTCmnLNIXtya4n@ashevche-desk.local>
In-Reply-To: <axbTCmnLNIXtya4n@ashevche-desk.local>
From: =?UTF-8?Q?Andr=C3=A9_Sciarra?= <andrescgoncalves@gmail.com>
Date: Mon, 7 Dec 2026 20:57:27 -0300
X-Gm-Features: Aa3M54ppDtBGJHXXh5-tE1lrk9vthj6xhy3eecujuQ5UiM6tprbkyM9Ronsnink
Message-ID: <CAMC3AdqNGjVPfYbB-LbjsCkuRP5nYtgqNy7P=skJxGueBqWiMg@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: pac1921: Reject negative fractional shunt resistance
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matteo Martelli <matteomartelli3@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Victor Duicu <victor.duicu@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Why not rejecting negative for integer part? Do you expect that -1 is oka=
y?

The shunt resistance must be positive. The existing check already
rejects every input with a negative integer part, including -1.
The comparison against INT_MAX / MICRO converts val to unsigned long,
so any negative val exceeds that limit. The gap is when val is zero
and val_fract is negative, as with -0.120.

> This shouldn't be in the commit message, comment block is okay.

I'll move the AI assistance note below the --- separator.

> This becomes somewhat cumbersome. Let's start splitting it?

I'll separate the calculation from the range check in v2. I'll first
compute the complete resistance in micro-ohms as an s64, then reject
values outside the range 1 through INT_MAX.

> We expect that the val_fract be from 0 to 999999, what is the INT_MAX
> doing here?

INT_MAX limits the complete resistance in micro-ohms because
pac1921_calc_scale() takes it as an int divisor. The existing check
uses INT_MAX % MICRO to see how much room is left for the fractional
part when val is at its maximum. I'll update the comment to explain
why the complete value must fit in an int.

Thanks for the review,
Andre


On Mon, Dec 7, 2026 at 12:38=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sun, Dec 06, 2026 at 06:56:39PM -0300, Andre Sciarra Goncalves wrote:
> > pac1921_write_shunt_resistor() currently accepts negative values when
> > the integer part is zero (e.g., -0.120 ohms), leading to invalid
> > negative current and power scales.
> >
> > Reject non-positive fractions when the integer part is zero.
>
> Why not rejecting negative for integer part? Do you expect that -1 is oka=
y?
>
> > Tested on x86_64 QEMU with i2c-stub. The fixed driver now
> > rejects -0.120 without changing the shunt resistance or scales.
>
> > I used an AI coding assistant to help identify the issue.
> > I reviewed and tested the fix myself.
>
> This shouldn't be in the commit message, comment block is okay.
>
> ...
>
> >        * INT_MAX. The check is done before calculating in order to avoi=
d
> >        * val * MICRO overflowing.
>
> Most likely you also want to revisit the comment above.
>
> > -     if ((!val && !val_fract) || val > INT_MAX / MICRO ||
> > +     if ((!val && val_fract <=3D 0) || val > INT_MAX / MICRO ||
> >           (val =3D=3D INT_MAX / MICRO && val_fract > INT_MAX % MICRO))
>
> This becomes somewhat cumbersome. Let's start splitting it?
>
> ...
>
> It actually seems to me that the entire check is semi-broken.
> We expect that the val_fract be from 0 to 999999, what is the INT_MAX
> doing here?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
