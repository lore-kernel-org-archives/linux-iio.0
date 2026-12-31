Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798723249;
	b=b2oFb7vOFa2MtQ0cis3Fdcus/dUQdFEwMiNSABSNeR2fEBSl4CIOZD4OmZJB1txfcc20
	 qtBRnQQnlmUkUicwbtcDqwTRWlIXi0+KxvaHB2QyztbI1ket22ff+7bFvbGCNyNO8HOc9
	 bO9oY8JacQxljcn4VlVR7MenGEVXUfBAG0EfiJ0Hifmjst9la71fhpHmZWNpMSfzw2m5B
	 YOlDXfr0E19vTcxTDRV1iCq8NqY+34wQJkGQvjRtEn2Z/qcjurMfjAUEVdmqJsnoMARRc
	 5z9NKdMRhxcPbqYECmAvse3kmQim77TJyOqjn5MgEDInyaxsOn3QMX6BE0/Y7GpQBRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ndgojpaiC1Tb1p1QELqZqXluwQwLp5f9DnvY1AGn8MU=;
	b=Hbgygd1TZDqGUGRymPplFwKQm5zd4X7nSAtEZQUVSgi+Ev+8V7RdvkQhBFCkYOiTw19s
	 ll1w3aQRvlchfSE3dEJMSqFeRFU5BfKmRjExQLEEmKKnkXRg5QkCEGGFehm+5OdjMU+ol
	 IapxoegbFPHLKqCy+mtKa94pbhyV9amwJQ89qpZxXn6qE9OZTPewyB3C/1Ba6qPvP4CwA
	 HLRNRLkSNCniDnsbfviQUyeA97RKtzOThNXdFQrlcEnWCA4IoxzIK+JESc5jyYH0yzj0z
	 g3d1gz61achefNeJ0zccNKpIdpZ7AOQ261vBecvzijUdIFp1DMgMUE4T5xH5sa74BOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjEyDryT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED89606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjEyDryT
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5624fb87361so15218891cf.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 05:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723248; cv=none;
        d=google.com; s=arc-20260327;
        b=g1JdyfQKH6tJvvu4EFyCW5IT6x42ByyFSDIZBVd93VI3Mc8QiAO78jTVWbL7q/4Fuu
         KNq6eZtYejg4zz713/IssRhKE0U0GFAIdf7L+WzIXs4MTtIwbI0Abq1XjRSVSnRAeDJj
         Uk62yZ6f8M4oElaALSNjfotLwSLDf+tDeC6HC5/Y5/k73KN9I9zbW8xodwu0s9/T9gBh
         t4TsdNPpnoLhuYanKYYsjQn0CayTRUiqFMlrF39VWVl9PKrGF/bVCxWB/XzZIwRRmf3f
         Rrt7+WEj9fBGLBWaLOKLIplXfsmEQ2C4lHEWoj2I+Nomdcm6pxgzhoycrXQ4nmWj84cI
         ghxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ndgojpaiC1Tb1p1QELqZqXluwQwLp5f9DnvY1AGn8MU=;
        fh=NskD4t3Akka+6XeA8vD5LuX9b+iMyO8ShUannxd7UNc=;
        b=W0gX3zv1vm0IBdyStlt2Zetz0stM0KrlBANiUpnoewyNAmhYIKHZiduVCu2p7KUY5y
         +Io65X6OH+lYVJFfsr92VgAofubeM8wpGpuIlJ1CwRkZ3yK6X986o4f+y8XfINEL9Z4M
         sRXnh6AP0JRfofIZg5M2vrGMC2YK1WT6ZjY2VwJoOJ50cL48U8ynu6EBCN5qoUGD/chz
         yrvneDAFGRV3OG+WYxTO7D8oVgEQ8BGLNfiQD3q2ixvylaa6UX3Pt+jMNmFkjIdeF+80
         BWrr4dfQX6Df80K7t/dhOtGjTUXQR0Iuy+xS7paIUnCPLDCvnV7gTyVEUI4RWnqo2zhX
         mwtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723248; x=1799328048; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndgojpaiC1Tb1p1QELqZqXluwQwLp5f9DnvY1AGn8MU=;
        b=PjEyDryTq1HeDbrCj7ppUHqdp50sTbL+QFvGn41PyF25WdoOHd/ZIlsODQIpVuKy8j
         ayricvhqARS8L3jvl0tMfDljZ6yilMGBmuYoBzbOHdF5KQWxNm0qADI/Houzu60eEddG
         jQnqi2SMlX0grihYj+sK7bOg0LgSrkntHr/VUMlFrj5gSOJrAdxw7yA+9GkcIhtcP10h
         5kJyYr8SdqDO0EgLj+T1xiGVe6QyAzcXJOBksaEUhFZB7w1E7ZXYApQSyYVyD5cIqIkH
         J8pULc0lkmIRpMxcL+RQLBg+BJ22onpt3mPdRxSuls5RqdWSP9353aGeXPCbCXq7CVpA
         Ck9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723248; x=1799328048;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ndgojpaiC1Tb1p1QELqZqXluwQwLp5f9DnvY1AGn8MU=;
        b=u8DyWKZ2NyLC0v0CWKp/aFaUv4YBG6vmXdUmTAjQzlDowcQFIIOvPSgluKtgEv5tLQ
         X0wCOcs1bVfG9oaq4bd8mjv1CG4Y5BAzuzyjbJx3OV+nvMNlVYIRndpcVydXTRvVdQRl
         aH3dOzqOz3a+Tza5tLJ4rRE91gSgE0VK8NwyNtio3U8rWJ/ooDk7WNjajOXV9fjT95E7
         2dtaAxjR+gJNrg6TLcKzuhkA3aBg0YFIt3c59YCxIgP9BcHShWZk1N0f/fmEjH+5IafD
         R6ejZB91864v2mbjWJRCRbhKbj69jjjQ9o8iUI56FY7s3wRe5iiSdZ8XfgnuNeVNWoVy
         /sOw==
X-Forwarded-Encrypted: i=1; AL+hErHzpH4rmEkJgOWoooQ7ZXzvf/l9mFwfcEFmnLLwCygo8Ama04DPed6dZ23860Mk4uMr6O7D7tHzHz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyh97iNr5V5UsgrAsKtxf0rYuzkgVfIqvbf7GVw5wVJbFCs2Ua
	LkpVfNxRghXIA1Q9fKy6n3Phs6mCfff4iBWr4SfINFH0Wj1ajTOZfiMTZCY9Ck39iHqzKi6Wruq
	qudNbwn6EgxqwmkhjNi61DtR4I4IBaFM=
X-Gm-Gg: AZFdTZfGjk7jsJMvTv6ZA8FAATxUM/HAz5GqMW8+S2bMlWZ0ByOcI6RhHOcZMW7pv8+
	IsYKtyNmTkFgDozBWLkZ/50UOdxOq3iHjNUF7N+124kzj68CdvVUKykzp8zS4+Xwbas76+FbWjZ
	gjY58NRV6yrWG82rER8yDxyGRy7EUBBZghTMGDAEXgT/nD6PwJJLA0C0nEll0ffwluYaEadW6Hl
	uonpnZiVwgh+ZgyZL3a7G0P2cwFPGfIYjMILZyUmmcPUkTLt3l0LddIjodZkNK4dS43Uk4MBAuZ
	sYL2HYxXserm/Z2nOtLfsHYvH9otA26Kj3ieOuhX81A0a71nVPC1bjgin+Q3CkqauN1tjS5TSjj
	/g3n8rZo3WveTlK7RjfamME4L07QR59+7Ozqj4i4VzV9LpKB1VYmcH2Rg7Wb8XG4RSyh3Y0f+bl
	BW3jecfRXrSiPEud1pC65FG08m6Bxpfc3ye4XkMqmp+LUqInMaTwU7dRdsq5snViwAe08F+5VJ
X-Received: by 2002:a05:622a:8d0e:b0:560:70d0:9995 with SMTP id
 d75a77b69052e-5608f4b24bbmr379533331cf.21.1798723248480; Thu, 31 Dec 2026
 05:20:48 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031421.614-1-carsonwhite060@gmail.com>
 <20261231031421.614-2-carsonwhite060@gmail.com> <20261231122833.4803e4b2@jic23-hlaptop>
In-Reply-To: <20261231122833.4803e4b2@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Thu, 31 Dec 2026 22:20:37 +0900
X-Gm-Features: Aa3M54pTS1pBZZ-iPW1iHMgjrhm-8ruYo94qYw7cWUr7jT7W5-EW9KwzOd85NeM
Message-ID: <CAMrKeeGoQj=tCCOj+mVLnM1vZqk9=mox0NLk+0kH4740GMUTTg@mail.gmail.com>
Subject: Re: [PATCH 1/2] iio: afe: rescale: Widen fixed-point operands before
 taking abs()
To: Jonathan Cameron <jic23@kernel.org>
Cc: peda@lysator.liu.se, andy@kernel.org, dlechner@baylibre.com, 
	liambeguin@gmail.com, linux-iio@vger.kernel.org, nuno.sa@analog.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan,

> Is there a known path to hit this in real drivers with realistic firmware?

I haven't found one, and I have no hardware report. I don't think
this needs the fast path or a stable backport.

I reproduced this with a synthetic KUnit case under QEMU on x86_64
and i386. The (S32_MIN, 0) pair is the input scale, not a raw
sample. With a gain of 1/2, both the MICRO and NANO cases gave
+1073741824 instead of -1073741824.

I checked 145 rescale nodes across 31 in-tree board configurations.
None of the modelled paths supplied that fixed-point scale or an
S32_MIN gain coefficient. I also haven't found an in-tree provider
returning that scale.

I'm happy to drop the Fixes tag and let this go through the normal
development cycle. I'll wait for further feedback on the list.

Thanks,
Carson White


On Thu, 31 Dec 2026 12:28:33 +0000, Jonathan Cameron <jic23@kernel.org> wrote:
> On Thu, 31 Dec 2026 12:14:19 +0900
> Carson White <carsonwhite060@gmail.com> wrote:
>
> > rescale_process_scale() takes the absolute value of the integer
> > component before widening it. The magnitude of S32_MIN does not fit
> > in an int. With a gain of 1/2 the resulting sign is reversed even
> > though the final scale is representable.
> >
> > Widen the input components and the rescaler coefficients before
> > taking their absolute values. Use an unsigned divisor so that the
> > magnitude of a minimum denominator also fits. Keep the integer
> > part in s64 while adding the fractional carry and restoring the
> > sign. Check the signed result before writing either output.
> >
> > This preserves S32_MIN at unity gain while returning -ERANGE for
> > its unrepresentable positive counterpart.
> >
> > Fixes: 701ee14da95d ("iio: afe: rescale: add INT_PLUS_{MICRO,NANO} support")
> Is there a known path to hit this in real drivers with realistic firmware?
>
> I don't mind it as an improvement and removal of a corner case, but Fixes
> tags tend to trigger backports + suggest I take the fast path to get things
> upstream.  Hence I'd like to know how urgent this is!
>
> Otherwise seems fine to me but I'll want to leave it on list for a while for
> others to take a look.
>
> Thanks,
>
> Jonathan
